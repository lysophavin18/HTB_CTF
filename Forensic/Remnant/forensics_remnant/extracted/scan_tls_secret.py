import dpkt, socket, hmac, hashlib, struct, sys
from cryptography.hazmat.primitives.ciphers.aead import AESGCM

def hkdf_expand_label(secret, label, context, length, hashmod=hashlib.sha384):
    full_label=b'tls13 '+label
    info=struct.pack('!H', length)+bytes([len(full_label)])+full_label+bytes([len(context)])+context
    out=b''; t=b''; c=1
    while len(out)<length:
        t=hmac.new(secret, t+info+bytes([c]), hashmod).digest(); out+=t; c+=1
    return out[:length]

def decrypt_record(secret, rec, seq=0):
    # rec includes 5-byte header + ciphertext/tag
    aad=rec[:5]; ct=rec[5:]
    key=hkdf_expand_label(secret,b'key',b'',32)
    iv=bytearray(hkdf_expand_label(secret,b'iv',b'',12))
    sq=seq.to_bytes(8,'big')
    for i,b in enumerate(sq): iv[4+i]^=b
    return AESGCM(key).decrypt(bytes(iv), ct, aad)
# reassemble server->client tcp stream 8443
pcap=dpkt.pcap.Reader(open('capture.pcap','rb'))
flows={}
for ts,buf in pcap:
    eth=dpkt.ethernet.Ethernet(buf)
    if not isinstance(eth.data, dpkt.ip.IP): continue
    ip=eth.data
    if not isinstance(ip.data, dpkt.tcp.TCP): continue
    tcp=ip.data
    if {tcp.sport,tcp.dport}!={8443,58578}: continue
    key=(socket.inet_ntoa(ip.src),tcp.sport,socket.inet_ntoa(ip.dst),tcp.dport)
    flows.setdefault(key,[]).append((tcp.seq,bytes(tcp.data)))
# server key
srv=[k for k in flows if k[0]=='96.237.253.177' and k[1]==8443][0]
items=sorted(flows[srv])
# simple reassemble unique seq
stream=b''; base=None; seen=set()
for seq,data in items:
    if not data or seq in seen: continue
    seen.add(seq)
    if base is None: base=seq
    off=seq-base
    if off>len(stream): stream+=b'\x00'*(off-len(stream))
    if off+len(data)>len(stream): stream=stream[:off]+data+stream[off+len(data):]
# parse records
pos=0; recs=[]
while pos+5<=len(stream):
    ln=int.from_bytes(stream[pos+3:pos+5],'big')
    rec=stream[pos:pos+5+ln]
    recs.append(rec); pos+=5+ln
print('records',[(r[0],len(r)-5) for r in recs[:10]])
# first encrypted after serverhello+ccs: index 2? record0 handshake, record1 ccs, record2 app len45
target=recs[2]
print('target header',target[:5].hex(), 'len',len(target))
data=open('so.dmp','rb').read()
for step in [8,1]:
 print('step',step)
 count=0
 for i in range(0,len(data)-48,step):
    sec=data[i:i+48]
    # skip ascii/zero-ish
    if sec.count(0)>8: continue
    try:
        pt=decrypt_record(sec,target,0)
    except Exception:
        continue
    if pt and pt[-1]==0x16:
        print('FOUND',hex(i),sec.hex(), 'pt', pt.hex()[:200])
        sys.exit(0)
    count+=1
 print('done step',step)
print('not found')
