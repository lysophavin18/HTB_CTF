import dpkt,socket,hmac,hashlib,struct,sys
from cryptography.hazmat.primitives.ciphers.aead import AESGCM
from minidump.minidumpfile import MinidumpFile

def hkdf_expand_label(secret,label,context,length):
 info=struct.pack('!H',length)+bytes([len(b'tls13 '+label)])+b'tls13 '+label+bytes([len(context)])+context
 out=b'';t=b'';c=1
 while len(out)<length:
  t=hmac.new(secret,t+info+bytes([c]),hashlib.sha384).digest();out+=t;c+=1
 return out[:length]
def dec(sec,rec):
 key=hkdf_expand_label(sec,b'key',b'',32); iv=bytearray(hkdf_expand_label(sec,b'iv',b'',12)); aad=rec[:5]
 return AESGCM(key).decrypt(bytes(iv),rec[5:],aad)
def derive_secret(secret,label,transcript):
 return hkdf_expand_label(secret,label,hashlib.sha384(transcript).digest(),48)
# records
flows={}; cflows={}
for ts,buf in dpkt.pcap.Reader(open('capture.pcap','rb')):
 eth=dpkt.ethernet.Ethernet(buf)
 if not isinstance(eth.data,dpkt.ip.IP): continue
 ip=eth.data
 if not isinstance(ip.data,dpkt.tcp.TCP): continue
 tcp=ip.data
 if tcp.sport==8443 and socket.inet_ntoa(ip.src)=='96.237.253.177': flows.setdefault(1,[]).append((tcp.seq,bytes(tcp.data)))
 if tcp.dport==8443 and socket.inet_ntoa(ip.dst)=='96.237.253.177': cflows.setdefault(1,[]).append((tcp.seq,bytes(tcp.data)))
def reasm(items):
 stream=b'';base=None;seen=set()
 for seq,data in sorted(items):
  if not data or seq in seen: continue
  seen.add(seq); base=seq if base is None else base; off=seq-base
  if off>len(stream): stream+=b'\0'*(off-len(stream))
  if off+len(data)>len(stream): stream=stream[:off]+data+stream[off+len(data):]
 return stream
stream=reasm(flows[1])
cstream=reasm(cflows[1])
pos=0; recs=[]
while pos+5<=len(stream):
 ln=int.from_bytes(stream[pos+3:pos+5],'big'); recs.append(stream[pos:pos+5+ln]); pos+=5+ln
ch_len=int.from_bytes(cstream[3:5],'big'); clienthello=cstream[5:5+ch_len]
serverhello=recs[0][5:]
transcript_ch_sh=clienthello+serverhello
targets=[(2,recs[2]),(3,recs[3])] # server handshake records
mf=MinidumpFile.parse('so.dmp'); r=mf.get_reader(); segs=mf.memory_segments_64.memory_segments
# sort committed private RW small regions first, all regions after
regions=[]
for mi in mf.memory_info.infos:
 prot=str(mi.Protect); typ=str(mi.Type); state=str(mi.State)
 if 'MEM_COMMIT' in state and 'MEM_FREE' not in typ and ('READWRITE' in prot or 'READONLY' in prot):
  ranges=[(0x7ffbb2890000,0x7ffbb2957000),(0x7ffba18f0000,0x7ffba1935000),(0x7ffbb40e0000,0x7ffbb4188000),(0x7ffbb3bd0000,0x7ffbb3bfd000),(0x7ffbb34b0000,0x7ffbb34e3000),(0x7ffbb29c0000,0x7ffbb29fd000),(0x7ffbb4430000,0x7ffbb45aa000)]
  if any(lo <= mi.BaseAddress < hi for lo,hi in ranges):
   regions.append((mi.BaseAddress,mi.RegionSize,prot,typ))
print('regions bytes',sum(s for _,s,_,__ in regions),'regions',len(regions))
for start,size,prot,typ in regions:
 # read available chunks intersecting segments
 data=bytearray(size); ok=False
 for seg in segs:
  s=seg.start_virtual_address; e=s+seg.size
  a=max(s,start); b=min(e,start+size)
  if a<b:
   try: data[a-start:b-start]=r.read(a,b-a); ok=True
   except Exception: pass
 if not ok: continue
 bs=bytes(data)
 print('scan',hex(start),hex(size),prot,flush=True)
 for i in range(0,len(bs)-48):
  sec=bs[i:i+48]
  if sec.count(0)>8: continue
  tests=[('traffic',sec),('handshake_secret',derive_secret(sec,b's hs traffic',transcript_ch_sh))]
  for kind,usec in tests:
   for idx,t in targets:
    try: pt=dec(usec,t)
    except Exception: continue
    if pt and pt[-1] in (0x16,0x17):
     print('FOUND',kind,hex(start+i),'rec',idx,sec.hex(),'traffic',usec.hex(),'pt',pt[:80].hex(), 'last',hex(pt[-1])); sys.exit()
print('not found')
