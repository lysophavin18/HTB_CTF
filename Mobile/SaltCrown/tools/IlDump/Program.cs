using System.Reflection.Emit;
using System.Reflection.Metadata;
using System.Reflection.Metadata.Ecma335;
using System.Reflection.PortableExecutable;

using var fs = File.OpenRead(args[0]);
using var pe = new PEReader(fs);
var md = pe.GetMetadataReader();

var one = new Dictionary<ushort, OpCode>(); var two = new Dictionary<ushort, OpCode>();
foreach (var f in typeof(OpCodes).GetFields(System.Reflection.BindingFlags.Public|System.Reflection.BindingFlags.Static)) {
    var op = (OpCode)f.GetValue(null)!; var v=(ushort)op.Value; if (v<=0xff) one[v]=op; else two[(ushort)(v&0xff)]=op;
}
string S(StringHandle h) => h.IsNil ? "" : md.GetString(h);
string TypeName(EntityHandle h) => h.Kind switch {
    HandleKind.TypeDefinition => S(md.GetTypeDefinition((TypeDefinitionHandle)h).Namespace)+"."+S(md.GetTypeDefinition((TypeDefinitionHandle)h).Name),
    HandleKind.TypeReference => S(md.GetTypeReference((TypeReferenceHandle)h).Namespace)+"."+S(md.GetTypeReference((TypeReferenceHandle)h).Name),
    HandleKind.TypeSpecification => "TypeSpec",
    _ => h.Kind.ToString()
};
string Res(int token) {
    try {
        var h = MetadataTokens.Handle(token);
        return h.Kind switch {
            HandleKind.UserString => "str: \"" + md.GetUserString((UserStringHandle)h) + "\"",
            HandleKind.TypeDefinition or HandleKind.TypeReference or HandleKind.TypeSpecification => TypeName((EntityHandle)h),
            HandleKind.MethodDefinition => TypeName(md.GetMethodDefinition((MethodDefinitionHandle)h).GetDeclaringType())+"::"+S(md.GetMethodDefinition((MethodDefinitionHandle)h).Name),
            HandleKind.MemberReference => MemberRef((MemberReferenceHandle)h),
            HandleKind.FieldDefinition => S(md.GetFieldDefinition((FieldDefinitionHandle)h).Name),
            HandleKind.StandaloneSignature => "sig",
            _ => h.Kind.ToString()
        };
    } catch { return $"tok_{token:X8}"; }
}
string MemberRef(MemberReferenceHandle mh) {
    var mr=md.GetMemberReference(mh);
    string parent = mr.Parent.Kind switch { HandleKind.TypeReference or HandleKind.TypeDefinition or HandleKind.TypeSpecification => TypeName((EntityHandle)mr.Parent), HandleKind.MethodDefinition => Res(MetadataTokens.GetToken(mr.Parent)), _ => mr.Parent.Kind.ToString() };
    return parent + "::" + S(mr.Name);
}

foreach (var th in md.TypeDefinitions) {
    var td = md.GetTypeDefinition(th);
    Console.WriteLine("TYPE " + S(td.Namespace) + "." + S(td.Name));
    foreach (var fh in td.GetFields()) {
        var fd = md.GetFieldDefinition(fh);
        if (fd.GetRelativeVirtualAddress() != 0) {
            var block = pe.GetSectionData(fd.GetRelativeVirtualAddress());
            var br = block.GetReader(0, Math.Min(128, block.Length));
            var bytes = br.ReadBytes(Math.Min(128, block.Length));
            Console.WriteLine($" FIELD_RVA 0x{MetadataTokens.GetToken(fh):X8} " + S(fd.Name) + " " + Convert.ToHexString(bytes));
        }
    }
    foreach (var mh in td.GetMethods()) {
        var m = md.GetMethodDefinition(mh);
        Console.WriteLine(" METHOD " + S(m.Name));
        if (m.RelativeVirtualAddress == 0) continue;
        var il = pe.GetMethodBody(m.RelativeVirtualAddress).GetILBytes();
        int i=0;
        while (i<il.Length) {
            int off=i; ushort b=il[i++]; OpCode op; if(b==0xfe){ b=il[i++]; op=two[b]; } else op=one[b]; object? operand=null; int size=0;
            switch(op.OperandType){
                case OperandType.InlineNone: break; case OperandType.ShortInlineI: operand=(sbyte)il[i]; size=1; break; case OperandType.ShortInlineVar: operand=il[i]; size=1; break; case OperandType.InlineVar: operand=BitConverter.ToUInt16(il,i); size=2; break; case OperandType.InlineI: operand=BitConverter.ToInt32(il,i); size=4; break; case OperandType.InlineI8: operand=BitConverter.ToInt64(il,i); size=8; break; case OperandType.ShortInlineR: operand=BitConverter.ToSingle(il,i); size=4; break; case OperandType.InlineR: operand=BitConverter.ToDouble(il,i); size=8; break; case OperandType.ShortInlineBrTarget: operand=$"IL_{i+1+(sbyte)il[i]:X4}"; size=1; break; case OperandType.InlineBrTarget: operand=$"IL_{i+4+BitConverter.ToInt32(il,i):X4}"; size=4; break; case OperandType.InlineSwitch: int n=BitConverter.ToInt32(il,i); size=4+n*4; operand=$"switch({n})"; break; case OperandType.InlineString: case OperandType.InlineField: case OperandType.InlineMethod: case OperandType.InlineTok: case OperandType.InlineType: case OperandType.InlineSig: int tok=BitConverter.ToInt32(il,i); operand=$"0x{tok:X8} {Res(tok)}"; size=4; break; }
            i+=size; Console.WriteLine($"  IL_{off:X4}: {op.Name} {operand}");
        }
    }
}
