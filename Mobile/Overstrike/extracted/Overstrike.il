
.assembly extern System.Runtime
{
  .publickeytoken = ( B0 3F 5F 7F 11 D5 0A 3A ) // .._.....
  .ver 9:0:0:0
}

.assembly extern GodotSharp
{
  .publickeytoken = (  ) // 
  .ver 4:7:0:0
}

.assembly extern System.Collections
{
  .publickeytoken = ( B0 3F 5F 7F 11 D5 0A 3A ) // .._.....
  .ver 9:0:0:0
}

.assembly extern System.Security.Cryptography
{
  .publickeytoken = ( B0 3F 5F 7F 11 D5 0A 3A ) // .._.....
  .ver 9:0:0:0
}

.assembly extern System.Runtime.InteropServices
{
  .publickeytoken = ( B0 3F 5F 7F 11 D5 0A 3A ) // .._.....
  .ver 9:0:0:0
}

.assembly extern System.Console
{
  .publickeytoken = ( B0 3F 5F 7F 11 D5 0A 3A ) // .._.....
  .ver 9:0:0:0
}

.assembly 'Overstrike'
{
  .custom instance void class [System.Runtime]System.Runtime.CompilerServices.CompilationRelaxationsAttribute::.ctor(int32) = ( 01 00 08 00 00 00 00 00 ) // ........
  .custom instance void class [System.Runtime]System.Runtime.CompilerServices.RuntimeCompatibilityAttribute::.ctor() = ( 01 00 01 00 54 02 16 57 72 61 70 4E 6F 6E 45 78 63 65 70 74 69 6F 6E 54 68 72 6F 77 73 01 ) // ....T..WrapNonExceptionThrows.
  .custom instance void class [System.Runtime]System.Runtime.Versioning.TargetFrameworkAttribute::.ctor(string) = ( 01 00 18 2E 4E 45 54 43 6F 72 65 41 70 70 2C 56 65 72 73 69 6F 6E 3D 76 39 2E 30 01 00 54 0E 14 46 72 61 6D 65 77 6F 72 6B 44 69 73 70 6C 61 79 4E 61 6D 65 08 2E 4E 45 54 20 39 2E 30 ) // ....NETCoreApp.Version.v9.0..T..FrameworkDisplayName..NET.9.0
  .custom instance void class [System.Runtime]System.Reflection.AssemblyCompanyAttribute::.ctor(string) = ( 01 00 0A 4F 76 65 72 73 74 72 69 6B 65 00 00 ) // ...Overstrike..
  .custom instance void class [System.Runtime]System.Reflection.AssemblyConfigurationAttribute::.ctor(string) = ( 01 00 0D 45 78 70 6F 72 74 52 65 6C 65 61 73 65 00 00 ) // ...ExportRelease..
  .custom instance void class [System.Runtime]System.Reflection.AssemblyFileVersionAttribute::.ctor(string) = ( 01 00 07 31 2E 30 2E 30 2E 30 00 00 ) // ...1.0.0.0..
  .custom instance void class [System.Runtime]System.Reflection.AssemblyInformationalVersionAttribute::.ctor(string) = ( 01 00 05 31 2E 30 2E 30 00 00 ) // ...1.0.0..
  .custom instance void class [System.Runtime]System.Reflection.AssemblyProductAttribute::.ctor(string) = ( 01 00 0A 4F 76 65 72 73 74 72 69 6B 65 00 00 ) // ...Overstrike..
  .custom instance void class [System.Runtime]System.Reflection.AssemblyTitleAttribute::.ctor(string) = ( 01 00 0A 4F 76 65 72 73 74 72 69 6B 65 00 00 ) // ...Overstrike..
  .custom instance void class [GodotSharp]Godot.AssemblyHasScriptsAttribute::.ctor([System.Runtime]System.Type[]) = ( 01 00 0B 00 00 00 07 41 72 63 68 69 76 65 0D 42 72 69 64 67 65 42 75 69 6C 64 65 72 09 43 61 6D 65 72 61 52 69 67 09 47 61 6D 65 53 74 61 74 65 03 48 75 64 0C 49 6E 74 72 6F 4F 76 65 72 6C 61 79 0A 4A 75 6D 70 42 75 74 74 6F 6E 04 4D 61 69 6E 0A 4D 61 72 6B 50 69 63 6B 75 70 06 50 6C 61 79 65 72 0F 56 69 72 74 75 61 6C 4A 6F 79 73 74 69 63 6B 00 00 ) // .......Archive.BridgeBuilder.CameraRig.GameState.Hud.IntroOverlay.JumpButton.Main.MarkPickup.Player.VirtualJoystick..
  .hash algorithm 0x00008004
  .ver 1:0:0:0
}

.module 'Overstrike.dll'
// MVID: {fb5bfa10-4487-4fc6-84eb-e8934b840759}
.imagebase 0x180000000
.file alignment 0x00000200
.stackreserve 0x00400000
.subsystem 0x0003  // WindowsCui
.corflags 0x00000001  // ILOnly

.class public auto ansi beforefieldinit Archive extends [GodotSharp]Godot.Area3D
{
  .custom instance void class [GodotSharp]Godot.ScriptPathAttribute::.ctor(string) = ( 01 00 18 72 65 73 3A 2F 2F 73 63 72 69 70 74 73 2F 41 72 63 68 69 76 65 2E 63 73 00 00 ) // ...res...scripts.Archive.cs..
  .field private class [GodotSharp]Godot.Label _registry
  .field private bool _shown
  .method public hidebysig virtual instance default void _Ready() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x2048
    // Code size 19 (0x13)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: ldarg.0
    IL_0002: ldftn instance void class Archive::OnBodyEntered([GodotSharp]Godot.Node3D)
    IL_0008: newobj instance void class [GodotSharp]Godot.Area3D/BodyEnteredEventHandler::.ctor([System.Runtime]System.Object, [System.Runtime]System.IntPtr)
    IL_000d: call instance void class [GodotSharp]Godot.Area3D::add_BodyEntered([GodotSharp]Godot.Area3D/BodyEnteredEventHandler)
    IL_0012: ret
  } // End of method System.Void Archive::_Ready()
  .method private hidebysig specialname instance default [GodotSharp]Godot.Label get_Registry() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x205C
    // Code size 36 (0x24)
    .maxstack 3
    .locals init(class [GodotSharp]Godot.Label V_0)
    IL_0000: ldarg.0
    IL_0001: ldfld class [GodotSharp]Godot.Label Archive::_registry
    IL_0006: dup
    IL_0007: brtrue.s     IL_0023
    IL_0009: pop
    IL_000a: ldarg.0
    IL_000b: ldarg.0
    IL_000c: ldstr "../HUD/RecordPanel/Record"
    IL_0011: call [GodotSharp]Godot.NodePath class [GodotSharp]Godot.NodePath::op_Implicit(string)
    IL_0016: call instance !!0 class [GodotSharp]Godot.Node::GetNodeOrNull<class [GodotSharp]Godot.Label>(Godot.NodePath)
    IL_001b: dup
    IL_001c: stloc.0
    IL_001d: stfld class [GodotSharp]Godot.Label Archive::_registry
    IL_0022: ldloc.0
    IL_0023: ret
  } // End of method Godot.Label Archive::get_Registry()
  .method private hidebysig instance default void OnBodyEntered(class [GodotSharp]Godot.Node3D body) cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x208C
    // Code size 51 (0x33)
    .maxstack 2
    .locals init(class [GodotSharp]Godot.Control V_0)
    IL_0000: ldarg.1
    IL_0001: isinst class Player
    IL_0006: brfalse.s     IL_000f
    IL_0008: call GameState class GameState::get_Instance()
    IL_000d: brtrue.s     IL_0010
    IL_000f: ret
    IL_0010: ldarg.0
    IL_0011: ldc.i4.1
    IL_0012: stfld bool Archive::_shown
    IL_0017: ldarg.0
    IL_0018: ldstr "../HUD/RecordPanel"
    IL_001d: call [GodotSharp]Godot.NodePath class [GodotSharp]Godot.NodePath::op_Implicit(string)
    IL_0022: call instance !!0 class [GodotSharp]Godot.Node::GetNodeOrNull<class [GodotSharp]Godot.Control>(Godot.NodePath)
    IL_0027: stloc.0
    IL_0028: ldloc.0
    IL_0029: brfalse.s     IL_0032
    IL_002b: ldloc.0
    IL_002c: ldc.i4.1
    IL_002d: callvirt instance void class [GodotSharp]Godot.CanvasItem::set_Visible(bool)
    IL_0032: ret
  } // End of method System.Void Archive::OnBodyEntered(Godot.Node3D)
  .method public hidebysig virtual instance default void _Process(double delta) cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x20CB
    // Code size 55 (0x37)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: ldfld bool Archive::_shown
    IL_0006: brfalse.s     IL_0036
    IL_0008: call GameState class GameState::get_Instance()
    IL_000d: brfalse.s     IL_0036
    IL_000f: ldarg.0
    IL_0010: call instance [GodotSharp]Godot.Label class Archive::get_Registry()
    IL_0015: brfalse.s     IL_0036
    IL_0017: ldarg.0
    IL_0018: call instance [GodotSharp]Godot.Label class Archive::get_Registry()
    IL_001d: ldstr "THE REGISTRY

"
    IL_0022: call GameState class GameState::get_Instance()
    IL_0027: callvirt instance string class GameState::UnsealRegistry()
    IL_002c: call string class string::Concat(string, string)
    IL_0031: callvirt instance void class [GodotSharp]Godot.Label::set_Text(string)
    IL_0036: ret
  } // End of method System.Void Archive::_Process(System.Double)
  .method hidebysig static default [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo> GetGodotMethodList() cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x2104
    // Code size 233 (0xE9)
    .maxstack 14
    .locals init()
    IL_0000: ldc.i4.3
    IL_0001: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::.ctor(int32)
    IL_0006: dup
    IL_0007: ldsfld class [GodotSharp]Godot.StringName Archive/MethodName::_Ready
    IL_000c: ldc.i4.0
    IL_000d: conv.i8
    IL_000e: ldstr ""
    IL_0013: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0018: ldc.i4.0
    IL_0019: conv.i8
    IL_001a: ldstr ""
    IL_001f: ldc.i4.6
    IL_0020: conv.i8
    IL_0021: ldc.i4.0
    IL_0022: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0027: ldc.i4.1
    IL_0028: conv.i8
    IL_0029: ldnull
    IL_002a: ldnull
    IL_002b: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_0030: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_0035: dup
    IL_0036: ldsfld class [GodotSharp]Godot.StringName Archive/MethodName::OnBodyEntered
    IL_003b: ldc.i4.0
    IL_003c: conv.i8
    IL_003d: ldstr ""
    IL_0042: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0047: ldc.i4.0
    IL_0048: conv.i8
    IL_0049: ldstr ""
    IL_004e: ldc.i4.6
    IL_004f: conv.i8
    IL_0050: ldc.i4.0
    IL_0051: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0056: ldc.i4.1
    IL_0057: conv.i8
    IL_0058: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_005d: dup
    IL_005e: ldc.i4.s 24
    IL_0060: conv.i8
    IL_0061: ldstr "body"
    IL_0066: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_006b: ldc.i4.0
    IL_006c: conv.i8
    IL_006d: ldstr ""
    IL_0072: ldc.i4.6
    IL_0073: conv.i8
    IL_0074: ldstr "Node3D"
    IL_0079: newobj instance void class [GodotSharp]Godot.StringName::.ctor(string)
    IL_007e: ldc.i4.0
    IL_007f: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, [GodotSharp]Godot.StringName, bool)
    IL_0084: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0089: ldnull
    IL_008a: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_008f: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_0094: dup
    IL_0095: ldsfld class [GodotSharp]Godot.StringName Archive/MethodName::_Process
    IL_009a: ldc.i4.0
    IL_009b: conv.i8
    IL_009c: ldstr ""
    IL_00a1: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_00a6: ldc.i4.0
    IL_00a7: conv.i8
    IL_00a8: ldstr ""
    IL_00ad: ldc.i4.6
    IL_00ae: conv.i8
    IL_00af: ldc.i4.0
    IL_00b0: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_00b5: ldc.i4.1
    IL_00b6: conv.i8
    IL_00b7: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_00bc: dup
    IL_00bd: ldc.i4.3
    IL_00be: conv.i8
    IL_00bf: ldstr "delta"
    IL_00c4: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_00c9: ldc.i4.0
    IL_00ca: conv.i8
    IL_00cb: ldstr ""
    IL_00d0: ldc.i4.6
    IL_00d1: conv.i8
    IL_00d2: ldc.i4.0
    IL_00d3: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_00d8: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_00dd: ldnull
    IL_00de: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_00e3: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_00e8: ret
  } // End of method System.Collections.Generic.List`1<Godot.Bridge.MethodInfo> Archive::GetGodotMethodList()
  .method hidebysig virtual instance default bool InvokeGodotClassMethod(requiredmodifier 'method', valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs args, byreference ret) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x21FC
    // Code size 149 (0x95)
    .maxstack 4
    .locals init()
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName Archive/MethodName::_Ready
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_0025
    IL_000d: ldarga.s class args
    IL_000f: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0014: brtrue.s     IL_0025
    IL_0016: ldarg.0
    IL_0017: callvirt instance void class [GodotSharp]Godot.Node::_Ready()
    IL_001c: ldarg.3
    IL_001d: initobj class Godot.NativeInterop.godot_variant
    IL_0023: ldc.i4.1
    IL_0024: ret
    IL_0025: ldarg.1
    IL_0026: ldsfld class [GodotSharp]Godot.StringName Archive/MethodName::OnBodyEntered
    IL_002b: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0030: brfalse.s     IL_0058
    IL_0032: ldarga.s class args
    IL_0034: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0039: ldc.i4.1
    IL_003a: bne.un.s     IL_0058
    IL_003c: ldarg.0
    IL_003d: ldarga.s class args
    IL_003f: ldc.i4.0
    IL_0040: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_0045: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<class [GodotSharp]Godot.Node3D>(Godot.NativeInterop.godot_variant&)
    IL_004a: call instance void class Archive::OnBodyEntered([GodotSharp]Godot.Node3D)
    IL_004f: ldarg.3
    IL_0050: initobj class Godot.NativeInterop.godot_variant
    IL_0056: ldc.i4.1
    IL_0057: ret
    IL_0058: ldarg.1
    IL_0059: ldsfld class [GodotSharp]Godot.StringName Archive/MethodName::_Process
    IL_005e: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0063: brfalse.s     IL_008b
    IL_0065: ldarga.s class args
    IL_0067: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_006c: ldc.i4.1
    IL_006d: bne.un.s     IL_008b
    IL_006f: ldarg.0
    IL_0070: ldarga.s class args
    IL_0072: ldc.i4.0
    IL_0073: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_0078: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<double>(Godot.NativeInterop.godot_variant&)
    IL_007d: callvirt instance void class [GodotSharp]Godot.Node::_Process(double)
    IL_0082: ldarg.3
    IL_0083: initobj class Godot.NativeInterop.godot_variant
    IL_0089: ldc.i4.1
    IL_008a: ret
    IL_008b: ldarg.0
    IL_008c: ldarg.1
    IL_008d: ldarg.2
    IL_008e: ldarg.3
    IL_008f: call instance bool class [GodotSharp]Godot.Area3D::InvokeGodotClassMethod(requiredmodifier, valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs, byreference)
    IL_0094: ret
  } // End of method System.Boolean Archive::InvokeGodotClassMethod(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute),Godot.NativeInterop.NativeVariantPtrArgs,Godot.NativeInterop.godot_variant&)
  .method hidebysig virtual instance default bool HasGodotClassMethod(requiredmodifier 'method') cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x229D
    // Code size 53 (0x35)
    .maxstack 8
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName Archive/MethodName::_Ready
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_000f
    IL_000d: ldc.i4.1
    IL_000e: ret
    IL_000f: ldarg.1
    IL_0010: ldsfld class [GodotSharp]Godot.StringName Archive/MethodName::OnBodyEntered
    IL_0015: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_001a: brfalse.s     IL_001e
    IL_001c: ldc.i4.1
    IL_001d: ret
    IL_001e: ldarg.1
    IL_001f: ldsfld class [GodotSharp]Godot.StringName Archive/MethodName::_Process
    IL_0024: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0029: brfalse.s     IL_002d
    IL_002b: ldc.i4.1
    IL_002c: ret
    IL_002d: ldarg.0
    IL_002e: ldarg.1
    IL_002f: call instance bool class [GodotSharp]Godot.Area3D::HasGodotClassMethod(requiredmodifier)
    IL_0034: ret
  } // End of method System.Boolean Archive::HasGodotClassMethod(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute))
  .method hidebysig virtual instance default bool SetGodotClassPropertyValue(requiredmodifier name, requiredmodifier 'value') cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    .param [2]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x22D3
    // Code size 63 (0x3F)
    .maxstack 8
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName Archive/PropertyName::_registry
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_001b
    IL_000d: ldarg.0
    IL_000e: ldarg.2
    IL_000f: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<class [GodotSharp]Godot.Label>(Godot.NativeInterop.godot_variant&)
    IL_0014: stfld class [GodotSharp]Godot.Label Archive::_registry
    IL_0019: ldc.i4.1
    IL_001a: ret
    IL_001b: ldarg.1
    IL_001c: ldsfld class [GodotSharp]Godot.StringName Archive/PropertyName::_shown
    IL_0021: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0026: brfalse.s     IL_0036
    IL_0028: ldarg.0
    IL_0029: ldarg.2
    IL_002a: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<bool>(Godot.NativeInterop.godot_variant&)
    IL_002f: stfld bool Archive::_shown
    IL_0034: ldc.i4.1
    IL_0035: ret
    IL_0036: ldarg.0
    IL_0037: ldarg.1
    IL_0038: ldarg.2
    IL_0039: call instance bool class [GodotSharp]Godot.GodotObject::SetGodotClassPropertyValue(requiredmodifier, requiredmodifier)
    IL_003e: ret
  } // End of method System.Boolean Archive::SetGodotClassPropertyValue(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute),Godot.NativeInterop.godot_variant& modreq(System.Runtime.InteropServices.InAttribute))
  .method hidebysig virtual instance default bool GetGodotClassPropertyValue(requiredmodifier name, byreference 'value') cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x2314
    // Code size 108 (0x6C)
    .maxstack 3
    .locals init(class [GodotSharp]Godot.Label V_0)
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName Archive/PropertyName::Registry
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_0023
    IL_000d: ldarg.2
    IL_000e: ldarg.0
    IL_000f: call instance [GodotSharp]Godot.Label class Archive::get_Registry()
    IL_0014: stloc.0
    IL_0015: ldloca.s class V_0
    IL_0017: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<class [GodotSharp]Godot.Label>(!!0&)
    IL_001c: stobj class Godot.NativeInterop.godot_variant
    IL_0021: ldc.i4.1
    IL_0022: ret
    IL_0023: ldarg.1
    IL_0024: ldsfld class [GodotSharp]Godot.StringName Archive/PropertyName::_registry
    IL_0029: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_002e: brfalse.s     IL_0043
    IL_0030: ldarg.2
    IL_0031: ldarg.0
    IL_0032: ldflda class [GodotSharp]Godot.Label Archive::_registry
    IL_0037: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<class [GodotSharp]Godot.Label>(!!0&)
    IL_003c: stobj class Godot.NativeInterop.godot_variant
    IL_0041: ldc.i4.1
    IL_0042: ret
    IL_0043: ldarg.1
    IL_0044: ldsfld class [GodotSharp]Godot.StringName Archive/PropertyName::_shown
    IL_0049: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_004e: brfalse.s     IL_0063
    IL_0050: ldarg.2
    IL_0051: ldarg.0
    IL_0052: ldflda bool Archive::_shown
    IL_0057: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<bool>(!!0&)
    IL_005c: stobj class Godot.NativeInterop.godot_variant
    IL_0061: ldc.i4.1
    IL_0062: ret
    IL_0063: ldarg.0
    IL_0064: ldarg.1
    IL_0065: ldarg.2
    IL_0066: call instance bool class [GodotSharp]Godot.GodotObject::GetGodotClassPropertyValue(requiredmodifier, byreference)
    IL_006b: ret
  } // End of method System.Boolean Archive::GetGodotClassPropertyValue(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute),Godot.NativeInterop.godot_variant&)
  .method hidebysig static default [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo> GetGodotPropertyList() cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x238C
    // Code size 104 (0x68)
    .maxstack 8
    .locals init()
    IL_0000: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_0005: dup
    IL_0006: ldc.i4.s 24
    IL_0008: conv.i8
    IL_0009: ldsfld class [GodotSharp]Godot.StringName Archive/PropertyName::_registry
    IL_000e: ldc.i4.0
    IL_000f: conv.i8
    IL_0010: ldstr ""
    IL_0015: ldc.i4 4096
    IL_001a: conv.i8
    IL_001b: ldc.i4.0
    IL_001c: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0021: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0026: dup
    IL_0027: ldc.i4.1
    IL_0028: conv.i8
    IL_0029: ldsfld class [GodotSharp]Godot.StringName Archive/PropertyName::_shown
    IL_002e: ldc.i4.0
    IL_002f: conv.i8
    IL_0030: ldstr ""
    IL_0035: ldc.i4 4096
    IL_003a: conv.i8
    IL_003b: ldc.i4.0
    IL_003c: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0041: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0046: dup
    IL_0047: ldc.i4.s 24
    IL_0049: conv.i8
    IL_004a: ldsfld class [GodotSharp]Godot.StringName Archive/PropertyName::Registry
    IL_004f: ldc.i4.0
    IL_0050: conv.i8
    IL_0051: ldstr ""
    IL_0056: ldc.i4 4096
    IL_005b: conv.i8
    IL_005c: ldc.i4.0
    IL_005d: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0062: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0067: ret
  } // End of method System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo> Archive::GetGodotPropertyList()
  .method hidebysig virtual instance default void SaveGodotObjectData(class [GodotSharp]Godot.Bridge.GodotSerializationInfo info) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x2400
    // Code size 52 (0x34)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: ldarg.1
    IL_0002: call instance void class [GodotSharp]Godot.GodotObject::SaveGodotObjectData([GodotSharp]Godot.Bridge.GodotSerializationInfo)
    IL_0007: ldarg.1
    IL_0008: ldsfld class [GodotSharp]Godot.StringName Archive/PropertyName::_registry
    IL_000d: ldarg.0
    IL_000e: ldflda class [GodotSharp]Godot.Label Archive::_registry
    IL_0013: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<class [GodotSharp]Godot.Label>(!!0&)
    IL_0018: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_001d: ldarg.1
    IL_001e: ldsfld class [GodotSharp]Godot.StringName Archive/PropertyName::_shown
    IL_0023: ldarg.0
    IL_0024: ldflda bool Archive::_shown
    IL_0029: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<bool>(!!0&)
    IL_002e: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_0033: ret
  } // End of method System.Void Archive::SaveGodotObjectData(Godot.Bridge.GodotSerializationInfo)
  .method hidebysig virtual instance default void RestoreGodotObjectData(class [GodotSharp]Godot.Bridge.GodotSerializationInfo info) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x2438
    // Code size 64 (0x40)
    .maxstack 3
    .locals init(valuetype [GodotSharp]Godot.Variant V_0, valuetype [GodotSharp]Godot.Variant V_1)
    IL_0000: ldarg.0
    IL_0001: ldarg.1
    IL_0002: call instance void class [GodotSharp]Godot.GodotObject::RestoreGodotObjectData([GodotSharp]Godot.Bridge.GodotSerializationInfo)
    IL_0007: ldarg.1
    IL_0008: ldsfld class [GodotSharp]Godot.StringName Archive/PropertyName::_registry
    IL_000d: ldloca.s class V_0
    IL_000f: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_0014: brfalse.s     IL_0023
    IL_0016: ldarg.0
    IL_0017: ldloca.s class V_0
    IL_0019: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<class [GodotSharp]Godot.Label>()
    IL_001e: stfld class [GodotSharp]Godot.Label Archive::_registry
    IL_0023: ldarg.1
    IL_0024: ldsfld class [GodotSharp]Godot.StringName Archive/PropertyName::_shown
    IL_0029: ldloca.s class V_1
    IL_002b: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_0030: brfalse.s     IL_003f
    IL_0032: ldarg.0
    IL_0033: ldloca.s class V_1
    IL_0035: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<bool>()
    IL_003a: stfld bool Archive::_shown
    IL_003f: ret
  } // End of method System.Void Archive::RestoreGodotObjectData(Godot.Bridge.GodotSerializationInfo)
  .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x2484
    // Code size 7 (0x7)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: call instance void class [GodotSharp]Godot.Area3D::.ctor()
    IL_0006: ret
  } // End of method System.Void Archive::.ctor()
  .property instance [GodotSharp]Godot.Label Registry ()
  {
    .get instance default [GodotSharp]Godot.Label Archive::get_Registry ()
  } // End of property Godot.Label Archive::Registry()

  .class nested public auto ansi beforefieldinit MethodName extends [GodotSharp]Godot.Area3D/MethodName
  {
    .field public static initonly class [GodotSharp]Godot.StringName _Ready
    .field public static initonly class [GodotSharp]Godot.StringName OnBodyEntered
    .field public static initonly class [GodotSharp]Godot.StringName _Process
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0x9CD4
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.Area3D/MethodName::.ctor()
      IL_0006: ret
    } // End of method System.Void Archive/MethodName::.ctor()
    .method private hidebysig specialname rtspecialname static default void .cctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0x9CDC
      // Code size 46 (0x2E)
      .maxstack 8
      IL_0000: ldstr "_Ready"
      IL_0005: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_000a: stsfld class [GodotSharp]Godot.StringName Archive/MethodName::_Ready
      IL_000f: ldstr "OnBodyEntered"
      IL_0014: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0019: stsfld class [GodotSharp]Godot.StringName Archive/MethodName::OnBodyEntered
      IL_001e: ldstr "_Process"
      IL_0023: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0028: stsfld class [GodotSharp]Godot.StringName Archive/MethodName::_Process
      IL_002d: ret
    } // End of method System.Void Archive/MethodName::.cctor()
  } // End of class Archive/MethodName

  .class nested public auto ansi beforefieldinit PropertyName extends [GodotSharp]Godot.Area3D/PropertyName
  {
    .field public static initonly class [GodotSharp]Godot.StringName Registry
    .field public static initonly class [GodotSharp]Godot.StringName _registry
    .field public static initonly class [GodotSharp]Godot.StringName _shown
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0x9D0B
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.Area3D/PropertyName::.ctor()
      IL_0006: ret
    } // End of method System.Void Archive/PropertyName::.ctor()
    .method private hidebysig specialname rtspecialname static default void .cctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0x9D13
      // Code size 46 (0x2E)
      .maxstack 8
      IL_0000: ldstr "Registry"
      IL_0005: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_000a: stsfld class [GodotSharp]Godot.StringName Archive/PropertyName::Registry
      IL_000f: ldstr "_registry"
      IL_0014: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0019: stsfld class [GodotSharp]Godot.StringName Archive/PropertyName::_registry
      IL_001e: ldstr "_shown"
      IL_0023: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0028: stsfld class [GodotSharp]Godot.StringName Archive/PropertyName::_shown
      IL_002d: ret
    } // End of method System.Void Archive/PropertyName::.cctor()
  } // End of class Archive/PropertyName

  .class nested public auto ansi beforefieldinit SignalName extends [GodotSharp]Godot.Area3D/SignalName
  {
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0x9D42
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.Area3D/SignalName::.ctor()
      IL_0006: ret
    } // End of method System.Void Archive/SignalName::.ctor()
  } // End of class Archive/SignalName
} // End of class Archive

.class public auto ansi beforefieldinit BridgeBuilder extends [GodotSharp]Godot.Node3D
{
  .custom instance void class [GodotSharp]Godot.ScriptPathAttribute::.ctor(string) = ( 01 00 1E 72 65 73 3A 2F 2F 73 63 72 69 70 74 73 2F 42 72 69 64 67 65 42 75 69 6C 64 65 72 2E 63 73 00 00 ) // ...res...scripts.BridgeBuilder.cs..
  .field public int32 TileCount
  .custom instance void class [GodotSharp]Godot.ExportAttribute::.ctor() = ( 01 00 00 00 00 00 00 00 00 00 00 00 00 ) // .............
  .field public single StartZ
  .custom instance void class [GodotSharp]Godot.ExportAttribute::.ctor() = ( 01 00 00 00 00 00 00 00 00 00 00 00 00 ) // .............
  .field public single Spacing
  .custom instance void class [GodotSharp]Godot.ExportAttribute::.ctor() = ( 01 00 00 00 00 00 00 00 00 00 00 00 00 ) // .............
  .field public valuetype [GodotSharp]Godot.Vector2 TileSize
  .custom instance void class [GodotSharp]Godot.ExportAttribute::.ctor() = ( 01 00 00 00 00 00 00 00 00 00 00 00 00 ) // .............
  .field private [GodotSharp]Godot.StaticBody3D[] _tiles
  .field private [GodotSharp]Godot.MeshInstance3D[] _meshes
  .field private uint64 _lastSeal
  .field private bool _lastAligned
  .method public hidebysig virtual instance default void _Ready() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x248C
    // Code size 372 (0x174)
    .maxstack 7
    .locals init(int32 V_0, class [GodotSharp]Godot.StaticBody3D V_1, class [GodotSharp]Godot.MeshInstance3D V_2, class [GodotSharp]Godot.StandardMaterial3D V_3, class [GodotSharp]Godot.CollisionShape3D V_4)
    IL_0000: ldarg.0
    IL_0001: ldarg.0
    IL_0002: ldfld int32 BridgeBuilder::TileCount
    IL_0007: newarr class Godot.StaticBody3D
    IL_000c: stfld [GodotSharp]Godot.StaticBody3D[] BridgeBuilder::_tiles
    IL_0011: ldarg.0
    IL_0012: ldarg.0
    IL_0013: ldfld int32 BridgeBuilder::TileCount
    IL_0018: newarr class Godot.MeshInstance3D
    IL_001d: stfld [GodotSharp]Godot.MeshInstance3D[] BridgeBuilder::_meshes
    IL_0022: ldc.i4.0
    IL_0023: stloc.0
    IL_0024: br     IL_014c
    IL_0029: newobj instance void class [GodotSharp]Godot.StaticBody3D::.ctor()
    IL_002e: stloc.1
    IL_002f: newobj instance void class [GodotSharp]Godot.MeshInstance3D::.ctor()
    IL_0034: dup
    IL_0035: newobj instance void class [GodotSharp]Godot.BoxMesh::.ctor()
    IL_003a: dup
    IL_003b: ldarg.0
    IL_003c: ldflda valuetype [GodotSharp]Godot.Vector2 BridgeBuilder::TileSize
    IL_0041: ldfld single valuetype [GodotSharp]Godot.Vector2::X
    IL_0046: ldc.r4 0.5
    IL_004b: ldarg.0
    IL_004c: ldflda valuetype [GodotSharp]Godot.Vector2 BridgeBuilder::TileSize
    IL_0051: ldfld single valuetype [GodotSharp]Godot.Vector2::Y
    IL_0056: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_005b: callvirt instance void class [GodotSharp]Godot.BoxMesh::set_Size(valuetype [GodotSharp]Godot.Vector3)
    IL_0060: callvirt instance void class [GodotSharp]Godot.MeshInstance3D::set_Mesh([GodotSharp]Godot.Mesh)
    IL_0065: stloc.2
    IL_0066: newobj instance void class [GodotSharp]Godot.StandardMaterial3D::.ctor()
    IL_006b: dup
    IL_006c: ldc.r4 0.3
    IL_0071: ldc.r4 0.26
    IL_0076: ldc.r4 0.22
    IL_007b: ldc.r4 1
    IL_0080: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_0085: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_AlbedoColor(valuetype [GodotSharp]Godot.Color)
    IL_008a: dup
    IL_008b: ldc.r4 0.1
    IL_0090: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_Metallic(single)
    IL_0095: dup
    IL_0096: ldc.r4 0.8
    IL_009b: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_Roughness(single)
    IL_00a0: dup
    IL_00a1: ldc.i4.1
    IL_00a2: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_EmissionEnabled(bool)
    IL_00a7: dup
    IL_00a8: ldc.r4 0.14
    IL_00ad: ldc.r4 0.08
    IL_00b2: ldc.r4 0.04
    IL_00b7: ldc.r4 1
    IL_00bc: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_00c1: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_Emission(valuetype [GodotSharp]Godot.Color)
    IL_00c6: stloc.3
    IL_00c7: ldloc.2
    IL_00c8: ldc.i4.0
    IL_00c9: ldloc.3
    IL_00ca: callvirt instance void class [GodotSharp]Godot.MeshInstance3D::SetSurfaceOverrideMaterial(int32, [GodotSharp]Godot.Material)
    IL_00cf: newobj instance void class [GodotSharp]Godot.CollisionShape3D::.ctor()
    IL_00d4: dup
    IL_00d5: ldstr "CollisionShape3D"
    IL_00da: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_00df: callvirt instance void class [GodotSharp]Godot.Node::set_Name([GodotSharp]Godot.StringName)
    IL_00e4: dup
    IL_00e5: newobj instance void class [GodotSharp]Godot.BoxShape3D::.ctor()
    IL_00ea: dup
    IL_00eb: ldarg.0
    IL_00ec: ldflda valuetype [GodotSharp]Godot.Vector2 BridgeBuilder::TileSize
    IL_00f1: ldfld single valuetype [GodotSharp]Godot.Vector2::X
    IL_00f6: ldc.r4 0.5
    IL_00fb: ldarg.0
    IL_00fc: ldflda valuetype [GodotSharp]Godot.Vector2 BridgeBuilder::TileSize
    IL_0101: ldfld single valuetype [GodotSharp]Godot.Vector2::Y
    IL_0106: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_010b: callvirt instance void class [GodotSharp]Godot.BoxShape3D::set_Size(valuetype [GodotSharp]Godot.Vector3)
    IL_0110: callvirt instance void class [GodotSharp]Godot.CollisionShape3D::set_Shape([GodotSharp]Godot.Shape3D)
    IL_0115: stloc.s class V_4
    IL_0117: ldloc.1
    IL_0118: ldloc.2
    IL_0119: ldc.i4.0
    IL_011a: ldc.i4.0
    IL_011b: conv.i8
    IL_011c: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0121: ldloc.1
    IL_0122: ldloc.s class V_4
    IL_0124: ldc.i4.0
    IL_0125: ldc.i4.0
    IL_0126: conv.i8
    IL_0127: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_012c: ldarg.0
    IL_012d: ldloc.1
    IL_012e: ldc.i4.0
    IL_012f: ldc.i4.0
    IL_0130: conv.i8
    IL_0131: call instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0136: ldarg.0
    IL_0137: ldfld [GodotSharp]Godot.StaticBody3D[] BridgeBuilder::_tiles
    IL_013c: ldloc.0
    IL_013d: ldloc.1
    IL_013e: stelem.ref
    IL_013f: ldarg.0
    IL_0140: ldfld [GodotSharp]Godot.MeshInstance3D[] BridgeBuilder::_meshes
    IL_0145: ldloc.0
    IL_0146: ldloc.2
    IL_0147: stelem.ref
    IL_0148: ldloc.0
    IL_0149: ldc.i4.1
    IL_014a: add
    IL_014b: stloc.0
    IL_014c: ldloc.0
    IL_014d: ldarg.0
    IL_014e: ldfld int32 BridgeBuilder::TileCount
    IL_0153: blt     IL_0029
    IL_0158: ldarg.0
    IL_0159: call GameState class GameState::get_Instance()
    IL_015e: brtrue.s     IL_0164
    IL_0160: ldc.i4.0
    IL_0161: conv.i8
    IL_0162: br.s     IL_016e
    IL_0164: call GameState class GameState::get_Instance()
    IL_0169: ldfld uint64 GameState::WorldSeal
    IL_016e: call instance void class BridgeBuilder::Rebuild(uint64)
    IL_0173: ret
  } // End of method System.Void BridgeBuilder::_Ready()
  .method public hidebysig virtual instance default void _Process(double delta) cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x260C
    // Code size 37 (0x25)
    .maxstack 2
    .locals init(class GameState V_0)
    IL_0000: call GameState class GameState::get_Instance()
    IL_0005: stloc.0
    IL_0006: ldloc.0
    IL_0007: brtrue.s     IL_000a
    IL_0009: ret
    IL_000a: ldloc.0
    IL_000b: ldfld uint64 GameState::WorldSeal
    IL_0010: ldarg.0
    IL_0011: ldfld uint64 BridgeBuilder::_lastSeal
    IL_0016: beq.s     IL_0024
    IL_0018: ldarg.0
    IL_0019: ldloc.0
    IL_001a: ldfld uint64 GameState::WorldSeal
    IL_001f: call instance void class BridgeBuilder::Rebuild(uint64)
    IL_0024: ret
  } // End of method System.Void BridgeBuilder::_Process(System.Double)
  .method private hidebysig instance default void Rebuild(uint64 seal) cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x2640
    // Code size 463 (0x1CF)
    .maxstack 5
    .locals init(bool V_0, int32 V_1, class [GodotSharp]Godot.StaticBody3D V_2, class [GodotSharp]Godot.StandardMaterial3D V_3, single V_4, bool V_5, single V_6, single V_7, single V_8, single V_9)
    IL_0000: ldarg.0
    IL_0001: ldarg.1
    IL_0002: stfld uint64 BridgeBuilder::_lastSeal
    IL_0007: ldarg.1
    IL_0008: ldc.i8 -2764723033133996666
    IL_0011: ceq
    IL_0013: stloc.0
    IL_0014: ldarg.0
    IL_0015: ldloc.0
    IL_0016: stfld bool BridgeBuilder::_lastAligned
    IL_001b: ldc.i4.0
    IL_001c: stloc.1
    IL_001d: br     IL_01c2
    IL_0022: ldarg.0
    IL_0023: ldfld [GodotSharp]Godot.StaticBody3D[] BridgeBuilder::_tiles
    IL_0028: ldloc.1
    IL_0029: ldelem.ref
    IL_002a: stloc.2
    IL_002b: ldarg.0
    IL_002c: ldfld [GodotSharp]Godot.MeshInstance3D[] BridgeBuilder::_meshes
    IL_0031: ldloc.1
    IL_0032: ldelem.ref
    IL_0033: ldc.i4.0
    IL_0034: callvirt instance [GodotSharp]Godot.Material class [GodotSharp]Godot.MeshInstance3D::GetSurfaceOverrideMaterial(int32)
    IL_0039: castclass class Godot.StandardMaterial3D
    IL_003e: stloc.3
    IL_003f: ldarg.0
    IL_0040: ldfld single BridgeBuilder::StartZ
    IL_0045: ldloc.1
    IL_0046: conv.r4
    IL_0047: ldarg.0
    IL_0048: ldfld single BridgeBuilder::Spacing
    IL_004d: mul
    IL_004e: add
    IL_004f: stloc.s class V_4
    IL_0051: ldloc.0
    IL_0052: brfalse.s     IL_00bc
    IL_0054: ldloc.2
    IL_0055: ldc.r4 0
    IL_005a: ldc.r4 0
    IL_005f: ldloc.s class V_4
    IL_0061: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0066: callvirt instance void class [GodotSharp]Godot.Node3D::set_Position(valuetype [GodotSharp]Godot.Vector3)
    IL_006b: ldloc.2
    IL_006c: ldc.i4.1
    IL_006d: callvirt instance void class [GodotSharp]Godot.Node3D::set_Visible(bool)
    IL_0072: ldloc.2
    IL_0073: ldc.i4.1
    IL_0074: call void class BridgeBuilder::SetCollision([GodotSharp]Godot.StaticBody3D, bool)
    IL_0079: ldloc.3
    IL_007a: ldc.r4 0.85
    IL_007f: ldc.r4 0.72
    IL_0084: ldc.r4 0.35
    IL_0089: ldc.r4 1
    IL_008e: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_0093: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_AlbedoColor(valuetype [GodotSharp]Godot.Color)
    IL_0098: ldloc.3
    IL_0099: ldc.r4 0.9
    IL_009e: ldc.r4 0.65
    IL_00a3: ldc.r4 0.2
    IL_00a8: ldc.r4 1
    IL_00ad: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_00b2: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_Emission(valuetype [GodotSharp]Godot.Color)
    IL_00b7: br     IL_01be
    IL_00bc: ldarg.1
    IL_00bd: ldloc.1
    IL_00be: call uint64 class BridgeBuilder::TileHash(uint64, int32)
    IL_00c3: dup
    IL_00c4: ldc.i4.7
    IL_00c5: conv.i8
    IL_00c6: and
    IL_00c7: ldc.i4.0
    IL_00c8: conv.i8
    IL_00c9: cgt.un
    IL_00cb: stloc.s class V_5
    IL_00cd: dup
    IL_00ce: ldc.i4.4
    IL_00cf: shr.un
    IL_00d0: ldc.i4 255
    IL_00d5: conv.i8
    IL_00d6: and
    IL_00d7: conv.i4
    IL_00d8: ldc.i4 128
    IL_00dd: sub
    IL_00de: conv.r4
    IL_00df: ldc.r4 128
    IL_00e4: div
    IL_00e5: ldc.r4 7
    IL_00ea: mul
    IL_00eb: stloc.s class V_6
    IL_00ed: dup
    IL_00ee: ldc.i4.s 12
    IL_00f0: shr.un
    IL_00f1: ldc.i4 255
    IL_00f6: conv.i8
    IL_00f7: and
    IL_00f8: conv.i4
    IL_00f9: ldc.i4 128
    IL_00fe: sub
    IL_00ff: conv.r4
    IL_0100: ldc.r4 128
    IL_0105: div
    IL_0106: stloc.s class V_7
    IL_0108: dup
    IL_0109: ldc.i4.s 20
    IL_010b: shr.un
    IL_010c: ldc.i4.3
    IL_010d: conv.i8
    IL_010e: and
    IL_010f: brfalse.s     IL_011b
    IL_0111: ldloc.s class V_7
    IL_0113: ldc.r4 2.2
    IL_0118: mul
    IL_0119: br.s     IL_0120
    IL_011b: ldc.r4 -24
    IL_0120: stloc.s class V_8
    IL_0122: ldloc.2
    IL_0123: ldloc.s class V_6
    IL_0125: ldloc.s class V_8
    IL_0127: ldloc.s class V_4
    IL_0129: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_012e: callvirt instance void class [GodotSharp]Godot.Node3D::set_Position(valuetype [GodotSharp]Godot.Vector3)
    IL_0133: ldloc.2
    IL_0134: ldloc.s class V_5
    IL_0136: callvirt instance void class [GodotSharp]Godot.Node3D::set_Visible(bool)
    IL_013b: ldloc.2
    IL_013c: ldloc.s class V_5
    IL_013e: brfalse.s     IL_014b
    IL_0140: ldloc.s class V_8
    IL_0142: ldc.r4 -10
    IL_0147: cgt
    IL_0149: br.s     IL_014c
    IL_014b: ldc.i4.0
    IL_014c: call void class BridgeBuilder::SetCollision([GodotSharp]Godot.StaticBody3D, bool)
    IL_0151: ldc.i4.s 24
    IL_0153: shr.un
    IL_0154: ldc.i4 255
    IL_0159: conv.i8
    IL_015a: and
    IL_015b: conv.r.un
    IL_015c: conv.r4
    IL_015d: ldc.r4 255
    IL_0162: div
    IL_0163: stloc.s class V_9
    IL_0165: ldloc.3
    IL_0166: ldc.r4 0.3
    IL_016b: ldloc.s class V_9
    IL_016d: ldc.r4 0.12
    IL_0172: mul
    IL_0173: add
    IL_0174: ldc.r4 0.25
    IL_0179: ldc.r4 0.2
    IL_017e: ldc.r4 1
    IL_0183: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_0188: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_AlbedoColor(valuetype [GodotSharp]Godot.Color)
    IL_018d: ldloc.3
    IL_018e: ldc.r4 0.1
    IL_0193: ldloc.s class V_9
    IL_0195: ldc.r4 0.25
    IL_019a: mul
    IL_019b: add
    IL_019c: ldc.r4 0.05
    IL_01a1: ldloc.s class V_9
    IL_01a3: ldc.r4 0.06
    IL_01a8: mul
    IL_01a9: add
    IL_01aa: ldc.r4 0.02
    IL_01af: ldc.r4 1
    IL_01b4: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_01b9: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_Emission(valuetype [GodotSharp]Godot.Color)
    IL_01be: ldloc.1
    IL_01bf: ldc.i4.1
    IL_01c0: add
    IL_01c1: stloc.1
    IL_01c2: ldloc.1
    IL_01c3: ldarg.0
    IL_01c4: ldfld int32 BridgeBuilder::TileCount
    IL_01c9: blt     IL_0022
    IL_01ce: ret
  } // End of method System.Void BridgeBuilder::Rebuild(System.UInt64)
  .method private hidebysig static default void SetCollision(class [GodotSharp]Godot.StaticBody3D body, bool on) cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x281C
    // Code size 41 (0x29)
    .maxstack 3
    .locals init(class [GodotSharp]Godot.CollisionShape3D V_0)
    IL_0000: ldarg.0
    IL_0001: ldarg.1
    IL_0002: ldc.i4.0
    IL_0003: cgt.un
    IL_0005: callvirt instance void class [GodotSharp]Godot.CollisionObject3D::set_CollisionLayer(uint32)
    IL_000a: ldarg.0
    IL_000b: ldstr "CollisionShape3D"
    IL_0010: call [GodotSharp]Godot.NodePath class [GodotSharp]Godot.NodePath::op_Implicit(string)
    IL_0015: callvirt instance !!0 class [GodotSharp]Godot.Node::GetNodeOrNull<class [GodotSharp]Godot.CollisionShape3D>(Godot.NodePath)
    IL_001a: stloc.0
    IL_001b: ldloc.0
    IL_001c: brfalse.s     IL_0028
    IL_001e: ldloc.0
    IL_001f: ldarg.1
    IL_0020: ldc.i4.0
    IL_0021: ceq
    IL_0023: callvirt instance void class [GodotSharp]Godot.CollisionShape3D::set_Disabled(bool)
    IL_0028: ret
  } // End of method System.Void BridgeBuilder::SetCollision(Godot.StaticBody3D,System.Boolean)
  .method private hidebysig static default uint64 TileHash(uint64 seal, int32 i) cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x2851
    // Code size 22 (0x16)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: ldc.i8 -3335678366873096957
    IL_000a: ldarg.1
    IL_000b: ldc.i4.1
    IL_000c: add
    IL_000d: conv.i8
    IL_000e: mul
    IL_000f: xor
    IL_0010: call uint64 class GameState::Mix(uint64)
    IL_0015: ret
  } // End of method System.UInt64 BridgeBuilder::TileHash(System.UInt64,System.Int32)
  .method public hidebysig specialname instance default bool get_Aligned() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x2868
    // Code size 7 (0x7)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: ldfld bool BridgeBuilder::_lastAligned
    IL_0006: ret
  } // End of method System.Boolean BridgeBuilder::get_Aligned()
  .method hidebysig static default [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo> GetGodotMethodList() cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x2870
    // Code size 469 (0x1D5)
    .maxstack 14
    .locals init()
    IL_0000: ldc.i4.5
    IL_0001: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::.ctor(int32)
    IL_0006: dup
    IL_0007: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/MethodName::_Ready
    IL_000c: ldc.i4.0
    IL_000d: conv.i8
    IL_000e: ldstr ""
    IL_0013: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0018: ldc.i4.0
    IL_0019: conv.i8
    IL_001a: ldstr ""
    IL_001f: ldc.i4.6
    IL_0020: conv.i8
    IL_0021: ldc.i4.0
    IL_0022: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0027: ldc.i4.1
    IL_0028: conv.i8
    IL_0029: ldnull
    IL_002a: ldnull
    IL_002b: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_0030: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_0035: dup
    IL_0036: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/MethodName::_Process
    IL_003b: ldc.i4.0
    IL_003c: conv.i8
    IL_003d: ldstr ""
    IL_0042: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0047: ldc.i4.0
    IL_0048: conv.i8
    IL_0049: ldstr ""
    IL_004e: ldc.i4.6
    IL_004f: conv.i8
    IL_0050: ldc.i4.0
    IL_0051: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0056: ldc.i4.1
    IL_0057: conv.i8
    IL_0058: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_005d: dup
    IL_005e: ldc.i4.3
    IL_005f: conv.i8
    IL_0060: ldstr "delta"
    IL_0065: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_006a: ldc.i4.0
    IL_006b: conv.i8
    IL_006c: ldstr ""
    IL_0071: ldc.i4.6
    IL_0072: conv.i8
    IL_0073: ldc.i4.0
    IL_0074: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0079: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_007e: ldnull
    IL_007f: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_0084: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_0089: dup
    IL_008a: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/MethodName::Rebuild
    IL_008f: ldc.i4.0
    IL_0090: conv.i8
    IL_0091: ldstr ""
    IL_0096: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_009b: ldc.i4.0
    IL_009c: conv.i8
    IL_009d: ldstr ""
    IL_00a2: ldc.i4.6
    IL_00a3: conv.i8
    IL_00a4: ldc.i4.0
    IL_00a5: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_00aa: ldc.i4.1
    IL_00ab: conv.i8
    IL_00ac: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_00b1: dup
    IL_00b2: ldc.i4.2
    IL_00b3: conv.i8
    IL_00b4: ldstr "seal"
    IL_00b9: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_00be: ldc.i4.0
    IL_00bf: conv.i8
    IL_00c0: ldstr ""
    IL_00c5: ldc.i4.6
    IL_00c6: conv.i8
    IL_00c7: ldc.i4.0
    IL_00c8: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_00cd: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_00d2: ldnull
    IL_00d3: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_00d8: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_00dd: dup
    IL_00de: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/MethodName::SetCollision
    IL_00e3: ldc.i4.0
    IL_00e4: conv.i8
    IL_00e5: ldstr ""
    IL_00ea: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_00ef: ldc.i4.0
    IL_00f0: conv.i8
    IL_00f1: ldstr ""
    IL_00f6: ldc.i4.6
    IL_00f7: conv.i8
    IL_00f8: ldc.i4.0
    IL_00f9: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_00fe: ldc.i4.s 33
    IL_0100: conv.i8
    IL_0101: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_0106: dup
    IL_0107: ldc.i4.s 24
    IL_0109: conv.i8
    IL_010a: ldstr "body"
    IL_010f: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0114: ldc.i4.0
    IL_0115: conv.i8
    IL_0116: ldstr ""
    IL_011b: ldc.i4.6
    IL_011c: conv.i8
    IL_011d: ldstr "StaticBody3D"
    IL_0122: newobj instance void class [GodotSharp]Godot.StringName::.ctor(string)
    IL_0127: ldc.i4.0
    IL_0128: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, [GodotSharp]Godot.StringName, bool)
    IL_012d: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0132: dup
    IL_0133: ldc.i4.1
    IL_0134: conv.i8
    IL_0135: ldstr "on"
    IL_013a: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_013f: ldc.i4.0
    IL_0140: conv.i8
    IL_0141: ldstr ""
    IL_0146: ldc.i4.6
    IL_0147: conv.i8
    IL_0148: ldc.i4.0
    IL_0149: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_014e: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0153: ldnull
    IL_0154: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_0159: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_015e: dup
    IL_015f: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/MethodName::TileHash
    IL_0164: ldc.i4.2
    IL_0165: conv.i8
    IL_0166: ldstr ""
    IL_016b: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0170: ldc.i4.0
    IL_0171: conv.i8
    IL_0172: ldstr ""
    IL_0177: ldc.i4.6
    IL_0178: conv.i8
    IL_0179: ldc.i4.0
    IL_017a: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_017f: ldc.i4.s 33
    IL_0181: conv.i8
    IL_0182: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_0187: dup
    IL_0188: ldc.i4.2
    IL_0189: conv.i8
    IL_018a: ldstr "seal"
    IL_018f: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0194: ldc.i4.0
    IL_0195: conv.i8
    IL_0196: ldstr ""
    IL_019b: ldc.i4.6
    IL_019c: conv.i8
    IL_019d: ldc.i4.0
    IL_019e: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_01a3: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_01a8: dup
    IL_01a9: ldc.i4.2
    IL_01aa: conv.i8
    IL_01ab: ldstr "i"
    IL_01b0: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_01b5: ldc.i4.0
    IL_01b6: conv.i8
    IL_01b7: ldstr ""
    IL_01bc: ldc.i4.6
    IL_01bd: conv.i8
    IL_01be: ldc.i4.0
    IL_01bf: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_01c4: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_01c9: ldnull
    IL_01ca: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_01cf: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_01d4: ret
  } // End of method System.Collections.Generic.List`1<Godot.Bridge.MethodInfo> BridgeBuilder::GetGodotMethodList()
  .method hidebysig virtual instance default bool InvokeGodotClassMethod(requiredmodifier 'method', valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs args, byreference ret) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x2A54
    // Code size 282 (0x11A)
    .maxstack 4
    .locals init(uint64 V_0)
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/MethodName::_Ready
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_0025
    IL_000d: ldarga.s class args
    IL_000f: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0014: brtrue.s     IL_0025
    IL_0016: ldarg.0
    IL_0017: callvirt instance void class [GodotSharp]Godot.Node::_Ready()
    IL_001c: ldarg.3
    IL_001d: initobj class Godot.NativeInterop.godot_variant
    IL_0023: ldc.i4.1
    IL_0024: ret
    IL_0025: ldarg.1
    IL_0026: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/MethodName::_Process
    IL_002b: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0030: brfalse.s     IL_0058
    IL_0032: ldarga.s class args
    IL_0034: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0039: ldc.i4.1
    IL_003a: bne.un.s     IL_0058
    IL_003c: ldarg.0
    IL_003d: ldarga.s class args
    IL_003f: ldc.i4.0
    IL_0040: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_0045: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<double>(Godot.NativeInterop.godot_variant&)
    IL_004a: callvirt instance void class [GodotSharp]Godot.Node::_Process(double)
    IL_004f: ldarg.3
    IL_0050: initobj class Godot.NativeInterop.godot_variant
    IL_0056: ldc.i4.1
    IL_0057: ret
    IL_0058: ldarg.1
    IL_0059: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/MethodName::Rebuild
    IL_005e: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0063: brfalse.s     IL_008b
    IL_0065: ldarga.s class args
    IL_0067: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_006c: ldc.i4.1
    IL_006d: bne.un.s     IL_008b
    IL_006f: ldarg.0
    IL_0070: ldarga.s class args
    IL_0072: ldc.i4.0
    IL_0073: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_0078: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<uint64>(Godot.NativeInterop.godot_variant&)
    IL_007d: call instance void class BridgeBuilder::Rebuild(uint64)
    IL_0082: ldarg.3
    IL_0083: initobj class Godot.NativeInterop.godot_variant
    IL_0089: ldc.i4.1
    IL_008a: ret
    IL_008b: ldarg.1
    IL_008c: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/MethodName::SetCollision
    IL_0091: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0096: brfalse.s     IL_00ca
    IL_0098: ldarga.s class args
    IL_009a: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_009f: ldc.i4.2
    IL_00a0: bne.un.s     IL_00ca
    IL_00a2: ldarga.s class args
    IL_00a4: ldc.i4.0
    IL_00a5: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_00aa: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<class [GodotSharp]Godot.StaticBody3D>(Godot.NativeInterop.godot_variant&)
    IL_00af: ldarga.s class args
    IL_00b1: ldc.i4.1
    IL_00b2: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_00b7: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<bool>(Godot.NativeInterop.godot_variant&)
    IL_00bc: call void class BridgeBuilder::SetCollision([GodotSharp]Godot.StaticBody3D, bool)
    IL_00c1: ldarg.3
    IL_00c2: initobj class Godot.NativeInterop.godot_variant
    IL_00c8: ldc.i4.1
    IL_00c9: ret
    IL_00ca: ldarg.1
    IL_00cb: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/MethodName::TileHash
    IL_00d0: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_00d5: brfalse.s     IL_0110
    IL_00d7: ldarga.s class args
    IL_00d9: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_00de: ldc.i4.2
    IL_00df: bne.un.s     IL_0110
    IL_00e1: ldarga.s class args
    IL_00e3: ldc.i4.0
    IL_00e4: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_00e9: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<uint64>(Godot.NativeInterop.godot_variant&)
    IL_00ee: ldarga.s class args
    IL_00f0: ldc.i4.1
    IL_00f1: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_00f6: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<int32>(Godot.NativeInterop.godot_variant&)
    IL_00fb: call uint64 class BridgeBuilder::TileHash(uint64, int32)
    IL_0100: stloc.0
    IL_0101: ldarg.3
    IL_0102: ldloca.s class V_0
    IL_0104: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<uint64>(!!0&)
    IL_0109: stobj class Godot.NativeInterop.godot_variant
    IL_010e: ldc.i4.1
    IL_010f: ret
    IL_0110: ldarg.0
    IL_0111: ldarg.1
    IL_0112: ldarg.2
    IL_0113: ldarg.3
    IL_0114: call instance bool class [GodotSharp]Godot.Node3D::InvokeGodotClassMethod(requiredmodifier, valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs, byreference)
    IL_0119: ret
  } // End of method System.Boolean BridgeBuilder::InvokeGodotClassMethod(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute),Godot.NativeInterop.NativeVariantPtrArgs,Godot.NativeInterop.godot_variant&)
  .method hidebysig static default bool InvokeGodotClassStaticMethod(byreference 'method', valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs args, byreference ret) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x2B7C
    // Code size 142 (0x8E)
    .maxstack 3
    .locals init(uint64 V_0)
    IL_0000: ldarg.0
    IL_0001: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/MethodName::SetCollision
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_003f
    IL_000d: ldarga.s class args
    IL_000f: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0014: ldc.i4.2
    IL_0015: bne.un.s     IL_003f
    IL_0017: ldarga.s class args
    IL_0019: ldc.i4.0
    IL_001a: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_001f: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<class [GodotSharp]Godot.StaticBody3D>(Godot.NativeInterop.godot_variant&)
    IL_0024: ldarga.s class args
    IL_0026: ldc.i4.1
    IL_0027: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_002c: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<bool>(Godot.NativeInterop.godot_variant&)
    IL_0031: call void class BridgeBuilder::SetCollision([GodotSharp]Godot.StaticBody3D, bool)
    IL_0036: ldarg.2
    IL_0037: initobj class Godot.NativeInterop.godot_variant
    IL_003d: ldc.i4.1
    IL_003e: ret
    IL_003f: ldarg.0
    IL_0040: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/MethodName::TileHash
    IL_0045: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_004a: brfalse.s     IL_0085
    IL_004c: ldarga.s class args
    IL_004e: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0053: ldc.i4.2
    IL_0054: bne.un.s     IL_0085
    IL_0056: ldarga.s class args
    IL_0058: ldc.i4.0
    IL_0059: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_005e: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<uint64>(Godot.NativeInterop.godot_variant&)
    IL_0063: ldarga.s class args
    IL_0065: ldc.i4.1
    IL_0066: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_006b: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<int32>(Godot.NativeInterop.godot_variant&)
    IL_0070: call uint64 class BridgeBuilder::TileHash(uint64, int32)
    IL_0075: stloc.0
    IL_0076: ldarg.2
    IL_0077: ldloca.s class V_0
    IL_0079: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<uint64>(!!0&)
    IL_007e: stobj class Godot.NativeInterop.godot_variant
    IL_0083: ldc.i4.1
    IL_0084: ret
    IL_0085: ldarg.2
    IL_0086: initobj class Godot.NativeInterop.godot_variant
    IL_008c: ldc.i4.0
    IL_008d: ret
  } // End of method System.Boolean BridgeBuilder::InvokeGodotClassStaticMethod(Godot.NativeInterop.godot_string_name&,Godot.NativeInterop.NativeVariantPtrArgs,Godot.NativeInterop.godot_variant&)
  .method hidebysig virtual instance default bool HasGodotClassMethod(requiredmodifier 'method') cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x2C18
    // Code size 83 (0x53)
    .maxstack 2
    .locals init()
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/MethodName::_Ready
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_000f
    IL_000d: ldc.i4.1
    IL_000e: ret
    IL_000f: ldarg.1
    IL_0010: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/MethodName::_Process
    IL_0015: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_001a: brfalse.s     IL_001e
    IL_001c: ldc.i4.1
    IL_001d: ret
    IL_001e: ldarg.1
    IL_001f: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/MethodName::Rebuild
    IL_0024: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0029: brfalse.s     IL_002d
    IL_002b: ldc.i4.1
    IL_002c: ret
    IL_002d: ldarg.1
    IL_002e: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/MethodName::SetCollision
    IL_0033: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0038: brfalse.s     IL_003c
    IL_003a: ldc.i4.1
    IL_003b: ret
    IL_003c: ldarg.1
    IL_003d: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/MethodName::TileHash
    IL_0042: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0047: brfalse.s     IL_004b
    IL_0049: ldc.i4.1
    IL_004a: ret
    IL_004b: ldarg.0
    IL_004c: ldarg.1
    IL_004d: call instance bool class [GodotSharp]Godot.Node3D::HasGodotClassMethod(requiredmodifier)
    IL_0052: ret
  } // End of method System.Boolean BridgeBuilder::HasGodotClassMethod(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute))
  .method hidebysig virtual instance default bool SetGodotClassPropertyValue(requiredmodifier name, requiredmodifier 'value') cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    .param [2]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x2C78
    // Code size 225 (0xE1)
    .maxstack 3
    .locals init()
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::TileCount
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_001b
    IL_000d: ldarg.0
    IL_000e: ldarg.2
    IL_000f: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<int32>(Godot.NativeInterop.godot_variant&)
    IL_0014: stfld int32 BridgeBuilder::TileCount
    IL_0019: ldc.i4.1
    IL_001a: ret
    IL_001b: ldarg.1
    IL_001c: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::StartZ
    IL_0021: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0026: brfalse.s     IL_0036
    IL_0028: ldarg.0
    IL_0029: ldarg.2
    IL_002a: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<single>(Godot.NativeInterop.godot_variant&)
    IL_002f: stfld single BridgeBuilder::StartZ
    IL_0034: ldc.i4.1
    IL_0035: ret
    IL_0036: ldarg.1
    IL_0037: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::Spacing
    IL_003c: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0041: brfalse.s     IL_0051
    IL_0043: ldarg.0
    IL_0044: ldarg.2
    IL_0045: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<single>(Godot.NativeInterop.godot_variant&)
    IL_004a: stfld single BridgeBuilder::Spacing
    IL_004f: ldc.i4.1
    IL_0050: ret
    IL_0051: ldarg.1
    IL_0052: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::TileSize
    IL_0057: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_005c: brfalse.s     IL_006c
    IL_005e: ldarg.0
    IL_005f: ldarg.2
    IL_0060: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<valuetype [GodotSharp]Godot.Vector2>(Godot.NativeInterop.godot_variant&)
    IL_0065: stfld valuetype [GodotSharp]Godot.Vector2 BridgeBuilder::TileSize
    IL_006a: ldc.i4.1
    IL_006b: ret
    IL_006c: ldarg.1
    IL_006d: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::_tiles
    IL_0072: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0077: brfalse.s     IL_0087
    IL_0079: ldarg.0
    IL_007a: ldarg.2
    IL_007b: call !!0[] class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertToSystemArrayOfGodotObject<class [GodotSharp]Godot.StaticBody3D>(Godot.NativeInterop.godot_variant&)
    IL_0080: stfld [GodotSharp]Godot.StaticBody3D[] BridgeBuilder::_tiles
    IL_0085: ldc.i4.1
    IL_0086: ret
    IL_0087: ldarg.1
    IL_0088: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::_meshes
    IL_008d: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0092: brfalse.s     IL_00a2
    IL_0094: ldarg.0
    IL_0095: ldarg.2
    IL_0096: call !!0[] class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertToSystemArrayOfGodotObject<class [GodotSharp]Godot.MeshInstance3D>(Godot.NativeInterop.godot_variant&)
    IL_009b: stfld [GodotSharp]Godot.MeshInstance3D[] BridgeBuilder::_meshes
    IL_00a0: ldc.i4.1
    IL_00a1: ret
    IL_00a2: ldarg.1
    IL_00a3: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::_lastSeal
    IL_00a8: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_00ad: brfalse.s     IL_00bd
    IL_00af: ldarg.0
    IL_00b0: ldarg.2
    IL_00b1: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<uint64>(Godot.NativeInterop.godot_variant&)
    IL_00b6: stfld uint64 BridgeBuilder::_lastSeal
    IL_00bb: ldc.i4.1
    IL_00bc: ret
    IL_00bd: ldarg.1
    IL_00be: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::_lastAligned
    IL_00c3: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_00c8: brfalse.s     IL_00d8
    IL_00ca: ldarg.0
    IL_00cb: ldarg.2
    IL_00cc: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<bool>(Godot.NativeInterop.godot_variant&)
    IL_00d1: stfld bool BridgeBuilder::_lastAligned
    IL_00d6: ldc.i4.1
    IL_00d7: ret
    IL_00d8: ldarg.0
    IL_00d9: ldarg.1
    IL_00da: ldarg.2
    IL_00db: call instance bool class [GodotSharp]Godot.GodotObject::SetGodotClassPropertyValue(requiredmodifier, requiredmodifier)
    IL_00e0: ret
  } // End of method System.Boolean BridgeBuilder::SetGodotClassPropertyValue(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute),Godot.NativeInterop.godot_variant& modreq(System.Runtime.InteropServices.InAttribute))
  .method hidebysig virtual instance default bool GetGodotClassPropertyValue(requiredmodifier name, byreference 'value') cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x2D68
    // Code size 304 (0x130)
    .maxstack 3
    .locals init(bool V_0, [GodotSharp]Godot.GodotObject[] V_1)
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::Aligned
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_0023
    IL_000d: ldarg.2
    IL_000e: ldarg.0
    IL_000f: call instance bool class BridgeBuilder::get_Aligned()
    IL_0014: stloc.0
    IL_0015: ldloca.s class V_0
    IL_0017: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<bool>(!!0&)
    IL_001c: stobj class Godot.NativeInterop.godot_variant
    IL_0021: ldc.i4.1
    IL_0022: ret
    IL_0023: ldarg.1
    IL_0024: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::TileCount
    IL_0029: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_002e: brfalse.s     IL_0043
    IL_0030: ldarg.2
    IL_0031: ldarg.0
    IL_0032: ldflda int32 BridgeBuilder::TileCount
    IL_0037: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<int32>(!!0&)
    IL_003c: stobj class Godot.NativeInterop.godot_variant
    IL_0041: ldc.i4.1
    IL_0042: ret
    IL_0043: ldarg.1
    IL_0044: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::StartZ
    IL_0049: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_004e: brfalse.s     IL_0063
    IL_0050: ldarg.2
    IL_0051: ldarg.0
    IL_0052: ldflda single BridgeBuilder::StartZ
    IL_0057: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<single>(!!0&)
    IL_005c: stobj class Godot.NativeInterop.godot_variant
    IL_0061: ldc.i4.1
    IL_0062: ret
    IL_0063: ldarg.1
    IL_0064: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::Spacing
    IL_0069: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_006e: brfalse.s     IL_0083
    IL_0070: ldarg.2
    IL_0071: ldarg.0
    IL_0072: ldflda single BridgeBuilder::Spacing
    IL_0077: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<single>(!!0&)
    IL_007c: stobj class Godot.NativeInterop.godot_variant
    IL_0081: ldc.i4.1
    IL_0082: ret
    IL_0083: ldarg.1
    IL_0084: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::TileSize
    IL_0089: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_008e: brfalse.s     IL_00a3
    IL_0090: ldarg.2
    IL_0091: ldarg.0
    IL_0092: ldflda valuetype [GodotSharp]Godot.Vector2 BridgeBuilder::TileSize
    IL_0097: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<valuetype [GodotSharp]Godot.Vector2>(!!0&)
    IL_009c: stobj class Godot.NativeInterop.godot_variant
    IL_00a1: ldc.i4.1
    IL_00a2: ret
    IL_00a3: ldarg.1
    IL_00a4: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::_tiles
    IL_00a9: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_00ae: brfalse.s     IL_00c5
    IL_00b0: ldarg.2
    IL_00b1: ldarg.0
    IL_00b2: ldfld [GodotSharp]Godot.StaticBody3D[] BridgeBuilder::_tiles
    IL_00b7: stloc.1
    IL_00b8: ldloc.1
    IL_00b9: call valuetype [GodotSharp]Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFromSystemArrayOfGodotObject([GodotSharp]Godot.GodotObject[])
    IL_00be: stobj class Godot.NativeInterop.godot_variant
    IL_00c3: ldc.i4.1
    IL_00c4: ret
    IL_00c5: ldarg.1
    IL_00c6: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::_meshes
    IL_00cb: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_00d0: brfalse.s     IL_00e7
    IL_00d2: ldarg.2
    IL_00d3: ldarg.0
    IL_00d4: ldfld [GodotSharp]Godot.MeshInstance3D[] BridgeBuilder::_meshes
    IL_00d9: stloc.1
    IL_00da: ldloc.1
    IL_00db: call valuetype [GodotSharp]Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFromSystemArrayOfGodotObject([GodotSharp]Godot.GodotObject[])
    IL_00e0: stobj class Godot.NativeInterop.godot_variant
    IL_00e5: ldc.i4.1
    IL_00e6: ret
    IL_00e7: ldarg.1
    IL_00e8: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::_lastSeal
    IL_00ed: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_00f2: brfalse.s     IL_0107
    IL_00f4: ldarg.2
    IL_00f5: ldarg.0
    IL_00f6: ldflda uint64 BridgeBuilder::_lastSeal
    IL_00fb: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<uint64>(!!0&)
    IL_0100: stobj class Godot.NativeInterop.godot_variant
    IL_0105: ldc.i4.1
    IL_0106: ret
    IL_0107: ldarg.1
    IL_0108: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::_lastAligned
    IL_010d: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0112: brfalse.s     IL_0127
    IL_0114: ldarg.2
    IL_0115: ldarg.0
    IL_0116: ldflda bool BridgeBuilder::_lastAligned
    IL_011b: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<bool>(!!0&)
    IL_0120: stobj class Godot.NativeInterop.godot_variant
    IL_0125: ldc.i4.1
    IL_0126: ret
    IL_0127: ldarg.0
    IL_0128: ldarg.1
    IL_0129: ldarg.2
    IL_012a: call instance bool class [GodotSharp]Godot.GodotObject::GetGodotClassPropertyValue(requiredmodifier, byreference)
    IL_012f: ret
  } // End of method System.Boolean BridgeBuilder::GetGodotClassPropertyValue(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute),Godot.NativeInterop.godot_variant&)
  .method hidebysig static default [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo> GetGodotPropertyList() cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x2EA4
    // Code size 296 (0x128)
    .maxstack 8
    .locals init()
    IL_0000: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_0005: dup
    IL_0006: ldc.i4.2
    IL_0007: conv.i8
    IL_0008: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::TileCount
    IL_000d: ldc.i4.0
    IL_000e: conv.i8
    IL_000f: ldstr ""
    IL_0014: ldc.i4 4102
    IL_0019: conv.i8
    IL_001a: ldc.i4.1
    IL_001b: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0020: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0025: dup
    IL_0026: ldc.i4.3
    IL_0027: conv.i8
    IL_0028: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::StartZ
    IL_002d: ldc.i4.0
    IL_002e: conv.i8
    IL_002f: ldstr ""
    IL_0034: ldc.i4 4102
    IL_0039: conv.i8
    IL_003a: ldc.i4.1
    IL_003b: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0040: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0045: dup
    IL_0046: ldc.i4.3
    IL_0047: conv.i8
    IL_0048: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::Spacing
    IL_004d: ldc.i4.0
    IL_004e: conv.i8
    IL_004f: ldstr ""
    IL_0054: ldc.i4 4102
    IL_0059: conv.i8
    IL_005a: ldc.i4.1
    IL_005b: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0060: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0065: dup
    IL_0066: ldc.i4.5
    IL_0067: conv.i8
    IL_0068: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::TileSize
    IL_006d: ldc.i4.0
    IL_006e: conv.i8
    IL_006f: ldstr ""
    IL_0074: ldc.i4 4102
    IL_0079: conv.i8
    IL_007a: ldc.i4.1
    IL_007b: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0080: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0085: dup
    IL_0086: ldc.i4.s 28
    IL_0088: conv.i8
    IL_0089: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::_tiles
    IL_008e: ldc.i4.0
    IL_008f: conv.i8
    IL_0090: ldstr ""
    IL_0095: ldc.i4 4096
    IL_009a: conv.i8
    IL_009b: ldc.i4.0
    IL_009c: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_00a1: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_00a6: dup
    IL_00a7: ldc.i4.s 28
    IL_00a9: conv.i8
    IL_00aa: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::_meshes
    IL_00af: ldc.i4.0
    IL_00b0: conv.i8
    IL_00b1: ldstr ""
    IL_00b6: ldc.i4 4096
    IL_00bb: conv.i8
    IL_00bc: ldc.i4.0
    IL_00bd: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_00c2: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_00c7: dup
    IL_00c8: ldc.i4.2
    IL_00c9: conv.i8
    IL_00ca: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::_lastSeal
    IL_00cf: ldc.i4.0
    IL_00d0: conv.i8
    IL_00d1: ldstr ""
    IL_00d6: ldc.i4 4096
    IL_00db: conv.i8
    IL_00dc: ldc.i4.0
    IL_00dd: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_00e2: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_00e7: dup
    IL_00e8: ldc.i4.1
    IL_00e9: conv.i8
    IL_00ea: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::_lastAligned
    IL_00ef: ldc.i4.0
    IL_00f0: conv.i8
    IL_00f1: ldstr ""
    IL_00f6: ldc.i4 4096
    IL_00fb: conv.i8
    IL_00fc: ldc.i4.0
    IL_00fd: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0102: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0107: dup
    IL_0108: ldc.i4.1
    IL_0109: conv.i8
    IL_010a: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::Aligned
    IL_010f: ldc.i4.0
    IL_0110: conv.i8
    IL_0111: ldstr ""
    IL_0116: ldc.i4 4096
    IL_011b: conv.i8
    IL_011c: ldc.i4.0
    IL_011d: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0122: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0127: ret
  } // End of method System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo> BridgeBuilder::GetGodotPropertyList()
  .method hidebysig virtual instance default void SaveGodotObjectData(class [GodotSharp]Godot.Bridge.GodotSerializationInfo info) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x2FD8
    // Code size 188 (0xBC)
    .maxstack 3
    .locals init([GodotSharp]Godot.GodotObject[] V_0)
    IL_0000: ldarg.0
    IL_0001: ldarg.1
    IL_0002: call instance void class [GodotSharp]Godot.GodotObject::SaveGodotObjectData([GodotSharp]Godot.Bridge.GodotSerializationInfo)
    IL_0007: ldarg.1
    IL_0008: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::TileCount
    IL_000d: ldarg.0
    IL_000e: ldflda int32 BridgeBuilder::TileCount
    IL_0013: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<int32>(!!0&)
    IL_0018: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_001d: ldarg.1
    IL_001e: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::StartZ
    IL_0023: ldarg.0
    IL_0024: ldflda single BridgeBuilder::StartZ
    IL_0029: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<single>(!!0&)
    IL_002e: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_0033: ldarg.1
    IL_0034: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::Spacing
    IL_0039: ldarg.0
    IL_003a: ldflda single BridgeBuilder::Spacing
    IL_003f: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<single>(!!0&)
    IL_0044: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_0049: ldarg.1
    IL_004a: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::TileSize
    IL_004f: ldarg.0
    IL_0050: ldflda valuetype [GodotSharp]Godot.Vector2 BridgeBuilder::TileSize
    IL_0055: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<valuetype [GodotSharp]Godot.Vector2>(!!0&)
    IL_005a: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_005f: ldarg.1
    IL_0060: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::_tiles
    IL_0065: ldarg.0
    IL_0066: ldfld [GodotSharp]Godot.StaticBody3D[] BridgeBuilder::_tiles
    IL_006b: stloc.0
    IL_006c: ldloc.0
    IL_006d: call valuetype [GodotSharp]Godot.Variant class valuetype [GodotSharp]Godot.Variant::CreateFrom([GodotSharp]Godot.GodotObject[])
    IL_0072: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_0077: ldarg.1
    IL_0078: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::_meshes
    IL_007d: ldarg.0
    IL_007e: ldfld [GodotSharp]Godot.MeshInstance3D[] BridgeBuilder::_meshes
    IL_0083: stloc.0
    IL_0084: ldloc.0
    IL_0085: call valuetype [GodotSharp]Godot.Variant class valuetype [GodotSharp]Godot.Variant::CreateFrom([GodotSharp]Godot.GodotObject[])
    IL_008a: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_008f: ldarg.1
    IL_0090: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::_lastSeal
    IL_0095: ldarg.0
    IL_0096: ldflda uint64 BridgeBuilder::_lastSeal
    IL_009b: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<uint64>(!!0&)
    IL_00a0: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_00a5: ldarg.1
    IL_00a6: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::_lastAligned
    IL_00ab: ldarg.0
    IL_00ac: ldflda bool BridgeBuilder::_lastAligned
    IL_00b1: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<bool>(!!0&)
    IL_00b6: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_00bb: ret
  } // End of method System.Void BridgeBuilder::SaveGodotObjectData(Godot.Bridge.GodotSerializationInfo)
  .method hidebysig virtual instance default void RestoreGodotObjectData(class [GodotSharp]Godot.Bridge.GodotSerializationInfo info) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x30A0
    // Code size 232 (0xE8)
    .maxstack 3
    .locals init(valuetype [GodotSharp]Godot.Variant V_0, valuetype [GodotSharp]Godot.Variant V_1, valuetype [GodotSharp]Godot.Variant V_2, valuetype [GodotSharp]Godot.Variant V_3, valuetype [GodotSharp]Godot.Variant V_4, valuetype [GodotSharp]Godot.Variant V_5, valuetype [GodotSharp]Godot.Variant V_6, valuetype [GodotSharp]Godot.Variant V_7)
    IL_0000: ldarg.0
    IL_0001: ldarg.1
    IL_0002: call instance void class [GodotSharp]Godot.GodotObject::RestoreGodotObjectData([GodotSharp]Godot.Bridge.GodotSerializationInfo)
    IL_0007: ldarg.1
    IL_0008: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::TileCount
    IL_000d: ldloca.s class V_0
    IL_000f: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_0014: brfalse.s     IL_0023
    IL_0016: ldarg.0
    IL_0017: ldloca.s class V_0
    IL_0019: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<int32>()
    IL_001e: stfld int32 BridgeBuilder::TileCount
    IL_0023: ldarg.1
    IL_0024: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::StartZ
    IL_0029: ldloca.s class V_1
    IL_002b: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_0030: brfalse.s     IL_003f
    IL_0032: ldarg.0
    IL_0033: ldloca.s class V_1
    IL_0035: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<single>()
    IL_003a: stfld single BridgeBuilder::StartZ
    IL_003f: ldarg.1
    IL_0040: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::Spacing
    IL_0045: ldloca.s class V_2
    IL_0047: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_004c: brfalse.s     IL_005b
    IL_004e: ldarg.0
    IL_004f: ldloca.s class V_2
    IL_0051: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<single>()
    IL_0056: stfld single BridgeBuilder::Spacing
    IL_005b: ldarg.1
    IL_005c: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::TileSize
    IL_0061: ldloca.s class V_3
    IL_0063: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_0068: brfalse.s     IL_0077
    IL_006a: ldarg.0
    IL_006b: ldloca.s class V_3
    IL_006d: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<valuetype [GodotSharp]Godot.Vector2>()
    IL_0072: stfld valuetype [GodotSharp]Godot.Vector2 BridgeBuilder::TileSize
    IL_0077: ldarg.1
    IL_0078: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::_tiles
    IL_007d: ldloca.s class V_4
    IL_007f: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_0084: brfalse.s     IL_0093
    IL_0086: ldarg.0
    IL_0087: ldloca.s class V_4
    IL_0089: call instance !!0[] class valuetype [GodotSharp]Godot.Variant::AsGodotObjectArray<class [GodotSharp]Godot.StaticBody3D>()
    IL_008e: stfld [GodotSharp]Godot.StaticBody3D[] BridgeBuilder::_tiles
    IL_0093: ldarg.1
    IL_0094: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::_meshes
    IL_0099: ldloca.s class V_5
    IL_009b: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_00a0: brfalse.s     IL_00af
    IL_00a2: ldarg.0
    IL_00a3: ldloca.s class V_5
    IL_00a5: call instance !!0[] class valuetype [GodotSharp]Godot.Variant::AsGodotObjectArray<class [GodotSharp]Godot.MeshInstance3D>()
    IL_00aa: stfld [GodotSharp]Godot.MeshInstance3D[] BridgeBuilder::_meshes
    IL_00af: ldarg.1
    IL_00b0: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::_lastSeal
    IL_00b5: ldloca.s class V_6
    IL_00b7: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_00bc: brfalse.s     IL_00cb
    IL_00be: ldarg.0
    IL_00bf: ldloca.s class V_6
    IL_00c1: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<uint64>()
    IL_00c6: stfld uint64 BridgeBuilder::_lastSeal
    IL_00cb: ldarg.1
    IL_00cc: ldsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::_lastAligned
    IL_00d1: ldloca.s class V_7
    IL_00d3: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_00d8: brfalse.s     IL_00e7
    IL_00da: ldarg.0
    IL_00db: ldloca.s class V_7
    IL_00dd: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<bool>()
    IL_00e2: stfld bool BridgeBuilder::_lastAligned
    IL_00e7: ret
  } // End of method System.Void BridgeBuilder::RestoreGodotObjectData(Godot.Bridge.GodotSerializationInfo)
  .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x3194
    // Code size 66 (0x42)
    .maxstack 3
    .locals init()
    IL_0000: ldarg.0
    IL_0001: ldc.i4.s 14
    IL_0003: stfld int32 BridgeBuilder::TileCount
    IL_0008: ldarg.0
    IL_0009: ldc.r4 6
    IL_000e: stfld single BridgeBuilder::StartZ
    IL_0013: ldarg.0
    IL_0014: ldc.r4 3.1
    IL_0019: stfld single BridgeBuilder::Spacing
    IL_001e: ldarg.0
    IL_001f: ldc.r4 2.6
    IL_0024: ldc.r4 2.6
    IL_0029: newobj instance void class valuetype [GodotSharp]Godot.Vector2::.ctor(single, single)
    IL_002e: stfld valuetype [GodotSharp]Godot.Vector2 BridgeBuilder::TileSize
    IL_0033: ldarg.0
    IL_0034: ldc.i4.m1
    IL_0035: conv.i8
    IL_0036: stfld uint64 BridgeBuilder::_lastSeal
    IL_003b: ldarg.0
    IL_003c: call instance void class [GodotSharp]Godot.Node3D::.ctor()
    IL_0041: ret
  } // End of method System.Void BridgeBuilder::.ctor()
  .property instance bool Aligned ()
  {
    .get instance default bool BridgeBuilder::get_Aligned ()
  } // End of property System.Boolean BridgeBuilder::Aligned()

  .class nested public auto ansi beforefieldinit MethodName extends [GodotSharp]Godot.Node3D/MethodName
  {
    .field public static initonly class [GodotSharp]Godot.StringName _Ready
    .field public static initonly class [GodotSharp]Godot.StringName _Process
    .field public static initonly class [GodotSharp]Godot.StringName Rebuild
    .field public static initonly class [GodotSharp]Godot.StringName SetCollision
    .field public static initonly class [GodotSharp]Godot.StringName TileHash
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0x9D4A
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.Node3D/MethodName::.ctor()
      IL_0006: ret
    } // End of method System.Void BridgeBuilder/MethodName::.ctor()
    .method private hidebysig specialname rtspecialname static default void .cctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0x9D54
      // Code size 76 (0x4C)
      .maxstack 1
      .locals init()
      IL_0000: ldstr "_Ready"
      IL_0005: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_000a: stsfld class [GodotSharp]Godot.StringName BridgeBuilder/MethodName::_Ready
      IL_000f: ldstr "_Process"
      IL_0014: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0019: stsfld class [GodotSharp]Godot.StringName BridgeBuilder/MethodName::_Process
      IL_001e: ldstr "Rebuild"
      IL_0023: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0028: stsfld class [GodotSharp]Godot.StringName BridgeBuilder/MethodName::Rebuild
      IL_002d: ldstr "SetCollision"
      IL_0032: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0037: stsfld class [GodotSharp]Godot.StringName BridgeBuilder/MethodName::SetCollision
      IL_003c: ldstr "TileHash"
      IL_0041: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0046: stsfld class [GodotSharp]Godot.StringName BridgeBuilder/MethodName::TileHash
      IL_004b: ret
    } // End of method System.Void BridgeBuilder/MethodName::.cctor()
  } // End of class BridgeBuilder/MethodName

  .class nested public auto ansi beforefieldinit PropertyName extends [GodotSharp]Godot.Node3D/PropertyName
  {
    .field public static initonly class [GodotSharp]Godot.StringName Aligned
    .field public static initonly class [GodotSharp]Godot.StringName TileCount
    .field public static initonly class [GodotSharp]Godot.StringName StartZ
    .field public static initonly class [GodotSharp]Godot.StringName Spacing
    .field public static initonly class [GodotSharp]Godot.StringName TileSize
    .field public static initonly class [GodotSharp]Godot.StringName _tiles
    .field public static initonly class [GodotSharp]Godot.StringName _meshes
    .field public static initonly class [GodotSharp]Godot.StringName _lastSeal
    .field public static initonly class [GodotSharp]Godot.StringName _lastAligned
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0x9DAC
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.Node3D/PropertyName::.ctor()
      IL_0006: ret
    } // End of method System.Void BridgeBuilder/PropertyName::.ctor()
    .method private hidebysig specialname rtspecialname static default void .cctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0x9DB4
      // Code size 136 (0x88)
      .maxstack 1
      .locals init()
      IL_0000: ldstr "Aligned"
      IL_0005: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_000a: stsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::Aligned
      IL_000f: ldstr "TileCount"
      IL_0014: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0019: stsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::TileCount
      IL_001e: ldstr "StartZ"
      IL_0023: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0028: stsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::StartZ
      IL_002d: ldstr "Spacing"
      IL_0032: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0037: stsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::Spacing
      IL_003c: ldstr "TileSize"
      IL_0041: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0046: stsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::TileSize
      IL_004b: ldstr "_tiles"
      IL_0050: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0055: stsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::_tiles
      IL_005a: ldstr "_meshes"
      IL_005f: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0064: stsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::_meshes
      IL_0069: ldstr "_lastSeal"
      IL_006e: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0073: stsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::_lastSeal
      IL_0078: ldstr "_lastAligned"
      IL_007d: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0082: stsfld class [GodotSharp]Godot.StringName BridgeBuilder/PropertyName::_lastAligned
      IL_0087: ret
    } // End of method System.Void BridgeBuilder/PropertyName::.cctor()
  } // End of class BridgeBuilder/PropertyName

  .class nested public auto ansi beforefieldinit SignalName extends [GodotSharp]Godot.Node3D/SignalName
  {
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0x9E48
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.Node3D/SignalName::.ctor()
      IL_0006: ret
    } // End of method System.Void BridgeBuilder/SignalName::.ctor()
  } // End of class BridgeBuilder/SignalName
} // End of class BridgeBuilder

.class public auto ansi beforefieldinit CameraRig extends [GodotSharp]Godot.Node3D
{
  .custom instance void class [GodotSharp]Godot.ScriptPathAttribute::.ctor(string) = ( 01 00 1A 72 65 73 3A 2F 2F 73 63 72 69 70 74 73 2F 43 61 6D 65 72 61 52 69 67 2E 63 73 00 00 ) // ...res...scripts.CameraRig.cs..
  .field public class [GodotSharp]Godot.NodePath TargetPath
  .custom instance void class [GodotSharp]Godot.ExportAttribute::.ctor() = ( 01 00 00 00 00 00 00 00 00 00 00 00 00 ) // .............
  .field public single FollowLerp
  .custom instance void class [GodotSharp]Godot.ExportAttribute::.ctor() = ( 01 00 00 00 00 00 00 00 00 00 00 00 00 ) // .............
  .field public single OrbitSpeed
  .custom instance void class [GodotSharp]Godot.ExportAttribute::.ctor() = ( 01 00 00 00 00 00 00 00 00 00 00 00 00 ) // .............
  .field private class [GodotSharp]Godot.Node3D _target
  .field private bool _dragging
  .method public hidebysig virtual instance default void _Ready() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x31E2
    // Code size 19 (0x13)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: ldarg.0
    IL_0002: ldarg.0
    IL_0003: ldfld class [GodotSharp]Godot.NodePath CameraRig::TargetPath
    IL_0008: call instance !!0 class [GodotSharp]Godot.Node::GetNodeOrNull<class [GodotSharp]Godot.Node3D>(Godot.NodePath)
    IL_000d: stfld class [GodotSharp]Godot.Node3D CameraRig::_target
    IL_0012: ret
  } // End of method System.Void CameraRig::_Ready()
  .method public hidebysig virtual instance default void _UnhandledInput(class [GodotSharp]Godot.InputEvent event) cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x31F8
    // Code size 184 (0xB8)
    .maxstack 3
    .locals init(class [GodotSharp]Godot.InputEventMouseButton V_0, class [GodotSharp]Godot.InputEventMouseMotion V_1, class [GodotSharp]Godot.InputEventScreenDrag V_2, valuetype [GodotSharp]Godot.Vector2 V_3, valuetype [GodotSharp]Godot.Rect2 V_4)
    IL_0000: ldarg.1
    IL_0001: isinst class Godot.InputEventMouseButton
    IL_0006: stloc.0
    IL_0007: ldloc.0
    IL_0008: brfalse.s     IL_0021
    IL_000a: ldloc.0
    IL_000b: callvirt instance valuetype [GodotSharp]Godot.MouseButton class [GodotSharp]Godot.InputEventMouseButton::get_ButtonIndex()
    IL_0010: ldc.i4.2
    IL_0011: conv.i8
    IL_0012: bne.un.s     IL_0021
    IL_0014: ldarg.0
    IL_0015: ldloc.0
    IL_0016: callvirt instance bool class [GodotSharp]Godot.InputEventMouseButton::get_Pressed()
    IL_001b: stfld bool CameraRig::_dragging
    IL_0020: ret
    IL_0021: ldarg.1
    IL_0022: isinst class Godot.InputEventMouseMotion
    IL_0027: stloc.1
    IL_0028: ldloc.1
    IL_0029: brfalse.s     IL_004d
    IL_002b: ldarg.0
    IL_002c: ldfld bool CameraRig::_dragging
    IL_0031: brfalse.s     IL_004d
    IL_0033: ldarg.0
    IL_0034: ldloc.1
    IL_0035: callvirt instance valuetype [GodotSharp]Godot.Vector2 class [GodotSharp]Godot.InputEventMouseMotion::get_Relative()
    IL_003a: ldfld single valuetype [GodotSharp]Godot.Vector2::X
    IL_003f: neg
    IL_0040: ldarg.0
    IL_0041: ldfld single CameraRig::OrbitSpeed
    IL_0046: mul
    IL_0047: call instance void class [GodotSharp]Godot.Node3D::RotateY(single)
    IL_004c: ret
    IL_004d: ldarg.1
    IL_004e: isinst class Godot.InputEventScreenDrag
    IL_0053: stloc.2
    IL_0054: ldloc.2
    IL_0055: brfalse.s     IL_00b7
    IL_0057: ldarg.0
    IL_0058: call instance [GodotSharp]Godot.Viewport class [GodotSharp]Godot.Node::GetViewport()
    IL_005d: callvirt instance valuetype [GodotSharp]Godot.Rect2 class [GodotSharp]Godot.Viewport::GetVisibleRect()
    IL_0062: stloc.s class V_4
    IL_0064: ldloca.s class V_4
    IL_0066: call instance valuetype [GodotSharp]Godot.Vector2 class valuetype [GodotSharp]Godot.Rect2::get_Size()
    IL_006b: stloc.3
    IL_006c: ldloc.2
    IL_006d: callvirt instance valuetype [GodotSharp]Godot.Vector2 class [GodotSharp]Godot.InputEventScreenDrag::get_Position()
    IL_0072: ldfld single valuetype [GodotSharp]Godot.Vector2::X
    IL_0077: ldloc.3
    IL_0078: ldfld single valuetype [GodotSharp]Godot.Vector2::X
    IL_007d: ldc.r4 0.5
    IL_0082: mul
    IL_0083: ble.un.s     IL_00b7
    IL_0085: ldloc.2
    IL_0086: callvirt instance valuetype [GodotSharp]Godot.Vector2 class [GodotSharp]Godot.InputEventScreenDrag::get_Position()
    IL_008b: ldfld single valuetype [GodotSharp]Godot.Vector2::Y
    IL_0090: ldloc.3
    IL_0091: ldfld single valuetype [GodotSharp]Godot.Vector2::Y
    IL_0096: ldc.r4 0.55
    IL_009b: mul
    IL_009c: bge.un.s     IL_00b7
    IL_009e: ldarg.0
    IL_009f: ldloc.2
    IL_00a0: callvirt instance valuetype [GodotSharp]Godot.Vector2 class [GodotSharp]Godot.InputEventScreenDrag::get_Relative()
    IL_00a5: ldfld single valuetype [GodotSharp]Godot.Vector2::X
    IL_00aa: neg
    IL_00ab: ldarg.0
    IL_00ac: ldfld single CameraRig::OrbitSpeed
    IL_00b1: mul
    IL_00b2: call instance void class [GodotSharp]Godot.Node3D::RotateY(single)
    IL_00b7: ret
  } // End of method System.Void CameraRig::_UnhandledInput(Godot.InputEvent)
  .method public hidebysig virtual instance default void _Process(double delta) cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x32BC
    // Code size 92 (0x5C)
    .maxstack 4
    .locals init(valuetype [GodotSharp]Godot.Vector3 V_0)
    IL_0000: ldarg.0
    IL_0001: ldfld class [GodotSharp]Godot.Node3D CameraRig::_target
    IL_0006: brtrue.s     IL_0028
    IL_0008: ldarg.0
    IL_0009: ldfld class [GodotSharp]Godot.NodePath CameraRig::TargetPath
    IL_000e: ldnull
    IL_000f: call bool class [GodotSharp]Godot.NodePath::op_Inequality([GodotSharp]Godot.NodePath, [GodotSharp]Godot.NodePath)
    IL_0014: brfalse.s     IL_0028
    IL_0016: ldarg.0
    IL_0017: ldarg.0
    IL_0018: ldarg.0
    IL_0019: ldfld class [GodotSharp]Godot.NodePath CameraRig::TargetPath
    IL_001e: call instance !!0 class [GodotSharp]Godot.Node::GetNodeOrNull<class [GodotSharp]Godot.Node3D>(Godot.NodePath)
    IL_0023: stfld class [GodotSharp]Godot.Node3D CameraRig::_target
    IL_0028: ldarg.0
    IL_0029: ldfld class [GodotSharp]Godot.Node3D CameraRig::_target
    IL_002e: brtrue.s     IL_0031
    IL_0030: ret
    IL_0031: ldarg.0
    IL_0032: call instance valuetype [GodotSharp]Godot.Vector3 class [GodotSharp]Godot.Node3D::get_GlobalPosition()
    IL_0037: stloc.0
    IL_0038: ldloca.s class V_0
    IL_003a: ldarg.0
    IL_003b: ldfld class [GodotSharp]Godot.Node3D CameraRig::_target
    IL_0040: callvirt instance valuetype [GodotSharp]Godot.Vector3 class [GodotSharp]Godot.Node3D::get_GlobalPosition()
    IL_0045: ldarg.1
    IL_0046: conv.r4
    IL_0047: ldarg.0
    IL_0048: ldfld single CameraRig::FollowLerp
    IL_004d: mul
    IL_004e: call instance valuetype [GodotSharp]Godot.Vector3 class valuetype [GodotSharp]Godot.Vector3::Lerp(valuetype [GodotSharp]Godot.Vector3, single)
    IL_0053: stloc.0
    IL_0054: ldarg.0
    IL_0055: ldloc.0
    IL_0056: call instance void class [GodotSharp]Godot.Node3D::set_GlobalPosition(valuetype [GodotSharp]Godot.Vector3)
    IL_005b: ret
  } // End of method System.Void CameraRig::_Process(System.Double)
  .method hidebysig static default [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo> GetGodotMethodList() cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x3324
    // Code size 233 (0xE9)
    .maxstack 14
    .locals init()
    IL_0000: ldc.i4.3
    IL_0001: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::.ctor(int32)
    IL_0006: dup
    IL_0007: ldsfld class [GodotSharp]Godot.StringName CameraRig/MethodName::_Ready
    IL_000c: ldc.i4.0
    IL_000d: conv.i8
    IL_000e: ldstr ""
    IL_0013: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0018: ldc.i4.0
    IL_0019: conv.i8
    IL_001a: ldstr ""
    IL_001f: ldc.i4.6
    IL_0020: conv.i8
    IL_0021: ldc.i4.0
    IL_0022: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0027: ldc.i4.1
    IL_0028: conv.i8
    IL_0029: ldnull
    IL_002a: ldnull
    IL_002b: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_0030: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_0035: dup
    IL_0036: ldsfld class [GodotSharp]Godot.StringName CameraRig/MethodName::_UnhandledInput
    IL_003b: ldc.i4.0
    IL_003c: conv.i8
    IL_003d: ldstr ""
    IL_0042: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0047: ldc.i4.0
    IL_0048: conv.i8
    IL_0049: ldstr ""
    IL_004e: ldc.i4.6
    IL_004f: conv.i8
    IL_0050: ldc.i4.0
    IL_0051: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0056: ldc.i4.1
    IL_0057: conv.i8
    IL_0058: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_005d: dup
    IL_005e: ldc.i4.s 24
    IL_0060: conv.i8
    IL_0061: ldstr "event"
    IL_0066: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_006b: ldc.i4.0
    IL_006c: conv.i8
    IL_006d: ldstr ""
    IL_0072: ldc.i4.6
    IL_0073: conv.i8
    IL_0074: ldstr "InputEvent"
    IL_0079: newobj instance void class [GodotSharp]Godot.StringName::.ctor(string)
    IL_007e: ldc.i4.0
    IL_007f: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, [GodotSharp]Godot.StringName, bool)
    IL_0084: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0089: ldnull
    IL_008a: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_008f: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_0094: dup
    IL_0095: ldsfld class [GodotSharp]Godot.StringName CameraRig/MethodName::_Process
    IL_009a: ldc.i4.0
    IL_009b: conv.i8
    IL_009c: ldstr ""
    IL_00a1: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_00a6: ldc.i4.0
    IL_00a7: conv.i8
    IL_00a8: ldstr ""
    IL_00ad: ldc.i4.6
    IL_00ae: conv.i8
    IL_00af: ldc.i4.0
    IL_00b0: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_00b5: ldc.i4.1
    IL_00b6: conv.i8
    IL_00b7: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_00bc: dup
    IL_00bd: ldc.i4.3
    IL_00be: conv.i8
    IL_00bf: ldstr "delta"
    IL_00c4: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_00c9: ldc.i4.0
    IL_00ca: conv.i8
    IL_00cb: ldstr ""
    IL_00d0: ldc.i4.6
    IL_00d1: conv.i8
    IL_00d2: ldc.i4.0
    IL_00d3: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_00d8: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_00dd: ldnull
    IL_00de: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_00e3: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_00e8: ret
  } // End of method System.Collections.Generic.List`1<Godot.Bridge.MethodInfo> CameraRig::GetGodotMethodList()
  .method hidebysig virtual instance default bool InvokeGodotClassMethod(requiredmodifier 'method', valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs args, byreference ret) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x341C
    // Code size 149 (0x95)
    .maxstack 4
    .locals init()
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName CameraRig/MethodName::_Ready
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_0025
    IL_000d: ldarga.s class args
    IL_000f: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0014: brtrue.s     IL_0025
    IL_0016: ldarg.0
    IL_0017: callvirt instance void class [GodotSharp]Godot.Node::_Ready()
    IL_001c: ldarg.3
    IL_001d: initobj class Godot.NativeInterop.godot_variant
    IL_0023: ldc.i4.1
    IL_0024: ret
    IL_0025: ldarg.1
    IL_0026: ldsfld class [GodotSharp]Godot.StringName CameraRig/MethodName::_UnhandledInput
    IL_002b: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0030: brfalse.s     IL_0058
    IL_0032: ldarga.s class args
    IL_0034: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0039: ldc.i4.1
    IL_003a: bne.un.s     IL_0058
    IL_003c: ldarg.0
    IL_003d: ldarga.s class args
    IL_003f: ldc.i4.0
    IL_0040: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_0045: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<class [GodotSharp]Godot.InputEvent>(Godot.NativeInterop.godot_variant&)
    IL_004a: callvirt instance void class [GodotSharp]Godot.Node::_UnhandledInput([GodotSharp]Godot.InputEvent)
    IL_004f: ldarg.3
    IL_0050: initobj class Godot.NativeInterop.godot_variant
    IL_0056: ldc.i4.1
    IL_0057: ret
    IL_0058: ldarg.1
    IL_0059: ldsfld class [GodotSharp]Godot.StringName CameraRig/MethodName::_Process
    IL_005e: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0063: brfalse.s     IL_008b
    IL_0065: ldarga.s class args
    IL_0067: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_006c: ldc.i4.1
    IL_006d: bne.un.s     IL_008b
    IL_006f: ldarg.0
    IL_0070: ldarga.s class args
    IL_0072: ldc.i4.0
    IL_0073: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_0078: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<double>(Godot.NativeInterop.godot_variant&)
    IL_007d: callvirt instance void class [GodotSharp]Godot.Node::_Process(double)
    IL_0082: ldarg.3
    IL_0083: initobj class Godot.NativeInterop.godot_variant
    IL_0089: ldc.i4.1
    IL_008a: ret
    IL_008b: ldarg.0
    IL_008c: ldarg.1
    IL_008d: ldarg.2
    IL_008e: ldarg.3
    IL_008f: call instance bool class [GodotSharp]Godot.Node3D::InvokeGodotClassMethod(requiredmodifier, valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs, byreference)
    IL_0094: ret
  } // End of method System.Boolean CameraRig::InvokeGodotClassMethod(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute),Godot.NativeInterop.NativeVariantPtrArgs,Godot.NativeInterop.godot_variant&)
  .method hidebysig virtual instance default bool HasGodotClassMethod(requiredmodifier 'method') cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x34BD
    // Code size 53 (0x35)
    .maxstack 8
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName CameraRig/MethodName::_Ready
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_000f
    IL_000d: ldc.i4.1
    IL_000e: ret
    IL_000f: ldarg.1
    IL_0010: ldsfld class [GodotSharp]Godot.StringName CameraRig/MethodName::_UnhandledInput
    IL_0015: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_001a: brfalse.s     IL_001e
    IL_001c: ldc.i4.1
    IL_001d: ret
    IL_001e: ldarg.1
    IL_001f: ldsfld class [GodotSharp]Godot.StringName CameraRig/MethodName::_Process
    IL_0024: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0029: brfalse.s     IL_002d
    IL_002b: ldc.i4.1
    IL_002c: ret
    IL_002d: ldarg.0
    IL_002e: ldarg.1
    IL_002f: call instance bool class [GodotSharp]Godot.Node3D::HasGodotClassMethod(requiredmodifier)
    IL_0034: ret
  } // End of method System.Boolean CameraRig::HasGodotClassMethod(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute))
  .method hidebysig virtual instance default bool SetGodotClassPropertyValue(requiredmodifier name, requiredmodifier 'value') cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    .param [2]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x34F4
    // Code size 144 (0x90)
    .maxstack 3
    .locals init()
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName CameraRig/PropertyName::TargetPath
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_001b
    IL_000d: ldarg.0
    IL_000e: ldarg.2
    IL_000f: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<class [GodotSharp]Godot.NodePath>(Godot.NativeInterop.godot_variant&)
    IL_0014: stfld class [GodotSharp]Godot.NodePath CameraRig::TargetPath
    IL_0019: ldc.i4.1
    IL_001a: ret
    IL_001b: ldarg.1
    IL_001c: ldsfld class [GodotSharp]Godot.StringName CameraRig/PropertyName::FollowLerp
    IL_0021: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0026: brfalse.s     IL_0036
    IL_0028: ldarg.0
    IL_0029: ldarg.2
    IL_002a: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<single>(Godot.NativeInterop.godot_variant&)
    IL_002f: stfld single CameraRig::FollowLerp
    IL_0034: ldc.i4.1
    IL_0035: ret
    IL_0036: ldarg.1
    IL_0037: ldsfld class [GodotSharp]Godot.StringName CameraRig/PropertyName::OrbitSpeed
    IL_003c: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0041: brfalse.s     IL_0051
    IL_0043: ldarg.0
    IL_0044: ldarg.2
    IL_0045: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<single>(Godot.NativeInterop.godot_variant&)
    IL_004a: stfld single CameraRig::OrbitSpeed
    IL_004f: ldc.i4.1
    IL_0050: ret
    IL_0051: ldarg.1
    IL_0052: ldsfld class [GodotSharp]Godot.StringName CameraRig/PropertyName::_target
    IL_0057: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_005c: brfalse.s     IL_006c
    IL_005e: ldarg.0
    IL_005f: ldarg.2
    IL_0060: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<class [GodotSharp]Godot.Node3D>(Godot.NativeInterop.godot_variant&)
    IL_0065: stfld class [GodotSharp]Godot.Node3D CameraRig::_target
    IL_006a: ldc.i4.1
    IL_006b: ret
    IL_006c: ldarg.1
    IL_006d: ldsfld class [GodotSharp]Godot.StringName CameraRig/PropertyName::_dragging
    IL_0072: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0077: brfalse.s     IL_0087
    IL_0079: ldarg.0
    IL_007a: ldarg.2
    IL_007b: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<bool>(Godot.NativeInterop.godot_variant&)
    IL_0080: stfld bool CameraRig::_dragging
    IL_0085: ldc.i4.1
    IL_0086: ret
    IL_0087: ldarg.0
    IL_0088: ldarg.1
    IL_0089: ldarg.2
    IL_008a: call instance bool class [GodotSharp]Godot.GodotObject::SetGodotClassPropertyValue(requiredmodifier, requiredmodifier)
    IL_008f: ret
  } // End of method System.Boolean CameraRig::SetGodotClassPropertyValue(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute),Godot.NativeInterop.godot_variant& modreq(System.Runtime.InteropServices.InAttribute))
  .method hidebysig virtual instance default bool GetGodotClassPropertyValue(requiredmodifier name, byreference 'value') cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x3590
    // Code size 169 (0xA9)
    .maxstack 3
    .locals init()
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName CameraRig/PropertyName::TargetPath
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_0020
    IL_000d: ldarg.2
    IL_000e: ldarg.0
    IL_000f: ldflda class [GodotSharp]Godot.NodePath CameraRig::TargetPath
    IL_0014: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<class [GodotSharp]Godot.NodePath>(!!0&)
    IL_0019: stobj class Godot.NativeInterop.godot_variant
    IL_001e: ldc.i4.1
    IL_001f: ret
    IL_0020: ldarg.1
    IL_0021: ldsfld class [GodotSharp]Godot.StringName CameraRig/PropertyName::FollowLerp
    IL_0026: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_002b: brfalse.s     IL_0040
    IL_002d: ldarg.2
    IL_002e: ldarg.0
    IL_002f: ldflda single CameraRig::FollowLerp
    IL_0034: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<single>(!!0&)
    IL_0039: stobj class Godot.NativeInterop.godot_variant
    IL_003e: ldc.i4.1
    IL_003f: ret
    IL_0040: ldarg.1
    IL_0041: ldsfld class [GodotSharp]Godot.StringName CameraRig/PropertyName::OrbitSpeed
    IL_0046: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_004b: brfalse.s     IL_0060
    IL_004d: ldarg.2
    IL_004e: ldarg.0
    IL_004f: ldflda single CameraRig::OrbitSpeed
    IL_0054: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<single>(!!0&)
    IL_0059: stobj class Godot.NativeInterop.godot_variant
    IL_005e: ldc.i4.1
    IL_005f: ret
    IL_0060: ldarg.1
    IL_0061: ldsfld class [GodotSharp]Godot.StringName CameraRig/PropertyName::_target
    IL_0066: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_006b: brfalse.s     IL_0080
    IL_006d: ldarg.2
    IL_006e: ldarg.0
    IL_006f: ldflda class [GodotSharp]Godot.Node3D CameraRig::_target
    IL_0074: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<class [GodotSharp]Godot.Node3D>(!!0&)
    IL_0079: stobj class Godot.NativeInterop.godot_variant
    IL_007e: ldc.i4.1
    IL_007f: ret
    IL_0080: ldarg.1
    IL_0081: ldsfld class [GodotSharp]Godot.StringName CameraRig/PropertyName::_dragging
    IL_0086: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_008b: brfalse.s     IL_00a0
    IL_008d: ldarg.2
    IL_008e: ldarg.0
    IL_008f: ldflda bool CameraRig::_dragging
    IL_0094: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<bool>(!!0&)
    IL_0099: stobj class Godot.NativeInterop.godot_variant
    IL_009e: ldc.i4.1
    IL_009f: ret
    IL_00a0: ldarg.0
    IL_00a1: ldarg.1
    IL_00a2: ldarg.2
    IL_00a3: call instance bool class [GodotSharp]Godot.GodotObject::GetGodotClassPropertyValue(requiredmodifier, byreference)
    IL_00a8: ret
  } // End of method System.Boolean CameraRig::GetGodotClassPropertyValue(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute),Godot.NativeInterop.godot_variant&)
  .method hidebysig static default [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo> GetGodotPropertyList() cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x3648
    // Code size 168 (0xA8)
    .maxstack 8
    .locals init()
    IL_0000: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_0005: dup
    IL_0006: ldc.i4.s 22
    IL_0008: conv.i8
    IL_0009: ldsfld class [GodotSharp]Godot.StringName CameraRig/PropertyName::TargetPath
    IL_000e: ldc.i4.0
    IL_000f: conv.i8
    IL_0010: ldstr ""
    IL_0015: ldc.i4 4102
    IL_001a: conv.i8
    IL_001b: ldc.i4.1
    IL_001c: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0021: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0026: dup
    IL_0027: ldc.i4.3
    IL_0028: conv.i8
    IL_0029: ldsfld class [GodotSharp]Godot.StringName CameraRig/PropertyName::FollowLerp
    IL_002e: ldc.i4.0
    IL_002f: conv.i8
    IL_0030: ldstr ""
    IL_0035: ldc.i4 4102
    IL_003a: conv.i8
    IL_003b: ldc.i4.1
    IL_003c: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0041: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0046: dup
    IL_0047: ldc.i4.3
    IL_0048: conv.i8
    IL_0049: ldsfld class [GodotSharp]Godot.StringName CameraRig/PropertyName::OrbitSpeed
    IL_004e: ldc.i4.0
    IL_004f: conv.i8
    IL_0050: ldstr ""
    IL_0055: ldc.i4 4102
    IL_005a: conv.i8
    IL_005b: ldc.i4.1
    IL_005c: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0061: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0066: dup
    IL_0067: ldc.i4.s 24
    IL_0069: conv.i8
    IL_006a: ldsfld class [GodotSharp]Godot.StringName CameraRig/PropertyName::_target
    IL_006f: ldc.i4.0
    IL_0070: conv.i8
    IL_0071: ldstr ""
    IL_0076: ldc.i4 4096
    IL_007b: conv.i8
    IL_007c: ldc.i4.0
    IL_007d: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0082: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0087: dup
    IL_0088: ldc.i4.1
    IL_0089: conv.i8
    IL_008a: ldsfld class [GodotSharp]Godot.StringName CameraRig/PropertyName::_dragging
    IL_008f: ldc.i4.0
    IL_0090: conv.i8
    IL_0091: ldstr ""
    IL_0096: ldc.i4 4096
    IL_009b: conv.i8
    IL_009c: ldc.i4.0
    IL_009d: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_00a2: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_00a7: ret
  } // End of method System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo> CameraRig::GetGodotPropertyList()
  .method hidebysig virtual instance default void SaveGodotObjectData(class [GodotSharp]Godot.Bridge.GodotSerializationInfo info) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x36FC
    // Code size 118 (0x76)
    .maxstack 3
    .locals init()
    IL_0000: ldarg.0
    IL_0001: ldarg.1
    IL_0002: call instance void class [GodotSharp]Godot.GodotObject::SaveGodotObjectData([GodotSharp]Godot.Bridge.GodotSerializationInfo)
    IL_0007: ldarg.1
    IL_0008: ldsfld class [GodotSharp]Godot.StringName CameraRig/PropertyName::TargetPath
    IL_000d: ldarg.0
    IL_000e: ldflda class [GodotSharp]Godot.NodePath CameraRig::TargetPath
    IL_0013: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<class [GodotSharp]Godot.NodePath>(!!0&)
    IL_0018: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_001d: ldarg.1
    IL_001e: ldsfld class [GodotSharp]Godot.StringName CameraRig/PropertyName::FollowLerp
    IL_0023: ldarg.0
    IL_0024: ldflda single CameraRig::FollowLerp
    IL_0029: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<single>(!!0&)
    IL_002e: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_0033: ldarg.1
    IL_0034: ldsfld class [GodotSharp]Godot.StringName CameraRig/PropertyName::OrbitSpeed
    IL_0039: ldarg.0
    IL_003a: ldflda single CameraRig::OrbitSpeed
    IL_003f: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<single>(!!0&)
    IL_0044: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_0049: ldarg.1
    IL_004a: ldsfld class [GodotSharp]Godot.StringName CameraRig/PropertyName::_target
    IL_004f: ldarg.0
    IL_0050: ldflda class [GodotSharp]Godot.Node3D CameraRig::_target
    IL_0055: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<class [GodotSharp]Godot.Node3D>(!!0&)
    IL_005a: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_005f: ldarg.1
    IL_0060: ldsfld class [GodotSharp]Godot.StringName CameraRig/PropertyName::_dragging
    IL_0065: ldarg.0
    IL_0066: ldflda bool CameraRig::_dragging
    IL_006b: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<bool>(!!0&)
    IL_0070: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_0075: ret
  } // End of method System.Void CameraRig::SaveGodotObjectData(Godot.Bridge.GodotSerializationInfo)
  .method hidebysig virtual instance default void RestoreGodotObjectData(class [GodotSharp]Godot.Bridge.GodotSerializationInfo info) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x3780
    // Code size 148 (0x94)
    .maxstack 3
    .locals init(valuetype [GodotSharp]Godot.Variant V_0, valuetype [GodotSharp]Godot.Variant V_1, valuetype [GodotSharp]Godot.Variant V_2, valuetype [GodotSharp]Godot.Variant V_3, valuetype [GodotSharp]Godot.Variant V_4)
    IL_0000: ldarg.0
    IL_0001: ldarg.1
    IL_0002: call instance void class [GodotSharp]Godot.GodotObject::RestoreGodotObjectData([GodotSharp]Godot.Bridge.GodotSerializationInfo)
    IL_0007: ldarg.1
    IL_0008: ldsfld class [GodotSharp]Godot.StringName CameraRig/PropertyName::TargetPath
    IL_000d: ldloca.s class V_0
    IL_000f: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_0014: brfalse.s     IL_0023
    IL_0016: ldarg.0
    IL_0017: ldloca.s class V_0
    IL_0019: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<class [GodotSharp]Godot.NodePath>()
    IL_001e: stfld class [GodotSharp]Godot.NodePath CameraRig::TargetPath
    IL_0023: ldarg.1
    IL_0024: ldsfld class [GodotSharp]Godot.StringName CameraRig/PropertyName::FollowLerp
    IL_0029: ldloca.s class V_1
    IL_002b: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_0030: brfalse.s     IL_003f
    IL_0032: ldarg.0
    IL_0033: ldloca.s class V_1
    IL_0035: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<single>()
    IL_003a: stfld single CameraRig::FollowLerp
    IL_003f: ldarg.1
    IL_0040: ldsfld class [GodotSharp]Godot.StringName CameraRig/PropertyName::OrbitSpeed
    IL_0045: ldloca.s class V_2
    IL_0047: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_004c: brfalse.s     IL_005b
    IL_004e: ldarg.0
    IL_004f: ldloca.s class V_2
    IL_0051: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<single>()
    IL_0056: stfld single CameraRig::OrbitSpeed
    IL_005b: ldarg.1
    IL_005c: ldsfld class [GodotSharp]Godot.StringName CameraRig/PropertyName::_target
    IL_0061: ldloca.s class V_3
    IL_0063: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_0068: brfalse.s     IL_0077
    IL_006a: ldarg.0
    IL_006b: ldloca.s class V_3
    IL_006d: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<class [GodotSharp]Godot.Node3D>()
    IL_0072: stfld class [GodotSharp]Godot.Node3D CameraRig::_target
    IL_0077: ldarg.1
    IL_0078: ldsfld class [GodotSharp]Godot.StringName CameraRig/PropertyName::_dragging
    IL_007d: ldloca.s class V_4
    IL_007f: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_0084: brfalse.s     IL_0093
    IL_0086: ldarg.0
    IL_0087: ldloca.s class V_4
    IL_0089: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<bool>()
    IL_008e: stfld bool CameraRig::_dragging
    IL_0093: ret
  } // End of method System.Void CameraRig::RestoreGodotObjectData(Godot.Bridge.GodotSerializationInfo)
  .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x3820
    // Code size 29 (0x1D)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: ldc.r4 6
    IL_0006: stfld single CameraRig::FollowLerp
    IL_000b: ldarg.0
    IL_000c: ldc.r4 0.006
    IL_0011: stfld single CameraRig::OrbitSpeed
    IL_0016: ldarg.0
    IL_0017: call instance void class [GodotSharp]Godot.Node3D::.ctor()
    IL_001c: ret
  } // End of method System.Void CameraRig::.ctor()

  .class nested public auto ansi beforefieldinit MethodName extends [GodotSharp]Godot.Node3D/MethodName
  {
    .field public static initonly class [GodotSharp]Godot.StringName _Ready
    .field public static initonly class [GodotSharp]Godot.StringName _UnhandledInput
    .field public static initonly class [GodotSharp]Godot.StringName _Process
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0x9E50
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.Node3D/MethodName::.ctor()
      IL_0006: ret
    } // End of method System.Void CameraRig/MethodName::.ctor()
    .method private hidebysig specialname rtspecialname static default void .cctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0x9E58
      // Code size 46 (0x2E)
      .maxstack 8
      IL_0000: ldstr "_Ready"
      IL_0005: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_000a: stsfld class [GodotSharp]Godot.StringName CameraRig/MethodName::_Ready
      IL_000f: ldstr "_UnhandledInput"
      IL_0014: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0019: stsfld class [GodotSharp]Godot.StringName CameraRig/MethodName::_UnhandledInput
      IL_001e: ldstr "_Process"
      IL_0023: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0028: stsfld class [GodotSharp]Godot.StringName CameraRig/MethodName::_Process
      IL_002d: ret
    } // End of method System.Void CameraRig/MethodName::.cctor()
  } // End of class CameraRig/MethodName

  .class nested public auto ansi beforefieldinit PropertyName extends [GodotSharp]Godot.Node3D/PropertyName
  {
    .field public static initonly class [GodotSharp]Godot.StringName TargetPath
    .field public static initonly class [GodotSharp]Godot.StringName FollowLerp
    .field public static initonly class [GodotSharp]Godot.StringName OrbitSpeed
    .field public static initonly class [GodotSharp]Godot.StringName _target
    .field public static initonly class [GodotSharp]Godot.StringName _dragging
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0x9E87
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.Node3D/PropertyName::.ctor()
      IL_0006: ret
    } // End of method System.Void CameraRig/PropertyName::.ctor()
    .method private hidebysig specialname rtspecialname static default void .cctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0x9E90
      // Code size 76 (0x4C)
      .maxstack 1
      .locals init()
      IL_0000: ldstr "TargetPath"
      IL_0005: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_000a: stsfld class [GodotSharp]Godot.StringName CameraRig/PropertyName::TargetPath
      IL_000f: ldstr "FollowLerp"
      IL_0014: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0019: stsfld class [GodotSharp]Godot.StringName CameraRig/PropertyName::FollowLerp
      IL_001e: ldstr "OrbitSpeed"
      IL_0023: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0028: stsfld class [GodotSharp]Godot.StringName CameraRig/PropertyName::OrbitSpeed
      IL_002d: ldstr "_target"
      IL_0032: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0037: stsfld class [GodotSharp]Godot.StringName CameraRig/PropertyName::_target
      IL_003c: ldstr "_dragging"
      IL_0041: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0046: stsfld class [GodotSharp]Godot.StringName CameraRig/PropertyName::_dragging
      IL_004b: ret
    } // End of method System.Void CameraRig/PropertyName::.cctor()
  } // End of class CameraRig/PropertyName

  .class nested public auto ansi beforefieldinit SignalName extends [GodotSharp]Godot.Node3D/SignalName
  {
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0x9EE8
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.Node3D/SignalName::.ctor()
      IL_0006: ret
    } // End of method System.Void CameraRig/SignalName::.ctor()
  } // End of class CameraRig/SignalName
} // End of class CameraRig

.class public auto ansi beforefieldinit GameState extends [GodotSharp]Godot.Node
{
  .custom instance void class [GodotSharp]Godot.ScriptPathAttribute::.ctor(string) = ( 01 00 1A 72 65 73 3A 2F 2F 73 63 72 69 70 74 73 2F 47 61 6D 65 53 74 61 74 65 2E 63 73 00 00 ) // ...res...scripts.GameState.cs..
  .field private static class GameState '<Instance>k__BackingField'
  .custom instance void class [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) // ....
  .field public uint64 CarriedMark
  .field public uint64 WorldSeal
  .field public static uint64 TrueSeal
  .field private static initonly byte[] SealedRecord
  .method public hidebysig specialname static default GameState get_Instance() cil managed
  {
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x383E
    // Code size 6 (0x6)
    .maxstack 8
    IL_0000: ldsfld class GameState GameState::'<Instance>k__BackingField'
    IL_0005: ret
  } // End of method GameState GameState::get_Instance()
  .method private hidebysig specialname static default void set_Instance(class GameState 'value') cil managed
  {
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x3845
    // Code size 7 (0x7)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: stsfld class GameState GameState::'<Instance>k__BackingField'
    IL_0006: ret
  } // End of method System.Void GameState::set_Instance(GameState)
  .method public hidebysig virtual instance default void _EnterTree() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x384D
    // Code size 7 (0x7)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: call void class GameState::set_Instance(GameState)
    IL_0006: ret
  } // End of method System.Void GameState::_EnterTree()
  .method public hidebysig virtual instance default void _Process(double delta) cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x3855
    // Code size 18 (0x12)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: ldarg.0
    IL_0002: ldfld uint64 GameState::CarriedMark
    IL_0007: call uint64 class GameState::Mix(uint64)
    IL_000c: stfld uint64 GameState::WorldSeal
    IL_0011: ret
  } // End of method System.Void GameState::_Process(System.Double)
  .method public hidebysig specialname instance default bool get_WorldIsAligned() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x3868
    // Code size 18 (0x12)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: ldfld uint64 GameState::WorldSeal
    IL_0006: ldc.i8 -2764723033133996666
    IL_000f: ceq
    IL_0011: ret
  } // End of method System.Boolean GameState::get_WorldIsAligned()
  .method public hidebysig static default uint64 Mix(uint64 x) cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x387B
    // Code size 47 (0x2F)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: ldc.i8 -7046029254386353131
    IL_000a: add
    IL_000b: dup
    IL_000c: ldc.i4.s 30
    IL_000e: shr.un
    IL_000f: xor
    IL_0010: ldc.i8 -4658895280553007687
    IL_0019: mul
    IL_001a: dup
    IL_001b: ldc.i4.s 27
    IL_001d: shr.un
    IL_001e: xor
    IL_001f: ldc.i8 -7723592293110705685
    IL_0028: mul
    IL_0029: dup
    IL_002a: ldc.i4.s 31
    IL_002c: shr.un
    IL_002d: xor
    IL_002e: ret
  } // End of method System.UInt64 GameState::Mix(System.UInt64)
  .method public hidebysig instance default string UnsealRegistry() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x38AC
    // Code size 275 (0x113)
    .maxstack 5
    .locals init(byte[] V_0, byte[] V_1, class [System.Runtime]System.Text.StringBuilder V_2, class [System.Security.Cryptography]System.Security.Cryptography.SHA256 V_3, class [System.Security.Cryptography]System.Security.Cryptography.SHA256 V_4, int32 V_5, int32 V_6, byte[] V_7, byte[] V_8, int32 V_9, byte[] V_10, int32 V_11, byte V_12)
    IL_0000: call [System.Security.Cryptography]System.Security.Cryptography.SHA256 class [System.Security.Cryptography]System.Security.Cryptography.SHA256::Create()
    IL_0005: stloc.3
    IL_0006: ldloc.3
    IL_0007: ldarg.0
    IL_0008: ldfld uint64 GameState::CarriedMark
    IL_000d: call byte[] class [System.Runtime]System.BitConverter::GetBytes(uint64)
    IL_0012: callvirt instance byte[] class [System.Security.Cryptography]System.Security.Cryptography.HashAlgorithm::ComputeHash(byte[])
    IL_0017: stloc.0
    IL_0018: leave.s     IL_0024
    IL_001a: ldloc.3
    IL_001b: brfalse.s     IL_0023
    IL_001d: ldloc.3
    IL_001e: callvirt instance void class [System.Runtime]System.IDisposable::Dispose()
    IL_0023: endfinally
    IL_0024: ldsfld byte[] GameState::SealedRecord
    IL_0029: ldlen
    IL_002a: conv.i4
    IL_002b: newarr class System.Byte
    IL_0030: stloc.1
    IL_0031: call [System.Security.Cryptography]System.Security.Cryptography.SHA256 class [System.Security.Cryptography]System.Security.Cryptography.SHA256::Create()
    IL_0036: stloc.s class V_4
    IL_0038: ldc.i4.0
    IL_0039: stloc.s class V_5
    IL_003b: ldc.i4.0
    IL_003c: stloc.s class V_6
    IL_003e: br.s     IL_00b4
    IL_0040: ldloc.0
    IL_0041: ldlen
    IL_0042: conv.i4
    IL_0043: ldc.i4.4
    IL_0044: add
    IL_0045: newarr class System.Byte
    IL_004a: stloc.s class V_7
    IL_004c: ldloc.0
    IL_004d: ldc.i4.0
    IL_004e: ldloc.s class V_7
    IL_0050: ldc.i4.0
    IL_0051: ldloc.0
    IL_0052: ldlen
    IL_0053: conv.i4
    IL_0054: call void class [System.Runtime]System.Buffer::BlockCopy([System.Runtime]System.Array, int32, [System.Runtime]System.Array, int32, int32)
    IL_0059: ldloc.s class V_6
    IL_005b: call byte[] class [System.Runtime]System.BitConverter::GetBytes(int32)
    IL_0060: ldc.i4.0
    IL_0061: ldloc.s class V_7
    IL_0063: ldloc.0
    IL_0064: ldlen
    IL_0065: conv.i4
    IL_0066: ldc.i4.4
    IL_0067: call void class [System.Runtime]System.Buffer::BlockCopy([System.Runtime]System.Array, int32, [System.Runtime]System.Array, int32, int32)
    IL_006c: ldloc.s class V_4
    IL_006e: ldloc.s class V_7
    IL_0070: callvirt instance byte[] class [System.Security.Cryptography]System.Security.Cryptography.HashAlgorithm::ComputeHash(byte[])
    IL_0075: stloc.s class V_8
    IL_0077: ldc.i4.0
    IL_0078: stloc.s class V_9
    IL_007a: br.s     IL_009b
    IL_007c: ldloc.1
    IL_007d: ldloc.s class V_5
    IL_007f: ldsfld byte[] GameState::SealedRecord
    IL_0084: ldloc.s class V_5
    IL_0086: ldelem.u1
    IL_0087: ldloc.s class V_8
    IL_0089: ldloc.s class V_9
    IL_008b: ldelem.u1
    IL_008c: xor
    IL_008d: conv.u1
    IL_008e: stelem.i1
    IL_008f: ldloc.s class V_9
    IL_0091: ldc.i4.1
    IL_0092: add
    IL_0093: stloc.s class V_9
    IL_0095: ldloc.s class V_5
    IL_0097: ldc.i4.1
    IL_0098: add
    IL_0099: stloc.s class V_5
    IL_009b: ldloc.s class V_9
    IL_009d: ldloc.s class V_8
    IL_009f: ldlen
    IL_00a0: conv.i4
    IL_00a1: bge.s     IL_00ae
    IL_00a3: ldloc.s class V_5
    IL_00a5: ldsfld byte[] GameState::SealedRecord
    IL_00aa: ldlen
    IL_00ab: conv.i4
    IL_00ac: blt.s     IL_007c
    IL_00ae: ldloc.s class V_6
    IL_00b0: ldc.i4.1
    IL_00b1: add
    IL_00b2: stloc.s class V_6
    IL_00b4: ldloc.s class V_5
    IL_00b6: ldsfld byte[] GameState::SealedRecord
    IL_00bb: ldlen
    IL_00bc: conv.i4
    IL_00bd: blt.s     IL_0040
    IL_00bf: leave.s     IL_00cd
    IL_00c1: ldloc.s class V_4
    IL_00c3: brfalse.s     IL_00cc
    IL_00c5: ldloc.s class V_4
    IL_00c7: callvirt instance void class [System.Runtime]System.IDisposable::Dispose()
    IL_00cc: endfinally
    IL_00cd: newobj instance void class [System.Runtime]System.Text.StringBuilder::.ctor()
    IL_00d2: stloc.2
    IL_00d3: ldloc.1
    IL_00d4: stloc.s class V_10
    IL_00d6: ldc.i4.0
    IL_00d7: stloc.s class V_11
    IL_00d9: br.s     IL_0104
    IL_00db: ldloc.s class V_10
    IL_00dd: ldloc.s class V_11
    IL_00df: ldelem.u1
    IL_00e0: stloc.s class V_12
    IL_00e2: ldloc.2
    IL_00e3: ldloc.s class V_12
    IL_00e5: ldc.i4.s 32
    IL_00e7: blt.s     IL_00ef
    IL_00e9: ldloc.s class V_12
    IL_00eb: ldc.i4.s 127
    IL_00ed: blt.s     IL_00f6
    IL_00ef: ldc.i4 9647
    IL_00f4: br.s     IL_00f8
    IL_00f6: ldloc.s class V_12
    IL_00f8: callvirt instance [System.Runtime]System.Text.StringBuilder class [System.Runtime]System.Text.StringBuilder::Append(char)
    IL_00fd: pop
    IL_00fe: ldloc.s class V_11
    IL_0100: ldc.i4.1
    IL_0101: add
    IL_0102: stloc.s class V_11
    IL_0104: ldloc.s class V_11
    IL_0106: ldloc.s class V_10
    IL_0108: ldlen
    IL_0109: conv.i4
    IL_010a: blt.s     IL_00db
    IL_010c: ldloc.2
    IL_010d: callvirt instance string class [System.Runtime]System.Object::ToString()
    IL_0112: ret
  } // End of method System.String GameState::UnsealRegistry()
  .method hidebysig static default [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo> GetGodotMethodList() cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x39E8
    // Code size 270 (0x10E)
    .maxstack 13
    .locals init()
    IL_0000: ldc.i4.4
    IL_0001: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::.ctor(int32)
    IL_0006: dup
    IL_0007: ldsfld class [GodotSharp]Godot.StringName GameState/MethodName::_EnterTree
    IL_000c: ldc.i4.0
    IL_000d: conv.i8
    IL_000e: ldstr ""
    IL_0013: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0018: ldc.i4.0
    IL_0019: conv.i8
    IL_001a: ldstr ""
    IL_001f: ldc.i4.6
    IL_0020: conv.i8
    IL_0021: ldc.i4.0
    IL_0022: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0027: ldc.i4.1
    IL_0028: conv.i8
    IL_0029: ldnull
    IL_002a: ldnull
    IL_002b: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_0030: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_0035: dup
    IL_0036: ldsfld class [GodotSharp]Godot.StringName GameState/MethodName::_Process
    IL_003b: ldc.i4.0
    IL_003c: conv.i8
    IL_003d: ldstr ""
    IL_0042: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0047: ldc.i4.0
    IL_0048: conv.i8
    IL_0049: ldstr ""
    IL_004e: ldc.i4.6
    IL_004f: conv.i8
    IL_0050: ldc.i4.0
    IL_0051: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0056: ldc.i4.1
    IL_0057: conv.i8
    IL_0058: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_005d: dup
    IL_005e: ldc.i4.3
    IL_005f: conv.i8
    IL_0060: ldstr "delta"
    IL_0065: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_006a: ldc.i4.0
    IL_006b: conv.i8
    IL_006c: ldstr ""
    IL_0071: ldc.i4.6
    IL_0072: conv.i8
    IL_0073: ldc.i4.0
    IL_0074: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0079: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_007e: ldnull
    IL_007f: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_0084: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_0089: dup
    IL_008a: ldsfld class [GodotSharp]Godot.StringName GameState/MethodName::Mix
    IL_008f: ldc.i4.2
    IL_0090: conv.i8
    IL_0091: ldstr ""
    IL_0096: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_009b: ldc.i4.0
    IL_009c: conv.i8
    IL_009d: ldstr ""
    IL_00a2: ldc.i4.6
    IL_00a3: conv.i8
    IL_00a4: ldc.i4.0
    IL_00a5: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_00aa: ldc.i4.s 33
    IL_00ac: conv.i8
    IL_00ad: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_00b2: dup
    IL_00b3: ldc.i4.2
    IL_00b4: conv.i8
    IL_00b5: ldstr "x"
    IL_00ba: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_00bf: ldc.i4.0
    IL_00c0: conv.i8
    IL_00c1: ldstr ""
    IL_00c6: ldc.i4.6
    IL_00c7: conv.i8
    IL_00c8: ldc.i4.0
    IL_00c9: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_00ce: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_00d3: ldnull
    IL_00d4: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_00d9: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_00de: dup
    IL_00df: ldsfld class [GodotSharp]Godot.StringName GameState/MethodName::UnsealRegistry
    IL_00e4: ldc.i4.4
    IL_00e5: conv.i8
    IL_00e6: ldstr ""
    IL_00eb: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_00f0: ldc.i4.0
    IL_00f1: conv.i8
    IL_00f2: ldstr ""
    IL_00f7: ldc.i4.6
    IL_00f8: conv.i8
    IL_00f9: ldc.i4.0
    IL_00fa: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_00ff: ldc.i4.1
    IL_0100: conv.i8
    IL_0101: ldnull
    IL_0102: ldnull
    IL_0103: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_0108: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_010d: ret
  } // End of method System.Collections.Generic.List`1<Godot.Bridge.MethodInfo> GameState::GetGodotMethodList()
  .method hidebysig virtual instance default bool InvokeGodotClassMethod(requiredmodifier 'method', valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs args, byreference ret) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x3B04
    // Code size 199 (0xC7)
    .maxstack 4
    .locals init(uint64 V_0, string V_1)
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName GameState/MethodName::_EnterTree
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_0025
    IL_000d: ldarga.s class args
    IL_000f: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0014: brtrue.s     IL_0025
    IL_0016: ldarg.0
    IL_0017: callvirt instance void class [GodotSharp]Godot.Node::_EnterTree()
    IL_001c: ldarg.3
    IL_001d: initobj class Godot.NativeInterop.godot_variant
    IL_0023: ldc.i4.1
    IL_0024: ret
    IL_0025: ldarg.1
    IL_0026: ldsfld class [GodotSharp]Godot.StringName GameState/MethodName::_Process
    IL_002b: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0030: brfalse.s     IL_0058
    IL_0032: ldarga.s class args
    IL_0034: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0039: ldc.i4.1
    IL_003a: bne.un.s     IL_0058
    IL_003c: ldarg.0
    IL_003d: ldarga.s class args
    IL_003f: ldc.i4.0
    IL_0040: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_0045: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<double>(Godot.NativeInterop.godot_variant&)
    IL_004a: callvirt instance void class [GodotSharp]Godot.Node::_Process(double)
    IL_004f: ldarg.3
    IL_0050: initobj class Godot.NativeInterop.godot_variant
    IL_0056: ldc.i4.1
    IL_0057: ret
    IL_0058: ldarg.1
    IL_0059: ldsfld class [GodotSharp]Godot.StringName GameState/MethodName::Mix
    IL_005e: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0063: brfalse.s     IL_0091
    IL_0065: ldarga.s class args
    IL_0067: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_006c: ldc.i4.1
    IL_006d: bne.un.s     IL_0091
    IL_006f: ldarga.s class args
    IL_0071: ldc.i4.0
    IL_0072: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_0077: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<uint64>(Godot.NativeInterop.godot_variant&)
    IL_007c: call uint64 class GameState::Mix(uint64)
    IL_0081: stloc.0
    IL_0082: ldarg.3
    IL_0083: ldloca.s class V_0
    IL_0085: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<uint64>(!!0&)
    IL_008a: stobj class Godot.NativeInterop.godot_variant
    IL_008f: ldc.i4.1
    IL_0090: ret
    IL_0091: ldarg.1
    IL_0092: ldsfld class [GodotSharp]Godot.StringName GameState/MethodName::UnsealRegistry
    IL_0097: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_009c: brfalse.s     IL_00bd
    IL_009e: ldarga.s class args
    IL_00a0: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_00a5: brtrue.s     IL_00bd
    IL_00a7: ldarg.0
    IL_00a8: call instance string class GameState::UnsealRegistry()
    IL_00ad: stloc.1
    IL_00ae: ldarg.3
    IL_00af: ldloca.s class V_1
    IL_00b1: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<string>(!!0&)
    IL_00b6: stobj class Godot.NativeInterop.godot_variant
    IL_00bb: ldc.i4.1
    IL_00bc: ret
    IL_00bd: ldarg.0
    IL_00be: ldarg.1
    IL_00bf: ldarg.2
    IL_00c0: ldarg.3
    IL_00c1: call instance bool class [GodotSharp]Godot.Node::InvokeGodotClassMethod(requiredmodifier, valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs, byreference)
    IL_00c6: ret
  } // End of method System.Boolean GameState::InvokeGodotClassMethod(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute),Godot.NativeInterop.NativeVariantPtrArgs,Godot.NativeInterop.godot_variant&)
  .method hidebysig static default bool InvokeGodotClassStaticMethod(byreference 'method', valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs args, byreference ret) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x3BD8
    // Code size 66 (0x42)
    .maxstack 2
    .locals init(uint64 V_0)
    IL_0000: ldarg.0
    IL_0001: ldsfld class [GodotSharp]Godot.StringName GameState/MethodName::Mix
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_0039
    IL_000d: ldarga.s class args
    IL_000f: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0014: ldc.i4.1
    IL_0015: bne.un.s     IL_0039
    IL_0017: ldarga.s class args
    IL_0019: ldc.i4.0
    IL_001a: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_001f: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<uint64>(Godot.NativeInterop.godot_variant&)
    IL_0024: call uint64 class GameState::Mix(uint64)
    IL_0029: stloc.0
    IL_002a: ldarg.2
    IL_002b: ldloca.s class V_0
    IL_002d: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<uint64>(!!0&)
    IL_0032: stobj class Godot.NativeInterop.godot_variant
    IL_0037: ldc.i4.1
    IL_0038: ret
    IL_0039: ldarg.2
    IL_003a: initobj class Godot.NativeInterop.godot_variant
    IL_0040: ldc.i4.0
    IL_0041: ret
  } // End of method System.Boolean GameState::InvokeGodotClassStaticMethod(Godot.NativeInterop.godot_string_name&,Godot.NativeInterop.NativeVariantPtrArgs,Godot.NativeInterop.godot_variant&)
  .method hidebysig virtual instance default bool HasGodotClassMethod(requiredmodifier 'method') cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x3C28
    // Code size 68 (0x44)
    .maxstack 2
    .locals init()
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName GameState/MethodName::_EnterTree
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_000f
    IL_000d: ldc.i4.1
    IL_000e: ret
    IL_000f: ldarg.1
    IL_0010: ldsfld class [GodotSharp]Godot.StringName GameState/MethodName::_Process
    IL_0015: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_001a: brfalse.s     IL_001e
    IL_001c: ldc.i4.1
    IL_001d: ret
    IL_001e: ldarg.1
    IL_001f: ldsfld class [GodotSharp]Godot.StringName GameState/MethodName::Mix
    IL_0024: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0029: brfalse.s     IL_002d
    IL_002b: ldc.i4.1
    IL_002c: ret
    IL_002d: ldarg.1
    IL_002e: ldsfld class [GodotSharp]Godot.StringName GameState/MethodName::UnsealRegistry
    IL_0033: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0038: brfalse.s     IL_003c
    IL_003a: ldc.i4.1
    IL_003b: ret
    IL_003c: ldarg.0
    IL_003d: ldarg.1
    IL_003e: call instance bool class [GodotSharp]Godot.Node::HasGodotClassMethod(requiredmodifier)
    IL_0043: ret
  } // End of method System.Boolean GameState::HasGodotClassMethod(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute))
  .method hidebysig virtual instance default bool SetGodotClassPropertyValue(requiredmodifier name, requiredmodifier 'value') cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    .param [2]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x3C78
    // Code size 63 (0x3F)
    .maxstack 8
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName GameState/PropertyName::CarriedMark
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_001b
    IL_000d: ldarg.0
    IL_000e: ldarg.2
    IL_000f: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<uint64>(Godot.NativeInterop.godot_variant&)
    IL_0014: stfld uint64 GameState::CarriedMark
    IL_0019: ldc.i4.1
    IL_001a: ret
    IL_001b: ldarg.1
    IL_001c: ldsfld class [GodotSharp]Godot.StringName GameState/PropertyName::WorldSeal
    IL_0021: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0026: brfalse.s     IL_0036
    IL_0028: ldarg.0
    IL_0029: ldarg.2
    IL_002a: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<uint64>(Godot.NativeInterop.godot_variant&)
    IL_002f: stfld uint64 GameState::WorldSeal
    IL_0034: ldc.i4.1
    IL_0035: ret
    IL_0036: ldarg.0
    IL_0037: ldarg.1
    IL_0038: ldarg.2
    IL_0039: call instance bool class [GodotSharp]Godot.GodotObject::SetGodotClassPropertyValue(requiredmodifier, requiredmodifier)
    IL_003e: ret
  } // End of method System.Boolean GameState::SetGodotClassPropertyValue(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute),Godot.NativeInterop.godot_variant& modreq(System.Runtime.InteropServices.InAttribute))
  .method hidebysig virtual instance default bool GetGodotClassPropertyValue(requiredmodifier name, byreference 'value') cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x3CB8
    // Code size 108 (0x6C)
    .maxstack 3
    .locals init(bool V_0)
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName GameState/PropertyName::WorldIsAligned
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_0023
    IL_000d: ldarg.2
    IL_000e: ldarg.0
    IL_000f: call instance bool class GameState::get_WorldIsAligned()
    IL_0014: stloc.0
    IL_0015: ldloca.s class V_0
    IL_0017: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<bool>(!!0&)
    IL_001c: stobj class Godot.NativeInterop.godot_variant
    IL_0021: ldc.i4.1
    IL_0022: ret
    IL_0023: ldarg.1
    IL_0024: ldsfld class [GodotSharp]Godot.StringName GameState/PropertyName::CarriedMark
    IL_0029: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_002e: brfalse.s     IL_0043
    IL_0030: ldarg.2
    IL_0031: ldarg.0
    IL_0032: ldflda uint64 GameState::CarriedMark
    IL_0037: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<uint64>(!!0&)
    IL_003c: stobj class Godot.NativeInterop.godot_variant
    IL_0041: ldc.i4.1
    IL_0042: ret
    IL_0043: ldarg.1
    IL_0044: ldsfld class [GodotSharp]Godot.StringName GameState/PropertyName::WorldSeal
    IL_0049: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_004e: brfalse.s     IL_0063
    IL_0050: ldarg.2
    IL_0051: ldarg.0
    IL_0052: ldflda uint64 GameState::WorldSeal
    IL_0057: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<uint64>(!!0&)
    IL_005c: stobj class Godot.NativeInterop.godot_variant
    IL_0061: ldc.i4.1
    IL_0062: ret
    IL_0063: ldarg.0
    IL_0064: ldarg.1
    IL_0065: ldarg.2
    IL_0066: call instance bool class [GodotSharp]Godot.GodotObject::GetGodotClassPropertyValue(requiredmodifier, byreference)
    IL_006b: ret
  } // End of method System.Boolean GameState::GetGodotClassPropertyValue(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute),Godot.NativeInterop.godot_variant&)
  .method hidebysig static default [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo> GetGodotPropertyList() cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x3D30
    // Code size 102 (0x66)
    .maxstack 8
    .locals init()
    IL_0000: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_0005: dup
    IL_0006: ldc.i4.2
    IL_0007: conv.i8
    IL_0008: ldsfld class [GodotSharp]Godot.StringName GameState/PropertyName::CarriedMark
    IL_000d: ldc.i4.0
    IL_000e: conv.i8
    IL_000f: ldstr ""
    IL_0014: ldc.i4 4096
    IL_0019: conv.i8
    IL_001a: ldc.i4.0
    IL_001b: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0020: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0025: dup
    IL_0026: ldc.i4.2
    IL_0027: conv.i8
    IL_0028: ldsfld class [GodotSharp]Godot.StringName GameState/PropertyName::WorldSeal
    IL_002d: ldc.i4.0
    IL_002e: conv.i8
    IL_002f: ldstr ""
    IL_0034: ldc.i4 4096
    IL_0039: conv.i8
    IL_003a: ldc.i4.0
    IL_003b: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0040: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0045: dup
    IL_0046: ldc.i4.1
    IL_0047: conv.i8
    IL_0048: ldsfld class [GodotSharp]Godot.StringName GameState/PropertyName::WorldIsAligned
    IL_004d: ldc.i4.0
    IL_004e: conv.i8
    IL_004f: ldstr ""
    IL_0054: ldc.i4 4096
    IL_0059: conv.i8
    IL_005a: ldc.i4.0
    IL_005b: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0060: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0065: ret
  } // End of method System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo> GameState::GetGodotPropertyList()
  .method hidebysig virtual instance default void SaveGodotObjectData(class [GodotSharp]Godot.Bridge.GodotSerializationInfo info) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x3DA2
    // Code size 52 (0x34)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: ldarg.1
    IL_0002: call instance void class [GodotSharp]Godot.GodotObject::SaveGodotObjectData([GodotSharp]Godot.Bridge.GodotSerializationInfo)
    IL_0007: ldarg.1
    IL_0008: ldsfld class [GodotSharp]Godot.StringName GameState/PropertyName::CarriedMark
    IL_000d: ldarg.0
    IL_000e: ldflda uint64 GameState::CarriedMark
    IL_0013: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<uint64>(!!0&)
    IL_0018: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_001d: ldarg.1
    IL_001e: ldsfld class [GodotSharp]Godot.StringName GameState/PropertyName::WorldSeal
    IL_0023: ldarg.0
    IL_0024: ldflda uint64 GameState::WorldSeal
    IL_0029: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<uint64>(!!0&)
    IL_002e: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_0033: ret
  } // End of method System.Void GameState::SaveGodotObjectData(Godot.Bridge.GodotSerializationInfo)
  .method hidebysig virtual instance default void RestoreGodotObjectData(class [GodotSharp]Godot.Bridge.GodotSerializationInfo info) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x3DD8
    // Code size 64 (0x40)
    .maxstack 3
    .locals init(valuetype [GodotSharp]Godot.Variant V_0, valuetype [GodotSharp]Godot.Variant V_1)
    IL_0000: ldarg.0
    IL_0001: ldarg.1
    IL_0002: call instance void class [GodotSharp]Godot.GodotObject::RestoreGodotObjectData([GodotSharp]Godot.Bridge.GodotSerializationInfo)
    IL_0007: ldarg.1
    IL_0008: ldsfld class [GodotSharp]Godot.StringName GameState/PropertyName::CarriedMark
    IL_000d: ldloca.s class V_0
    IL_000f: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_0014: brfalse.s     IL_0023
    IL_0016: ldarg.0
    IL_0017: ldloca.s class V_0
    IL_0019: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<uint64>()
    IL_001e: stfld uint64 GameState::CarriedMark
    IL_0023: ldarg.1
    IL_0024: ldsfld class [GodotSharp]Godot.StringName GameState/PropertyName::WorldSeal
    IL_0029: ldloca.s class V_1
    IL_002b: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_0030: brfalse.s     IL_003f
    IL_0032: ldarg.0
    IL_0033: ldloca.s class V_1
    IL_0035: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<uint64>()
    IL_003a: stfld uint64 GameState::WorldSeal
    IL_003f: ret
  } // End of method System.Void GameState::RestoreGodotObjectData(Godot.Bridge.GodotSerializationInfo)
  .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x3E24
    // Code size 7 (0x7)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: call instance void class [GodotSharp]Godot.Node::.ctor()
    IL_0006: ret
  } // End of method System.Void GameState::.ctor()
  .method private hidebysig specialname rtspecialname static default void .cctor() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x3E2C
    // Code size 24 (0x18)
    .maxstack 8
    IL_0000: ldc.i4.s 56
    IL_0002: newarr class System.Byte
    IL_0007: dup
    IL_0008: ldtoken <PrivateImplementationDetails>/__StaticArrayInitTypeSize=56 <PrivateImplementationDetails>::F25564A650504A5C719A18D6AEB45B40B68D931B7C4EA951A75B73C7C9BB3FC2
    IL_000d: call void class [System.Runtime]System.Runtime.CompilerServices.RuntimeHelpers::InitializeArray([System.Runtime]System.Array, valuetype [System.Runtime]System.RuntimeFieldHandle)
    IL_0012: stsfld byte[] GameState::SealedRecord
    IL_0017: ret
  } // End of method System.Void GameState::.cctor()
  .property GameState Instance ()
  {
    .get default GameState GameState::get_Instance ()
    .set default void GameState::set_Instance (GameState 'value')
  } // End of property GameState GameState::Instance()
  .property instance bool WorldIsAligned ()
  {
    .get instance default bool GameState::get_WorldIsAligned ()
  } // End of property System.Boolean GameState::WorldIsAligned()

  .class nested public auto ansi beforefieldinit MethodName extends [GodotSharp]Godot.Node/MethodName
  {
    .field public static initonly class [GodotSharp]Godot.StringName _EnterTree
    .field public static initonly class [GodotSharp]Godot.StringName _Process
    .field public static initonly class [GodotSharp]Godot.StringName Mix
    .field public static initonly class [GodotSharp]Godot.StringName UnsealRegistry
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0x9EF0
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.Node/MethodName::.ctor()
      IL_0006: ret
    } // End of method System.Void GameState/MethodName::.ctor()
    .method private hidebysig specialname rtspecialname static default void .cctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0x9EF8
      // Code size 61 (0x3D)
      .maxstack 8
      IL_0000: ldstr "_EnterTree"
      IL_0005: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_000a: stsfld class [GodotSharp]Godot.StringName GameState/MethodName::_EnterTree
      IL_000f: ldstr "_Process"
      IL_0014: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0019: stsfld class [GodotSharp]Godot.StringName GameState/MethodName::_Process
      IL_001e: ldstr "Mix"
      IL_0023: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0028: stsfld class [GodotSharp]Godot.StringName GameState/MethodName::Mix
      IL_002d: ldstr "UnsealRegistry"
      IL_0032: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0037: stsfld class [GodotSharp]Godot.StringName GameState/MethodName::UnsealRegistry
      IL_003c: ret
    } // End of method System.Void GameState/MethodName::.cctor()
  } // End of class GameState/MethodName

  .class nested public auto ansi beforefieldinit PropertyName extends [GodotSharp]Godot.Node/PropertyName
  {
    .field public static initonly class [GodotSharp]Godot.StringName WorldIsAligned
    .field public static initonly class [GodotSharp]Godot.StringName CarriedMark
    .field public static initonly class [GodotSharp]Godot.StringName WorldSeal
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0x9F36
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.Node/PropertyName::.ctor()
      IL_0006: ret
    } // End of method System.Void GameState/PropertyName::.ctor()
    .method private hidebysig specialname rtspecialname static default void .cctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0x9F3E
      // Code size 46 (0x2E)
      .maxstack 8
      IL_0000: ldstr "WorldIsAligned"
      IL_0005: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_000a: stsfld class [GodotSharp]Godot.StringName GameState/PropertyName::WorldIsAligned
      IL_000f: ldstr "CarriedMark"
      IL_0014: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0019: stsfld class [GodotSharp]Godot.StringName GameState/PropertyName::CarriedMark
      IL_001e: ldstr "WorldSeal"
      IL_0023: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0028: stsfld class [GodotSharp]Godot.StringName GameState/PropertyName::WorldSeal
      IL_002d: ret
    } // End of method System.Void GameState/PropertyName::.cctor()
  } // End of class GameState/PropertyName

  .class nested public auto ansi beforefieldinit SignalName extends [GodotSharp]Godot.Node/SignalName
  {
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0x9F6D
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.Node/SignalName::.ctor()
      IL_0006: ret
    } // End of method System.Void GameState/SignalName::.ctor()
  } // End of class GameState/SignalName
} // End of class GameState

.class public auto ansi beforefieldinit Hud extends [GodotSharp]Godot.CanvasLayer
{
  .custom instance void class [GodotSharp]Godot.ScriptPathAttribute::.ctor(string) = ( 01 00 14 72 65 73 3A 2F 2F 73 63 72 69 70 74 73 2F 48 75 64 2E 63 73 00 00 ) // ...res...scripts.Hud.cs..
  .field private class [GodotSharp]Godot.Label _mark
  .field private class [GodotSharp]Godot.Label _seal
  .field private class [GodotSharp]Godot.Label _status
  .method public hidebysig virtual instance default void _Ready() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x3E48
    // Code size 67 (0x43)
    .maxstack 3
    .locals init()
    IL_0000: ldarg.0
    IL_0001: ldarg.0
    IL_0002: ldstr "Plate/Readout/Mark"
    IL_0007: call [GodotSharp]Godot.NodePath class [GodotSharp]Godot.NodePath::op_Implicit(string)
    IL_000c: call instance !!0 class [GodotSharp]Godot.Node::GetNodeOrNull<class [GodotSharp]Godot.Label>(Godot.NodePath)
    IL_0011: stfld class [GodotSharp]Godot.Label Hud::_mark
    IL_0016: ldarg.0
    IL_0017: ldarg.0
    IL_0018: ldstr "Plate/Readout/Seal"
    IL_001d: call [GodotSharp]Godot.NodePath class [GodotSharp]Godot.NodePath::op_Implicit(string)
    IL_0022: call instance !!0 class [GodotSharp]Godot.Node::GetNodeOrNull<class [GodotSharp]Godot.Label>(Godot.NodePath)
    IL_0027: stfld class [GodotSharp]Godot.Label Hud::_seal
    IL_002c: ldarg.0
    IL_002d: ldarg.0
    IL_002e: ldstr "Plate/Readout/Status"
    IL_0033: call [GodotSharp]Godot.NodePath class [GodotSharp]Godot.NodePath::op_Implicit(string)
    IL_0038: call instance !!0 class [GodotSharp]Godot.Node::GetNodeOrNull<class [GodotSharp]Godot.Label>(Godot.NodePath)
    IL_003d: stfld class [GodotSharp]Godot.Label Hud::_status
    IL_0042: ret
  } // End of method System.Void Hud::_Ready()
  .method public hidebysig virtual instance default void _Process(double delta) cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x3E98
    // Code size 253 (0xFD)
    .maxstack 5
    .locals init(class GameState V_0, valuetype [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler V_1)
    IL_0000: call GameState class GameState::get_Instance()
    IL_0005: stloc.0
    IL_0006: ldloc.0
    IL_0007: brtrue.s     IL_000a
    IL_0009: ret
    IL_000a: ldarg.0
    IL_000b: ldfld class [GodotSharp]Godot.Label Hud::_mark
    IL_0010: brfalse.s     IL_004c
    IL_0012: ldarg.0
    IL_0013: ldfld class [GodotSharp]Godot.Label Hud::_mark
    IL_0018: ldloca.s class V_1
    IL_001a: ldc.i4.s 17
    IL_001c: ldc.i4.1
    IL_001d: call instance void class valuetype [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor(int32, int32)
    IL_0022: ldloca.s class V_1
    IL_0024: ldstr "Carried Mark : 0x"
    IL_0029: call instance void class valuetype [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral(string)
    IL_002e: ldloca.s class V_1
    IL_0030: ldloc.0
    IL_0031: ldfld uint64 GameState::CarriedMark
    IL_0036: ldstr "X16"
    IL_003b: call instance System.Void class valuetype [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted<uint64>(!!0, System.String)
    IL_0040: ldloca.s class V_1
    IL_0042: call instance string class valuetype [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear()
    IL_0047: callvirt instance void class [GodotSharp]Godot.Label::set_Text(string)
    IL_004c: ldarg.0
    IL_004d: ldfld class [GodotSharp]Godot.Label Hud::_seal
    IL_0052: brfalse.s     IL_008e
    IL_0054: ldarg.0
    IL_0055: ldfld class [GodotSharp]Godot.Label Hud::_seal
    IL_005a: ldloca.s class V_1
    IL_005c: ldc.i4.s 17
    IL_005e: ldc.i4.1
    IL_005f: call instance void class valuetype [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor(int32, int32)
    IL_0064: ldloca.s class V_1
    IL_0066: ldstr "World Seal   : 0x"
    IL_006b: call instance void class valuetype [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral(string)
    IL_0070: ldloca.s class V_1
    IL_0072: ldloc.0
    IL_0073: ldfld uint64 GameState::WorldSeal
    IL_0078: ldstr "X16"
    IL_007d: call instance System.Void class valuetype [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted<uint64>(!!0, System.String)
    IL_0082: ldloca.s class V_1
    IL_0084: call instance string class valuetype [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear()
    IL_0089: callvirt instance void class [GodotSharp]Godot.Label::set_Text(string)
    IL_008e: ldarg.0
    IL_008f: ldfld class [GodotSharp]Godot.Label Hud::_status
    IL_0094: brfalse.s     IL_00fc
    IL_0096: ldarg.0
    IL_0097: ldfld class [GodotSharp]Godot.Label Hud::_status
    IL_009c: ldloc.0
    IL_009d: callvirt instance bool class GameState::get_WorldIsAligned()
    IL_00a2: brtrue.s     IL_00ab
    IL_00a4: ldstr "The vow-stones are dark. Your mark is not the true seal."
    IL_00a9: br.s     IL_00b0
    IL_00ab: ldstr "The vow-stones answer. Cross the rift."
    IL_00b0: callvirt instance void class [GodotSharp]Godot.Label::set_Text(string)
    IL_00b5: ldarg.0
    IL_00b6: ldfld class [GodotSharp]Godot.Label Hud::_status
    IL_00bb: ldloc.0
    IL_00bc: callvirt instance bool class GameState::get_WorldIsAligned()
    IL_00c1: brtrue.s     IL_00de
    IL_00c3: ldc.r4 0.8
    IL_00c8: ldc.r4 0.55
    IL_00cd: ldc.r4 0.42
    IL_00d2: ldc.r4 1
    IL_00d7: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_00dc: br.s     IL_00f7
    IL_00de: ldc.r4 0.98
    IL_00e3: ldc.r4 0.78
    IL_00e8: ldc.r4 0.32
    IL_00ed: ldc.r4 1
    IL_00f2: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_00f7: callvirt instance void class [GodotSharp]Godot.CanvasItem::set_Modulate(valuetype [GodotSharp]Godot.Color)
    IL_00fc: ret
  } // End of method System.Void Hud::_Process(System.Double)
  .method hidebysig static default [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo> GetGodotMethodList() cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x3FA4
    // Code size 138 (0x8A)
    .maxstack 13
    .locals init()
    IL_0000: ldc.i4.2
    IL_0001: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::.ctor(int32)
    IL_0006: dup
    IL_0007: ldsfld class [GodotSharp]Godot.StringName Hud/MethodName::_Ready
    IL_000c: ldc.i4.0
    IL_000d: conv.i8
    IL_000e: ldstr ""
    IL_0013: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0018: ldc.i4.0
    IL_0019: conv.i8
    IL_001a: ldstr ""
    IL_001f: ldc.i4.6
    IL_0020: conv.i8
    IL_0021: ldc.i4.0
    IL_0022: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0027: ldc.i4.1
    IL_0028: conv.i8
    IL_0029: ldnull
    IL_002a: ldnull
    IL_002b: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_0030: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_0035: dup
    IL_0036: ldsfld class [GodotSharp]Godot.StringName Hud/MethodName::_Process
    IL_003b: ldc.i4.0
    IL_003c: conv.i8
    IL_003d: ldstr ""
    IL_0042: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0047: ldc.i4.0
    IL_0048: conv.i8
    IL_0049: ldstr ""
    IL_004e: ldc.i4.6
    IL_004f: conv.i8
    IL_0050: ldc.i4.0
    IL_0051: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0056: ldc.i4.1
    IL_0057: conv.i8
    IL_0058: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_005d: dup
    IL_005e: ldc.i4.3
    IL_005f: conv.i8
    IL_0060: ldstr "delta"
    IL_0065: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_006a: ldc.i4.0
    IL_006b: conv.i8
    IL_006c: ldstr ""
    IL_0071: ldc.i4.6
    IL_0072: conv.i8
    IL_0073: ldc.i4.0
    IL_0074: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0079: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_007e: ldnull
    IL_007f: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_0084: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_0089: ret
  } // End of method System.Collections.Generic.List`1<Godot.Bridge.MethodInfo> Hud::GetGodotMethodList()
  .method hidebysig virtual instance default bool InvokeGodotClassMethod(requiredmodifier 'method', valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs args, byreference ret) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x403C
    // Code size 98 (0x62)
    .maxstack 4
    .locals init()
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName Hud/MethodName::_Ready
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_0025
    IL_000d: ldarga.s class args
    IL_000f: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0014: brtrue.s     IL_0025
    IL_0016: ldarg.0
    IL_0017: callvirt instance void class [GodotSharp]Godot.Node::_Ready()
    IL_001c: ldarg.3
    IL_001d: initobj class Godot.NativeInterop.godot_variant
    IL_0023: ldc.i4.1
    IL_0024: ret
    IL_0025: ldarg.1
    IL_0026: ldsfld class [GodotSharp]Godot.StringName Hud/MethodName::_Process
    IL_002b: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0030: brfalse.s     IL_0058
    IL_0032: ldarga.s class args
    IL_0034: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0039: ldc.i4.1
    IL_003a: bne.un.s     IL_0058
    IL_003c: ldarg.0
    IL_003d: ldarga.s class args
    IL_003f: ldc.i4.0
    IL_0040: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_0045: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<double>(Godot.NativeInterop.godot_variant&)
    IL_004a: callvirt instance void class [GodotSharp]Godot.Node::_Process(double)
    IL_004f: ldarg.3
    IL_0050: initobj class Godot.NativeInterop.godot_variant
    IL_0056: ldc.i4.1
    IL_0057: ret
    IL_0058: ldarg.0
    IL_0059: ldarg.1
    IL_005a: ldarg.2
    IL_005b: ldarg.3
    IL_005c: call instance bool class [GodotSharp]Godot.CanvasLayer::InvokeGodotClassMethod(requiredmodifier, valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs, byreference)
    IL_0061: ret
  } // End of method System.Boolean Hud::InvokeGodotClassMethod(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute),Godot.NativeInterop.NativeVariantPtrArgs,Godot.NativeInterop.godot_variant&)
  .method hidebysig virtual instance default bool HasGodotClassMethod(requiredmodifier 'method') cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x40AA
    // Code size 38 (0x26)
    .maxstack 8
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName Hud/MethodName::_Ready
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_000f
    IL_000d: ldc.i4.1
    IL_000e: ret
    IL_000f: ldarg.1
    IL_0010: ldsfld class [GodotSharp]Godot.StringName Hud/MethodName::_Process
    IL_0015: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_001a: brfalse.s     IL_001e
    IL_001c: ldc.i4.1
    IL_001d: ret
    IL_001e: ldarg.0
    IL_001f: ldarg.1
    IL_0020: call instance bool class [GodotSharp]Godot.CanvasLayer::HasGodotClassMethod(requiredmodifier)
    IL_0025: ret
  } // End of method System.Boolean Hud::HasGodotClassMethod(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute))
  .method hidebysig virtual instance default bool SetGodotClassPropertyValue(requiredmodifier name, requiredmodifier 'value') cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    .param [2]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x40D4
    // Code size 90 (0x5A)
    .maxstack 3
    .locals init()
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName Hud/PropertyName::_mark
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_001b
    IL_000d: ldarg.0
    IL_000e: ldarg.2
    IL_000f: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<class [GodotSharp]Godot.Label>(Godot.NativeInterop.godot_variant&)
    IL_0014: stfld class [GodotSharp]Godot.Label Hud::_mark
    IL_0019: ldc.i4.1
    IL_001a: ret
    IL_001b: ldarg.1
    IL_001c: ldsfld class [GodotSharp]Godot.StringName Hud/PropertyName::_seal
    IL_0021: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0026: brfalse.s     IL_0036
    IL_0028: ldarg.0
    IL_0029: ldarg.2
    IL_002a: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<class [GodotSharp]Godot.Label>(Godot.NativeInterop.godot_variant&)
    IL_002f: stfld class [GodotSharp]Godot.Label Hud::_seal
    IL_0034: ldc.i4.1
    IL_0035: ret
    IL_0036: ldarg.1
    IL_0037: ldsfld class [GodotSharp]Godot.StringName Hud/PropertyName::_status
    IL_003c: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0041: brfalse.s     IL_0051
    IL_0043: ldarg.0
    IL_0044: ldarg.2
    IL_0045: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<class [GodotSharp]Godot.Label>(Godot.NativeInterop.godot_variant&)
    IL_004a: stfld class [GodotSharp]Godot.Label Hud::_status
    IL_004f: ldc.i4.1
    IL_0050: ret
    IL_0051: ldarg.0
    IL_0052: ldarg.1
    IL_0053: ldarg.2
    IL_0054: call instance bool class [GodotSharp]Godot.GodotObject::SetGodotClassPropertyValue(requiredmodifier, requiredmodifier)
    IL_0059: ret
  } // End of method System.Boolean Hud::SetGodotClassPropertyValue(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute),Godot.NativeInterop.godot_variant& modreq(System.Runtime.InteropServices.InAttribute))
  .method hidebysig virtual instance default bool GetGodotClassPropertyValue(requiredmodifier name, byreference 'value') cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x413C
    // Code size 105 (0x69)
    .maxstack 3
    .locals init()
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName Hud/PropertyName::_mark
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_0020
    IL_000d: ldarg.2
    IL_000e: ldarg.0
    IL_000f: ldflda class [GodotSharp]Godot.Label Hud::_mark
    IL_0014: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<class [GodotSharp]Godot.Label>(!!0&)
    IL_0019: stobj class Godot.NativeInterop.godot_variant
    IL_001e: ldc.i4.1
    IL_001f: ret
    IL_0020: ldarg.1
    IL_0021: ldsfld class [GodotSharp]Godot.StringName Hud/PropertyName::_seal
    IL_0026: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_002b: brfalse.s     IL_0040
    IL_002d: ldarg.2
    IL_002e: ldarg.0
    IL_002f: ldflda class [GodotSharp]Godot.Label Hud::_seal
    IL_0034: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<class [GodotSharp]Godot.Label>(!!0&)
    IL_0039: stobj class Godot.NativeInterop.godot_variant
    IL_003e: ldc.i4.1
    IL_003f: ret
    IL_0040: ldarg.1
    IL_0041: ldsfld class [GodotSharp]Godot.StringName Hud/PropertyName::_status
    IL_0046: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_004b: brfalse.s     IL_0060
    IL_004d: ldarg.2
    IL_004e: ldarg.0
    IL_004f: ldflda class [GodotSharp]Godot.Label Hud::_status
    IL_0054: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<class [GodotSharp]Godot.Label>(!!0&)
    IL_0059: stobj class Godot.NativeInterop.godot_variant
    IL_005e: ldc.i4.1
    IL_005f: ret
    IL_0060: ldarg.0
    IL_0061: ldarg.1
    IL_0062: ldarg.2
    IL_0063: call instance bool class [GodotSharp]Godot.GodotObject::GetGodotClassPropertyValue(requiredmodifier, byreference)
    IL_0068: ret
  } // End of method System.Boolean Hud::GetGodotClassPropertyValue(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute),Godot.NativeInterop.godot_variant&)
  .method hidebysig static default [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo> GetGodotPropertyList() cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x41B4
    // Code size 105 (0x69)
    .maxstack 8
    .locals init()
    IL_0000: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_0005: dup
    IL_0006: ldc.i4.s 24
    IL_0008: conv.i8
    IL_0009: ldsfld class [GodotSharp]Godot.StringName Hud/PropertyName::_mark
    IL_000e: ldc.i4.0
    IL_000f: conv.i8
    IL_0010: ldstr ""
    IL_0015: ldc.i4 4096
    IL_001a: conv.i8
    IL_001b: ldc.i4.0
    IL_001c: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0021: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0026: dup
    IL_0027: ldc.i4.s 24
    IL_0029: conv.i8
    IL_002a: ldsfld class [GodotSharp]Godot.StringName Hud/PropertyName::_seal
    IL_002f: ldc.i4.0
    IL_0030: conv.i8
    IL_0031: ldstr ""
    IL_0036: ldc.i4 4096
    IL_003b: conv.i8
    IL_003c: ldc.i4.0
    IL_003d: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0042: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0047: dup
    IL_0048: ldc.i4.s 24
    IL_004a: conv.i8
    IL_004b: ldsfld class [GodotSharp]Godot.StringName Hud/PropertyName::_status
    IL_0050: ldc.i4.0
    IL_0051: conv.i8
    IL_0052: ldstr ""
    IL_0057: ldc.i4 4096
    IL_005c: conv.i8
    IL_005d: ldc.i4.0
    IL_005e: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0063: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0068: ret
  } // End of method System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo> Hud::GetGodotPropertyList()
  .method hidebysig virtual instance default void SaveGodotObjectData(class [GodotSharp]Godot.Bridge.GodotSerializationInfo info) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x422C
    // Code size 74 (0x4A)
    .maxstack 3
    .locals init()
    IL_0000: ldarg.0
    IL_0001: ldarg.1
    IL_0002: call instance void class [GodotSharp]Godot.GodotObject::SaveGodotObjectData([GodotSharp]Godot.Bridge.GodotSerializationInfo)
    IL_0007: ldarg.1
    IL_0008: ldsfld class [GodotSharp]Godot.StringName Hud/PropertyName::_mark
    IL_000d: ldarg.0
    IL_000e: ldflda class [GodotSharp]Godot.Label Hud::_mark
    IL_0013: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<class [GodotSharp]Godot.Label>(!!0&)
    IL_0018: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_001d: ldarg.1
    IL_001e: ldsfld class [GodotSharp]Godot.StringName Hud/PropertyName::_seal
    IL_0023: ldarg.0
    IL_0024: ldflda class [GodotSharp]Godot.Label Hud::_seal
    IL_0029: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<class [GodotSharp]Godot.Label>(!!0&)
    IL_002e: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_0033: ldarg.1
    IL_0034: ldsfld class [GodotSharp]Godot.StringName Hud/PropertyName::_status
    IL_0039: ldarg.0
    IL_003a: ldflda class [GodotSharp]Godot.Label Hud::_status
    IL_003f: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<class [GodotSharp]Godot.Label>(!!0&)
    IL_0044: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_0049: ret
  } // End of method System.Void Hud::SaveGodotObjectData(Godot.Bridge.GodotSerializationInfo)
  .method hidebysig virtual instance default void RestoreGodotObjectData(class [GodotSharp]Godot.Bridge.GodotSerializationInfo info) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x4284
    // Code size 92 (0x5C)
    .maxstack 3
    .locals init(valuetype [GodotSharp]Godot.Variant V_0, valuetype [GodotSharp]Godot.Variant V_1, valuetype [GodotSharp]Godot.Variant V_2)
    IL_0000: ldarg.0
    IL_0001: ldarg.1
    IL_0002: call instance void class [GodotSharp]Godot.GodotObject::RestoreGodotObjectData([GodotSharp]Godot.Bridge.GodotSerializationInfo)
    IL_0007: ldarg.1
    IL_0008: ldsfld class [GodotSharp]Godot.StringName Hud/PropertyName::_mark
    IL_000d: ldloca.s class V_0
    IL_000f: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_0014: brfalse.s     IL_0023
    IL_0016: ldarg.0
    IL_0017: ldloca.s class V_0
    IL_0019: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<class [GodotSharp]Godot.Label>()
    IL_001e: stfld class [GodotSharp]Godot.Label Hud::_mark
    IL_0023: ldarg.1
    IL_0024: ldsfld class [GodotSharp]Godot.StringName Hud/PropertyName::_seal
    IL_0029: ldloca.s class V_1
    IL_002b: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_0030: brfalse.s     IL_003f
    IL_0032: ldarg.0
    IL_0033: ldloca.s class V_1
    IL_0035: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<class [GodotSharp]Godot.Label>()
    IL_003a: stfld class [GodotSharp]Godot.Label Hud::_seal
    IL_003f: ldarg.1
    IL_0040: ldsfld class [GodotSharp]Godot.StringName Hud/PropertyName::_status
    IL_0045: ldloca.s class V_2
    IL_0047: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_004c: brfalse.s     IL_005b
    IL_004e: ldarg.0
    IL_004f: ldloca.s class V_2
    IL_0051: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<class [GodotSharp]Godot.Label>()
    IL_0056: stfld class [GodotSharp]Godot.Label Hud::_status
    IL_005b: ret
  } // End of method System.Void Hud::RestoreGodotObjectData(Godot.Bridge.GodotSerializationInfo)
  .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x42EC
    // Code size 7 (0x7)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: call instance void class [GodotSharp]Godot.CanvasLayer::.ctor()
    IL_0006: ret
  } // End of method System.Void Hud::.ctor()

  .class nested public auto ansi beforefieldinit MethodName extends [GodotSharp]Godot.CanvasLayer/MethodName
  {
    .field public static initonly class [GodotSharp]Godot.StringName _Ready
    .field public static initonly class [GodotSharp]Godot.StringName _Process
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0x9F75
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.CanvasLayer/MethodName::.ctor()
      IL_0006: ret
    } // End of method System.Void Hud/MethodName::.ctor()
    .method private hidebysig specialname rtspecialname static default void .cctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0x9F7D
      // Code size 31 (0x1F)
      .maxstack 8
      IL_0000: ldstr "_Ready"
      IL_0005: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_000a: stsfld class [GodotSharp]Godot.StringName Hud/MethodName::_Ready
      IL_000f: ldstr "_Process"
      IL_0014: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0019: stsfld class [GodotSharp]Godot.StringName Hud/MethodName::_Process
      IL_001e: ret
    } // End of method System.Void Hud/MethodName::.cctor()
  } // End of class Hud/MethodName

  .class nested public auto ansi beforefieldinit PropertyName extends [GodotSharp]Godot.CanvasLayer/PropertyName
  {
    .field public static initonly class [GodotSharp]Godot.StringName _mark
    .field public static initonly class [GodotSharp]Godot.StringName _seal
    .field public static initonly class [GodotSharp]Godot.StringName _status
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0x9F9D
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.CanvasLayer/PropertyName::.ctor()
      IL_0006: ret
    } // End of method System.Void Hud/PropertyName::.ctor()
    .method private hidebysig specialname rtspecialname static default void .cctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0x9FA5
      // Code size 46 (0x2E)
      .maxstack 8
      IL_0000: ldstr "_mark"
      IL_0005: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_000a: stsfld class [GodotSharp]Godot.StringName Hud/PropertyName::_mark
      IL_000f: ldstr "_seal"
      IL_0014: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0019: stsfld class [GodotSharp]Godot.StringName Hud/PropertyName::_seal
      IL_001e: ldstr "_status"
      IL_0023: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0028: stsfld class [GodotSharp]Godot.StringName Hud/PropertyName::_status
      IL_002d: ret
    } // End of method System.Void Hud/PropertyName::.cctor()
  } // End of class Hud/PropertyName

  .class nested public auto ansi beforefieldinit SignalName extends [GodotSharp]Godot.CanvasLayer/SignalName
  {
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0x9FD4
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.CanvasLayer/SignalName::.ctor()
      IL_0006: ret
    } // End of method System.Void Hud/SignalName::.ctor()
  } // End of class Hud/SignalName
} // End of class Hud

.class public auto ansi beforefieldinit IntroOverlay extends [GodotSharp]Godot.CanvasLayer
{
  .custom instance void class [GodotSharp]Godot.ScriptPathAttribute::.ctor(string) = ( 01 00 1D 72 65 73 3A 2F 2F 73 63 72 69 70 74 73 2F 49 6E 74 72 6F 4F 76 65 72 6C 61 79 2E 63 73 00 00 ) // ...res...scripts.IntroOverlay.cs..
  .field private bool _dismissed
  .method public hidebysig virtual instance default void _Ready() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x42F4
    // Code size 9 (0x9)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: ldc.i4.s 100
    IL_0003: call instance void class [GodotSharp]Godot.CanvasLayer::set_Layer(int32)
    IL_0008: ret
  } // End of method System.Void IntroOverlay::_Ready()
  .method public hidebysig virtual instance default void _Input(class [GodotSharp]Godot.InputEvent event) cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x4300
    // Code size 152 (0x98)
    .maxstack 6
    .locals init(class [GodotSharp]Godot.InputEventScreenTouch V_0, class [GodotSharp]Godot.InputEventMouseButton V_1, class [GodotSharp]Godot.InputEventKey V_2)
    IL_0000: ldarg.0
    IL_0001: ldfld bool IntroOverlay::_dismissed
    IL_0006: brfalse.s     IL_0009
    IL_0008: ret
    IL_0009: ldarg.1
    IL_000a: isinst class Godot.InputEventScreenTouch
    IL_000f: stloc.0
    IL_0010: ldloc.0
    IL_0011: brfalse.s     IL_001b
    IL_0013: ldloc.0
    IL_0014: callvirt instance bool class [GodotSharp]Godot.InputEventScreenTouch::get_Pressed()
    IL_0019: brtrue.s     IL_003f
    IL_001b: ldarg.1
    IL_001c: isinst class Godot.InputEventMouseButton
    IL_0021: stloc.1
    IL_0022: ldloc.1
    IL_0023: brfalse.s     IL_002d
    IL_0025: ldloc.1
    IL_0026: callvirt instance bool class [GodotSharp]Godot.InputEventMouseButton::get_Pressed()
    IL_002b: brtrue.s     IL_003f
    IL_002d: ldarg.1
    IL_002e: isinst class Godot.InputEventKey
    IL_0033: stloc.2
    IL_0034: ldloc.2
    IL_0035: brfalse.s     IL_0097
    IL_0037: ldloc.2
    IL_0038: callvirt instance bool class [GodotSharp]Godot.InputEventKey::get_Pressed()
    IL_003d: brfalse.s     IL_0097
    IL_003f: ldarg.0
    IL_0040: ldc.i4.1
    IL_0041: stfld bool IntroOverlay::_dismissed
    IL_0046: ldarg.0
    IL_0047: call instance [GodotSharp]Godot.Tween class [GodotSharp]Godot.Node::CreateTween()
    IL_004c: dup
    IL_004d: ldarg.0
    IL_004e: ldstr "Dim"
    IL_0053: call [GodotSharp]Godot.NodePath class [GodotSharp]Godot.NodePath::op_Implicit(string)
    IL_0058: call instance !!0 class [GodotSharp]Godot.Node::GetNode<class [GodotSharp]Godot.Control>(Godot.NodePath)
    IL_005d: ldstr "modulate:a"
    IL_0062: call [GodotSharp]Godot.NodePath class [GodotSharp]Godot.NodePath::op_Implicit(string)
    IL_0067: ldc.r4 0
    IL_006c: call valuetype [GodotSharp]Godot.Variant class valuetype [GodotSharp]Godot.Variant::op_Implicit(single)
    IL_0071: ldc.r8 0.4000000059604645
    IL_007a: callvirt instance [GodotSharp]Godot.PropertyTweener class [GodotSharp]Godot.Tween::TweenProperty([GodotSharp]Godot.GodotObject, [GodotSharp]Godot.NodePath, valuetype [GodotSharp]Godot.Variant, double)
    IL_007f: pop
    IL_0080: ldarg.0
    IL_0081: ldftn instance void class [GodotSharp]Godot.Node::QueueFree()
    IL_0087: newobj instance void class [System.Runtime]System.Action::.ctor([System.Runtime]System.Object, [System.Runtime]System.IntPtr)
    IL_008c: call valuetype [GodotSharp]Godot.Callable class valuetype [GodotSharp]Godot.Callable::From([System.Runtime]System.Action)
    IL_0091: callvirt instance [GodotSharp]Godot.CallbackTweener class [GodotSharp]Godot.Tween::TweenCallback(valuetype [GodotSharp]Godot.Callable)
    IL_0096: pop
    IL_0097: ret
  } // End of method System.Void IntroOverlay::_Input(Godot.InputEvent)
  .method hidebysig static default [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo> GetGodotMethodList() cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x43A4
    // Code size 149 (0x95)
    .maxstack 14
    .locals init()
    IL_0000: ldc.i4.2
    IL_0001: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::.ctor(int32)
    IL_0006: dup
    IL_0007: ldsfld class [GodotSharp]Godot.StringName IntroOverlay/MethodName::_Ready
    IL_000c: ldc.i4.0
    IL_000d: conv.i8
    IL_000e: ldstr ""
    IL_0013: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0018: ldc.i4.0
    IL_0019: conv.i8
    IL_001a: ldstr ""
    IL_001f: ldc.i4.6
    IL_0020: conv.i8
    IL_0021: ldc.i4.0
    IL_0022: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0027: ldc.i4.1
    IL_0028: conv.i8
    IL_0029: ldnull
    IL_002a: ldnull
    IL_002b: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_0030: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_0035: dup
    IL_0036: ldsfld class [GodotSharp]Godot.StringName IntroOverlay/MethodName::_Input
    IL_003b: ldc.i4.0
    IL_003c: conv.i8
    IL_003d: ldstr ""
    IL_0042: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0047: ldc.i4.0
    IL_0048: conv.i8
    IL_0049: ldstr ""
    IL_004e: ldc.i4.6
    IL_004f: conv.i8
    IL_0050: ldc.i4.0
    IL_0051: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0056: ldc.i4.1
    IL_0057: conv.i8
    IL_0058: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_005d: dup
    IL_005e: ldc.i4.s 24
    IL_0060: conv.i8
    IL_0061: ldstr "event"
    IL_0066: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_006b: ldc.i4.0
    IL_006c: conv.i8
    IL_006d: ldstr ""
    IL_0072: ldc.i4.6
    IL_0073: conv.i8
    IL_0074: ldstr "InputEvent"
    IL_0079: newobj instance void class [GodotSharp]Godot.StringName::.ctor(string)
    IL_007e: ldc.i4.0
    IL_007f: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, [GodotSharp]Godot.StringName, bool)
    IL_0084: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0089: ldnull
    IL_008a: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_008f: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_0094: ret
  } // End of method System.Collections.Generic.List`1<Godot.Bridge.MethodInfo> IntroOverlay::GetGodotMethodList()
  .method hidebysig virtual instance default bool InvokeGodotClassMethod(requiredmodifier 'method', valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs args, byreference ret) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x4448
    // Code size 98 (0x62)
    .maxstack 4
    .locals init()
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName IntroOverlay/MethodName::_Ready
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_0025
    IL_000d: ldarga.s class args
    IL_000f: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0014: brtrue.s     IL_0025
    IL_0016: ldarg.0
    IL_0017: callvirt instance void class [GodotSharp]Godot.Node::_Ready()
    IL_001c: ldarg.3
    IL_001d: initobj class Godot.NativeInterop.godot_variant
    IL_0023: ldc.i4.1
    IL_0024: ret
    IL_0025: ldarg.1
    IL_0026: ldsfld class [GodotSharp]Godot.StringName IntroOverlay/MethodName::_Input
    IL_002b: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0030: brfalse.s     IL_0058
    IL_0032: ldarga.s class args
    IL_0034: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0039: ldc.i4.1
    IL_003a: bne.un.s     IL_0058
    IL_003c: ldarg.0
    IL_003d: ldarga.s class args
    IL_003f: ldc.i4.0
    IL_0040: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_0045: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<class [GodotSharp]Godot.InputEvent>(Godot.NativeInterop.godot_variant&)
    IL_004a: callvirt instance void class [GodotSharp]Godot.Node::_Input([GodotSharp]Godot.InputEvent)
    IL_004f: ldarg.3
    IL_0050: initobj class Godot.NativeInterop.godot_variant
    IL_0056: ldc.i4.1
    IL_0057: ret
    IL_0058: ldarg.0
    IL_0059: ldarg.1
    IL_005a: ldarg.2
    IL_005b: ldarg.3
    IL_005c: call instance bool class [GodotSharp]Godot.CanvasLayer::InvokeGodotClassMethod(requiredmodifier, valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs, byreference)
    IL_0061: ret
  } // End of method System.Boolean IntroOverlay::InvokeGodotClassMethod(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute),Godot.NativeInterop.NativeVariantPtrArgs,Godot.NativeInterop.godot_variant&)
  .method hidebysig virtual instance default bool HasGodotClassMethod(requiredmodifier 'method') cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x44B6
    // Code size 38 (0x26)
    .maxstack 8
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName IntroOverlay/MethodName::_Ready
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_000f
    IL_000d: ldc.i4.1
    IL_000e: ret
    IL_000f: ldarg.1
    IL_0010: ldsfld class [GodotSharp]Godot.StringName IntroOverlay/MethodName::_Input
    IL_0015: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_001a: brfalse.s     IL_001e
    IL_001c: ldc.i4.1
    IL_001d: ret
    IL_001e: ldarg.0
    IL_001f: ldarg.1
    IL_0020: call instance bool class [GodotSharp]Godot.CanvasLayer::HasGodotClassMethod(requiredmodifier)
    IL_0025: ret
  } // End of method System.Boolean IntroOverlay::HasGodotClassMethod(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute))
  .method hidebysig virtual instance default bool SetGodotClassPropertyValue(requiredmodifier name, requiredmodifier 'value') cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    .param [2]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x44DD
    // Code size 36 (0x24)
    .maxstack 8
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName IntroOverlay/PropertyName::_dismissed
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_001b
    IL_000d: ldarg.0
    IL_000e: ldarg.2
    IL_000f: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<bool>(Godot.NativeInterop.godot_variant&)
    IL_0014: stfld bool IntroOverlay::_dismissed
    IL_0019: ldc.i4.1
    IL_001a: ret
    IL_001b: ldarg.0
    IL_001c: ldarg.1
    IL_001d: ldarg.2
    IL_001e: call instance bool class [GodotSharp]Godot.GodotObject::SetGodotClassPropertyValue(requiredmodifier, requiredmodifier)
    IL_0023: ret
  } // End of method System.Boolean IntroOverlay::SetGodotClassPropertyValue(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute),Godot.NativeInterop.godot_variant& modreq(System.Runtime.InteropServices.InAttribute))
  .method hidebysig virtual instance default bool GetGodotClassPropertyValue(requiredmodifier name, byreference 'value') cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x4502
    // Code size 41 (0x29)
    .maxstack 8
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName IntroOverlay/PropertyName::_dismissed
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_0020
    IL_000d: ldarg.2
    IL_000e: ldarg.0
    IL_000f: ldflda bool IntroOverlay::_dismissed
    IL_0014: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<bool>(!!0&)
    IL_0019: stobj class Godot.NativeInterop.godot_variant
    IL_001e: ldc.i4.1
    IL_001f: ret
    IL_0020: ldarg.0
    IL_0021: ldarg.1
    IL_0022: ldarg.2
    IL_0023: call instance bool class [GodotSharp]Godot.GodotObject::GetGodotClassPropertyValue(requiredmodifier, byreference)
    IL_0028: ret
  } // End of method System.Boolean IntroOverlay::GetGodotClassPropertyValue(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute),Godot.NativeInterop.godot_variant&)
  .method hidebysig static default [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo> GetGodotPropertyList() cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x452C
    // Code size 38 (0x26)
    .maxstack 8
    IL_0000: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_0005: dup
    IL_0006: ldc.i4.1
    IL_0007: conv.i8
    IL_0008: ldsfld class [GodotSharp]Godot.StringName IntroOverlay/PropertyName::_dismissed
    IL_000d: ldc.i4.0
    IL_000e: conv.i8
    IL_000f: ldstr ""
    IL_0014: ldc.i4 4096
    IL_0019: conv.i8
    IL_001a: ldc.i4.0
    IL_001b: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0020: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0025: ret
  } // End of method System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo> IntroOverlay::GetGodotPropertyList()
  .method hidebysig virtual instance default void SaveGodotObjectData(class [GodotSharp]Godot.Bridge.GodotSerializationInfo info) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x4553
    // Code size 30 (0x1E)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: ldarg.1
    IL_0002: call instance void class [GodotSharp]Godot.GodotObject::SaveGodotObjectData([GodotSharp]Godot.Bridge.GodotSerializationInfo)
    IL_0007: ldarg.1
    IL_0008: ldsfld class [GodotSharp]Godot.StringName IntroOverlay/PropertyName::_dismissed
    IL_000d: ldarg.0
    IL_000e: ldflda bool IntroOverlay::_dismissed
    IL_0013: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<bool>(!!0&)
    IL_0018: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_001d: ret
  } // End of method System.Void IntroOverlay::SaveGodotObjectData(Godot.Bridge.GodotSerializationInfo)
  .method hidebysig virtual instance default void RestoreGodotObjectData(class [GodotSharp]Godot.Bridge.GodotSerializationInfo info) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x4574
    // Code size 36 (0x24)
    .maxstack 3
    .locals init(valuetype [GodotSharp]Godot.Variant V_0)
    IL_0000: ldarg.0
    IL_0001: ldarg.1
    IL_0002: call instance void class [GodotSharp]Godot.GodotObject::RestoreGodotObjectData([GodotSharp]Godot.Bridge.GodotSerializationInfo)
    IL_0007: ldarg.1
    IL_0008: ldsfld class [GodotSharp]Godot.StringName IntroOverlay/PropertyName::_dismissed
    IL_000d: ldloca.s class V_0
    IL_000f: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_0014: brfalse.s     IL_0023
    IL_0016: ldarg.0
    IL_0017: ldloca.s class V_0
    IL_0019: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<bool>()
    IL_001e: stfld bool IntroOverlay::_dismissed
    IL_0023: ret
  } // End of method System.Void IntroOverlay::RestoreGodotObjectData(Godot.Bridge.GodotSerializationInfo)
  .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x45A4
    // Code size 7 (0x7)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: call instance void class [GodotSharp]Godot.CanvasLayer::.ctor()
    IL_0006: ret
  } // End of method System.Void IntroOverlay::.ctor()

  .class nested public auto ansi beforefieldinit MethodName extends [GodotSharp]Godot.CanvasLayer/MethodName
  {
    .field public static initonly class [GodotSharp]Godot.StringName _Ready
    .field public static initonly class [GodotSharp]Godot.StringName _Input
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0x9FDC
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.CanvasLayer/MethodName::.ctor()
      IL_0006: ret
    } // End of method System.Void IntroOverlay/MethodName::.ctor()
    .method private hidebysig specialname rtspecialname static default void .cctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0x9FE4
      // Code size 31 (0x1F)
      .maxstack 8
      IL_0000: ldstr "_Ready"
      IL_0005: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_000a: stsfld class [GodotSharp]Godot.StringName IntroOverlay/MethodName::_Ready
      IL_000f: ldstr "_Input"
      IL_0014: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0019: stsfld class [GodotSharp]Godot.StringName IntroOverlay/MethodName::_Input
      IL_001e: ret
    } // End of method System.Void IntroOverlay/MethodName::.cctor()
  } // End of class IntroOverlay/MethodName

  .class nested public auto ansi beforefieldinit PropertyName extends [GodotSharp]Godot.CanvasLayer/PropertyName
  {
    .field public static initonly class [GodotSharp]Godot.StringName _dismissed
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0xA004
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.CanvasLayer/PropertyName::.ctor()
      IL_0006: ret
    } // End of method System.Void IntroOverlay/PropertyName::.ctor()
    .method private hidebysig specialname rtspecialname static default void .cctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0xA00C
      // Code size 16 (0x10)
      .maxstack 8
      IL_0000: ldstr "_dismissed"
      IL_0005: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_000a: stsfld class [GodotSharp]Godot.StringName IntroOverlay/PropertyName::_dismissed
      IL_000f: ret
    } // End of method System.Void IntroOverlay/PropertyName::.cctor()
  } // End of class IntroOverlay/PropertyName

  .class nested public auto ansi beforefieldinit SignalName extends [GodotSharp]Godot.CanvasLayer/SignalName
  {
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0xA01D
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.CanvasLayer/SignalName::.ctor()
      IL_0006: ret
    } // End of method System.Void IntroOverlay/SignalName::.ctor()
  } // End of class IntroOverlay/SignalName
} // End of class IntroOverlay

.class public auto ansi beforefieldinit JumpButton extends [GodotSharp]Godot.Control
{
  .custom instance void class [GodotSharp]Godot.ScriptPathAttribute::.ctor(string) = ( 01 00 1B 72 65 73 3A 2F 2F 73 63 72 69 70 74 73 2F 4A 75 6D 70 42 75 74 74 6F 6E 2E 63 73 00 00 ) // ...res...scripts.JumpButton.cs..
  .field public static bool Pressed
  .field private static int32 None
  .field private static int32 Mouse
  .field public single Radius
  .custom instance void class [GodotSharp]Godot.ExportAttribute::.ctor() = ( 01 00 00 00 00 00 00 00 00 00 00 00 00 ) // .............
  .field private class [GodotSharp]Godot.Control _base
  .field private int32 _active
  .method public hidebysig virtual instance default void _Ready() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x45AC
    // Code size 29 (0x1D)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: ldarg.0
    IL_0002: ldstr "Base"
    IL_0007: call [GodotSharp]Godot.NodePath class [GodotSharp]Godot.NodePath::op_Implicit(string)
    IL_000c: call instance !!0 class [GodotSharp]Godot.Node::GetNode<class [GodotSharp]Godot.Control>(Godot.NodePath)
    IL_0011: stfld class [GodotSharp]Godot.Control JumpButton::_base
    IL_0016: ldc.i4.0
    IL_0017: stsfld bool JumpButton::Pressed
    IL_001c: ret
  } // End of method System.Void JumpButton::_Ready()
  .method private hidebysig instance default valuetype [GodotSharp]Godot.Vector2 Center() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x45CA
    // Code size 38 (0x26)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: ldfld class [GodotSharp]Godot.Control JumpButton::_base
    IL_0006: callvirt instance valuetype [GodotSharp]Godot.Vector2 class [GodotSharp]Godot.Control::get_GlobalPosition()
    IL_000b: ldarg.0
    IL_000c: ldfld class [GodotSharp]Godot.Control JumpButton::_base
    IL_0011: callvirt instance valuetype [GodotSharp]Godot.Vector2 class [GodotSharp]Godot.Control::get_Size()
    IL_0016: ldc.r4 0.5
    IL_001b: call valuetype [GodotSharp]Godot.Vector2 class valuetype [GodotSharp]Godot.Vector2::op_Multiply(valuetype [GodotSharp]Godot.Vector2, single)
    IL_0020: call valuetype [GodotSharp]Godot.Vector2 class valuetype [GodotSharp]Godot.Vector2::op_Addition(valuetype [GodotSharp]Godot.Vector2, valuetype [GodotSharp]Godot.Vector2)
    IL_0025: ret
  } // End of method Godot.Vector2 JumpButton::Center()
  .method private hidebysig instance default bool InZone(valuetype [GodotSharp]Godot.Vector2 p) cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x45F1
    // Code size 31 (0x1F)
    .maxstack 8
    IL_0000: ldarga.s class p
    IL_0002: ldarg.0
    IL_0003: call instance valuetype [GodotSharp]Godot.Vector2 class JumpButton::Center()
    IL_0008: call instance single class valuetype [GodotSharp]Godot.Vector2::DistanceTo(valuetype [GodotSharp]Godot.Vector2)
    IL_000d: ldarg.0
    IL_000e: ldfld single JumpButton::Radius
    IL_0013: ldc.r4 1.15
    IL_0018: mul
    IL_0019: cgt.un
    IL_001b: ldc.i4.0
    IL_001c: ceq
    IL_001e: ret
  } // End of method System.Boolean JumpButton::InZone(Godot.Vector2)
  .method public hidebysig virtual instance default void _Input(class [GodotSharp]Godot.InputEvent e) cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x4614
    // Code size 205 (0xCD)
    .maxstack 2
    .locals init(class [GodotSharp]Godot.InputEventScreenTouch V_0, class [GodotSharp]Godot.InputEventScreenTouch V_1, class [GodotSharp]Godot.InputEventMouseButton V_2, class [GodotSharp]Godot.InputEvent V_3)
    IL_0000: ldarg.1
    IL_0001: stloc.3
    IL_0002: ldloc.3
    IL_0003: isinst class Godot.InputEventScreenTouch
    IL_0008: stloc.0
    IL_0009: ldloc.0
    IL_000a: brtrue.s     IL_0017
    IL_000c: ldloc.3
    IL_000d: isinst class Godot.InputEventMouseButton
    IL_0012: stloc.2
    IL_0013: ldloc.2
    IL_0014: brtrue.s     IL_0073
    IL_0016: ret
    IL_0017: ldloc.0
    IL_0018: callvirt instance bool class [GodotSharp]Godot.InputEventScreenTouch::get_Pressed()
    IL_001d: brfalse.s     IL_004b
    IL_001f: ldarg.0
    IL_0020: ldfld int32 JumpButton::_active
    IL_0025: ldc.i4.s -99
    IL_0027: bne.un.s     IL_004b
    IL_0029: ldarg.0
    IL_002a: ldloc.0
    IL_002b: callvirt instance valuetype [GodotSharp]Godot.Vector2 class [GodotSharp]Godot.InputEventScreenTouch::get_Position()
    IL_0030: call instance bool class JumpButton::InZone(valuetype [GodotSharp]Godot.Vector2)
    IL_0035: brfalse.s     IL_004b
    IL_0037: ldarg.0
    IL_0038: ldloc.0
    IL_0039: callvirt instance int32 class [GodotSharp]Godot.InputEventScreenTouch::get_Index()
    IL_003e: stfld int32 JumpButton::_active
    IL_0043: ldarg.0
    IL_0044: ldc.i4.1
    IL_0045: call instance void class JumpButton::Hold(bool)
    IL_004a: ret
    IL_004b: ldloc.0
    IL_004c: stloc.1
    IL_004d: ldloc.1
    IL_004e: callvirt instance bool class [GodotSharp]Godot.InputEventScreenTouch::get_Pressed()
    IL_0053: brtrue.s     IL_00cc
    IL_0055: ldloc.1
    IL_0056: callvirt instance int32 class [GodotSharp]Godot.InputEventScreenTouch::get_Index()
    IL_005b: ldarg.0
    IL_005c: ldfld int32 JumpButton::_active
    IL_0061: bne.un.s     IL_00cc
    IL_0063: ldarg.0
    IL_0064: ldc.i4.s -99
    IL_0066: stfld int32 JumpButton::_active
    IL_006b: ldarg.0
    IL_006c: ldc.i4.0
    IL_006d: call instance void class JumpButton::Hold(bool)
    IL_0072: ret
    IL_0073: ldloc.2
    IL_0074: callvirt instance valuetype [GodotSharp]Godot.MouseButton class [GodotSharp]Godot.InputEventMouseButton::get_ButtonIndex()
    IL_0079: ldc.i4.1
    IL_007a: conv.i8
    IL_007b: bne.un.s     IL_00cc
    IL_007d: ldloc.2
    IL_007e: callvirt instance bool class [GodotSharp]Godot.InputEventMouseButton::get_Pressed()
    IL_0083: brfalse.s     IL_00ac
    IL_0085: ldarg.0
    IL_0086: ldfld int32 JumpButton::_active
    IL_008b: ldc.i4.s -99
    IL_008d: bne.un.s     IL_00ac
    IL_008f: ldarg.0
    IL_0090: ldloc.2
    IL_0091: callvirt instance valuetype [GodotSharp]Godot.Vector2 class [GodotSharp]Godot.InputEventMouse::get_Position()
    IL_0096: call instance bool class JumpButton::InZone(valuetype [GodotSharp]Godot.Vector2)
    IL_009b: brfalse.s     IL_00ac
    IL_009d: ldarg.0
    IL_009e: ldc.i4.m1
    IL_009f: stfld int32 JumpButton::_active
    IL_00a4: ldarg.0
    IL_00a5: ldc.i4.1
    IL_00a6: call instance void class JumpButton::Hold(bool)
    IL_00ab: ret
    IL_00ac: ldloc.2
    IL_00ad: callvirt instance bool class [GodotSharp]Godot.InputEventMouseButton::get_Pressed()
    IL_00b2: brtrue.s     IL_00cc
    IL_00b4: ldarg.0
    IL_00b5: ldfld int32 JumpButton::_active
    IL_00ba: ldc.i4.m1
    IL_00bb: bne.un.s     IL_00cc
    IL_00bd: ldarg.0
    IL_00be: ldc.i4.s -99
    IL_00c0: stfld int32 JumpButton::_active
    IL_00c5: ldarg.0
    IL_00c6: ldc.i4.0
    IL_00c7: call instance void class JumpButton::Hold(bool)
    IL_00cc: ret
  } // End of method System.Void JumpButton::_Input(Godot.InputEvent)
  .method private hidebysig instance default void Hold(bool on) cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x46ED
    // Code size 53 (0x35)
    .maxstack 8
    IL_0000: ldarg.1
    IL_0001: stsfld bool JumpButton::Pressed
    IL_0006: ldarg.0
    IL_0007: ldfld class [GodotSharp]Godot.Control JumpButton::_base
    IL_000c: ldarg.1
    IL_000d: brtrue.s     IL_0016
    IL_000f: call valuetype [GodotSharp]Godot.Color class [GodotSharp]Godot.Colors::get_White()
    IL_0014: br.s     IL_002f
    IL_0016: ldc.r4 1.2
    IL_001b: ldc.r4 1.1
    IL_0020: ldc.r4 0.7
    IL_0025: ldc.r4 1
    IL_002a: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_002f: callvirt instance void class [GodotSharp]Godot.CanvasItem::set_Modulate(valuetype [GodotSharp]Godot.Color)
    IL_0034: ret
  } // End of method System.Void JumpButton::Hold(System.Boolean)
  .method hidebysig static default [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo> GetGodotMethodList() cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x4724
    // Code size 364 (0x16C)
    .maxstack 14
    .locals init()
    IL_0000: ldc.i4.5
    IL_0001: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::.ctor(int32)
    IL_0006: dup
    IL_0007: ldsfld class [GodotSharp]Godot.StringName JumpButton/MethodName::_Ready
    IL_000c: ldc.i4.0
    IL_000d: conv.i8
    IL_000e: ldstr ""
    IL_0013: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0018: ldc.i4.0
    IL_0019: conv.i8
    IL_001a: ldstr ""
    IL_001f: ldc.i4.6
    IL_0020: conv.i8
    IL_0021: ldc.i4.0
    IL_0022: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0027: ldc.i4.1
    IL_0028: conv.i8
    IL_0029: ldnull
    IL_002a: ldnull
    IL_002b: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_0030: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_0035: dup
    IL_0036: ldsfld class [GodotSharp]Godot.StringName JumpButton/MethodName::Center
    IL_003b: ldc.i4.5
    IL_003c: conv.i8
    IL_003d: ldstr ""
    IL_0042: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0047: ldc.i4.0
    IL_0048: conv.i8
    IL_0049: ldstr ""
    IL_004e: ldc.i4.6
    IL_004f: conv.i8
    IL_0050: ldc.i4.0
    IL_0051: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0056: ldc.i4.1
    IL_0057: conv.i8
    IL_0058: ldnull
    IL_0059: ldnull
    IL_005a: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_005f: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_0064: dup
    IL_0065: ldsfld class [GodotSharp]Godot.StringName JumpButton/MethodName::InZone
    IL_006a: ldc.i4.1
    IL_006b: conv.i8
    IL_006c: ldstr ""
    IL_0071: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0076: ldc.i4.0
    IL_0077: conv.i8
    IL_0078: ldstr ""
    IL_007d: ldc.i4.6
    IL_007e: conv.i8
    IL_007f: ldc.i4.0
    IL_0080: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0085: ldc.i4.1
    IL_0086: conv.i8
    IL_0087: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_008c: dup
    IL_008d: ldc.i4.5
    IL_008e: conv.i8
    IL_008f: ldstr "p"
    IL_0094: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0099: ldc.i4.0
    IL_009a: conv.i8
    IL_009b: ldstr ""
    IL_00a0: ldc.i4.6
    IL_00a1: conv.i8
    IL_00a2: ldc.i4.0
    IL_00a3: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_00a8: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_00ad: ldnull
    IL_00ae: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_00b3: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_00b8: dup
    IL_00b9: ldsfld class [GodotSharp]Godot.StringName JumpButton/MethodName::_Input
    IL_00be: ldc.i4.0
    IL_00bf: conv.i8
    IL_00c0: ldstr ""
    IL_00c5: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_00ca: ldc.i4.0
    IL_00cb: conv.i8
    IL_00cc: ldstr ""
    IL_00d1: ldc.i4.6
    IL_00d2: conv.i8
    IL_00d3: ldc.i4.0
    IL_00d4: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_00d9: ldc.i4.1
    IL_00da: conv.i8
    IL_00db: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_00e0: dup
    IL_00e1: ldc.i4.s 24
    IL_00e3: conv.i8
    IL_00e4: ldstr "e"
    IL_00e9: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_00ee: ldc.i4.0
    IL_00ef: conv.i8
    IL_00f0: ldstr ""
    IL_00f5: ldc.i4.6
    IL_00f6: conv.i8
    IL_00f7: ldstr "InputEvent"
    IL_00fc: newobj instance void class [GodotSharp]Godot.StringName::.ctor(string)
    IL_0101: ldc.i4.0
    IL_0102: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, [GodotSharp]Godot.StringName, bool)
    IL_0107: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_010c: ldnull
    IL_010d: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_0112: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_0117: dup
    IL_0118: ldsfld class [GodotSharp]Godot.StringName JumpButton/MethodName::Hold
    IL_011d: ldc.i4.0
    IL_011e: conv.i8
    IL_011f: ldstr ""
    IL_0124: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0129: ldc.i4.0
    IL_012a: conv.i8
    IL_012b: ldstr ""
    IL_0130: ldc.i4.6
    IL_0131: conv.i8
    IL_0132: ldc.i4.0
    IL_0133: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0138: ldc.i4.1
    IL_0139: conv.i8
    IL_013a: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_013f: dup
    IL_0140: ldc.i4.1
    IL_0141: conv.i8
    IL_0142: ldstr "on"
    IL_0147: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_014c: ldc.i4.0
    IL_014d: conv.i8
    IL_014e: ldstr ""
    IL_0153: ldc.i4.6
    IL_0154: conv.i8
    IL_0155: ldc.i4.0
    IL_0156: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_015b: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0160: ldnull
    IL_0161: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_0166: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_016b: ret
  } // End of method System.Collections.Generic.List`1<Godot.Bridge.MethodInfo> JumpButton::GetGodotMethodList()
  .method hidebysig virtual instance default bool InvokeGodotClassMethod(requiredmodifier 'method', valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs args, byreference ret) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x489C
    // Code size 251 (0xFB)
    .maxstack 4
    .locals init(valuetype [GodotSharp]Godot.Vector2 V_0, bool V_1)
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName JumpButton/MethodName::_Ready
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_0025
    IL_000d: ldarga.s class args
    IL_000f: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0014: brtrue.s     IL_0025
    IL_0016: ldarg.0
    IL_0017: callvirt instance void class [GodotSharp]Godot.Node::_Ready()
    IL_001c: ldarg.3
    IL_001d: initobj class Godot.NativeInterop.godot_variant
    IL_0023: ldc.i4.1
    IL_0024: ret
    IL_0025: ldarg.1
    IL_0026: ldsfld class [GodotSharp]Godot.StringName JumpButton/MethodName::Center
    IL_002b: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0030: brfalse.s     IL_0051
    IL_0032: ldarga.s class args
    IL_0034: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0039: brtrue.s     IL_0051
    IL_003b: ldarg.0
    IL_003c: call instance valuetype [GodotSharp]Godot.Vector2 class JumpButton::Center()
    IL_0041: stloc.0
    IL_0042: ldarg.3
    IL_0043: ldloca.s class V_0
    IL_0045: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<valuetype [GodotSharp]Godot.Vector2>(!!0&)
    IL_004a: stobj class Godot.NativeInterop.godot_variant
    IL_004f: ldc.i4.1
    IL_0050: ret
    IL_0051: ldarg.1
    IL_0052: ldsfld class [GodotSharp]Godot.StringName JumpButton/MethodName::InZone
    IL_0057: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_005c: brfalse.s     IL_008b
    IL_005e: ldarga.s class args
    IL_0060: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0065: ldc.i4.1
    IL_0066: bne.un.s     IL_008b
    IL_0068: ldarg.0
    IL_0069: ldarga.s class args
    IL_006b: ldc.i4.0
    IL_006c: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_0071: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<valuetype [GodotSharp]Godot.Vector2>(Godot.NativeInterop.godot_variant&)
    IL_0076: call instance bool class JumpButton::InZone(valuetype [GodotSharp]Godot.Vector2)
    IL_007b: stloc.1
    IL_007c: ldarg.3
    IL_007d: ldloca.s class V_1
    IL_007f: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<bool>(!!0&)
    IL_0084: stobj class Godot.NativeInterop.godot_variant
    IL_0089: ldc.i4.1
    IL_008a: ret
    IL_008b: ldarg.1
    IL_008c: ldsfld class [GodotSharp]Godot.StringName JumpButton/MethodName::_Input
    IL_0091: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0096: brfalse.s     IL_00be
    IL_0098: ldarga.s class args
    IL_009a: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_009f: ldc.i4.1
    IL_00a0: bne.un.s     IL_00be
    IL_00a2: ldarg.0
    IL_00a3: ldarga.s class args
    IL_00a5: ldc.i4.0
    IL_00a6: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_00ab: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<class [GodotSharp]Godot.InputEvent>(Godot.NativeInterop.godot_variant&)
    IL_00b0: callvirt instance void class [GodotSharp]Godot.Node::_Input([GodotSharp]Godot.InputEvent)
    IL_00b5: ldarg.3
    IL_00b6: initobj class Godot.NativeInterop.godot_variant
    IL_00bc: ldc.i4.1
    IL_00bd: ret
    IL_00be: ldarg.1
    IL_00bf: ldsfld class [GodotSharp]Godot.StringName JumpButton/MethodName::Hold
    IL_00c4: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_00c9: brfalse.s     IL_00f1
    IL_00cb: ldarga.s class args
    IL_00cd: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_00d2: ldc.i4.1
    IL_00d3: bne.un.s     IL_00f1
    IL_00d5: ldarg.0
    IL_00d6: ldarga.s class args
    IL_00d8: ldc.i4.0
    IL_00d9: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_00de: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<bool>(Godot.NativeInterop.godot_variant&)
    IL_00e3: call instance void class JumpButton::Hold(bool)
    IL_00e8: ldarg.3
    IL_00e9: initobj class Godot.NativeInterop.godot_variant
    IL_00ef: ldc.i4.1
    IL_00f0: ret
    IL_00f1: ldarg.0
    IL_00f2: ldarg.1
    IL_00f3: ldarg.2
    IL_00f4: ldarg.3
    IL_00f5: call instance bool class [GodotSharp]Godot.Control::InvokeGodotClassMethod(requiredmodifier, valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs, byreference)
    IL_00fa: ret
  } // End of method System.Boolean JumpButton::InvokeGodotClassMethod(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute),Godot.NativeInterop.NativeVariantPtrArgs,Godot.NativeInterop.godot_variant&)
  .method hidebysig virtual instance default bool HasGodotClassMethod(requiredmodifier 'method') cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x49A4
    // Code size 83 (0x53)
    .maxstack 2
    .locals init()
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName JumpButton/MethodName::_Ready
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_000f
    IL_000d: ldc.i4.1
    IL_000e: ret
    IL_000f: ldarg.1
    IL_0010: ldsfld class [GodotSharp]Godot.StringName JumpButton/MethodName::Center
    IL_0015: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_001a: brfalse.s     IL_001e
    IL_001c: ldc.i4.1
    IL_001d: ret
    IL_001e: ldarg.1
    IL_001f: ldsfld class [GodotSharp]Godot.StringName JumpButton/MethodName::InZone
    IL_0024: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0029: brfalse.s     IL_002d
    IL_002b: ldc.i4.1
    IL_002c: ret
    IL_002d: ldarg.1
    IL_002e: ldsfld class [GodotSharp]Godot.StringName JumpButton/MethodName::_Input
    IL_0033: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0038: brfalse.s     IL_003c
    IL_003a: ldc.i4.1
    IL_003b: ret
    IL_003c: ldarg.1
    IL_003d: ldsfld class [GodotSharp]Godot.StringName JumpButton/MethodName::Hold
    IL_0042: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0047: brfalse.s     IL_004b
    IL_0049: ldc.i4.1
    IL_004a: ret
    IL_004b: ldarg.0
    IL_004c: ldarg.1
    IL_004d: call instance bool class [GodotSharp]Godot.Control::HasGodotClassMethod(requiredmodifier)
    IL_0052: ret
  } // End of method System.Boolean JumpButton::HasGodotClassMethod(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute))
  .method hidebysig virtual instance default bool SetGodotClassPropertyValue(requiredmodifier name, requiredmodifier 'value') cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    .param [2]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x4A04
    // Code size 90 (0x5A)
    .maxstack 3
    .locals init()
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName JumpButton/PropertyName::Radius
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_001b
    IL_000d: ldarg.0
    IL_000e: ldarg.2
    IL_000f: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<single>(Godot.NativeInterop.godot_variant&)
    IL_0014: stfld single JumpButton::Radius
    IL_0019: ldc.i4.1
    IL_001a: ret
    IL_001b: ldarg.1
    IL_001c: ldsfld class [GodotSharp]Godot.StringName JumpButton/PropertyName::_base
    IL_0021: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0026: brfalse.s     IL_0036
    IL_0028: ldarg.0
    IL_0029: ldarg.2
    IL_002a: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<class [GodotSharp]Godot.Control>(Godot.NativeInterop.godot_variant&)
    IL_002f: stfld class [GodotSharp]Godot.Control JumpButton::_base
    IL_0034: ldc.i4.1
    IL_0035: ret
    IL_0036: ldarg.1
    IL_0037: ldsfld class [GodotSharp]Godot.StringName JumpButton/PropertyName::_active
    IL_003c: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0041: brfalse.s     IL_0051
    IL_0043: ldarg.0
    IL_0044: ldarg.2
    IL_0045: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<int32>(Godot.NativeInterop.godot_variant&)
    IL_004a: stfld int32 JumpButton::_active
    IL_004f: ldc.i4.1
    IL_0050: ret
    IL_0051: ldarg.0
    IL_0052: ldarg.1
    IL_0053: ldarg.2
    IL_0054: call instance bool class [GodotSharp]Godot.GodotObject::SetGodotClassPropertyValue(requiredmodifier, requiredmodifier)
    IL_0059: ret
  } // End of method System.Boolean JumpButton::SetGodotClassPropertyValue(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute),Godot.NativeInterop.godot_variant& modreq(System.Runtime.InteropServices.InAttribute))
  .method hidebysig virtual instance default bool GetGodotClassPropertyValue(requiredmodifier name, byreference 'value') cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x4A6C
    // Code size 105 (0x69)
    .maxstack 3
    .locals init()
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName JumpButton/PropertyName::Radius
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_0020
    IL_000d: ldarg.2
    IL_000e: ldarg.0
    IL_000f: ldflda single JumpButton::Radius
    IL_0014: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<single>(!!0&)
    IL_0019: stobj class Godot.NativeInterop.godot_variant
    IL_001e: ldc.i4.1
    IL_001f: ret
    IL_0020: ldarg.1
    IL_0021: ldsfld class [GodotSharp]Godot.StringName JumpButton/PropertyName::_base
    IL_0026: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_002b: brfalse.s     IL_0040
    IL_002d: ldarg.2
    IL_002e: ldarg.0
    IL_002f: ldflda class [GodotSharp]Godot.Control JumpButton::_base
    IL_0034: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<class [GodotSharp]Godot.Control>(!!0&)
    IL_0039: stobj class Godot.NativeInterop.godot_variant
    IL_003e: ldc.i4.1
    IL_003f: ret
    IL_0040: ldarg.1
    IL_0041: ldsfld class [GodotSharp]Godot.StringName JumpButton/PropertyName::_active
    IL_0046: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_004b: brfalse.s     IL_0060
    IL_004d: ldarg.2
    IL_004e: ldarg.0
    IL_004f: ldflda int32 JumpButton::_active
    IL_0054: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<int32>(!!0&)
    IL_0059: stobj class Godot.NativeInterop.godot_variant
    IL_005e: ldc.i4.1
    IL_005f: ret
    IL_0060: ldarg.0
    IL_0061: ldarg.1
    IL_0062: ldarg.2
    IL_0063: call instance bool class [GodotSharp]Godot.GodotObject::GetGodotClassPropertyValue(requiredmodifier, byreference)
    IL_0068: ret
  } // End of method System.Boolean JumpButton::GetGodotClassPropertyValue(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute),Godot.NativeInterop.godot_variant&)
  .method hidebysig static default [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo> GetGodotPropertyList() cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x4AE4
    // Code size 103 (0x67)
    .maxstack 8
    .locals init()
    IL_0000: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_0005: dup
    IL_0006: ldc.i4.3
    IL_0007: conv.i8
    IL_0008: ldsfld class [GodotSharp]Godot.StringName JumpButton/PropertyName::Radius
    IL_000d: ldc.i4.0
    IL_000e: conv.i8
    IL_000f: ldstr ""
    IL_0014: ldc.i4 4102
    IL_0019: conv.i8
    IL_001a: ldc.i4.1
    IL_001b: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0020: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0025: dup
    IL_0026: ldc.i4.s 24
    IL_0028: conv.i8
    IL_0029: ldsfld class [GodotSharp]Godot.StringName JumpButton/PropertyName::_base
    IL_002e: ldc.i4.0
    IL_002f: conv.i8
    IL_0030: ldstr ""
    IL_0035: ldc.i4 4096
    IL_003a: conv.i8
    IL_003b: ldc.i4.0
    IL_003c: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0041: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0046: dup
    IL_0047: ldc.i4.2
    IL_0048: conv.i8
    IL_0049: ldsfld class [GodotSharp]Godot.StringName JumpButton/PropertyName::_active
    IL_004e: ldc.i4.0
    IL_004f: conv.i8
    IL_0050: ldstr ""
    IL_0055: ldc.i4 4096
    IL_005a: conv.i8
    IL_005b: ldc.i4.0
    IL_005c: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0061: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0066: ret
  } // End of method System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo> JumpButton::GetGodotPropertyList()
  .method hidebysig virtual instance default void SaveGodotObjectData(class [GodotSharp]Godot.Bridge.GodotSerializationInfo info) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x4B58
    // Code size 74 (0x4A)
    .maxstack 3
    .locals init()
    IL_0000: ldarg.0
    IL_0001: ldarg.1
    IL_0002: call instance void class [GodotSharp]Godot.GodotObject::SaveGodotObjectData([GodotSharp]Godot.Bridge.GodotSerializationInfo)
    IL_0007: ldarg.1
    IL_0008: ldsfld class [GodotSharp]Godot.StringName JumpButton/PropertyName::Radius
    IL_000d: ldarg.0
    IL_000e: ldflda single JumpButton::Radius
    IL_0013: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<single>(!!0&)
    IL_0018: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_001d: ldarg.1
    IL_001e: ldsfld class [GodotSharp]Godot.StringName JumpButton/PropertyName::_base
    IL_0023: ldarg.0
    IL_0024: ldflda class [GodotSharp]Godot.Control JumpButton::_base
    IL_0029: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<class [GodotSharp]Godot.Control>(!!0&)
    IL_002e: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_0033: ldarg.1
    IL_0034: ldsfld class [GodotSharp]Godot.StringName JumpButton/PropertyName::_active
    IL_0039: ldarg.0
    IL_003a: ldflda int32 JumpButton::_active
    IL_003f: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<int32>(!!0&)
    IL_0044: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_0049: ret
  } // End of method System.Void JumpButton::SaveGodotObjectData(Godot.Bridge.GodotSerializationInfo)
  .method hidebysig virtual instance default void RestoreGodotObjectData(class [GodotSharp]Godot.Bridge.GodotSerializationInfo info) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x4BB0
    // Code size 92 (0x5C)
    .maxstack 3
    .locals init(valuetype [GodotSharp]Godot.Variant V_0, valuetype [GodotSharp]Godot.Variant V_1, valuetype [GodotSharp]Godot.Variant V_2)
    IL_0000: ldarg.0
    IL_0001: ldarg.1
    IL_0002: call instance void class [GodotSharp]Godot.GodotObject::RestoreGodotObjectData([GodotSharp]Godot.Bridge.GodotSerializationInfo)
    IL_0007: ldarg.1
    IL_0008: ldsfld class [GodotSharp]Godot.StringName JumpButton/PropertyName::Radius
    IL_000d: ldloca.s class V_0
    IL_000f: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_0014: brfalse.s     IL_0023
    IL_0016: ldarg.0
    IL_0017: ldloca.s class V_0
    IL_0019: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<single>()
    IL_001e: stfld single JumpButton::Radius
    IL_0023: ldarg.1
    IL_0024: ldsfld class [GodotSharp]Godot.StringName JumpButton/PropertyName::_base
    IL_0029: ldloca.s class V_1
    IL_002b: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_0030: brfalse.s     IL_003f
    IL_0032: ldarg.0
    IL_0033: ldloca.s class V_1
    IL_0035: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<class [GodotSharp]Godot.Control>()
    IL_003a: stfld class [GodotSharp]Godot.Control JumpButton::_base
    IL_003f: ldarg.1
    IL_0040: ldsfld class [GodotSharp]Godot.StringName JumpButton/PropertyName::_active
    IL_0045: ldloca.s class V_2
    IL_0047: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_004c: brfalse.s     IL_005b
    IL_004e: ldarg.0
    IL_004f: ldloca.s class V_2
    IL_0051: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<int32>()
    IL_0056: stfld int32 JumpButton::_active
    IL_005b: ret
  } // End of method System.Void JumpButton::RestoreGodotObjectData(Godot.Bridge.GodotSerializationInfo)
  .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x4C18
    // Code size 26 (0x1A)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: ldc.r4 100
    IL_0006: stfld single JumpButton::Radius
    IL_000b: ldarg.0
    IL_000c: ldc.i4.s -99
    IL_000e: stfld int32 JumpButton::_active
    IL_0013: ldarg.0
    IL_0014: call instance void class [GodotSharp]Godot.Control::.ctor()
    IL_0019: ret
  } // End of method System.Void JumpButton::.ctor()

  .class nested public auto ansi beforefieldinit MethodName extends [GodotSharp]Godot.Control/MethodName
  {
    .field public static initonly class [GodotSharp]Godot.StringName _Ready
    .field public static initonly class [GodotSharp]Godot.StringName Center
    .field public static initonly class [GodotSharp]Godot.StringName InZone
    .field public static initonly class [GodotSharp]Godot.StringName _Input
    .field public static initonly class [GodotSharp]Godot.StringName Hold
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0xA025
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.Control/MethodName::.ctor()
      IL_0006: ret
    } // End of method System.Void JumpButton/MethodName::.ctor()
    .method private hidebysig specialname rtspecialname static default void .cctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0xA030
      // Code size 76 (0x4C)
      .maxstack 1
      .locals init()
      IL_0000: ldstr "_Ready"
      IL_0005: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_000a: stsfld class [GodotSharp]Godot.StringName JumpButton/MethodName::_Ready
      IL_000f: ldstr "Center"
      IL_0014: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0019: stsfld class [GodotSharp]Godot.StringName JumpButton/MethodName::Center
      IL_001e: ldstr "InZone"
      IL_0023: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0028: stsfld class [GodotSharp]Godot.StringName JumpButton/MethodName::InZone
      IL_002d: ldstr "_Input"
      IL_0032: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0037: stsfld class [GodotSharp]Godot.StringName JumpButton/MethodName::_Input
      IL_003c: ldstr "Hold"
      IL_0041: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0046: stsfld class [GodotSharp]Godot.StringName JumpButton/MethodName::Hold
      IL_004b: ret
    } // End of method System.Void JumpButton/MethodName::.cctor()
  } // End of class JumpButton/MethodName

  .class nested public auto ansi beforefieldinit PropertyName extends [GodotSharp]Godot.Control/PropertyName
  {
    .field public static initonly class [GodotSharp]Godot.StringName Radius
    .field public static initonly class [GodotSharp]Godot.StringName _base
    .field public static initonly class [GodotSharp]Godot.StringName _active
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0xA088
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.Control/PropertyName::.ctor()
      IL_0006: ret
    } // End of method System.Void JumpButton/PropertyName::.ctor()
    .method private hidebysig specialname rtspecialname static default void .cctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0xA090
      // Code size 46 (0x2E)
      .maxstack 8
      IL_0000: ldstr "Radius"
      IL_0005: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_000a: stsfld class [GodotSharp]Godot.StringName JumpButton/PropertyName::Radius
      IL_000f: ldstr "_base"
      IL_0014: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0019: stsfld class [GodotSharp]Godot.StringName JumpButton/PropertyName::_base
      IL_001e: ldstr "_active"
      IL_0023: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0028: stsfld class [GodotSharp]Godot.StringName JumpButton/PropertyName::_active
      IL_002d: ret
    } // End of method System.Void JumpButton/PropertyName::.cctor()
  } // End of class JumpButton/PropertyName

  .class nested public auto ansi beforefieldinit SignalName extends [GodotSharp]Godot.Control/SignalName
  {
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0xA0BF
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.Control/SignalName::.ctor()
      IL_0006: ret
    } // End of method System.Void JumpButton/SignalName::.ctor()
  } // End of class JumpButton/SignalName
} // End of class JumpButton

.class public auto ansi beforefieldinit Main extends [GodotSharp]Godot.Node3D
{
  .custom instance void class [GodotSharp]Godot.ScriptPathAttribute::.ctor(string) = ( 01 00 15 72 65 73 3A 2F 2F 73 63 72 69 70 74 73 2F 4D 61 69 6E 2E 63 73 00 00 ) // ...res...scripts.Main.cs..
  .field private static initonly valuetype [GodotSharp]Godot.Color SaltStone
  .field private static initonly valuetype [GodotSharp]Godot.Color Basalt
  .field private static initonly valuetype [GodotSharp]Godot.Color AshStone
  .field private static initonly valuetype [GodotSharp]Godot.Color Ember
  .field private static initonly valuetype [GodotSharp]Godot.Color OldGold
  .method public hidebysig virtual instance default void _Ready() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x4C33
    // Code size 62 (0x3E)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: call instance void class Main::BuildEnvironment()
    IL_0006: ldarg.0
    IL_0007: call instance void class Main::BuildTerrain()
    IL_000c: ldarg.0
    IL_000d: call instance CameraRig class Main::BuildCameraRig()
    IL_0012: pop
    IL_0013: ldarg.0
    IL_0014: call instance void class Main::BuildPlayer()
    IL_0019: ldarg.0
    IL_001a: call instance void class Main::BuildBridge()
    IL_001f: ldarg.0
    IL_0020: call instance void class Main::BuildMarks()
    IL_0025: ldarg.0
    IL_0026: call instance void class Main::BuildVault()
    IL_002b: ldarg.0
    IL_002c: call instance void class Main::BuildHud()
    IL_0031: ldarg.0
    IL_0032: call instance void class Main::BuildJoystick()
    IL_0037: ldarg.0
    IL_0038: call instance void class Main::BuildIntro()
    IL_003d: ret
  } // End of method System.Void Main::_Ready()
  .method private hidebysig instance default void MaybeAutoShot() cil managed
  {
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.AsyncStateMachineAttribute::.ctor([System.Runtime]System.Type) = ( 01 00 18 4D 61 69 6E 2B 3C 4D 61 79 62 65 41 75 74 6F 53 68 6F 74 3E 64 5F 5F 31 00 00 ) // ...Main..MaybeAutoShot.d__1..
    // Method begins at Relative Virtual Address (RVA) 0x4C74
    // Code size 43 (0x2B)
    .maxstack 2
    .locals init(Main/<MaybeAutoShot>d__1 V_0)
    IL_0000: ldloca.s class V_0
    IL_0002: call valuetype [System.Runtime]System.Runtime.CompilerServices.AsyncVoidMethodBuilder class valuetype [System.Runtime]System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Create()
    IL_0007: stfld valuetype [System.Runtime]System.Runtime.CompilerServices.AsyncVoidMethodBuilder Main/<MaybeAutoShot>d__1::'<>t__builder'
    IL_000c: ldloca.s class V_0
    IL_000e: ldarg.0
    IL_000f: stfld class Main Main/<MaybeAutoShot>d__1::'<>4__this'
    IL_0014: ldloca.s class V_0
    IL_0016: ldc.i4.m1
    IL_0017: stfld int32 Main/<MaybeAutoShot>d__1::'<>1__state'
    IL_001c: ldloca.s class V_0
    IL_001e: ldflda valuetype [System.Runtime]System.Runtime.CompilerServices.AsyncVoidMethodBuilder Main/<MaybeAutoShot>d__1::'<>t__builder'
    IL_0023: ldloca.s class V_0
    IL_0025: call instance System.Void class valuetype [System.Runtime]System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Start<Main/<MaybeAutoShot>d__1>(!!0&)
    IL_002a: ret
  } // End of method System.Void Main::MaybeAutoShot()
  .method private hidebysig instance default void BuildEnvironment() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x4CAC
    // Code size 393 (0x189)
    .maxstack 6
    .locals init(class [GodotSharp]Godot.WorldEnvironment V_0, class [GodotSharp]Godot.Environment V_1, class [GodotSharp]Godot.DirectionalLight3D V_2, class [GodotSharp]Godot.OmniLight3D V_3)
    IL_0000: newobj instance void class [GodotSharp]Godot.WorldEnvironment::.ctor()
    IL_0005: dup
    IL_0006: ldstr "WorldEnvironment"
    IL_000b: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0010: callvirt instance void class [GodotSharp]Godot.Node::set_Name([GodotSharp]Godot.StringName)
    IL_0015: stloc.0
    IL_0016: newobj instance void class [GodotSharp]Godot.Environment::.ctor()
    IL_001b: dup
    IL_001c: ldc.i4.1
    IL_001d: conv.i8
    IL_001e: callvirt instance void class [GodotSharp]Godot.Environment::set_BackgroundMode(valuetype [GodotSharp]Godot.Environment/BGMode)
    IL_0023: dup
    IL_0024: ldc.r4 0.09
    IL_0029: ldc.r4 0.07
    IL_002e: ldc.r4 0.06
    IL_0033: ldc.r4 1
    IL_0038: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_003d: callvirt instance void class [GodotSharp]Godot.Environment::set_BackgroundColor(valuetype [GodotSharp]Godot.Color)
    IL_0042: dup
    IL_0043: ldc.i4.2
    IL_0044: conv.i8
    IL_0045: callvirt instance void class [GodotSharp]Godot.Environment::set_AmbientLightSource(valuetype [GodotSharp]Godot.Environment/AmbientSource)
    IL_004a: dup
    IL_004b: ldc.r4 0.38
    IL_0050: ldc.r4 0.3
    IL_0055: ldc.r4 0.24
    IL_005a: ldc.r4 1
    IL_005f: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_0064: callvirt instance void class [GodotSharp]Godot.Environment::set_AmbientLightColor(valuetype [GodotSharp]Godot.Color)
    IL_0069: dup
    IL_006a: ldc.r4 1
    IL_006f: callvirt instance void class [GodotSharp]Godot.Environment::set_AmbientLightEnergy(single)
    IL_0074: dup
    IL_0075: ldc.i4.1
    IL_0076: callvirt instance void class [GodotSharp]Godot.Environment::set_FogEnabled(bool)
    IL_007b: dup
    IL_007c: ldc.r4 0.16
    IL_0081: ldc.r4 0.1
    IL_0086: ldc.r4 0.07
    IL_008b: ldc.r4 1
    IL_0090: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_0095: callvirt instance void class [GodotSharp]Godot.Environment::set_FogLightColor(valuetype [GodotSharp]Godot.Color)
    IL_009a: dup
    IL_009b: ldc.r4 0.2
    IL_00a0: callvirt instance void class [GodotSharp]Godot.Environment::set_FogSunScatter(single)
    IL_00a5: dup
    IL_00a6: ldc.r4 0.01
    IL_00ab: callvirt instance void class [GodotSharp]Godot.Environment::set_FogDensity(single)
    IL_00b0: stloc.1
    IL_00b1: ldloc.0
    IL_00b2: ldloc.1
    IL_00b3: callvirt instance void class [GodotSharp]Godot.WorldEnvironment::set_Environment([GodotSharp]Godot.Environment)
    IL_00b8: ldarg.0
    IL_00b9: ldloc.0
    IL_00ba: ldc.i4.0
    IL_00bb: ldc.i4.0
    IL_00bc: conv.i8
    IL_00bd: call instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_00c2: newobj instance void class [GodotSharp]Godot.DirectionalLight3D::.ctor()
    IL_00c7: dup
    IL_00c8: ldstr "Sun"
    IL_00cd: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_00d2: callvirt instance void class [GodotSharp]Godot.Node::set_Name([GodotSharp]Godot.StringName)
    IL_00d7: dup
    IL_00d8: ldc.r4 1
    IL_00dd: ldc.r4 0.8
    IL_00e2: ldc.r4 0.56
    IL_00e7: ldc.r4 1
    IL_00ec: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_00f1: callvirt instance void class [GodotSharp]Godot.Light3D::set_LightColor(valuetype [GodotSharp]Godot.Color)
    IL_00f6: dup
    IL_00f7: ldc.r4 1.5
    IL_00fc: callvirt instance void class [GodotSharp]Godot.Light3D::set_LightEnergy(single)
    IL_0101: dup
    IL_0102: ldc.i4.1
    IL_0103: callvirt instance void class [GodotSharp]Godot.Light3D::set_ShadowEnabled(bool)
    IL_0108: stloc.2
    IL_0109: ldloc.2
    IL_010a: ldc.r4 -26
    IL_010f: ldc.r4 -48
    IL_0114: ldc.r4 0
    IL_0119: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_011e: callvirt instance void class [GodotSharp]Godot.Node3D::set_RotationDegrees(valuetype [GodotSharp]Godot.Vector3)
    IL_0123: ldarg.0
    IL_0124: ldloc.2
    IL_0125: ldc.i4.0
    IL_0126: ldc.i4.0
    IL_0127: conv.i8
    IL_0128: call instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_012d: newobj instance void class [GodotSharp]Godot.OmniLight3D::.ctor()
    IL_0132: dup
    IL_0133: ldstr "RiftGlow"
    IL_0138: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_013d: callvirt instance void class [GodotSharp]Godot.Node::set_Name([GodotSharp]Godot.StringName)
    IL_0142: dup
    IL_0143: ldc.r4 0
    IL_0148: ldc.r4 -5
    IL_014d: ldc.r4 24
    IL_0152: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0157: callvirt instance void class [GodotSharp]Godot.Node3D::set_Position(valuetype [GodotSharp]Godot.Vector3)
    IL_015c: dup
    IL_015d: ldsfld valuetype [GodotSharp]Godot.Color Main::Ember
    IL_0162: callvirt instance void class [GodotSharp]Godot.Light3D::set_LightColor(valuetype [GodotSharp]Godot.Color)
    IL_0167: dup
    IL_0168: ldc.r4 1.1
    IL_016d: callvirt instance void class [GodotSharp]Godot.Light3D::set_LightEnergy(single)
    IL_0172: dup
    IL_0173: ldc.r4 30
    IL_0178: callvirt instance void class [GodotSharp]Godot.OmniLight3D::set_OmniRange(single)
    IL_017d: stloc.3
    IL_017e: ldarg.0
    IL_017f: ldloc.3
    IL_0180: ldc.i4.0
    IL_0181: ldc.i4.0
    IL_0182: conv.i8
    IL_0183: call instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0188: ret
  } // End of method System.Void Main::BuildEnvironment()
  .method private hidebysig instance default void BuildTerrain() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x4E44
    // Code size 629 (0x275)
    .maxstack 8
    .locals init(class [GodotSharp]Godot.Node3D V_0, class [GodotSharp]Godot.MeshInstance3D V_1, int32 V_2, class [GodotSharp]Godot.MeshInstance3D V_3, int32 V_4, single V_5, single V_6)
    IL_0000: newobj instance void class [GodotSharp]Godot.Node3D::.ctor()
    IL_0005: dup
    IL_0006: ldstr "World"
    IL_000b: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0010: callvirt instance void class [GodotSharp]Godot.Node::set_Name([GodotSharp]Godot.StringName)
    IL_0015: stloc.0
    IL_0016: ldarg.0
    IL_0017: ldloc.0
    IL_0018: ldc.i4.0
    IL_0019: ldc.i4.0
    IL_001a: conv.i8
    IL_001b: call instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0020: ldloc.0
    IL_0021: ldarg.0
    IL_0022: ldstr "WestShore"
    IL_0027: ldc.r4 0
    IL_002c: ldc.r4 -0.25
    IL_0031: ldc.r4 -1.5
    IL_0036: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_003b: ldc.r4 16
    IL_0040: ldc.r4 0.5
    IL_0045: ldc.r4 16
    IL_004a: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_004f: ldsfld valuetype [GodotSharp]Godot.Color Main::SaltStone
    IL_0054: ldc.r4 0.95
    IL_0059: call instance [GodotSharp]Godot.StaticBody3D class Main::MakeGround(string, valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Color, single)
    IL_005e: ldc.i4.0
    IL_005f: ldc.i4.0
    IL_0060: conv.i8
    IL_0061: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0066: ldloc.0
    IL_0067: ldarg.0
    IL_0068: ldstr "EastPlatform"
    IL_006d: ldc.r4 0
    IL_0072: ldc.r4 -0.25
    IL_0077: ldc.r4 51.5
    IL_007c: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0081: ldc.r4 16
    IL_0086: ldc.r4 0.5
    IL_008b: ldc.r4 14
    IL_0090: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0095: ldsfld valuetype [GodotSharp]Godot.Color Main::Basalt
    IL_009a: ldc.r4 0.6
    IL_009f: call instance [GodotSharp]Godot.StaticBody3D class Main::MakeGround(string, valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Color, single)
    IL_00a4: ldc.i4.0
    IL_00a5: ldc.i4.0
    IL_00a6: conv.i8
    IL_00a7: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_00ac: ldc.i4.m1
    IL_00ad: stloc.2
    IL_00ae: br.s     IL_0128
    IL_00b0: newobj instance void class [GodotSharp]Godot.MeshInstance3D::.ctor()
    IL_00b5: dup
    IL_00b6: newobj instance void class [GodotSharp]Godot.BoxMesh::.ctor()
    IL_00bb: dup
    IL_00bc: ldc.r4 3
    IL_00c1: ldc.r4 16
    IL_00c6: ldc.r4 46
    IL_00cb: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_00d0: callvirt instance void class [GodotSharp]Godot.BoxMesh::set_Size(valuetype [GodotSharp]Godot.Vector3)
    IL_00d5: callvirt instance void class [GodotSharp]Godot.MeshInstance3D::set_Mesh([GodotSharp]Godot.Mesh)
    IL_00da: dup
    IL_00db: ldc.r4 9.5
    IL_00e0: ldloc.2
    IL_00e1: conv.r4
    IL_00e2: mul
    IL_00e3: ldc.r4 -8
    IL_00e8: ldc.r4 26
    IL_00ed: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_00f2: callvirt instance void class [GodotSharp]Godot.Node3D::set_Position(valuetype [GodotSharp]Godot.Vector3)
    IL_00f7: stloc.3
    IL_00f8: ldloc.3
    IL_00f9: ldc.i4.0
    IL_00fa: newobj instance void class [GodotSharp]Godot.StandardMaterial3D::.ctor()
    IL_00ff: dup
    IL_0100: ldsfld valuetype [GodotSharp]Godot.Color Main::Basalt
    IL_0105: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_AlbedoColor(valuetype [GodotSharp]Godot.Color)
    IL_010a: dup
    IL_010b: ldc.r4 0.9
    IL_0110: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_Roughness(single)
    IL_0115: callvirt instance void class [GodotSharp]Godot.MeshInstance3D::SetSurfaceOverrideMaterial(int32, [GodotSharp]Godot.Material)
    IL_011a: ldloc.0
    IL_011b: ldloc.3
    IL_011c: ldc.i4.0
    IL_011d: ldc.i4.0
    IL_011e: conv.i8
    IL_011f: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0124: ldloc.2
    IL_0125: ldc.i4.2
    IL_0126: add
    IL_0127: stloc.2
    IL_0128: ldloc.2
    IL_0129: ldc.i4.1
    IL_012a: ble.s     IL_00b0
    IL_012c: newobj instance void class [GodotSharp]Godot.MeshInstance3D::.ctor()
    IL_0131: dup
    IL_0132: ldstr "Rift"
    IL_0137: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_013c: callvirt instance void class [GodotSharp]Godot.Node::set_Name([GodotSharp]Godot.StringName)
    IL_0141: dup
    IL_0142: newobj instance void class [GodotSharp]Godot.BoxMesh::.ctor()
    IL_0147: dup
    IL_0148: ldc.r4 9
    IL_014d: ldc.r4 0.5
    IL_0152: ldc.r4 44
    IL_0157: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_015c: callvirt instance void class [GodotSharp]Godot.BoxMesh::set_Size(valuetype [GodotSharp]Godot.Vector3)
    IL_0161: callvirt instance void class [GodotSharp]Godot.MeshInstance3D::set_Mesh([GodotSharp]Godot.Mesh)
    IL_0166: dup
    IL_0167: ldc.r4 0
    IL_016c: ldc.r4 -13
    IL_0171: ldc.r4 26
    IL_0176: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_017b: callvirt instance void class [GodotSharp]Godot.Node3D::set_Position(valuetype [GodotSharp]Godot.Vector3)
    IL_0180: stloc.1
    IL_0181: ldloc.1
    IL_0182: ldc.i4.0
    IL_0183: newobj instance void class [GodotSharp]Godot.StandardMaterial3D::.ctor()
    IL_0188: dup
    IL_0189: ldc.r4 0.45
    IL_018e: ldc.r4 0.1
    IL_0193: ldc.r4 0.02
    IL_0198: ldc.r4 1
    IL_019d: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_01a2: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_AlbedoColor(valuetype [GodotSharp]Godot.Color)
    IL_01a7: dup
    IL_01a8: ldc.i4.1
    IL_01a9: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_EmissionEnabled(bool)
    IL_01ae: dup
    IL_01af: ldsfld valuetype [GodotSharp]Godot.Color Main::Ember
    IL_01b4: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_Emission(valuetype [GodotSharp]Godot.Color)
    IL_01b9: dup
    IL_01ba: ldc.r4 1
    IL_01bf: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_EmissionEnergyMultiplier(single)
    IL_01c4: callvirt instance void class [GodotSharp]Godot.MeshInstance3D::SetSurfaceOverrideMaterial(int32, [GodotSharp]Godot.Material)
    IL_01c9: ldloc.0
    IL_01ca: ldloc.1
    IL_01cb: ldc.i4.0
    IL_01cc: ldc.i4.0
    IL_01cd: conv.i8
    IL_01ce: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_01d3: ldc.i4.0
    IL_01d4: stloc.s class V_4
    IL_01d6: br.s     IL_024c
    IL_01d8: ldc.r4 8
    IL_01dd: ldloc.s class V_4
    IL_01df: conv.r4
    IL_01e0: ldc.r4 7
    IL_01e5: mul
    IL_01e6: add
    IL_01e7: stloc.s class V_5
    IL_01e9: ldc.r4 6
    IL_01ee: ldloc.s class V_4
    IL_01f0: ldc.i4.3
    IL_01f1: rem
    IL_01f2: conv.r4
    IL_01f3: ldc.r4 1.6
    IL_01f8: mul
    IL_01f9: add
    IL_01fa: stloc.s class V_6
    IL_01fc: ldloc.0
    IL_01fd: ldarg.0
    IL_01fe: ldc.r4 -6.8
    IL_0203: ldc.r4 0
    IL_0208: ldloc.s class V_5
    IL_020a: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_020f: ldloc.s class V_6
    IL_0211: ldloc.s class V_4
    IL_0213: call instance [GodotSharp]Godot.Node3D class Main::MakeVowStone(valuetype [GodotSharp]Godot.Vector3, single, int32)
    IL_0218: ldc.i4.0
    IL_0219: ldc.i4.0
    IL_021a: conv.i8
    IL_021b: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0220: ldloc.0
    IL_0221: ldarg.0
    IL_0222: ldc.r4 6.8
    IL_0227: ldc.r4 0
    IL_022c: ldloc.s class V_5
    IL_022e: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0233: ldloc.s class V_6
    IL_0235: ldloc.s class V_4
    IL_0237: ldc.i4.3
    IL_0238: add
    IL_0239: call instance [GodotSharp]Godot.Node3D class Main::MakeVowStone(valuetype [GodotSharp]Godot.Vector3, single, int32)
    IL_023e: ldc.i4.0
    IL_023f: ldc.i4.0
    IL_0240: conv.i8
    IL_0241: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0246: ldloc.s class V_4
    IL_0248: ldc.i4.1
    IL_0249: add
    IL_024a: stloc.s class V_4
    IL_024c: ldloc.s class V_4
    IL_024e: ldc.i4.6
    IL_024f: blt.s     IL_01d8
    IL_0251: ldloc.0
    IL_0252: ldarg.0
    IL_0253: ldc.r4 0
    IL_0258: ldc.r4 0
    IL_025d: ldc.r4 66
    IL_0262: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0267: call instance [GodotSharp]Godot.Node3D class Main::MakeCrownspire(valuetype [GodotSharp]Godot.Vector3)
    IL_026c: ldc.i4.0
    IL_026d: ldc.i4.0
    IL_026e: conv.i8
    IL_026f: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0274: ret
  } // End of method System.Void Main::BuildTerrain()
  .method private hidebysig instance default [GodotSharp]Godot.StaticBody3D MakeGround(string name, valuetype [GodotSharp]Godot.Vector3 pos, valuetype [GodotSharp]Godot.Vector3 size, valuetype [GodotSharp]Godot.Color col, single rough) cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x50C8
    // Code size 119 (0x77)
    .maxstack 7
    .locals init(class [GodotSharp]Godot.MeshInstance3D V_0)
    IL_0000: newobj instance void class [GodotSharp]Godot.StaticBody3D::.ctor()
    IL_0005: dup
    IL_0006: ldarg.1
    IL_0007: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_000c: callvirt instance void class [GodotSharp]Godot.Node::set_Name([GodotSharp]Godot.StringName)
    IL_0011: dup
    IL_0012: ldarg.2
    IL_0013: callvirt instance void class [GodotSharp]Godot.Node3D::set_Position(valuetype [GodotSharp]Godot.Vector3)
    IL_0018: newobj instance void class [GodotSharp]Godot.MeshInstance3D::.ctor()
    IL_001d: dup
    IL_001e: newobj instance void class [GodotSharp]Godot.BoxMesh::.ctor()
    IL_0023: dup
    IL_0024: ldarg.3
    IL_0025: callvirt instance void class [GodotSharp]Godot.BoxMesh::set_Size(valuetype [GodotSharp]Godot.Vector3)
    IL_002a: callvirt instance void class [GodotSharp]Godot.MeshInstance3D::set_Mesh([GodotSharp]Godot.Mesh)
    IL_002f: stloc.0
    IL_0030: ldloc.0
    IL_0031: ldc.i4.0
    IL_0032: newobj instance void class [GodotSharp]Godot.StandardMaterial3D::.ctor()
    IL_0037: dup
    IL_0038: ldarg.s class col
    IL_003a: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_AlbedoColor(valuetype [GodotSharp]Godot.Color)
    IL_003f: dup
    IL_0040: ldarg.s class rough
    IL_0042: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_Roughness(single)
    IL_0047: callvirt instance void class [GodotSharp]Godot.MeshInstance3D::SetSurfaceOverrideMaterial(int32, [GodotSharp]Godot.Material)
    IL_004c: dup
    IL_004d: ldloc.0
    IL_004e: ldc.i4.0
    IL_004f: ldc.i4.0
    IL_0050: conv.i8
    IL_0051: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0056: dup
    IL_0057: newobj instance void class [GodotSharp]Godot.CollisionShape3D::.ctor()
    IL_005c: dup
    IL_005d: newobj instance void class [GodotSharp]Godot.BoxShape3D::.ctor()
    IL_0062: dup
    IL_0063: ldarg.3
    IL_0064: callvirt instance void class [GodotSharp]Godot.BoxShape3D::set_Size(valuetype [GodotSharp]Godot.Vector3)
    IL_0069: callvirt instance void class [GodotSharp]Godot.CollisionShape3D::set_Shape([GodotSharp]Godot.Shape3D)
    IL_006e: ldc.i4.0
    IL_006f: ldc.i4.0
    IL_0070: conv.i8
    IL_0071: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0076: ret
  } // End of method Godot.StaticBody3D Main::MakeGround(System.String,Godot.Vector3,Godot.Vector3,Godot.Color,System.Single)
  .method private hidebysig instance default [GodotSharp]Godot.Node3D MakeVowStone(valuetype [GodotSharp]Godot.Vector3 pos, single height, int32 seed) cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x514C
    // Code size 299 (0x12B)
    .maxstack 8
    .locals init(class [GodotSharp]Godot.MeshInstance3D V_0, class [GodotSharp]Godot.MeshInstance3D V_1)
    IL_0000: newobj instance void class [GodotSharp]Godot.Node3D::.ctor()
    IL_0005: dup
    IL_0006: ldarg.1
    IL_0007: callvirt instance void class [GodotSharp]Godot.Node3D::set_Position(valuetype [GodotSharp]Godot.Vector3)
    IL_000c: dup
    IL_000d: ldarg.3
    IL_000e: ldc.i4.s 37
    IL_0010: mul
    IL_0011: ldc.i4.7
    IL_0012: rem
    IL_0013: ldc.i4.3
    IL_0014: sub
    IL_0015: conv.r4
    IL_0016: ldarg.3
    IL_0017: ldc.i4.s 53
    IL_0019: mul
    IL_001a: ldc.i4 360
    IL_001f: rem
    IL_0020: conv.r4
    IL_0021: ldarg.3
    IL_0022: ldc.i4.s 29
    IL_0024: mul
    IL_0025: ldc.i4.7
    IL_0026: rem
    IL_0027: ldc.i4.3
    IL_0028: sub
    IL_0029: conv.r4
    IL_002a: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_002f: callvirt instance void class [GodotSharp]Godot.Node3D::set_RotationDegrees(valuetype [GodotSharp]Godot.Vector3)
    IL_0034: newobj instance void class [GodotSharp]Godot.MeshInstance3D::.ctor()
    IL_0039: dup
    IL_003a: newobj instance void class [GodotSharp]Godot.BoxMesh::.ctor()
    IL_003f: dup
    IL_0040: ldc.r4 1.1
    IL_0045: ldarg.2
    IL_0046: ldc.r4 1.1
    IL_004b: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0050: callvirt instance void class [GodotSharp]Godot.BoxMesh::set_Size(valuetype [GodotSharp]Godot.Vector3)
    IL_0055: callvirt instance void class [GodotSharp]Godot.MeshInstance3D::set_Mesh([GodotSharp]Godot.Mesh)
    IL_005a: dup
    IL_005b: ldc.r4 0
    IL_0060: ldarg.2
    IL_0061: ldc.r4 0.5
    IL_0066: mul
    IL_0067: ldc.r4 0
    IL_006c: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0071: callvirt instance void class [GodotSharp]Godot.Node3D::set_Position(valuetype [GodotSharp]Godot.Vector3)
    IL_0076: stloc.0
    IL_0077: ldloc.0
    IL_0078: ldc.i4.0
    IL_0079: newobj instance void class [GodotSharp]Godot.StandardMaterial3D::.ctor()
    IL_007e: dup
    IL_007f: ldsfld valuetype [GodotSharp]Godot.Color Main::AshStone
    IL_0084: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_AlbedoColor(valuetype [GodotSharp]Godot.Color)
    IL_0089: dup
    IL_008a: ldc.r4 0.85
    IL_008f: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_Roughness(single)
    IL_0094: callvirt instance void class [GodotSharp]Godot.MeshInstance3D::SetSurfaceOverrideMaterial(int32, [GodotSharp]Godot.Material)
    IL_0099: dup
    IL_009a: ldloc.0
    IL_009b: ldc.i4.0
    IL_009c: ldc.i4.0
    IL_009d: conv.i8
    IL_009e: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_00a3: newobj instance void class [GodotSharp]Godot.MeshInstance3D::.ctor()
    IL_00a8: dup
    IL_00a9: newobj instance void class [GodotSharp]Godot.BoxMesh::.ctor()
    IL_00ae: dup
    IL_00af: ldc.r4 0.14
    IL_00b4: ldarg.2
    IL_00b5: ldc.r4 0.7
    IL_00ba: mul
    IL_00bb: ldc.r4 1.14
    IL_00c0: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_00c5: callvirt instance void class [GodotSharp]Godot.BoxMesh::set_Size(valuetype [GodotSharp]Godot.Vector3)
    IL_00ca: callvirt instance void class [GodotSharp]Godot.MeshInstance3D::set_Mesh([GodotSharp]Godot.Mesh)
    IL_00cf: dup
    IL_00d0: ldc.r4 0.1
    IL_00d5: ldarg.2
    IL_00d6: ldc.r4 0.45
    IL_00db: mul
    IL_00dc: ldc.r4 0
    IL_00e1: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_00e6: callvirt instance void class [GodotSharp]Godot.Node3D::set_Position(valuetype [GodotSharp]Godot.Vector3)
    IL_00eb: stloc.1
    IL_00ec: ldloc.1
    IL_00ed: ldc.i4.0
    IL_00ee: newobj instance void class [GodotSharp]Godot.StandardMaterial3D::.ctor()
    IL_00f3: dup
    IL_00f4: ldsfld valuetype [GodotSharp]Godot.Color Main::Ember
    IL_00f9: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_AlbedoColor(valuetype [GodotSharp]Godot.Color)
    IL_00fe: dup
    IL_00ff: ldc.i4.1
    IL_0100: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_EmissionEnabled(bool)
    IL_0105: dup
    IL_0106: ldsfld valuetype [GodotSharp]Godot.Color Main::Ember
    IL_010b: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_Emission(valuetype [GodotSharp]Godot.Color)
    IL_0110: dup
    IL_0111: ldc.r4 1.4
    IL_0116: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_EmissionEnergyMultiplier(single)
    IL_011b: callvirt instance void class [GodotSharp]Godot.MeshInstance3D::SetSurfaceOverrideMaterial(int32, [GodotSharp]Godot.Material)
    IL_0120: dup
    IL_0121: ldloc.1
    IL_0122: ldc.i4.0
    IL_0123: ldc.i4.0
    IL_0124: conv.i8
    IL_0125: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_012a: ret
  } // End of method Godot.Node3D Main::MakeVowStone(Godot.Vector3,System.Single,System.Int32)
  .method private hidebysig instance default [GodotSharp]Godot.Node3D MakeCrownspire(valuetype [GodotSharp]Godot.Vector3 pos) cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x5284
    // Code size 419 (0x1A3)
    .maxstack 7
    .locals init(Main/<>c__DisplayClass11_0 V_0, class [GodotSharp]Godot.MeshInstance3D V_1)
    IL_0000: ldloca.s class V_0
    IL_0002: newobj instance void class [GodotSharp]Godot.Node3D::.ctor()
    IL_0007: dup
    IL_0008: ldarg.1
    IL_0009: callvirt instance void class [GodotSharp]Godot.Node3D::set_Position(valuetype [GodotSharp]Godot.Vector3)
    IL_000e: stfld class [GodotSharp]Godot.Node3D Main/<>c__DisplayClass11_0::n
    IL_0013: ldloca.s class V_0
    IL_0015: newobj instance void class [GodotSharp]Godot.StandardMaterial3D::.ctor()
    IL_001a: dup
    IL_001b: ldc.r4 0.1
    IL_0020: ldc.r4 0.09
    IL_0025: ldc.r4 0.1
    IL_002a: ldc.r4 1
    IL_002f: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_0034: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_AlbedoColor(valuetype [GodotSharp]Godot.Color)
    IL_0039: dup
    IL_003a: ldc.r4 0.9
    IL_003f: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_Roughness(single)
    IL_0044: stfld class [GodotSharp]Godot.StandardMaterial3D Main/<>c__DisplayClass11_0::mat
    IL_0049: ldc.r4 10
    IL_004e: ldc.r4 16
    IL_0053: ldc.r4 10
    IL_0058: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_005d: ldc.r4 0
    IL_0062: ldc.r4 8
    IL_0067: ldc.r4 0
    IL_006c: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0071: ldloca.s class V_0
    IL_0073: call void class Main::<MakeCrownspire>g__Block|11_0(valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Vector3, byreference)
    IL_0078: ldc.r4 6
    IL_007d: ldc.r4 26
    IL_0082: ldc.r4 6
    IL_0087: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_008c: ldc.r4 0
    IL_0091: ldc.r4 13
    IL_0096: ldc.r4 0
    IL_009b: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_00a0: ldloca.s class V_0
    IL_00a2: call void class Main::<MakeCrownspire>g__Block|11_0(valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Vector3, byreference)
    IL_00a7: ldc.r4 3.2
    IL_00ac: ldc.r4 40
    IL_00b1: ldc.r4 3.2
    IL_00b6: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_00bb: ldc.r4 0
    IL_00c0: ldc.r4 20
    IL_00c5: ldc.r4 0
    IL_00ca: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_00cf: ldloca.s class V_0
    IL_00d1: call void class Main::<MakeCrownspire>g__Block|11_0(valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Vector3, byreference)
    IL_00d6: ldc.r4 4
    IL_00db: ldc.r4 10
    IL_00e0: ldc.r4 4
    IL_00e5: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_00ea: ldc.r4 -8
    IL_00ef: ldc.r4 5
    IL_00f4: ldc.r4 3
    IL_00f9: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_00fe: ldloca.s class V_0
    IL_0100: call void class Main::<MakeCrownspire>g__Block|11_0(valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Vector3, byreference)
    IL_0105: ldc.r4 4
    IL_010a: ldc.r4 13
    IL_010f: ldc.r4 4
    IL_0114: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0119: ldc.r4 8
    IL_011e: ldc.r4 6.5
    IL_0123: ldc.r4 3
    IL_0128: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_012d: ldloca.s class V_0
    IL_012f: call void class Main::<MakeCrownspire>g__Block|11_0(valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Vector3, byreference)
    IL_0134: newobj instance void class [GodotSharp]Godot.MeshInstance3D::.ctor()
    IL_0139: dup
    IL_013a: newobj instance void class [GodotSharp]Godot.CylinderMesh::.ctor()
    IL_013f: dup
    IL_0140: ldc.r4 0
    IL_0145: callvirt instance void class [GodotSharp]Godot.CylinderMesh::set_TopRadius(single)
    IL_014a: dup
    IL_014b: ldc.r4 1.6
    IL_0150: callvirt instance void class [GodotSharp]Godot.CylinderMesh::set_BottomRadius(single)
    IL_0155: dup
    IL_0156: ldc.r4 8
    IL_015b: callvirt instance void class [GodotSharp]Godot.CylinderMesh::set_Height(single)
    IL_0160: callvirt instance void class [GodotSharp]Godot.MeshInstance3D::set_Mesh([GodotSharp]Godot.Mesh)
    IL_0165: dup
    IL_0166: ldc.r4 0
    IL_016b: ldc.r4 44
    IL_0170: ldc.r4 0
    IL_0175: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_017a: callvirt instance void class [GodotSharp]Godot.Node3D::set_Position(valuetype [GodotSharp]Godot.Vector3)
    IL_017f: stloc.1
    IL_0180: ldloc.1
    IL_0181: ldc.i4.0
    IL_0182: ldloc.0
    IL_0183: ldfld class [GodotSharp]Godot.StandardMaterial3D Main/<>c__DisplayClass11_0::mat
    IL_0188: callvirt instance void class [GodotSharp]Godot.MeshInstance3D::SetSurfaceOverrideMaterial(int32, [GodotSharp]Godot.Material)
    IL_018d: ldloc.0
    IL_018e: ldfld class [GodotSharp]Godot.Node3D Main/<>c__DisplayClass11_0::n
    IL_0193: ldloc.1
    IL_0194: ldc.i4.0
    IL_0195: ldc.i4.0
    IL_0196: conv.i8
    IL_0197: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_019c: ldloc.0
    IL_019d: ldfld class [GodotSharp]Godot.Node3D Main/<>c__DisplayClass11_0::n
    IL_01a2: ret
  } // End of method Godot.Node3D Main::MakeCrownspire(Godot.Vector3)
  .method private hidebysig instance default CameraRig BuildCameraRig() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x5434
    // Code size 145 (0x91)
    .maxstack 5
    .locals init(class CameraRig V_0, class [GodotSharp]Godot.Camera3D V_1)
    IL_0000: newobj instance void class CameraRig::.ctor()
    IL_0005: dup
    IL_0006: ldstr "CameraRig"
    IL_000b: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0010: callvirt instance void class [GodotSharp]Godot.Node::set_Name([GodotSharp]Godot.StringName)
    IL_0015: dup
    IL_0016: ldstr "../Player"
    IL_001b: call [GodotSharp]Godot.NodePath class [GodotSharp]Godot.NodePath::op_Implicit(string)
    IL_0020: stfld class [GodotSharp]Godot.NodePath CameraRig::TargetPath
    IL_0025: stloc.0
    IL_0026: newobj instance void class [GodotSharp]Godot.Camera3D::.ctor()
    IL_002b: dup
    IL_002c: ldstr "Camera3D"
    IL_0031: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0036: callvirt instance void class [GodotSharp]Godot.Node::set_Name([GodotSharp]Godot.StringName)
    IL_003b: dup
    IL_003c: ldc.r4 0
    IL_0041: ldc.r4 8.5
    IL_0046: ldc.r4 -10.5
    IL_004b: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0050: callvirt instance void class [GodotSharp]Godot.Node3D::set_Position(valuetype [GodotSharp]Godot.Vector3)
    IL_0055: dup
    IL_0056: ldc.r4 62
    IL_005b: callvirt instance void class [GodotSharp]Godot.Camera3D::set_Fov(single)
    IL_0060: stloc.1
    IL_0061: ldloc.1
    IL_0062: ldc.r4 -30
    IL_0067: ldc.r4 180
    IL_006c: ldc.r4 0
    IL_0071: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0076: callvirt instance void class [GodotSharp]Godot.Node3D::set_RotationDegrees(valuetype [GodotSharp]Godot.Vector3)
    IL_007b: ldloc.0
    IL_007c: ldloc.1
    IL_007d: ldc.i4.0
    IL_007e: ldc.i4.0
    IL_007f: conv.i8
    IL_0080: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0085: ldarg.0
    IL_0086: ldloc.0
    IL_0087: ldc.i4.0
    IL_0088: ldc.i4.0
    IL_0089: conv.i8
    IL_008a: call instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_008f: ldloc.0
    IL_0090: ret
  } // End of method CameraRig Main::BuildCameraRig()
  .method private hidebysig instance default void BuildPlayer() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x54D4
    // Code size 60 (0x3C)
    .maxstack 4
    .locals init(valuetype [GodotSharp]Godot.Vector3 V_0)
    IL_0000: ldloca.s class V_0
    IL_0002: ldc.r4 0
    IL_0007: ldc.r4 1.2
    IL_000c: ldc.r4 0
    IL_0011: call instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0016: ldarg.0
    IL_0017: newobj instance void class Player::.ctor()
    IL_001c: dup
    IL_001d: ldstr "Player"
    IL_0022: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0027: callvirt instance void class [GodotSharp]Godot.Node::set_Name([GodotSharp]Godot.StringName)
    IL_002c: dup
    IL_002d: ldloc.0
    IL_002e: callvirt instance void class [GodotSharp]Godot.Node3D::set_Position(valuetype [GodotSharp]Godot.Vector3)
    IL_0033: ldc.i4.0
    IL_0034: ldc.i4.0
    IL_0035: conv.i8
    IL_0036: call instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_003b: ret
  } // End of method System.Void Main::BuildPlayer()
  .method private hidebysig instance default void BuildBridge() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x551C
    // Code size 33 (0x21)
    .maxstack 4
    .locals init(class BridgeBuilder V_0)
    IL_0000: newobj instance void class BridgeBuilder::.ctor()
    IL_0005: dup
    IL_0006: ldstr "Bridge"
    IL_000b: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0010: callvirt instance void class [GodotSharp]Godot.Node::set_Name([GodotSharp]Godot.StringName)
    IL_0015: stloc.0
    IL_0016: ldarg.0
    IL_0017: ldloc.0
    IL_0018: ldc.i4.0
    IL_0019: ldc.i4.0
    IL_001a: conv.i8
    IL_001b: call instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0020: ret
  } // End of method System.Void Main::BuildBridge()
  .method private hidebysig instance default void BuildMarks() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x554C
    // Code size 711 (0x2C7)
    .maxstack 8
    .locals init(uint64[] V_0, valuetype [GodotSharp]Godot.Vector3[] V_1, int32 V_2, class MarkPickup V_3, class [GodotSharp]Godot.Node3D V_4, class [GodotSharp]Godot.MeshInstance3D V_5, class [GodotSharp]Godot.MeshInstance3D V_6, class [GodotSharp]Godot.CollisionShape3D V_7, valuetype [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler V_8)
    IL_0000: ldc.i4.5
    IL_0001: newarr class System.UInt64
    IL_0006: dup
    IL_0007: ldtoken <PrivateImplementationDetails>/__StaticArrayInitTypeSize=40 <PrivateImplementationDetails>::715353EAF130190ADDC94A0CE073380034A323DE69B928FA21CED11990A9E7CF
    IL_000c: call void class [System.Runtime]System.Runtime.CompilerServices.RuntimeHelpers::InitializeArray([System.Runtime]System.Array, valuetype [System.Runtime]System.RuntimeFieldHandle)
    IL_0011: stloc.0
    IL_0012: ldc.i4.5
    IL_0013: newarr class Godot.Vector3
    IL_0018: dup
    IL_0019: ldc.i4.0
    IL_001a: ldc.r4 -3
    IL_001f: ldc.r4 1
    IL_0024: ldc.r4 -4
    IL_0029: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_002e: stelem.any class Godot.Vector3
    IL_0033: dup
    IL_0034: ldc.i4.1
    IL_0035: ldc.r4 3.5
    IL_003a: ldc.r4 1
    IL_003f: ldc.r4 -6
    IL_0044: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0049: stelem.any class Godot.Vector3
    IL_004e: dup
    IL_004f: ldc.i4.2
    IL_0050: ldc.r4 -4.5
    IL_0055: ldc.r4 1
    IL_005a: ldc.r4 1
    IL_005f: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0064: stelem.any class Godot.Vector3
    IL_0069: dup
    IL_006a: ldc.i4.3
    IL_006b: ldc.r4 4.5
    IL_0070: ldc.r4 1
    IL_0075: ldc.r4 2
    IL_007a: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_007f: stelem.any class Godot.Vector3
    IL_0084: dup
    IL_0085: ldc.i4.4
    IL_0086: ldc.r4 0
    IL_008b: ldc.r4 1
    IL_0090: ldc.r4 3.5
    IL_0095: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_009a: stelem.any class Godot.Vector3
    IL_009f: stloc.1
    IL_00a0: ldc.i4.0
    IL_00a1: stloc.2
    IL_00a2: br     IL_02bd
    IL_00a7: newobj instance void class MarkPickup::.ctor()
    IL_00ac: dup
    IL_00ad: ldloca.s class V_8
    IL_00af: ldc.i4.4
    IL_00b0: ldc.i4.1
    IL_00b1: call instance void class valuetype [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::.ctor(int32, int32)
    IL_00b6: ldloca.s class V_8
    IL_00b8: ldstr "Mark"
    IL_00bd: call instance void class valuetype [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendLiteral(string)
    IL_00c2: ldloca.s class V_8
    IL_00c4: ldloc.2
    IL_00c5: call instance System.Void class valuetype [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::AppendFormatted<int32>(!!0)
    IL_00ca: ldloca.s class V_8
    IL_00cc: call instance string class valuetype [System.Runtime]System.Runtime.CompilerServices.DefaultInterpolatedStringHandler::ToStringAndClear()
    IL_00d1: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_00d6: callvirt instance void class [GodotSharp]Godot.Node::set_Name([GodotSharp]Godot.StringName)
    IL_00db: dup
    IL_00dc: ldloc.0
    IL_00dd: ldloc.2
    IL_00de: ldelem.i8
    IL_00df: stfld uint64 MarkPickup::Worth
    IL_00e4: dup
    IL_00e5: ldloc.1
    IL_00e6: ldloc.2
    IL_00e7: ldelem.any class Godot.Vector3
    IL_00ec: callvirt instance void class [GodotSharp]Godot.Node3D::set_Position(valuetype [GodotSharp]Godot.Vector3)
    IL_00f1: stloc.3
    IL_00f2: newobj instance void class [GodotSharp]Godot.Node3D::.ctor()
    IL_00f7: dup
    IL_00f8: ldstr "Mesh"
    IL_00fd: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0102: callvirt instance void class [GodotSharp]Godot.Node::set_Name([GodotSharp]Godot.StringName)
    IL_0107: stloc.s class V_4
    IL_0109: newobj instance void class [GodotSharp]Godot.MeshInstance3D::.ctor()
    IL_010e: dup
    IL_010f: newobj instance void class [GodotSharp]Godot.CylinderMesh::.ctor()
    IL_0114: dup
    IL_0115: ldc.r4 0.34
    IL_011a: callvirt instance void class [GodotSharp]Godot.CylinderMesh::set_TopRadius(single)
    IL_011f: dup
    IL_0120: ldc.r4 0.34
    IL_0125: callvirt instance void class [GodotSharp]Godot.CylinderMesh::set_BottomRadius(single)
    IL_012a: dup
    IL_012b: ldc.r4 0.09
    IL_0130: callvirt instance void class [GodotSharp]Godot.CylinderMesh::set_Height(single)
    IL_0135: callvirt instance void class [GodotSharp]Godot.MeshInstance3D::set_Mesh([GodotSharp]Godot.Mesh)
    IL_013a: dup
    IL_013b: ldc.r4 0
    IL_0140: ldc.r4 0.1
    IL_0145: ldc.r4 0
    IL_014a: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_014f: callvirt instance void class [GodotSharp]Godot.Node3D::set_Position(valuetype [GodotSharp]Godot.Vector3)
    IL_0154: dup
    IL_0155: ldc.r4 90
    IL_015a: ldc.r4 0
    IL_015f: ldc.r4 0
    IL_0164: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0169: callvirt instance void class [GodotSharp]Godot.Node3D::set_RotationDegrees(valuetype [GodotSharp]Godot.Vector3)
    IL_016e: stloc.s class V_5
    IL_0170: ldloc.s class V_5
    IL_0172: ldc.i4.0
    IL_0173: newobj instance void class [GodotSharp]Godot.StandardMaterial3D::.ctor()
    IL_0178: dup
    IL_0179: ldsfld valuetype [GodotSharp]Godot.Color Main::OldGold
    IL_017e: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_AlbedoColor(valuetype [GodotSharp]Godot.Color)
    IL_0183: dup
    IL_0184: ldc.r4 0.7
    IL_0189: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_Metallic(single)
    IL_018e: dup
    IL_018f: ldc.r4 0.35
    IL_0194: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_Roughness(single)
    IL_0199: dup
    IL_019a: ldc.i4.1
    IL_019b: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_EmissionEnabled(bool)
    IL_01a0: dup
    IL_01a1: ldsfld valuetype [GodotSharp]Godot.Color Main::OldGold
    IL_01a6: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_Emission(valuetype [GodotSharp]Godot.Color)
    IL_01ab: dup
    IL_01ac: ldc.r4 0.5
    IL_01b1: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_EmissionEnergyMultiplier(single)
    IL_01b6: callvirt instance void class [GodotSharp]Godot.MeshInstance3D::SetSurfaceOverrideMaterial(int32, [GodotSharp]Godot.Material)
    IL_01bb: ldloc.s class V_4
    IL_01bd: ldloc.s class V_5
    IL_01bf: ldc.i4.0
    IL_01c0: ldc.i4.0
    IL_01c1: conv.i8
    IL_01c2: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_01c7: newobj instance void class [GodotSharp]Godot.MeshInstance3D::.ctor()
    IL_01cc: dup
    IL_01cd: newobj instance void class [GodotSharp]Godot.CylinderMesh::.ctor()
    IL_01d2: dup
    IL_01d3: ldc.r4 0.12
    IL_01d8: callvirt instance void class [GodotSharp]Godot.CylinderMesh::set_TopRadius(single)
    IL_01dd: dup
    IL_01de: ldc.r4 0.12
    IL_01e3: callvirt instance void class [GodotSharp]Godot.CylinderMesh::set_BottomRadius(single)
    IL_01e8: dup
    IL_01e9: ldc.r4 0.12
    IL_01ee: callvirt instance void class [GodotSharp]Godot.CylinderMesh::set_Height(single)
    IL_01f3: callvirt instance void class [GodotSharp]Godot.MeshInstance3D::set_Mesh([GodotSharp]Godot.Mesh)
    IL_01f8: dup
    IL_01f9: ldc.r4 0
    IL_01fe: ldc.r4 0.1
    IL_0203: ldc.r4 0
    IL_0208: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_020d: callvirt instance void class [GodotSharp]Godot.Node3D::set_Position(valuetype [GodotSharp]Godot.Vector3)
    IL_0212: dup
    IL_0213: ldc.r4 90
    IL_0218: ldc.r4 0
    IL_021d: ldc.r4 0
    IL_0222: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0227: callvirt instance void class [GodotSharp]Godot.Node3D::set_RotationDegrees(valuetype [GodotSharp]Godot.Vector3)
    IL_022c: stloc.s class V_6
    IL_022e: ldloc.s class V_6
    IL_0230: ldc.i4.0
    IL_0231: newobj instance void class [GodotSharp]Godot.StandardMaterial3D::.ctor()
    IL_0236: dup
    IL_0237: ldc.r4 0.5
    IL_023c: ldc.r4 0.36
    IL_0241: ldc.r4 0.12
    IL_0246: ldc.r4 1
    IL_024b: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_0250: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_AlbedoColor(valuetype [GodotSharp]Godot.Color)
    IL_0255: dup
    IL_0256: ldc.r4 0.8
    IL_025b: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_Metallic(single)
    IL_0260: dup
    IL_0261: ldc.r4 0.3
    IL_0266: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_Roughness(single)
    IL_026b: callvirt instance void class [GodotSharp]Godot.MeshInstance3D::SetSurfaceOverrideMaterial(int32, [GodotSharp]Godot.Material)
    IL_0270: ldloc.s class V_4
    IL_0272: ldloc.s class V_6
    IL_0274: ldc.i4.0
    IL_0275: ldc.i4.0
    IL_0276: conv.i8
    IL_0277: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_027c: newobj instance void class [GodotSharp]Godot.CollisionShape3D::.ctor()
    IL_0281: dup
    IL_0282: newobj instance void class [GodotSharp]Godot.SphereShape3D::.ctor()
    IL_0287: dup
    IL_0288: ldc.r4 0.8
    IL_028d: callvirt instance void class [GodotSharp]Godot.SphereShape3D::set_Radius(single)
    IL_0292: callvirt instance void class [GodotSharp]Godot.CollisionShape3D::set_Shape([GodotSharp]Godot.Shape3D)
    IL_0297: stloc.s class V_7
    IL_0299: ldloc.3
    IL_029a: ldloc.s class V_4
    IL_029c: ldc.i4.0
    IL_029d: ldc.i4.0
    IL_029e: conv.i8
    IL_029f: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_02a4: ldloc.3
    IL_02a5: ldloc.s class V_7
    IL_02a7: ldc.i4.0
    IL_02a8: ldc.i4.0
    IL_02a9: conv.i8
    IL_02aa: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_02af: ldarg.0
    IL_02b0: ldloc.3
    IL_02b1: ldc.i4.0
    IL_02b2: ldc.i4.0
    IL_02b3: conv.i8
    IL_02b4: call instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_02b9: ldloc.2
    IL_02ba: ldc.i4.1
    IL_02bb: add
    IL_02bc: stloc.2
    IL_02bd: ldloc.2
    IL_02be: ldloc.1
    IL_02bf: ldlen
    IL_02c0: conv.i4
    IL_02c1: blt     IL_00a7
    IL_02c6: ret
  } // End of method System.Void Main::BuildMarks()
  .method private hidebysig instance default void BuildVault() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x5820
    // Code size 690 (0x2B2)
    .maxstack 8
    .locals init(class Archive V_0, class [GodotSharp]Godot.MeshInstance3D V_1, class [GodotSharp]Godot.MeshInstance3D V_2, class [GodotSharp]Godot.MeshInstance3D V_3, int32 V_4, class [GodotSharp]Godot.MeshInstance3D V_5)
    IL_0000: newobj instance void class Archive::.ctor()
    IL_0005: dup
    IL_0006: ldstr "Archive"
    IL_000b: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0010: callvirt instance void class [GodotSharp]Godot.Node::set_Name([GodotSharp]Godot.StringName)
    IL_0015: dup
    IL_0016: ldc.r4 0
    IL_001b: ldc.r4 1.5
    IL_0020: ldc.r4 52.5
    IL_0025: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_002a: callvirt instance void class [GodotSharp]Godot.Node3D::set_Position(valuetype [GodotSharp]Godot.Vector3)
    IL_002f: stloc.0
    IL_0030: ldloc.0
    IL_0031: newobj instance void class [GodotSharp]Godot.CollisionShape3D::.ctor()
    IL_0036: dup
    IL_0037: newobj instance void class [GodotSharp]Godot.BoxShape3D::.ctor()
    IL_003c: dup
    IL_003d: ldc.r4 6
    IL_0042: ldc.r4 3
    IL_0047: ldc.r4 4
    IL_004c: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0051: callvirt instance void class [GodotSharp]Godot.BoxShape3D::set_Size(valuetype [GodotSharp]Godot.Vector3)
    IL_0056: callvirt instance void class [GodotSharp]Godot.CollisionShape3D::set_Shape([GodotSharp]Godot.Shape3D)
    IL_005b: ldc.i4.0
    IL_005c: ldc.i4.0
    IL_005d: conv.i8
    IL_005e: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0063: newobj instance void class [GodotSharp]Godot.MeshInstance3D::.ctor()
    IL_0068: dup
    IL_0069: newobj instance void class [GodotSharp]Godot.BoxMesh::.ctor()
    IL_006e: dup
    IL_006f: ldc.r4 4.2
    IL_0074: ldc.r4 3.4
    IL_0079: ldc.r4 2
    IL_007e: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0083: callvirt instance void class [GodotSharp]Godot.BoxMesh::set_Size(valuetype [GodotSharp]Godot.Vector3)
    IL_0088: callvirt instance void class [GodotSharp]Godot.MeshInstance3D::set_Mesh([GodotSharp]Godot.Mesh)
    IL_008d: dup
    IL_008e: ldc.r4 0
    IL_0093: ldc.r4 0.7
    IL_0098: ldc.r4 1.6
    IL_009d: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_00a2: callvirt instance void class [GodotSharp]Godot.Node3D::set_Position(valuetype [GodotSharp]Godot.Vector3)
    IL_00a7: stloc.1
    IL_00a8: ldloc.1
    IL_00a9: ldc.i4.0
    IL_00aa: newobj instance void class [GodotSharp]Godot.StandardMaterial3D::.ctor()
    IL_00af: dup
    IL_00b0: ldsfld valuetype [GodotSharp]Godot.Color Main::Basalt
    IL_00b5: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_AlbedoColor(valuetype [GodotSharp]Godot.Color)
    IL_00ba: dup
    IL_00bb: ldc.r4 0.2
    IL_00c0: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_Metallic(single)
    IL_00c5: dup
    IL_00c6: ldc.r4 0.55
    IL_00cb: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_Roughness(single)
    IL_00d0: callvirt instance void class [GodotSharp]Godot.MeshInstance3D::SetSurfaceOverrideMaterial(int32, [GodotSharp]Godot.Material)
    IL_00d5: ldloc.0
    IL_00d6: ldloc.1
    IL_00d7: ldc.i4.0
    IL_00d8: ldc.i4.0
    IL_00d9: conv.i8
    IL_00da: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_00df: ldc.i4.m1
    IL_00e0: stloc.s class V_4
    IL_00e2: br.s     IL_0162
    IL_00e4: newobj instance void class [GodotSharp]Godot.MeshInstance3D::.ctor()
    IL_00e9: dup
    IL_00ea: newobj instance void class [GodotSharp]Godot.BoxMesh::.ctor()
    IL_00ef: dup
    IL_00f0: ldc.r4 0.6
    IL_00f5: ldc.r4 4.2
    IL_00fa: ldc.r4 0.6
    IL_00ff: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0104: callvirt instance void class [GodotSharp]Godot.BoxMesh::set_Size(valuetype [GodotSharp]Godot.Vector3)
    IL_0109: callvirt instance void class [GodotSharp]Godot.MeshInstance3D::set_Mesh([GodotSharp]Godot.Mesh)
    IL_010e: dup
    IL_010f: ldc.r4 2.4
    IL_0114: ldloc.s class V_4
    IL_0116: conv.r4
    IL_0117: mul
    IL_0118: ldc.r4 1.1
    IL_011d: ldc.r4 0.6
    IL_0122: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0127: callvirt instance void class [GodotSharp]Godot.Node3D::set_Position(valuetype [GodotSharp]Godot.Vector3)
    IL_012c: stloc.s class V_5
    IL_012e: ldloc.s class V_5
    IL_0130: ldc.i4.0
    IL_0131: newobj instance void class [GodotSharp]Godot.StandardMaterial3D::.ctor()
    IL_0136: dup
    IL_0137: ldsfld valuetype [GodotSharp]Godot.Color Main::AshStone
    IL_013c: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_AlbedoColor(valuetype [GodotSharp]Godot.Color)
    IL_0141: dup
    IL_0142: ldc.r4 0.8
    IL_0147: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_Roughness(single)
    IL_014c: callvirt instance void class [GodotSharp]Godot.MeshInstance3D::SetSurfaceOverrideMaterial(int32, [GodotSharp]Godot.Material)
    IL_0151: ldloc.0
    IL_0152: ldloc.s class V_5
    IL_0154: ldc.i4.0
    IL_0155: ldc.i4.0
    IL_0156: conv.i8
    IL_0157: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_015c: ldloc.s class V_4
    IL_015e: ldc.i4.2
    IL_015f: add
    IL_0160: stloc.s class V_4
    IL_0162: ldloc.s class V_4
    IL_0164: ldc.i4.1
    IL_0165: ble     IL_00e4
    IL_016a: newobj instance void class [GodotSharp]Godot.MeshInstance3D::.ctor()
    IL_016f: dup
    IL_0170: newobj instance void class [GodotSharp]Godot.CylinderMesh::.ctor()
    IL_0175: dup
    IL_0176: ldc.r4 1.05
    IL_017b: callvirt instance void class [GodotSharp]Godot.CylinderMesh::set_TopRadius(single)
    IL_0180: dup
    IL_0181: ldc.r4 1.05
    IL_0186: callvirt instance void class [GodotSharp]Godot.CylinderMesh::set_BottomRadius(single)
    IL_018b: dup
    IL_018c: ldc.r4 0.18
    IL_0191: callvirt instance void class [GodotSharp]Godot.CylinderMesh::set_Height(single)
    IL_0196: callvirt instance void class [GodotSharp]Godot.MeshInstance3D::set_Mesh([GodotSharp]Godot.Mesh)
    IL_019b: dup
    IL_019c: ldc.r4 0
    IL_01a1: ldc.r4 0.9
    IL_01a6: ldc.r4 0.62
    IL_01ab: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_01b0: callvirt instance void class [GodotSharp]Godot.Node3D::set_Position(valuetype [GodotSharp]Godot.Vector3)
    IL_01b5: dup
    IL_01b6: ldc.r4 90
    IL_01bb: ldc.r4 0
    IL_01c0: ldc.r4 0
    IL_01c5: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_01ca: callvirt instance void class [GodotSharp]Godot.Node3D::set_RotationDegrees(valuetype [GodotSharp]Godot.Vector3)
    IL_01cf: stloc.2
    IL_01d0: ldloc.2
    IL_01d1: ldc.i4.0
    IL_01d2: newobj instance void class [GodotSharp]Godot.StandardMaterial3D::.ctor()
    IL_01d7: dup
    IL_01d8: ldsfld valuetype [GodotSharp]Godot.Color Main::OldGold
    IL_01dd: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_AlbedoColor(valuetype [GodotSharp]Godot.Color)
    IL_01e2: dup
    IL_01e3: ldc.r4 0.85
    IL_01e8: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_Metallic(single)
    IL_01ed: dup
    IL_01ee: ldc.r4 0.3
    IL_01f3: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_Roughness(single)
    IL_01f8: dup
    IL_01f9: ldc.i4.1
    IL_01fa: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_EmissionEnabled(bool)
    IL_01ff: dup
    IL_0200: ldsfld valuetype [GodotSharp]Godot.Color Main::OldGold
    IL_0205: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_Emission(valuetype [GodotSharp]Godot.Color)
    IL_020a: dup
    IL_020b: ldc.r4 0.6
    IL_0210: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_EmissionEnergyMultiplier(single)
    IL_0215: callvirt instance void class [GodotSharp]Godot.MeshInstance3D::SetSurfaceOverrideMaterial(int32, [GodotSharp]Godot.Material)
    IL_021a: ldloc.0
    IL_021b: ldloc.2
    IL_021c: ldc.i4.0
    IL_021d: ldc.i4.0
    IL_021e: conv.i8
    IL_021f: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0224: newobj instance void class [GodotSharp]Godot.MeshInstance3D::.ctor()
    IL_0229: dup
    IL_022a: newobj instance void class [GodotSharp]Godot.BoxMesh::.ctor()
    IL_022f: dup
    IL_0230: ldc.r4 3.4
    IL_0235: ldc.r4 0.14
    IL_023a: ldc.r4 0.1
    IL_023f: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0244: callvirt instance void class [GodotSharp]Godot.BoxMesh::set_Size(valuetype [GodotSharp]Godot.Vector3)
    IL_0249: callvirt instance void class [GodotSharp]Godot.MeshInstance3D::set_Mesh([GodotSharp]Godot.Mesh)
    IL_024e: dup
    IL_024f: ldc.r4 0
    IL_0254: ldc.r4 -0.55
    IL_0259: ldc.r4 0.66
    IL_025e: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0263: callvirt instance void class [GodotSharp]Godot.Node3D::set_Position(valuetype [GodotSharp]Godot.Vector3)
    IL_0268: stloc.3
    IL_0269: ldloc.3
    IL_026a: ldc.i4.0
    IL_026b: newobj instance void class [GodotSharp]Godot.StandardMaterial3D::.ctor()
    IL_0270: dup
    IL_0271: ldsfld valuetype [GodotSharp]Godot.Color Main::Ember
    IL_0276: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_AlbedoColor(valuetype [GodotSharp]Godot.Color)
    IL_027b: dup
    IL_027c: ldc.i4.1
    IL_027d: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_EmissionEnabled(bool)
    IL_0282: dup
    IL_0283: ldsfld valuetype [GodotSharp]Godot.Color Main::Ember
    IL_0288: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_Emission(valuetype [GodotSharp]Godot.Color)
    IL_028d: dup
    IL_028e: ldc.r4 1.6
    IL_0293: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_EmissionEnergyMultiplier(single)
    IL_0298: callvirt instance void class [GodotSharp]Godot.MeshInstance3D::SetSurfaceOverrideMaterial(int32, [GodotSharp]Godot.Material)
    IL_029d: ldloc.0
    IL_029e: ldloc.3
    IL_029f: ldc.i4.0
    IL_02a0: ldc.i4.0
    IL_02a1: conv.i8
    IL_02a2: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_02a7: ldarg.0
    IL_02a8: ldloc.0
    IL_02a9: ldc.i4.0
    IL_02aa: ldc.i4.0
    IL_02ab: conv.i8
    IL_02ac: call instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_02b1: ret
  } // End of method System.Void Main::BuildVault()
  .method private hidebysig instance default void BuildHud() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x5AE0
    // Code size 777 (0x309)
    .maxstack 6
    .locals init(class Hud V_0, class [GodotSharp]Godot.PanelContainer V_1, class [GodotSharp]Godot.VBoxContainer V_2, class [GodotSharp]Godot.Label V_3, class [GodotSharp]Godot.Label V_4, class [GodotSharp]Godot.PanelContainer V_5, class [GodotSharp]Godot.Label V_6)
    IL_0000: newobj instance void class Hud::.ctor()
    IL_0005: dup
    IL_0006: ldstr "HUD"
    IL_000b: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0010: callvirt instance void class [GodotSharp]Godot.Node::set_Name([GodotSharp]Godot.StringName)
    IL_0015: stloc.0
    IL_0016: newobj instance void class [GodotSharp]Godot.PanelContainer::.ctor()
    IL_001b: dup
    IL_001c: ldstr "Plate"
    IL_0021: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0026: callvirt instance void class [GodotSharp]Godot.Node::set_Name([GodotSharp]Godot.StringName)
    IL_002b: stloc.1
    IL_002c: ldloc.1
    IL_002d: ldc.i4.0
    IL_002e: conv.i8
    IL_002f: ldc.i4.0
    IL_0030: callvirt instance void class [GodotSharp]Godot.Control::SetAnchorsPreset(valuetype [GodotSharp]Godot.Control/LayoutPreset, bool)
    IL_0035: ldloc.1
    IL_0036: ldc.r4 20
    IL_003b: ldc.r4 18
    IL_0040: newobj instance void class valuetype [GodotSharp]Godot.Vector2::.ctor(single, single)
    IL_0045: callvirt instance void class [GodotSharp]Godot.Control::set_Position(valuetype [GodotSharp]Godot.Vector2)
    IL_004a: ldloc.1
    IL_004b: ldstr "panel"
    IL_0050: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0055: ldarg.0
    IL_0056: call instance [GodotSharp]Godot.StyleBoxFlat class Main::PlateBox()
    IL_005b: callvirt instance void class [GodotSharp]Godot.Control::AddThemeStyleboxOverride([GodotSharp]Godot.StringName, [GodotSharp]Godot.StyleBox)
    IL_0060: newobj instance void class [GodotSharp]Godot.VBoxContainer::.ctor()
    IL_0065: dup
    IL_0066: ldstr "Readout"
    IL_006b: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0070: callvirt instance void class [GodotSharp]Godot.Node::set_Name([GodotSharp]Godot.StringName)
    IL_0075: stloc.2
    IL_0076: ldloc.2
    IL_0077: ldstr "separation"
    IL_007c: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0081: ldc.i4.3
    IL_0082: callvirt instance void class [GodotSharp]Godot.Control::AddThemeConstantOverride([GodotSharp]Godot.StringName, int32)
    IL_0087: newobj instance void class [GodotSharp]Godot.Label::.ctor()
    IL_008c: dup
    IL_008d: ldstr "? THE REGISTRY ?"
    IL_0092: callvirt instance void class [GodotSharp]Godot.Label::set_Text(string)
    IL_0097: stloc.3
    IL_0098: ldloc.3
    IL_0099: ldstr "font_color"
    IL_009e: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_00a3: ldc.r4 0.85
    IL_00a8: ldc.r4 0.68
    IL_00ad: ldc.r4 0.32
    IL_00b2: ldc.r4 1
    IL_00b7: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_00bc: callvirt instance void class [GodotSharp]Godot.Control::AddThemeColorOverride([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Color)
    IL_00c1: ldloc.3
    IL_00c2: ldstr "font_size"
    IL_00c7: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_00cc: ldc.i4.s 15
    IL_00ce: callvirt instance void class [GodotSharp]Godot.Control::AddThemeFontSizeOverride([GodotSharp]Godot.StringName, int32)
    IL_00d3: ldloc.2
    IL_00d4: ldloc.3
    IL_00d5: ldc.i4.0
    IL_00d6: ldc.i4.0
    IL_00d7: conv.i8
    IL_00d8: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_00dd: ldloc.2
    IL_00de: ldarg.0
    IL_00df: ldstr "Mark"
    IL_00e4: ldstr "Carried Mark : 0x0000000000000000"
    IL_00e9: call instance [GodotSharp]Godot.Label class Main::MonoLabel(string, string)
    IL_00ee: ldc.i4.0
    IL_00ef: ldc.i4.0
    IL_00f0: conv.i8
    IL_00f1: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_00f6: ldloc.2
    IL_00f7: ldarg.0
    IL_00f8: ldstr "Seal"
    IL_00fd: ldstr "World Seal   : 0x0000000000000000"
    IL_0102: call instance [GodotSharp]Godot.Label class Main::MonoLabel(string, string)
    IL_0107: ldc.i4.0
    IL_0108: ldc.i4.0
    IL_0109: conv.i8
    IL_010a: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_010f: ldloc.2
    IL_0110: ldarg.0
    IL_0111: ldstr "Status"
    IL_0116: ldstr "The vow-stones are dark."
    IL_011b: call instance [GodotSharp]Godot.Label class Main::MonoLabel(string, string)
    IL_0120: ldc.i4.0
    IL_0121: ldc.i4.0
    IL_0122: conv.i8
    IL_0123: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0128: ldloc.1
    IL_0129: ldloc.2
    IL_012a: ldc.i4.0
    IL_012b: ldc.i4.0
    IL_012c: conv.i8
    IL_012d: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0132: ldloc.0
    IL_0133: ldloc.1
    IL_0134: ldc.i4.0
    IL_0135: ldc.i4.0
    IL_0136: conv.i8
    IL_0137: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_013c: newobj instance void class [GodotSharp]Godot.Label::.ctor()
    IL_0141: dup
    IL_0142: ldstr "Hint"
    IL_0147: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_014c: callvirt instance void class [GodotSharp]Godot.Node::set_Name([GodotSharp]Godot.StringName)
    IL_0151: dup
    IL_0152: ldstr "The stones answer only to the true seal. No mark you carry will bridge the rift."
    IL_0157: callvirt instance void class [GodotSharp]Godot.Label::set_Text(string)
    IL_015c: dup
    IL_015d: ldc.i4.1
    IL_015e: conv.i8
    IL_015f: callvirt instance void class [GodotSharp]Godot.Label::set_HorizontalAlignment(valuetype [GodotSharp]Godot.HorizontalAlignment)
    IL_0164: stloc.s class V_4
    IL_0166: ldloc.s class V_4
    IL_0168: ldc.i4.5
    IL_0169: conv.i8
    IL_016a: ldc.i4.0
    IL_016b: callvirt instance void class [GodotSharp]Godot.Control::SetAnchorsPreset(valuetype [GodotSharp]Godot.Control/LayoutPreset, bool)
    IL_0170: ldloc.s class V_4
    IL_0172: ldc.r4 -320
    IL_0177: ldc.r4 22
    IL_017c: newobj instance void class valuetype [GodotSharp]Godot.Vector2::.ctor(single, single)
    IL_0181: callvirt instance void class [GodotSharp]Godot.Control::set_Position(valuetype [GodotSharp]Godot.Vector2)
    IL_0186: ldloc.s class V_4
    IL_0188: ldc.r4 640
    IL_018d: ldc.r4 0
    IL_0192: newobj instance void class valuetype [GodotSharp]Godot.Vector2::.ctor(single, single)
    IL_0197: callvirt instance void class [GodotSharp]Godot.Control::set_CustomMinimumSize(valuetype [GodotSharp]Godot.Vector2)
    IL_019c: ldloc.s class V_4
    IL_019e: ldstr "font_color"
    IL_01a3: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_01a8: ldc.r4 0.78
    IL_01ad: ldc.r4 0.7
    IL_01b2: ldc.r4 0.56
    IL_01b7: ldc.r4 1
    IL_01bc: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_01c1: callvirt instance void class [GodotSharp]Godot.Control::AddThemeColorOverride([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Color)
    IL_01c6: ldloc.s class V_4
    IL_01c8: ldstr "font_outline_color"
    IL_01cd: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_01d2: ldc.r4 0
    IL_01d7: ldc.r4 0
    IL_01dc: ldc.r4 0
    IL_01e1: ldc.r4 1
    IL_01e6: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_01eb: callvirt instance void class [GodotSharp]Godot.Control::AddThemeColorOverride([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Color)
    IL_01f0: ldloc.s class V_4
    IL_01f2: ldstr "outline_size"
    IL_01f7: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_01fc: ldc.i4.5
    IL_01fd: callvirt instance void class [GodotSharp]Godot.Control::AddThemeConstantOverride([GodotSharp]Godot.StringName, int32)
    IL_0202: ldloc.0
    IL_0203: ldloc.s class V_4
    IL_0205: ldc.i4.0
    IL_0206: ldc.i4.0
    IL_0207: conv.i8
    IL_0208: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_020d: newobj instance void class [GodotSharp]Godot.PanelContainer::.ctor()
    IL_0212: dup
    IL_0213: ldstr "RecordPanel"
    IL_0218: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_021d: callvirt instance void class [GodotSharp]Godot.Node::set_Name([GodotSharp]Godot.StringName)
    IL_0222: dup
    IL_0223: ldc.i4.0
    IL_0224: callvirt instance void class [GodotSharp]Godot.CanvasItem::set_Visible(bool)
    IL_0229: stloc.s class V_5
    IL_022b: ldloc.s class V_5
    IL_022d: ldc.i4.8
    IL_022e: conv.i8
    IL_022f: ldc.i4.0
    IL_0230: callvirt instance void class [GodotSharp]Godot.Control::SetAnchorsPreset(valuetype [GodotSharp]Godot.Control/LayoutPreset, bool)
    IL_0235: ldloc.s class V_5
    IL_0237: ldc.r4 -260
    IL_023c: ldc.r4 -120
    IL_0241: newobj instance void class valuetype [GodotSharp]Godot.Vector2::.ctor(single, single)
    IL_0246: callvirt instance void class [GodotSharp]Godot.Control::set_Position(valuetype [GodotSharp]Godot.Vector2)
    IL_024b: ldloc.s class V_5
    IL_024d: ldc.r4 520
    IL_0252: ldc.r4 200
    IL_0257: newobj instance void class valuetype [GodotSharp]Godot.Vector2::.ctor(single, single)
    IL_025c: callvirt instance void class [GodotSharp]Godot.Control::set_CustomMinimumSize(valuetype [GodotSharp]Godot.Vector2)
    IL_0261: ldloc.s class V_5
    IL_0263: ldstr "panel"
    IL_0268: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_026d: ldarg.0
    IL_026e: call instance [GodotSharp]Godot.StyleBoxFlat class Main::FrameBox()
    IL_0273: callvirt instance void class [GodotSharp]Godot.Control::AddThemeStyleboxOverride([GodotSharp]Godot.StringName, [GodotSharp]Godot.StyleBox)
    IL_0278: newobj instance void class [GodotSharp]Godot.Label::.ctor()
    IL_027d: dup
    IL_027e: ldstr "Record"
    IL_0283: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0288: callvirt instance void class [GodotSharp]Godot.Node::set_Name([GodotSharp]Godot.StringName)
    IL_028d: dup
    IL_028e: ldstr "THE REGISTRY"
    IL_0293: callvirt instance void class [GodotSharp]Godot.Label::set_Text(string)
    IL_0298: dup
    IL_0299: ldc.i4.1
    IL_029a: conv.i8
    IL_029b: callvirt instance void class [GodotSharp]Godot.Label::set_HorizontalAlignment(valuetype [GodotSharp]Godot.HorizontalAlignment)
    IL_02a0: dup
    IL_02a1: ldc.i4.3
    IL_02a2: conv.i8
    IL_02a3: callvirt instance void class [GodotSharp]Godot.Label::set_AutowrapMode(valuetype [GodotSharp]Godot.TextServer/AutowrapMode)
    IL_02a8: stloc.s class V_6
    IL_02aa: ldloc.s class V_6
    IL_02ac: ldstr "font_color"
    IL_02b1: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_02b6: ldc.r4 0.95
    IL_02bb: ldc.r4 0.82
    IL_02c0: ldc.r4 0.45
    IL_02c5: ldc.r4 1
    IL_02ca: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_02cf: callvirt instance void class [GodotSharp]Godot.Control::AddThemeColorOverride([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Color)
    IL_02d4: ldloc.s class V_6
    IL_02d6: ldstr "font_size"
    IL_02db: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_02e0: ldc.i4.s 20
    IL_02e2: callvirt instance void class [GodotSharp]Godot.Control::AddThemeFontSizeOverride([GodotSharp]Godot.StringName, int32)
    IL_02e7: ldloc.s class V_5
    IL_02e9: ldloc.s class V_6
    IL_02eb: ldc.i4.0
    IL_02ec: ldc.i4.0
    IL_02ed: conv.i8
    IL_02ee: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_02f3: ldloc.0
    IL_02f4: ldloc.s class V_5
    IL_02f6: ldc.i4.0
    IL_02f7: ldc.i4.0
    IL_02f8: conv.i8
    IL_02f9: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_02fe: ldarg.0
    IL_02ff: ldloc.0
    IL_0300: ldc.i4.0
    IL_0301: ldc.i4.0
    IL_0302: conv.i8
    IL_0303: call instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0308: ret
  } // End of method System.Void Main::BuildHud()
  .method private hidebysig instance default [GodotSharp]Godot.Label MonoLabel(string name, string text) cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x5DF8
    // Code size 124 (0x7C)
    .maxstack 7
    .locals init()
    IL_0000: newobj instance void class [GodotSharp]Godot.Label::.ctor()
    IL_0005: dup
    IL_0006: ldarg.1
    IL_0007: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_000c: callvirt instance void class [GodotSharp]Godot.Node::set_Name([GodotSharp]Godot.StringName)
    IL_0011: dup
    IL_0012: ldarg.2
    IL_0013: callvirt instance void class [GodotSharp]Godot.Label::set_Text(string)
    IL_0018: dup
    IL_0019: ldstr "font_color"
    IL_001e: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0023: ldc.r4 0.9
    IL_0028: ldc.r4 0.86
    IL_002d: ldc.r4 0.74
    IL_0032: ldc.r4 1
    IL_0037: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_003c: callvirt instance void class [GodotSharp]Godot.Control::AddThemeColorOverride([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Color)
    IL_0041: dup
    IL_0042: ldstr "font_outline_color"
    IL_0047: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_004c: ldc.r4 0
    IL_0051: ldc.r4 0
    IL_0056: ldc.r4 0
    IL_005b: ldc.r4 1
    IL_0060: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_0065: callvirt instance void class [GodotSharp]Godot.Control::AddThemeColorOverride([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Color)
    IL_006a: dup
    IL_006b: ldstr "outline_size"
    IL_0070: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0075: ldc.i4.3
    IL_0076: callvirt instance void class [GodotSharp]Godot.Control::AddThemeConstantOverride([GodotSharp]Godot.StringName, int32)
    IL_007b: ret
  } // End of method Godot.Label Main::MonoLabel(System.String,System.String)
  .method private hidebysig instance default [GodotSharp]Godot.StyleBoxFlat PlateBox() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x5E80
    // Code size 126 (0x7E)
    .maxstack 6
    .locals init()
    IL_0000: newobj instance void class [GodotSharp]Godot.StyleBoxFlat::.ctor()
    IL_0005: dup
    IL_0006: ldc.r4 0.1
    IL_000b: ldc.r4 0.08
    IL_0010: ldc.r4 0.06
    IL_0015: ldc.r4 0.85
    IL_001a: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_001f: callvirt instance void class [GodotSharp]Godot.StyleBoxFlat::set_BgColor(valuetype [GodotSharp]Godot.Color)
    IL_0024: dup
    IL_0025: ldc.r4 0.55
    IL_002a: ldc.r4 0.42
    IL_002f: ldc.r4 0.2
    IL_0034: ldc.r4 1
    IL_0039: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_003e: callvirt instance void class [GodotSharp]Godot.StyleBoxFlat::set_BorderColor(valuetype [GodotSharp]Godot.Color)
    IL_0043: dup
    IL_0044: ldc.r4 18
    IL_0049: callvirt instance void class [GodotSharp]Godot.StyleBox::set_ContentMarginLeft(single)
    IL_004e: dup
    IL_004f: ldc.r4 18
    IL_0054: callvirt instance void class [GodotSharp]Godot.StyleBox::set_ContentMarginRight(single)
    IL_0059: dup
    IL_005a: ldc.r4 12
    IL_005f: callvirt instance void class [GodotSharp]Godot.StyleBox::set_ContentMarginTop(single)
    IL_0064: dup
    IL_0065: ldc.r4 12
    IL_006a: callvirt instance void class [GodotSharp]Godot.StyleBox::set_ContentMarginBottom(single)
    IL_006f: dup
    IL_0070: ldc.i4.2
    IL_0071: callvirt instance void class [GodotSharp]Godot.StyleBoxFlat::SetBorderWidthAll(int32)
    IL_0076: dup
    IL_0077: ldc.i4.4
    IL_0078: callvirt instance void class [GodotSharp]Godot.StyleBoxFlat::SetCornerRadiusAll(int32)
    IL_007d: ret
  } // End of method Godot.StyleBoxFlat Main::PlateBox()
  .method private hidebysig instance default [GodotSharp]Godot.StyleBoxFlat FrameBox() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x5F0C
    // Code size 126 (0x7E)
    .maxstack 6
    .locals init()
    IL_0000: newobj instance void class [GodotSharp]Godot.StyleBoxFlat::.ctor()
    IL_0005: dup
    IL_0006: ldc.r4 0.06
    IL_000b: ldc.r4 0.045
    IL_0010: ldc.r4 0.03
    IL_0015: ldc.r4 0.95
    IL_001a: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_001f: callvirt instance void class [GodotSharp]Godot.StyleBoxFlat::set_BgColor(valuetype [GodotSharp]Godot.Color)
    IL_0024: dup
    IL_0025: ldc.r4 0.82
    IL_002a: ldc.r4 0.65
    IL_002f: ldc.r4 0.3
    IL_0034: ldc.r4 1
    IL_0039: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_003e: callvirt instance void class [GodotSharp]Godot.StyleBoxFlat::set_BorderColor(valuetype [GodotSharp]Godot.Color)
    IL_0043: dup
    IL_0044: ldc.r4 26
    IL_0049: callvirt instance void class [GodotSharp]Godot.StyleBox::set_ContentMarginLeft(single)
    IL_004e: dup
    IL_004f: ldc.r4 26
    IL_0054: callvirt instance void class [GodotSharp]Godot.StyleBox::set_ContentMarginRight(single)
    IL_0059: dup
    IL_005a: ldc.r4 22
    IL_005f: callvirt instance void class [GodotSharp]Godot.StyleBox::set_ContentMarginTop(single)
    IL_0064: dup
    IL_0065: ldc.r4 22
    IL_006a: callvirt instance void class [GodotSharp]Godot.StyleBox::set_ContentMarginBottom(single)
    IL_006f: dup
    IL_0070: ldc.i4.3
    IL_0071: callvirt instance void class [GodotSharp]Godot.StyleBoxFlat::SetBorderWidthAll(int32)
    IL_0076: dup
    IL_0077: ldc.i4.3
    IL_0078: callvirt instance void class [GodotSharp]Godot.StyleBoxFlat::SetCornerRadiusAll(int32)
    IL_007d: ret
  } // End of method Godot.StyleBoxFlat Main::FrameBox()
  .method private hidebysig instance default void BuildJoystick() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x5F98
    // Code size 756 (0x2F4)
    .maxstack 8
    .locals init(class [GodotSharp]Godot.CanvasLayer V_0, class VirtualJoystick V_1, class [GodotSharp]Godot.Panel V_2, class [GodotSharp]Godot.Panel V_3, class JumpButton V_4, class [GodotSharp]Godot.Panel V_5, class [GodotSharp]Godot.Label V_6)
    IL_0000: newobj instance void class [GodotSharp]Godot.CanvasLayer::.ctor()
    IL_0005: dup
    IL_0006: ldstr "Touch"
    IL_000b: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0010: callvirt instance void class [GodotSharp]Godot.Node::set_Name([GodotSharp]Godot.StringName)
    IL_0015: stloc.0
    IL_0016: newobj instance void class VirtualJoystick::.ctor()
    IL_001b: dup
    IL_001c: ldstr "Joystick"
    IL_0021: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0026: callvirt instance void class [GodotSharp]Godot.Node::set_Name([GodotSharp]Godot.StringName)
    IL_002b: stloc.1
    IL_002c: ldloc.1
    IL_002d: ldc.i4.s 15
    IL_002f: conv.i8
    IL_0030: ldc.i4.0
    IL_0031: callvirt instance void class [GodotSharp]Godot.Control::SetAnchorsPreset(valuetype [GodotSharp]Godot.Control/LayoutPreset, bool)
    IL_0036: ldloc.1
    IL_0037: ldc.i4.2
    IL_0038: conv.i8
    IL_0039: callvirt instance void class [GodotSharp]Godot.Control::set_MouseFilter(valuetype [GodotSharp]Godot.Control/MouseFilterEnum)
    IL_003e: newobj instance void class [GodotSharp]Godot.Panel::.ctor()
    IL_0043: dup
    IL_0044: ldstr "Base"
    IL_0049: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_004e: callvirt instance void class [GodotSharp]Godot.Node::set_Name([GodotSharp]Godot.StringName)
    IL_0053: dup
    IL_0054: ldc.r4 220
    IL_0059: ldc.r4 220
    IL_005e: newobj instance void class valuetype [GodotSharp]Godot.Vector2::.ctor(single, single)
    IL_0063: callvirt instance void class [GodotSharp]Godot.Control::set_Size(valuetype [GodotSharp]Godot.Vector2)
    IL_0068: stloc.2
    IL_0069: ldloc.2
    IL_006a: ldc.i4.2
    IL_006b: conv.i8
    IL_006c: ldc.i4.0
    IL_006d: callvirt instance void class [GodotSharp]Godot.Control::SetAnchorsPreset(valuetype [GodotSharp]Godot.Control/LayoutPreset, bool)
    IL_0072: ldloc.2
    IL_0073: ldc.r4 70
    IL_0078: ldc.r4 -290
    IL_007d: newobj instance void class valuetype [GodotSharp]Godot.Vector2::.ctor(single, single)
    IL_0082: callvirt instance void class [GodotSharp]Godot.Control::set_Position(valuetype [GodotSharp]Godot.Vector2)
    IL_0087: ldloc.2
    IL_0088: ldc.i4.2
    IL_0089: conv.i8
    IL_008a: callvirt instance void class [GodotSharp]Godot.Control::set_MouseFilter(valuetype [GodotSharp]Godot.Control/MouseFilterEnum)
    IL_008f: ldloc.2
    IL_0090: ldstr "panel"
    IL_0095: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_009a: ldarg.0
    IL_009b: ldc.r4 0.3
    IL_00a0: ldc.r4 0.24
    IL_00a5: ldc.r4 0.17
    IL_00aa: ldc.r4 0.55
    IL_00af: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_00b4: ldc.r4 0.6
    IL_00b9: ldc.r4 0.46
    IL_00be: ldc.r4 0.22
    IL_00c3: ldc.r4 1
    IL_00c8: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_00cd: ldc.i4.s 110
    IL_00cf: call instance [GodotSharp]Godot.StyleBoxFlat class Main::RingBox(valuetype [GodotSharp]Godot.Color, valuetype [GodotSharp]Godot.Color, int32)
    IL_00d4: callvirt instance void class [GodotSharp]Godot.Control::AddThemeStyleboxOverride([GodotSharp]Godot.StringName, [GodotSharp]Godot.StyleBox)
    IL_00d9: newobj instance void class [GodotSharp]Godot.Panel::.ctor()
    IL_00de: dup
    IL_00df: ldstr "Knob"
    IL_00e4: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_00e9: callvirt instance void class [GodotSharp]Godot.Node::set_Name([GodotSharp]Godot.StringName)
    IL_00ee: dup
    IL_00ef: ldc.r4 96
    IL_00f4: ldc.r4 96
    IL_00f9: newobj instance void class valuetype [GodotSharp]Godot.Vector2::.ctor(single, single)
    IL_00fe: callvirt instance void class [GodotSharp]Godot.Control::set_Size(valuetype [GodotSharp]Godot.Vector2)
    IL_0103: dup
    IL_0104: ldc.r4 62
    IL_0109: ldc.r4 62
    IL_010e: newobj instance void class valuetype [GodotSharp]Godot.Vector2::.ctor(single, single)
    IL_0113: callvirt instance void class [GodotSharp]Godot.Control::set_Position(valuetype [GodotSharp]Godot.Vector2)
    IL_0118: stloc.3
    IL_0119: ldloc.3
    IL_011a: ldc.i4.2
    IL_011b: conv.i8
    IL_011c: callvirt instance void class [GodotSharp]Godot.Control::set_MouseFilter(valuetype [GodotSharp]Godot.Control/MouseFilterEnum)
    IL_0121: ldloc.3
    IL_0122: ldstr "panel"
    IL_0127: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_012c: ldarg.0
    IL_012d: ldc.r4 0.8
    IL_0132: ldc.r4 0.64
    IL_0137: ldc.r4 0.3
    IL_013c: ldc.r4 0.75
    IL_0141: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_0146: ldc.r4 0.95
    IL_014b: ldc.r4 0.82
    IL_0150: ldc.r4 0.5
    IL_0155: ldc.r4 1
    IL_015a: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_015f: ldc.i4.s 48
    IL_0161: call instance [GodotSharp]Godot.StyleBoxFlat class Main::RingBox(valuetype [GodotSharp]Godot.Color, valuetype [GodotSharp]Godot.Color, int32)
    IL_0166: callvirt instance void class [GodotSharp]Godot.Control::AddThemeStyleboxOverride([GodotSharp]Godot.StringName, [GodotSharp]Godot.StyleBox)
    IL_016b: ldloc.2
    IL_016c: ldloc.3
    IL_016d: ldc.i4.0
    IL_016e: ldc.i4.0
    IL_016f: conv.i8
    IL_0170: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0175: ldloc.1
    IL_0176: ldloc.2
    IL_0177: ldc.i4.0
    IL_0178: ldc.i4.0
    IL_0179: conv.i8
    IL_017a: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_017f: ldloc.0
    IL_0180: ldloc.1
    IL_0181: ldc.i4.0
    IL_0182: ldc.i4.0
    IL_0183: conv.i8
    IL_0184: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0189: newobj instance void class JumpButton::.ctor()
    IL_018e: dup
    IL_018f: ldstr "Jump"
    IL_0194: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0199: callvirt instance void class [GodotSharp]Godot.Node::set_Name([GodotSharp]Godot.StringName)
    IL_019e: stloc.s class V_4
    IL_01a0: ldloc.s class V_4
    IL_01a2: ldc.i4.s 15
    IL_01a4: conv.i8
    IL_01a5: ldc.i4.0
    IL_01a6: callvirt instance void class [GodotSharp]Godot.Control::SetAnchorsPreset(valuetype [GodotSharp]Godot.Control/LayoutPreset, bool)
    IL_01ab: ldloc.s class V_4
    IL_01ad: ldc.i4.2
    IL_01ae: conv.i8
    IL_01af: callvirt instance void class [GodotSharp]Godot.Control::set_MouseFilter(valuetype [GodotSharp]Godot.Control/MouseFilterEnum)
    IL_01b4: newobj instance void class [GodotSharp]Godot.Panel::.ctor()
    IL_01b9: dup
    IL_01ba: ldstr "Base"
    IL_01bf: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_01c4: callvirt instance void class [GodotSharp]Godot.Node::set_Name([GodotSharp]Godot.StringName)
    IL_01c9: dup
    IL_01ca: ldc.r4 170
    IL_01cf: ldc.r4 170
    IL_01d4: newobj instance void class valuetype [GodotSharp]Godot.Vector2::.ctor(single, single)
    IL_01d9: callvirt instance void class [GodotSharp]Godot.Control::set_Size(valuetype [GodotSharp]Godot.Vector2)
    IL_01de: stloc.s class V_5
    IL_01e0: ldloc.s class V_5
    IL_01e2: ldc.i4.3
    IL_01e3: conv.i8
    IL_01e4: ldc.i4.0
    IL_01e5: callvirt instance void class [GodotSharp]Godot.Control::SetAnchorsPreset(valuetype [GodotSharp]Godot.Control/LayoutPreset, bool)
    IL_01ea: ldloc.s class V_5
    IL_01ec: ldc.r4 -240
    IL_01f1: ldc.r4 -250
    IL_01f6: newobj instance void class valuetype [GodotSharp]Godot.Vector2::.ctor(single, single)
    IL_01fb: callvirt instance void class [GodotSharp]Godot.Control::set_Position(valuetype [GodotSharp]Godot.Vector2)
    IL_0200: ldloc.s class V_5
    IL_0202: ldc.i4.2
    IL_0203: conv.i8
    IL_0204: callvirt instance void class [GodotSharp]Godot.Control::set_MouseFilter(valuetype [GodotSharp]Godot.Control/MouseFilterEnum)
    IL_0209: ldloc.s class V_5
    IL_020b: ldstr "panel"
    IL_0210: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0215: ldarg.0
    IL_0216: ldc.r4 0.55
    IL_021b: ldc.r4 0.36
    IL_0220: ldc.r4 0.14
    IL_0225: ldc.r4 0.55
    IL_022a: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_022f: ldc.r4 0.9
    IL_0234: ldc.r4 0.72
    IL_0239: ldc.r4 0.34
    IL_023e: ldc.r4 1
    IL_0243: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_0248: ldc.i4.s 85
    IL_024a: call instance [GodotSharp]Godot.StyleBoxFlat class Main::RingBox(valuetype [GodotSharp]Godot.Color, valuetype [GodotSharp]Godot.Color, int32)
    IL_024f: callvirt instance void class [GodotSharp]Godot.Control::AddThemeStyleboxOverride([GodotSharp]Godot.StringName, [GodotSharp]Godot.StyleBox)
    IL_0254: newobj instance void class [GodotSharp]Godot.Label::.ctor()
    IL_0259: dup
    IL_025a: ldstr "JUMP"
    IL_025f: callvirt instance void class [GodotSharp]Godot.Label::set_Text(string)
    IL_0264: dup
    IL_0265: ldc.i4.1
    IL_0266: conv.i8
    IL_0267: callvirt instance void class [GodotSharp]Godot.Label::set_HorizontalAlignment(valuetype [GodotSharp]Godot.HorizontalAlignment)
    IL_026c: dup
    IL_026d: ldc.i4.1
    IL_026e: conv.i8
    IL_026f: callvirt instance void class [GodotSharp]Godot.Label::set_VerticalAlignment(valuetype [GodotSharp]Godot.VerticalAlignment)
    IL_0274: dup
    IL_0275: ldc.i4.2
    IL_0276: conv.i8
    IL_0277: callvirt instance void class [GodotSharp]Godot.Control::set_MouseFilter(valuetype [GodotSharp]Godot.Control/MouseFilterEnum)
    IL_027c: stloc.s class V_6
    IL_027e: ldloc.s class V_6
    IL_0280: ldc.i4.s 15
    IL_0282: conv.i8
    IL_0283: ldc.i4.0
    IL_0284: callvirt instance void class [GodotSharp]Godot.Control::SetAnchorsPreset(valuetype [GodotSharp]Godot.Control/LayoutPreset, bool)
    IL_0289: ldloc.s class V_6
    IL_028b: ldstr "font_color"
    IL_0290: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0295: ldc.r4 0.95
    IL_029a: ldc.r4 0.9
    IL_029f: ldc.r4 0.7
    IL_02a4: ldc.r4 1
    IL_02a9: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_02ae: callvirt instance void class [GodotSharp]Godot.Control::AddThemeColorOverride([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Color)
    IL_02b3: ldloc.s class V_6
    IL_02b5: ldstr "font_size"
    IL_02ba: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_02bf: ldc.i4.s 26
    IL_02c1: callvirt instance void class [GodotSharp]Godot.Control::AddThemeFontSizeOverride([GodotSharp]Godot.StringName, int32)
    IL_02c6: ldloc.s class V_5
    IL_02c8: ldloc.s class V_6
    IL_02ca: ldc.i4.0
    IL_02cb: ldc.i4.0
    IL_02cc: conv.i8
    IL_02cd: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_02d2: ldloc.s class V_4
    IL_02d4: ldloc.s class V_5
    IL_02d6: ldc.i4.0
    IL_02d7: ldc.i4.0
    IL_02d8: conv.i8
    IL_02d9: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_02de: ldloc.0
    IL_02df: ldloc.s class V_4
    IL_02e1: ldc.i4.0
    IL_02e2: ldc.i4.0
    IL_02e3: conv.i8
    IL_02e4: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_02e9: ldarg.0
    IL_02ea: ldloc.0
    IL_02eb: ldc.i4.0
    IL_02ec: ldc.i4.0
    IL_02ed: conv.i8
    IL_02ee: call instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_02f3: ret
  } // End of method System.Void Main::BuildJoystick()
  .method private hidebysig instance default void BuildIntro() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x6298
    // Code size 882 (0x372)
    .maxstack 6
    .locals init(bool V_0, bool V_1, class IntroOverlay V_2, class [GodotSharp]Godot.ColorRect V_3, class [GodotSharp]Godot.PanelContainer V_4, class [GodotSharp]Godot.VBoxContainer V_5, class [GodotSharp]Godot.Label V_6, class [GodotSharp]Godot.Label V_7, class [GodotSharp]Godot.Label V_8, class [GodotSharp]Godot.Label V_9, class [GodotSharp]Godot.Label V_10, string[] V_11, int32 V_12)
    IL_0000: ldc.i4.0
    IL_0001: stloc.0
    IL_0002: ldc.i4.0
    IL_0003: stloc.1
    IL_0004: call string[] class [GodotSharp]Godot.OS::GetCmdlineUserArgs()
    IL_0009: stloc.s class V_11
    IL_000b: ldc.i4.0
    IL_000c: stloc.s class V_12
    IL_000e: br.s     IL_0038
    IL_0010: ldloc.s class V_11
    IL_0012: ldloc.s class V_12
    IL_0014: ldelem.ref
    IL_0015: dup
    IL_0016: ldstr "--shot="
    IL_001b: callvirt instance bool class string::StartsWith(string)
    IL_0020: brfalse.s     IL_0024
    IL_0022: ldc.i4.1
    IL_0023: stloc.0
    IL_0024: ldstr "--keepintro"
    IL_0029: call bool class string::op_Equality(string, string)
    IL_002e: brfalse.s     IL_0032
    IL_0030: ldc.i4.1
    IL_0031: stloc.1
    IL_0032: ldloc.s class V_12
    IL_0034: ldc.i4.1
    IL_0035: add
    IL_0036: stloc.s class V_12
    IL_0038: ldloc.s class V_12
    IL_003a: ldloc.s class V_11
    IL_003c: ldlen
    IL_003d: conv.i4
    IL_003e: blt.s     IL_0010
    IL_0040: ldloc.0
    IL_0041: brfalse.s     IL_0047
    IL_0043: ldloc.1
    IL_0044: brtrue.s     IL_0047
    IL_0046: ret
    IL_0047: newobj instance void class IntroOverlay::.ctor()
    IL_004c: dup
    IL_004d: ldstr "Intro"
    IL_0052: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0057: callvirt instance void class [GodotSharp]Godot.Node::set_Name([GodotSharp]Godot.StringName)
    IL_005c: stloc.2
    IL_005d: newobj instance void class [GodotSharp]Godot.ColorRect::.ctor()
    IL_0062: dup
    IL_0063: ldstr "Dim"
    IL_0068: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_006d: callvirt instance void class [GodotSharp]Godot.Node::set_Name([GodotSharp]Godot.StringName)
    IL_0072: dup
    IL_0073: ldc.r4 0.05
    IL_0078: ldc.r4 0.035
    IL_007d: ldc.r4 0.03
    IL_0082: ldc.r4 0.97
    IL_0087: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_008c: callvirt instance void class [GodotSharp]Godot.ColorRect::set_Color(valuetype [GodotSharp]Godot.Color)
    IL_0091: stloc.3
    IL_0092: ldloc.3
    IL_0093: ldc.i4.s 15
    IL_0095: conv.i8
    IL_0096: ldc.i4.0
    IL_0097: callvirt instance void class [GodotSharp]Godot.Control::SetAnchorsPreset(valuetype [GodotSharp]Godot.Control/LayoutPreset, bool)
    IL_009c: ldloc.3
    IL_009d: ldc.i4.2
    IL_009e: conv.i8
    IL_009f: callvirt instance void class [GodotSharp]Godot.Control::set_MouseFilter(valuetype [GodotSharp]Godot.Control/MouseFilterEnum)
    IL_00a4: newobj instance void class [GodotSharp]Godot.PanelContainer::.ctor()
    IL_00a9: stloc.s class V_4
    IL_00ab: ldloc.s class V_4
    IL_00ad: ldc.i4.8
    IL_00ae: conv.i8
    IL_00af: ldc.i4.0
    IL_00b0: callvirt instance void class [GodotSharp]Godot.Control::SetAnchorsPreset(valuetype [GodotSharp]Godot.Control/LayoutPreset, bool)
    IL_00b5: ldloc.s class V_4
    IL_00b7: ldc.r4 780
    IL_00bc: ldc.r4 0
    IL_00c1: newobj instance void class valuetype [GodotSharp]Godot.Vector2::.ctor(single, single)
    IL_00c6: callvirt instance void class [GodotSharp]Godot.Control::set_CustomMinimumSize(valuetype [GodotSharp]Godot.Vector2)
    IL_00cb: ldloc.s class V_4
    IL_00cd: ldc.r4 -390
    IL_00d2: ldc.r4 -240
    IL_00d7: newobj instance void class valuetype [GodotSharp]Godot.Vector2::.ctor(single, single)
    IL_00dc: callvirt instance void class [GodotSharp]Godot.Control::set_Position(valuetype [GodotSharp]Godot.Vector2)
    IL_00e1: ldloc.s class V_4
    IL_00e3: ldc.i4.2
    IL_00e4: conv.i8
    IL_00e5: callvirt instance void class [GodotSharp]Godot.Control::set_MouseFilter(valuetype [GodotSharp]Godot.Control/MouseFilterEnum)
    IL_00ea: ldloc.s class V_4
    IL_00ec: ldstr "panel"
    IL_00f1: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_00f6: ldarg.0
    IL_00f7: call instance [GodotSharp]Godot.StyleBoxFlat class Main::FrameBox()
    IL_00fc: callvirt instance void class [GodotSharp]Godot.Control::AddThemeStyleboxOverride([GodotSharp]Godot.StringName, [GodotSharp]Godot.StyleBox)
    IL_0101: newobj instance void class [GodotSharp]Godot.VBoxContainer::.ctor()
    IL_0106: stloc.s class V_5
    IL_0108: ldloc.s class V_5
    IL_010a: ldstr "separation"
    IL_010f: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0114: ldc.i4.s 14
    IL_0116: callvirt instance void class [GodotSharp]Godot.Control::AddThemeConstantOverride([GodotSharp]Godot.StringName, int32)
    IL_011b: ldloc.s class V_5
    IL_011d: ldc.i4.2
    IL_011e: conv.i8
    IL_011f: callvirt instance void class [GodotSharp]Godot.Control::set_MouseFilter(valuetype [GodotSharp]Godot.Control/MouseFilterEnum)
    IL_0124: newobj instance void class [GodotSharp]Godot.Label::.ctor()
    IL_0129: dup
    IL_012a: ldstr "BENEATH CROWNSPIRE  ?  the Signet is shattered"
    IL_012f: callvirt instance void class [GodotSharp]Godot.Label::set_Text(string)
    IL_0134: dup
    IL_0135: ldc.i4.1
    IL_0136: conv.i8
    IL_0137: callvirt instance void class [GodotSharp]Godot.Label::set_HorizontalAlignment(valuetype [GodotSharp]Godot.HorizontalAlignment)
    IL_013c: stloc.s class V_6
    IL_013e: ldloc.s class V_6
    IL_0140: ldstr "font_color"
    IL_0145: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_014a: ldc.r4 0.66
    IL_014f: ldc.r4 0.56
    IL_0154: ldc.r4 0.4
    IL_0159: ldc.r4 1
    IL_015e: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_0163: callvirt instance void class [GodotSharp]Godot.Control::AddThemeColorOverride([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Color)
    IL_0168: ldloc.s class V_6
    IL_016a: ldstr "font_size"
    IL_016f: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0174: ldc.i4.s 16
    IL_0176: callvirt instance void class [GodotSharp]Godot.Control::AddThemeFontSizeOverride([GodotSharp]Godot.StringName, int32)
    IL_017b: ldloc.s class V_5
    IL_017d: ldloc.s class V_6
    IL_017f: ldc.i4.0
    IL_0180: ldc.i4.0
    IL_0181: conv.i8
    IL_0182: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0187: newobj instance void class [GodotSharp]Godot.Label::.ctor()
    IL_018c: dup
    IL_018d: ldstr "OVERSTRIKE"
    IL_0192: callvirt instance void class [GodotSharp]Godot.Label::set_Text(string)
    IL_0197: dup
    IL_0198: ldc.i4.1
    IL_0199: conv.i8
    IL_019a: callvirt instance void class [GodotSharp]Godot.Label::set_HorizontalAlignment(valuetype [GodotSharp]Godot.HorizontalAlignment)
    IL_019f: stloc.s class V_7
    IL_01a1: ldloc.s class V_7
    IL_01a3: ldstr "font_color"
    IL_01a8: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_01ad: ldc.r4 0.92
    IL_01b2: ldc.r4 0.74
    IL_01b7: ldc.r4 0.36
    IL_01bc: ldc.r4 1
    IL_01c1: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_01c6: callvirt instance void class [GodotSharp]Godot.Control::AddThemeColorOverride([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Color)
    IL_01cb: ldloc.s class V_7
    IL_01cd: ldstr "font_outline_color"
    IL_01d2: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_01d7: ldc.r4 0.2
    IL_01dc: ldc.r4 0.08
    IL_01e1: ldc.r4 0
    IL_01e6: ldc.r4 1
    IL_01eb: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_01f0: callvirt instance void class [GodotSharp]Godot.Control::AddThemeColorOverride([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Color)
    IL_01f5: ldloc.s class V_7
    IL_01f7: ldstr "outline_size"
    IL_01fc: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0201: ldc.i4.6
    IL_0202: callvirt instance void class [GodotSharp]Godot.Control::AddThemeConstantOverride([GodotSharp]Godot.StringName, int32)
    IL_0207: ldloc.s class V_7
    IL_0209: ldstr "font_size"
    IL_020e: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0213: ldc.i4.s 52
    IL_0215: callvirt instance void class [GodotSharp]Godot.Control::AddThemeFontSizeOverride([GodotSharp]Godot.StringName, int32)
    IL_021a: ldloc.s class V_5
    IL_021c: ldloc.s class V_7
    IL_021e: ldc.i4.0
    IL_021f: ldc.i4.0
    IL_0220: conv.i8
    IL_0221: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0226: newobj instance void class [GodotSharp]Godot.Label::.ctor()
    IL_022b: dup
    IL_022c: ldstr "? ? ?"
    IL_0231: callvirt instance void class [GodotSharp]Godot.Label::set_Text(string)
    IL_0236: dup
    IL_0237: ldc.i4.1
    IL_0238: conv.i8
    IL_0239: callvirt instance void class [GodotSharp]Godot.Label::set_HorizontalAlignment(valuetype [GodotSharp]Godot.HorizontalAlignment)
    IL_023e: stloc.s class V_8
    IL_0240: ldloc.s class V_8
    IL_0242: ldstr "font_color"
    IL_0247: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_024c: ldc.r4 0.55
    IL_0251: ldc.r4 0.42
    IL_0256: ldc.r4 0.22
    IL_025b: ldc.r4 1
    IL_0260: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_0265: callvirt instance void class [GodotSharp]Godot.Control::AddThemeColorOverride([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Color)
    IL_026a: ldloc.s class V_5
    IL_026c: ldloc.s class V_8
    IL_026e: ldc.i4.0
    IL_026f: ldc.i4.0
    IL_0270: conv.i8
    IL_0271: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0276: newobj instance void class [GodotSharp]Godot.Label::.ctor()
    IL_027b: dup
    IL_027c: ldc.i4.1
    IL_027d: conv.i8
    IL_027e: callvirt instance void class [GodotSharp]Godot.Label::set_HorizontalAlignment(valuetype [GodotSharp]Godot.HorizontalAlignment)
    IL_0283: dup
    IL_0284: ldc.i4.3
    IL_0285: conv.i8
    IL_0286: callvirt instance void class [GodotSharp]Godot.Label::set_AutowrapMode(valuetype [GodotSharp]Godot.TextServer/AutowrapMode)
    IL_028b: dup
    IL_028c: ldc.r4 720
    IL_0291: ldc.r4 0
    IL_0296: newobj instance void class valuetype [GodotSharp]Godot.Vector2::.ctor(single, single)
    IL_029b: callvirt instance void class [GodotSharp]Godot.Control::set_CustomMinimumSize(valuetype [GodotSharp]Godot.Vector2)
    IL_02a0: dup
    IL_02a1: ldstr "The Signet is shattered, and its silence has a shape now: House Vaultrune's quiet trade in re-cut marks, genuine authority lifted and struck anew, each forgery slipped into the Registry so the lie reads as record.

You are Elric. You go down under Crownspire, toward the sealed archive Chancellor Veylen Marr keeps, and find the old vow-stones of the Ash-Vault will not bridge the fire-rift for any mark you carry. They answer only to the true seal.

To reach the truth the forgers have filed as fact, you must do the very thing that condemns them: cross on a seal of your own making, one the world itself cannot tell from genuine."
    IL_02a6: callvirt instance void class [GodotSharp]Godot.Label::set_Text(string)
    IL_02ab: stloc.s class V_9
    IL_02ad: ldloc.s class V_9
    IL_02af: ldstr "font_color"
    IL_02b4: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_02b9: ldc.r4 0.86
    IL_02be: ldc.r4 0.8
    IL_02c3: ldc.r4 0.68
    IL_02c8: ldc.r4 1
    IL_02cd: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_02d2: callvirt instance void class [GodotSharp]Godot.Control::AddThemeColorOverride([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Color)
    IL_02d7: ldloc.s class V_9
    IL_02d9: ldstr "font_size"
    IL_02de: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_02e3: ldc.i4.s 19
    IL_02e5: callvirt instance void class [GodotSharp]Godot.Control::AddThemeFontSizeOverride([GodotSharp]Godot.StringName, int32)
    IL_02ea: ldloc.s class V_5
    IL_02ec: ldloc.s class V_9
    IL_02ee: ldc.i4.0
    IL_02ef: ldc.i4.0
    IL_02f0: conv.i8
    IL_02f1: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_02f6: newobj instance void class [GodotSharp]Godot.Label::.ctor()
    IL_02fb: dup
    IL_02fc: ldstr "[ tap to begin ]"
    IL_0301: callvirt instance void class [GodotSharp]Godot.Label::set_Text(string)
    IL_0306: dup
    IL_0307: ldc.i4.1
    IL_0308: conv.i8
    IL_0309: callvirt instance void class [GodotSharp]Godot.Label::set_HorizontalAlignment(valuetype [GodotSharp]Godot.HorizontalAlignment)
    IL_030e: stloc.s class V_10
    IL_0310: ldloc.s class V_10
    IL_0312: ldstr "font_color"
    IL_0317: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_031c: ldc.r4 0.72
    IL_0321: ldc.r4 0.6
    IL_0326: ldc.r4 0.36
    IL_032b: ldc.r4 1
    IL_0330: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_0335: callvirt instance void class [GodotSharp]Godot.Control::AddThemeColorOverride([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Color)
    IL_033a: ldloc.s class V_5
    IL_033c: ldloc.s class V_10
    IL_033e: ldc.i4.0
    IL_033f: ldc.i4.0
    IL_0340: conv.i8
    IL_0341: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0346: ldloc.s class V_4
    IL_0348: ldloc.s class V_5
    IL_034a: ldc.i4.0
    IL_034b: ldc.i4.0
    IL_034c: conv.i8
    IL_034d: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0352: ldloc.3
    IL_0353: ldloc.s class V_4
    IL_0355: ldc.i4.0
    IL_0356: ldc.i4.0
    IL_0357: conv.i8
    IL_0358: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_035d: ldloc.2
    IL_035e: ldloc.3
    IL_035f: ldc.i4.0
    IL_0360: ldc.i4.0
    IL_0361: conv.i8
    IL_0362: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0367: ldarg.0
    IL_0368: ldloc.2
    IL_0369: ldc.i4.0
    IL_036a: ldc.i4.0
    IL_036b: conv.i8
    IL_036c: call instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0371: ret
  } // End of method System.Void Main::BuildIntro()
  .method private hidebysig instance default [GodotSharp]Godot.StyleBoxFlat RingBox(valuetype [GodotSharp]Godot.Color fill, valuetype [GodotSharp]Godot.Color rim, int32 radius) cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x6616
    // Code size 34 (0x22)
    .maxstack 8
    IL_0000: newobj instance void class [GodotSharp]Godot.StyleBoxFlat::.ctor()
    IL_0005: dup
    IL_0006: ldarg.1
    IL_0007: callvirt instance void class [GodotSharp]Godot.StyleBoxFlat::set_BgColor(valuetype [GodotSharp]Godot.Color)
    IL_000c: dup
    IL_000d: ldarg.2
    IL_000e: callvirt instance void class [GodotSharp]Godot.StyleBoxFlat::set_BorderColor(valuetype [GodotSharp]Godot.Color)
    IL_0013: dup
    IL_0014: ldarg.3
    IL_0015: callvirt instance void class [GodotSharp]Godot.StyleBoxFlat::SetCornerRadiusAll(int32)
    IL_001a: dup
    IL_001b: ldc.i4.3
    IL_001c: callvirt instance void class [GodotSharp]Godot.StyleBoxFlat::SetBorderWidthAll(int32)
    IL_0021: ret
  } // End of method Godot.StyleBoxFlat Main::RingBox(Godot.Color,Godot.Color,System.Int32)
  .method hidebysig static default [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo> GetGodotMethodList() cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x663C
    // Code size 1478 (0x5C6)
    .maxstack 13
    .locals init()
    IL_0000: ldc.i4.s 19
    IL_0002: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::.ctor(int32)
    IL_0007: dup
    IL_0008: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::_Ready
    IL_000d: ldc.i4.0
    IL_000e: conv.i8
    IL_000f: ldstr ""
    IL_0014: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0019: ldc.i4.0
    IL_001a: conv.i8
    IL_001b: ldstr ""
    IL_0020: ldc.i4.6
    IL_0021: conv.i8
    IL_0022: ldc.i4.0
    IL_0023: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0028: ldc.i4.1
    IL_0029: conv.i8
    IL_002a: ldnull
    IL_002b: ldnull
    IL_002c: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_0031: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_0036: dup
    IL_0037: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::MaybeAutoShot
    IL_003c: ldc.i4.0
    IL_003d: conv.i8
    IL_003e: ldstr ""
    IL_0043: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0048: ldc.i4.0
    IL_0049: conv.i8
    IL_004a: ldstr ""
    IL_004f: ldc.i4.6
    IL_0050: conv.i8
    IL_0051: ldc.i4.0
    IL_0052: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0057: ldc.i4.1
    IL_0058: conv.i8
    IL_0059: ldnull
    IL_005a: ldnull
    IL_005b: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_0060: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_0065: dup
    IL_0066: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildEnvironment
    IL_006b: ldc.i4.0
    IL_006c: conv.i8
    IL_006d: ldstr ""
    IL_0072: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0077: ldc.i4.0
    IL_0078: conv.i8
    IL_0079: ldstr ""
    IL_007e: ldc.i4.6
    IL_007f: conv.i8
    IL_0080: ldc.i4.0
    IL_0081: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0086: ldc.i4.1
    IL_0087: conv.i8
    IL_0088: ldnull
    IL_0089: ldnull
    IL_008a: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_008f: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_0094: dup
    IL_0095: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildTerrain
    IL_009a: ldc.i4.0
    IL_009b: conv.i8
    IL_009c: ldstr ""
    IL_00a1: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_00a6: ldc.i4.0
    IL_00a7: conv.i8
    IL_00a8: ldstr ""
    IL_00ad: ldc.i4.6
    IL_00ae: conv.i8
    IL_00af: ldc.i4.0
    IL_00b0: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_00b5: ldc.i4.1
    IL_00b6: conv.i8
    IL_00b7: ldnull
    IL_00b8: ldnull
    IL_00b9: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_00be: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_00c3: dup
    IL_00c4: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::MakeGround
    IL_00c9: ldc.i4.s 24
    IL_00cb: conv.i8
    IL_00cc: ldstr ""
    IL_00d1: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_00d6: ldc.i4.0
    IL_00d7: conv.i8
    IL_00d8: ldstr ""
    IL_00dd: ldc.i4.6
    IL_00de: conv.i8
    IL_00df: ldstr "StaticBody3D"
    IL_00e4: newobj instance void class [GodotSharp]Godot.StringName::.ctor(string)
    IL_00e9: ldc.i4.0
    IL_00ea: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, [GodotSharp]Godot.StringName, bool)
    IL_00ef: ldc.i4.1
    IL_00f0: conv.i8
    IL_00f1: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_00f6: dup
    IL_00f7: ldc.i4.4
    IL_00f8: conv.i8
    IL_00f9: ldstr "name"
    IL_00fe: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0103: ldc.i4.0
    IL_0104: conv.i8
    IL_0105: ldstr ""
    IL_010a: ldc.i4.6
    IL_010b: conv.i8
    IL_010c: ldc.i4.0
    IL_010d: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0112: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0117: dup
    IL_0118: ldc.i4.s 9
    IL_011a: conv.i8
    IL_011b: ldstr "pos"
    IL_0120: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0125: ldc.i4.0
    IL_0126: conv.i8
    IL_0127: ldstr ""
    IL_012c: ldc.i4.6
    IL_012d: conv.i8
    IL_012e: ldc.i4.0
    IL_012f: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0134: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0139: dup
    IL_013a: ldc.i4.s 9
    IL_013c: conv.i8
    IL_013d: ldstr "size"
    IL_0142: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0147: ldc.i4.0
    IL_0148: conv.i8
    IL_0149: ldstr ""
    IL_014e: ldc.i4.6
    IL_014f: conv.i8
    IL_0150: ldc.i4.0
    IL_0151: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0156: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_015b: dup
    IL_015c: ldc.i4.s 20
    IL_015e: conv.i8
    IL_015f: ldstr "col"
    IL_0164: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0169: ldc.i4.0
    IL_016a: conv.i8
    IL_016b: ldstr ""
    IL_0170: ldc.i4.6
    IL_0171: conv.i8
    IL_0172: ldc.i4.0
    IL_0173: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0178: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_017d: dup
    IL_017e: ldc.i4.3
    IL_017f: conv.i8
    IL_0180: ldstr "rough"
    IL_0185: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_018a: ldc.i4.0
    IL_018b: conv.i8
    IL_018c: ldstr ""
    IL_0191: ldc.i4.6
    IL_0192: conv.i8
    IL_0193: ldc.i4.0
    IL_0194: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0199: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_019e: ldnull
    IL_019f: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_01a4: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_01a9: dup
    IL_01aa: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::MakeVowStone
    IL_01af: ldc.i4.s 24
    IL_01b1: conv.i8
    IL_01b2: ldstr ""
    IL_01b7: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_01bc: ldc.i4.0
    IL_01bd: conv.i8
    IL_01be: ldstr ""
    IL_01c3: ldc.i4.6
    IL_01c4: conv.i8
    IL_01c5: ldstr "Node3D"
    IL_01ca: newobj instance void class [GodotSharp]Godot.StringName::.ctor(string)
    IL_01cf: ldc.i4.0
    IL_01d0: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, [GodotSharp]Godot.StringName, bool)
    IL_01d5: ldc.i4.1
    IL_01d6: conv.i8
    IL_01d7: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_01dc: dup
    IL_01dd: ldc.i4.s 9
    IL_01df: conv.i8
    IL_01e0: ldstr "pos"
    IL_01e5: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_01ea: ldc.i4.0
    IL_01eb: conv.i8
    IL_01ec: ldstr ""
    IL_01f1: ldc.i4.6
    IL_01f2: conv.i8
    IL_01f3: ldc.i4.0
    IL_01f4: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_01f9: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_01fe: dup
    IL_01ff: ldc.i4.3
    IL_0200: conv.i8
    IL_0201: ldstr "height"
    IL_0206: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_020b: ldc.i4.0
    IL_020c: conv.i8
    IL_020d: ldstr ""
    IL_0212: ldc.i4.6
    IL_0213: conv.i8
    IL_0214: ldc.i4.0
    IL_0215: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_021a: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_021f: dup
    IL_0220: ldc.i4.2
    IL_0221: conv.i8
    IL_0222: ldstr "seed"
    IL_0227: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_022c: ldc.i4.0
    IL_022d: conv.i8
    IL_022e: ldstr ""
    IL_0233: ldc.i4.6
    IL_0234: conv.i8
    IL_0235: ldc.i4.0
    IL_0236: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_023b: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0240: ldnull
    IL_0241: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_0246: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_024b: dup
    IL_024c: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::MakeCrownspire
    IL_0251: ldc.i4.s 24
    IL_0253: conv.i8
    IL_0254: ldstr ""
    IL_0259: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_025e: ldc.i4.0
    IL_025f: conv.i8
    IL_0260: ldstr ""
    IL_0265: ldc.i4.6
    IL_0266: conv.i8
    IL_0267: ldstr "Node3D"
    IL_026c: newobj instance void class [GodotSharp]Godot.StringName::.ctor(string)
    IL_0271: ldc.i4.0
    IL_0272: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, [GodotSharp]Godot.StringName, bool)
    IL_0277: ldc.i4.1
    IL_0278: conv.i8
    IL_0279: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_027e: dup
    IL_027f: ldc.i4.s 9
    IL_0281: conv.i8
    IL_0282: ldstr "pos"
    IL_0287: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_028c: ldc.i4.0
    IL_028d: conv.i8
    IL_028e: ldstr ""
    IL_0293: ldc.i4.6
    IL_0294: conv.i8
    IL_0295: ldc.i4.0
    IL_0296: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_029b: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_02a0: ldnull
    IL_02a1: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_02a6: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_02ab: dup
    IL_02ac: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildCameraRig
    IL_02b1: ldc.i4.s 24
    IL_02b3: conv.i8
    IL_02b4: ldstr ""
    IL_02b9: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_02be: ldc.i4.0
    IL_02bf: conv.i8
    IL_02c0: ldstr ""
    IL_02c5: ldc.i4.6
    IL_02c6: conv.i8
    IL_02c7: ldstr "Node3D"
    IL_02cc: newobj instance void class [GodotSharp]Godot.StringName::.ctor(string)
    IL_02d1: ldc.i4.0
    IL_02d2: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, [GodotSharp]Godot.StringName, bool)
    IL_02d7: ldc.i4.1
    IL_02d8: conv.i8
    IL_02d9: ldnull
    IL_02da: ldnull
    IL_02db: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_02e0: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_02e5: dup
    IL_02e6: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildPlayer
    IL_02eb: ldc.i4.0
    IL_02ec: conv.i8
    IL_02ed: ldstr ""
    IL_02f2: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_02f7: ldc.i4.0
    IL_02f8: conv.i8
    IL_02f9: ldstr ""
    IL_02fe: ldc.i4.6
    IL_02ff: conv.i8
    IL_0300: ldc.i4.0
    IL_0301: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0306: ldc.i4.1
    IL_0307: conv.i8
    IL_0308: ldnull
    IL_0309: ldnull
    IL_030a: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_030f: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_0314: dup
    IL_0315: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildBridge
    IL_031a: ldc.i4.0
    IL_031b: conv.i8
    IL_031c: ldstr ""
    IL_0321: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0326: ldc.i4.0
    IL_0327: conv.i8
    IL_0328: ldstr ""
    IL_032d: ldc.i4.6
    IL_032e: conv.i8
    IL_032f: ldc.i4.0
    IL_0330: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0335: ldc.i4.1
    IL_0336: conv.i8
    IL_0337: ldnull
    IL_0338: ldnull
    IL_0339: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_033e: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_0343: dup
    IL_0344: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildMarks
    IL_0349: ldc.i4.0
    IL_034a: conv.i8
    IL_034b: ldstr ""
    IL_0350: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0355: ldc.i4.0
    IL_0356: conv.i8
    IL_0357: ldstr ""
    IL_035c: ldc.i4.6
    IL_035d: conv.i8
    IL_035e: ldc.i4.0
    IL_035f: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0364: ldc.i4.1
    IL_0365: conv.i8
    IL_0366: ldnull
    IL_0367: ldnull
    IL_0368: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_036d: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_0372: dup
    IL_0373: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildVault
    IL_0378: ldc.i4.0
    IL_0379: conv.i8
    IL_037a: ldstr ""
    IL_037f: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0384: ldc.i4.0
    IL_0385: conv.i8
    IL_0386: ldstr ""
    IL_038b: ldc.i4.6
    IL_038c: conv.i8
    IL_038d: ldc.i4.0
    IL_038e: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0393: ldc.i4.1
    IL_0394: conv.i8
    IL_0395: ldnull
    IL_0396: ldnull
    IL_0397: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_039c: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_03a1: dup
    IL_03a2: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildHud
    IL_03a7: ldc.i4.0
    IL_03a8: conv.i8
    IL_03a9: ldstr ""
    IL_03ae: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_03b3: ldc.i4.0
    IL_03b4: conv.i8
    IL_03b5: ldstr ""
    IL_03ba: ldc.i4.6
    IL_03bb: conv.i8
    IL_03bc: ldc.i4.0
    IL_03bd: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_03c2: ldc.i4.1
    IL_03c3: conv.i8
    IL_03c4: ldnull
    IL_03c5: ldnull
    IL_03c6: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_03cb: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_03d0: dup
    IL_03d1: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::MonoLabel
    IL_03d6: ldc.i4.s 24
    IL_03d8: conv.i8
    IL_03d9: ldstr ""
    IL_03de: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_03e3: ldc.i4.0
    IL_03e4: conv.i8
    IL_03e5: ldstr ""
    IL_03ea: ldc.i4.6
    IL_03eb: conv.i8
    IL_03ec: ldstr "Label"
    IL_03f1: newobj instance void class [GodotSharp]Godot.StringName::.ctor(string)
    IL_03f6: ldc.i4.0
    IL_03f7: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, [GodotSharp]Godot.StringName, bool)
    IL_03fc: ldc.i4.1
    IL_03fd: conv.i8
    IL_03fe: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_0403: dup
    IL_0404: ldc.i4.4
    IL_0405: conv.i8
    IL_0406: ldstr "name"
    IL_040b: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0410: ldc.i4.0
    IL_0411: conv.i8
    IL_0412: ldstr ""
    IL_0417: ldc.i4.6
    IL_0418: conv.i8
    IL_0419: ldc.i4.0
    IL_041a: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_041f: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0424: dup
    IL_0425: ldc.i4.4
    IL_0426: conv.i8
    IL_0427: ldstr "text"
    IL_042c: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0431: ldc.i4.0
    IL_0432: conv.i8
    IL_0433: ldstr ""
    IL_0438: ldc.i4.6
    IL_0439: conv.i8
    IL_043a: ldc.i4.0
    IL_043b: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0440: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0445: ldnull
    IL_0446: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_044b: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_0450: dup
    IL_0451: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::PlateBox
    IL_0456: ldc.i4.s 24
    IL_0458: conv.i8
    IL_0459: ldstr ""
    IL_045e: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0463: ldc.i4.0
    IL_0464: conv.i8
    IL_0465: ldstr ""
    IL_046a: ldc.i4.6
    IL_046b: conv.i8
    IL_046c: ldstr "StyleBoxFlat"
    IL_0471: newobj instance void class [GodotSharp]Godot.StringName::.ctor(string)
    IL_0476: ldc.i4.0
    IL_0477: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, [GodotSharp]Godot.StringName, bool)
    IL_047c: ldc.i4.1
    IL_047d: conv.i8
    IL_047e: ldnull
    IL_047f: ldnull
    IL_0480: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_0485: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_048a: dup
    IL_048b: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::FrameBox
    IL_0490: ldc.i4.s 24
    IL_0492: conv.i8
    IL_0493: ldstr ""
    IL_0498: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_049d: ldc.i4.0
    IL_049e: conv.i8
    IL_049f: ldstr ""
    IL_04a4: ldc.i4.6
    IL_04a5: conv.i8
    IL_04a6: ldstr "StyleBoxFlat"
    IL_04ab: newobj instance void class [GodotSharp]Godot.StringName::.ctor(string)
    IL_04b0: ldc.i4.0
    IL_04b1: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, [GodotSharp]Godot.StringName, bool)
    IL_04b6: ldc.i4.1
    IL_04b7: conv.i8
    IL_04b8: ldnull
    IL_04b9: ldnull
    IL_04ba: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_04bf: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_04c4: dup
    IL_04c5: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildJoystick
    IL_04ca: ldc.i4.0
    IL_04cb: conv.i8
    IL_04cc: ldstr ""
    IL_04d1: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_04d6: ldc.i4.0
    IL_04d7: conv.i8
    IL_04d8: ldstr ""
    IL_04dd: ldc.i4.6
    IL_04de: conv.i8
    IL_04df: ldc.i4.0
    IL_04e0: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_04e5: ldc.i4.1
    IL_04e6: conv.i8
    IL_04e7: ldnull
    IL_04e8: ldnull
    IL_04e9: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_04ee: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_04f3: dup
    IL_04f4: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildIntro
    IL_04f9: ldc.i4.0
    IL_04fa: conv.i8
    IL_04fb: ldstr ""
    IL_0500: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0505: ldc.i4.0
    IL_0506: conv.i8
    IL_0507: ldstr ""
    IL_050c: ldc.i4.6
    IL_050d: conv.i8
    IL_050e: ldc.i4.0
    IL_050f: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0514: ldc.i4.1
    IL_0515: conv.i8
    IL_0516: ldnull
    IL_0517: ldnull
    IL_0518: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_051d: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_0522: dup
    IL_0523: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::RingBox
    IL_0528: ldc.i4.s 24
    IL_052a: conv.i8
    IL_052b: ldstr ""
    IL_0530: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0535: ldc.i4.0
    IL_0536: conv.i8
    IL_0537: ldstr ""
    IL_053c: ldc.i4.6
    IL_053d: conv.i8
    IL_053e: ldstr "StyleBoxFlat"
    IL_0543: newobj instance void class [GodotSharp]Godot.StringName::.ctor(string)
    IL_0548: ldc.i4.0
    IL_0549: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, [GodotSharp]Godot.StringName, bool)
    IL_054e: ldc.i4.1
    IL_054f: conv.i8
    IL_0550: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_0555: dup
    IL_0556: ldc.i4.s 20
    IL_0558: conv.i8
    IL_0559: ldstr "fill"
    IL_055e: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0563: ldc.i4.0
    IL_0564: conv.i8
    IL_0565: ldstr ""
    IL_056a: ldc.i4.6
    IL_056b: conv.i8
    IL_056c: ldc.i4.0
    IL_056d: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0572: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0577: dup
    IL_0578: ldc.i4.s 20
    IL_057a: conv.i8
    IL_057b: ldstr "rim"
    IL_0580: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0585: ldc.i4.0
    IL_0586: conv.i8
    IL_0587: ldstr ""
    IL_058c: ldc.i4.6
    IL_058d: conv.i8
    IL_058e: ldc.i4.0
    IL_058f: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0594: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0599: dup
    IL_059a: ldc.i4.2
    IL_059b: conv.i8
    IL_059c: ldstr "radius"
    IL_05a1: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_05a6: ldc.i4.0
    IL_05a7: conv.i8
    IL_05a8: ldstr ""
    IL_05ad: ldc.i4.6
    IL_05ae: conv.i8
    IL_05af: ldc.i4.0
    IL_05b0: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_05b5: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_05ba: ldnull
    IL_05bb: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_05c0: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_05c5: ret
  } // End of method System.Collections.Generic.List`1<Godot.Bridge.MethodInfo> Main::GetGodotMethodList()
  .method hidebysig virtual instance default bool InvokeGodotClassMethod(requiredmodifier 'method', valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs args, byreference ret) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x6C10
    // Code size 960 (0x3C0)
    .maxstack 7
    .locals init(class [GodotSharp]Godot.StaticBody3D V_0, class [GodotSharp]Godot.Node3D V_1, class [GodotSharp]Godot.Node3D V_2, class CameraRig V_3, class [GodotSharp]Godot.Label V_4, class [GodotSharp]Godot.StyleBoxFlat V_5, class [GodotSharp]Godot.StyleBoxFlat V_6, class [GodotSharp]Godot.StyleBoxFlat V_7)
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::_Ready
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_0025
    IL_000d: ldarga.s class args
    IL_000f: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0014: brtrue.s     IL_0025
    IL_0016: ldarg.0
    IL_0017: callvirt instance void class [GodotSharp]Godot.Node::_Ready()
    IL_001c: ldarg.3
    IL_001d: initobj class Godot.NativeInterop.godot_variant
    IL_0023: ldc.i4.1
    IL_0024: ret
    IL_0025: ldarg.1
    IL_0026: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::MaybeAutoShot
    IL_002b: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0030: brfalse.s     IL_004a
    IL_0032: ldarga.s class args
    IL_0034: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0039: brtrue.s     IL_004a
    IL_003b: ldarg.0
    IL_003c: call instance void class Main::MaybeAutoShot()
    IL_0041: ldarg.3
    IL_0042: initobj class Godot.NativeInterop.godot_variant
    IL_0048: ldc.i4.1
    IL_0049: ret
    IL_004a: ldarg.1
    IL_004b: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildEnvironment
    IL_0050: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0055: brfalse.s     IL_006f
    IL_0057: ldarga.s class args
    IL_0059: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_005e: brtrue.s     IL_006f
    IL_0060: ldarg.0
    IL_0061: call instance void class Main::BuildEnvironment()
    IL_0066: ldarg.3
    IL_0067: initobj class Godot.NativeInterop.godot_variant
    IL_006d: ldc.i4.1
    IL_006e: ret
    IL_006f: ldarg.1
    IL_0070: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildTerrain
    IL_0075: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_007a: brfalse.s     IL_0094
    IL_007c: ldarga.s class args
    IL_007e: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0083: brtrue.s     IL_0094
    IL_0085: ldarg.0
    IL_0086: call instance void class Main::BuildTerrain()
    IL_008b: ldarg.3
    IL_008c: initobj class Godot.NativeInterop.godot_variant
    IL_0092: ldc.i4.1
    IL_0093: ret
    IL_0094: ldarg.1
    IL_0095: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::MakeGround
    IL_009a: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_009f: brfalse.s     IL_0102
    IL_00a1: ldarga.s class args
    IL_00a3: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_00a8: ldc.i4.5
    IL_00a9: bne.un.s     IL_0102
    IL_00ab: ldarg.0
    IL_00ac: ldarga.s class args
    IL_00ae: ldc.i4.0
    IL_00af: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_00b4: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<string>(Godot.NativeInterop.godot_variant&)
    IL_00b9: ldarga.s class args
    IL_00bb: ldc.i4.1
    IL_00bc: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_00c1: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<valuetype [GodotSharp]Godot.Vector3>(Godot.NativeInterop.godot_variant&)
    IL_00c6: ldarga.s class args
    IL_00c8: ldc.i4.2
    IL_00c9: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_00ce: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<valuetype [GodotSharp]Godot.Vector3>(Godot.NativeInterop.godot_variant&)
    IL_00d3: ldarga.s class args
    IL_00d5: ldc.i4.3
    IL_00d6: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_00db: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<valuetype [GodotSharp]Godot.Color>(Godot.NativeInterop.godot_variant&)
    IL_00e0: ldarga.s class args
    IL_00e2: ldc.i4.4
    IL_00e3: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_00e8: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<single>(Godot.NativeInterop.godot_variant&)
    IL_00ed: call instance [GodotSharp]Godot.StaticBody3D class Main::MakeGround(string, valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Color, single)
    IL_00f2: stloc.0
    IL_00f3: ldarg.3
    IL_00f4: ldloca.s class V_0
    IL_00f6: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<class [GodotSharp]Godot.StaticBody3D>(!!0&)
    IL_00fb: stobj class Godot.NativeInterop.godot_variant
    IL_0100: ldc.i4.1
    IL_0101: ret
    IL_0102: ldarg.1
    IL_0103: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::MakeVowStone
    IL_0108: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_010d: brfalse.s     IL_0156
    IL_010f: ldarga.s class args
    IL_0111: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0116: ldc.i4.3
    IL_0117: bne.un.s     IL_0156
    IL_0119: ldarg.0
    IL_011a: ldarga.s class args
    IL_011c: ldc.i4.0
    IL_011d: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_0122: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<valuetype [GodotSharp]Godot.Vector3>(Godot.NativeInterop.godot_variant&)
    IL_0127: ldarga.s class args
    IL_0129: ldc.i4.1
    IL_012a: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_012f: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<single>(Godot.NativeInterop.godot_variant&)
    IL_0134: ldarga.s class args
    IL_0136: ldc.i4.2
    IL_0137: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_013c: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<int32>(Godot.NativeInterop.godot_variant&)
    IL_0141: call instance [GodotSharp]Godot.Node3D class Main::MakeVowStone(valuetype [GodotSharp]Godot.Vector3, single, int32)
    IL_0146: stloc.1
    IL_0147: ldarg.3
    IL_0148: ldloca.s class V_1
    IL_014a: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<class [GodotSharp]Godot.Node3D>(!!0&)
    IL_014f: stobj class Godot.NativeInterop.godot_variant
    IL_0154: ldc.i4.1
    IL_0155: ret
    IL_0156: ldarg.1
    IL_0157: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::MakeCrownspire
    IL_015c: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0161: brfalse.s     IL_0190
    IL_0163: ldarga.s class args
    IL_0165: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_016a: ldc.i4.1
    IL_016b: bne.un.s     IL_0190
    IL_016d: ldarg.0
    IL_016e: ldarga.s class args
    IL_0170: ldc.i4.0
    IL_0171: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_0176: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<valuetype [GodotSharp]Godot.Vector3>(Godot.NativeInterop.godot_variant&)
    IL_017b: call instance [GodotSharp]Godot.Node3D class Main::MakeCrownspire(valuetype [GodotSharp]Godot.Vector3)
    IL_0180: stloc.2
    IL_0181: ldarg.3
    IL_0182: ldloca.s class V_2
    IL_0184: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<class [GodotSharp]Godot.Node3D>(!!0&)
    IL_0189: stobj class Godot.NativeInterop.godot_variant
    IL_018e: ldc.i4.1
    IL_018f: ret
    IL_0190: ldarg.1
    IL_0191: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildCameraRig
    IL_0196: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_019b: brfalse.s     IL_01bc
    IL_019d: ldarga.s class args
    IL_019f: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_01a4: brtrue.s     IL_01bc
    IL_01a6: ldarg.0
    IL_01a7: call instance CameraRig class Main::BuildCameraRig()
    IL_01ac: stloc.3
    IL_01ad: ldarg.3
    IL_01ae: ldloca.s class V_3
    IL_01b0: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<class CameraRig>(!!0&)
    IL_01b5: stobj class Godot.NativeInterop.godot_variant
    IL_01ba: ldc.i4.1
    IL_01bb: ret
    IL_01bc: ldarg.1
    IL_01bd: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildPlayer
    IL_01c2: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_01c7: brfalse.s     IL_01e1
    IL_01c9: ldarga.s class args
    IL_01cb: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_01d0: brtrue.s     IL_01e1
    IL_01d2: ldarg.0
    IL_01d3: call instance void class Main::BuildPlayer()
    IL_01d8: ldarg.3
    IL_01d9: initobj class Godot.NativeInterop.godot_variant
    IL_01df: ldc.i4.1
    IL_01e0: ret
    IL_01e1: ldarg.1
    IL_01e2: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildBridge
    IL_01e7: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_01ec: brfalse.s     IL_0206
    IL_01ee: ldarga.s class args
    IL_01f0: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_01f5: brtrue.s     IL_0206
    IL_01f7: ldarg.0
    IL_01f8: call instance void class Main::BuildBridge()
    IL_01fd: ldarg.3
    IL_01fe: initobj class Godot.NativeInterop.godot_variant
    IL_0204: ldc.i4.1
    IL_0205: ret
    IL_0206: ldarg.1
    IL_0207: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildMarks
    IL_020c: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0211: brfalse.s     IL_022b
    IL_0213: ldarga.s class args
    IL_0215: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_021a: brtrue.s     IL_022b
    IL_021c: ldarg.0
    IL_021d: call instance void class Main::BuildMarks()
    IL_0222: ldarg.3
    IL_0223: initobj class Godot.NativeInterop.godot_variant
    IL_0229: ldc.i4.1
    IL_022a: ret
    IL_022b: ldarg.1
    IL_022c: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildVault
    IL_0231: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0236: brfalse.s     IL_0250
    IL_0238: ldarga.s class args
    IL_023a: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_023f: brtrue.s     IL_0250
    IL_0241: ldarg.0
    IL_0242: call instance void class Main::BuildVault()
    IL_0247: ldarg.3
    IL_0248: initobj class Godot.NativeInterop.godot_variant
    IL_024e: ldc.i4.1
    IL_024f: ret
    IL_0250: ldarg.1
    IL_0251: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildHud
    IL_0256: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_025b: brfalse.s     IL_0275
    IL_025d: ldarga.s class args
    IL_025f: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0264: brtrue.s     IL_0275
    IL_0266: ldarg.0
    IL_0267: call instance void class Main::BuildHud()
    IL_026c: ldarg.3
    IL_026d: initobj class Godot.NativeInterop.godot_variant
    IL_0273: ldc.i4.1
    IL_0274: ret
    IL_0275: ldarg.1
    IL_0276: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::MonoLabel
    IL_027b: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0280: brfalse.s     IL_02bd
    IL_0282: ldarga.s class args
    IL_0284: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0289: ldc.i4.2
    IL_028a: bne.un.s     IL_02bd
    IL_028c: ldarg.0
    IL_028d: ldarga.s class args
    IL_028f: ldc.i4.0
    IL_0290: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_0295: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<string>(Godot.NativeInterop.godot_variant&)
    IL_029a: ldarga.s class args
    IL_029c: ldc.i4.1
    IL_029d: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_02a2: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<string>(Godot.NativeInterop.godot_variant&)
    IL_02a7: call instance [GodotSharp]Godot.Label class Main::MonoLabel(string, string)
    IL_02ac: stloc.s class V_4
    IL_02ae: ldarg.3
    IL_02af: ldloca.s class V_4
    IL_02b1: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<class [GodotSharp]Godot.Label>(!!0&)
    IL_02b6: stobj class Godot.NativeInterop.godot_variant
    IL_02bb: ldc.i4.1
    IL_02bc: ret
    IL_02bd: ldarg.1
    IL_02be: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::PlateBox
    IL_02c3: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_02c8: brfalse.s     IL_02ea
    IL_02ca: ldarga.s class args
    IL_02cc: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_02d1: brtrue.s     IL_02ea
    IL_02d3: ldarg.0
    IL_02d4: call instance [GodotSharp]Godot.StyleBoxFlat class Main::PlateBox()
    IL_02d9: stloc.s class V_5
    IL_02db: ldarg.3
    IL_02dc: ldloca.s class V_5
    IL_02de: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<class [GodotSharp]Godot.StyleBoxFlat>(!!0&)
    IL_02e3: stobj class Godot.NativeInterop.godot_variant
    IL_02e8: ldc.i4.1
    IL_02e9: ret
    IL_02ea: ldarg.1
    IL_02eb: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::FrameBox
    IL_02f0: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_02f5: brfalse.s     IL_0317
    IL_02f7: ldarga.s class args
    IL_02f9: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_02fe: brtrue.s     IL_0317
    IL_0300: ldarg.0
    IL_0301: call instance [GodotSharp]Godot.StyleBoxFlat class Main::FrameBox()
    IL_0306: stloc.s class V_6
    IL_0308: ldarg.3
    IL_0309: ldloca.s class V_6
    IL_030b: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<class [GodotSharp]Godot.StyleBoxFlat>(!!0&)
    IL_0310: stobj class Godot.NativeInterop.godot_variant
    IL_0315: ldc.i4.1
    IL_0316: ret
    IL_0317: ldarg.1
    IL_0318: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildJoystick
    IL_031d: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0322: brfalse.s     IL_033c
    IL_0324: ldarga.s class args
    IL_0326: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_032b: brtrue.s     IL_033c
    IL_032d: ldarg.0
    IL_032e: call instance void class Main::BuildJoystick()
    IL_0333: ldarg.3
    IL_0334: initobj class Godot.NativeInterop.godot_variant
    IL_033a: ldc.i4.1
    IL_033b: ret
    IL_033c: ldarg.1
    IL_033d: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildIntro
    IL_0342: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0347: brfalse.s     IL_0361
    IL_0349: ldarga.s class args
    IL_034b: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0350: brtrue.s     IL_0361
    IL_0352: ldarg.0
    IL_0353: call instance void class Main::BuildIntro()
    IL_0358: ldarg.3
    IL_0359: initobj class Godot.NativeInterop.godot_variant
    IL_035f: ldc.i4.1
    IL_0360: ret
    IL_0361: ldarg.1
    IL_0362: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::RingBox
    IL_0367: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_036c: brfalse.s     IL_03b6
    IL_036e: ldarga.s class args
    IL_0370: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0375: ldc.i4.3
    IL_0376: bne.un.s     IL_03b6
    IL_0378: ldarg.0
    IL_0379: ldarga.s class args
    IL_037b: ldc.i4.0
    IL_037c: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_0381: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<valuetype [GodotSharp]Godot.Color>(Godot.NativeInterop.godot_variant&)
    IL_0386: ldarga.s class args
    IL_0388: ldc.i4.1
    IL_0389: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_038e: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<valuetype [GodotSharp]Godot.Color>(Godot.NativeInterop.godot_variant&)
    IL_0393: ldarga.s class args
    IL_0395: ldc.i4.2
    IL_0396: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_039b: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<int32>(Godot.NativeInterop.godot_variant&)
    IL_03a0: call instance [GodotSharp]Godot.StyleBoxFlat class Main::RingBox(valuetype [GodotSharp]Godot.Color, valuetype [GodotSharp]Godot.Color, int32)
    IL_03a5: stloc.s class V_7
    IL_03a7: ldarg.3
    IL_03a8: ldloca.s class V_7
    IL_03aa: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<class [GodotSharp]Godot.StyleBoxFlat>(!!0&)
    IL_03af: stobj class Godot.NativeInterop.godot_variant
    IL_03b4: ldc.i4.1
    IL_03b5: ret
    IL_03b6: ldarg.0
    IL_03b7: ldarg.1
    IL_03b8: ldarg.2
    IL_03b9: ldarg.3
    IL_03ba: call instance bool class [GodotSharp]Godot.Node3D::InvokeGodotClassMethod(requiredmodifier, valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs, byreference)
    IL_03bf: ret
  } // End of method System.Boolean Main::InvokeGodotClassMethod(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute),Godot.NativeInterop.NativeVariantPtrArgs,Godot.NativeInterop.godot_variant&)
  .method hidebysig virtual instance default bool HasGodotClassMethod(requiredmodifier 'method') cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x6FDC
    // Code size 293 (0x125)
    .maxstack 2
    .locals init()
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::_Ready
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_000f
    IL_000d: ldc.i4.1
    IL_000e: ret
    IL_000f: ldarg.1
    IL_0010: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::MaybeAutoShot
    IL_0015: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_001a: brfalse.s     IL_001e
    IL_001c: ldc.i4.1
    IL_001d: ret
    IL_001e: ldarg.1
    IL_001f: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildEnvironment
    IL_0024: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0029: brfalse.s     IL_002d
    IL_002b: ldc.i4.1
    IL_002c: ret
    IL_002d: ldarg.1
    IL_002e: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildTerrain
    IL_0033: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0038: brfalse.s     IL_003c
    IL_003a: ldc.i4.1
    IL_003b: ret
    IL_003c: ldarg.1
    IL_003d: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::MakeGround
    IL_0042: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0047: brfalse.s     IL_004b
    IL_0049: ldc.i4.1
    IL_004a: ret
    IL_004b: ldarg.1
    IL_004c: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::MakeVowStone
    IL_0051: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0056: brfalse.s     IL_005a
    IL_0058: ldc.i4.1
    IL_0059: ret
    IL_005a: ldarg.1
    IL_005b: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::MakeCrownspire
    IL_0060: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0065: brfalse.s     IL_0069
    IL_0067: ldc.i4.1
    IL_0068: ret
    IL_0069: ldarg.1
    IL_006a: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildCameraRig
    IL_006f: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0074: brfalse.s     IL_0078
    IL_0076: ldc.i4.1
    IL_0077: ret
    IL_0078: ldarg.1
    IL_0079: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildPlayer
    IL_007e: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0083: brfalse.s     IL_0087
    IL_0085: ldc.i4.1
    IL_0086: ret
    IL_0087: ldarg.1
    IL_0088: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildBridge
    IL_008d: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0092: brfalse.s     IL_0096
    IL_0094: ldc.i4.1
    IL_0095: ret
    IL_0096: ldarg.1
    IL_0097: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildMarks
    IL_009c: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_00a1: brfalse.s     IL_00a5
    IL_00a3: ldc.i4.1
    IL_00a4: ret
    IL_00a5: ldarg.1
    IL_00a6: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildVault
    IL_00ab: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_00b0: brfalse.s     IL_00b4
    IL_00b2: ldc.i4.1
    IL_00b3: ret
    IL_00b4: ldarg.1
    IL_00b5: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildHud
    IL_00ba: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_00bf: brfalse.s     IL_00c3
    IL_00c1: ldc.i4.1
    IL_00c2: ret
    IL_00c3: ldarg.1
    IL_00c4: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::MonoLabel
    IL_00c9: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_00ce: brfalse.s     IL_00d2
    IL_00d0: ldc.i4.1
    IL_00d1: ret
    IL_00d2: ldarg.1
    IL_00d3: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::PlateBox
    IL_00d8: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_00dd: brfalse.s     IL_00e1
    IL_00df: ldc.i4.1
    IL_00e0: ret
    IL_00e1: ldarg.1
    IL_00e2: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::FrameBox
    IL_00e7: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_00ec: brfalse.s     IL_00f0
    IL_00ee: ldc.i4.1
    IL_00ef: ret
    IL_00f0: ldarg.1
    IL_00f1: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildJoystick
    IL_00f6: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_00fb: brfalse.s     IL_00ff
    IL_00fd: ldc.i4.1
    IL_00fe: ret
    IL_00ff: ldarg.1
    IL_0100: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildIntro
    IL_0105: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_010a: brfalse.s     IL_010e
    IL_010c: ldc.i4.1
    IL_010d: ret
    IL_010e: ldarg.1
    IL_010f: ldsfld class [GodotSharp]Godot.StringName Main/MethodName::RingBox
    IL_0114: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0119: brfalse.s     IL_011d
    IL_011b: ldc.i4.1
    IL_011c: ret
    IL_011d: ldarg.0
    IL_011e: ldarg.1
    IL_011f: call instance bool class [GodotSharp]Godot.Node3D::HasGodotClassMethod(requiredmodifier)
    IL_0124: ret
  } // End of method System.Boolean Main::HasGodotClassMethod(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute))
  .method hidebysig virtual instance default void SaveGodotObjectData(class [GodotSharp]Godot.Bridge.GodotSerializationInfo info) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x710D
    // Code size 8 (0x8)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: ldarg.1
    IL_0002: call instance void class [GodotSharp]Godot.GodotObject::SaveGodotObjectData([GodotSharp]Godot.Bridge.GodotSerializationInfo)
    IL_0007: ret
  } // End of method System.Void Main::SaveGodotObjectData(Godot.Bridge.GodotSerializationInfo)
  .method hidebysig virtual instance default void RestoreGodotObjectData(class [GodotSharp]Godot.Bridge.GodotSerializationInfo info) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x7116
    // Code size 8 (0x8)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: ldarg.1
    IL_0002: call instance void class [GodotSharp]Godot.GodotObject::RestoreGodotObjectData([GodotSharp]Godot.Bridge.GodotSerializationInfo)
    IL_0007: ret
  } // End of method System.Void Main::RestoreGodotObjectData(Godot.Bridge.GodotSerializationInfo)
  .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x711F
    // Code size 7 (0x7)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: call instance void class [GodotSharp]Godot.Node3D::.ctor()
    IL_0006: ret
  } // End of method System.Void Main::.ctor()
  .method private hidebysig specialname rtspecialname static default void .cctor() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x7128
    // Code size 151 (0x97)
    .maxstack 4
    .locals init()
    IL_0000: ldc.r4 0.62
    IL_0005: ldc.r4 0.6
    IL_000a: ldc.r4 0.54
    IL_000f: ldc.r4 1
    IL_0014: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_0019: stsfld valuetype [GodotSharp]Godot.Color Main::SaltStone
    IL_001e: ldc.r4 0.13
    IL_0023: ldc.r4 0.11
    IL_0028: ldc.r4 0.1
    IL_002d: ldc.r4 1
    IL_0032: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_0037: stsfld valuetype [GodotSharp]Godot.Color Main::Basalt
    IL_003c: ldc.r4 0.34
    IL_0041: ldc.r4 0.3
    IL_0046: ldc.r4 0.27
    IL_004b: ldc.r4 1
    IL_0050: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_0055: stsfld valuetype [GodotSharp]Godot.Color Main::AshStone
    IL_005a: ldc.r4 1
    IL_005f: ldc.r4 0.42
    IL_0064: ldc.r4 0.12
    IL_0069: ldc.r4 1
    IL_006e: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_0073: stsfld valuetype [GodotSharp]Godot.Color Main::Ember
    IL_0078: ldc.r4 0.85
    IL_007d: ldc.r4 0.68
    IL_0082: ldc.r4 0.3
    IL_0087: ldc.r4 1
    IL_008c: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_0091: stsfld valuetype [GodotSharp]Godot.Color Main::OldGold
    IL_0096: ret
  } // End of method System.Void Main::.cctor()
  .method hidebysig static default void <MakeCrownspire>g__Block|11_0(valuetype [GodotSharp]Godot.Vector3 size, valuetype [GodotSharp]Godot.Vector3 at, byreference ) cil managed
  {
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x71CC
    // Code size 60 (0x3C)
    .maxstack 5
    .locals init(class [GodotSharp]Godot.MeshInstance3D V_0)
    IL_0000: newobj instance void class [GodotSharp]Godot.MeshInstance3D::.ctor()
    IL_0005: dup
    IL_0006: newobj instance void class [GodotSharp]Godot.BoxMesh::.ctor()
    IL_000b: dup
    IL_000c: ldarg.0
    IL_000d: callvirt instance void class [GodotSharp]Godot.BoxMesh::set_Size(valuetype [GodotSharp]Godot.Vector3)
    IL_0012: callvirt instance void class [GodotSharp]Godot.MeshInstance3D::set_Mesh([GodotSharp]Godot.Mesh)
    IL_0017: dup
    IL_0018: ldarg.1
    IL_0019: callvirt instance void class [GodotSharp]Godot.Node3D::set_Position(valuetype [GodotSharp]Godot.Vector3)
    IL_001e: stloc.0
    IL_001f: ldloc.0
    IL_0020: ldc.i4.0
    IL_0021: ldarg.2
    IL_0022: ldfld class [GodotSharp]Godot.StandardMaterial3D Main/<>c__DisplayClass11_0::mat
    IL_0027: callvirt instance void class [GodotSharp]Godot.MeshInstance3D::SetSurfaceOverrideMaterial(int32, [GodotSharp]Godot.Material)
    IL_002c: ldarg.2
    IL_002d: ldfld class [GodotSharp]Godot.Node3D Main/<>c__DisplayClass11_0::n
    IL_0032: ldloc.0
    IL_0033: ldc.i4.0
    IL_0034: ldc.i4.0
    IL_0035: conv.i8
    IL_0036: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_003b: ret
  } // End of method System.Void Main::<MakeCrownspire>g__Block|11_0(Godot.Vector3,Godot.Vector3,Main/<>c__DisplayClass11_0&)

  .class nested public auto ansi beforefieldinit MethodName extends [GodotSharp]Godot.Node3D/MethodName
  {
    .field public static initonly class [GodotSharp]Godot.StringName _Ready
    .field public static initonly class [GodotSharp]Godot.StringName MaybeAutoShot
    .field public static initonly class [GodotSharp]Godot.StringName BuildEnvironment
    .field public static initonly class [GodotSharp]Godot.StringName BuildTerrain
    .field public static initonly class [GodotSharp]Godot.StringName MakeGround
    .field public static initonly class [GodotSharp]Godot.StringName MakeVowStone
    .field public static initonly class [GodotSharp]Godot.StringName MakeCrownspire
    .field public static initonly class [GodotSharp]Godot.StringName BuildCameraRig
    .field public static initonly class [GodotSharp]Godot.StringName BuildPlayer
    .field public static initonly class [GodotSharp]Godot.StringName BuildBridge
    .field public static initonly class [GodotSharp]Godot.StringName BuildMarks
    .field public static initonly class [GodotSharp]Godot.StringName BuildVault
    .field public static initonly class [GodotSharp]Godot.StringName BuildHud
    .field public static initonly class [GodotSharp]Godot.StringName MonoLabel
    .field public static initonly class [GodotSharp]Godot.StringName PlateBox
    .field public static initonly class [GodotSharp]Godot.StringName FrameBox
    .field public static initonly class [GodotSharp]Godot.StringName BuildJoystick
    .field public static initonly class [GodotSharp]Godot.StringName BuildIntro
    .field public static initonly class [GodotSharp]Godot.StringName RingBox
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0xA0C7
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.Node3D/MethodName::.ctor()
      IL_0006: ret
    } // End of method System.Void Main/MethodName::.ctor()
    .method private hidebysig specialname rtspecialname static default void .cctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0xA0D0
      // Code size 286 (0x11E)
      .maxstack 1
      .locals init()
      IL_0000: ldstr "_Ready"
      IL_0005: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_000a: stsfld class [GodotSharp]Godot.StringName Main/MethodName::_Ready
      IL_000f: ldstr "MaybeAutoShot"
      IL_0014: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0019: stsfld class [GodotSharp]Godot.StringName Main/MethodName::MaybeAutoShot
      IL_001e: ldstr "BuildEnvironment"
      IL_0023: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0028: stsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildEnvironment
      IL_002d: ldstr "BuildTerrain"
      IL_0032: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0037: stsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildTerrain
      IL_003c: ldstr "MakeGround"
      IL_0041: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0046: stsfld class [GodotSharp]Godot.StringName Main/MethodName::MakeGround
      IL_004b: ldstr "MakeVowStone"
      IL_0050: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0055: stsfld class [GodotSharp]Godot.StringName Main/MethodName::MakeVowStone
      IL_005a: ldstr "MakeCrownspire"
      IL_005f: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0064: stsfld class [GodotSharp]Godot.StringName Main/MethodName::MakeCrownspire
      IL_0069: ldstr "BuildCameraRig"
      IL_006e: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0073: stsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildCameraRig
      IL_0078: ldstr "BuildPlayer"
      IL_007d: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0082: stsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildPlayer
      IL_0087: ldstr "BuildBridge"
      IL_008c: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0091: stsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildBridge
      IL_0096: ldstr "BuildMarks"
      IL_009b: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_00a0: stsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildMarks
      IL_00a5: ldstr "BuildVault"
      IL_00aa: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_00af: stsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildVault
      IL_00b4: ldstr "BuildHud"
      IL_00b9: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_00be: stsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildHud
      IL_00c3: ldstr "MonoLabel"
      IL_00c8: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_00cd: stsfld class [GodotSharp]Godot.StringName Main/MethodName::MonoLabel
      IL_00d2: ldstr "PlateBox"
      IL_00d7: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_00dc: stsfld class [GodotSharp]Godot.StringName Main/MethodName::PlateBox
      IL_00e1: ldstr "FrameBox"
      IL_00e6: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_00eb: stsfld class [GodotSharp]Godot.StringName Main/MethodName::FrameBox
      IL_00f0: ldstr "BuildJoystick"
      IL_00f5: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_00fa: stsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildJoystick
      IL_00ff: ldstr "BuildIntro"
      IL_0104: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0109: stsfld class [GodotSharp]Godot.StringName Main/MethodName::BuildIntro
      IL_010e: ldstr "RingBox"
      IL_0113: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0118: stsfld class [GodotSharp]Godot.StringName Main/MethodName::RingBox
      IL_011d: ret
    } // End of method System.Void Main/MethodName::.cctor()
  } // End of class Main/MethodName

  .class nested public auto ansi beforefieldinit PropertyName extends [GodotSharp]Godot.Node3D/PropertyName
  {
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0xA1FA
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.Node3D/PropertyName::.ctor()
      IL_0006: ret
    } // End of method System.Void Main/PropertyName::.ctor()
  } // End of class Main/PropertyName

  .class nested public auto ansi beforefieldinit SignalName extends [GodotSharp]Godot.Node3D/SignalName
  {
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0xA202
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.Node3D/SignalName::.ctor()
      IL_0006: ret
    } // End of method System.Void Main/SignalName::.ctor()
  } // End of class Main/SignalName

  .class nested private auto ansi sealed beforefieldinit <>c__DisplayClass11_0 extends [System.Runtime]System.ValueType
  {
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) // ....
    .field public class [GodotSharp]Godot.StandardMaterial3D mat
    .field public class [GodotSharp]Godot.Node3D n
  } // End of class Main/<>c__DisplayClass11_0

  .class nested private auto ansi sealed beforefieldinit <MaybeAutoShot>d__1 extends [System.Runtime]System.ValueType implements [System.Runtime]System.Runtime.CompilerServices.IAsyncStateMachine
  {
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) // ....
    .field public int32 '<>1__state'
    .field public valuetype [System.Runtime]System.Runtime.CompilerServices.AsyncVoidMethodBuilder '<>t__builder'
    .field public class Main '<>4__this'
    .field private string '<path>5__2'
    .field private int32 '<i>5__3'
    .field private [System.Runtime]System.Object '<>u__1'
    .method private hidebysig newslot virtual final instance default void MoveNext() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0xA20C
      // Code size 368 (0x170)
      .maxstack 3
      .locals init(int32 V_0, class Main V_1, string[] V_2, int32 V_3, string V_4, class [GodotSharp]Godot.IAwaiter`1<Godot.Variant[]> V_5, class [System.Runtime]System.Exception V_6)
      IL_0000: ldarg.0
      IL_0001: ldfld int32 Main/<MaybeAutoShot>d__1::'<>1__state'
      IL_0006: stloc.0
      IL_0007: ldarg.0
      IL_0008: ldfld class Main Main/<MaybeAutoShot>d__1::'<>4__this'
      IL_000d: stloc.1
      .try
      {
        IL_000e: ldloc.0
        IL_000f: brfalse         IL_00b4
        IL_0014: ldarg.0
        IL_0015: ldnull
        IL_0016: stfld string Main/<MaybeAutoShot>d__1::'<path>5__2'
        IL_001b: call string[] class [GodotSharp]Godot.OS::GetCmdlineUserArgs()
        IL_0020: stloc.2
        IL_0021: ldc.i4.0
        IL_0022: stloc.3
        IL_0023: br.s         IL_0053
        IL_0025: ldloc.2
        IL_0026: ldloc.3
        IL_0027: ldelem.ref
        IL_0028: stloc.s class V_4
        IL_002a: ldloc.s class V_4
        IL_002c: ldstr "--shot="
        IL_0031: callvirt instance bool class string::StartsWith(string)
        IL_0036: brfalse.s         IL_004f
        IL_0038: ldarg.0
        IL_0039: ldloc.s class V_4
        IL_003b: ldstr "--shot="
        IL_0040: call instance int32 class string::get_Length()
        IL_0045: callvirt instance string class string::Substring(int32)
        IL_004a: stfld string Main/<MaybeAutoShot>d__1::'<path>5__2'
        IL_004f: ldloc.3
        IL_0050: ldc.i4.1
        IL_0051: add
        IL_0052: stloc.3
        IL_0053: ldloc.3
        IL_0054: ldloc.2
        IL_0055: ldlen
        IL_0056: conv.i4
        IL_0057: blt.s         IL_0025
        IL_0059: ldarg.0
        IL_005a: ldfld string Main/<MaybeAutoShot>d__1::'<path>5__2'
        IL_005f: brtrue.s         IL_0066
        IL_0061: leave         IL_0155
        IL_0066: ldarg.0
        IL_0067: ldc.i4.0
        IL_0068: stfld int32 Main/<MaybeAutoShot>d__1::'<i>5__3'
        IL_006d: br.s         IL_00e9
        IL_006f: ldloc.1
        IL_0070: ldloc.1
        IL_0071: call instance [GodotSharp]Godot.SceneTree class [GodotSharp]Godot.Node::GetTree()
        IL_0076: ldsfld class [GodotSharp]Godot.StringName [GodotSharp]Godot.SceneTree/SignalName::ProcessFrame
        IL_007b: call instance [GodotSharp]Godot.SignalAwaiter class [GodotSharp]Godot.GodotObject::ToSignal([GodotSharp]Godot.GodotObject, [GodotSharp]Godot.StringName)
        IL_0080: callvirt instance [GodotSharp]Godot.IAwaiter`1<Godot.Variant[]> class [GodotSharp]Godot.SignalAwaiter::GetAwaiter()
        IL_0085: stloc.s class V_5
        IL_0087: ldloc.s class V_5
        IL_0089: callvirt instance bool class [GodotSharp]Godot.IAwaiter`1<Godot.Variant[]>::get_IsCompleted()
        IL_008e: brtrue.s         IL_00d1
        IL_0090: ldarg.0
        IL_0091: ldc.i4.0
        IL_0092: dup
        IL_0093: stloc.0
        IL_0094: stfld int32 Main/<MaybeAutoShot>d__1::'<>1__state'
        IL_0099: ldarg.0
        IL_009a: ldloc.s class V_5
        IL_009c: stfld [System.Runtime]System.Object Main/<MaybeAutoShot>d__1::'<>u__1'
        IL_00a1: ldarg.0
        IL_00a2: ldflda valuetype [System.Runtime]System.Runtime.CompilerServices.AsyncVoidMethodBuilder Main/<MaybeAutoShot>d__1::'<>t__builder'
        IL_00a7: ldloca.s class V_5
        IL_00a9: ldarg.0
        IL_00aa: call instance System.Void class valuetype [System.Runtime]System.Runtime.CompilerServices.AsyncVoidMethodBuilder::AwaitOnCompleted<class [GodotSharp]Godot.IAwaiter`1<valuetype [GodotSharp]Godot.Variant>Main/<MaybeAutoShot>d__1>(!!0&, !!1&)
        IL_00af: leave         IL_016f
        IL_00b4: ldarg.0
        IL_00b5: ldfld [System.Runtime]System.Object Main/<MaybeAutoShot>d__1::'<>u__1'
        IL_00ba: castclass class [GodotSharp]Godot.IAwaiter`1<Godot.Variant[]>
        IL_00bf: stloc.s class V_5
        IL_00c1: ldarg.0
        IL_00c2: ldnull
        IL_00c3: stfld [System.Runtime]System.Object Main/<MaybeAutoShot>d__1::'<>u__1'
        IL_00c8: ldarg.0
        IL_00c9: ldc.i4.m1
        IL_00ca: dup
        IL_00cb: stloc.0
        IL_00cc: stfld int32 Main/<MaybeAutoShot>d__1::'<>1__state'
        IL_00d1: ldloc.s class V_5
        IL_00d3: callvirt instance var class [GodotSharp]Godot.IAwaiter`1<Godot.Variant[]>::GetResult()
        IL_00d8: pop
        IL_00d9: ldarg.0
        IL_00da: ldfld int32 Main/<MaybeAutoShot>d__1::'<i>5__3'
        IL_00df: stloc.3
        IL_00e0: ldarg.0
        IL_00e1: ldloc.3
        IL_00e2: ldc.i4.1
        IL_00e3: add
        IL_00e4: stfld int32 Main/<MaybeAutoShot>d__1::'<i>5__3'
        IL_00e9: ldarg.0
        IL_00ea: ldfld int32 Main/<MaybeAutoShot>d__1::'<i>5__3'
        IL_00ef: ldc.i4.s 20
        IL_00f1: blt         IL_006f
        IL_00f6: ldloc.1
        IL_00f7: call instance [GodotSharp]Godot.Viewport class [GodotSharp]Godot.Node::GetViewport()
        IL_00fc: callvirt instance [GodotSharp]Godot.ViewportTexture class [GodotSharp]Godot.Viewport::GetTexture()
        IL_0101: callvirt instance [GodotSharp]Godot.Image class [GodotSharp]Godot.Texture2D::GetImage()
        IL_0106: ldarg.0
        IL_0107: ldfld string Main/<MaybeAutoShot>d__1::'<path>5__2'
        IL_010c: callvirt instance valuetype [GodotSharp]Godot.Error class [GodotSharp]Godot.Image::SavePng(string)
        IL_0111: pop
        IL_0112: ldstr "[shot] saved "
        IL_0117: ldarg.0
        IL_0118: ldfld string Main/<MaybeAutoShot>d__1::'<path>5__2'
        IL_011d: call string class string::Concat(string, string)
        IL_0122: call void class [GodotSharp]Godot.GD::Print(string)
        IL_0127: ldloc.1
        IL_0128: call instance [GodotSharp]Godot.SceneTree class [GodotSharp]Godot.Node::GetTree()
        IL_012d: ldc.i4.0
        IL_012e: callvirt instance void class [GodotSharp]Godot.SceneTree::Quit(int32)
        IL_0133: leave.s         IL_0155
      }
      catch [System.Runtime]System.Exception
      {
        IL_0135: stloc.s class V_6
        IL_0137: ldarg.0
        IL_0138: ldc.i4.s -2
        IL_013a: stfld int32 Main/<MaybeAutoShot>d__1::'<>1__state'
        IL_013f: ldarg.0
        IL_0140: ldnull
        IL_0141: stfld string Main/<MaybeAutoShot>d__1::'<path>5__2'
        IL_0146: ldarg.0
        IL_0147: ldflda valuetype [System.Runtime]System.Runtime.CompilerServices.AsyncVoidMethodBuilder Main/<MaybeAutoShot>d__1::'<>t__builder'
        IL_014c: ldloc.s class V_6
        IL_014e: call instance void class valuetype [System.Runtime]System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetException([System.Runtime]System.Exception)
        IL_0153: leave.s         IL_016f
      }
      IL_0155: ldarg.0
      IL_0156: ldc.i4.s -2
      IL_0158: stfld int32 Main/<MaybeAutoShot>d__1::'<>1__state'
      IL_015d: ldarg.0
      IL_015e: ldnull
      IL_015f: stfld string Main/<MaybeAutoShot>d__1::'<path>5__2'
      IL_0164: ldarg.0
      IL_0165: ldflda valuetype [System.Runtime]System.Runtime.CompilerServices.AsyncVoidMethodBuilder Main/<MaybeAutoShot>d__1::'<>t__builder'
      IL_016a: call instance void class valuetype [System.Runtime]System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetResult()
      IL_016f: ret
    } // End of method System.Void Main/<MaybeAutoShot>d__1::MoveNext()
    .method private hidebysig newslot virtual final instance default void SetStateMachine(class [System.Runtime]System.Runtime.CompilerServices.IAsyncStateMachine stateMachine) cil managed
    {
      .custom instance void class [System.Runtime]System.Diagnostics.DebuggerHiddenAttribute::.ctor() = ( 01 00 00 00 ) // ....
      .param [1]
      .custom instance void class [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(byte) = ( 01 00 01 00 00 ) // .....
      // Method begins at Relative Virtual Address (RVA) 0xA3A4
      // Code size 13 (0xD)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: ldflda valuetype [System.Runtime]System.Runtime.CompilerServices.AsyncVoidMethodBuilder Main/<MaybeAutoShot>d__1::'<>t__builder'
      IL_0006: ldarg.1
      IL_0007: call instance void class valuetype [System.Runtime]System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetStateMachine([System.Runtime]System.Runtime.CompilerServices.IAsyncStateMachine)
      IL_000c: ret
    } // End of method System.Void Main/<MaybeAutoShot>d__1::SetStateMachine(System.Runtime.CompilerServices.IAsyncStateMachine)
  } // End of class Main/<MaybeAutoShot>d__1
} // End of class Main

.class public auto ansi beforefieldinit MarkPickup extends [GodotSharp]Godot.Area3D
{
  .custom instance void class [GodotSharp]Godot.ScriptPathAttribute::.ctor(string) = ( 01 00 1B 72 65 73 3A 2F 2F 73 63 72 69 70 74 73 2F 4D 61 72 6B 50 69 63 6B 75 70 2E 63 73 00 00 ) // ...res...scripts.MarkPickup.cs..
  .field public uint64 Worth
  .custom instance void class [GodotSharp]Godot.ExportAttribute::.ctor() = ( 01 00 00 00 00 00 00 00 00 00 00 00 00 ) // .............
  .field private single _spin
  .method public hidebysig virtual instance default void _Ready() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x7214
    // Code size 19 (0x13)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: ldarg.0
    IL_0002: ldftn instance void class MarkPickup::OnBodyEntered([GodotSharp]Godot.Node3D)
    IL_0008: newobj instance void class [GodotSharp]Godot.Area3D/BodyEnteredEventHandler::.ctor([System.Runtime]System.Object, [System.Runtime]System.IntPtr)
    IL_000d: call instance void class [GodotSharp]Godot.Area3D::add_BodyEntered([GodotSharp]Godot.Area3D/BodyEnteredEventHandler)
    IL_0012: ret
  } // End of method System.Void MarkPickup::_Ready()
  .method public hidebysig virtual instance default void _Process(double delta) cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x7228
    // Code size 69 (0x45)
    .maxstack 4
    .locals init(class [GodotSharp]Godot.Node3D V_0)
    IL_0000: ldarg.0
    IL_0001: ldarg.0
    IL_0002: ldfld single MarkPickup::_spin
    IL_0007: ldarg.1
    IL_0008: conv.r4
    IL_0009: ldc.r4 1.5
    IL_000e: mul
    IL_000f: add
    IL_0010: stfld single MarkPickup::_spin
    IL_0015: ldarg.0
    IL_0016: ldstr "Mesh"
    IL_001b: call [GodotSharp]Godot.NodePath class [GodotSharp]Godot.NodePath::op_Implicit(string)
    IL_0020: call instance !!0 class [GodotSharp]Godot.Node::GetNodeOrNull<class [GodotSharp]Godot.Node3D>(Godot.NodePath)
    IL_0025: stloc.0
    IL_0026: ldloc.0
    IL_0027: brfalse.s     IL_0044
    IL_0029: ldloc.0
    IL_002a: ldc.r4 0
    IL_002f: ldarg.0
    IL_0030: ldfld single MarkPickup::_spin
    IL_0035: ldc.r4 0.4
    IL_003a: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_003f: callvirt instance void class [GodotSharp]Godot.Node3D::set_Rotation(valuetype [GodotSharp]Godot.Vector3)
    IL_0044: ret
  } // End of method System.Void MarkPickup::_Process(System.Double)
  .method private hidebysig instance default void OnBodyEntered(class [GodotSharp]Godot.Node3D body) cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x7279
    // Code size 45 (0x2D)
    .maxstack 8
    IL_0000: ldarg.1
    IL_0001: isinst class Player
    IL_0006: brfalse.s     IL_002c
    IL_0008: call GameState class GameState::get_Instance()
    IL_000d: brfalse.s     IL_002c
    IL_000f: call GameState class GameState::get_Instance()
    IL_0014: dup
    IL_0015: ldfld uint64 GameState::CarriedMark
    IL_001a: ldarg.0
    IL_001b: ldfld uint64 MarkPickup::Worth
    IL_0020: add
    IL_0021: stfld uint64 GameState::CarriedMark
    IL_0026: ldarg.0
    IL_0027: call instance void class [GodotSharp]Godot.Node::QueueFree()
    IL_002c: ret
  } // End of method System.Void MarkPickup::OnBodyEntered(Godot.Node3D)
  .method hidebysig static default [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo> GetGodotMethodList() cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x72A8
    // Code size 233 (0xE9)
    .maxstack 14
    .locals init()
    IL_0000: ldc.i4.3
    IL_0001: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::.ctor(int32)
    IL_0006: dup
    IL_0007: ldsfld class [GodotSharp]Godot.StringName MarkPickup/MethodName::_Ready
    IL_000c: ldc.i4.0
    IL_000d: conv.i8
    IL_000e: ldstr ""
    IL_0013: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0018: ldc.i4.0
    IL_0019: conv.i8
    IL_001a: ldstr ""
    IL_001f: ldc.i4.6
    IL_0020: conv.i8
    IL_0021: ldc.i4.0
    IL_0022: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0027: ldc.i4.1
    IL_0028: conv.i8
    IL_0029: ldnull
    IL_002a: ldnull
    IL_002b: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_0030: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_0035: dup
    IL_0036: ldsfld class [GodotSharp]Godot.StringName MarkPickup/MethodName::_Process
    IL_003b: ldc.i4.0
    IL_003c: conv.i8
    IL_003d: ldstr ""
    IL_0042: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0047: ldc.i4.0
    IL_0048: conv.i8
    IL_0049: ldstr ""
    IL_004e: ldc.i4.6
    IL_004f: conv.i8
    IL_0050: ldc.i4.0
    IL_0051: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0056: ldc.i4.1
    IL_0057: conv.i8
    IL_0058: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_005d: dup
    IL_005e: ldc.i4.3
    IL_005f: conv.i8
    IL_0060: ldstr "delta"
    IL_0065: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_006a: ldc.i4.0
    IL_006b: conv.i8
    IL_006c: ldstr ""
    IL_0071: ldc.i4.6
    IL_0072: conv.i8
    IL_0073: ldc.i4.0
    IL_0074: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0079: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_007e: ldnull
    IL_007f: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_0084: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_0089: dup
    IL_008a: ldsfld class [GodotSharp]Godot.StringName MarkPickup/MethodName::OnBodyEntered
    IL_008f: ldc.i4.0
    IL_0090: conv.i8
    IL_0091: ldstr ""
    IL_0096: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_009b: ldc.i4.0
    IL_009c: conv.i8
    IL_009d: ldstr ""
    IL_00a2: ldc.i4.6
    IL_00a3: conv.i8
    IL_00a4: ldc.i4.0
    IL_00a5: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_00aa: ldc.i4.1
    IL_00ab: conv.i8
    IL_00ac: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_00b1: dup
    IL_00b2: ldc.i4.s 24
    IL_00b4: conv.i8
    IL_00b5: ldstr "body"
    IL_00ba: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_00bf: ldc.i4.0
    IL_00c0: conv.i8
    IL_00c1: ldstr ""
    IL_00c6: ldc.i4.6
    IL_00c7: conv.i8
    IL_00c8: ldstr "Node3D"
    IL_00cd: newobj instance void class [GodotSharp]Godot.StringName::.ctor(string)
    IL_00d2: ldc.i4.0
    IL_00d3: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, [GodotSharp]Godot.StringName, bool)
    IL_00d8: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_00dd: ldnull
    IL_00de: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_00e3: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_00e8: ret
  } // End of method System.Collections.Generic.List`1<Godot.Bridge.MethodInfo> MarkPickup::GetGodotMethodList()
  .method hidebysig virtual instance default bool InvokeGodotClassMethod(requiredmodifier 'method', valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs args, byreference ret) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x73A0
    // Code size 149 (0x95)
    .maxstack 4
    .locals init()
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName MarkPickup/MethodName::_Ready
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_0025
    IL_000d: ldarga.s class args
    IL_000f: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0014: brtrue.s     IL_0025
    IL_0016: ldarg.0
    IL_0017: callvirt instance void class [GodotSharp]Godot.Node::_Ready()
    IL_001c: ldarg.3
    IL_001d: initobj class Godot.NativeInterop.godot_variant
    IL_0023: ldc.i4.1
    IL_0024: ret
    IL_0025: ldarg.1
    IL_0026: ldsfld class [GodotSharp]Godot.StringName MarkPickup/MethodName::_Process
    IL_002b: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0030: brfalse.s     IL_0058
    IL_0032: ldarga.s class args
    IL_0034: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0039: ldc.i4.1
    IL_003a: bne.un.s     IL_0058
    IL_003c: ldarg.0
    IL_003d: ldarga.s class args
    IL_003f: ldc.i4.0
    IL_0040: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_0045: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<double>(Godot.NativeInterop.godot_variant&)
    IL_004a: callvirt instance void class [GodotSharp]Godot.Node::_Process(double)
    IL_004f: ldarg.3
    IL_0050: initobj class Godot.NativeInterop.godot_variant
    IL_0056: ldc.i4.1
    IL_0057: ret
    IL_0058: ldarg.1
    IL_0059: ldsfld class [GodotSharp]Godot.StringName MarkPickup/MethodName::OnBodyEntered
    IL_005e: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0063: brfalse.s     IL_008b
    IL_0065: ldarga.s class args
    IL_0067: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_006c: ldc.i4.1
    IL_006d: bne.un.s     IL_008b
    IL_006f: ldarg.0
    IL_0070: ldarga.s class args
    IL_0072: ldc.i4.0
    IL_0073: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_0078: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<class [GodotSharp]Godot.Node3D>(Godot.NativeInterop.godot_variant&)
    IL_007d: call instance void class MarkPickup::OnBodyEntered([GodotSharp]Godot.Node3D)
    IL_0082: ldarg.3
    IL_0083: initobj class Godot.NativeInterop.godot_variant
    IL_0089: ldc.i4.1
    IL_008a: ret
    IL_008b: ldarg.0
    IL_008c: ldarg.1
    IL_008d: ldarg.2
    IL_008e: ldarg.3
    IL_008f: call instance bool class [GodotSharp]Godot.Area3D::InvokeGodotClassMethod(requiredmodifier, valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs, byreference)
    IL_0094: ret
  } // End of method System.Boolean MarkPickup::InvokeGodotClassMethod(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute),Godot.NativeInterop.NativeVariantPtrArgs,Godot.NativeInterop.godot_variant&)
  .method hidebysig virtual instance default bool HasGodotClassMethod(requiredmodifier 'method') cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x7441
    // Code size 53 (0x35)
    .maxstack 8
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName MarkPickup/MethodName::_Ready
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_000f
    IL_000d: ldc.i4.1
    IL_000e: ret
    IL_000f: ldarg.1
    IL_0010: ldsfld class [GodotSharp]Godot.StringName MarkPickup/MethodName::_Process
    IL_0015: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_001a: brfalse.s     IL_001e
    IL_001c: ldc.i4.1
    IL_001d: ret
    IL_001e: ldarg.1
    IL_001f: ldsfld class [GodotSharp]Godot.StringName MarkPickup/MethodName::OnBodyEntered
    IL_0024: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0029: brfalse.s     IL_002d
    IL_002b: ldc.i4.1
    IL_002c: ret
    IL_002d: ldarg.0
    IL_002e: ldarg.1
    IL_002f: call instance bool class [GodotSharp]Godot.Area3D::HasGodotClassMethod(requiredmodifier)
    IL_0034: ret
  } // End of method System.Boolean MarkPickup::HasGodotClassMethod(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute))
  .method hidebysig virtual instance default bool SetGodotClassPropertyValue(requiredmodifier name, requiredmodifier 'value') cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    .param [2]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x7477
    // Code size 63 (0x3F)
    .maxstack 8
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName MarkPickup/PropertyName::Worth
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_001b
    IL_000d: ldarg.0
    IL_000e: ldarg.2
    IL_000f: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<uint64>(Godot.NativeInterop.godot_variant&)
    IL_0014: stfld uint64 MarkPickup::Worth
    IL_0019: ldc.i4.1
    IL_001a: ret
    IL_001b: ldarg.1
    IL_001c: ldsfld class [GodotSharp]Godot.StringName MarkPickup/PropertyName::_spin
    IL_0021: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0026: brfalse.s     IL_0036
    IL_0028: ldarg.0
    IL_0029: ldarg.2
    IL_002a: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<single>(Godot.NativeInterop.godot_variant&)
    IL_002f: stfld single MarkPickup::_spin
    IL_0034: ldc.i4.1
    IL_0035: ret
    IL_0036: ldarg.0
    IL_0037: ldarg.1
    IL_0038: ldarg.2
    IL_0039: call instance bool class [GodotSharp]Godot.GodotObject::SetGodotClassPropertyValue(requiredmodifier, requiredmodifier)
    IL_003e: ret
  } // End of method System.Boolean MarkPickup::SetGodotClassPropertyValue(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute),Godot.NativeInterop.godot_variant& modreq(System.Runtime.InteropServices.InAttribute))
  .method hidebysig virtual instance default bool GetGodotClassPropertyValue(requiredmodifier name, byreference 'value') cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x74B8
    // Code size 73 (0x49)
    .maxstack 3
    .locals init()
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName MarkPickup/PropertyName::Worth
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_0020
    IL_000d: ldarg.2
    IL_000e: ldarg.0
    IL_000f: ldflda uint64 MarkPickup::Worth
    IL_0014: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<uint64>(!!0&)
    IL_0019: stobj class Godot.NativeInterop.godot_variant
    IL_001e: ldc.i4.1
    IL_001f: ret
    IL_0020: ldarg.1
    IL_0021: ldsfld class [GodotSharp]Godot.StringName MarkPickup/PropertyName::_spin
    IL_0026: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_002b: brfalse.s     IL_0040
    IL_002d: ldarg.2
    IL_002e: ldarg.0
    IL_002f: ldflda single MarkPickup::_spin
    IL_0034: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<single>(!!0&)
    IL_0039: stobj class Godot.NativeInterop.godot_variant
    IL_003e: ldc.i4.1
    IL_003f: ret
    IL_0040: ldarg.0
    IL_0041: ldarg.1
    IL_0042: ldarg.2
    IL_0043: call instance bool class [GodotSharp]Godot.GodotObject::GetGodotClassPropertyValue(requiredmodifier, byreference)
    IL_0048: ret
  } // End of method System.Boolean MarkPickup::GetGodotClassPropertyValue(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute),Godot.NativeInterop.godot_variant&)
  .method hidebysig static default [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo> GetGodotPropertyList() cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x7510
    // Code size 70 (0x46)
    .maxstack 8
    .locals init()
    IL_0000: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_0005: dup
    IL_0006: ldc.i4.2
    IL_0007: conv.i8
    IL_0008: ldsfld class [GodotSharp]Godot.StringName MarkPickup/PropertyName::Worth
    IL_000d: ldc.i4.0
    IL_000e: conv.i8
    IL_000f: ldstr ""
    IL_0014: ldc.i4 4102
    IL_0019: conv.i8
    IL_001a: ldc.i4.1
    IL_001b: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0020: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0025: dup
    IL_0026: ldc.i4.3
    IL_0027: conv.i8
    IL_0028: ldsfld class [GodotSharp]Godot.StringName MarkPickup/PropertyName::_spin
    IL_002d: ldc.i4.0
    IL_002e: conv.i8
    IL_002f: ldstr ""
    IL_0034: ldc.i4 4096
    IL_0039: conv.i8
    IL_003a: ldc.i4.0
    IL_003b: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0040: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0045: ret
  } // End of method System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo> MarkPickup::GetGodotPropertyList()
  .method hidebysig virtual instance default void SaveGodotObjectData(class [GodotSharp]Godot.Bridge.GodotSerializationInfo info) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x7562
    // Code size 52 (0x34)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: ldarg.1
    IL_0002: call instance void class [GodotSharp]Godot.GodotObject::SaveGodotObjectData([GodotSharp]Godot.Bridge.GodotSerializationInfo)
    IL_0007: ldarg.1
    IL_0008: ldsfld class [GodotSharp]Godot.StringName MarkPickup/PropertyName::Worth
    IL_000d: ldarg.0
    IL_000e: ldflda uint64 MarkPickup::Worth
    IL_0013: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<uint64>(!!0&)
    IL_0018: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_001d: ldarg.1
    IL_001e: ldsfld class [GodotSharp]Godot.StringName MarkPickup/PropertyName::_spin
    IL_0023: ldarg.0
    IL_0024: ldflda single MarkPickup::_spin
    IL_0029: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<single>(!!0&)
    IL_002e: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_0033: ret
  } // End of method System.Void MarkPickup::SaveGodotObjectData(Godot.Bridge.GodotSerializationInfo)
  .method hidebysig virtual instance default void RestoreGodotObjectData(class [GodotSharp]Godot.Bridge.GodotSerializationInfo info) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x7598
    // Code size 64 (0x40)
    .maxstack 3
    .locals init(valuetype [GodotSharp]Godot.Variant V_0, valuetype [GodotSharp]Godot.Variant V_1)
    IL_0000: ldarg.0
    IL_0001: ldarg.1
    IL_0002: call instance void class [GodotSharp]Godot.GodotObject::RestoreGodotObjectData([GodotSharp]Godot.Bridge.GodotSerializationInfo)
    IL_0007: ldarg.1
    IL_0008: ldsfld class [GodotSharp]Godot.StringName MarkPickup/PropertyName::Worth
    IL_000d: ldloca.s class V_0
    IL_000f: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_0014: brfalse.s     IL_0023
    IL_0016: ldarg.0
    IL_0017: ldloca.s class V_0
    IL_0019: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<uint64>()
    IL_001e: stfld uint64 MarkPickup::Worth
    IL_0023: ldarg.1
    IL_0024: ldsfld class [GodotSharp]Godot.StringName MarkPickup/PropertyName::_spin
    IL_0029: ldloca.s class V_1
    IL_002b: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_0030: brfalse.s     IL_003f
    IL_0032: ldarg.0
    IL_0033: ldloca.s class V_1
    IL_0035: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<single>()
    IL_003a: stfld single MarkPickup::_spin
    IL_003f: ret
  } // End of method System.Void MarkPickup::RestoreGodotObjectData(Godot.Bridge.GodotSerializationInfo)
  .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x75E4
    // Code size 15 (0xF)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: ldc.i4.1
    IL_0002: conv.i8
    IL_0003: stfld uint64 MarkPickup::Worth
    IL_0008: ldarg.0
    IL_0009: call instance void class [GodotSharp]Godot.Area3D::.ctor()
    IL_000e: ret
  } // End of method System.Void MarkPickup::.ctor()

  .class nested public auto ansi beforefieldinit MethodName extends [GodotSharp]Godot.Area3D/MethodName
  {
    .field public static initonly class [GodotSharp]Godot.StringName _Ready
    .field public static initonly class [GodotSharp]Godot.StringName _Process
    .field public static initonly class [GodotSharp]Godot.StringName OnBodyEntered
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0xA3B2
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.Area3D/MethodName::.ctor()
      IL_0006: ret
    } // End of method System.Void MarkPickup/MethodName::.ctor()
    .method private hidebysig specialname rtspecialname static default void .cctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0xA3BA
      // Code size 46 (0x2E)
      .maxstack 8
      IL_0000: ldstr "_Ready"
      IL_0005: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_000a: stsfld class [GodotSharp]Godot.StringName MarkPickup/MethodName::_Ready
      IL_000f: ldstr "_Process"
      IL_0014: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0019: stsfld class [GodotSharp]Godot.StringName MarkPickup/MethodName::_Process
      IL_001e: ldstr "OnBodyEntered"
      IL_0023: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0028: stsfld class [GodotSharp]Godot.StringName MarkPickup/MethodName::OnBodyEntered
      IL_002d: ret
    } // End of method System.Void MarkPickup/MethodName::.cctor()
  } // End of class MarkPickup/MethodName

  .class nested public auto ansi beforefieldinit PropertyName extends [GodotSharp]Godot.Area3D/PropertyName
  {
    .field public static initonly class [GodotSharp]Godot.StringName Worth
    .field public static initonly class [GodotSharp]Godot.StringName _spin
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0xA3E9
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.Area3D/PropertyName::.ctor()
      IL_0006: ret
    } // End of method System.Void MarkPickup/PropertyName::.ctor()
    .method private hidebysig specialname rtspecialname static default void .cctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0xA3F1
      // Code size 31 (0x1F)
      .maxstack 8
      IL_0000: ldstr "Worth"
      IL_0005: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_000a: stsfld class [GodotSharp]Godot.StringName MarkPickup/PropertyName::Worth
      IL_000f: ldstr "_spin"
      IL_0014: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0019: stsfld class [GodotSharp]Godot.StringName MarkPickup/PropertyName::_spin
      IL_001e: ret
    } // End of method System.Void MarkPickup/PropertyName::.cctor()
  } // End of class MarkPickup/PropertyName

  .class nested public auto ansi beforefieldinit SignalName extends [GodotSharp]Godot.Area3D/SignalName
  {
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0xA411
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.Area3D/SignalName::.ctor()
      IL_0006: ret
    } // End of method System.Void MarkPickup/SignalName::.ctor()
  } // End of class MarkPickup/SignalName
} // End of class MarkPickup

.class public auto ansi beforefieldinit Player extends [GodotSharp]Godot.CharacterBody3D
{
  .custom instance void class [GodotSharp]Godot.ScriptPathAttribute::.ctor(string) = ( 01 00 17 72 65 73 3A 2F 2F 73 63 72 69 70 74 73 2F 50 6C 61 79 65 72 2E 63 73 00 00 ) // ...res...scripts.Player.cs..
  .field public single Speed
  .custom instance void class [GodotSharp]Godot.ExportAttribute::.ctor() = ( 01 00 00 00 00 00 00 00 00 00 00 00 00 ) // .............
  .field public single Acceleration
  .custom instance void class [GodotSharp]Godot.ExportAttribute::.ctor() = ( 01 00 00 00 00 00 00 00 00 00 00 00 00 ) // .............
  .field public single TurnSpeed
  .custom instance void class [GodotSharp]Godot.ExportAttribute::.ctor() = ( 01 00 00 00 00 00 00 00 00 00 00 00 00 ) // .............
  .field public single Gravity
  .custom instance void class [GodotSharp]Godot.ExportAttribute::.ctor() = ( 01 00 00 00 00 00 00 00 00 00 00 00 00 ) // .............
  .field public single JumpVelocity
  .custom instance void class [GodotSharp]Godot.ExportAttribute::.ctor() = ( 01 00 00 00 00 00 00 00 00 00 00 00 00 ) // .............
  .field public single VoidY
  .custom instance void class [GodotSharp]Godot.ExportAttribute::.ctor() = ( 01 00 00 00 00 00 00 00 00 00 00 00 00 ) // .............
  .field private class [GodotSharp]Godot.Node3D _camPivot
  .field private valuetype [GodotSharp]Godot.Vector3 _spawn
  .field private bool _jumpPrev
  .field private class [GodotSharp]Godot.Node3D _legL
  .field private class [GodotSharp]Godot.Node3D _legR
  .field private class [GodotSharp]Godot.Node3D _armL
  .field private class [GodotSharp]Godot.Node3D _armR
  .field private class [GodotSharp]Godot.Node3D _torso
  .field private single _walkPhase
  .field private static initonly valuetype [GodotSharp]Godot.Color Cloak
  .field private static initonly valuetype [GodotSharp]Godot.Color Tunic
  .field private static initonly valuetype [GodotSharp]Godot.Color Skin
  .field private static initonly valuetype [GodotSharp]Godot.Color Leather
  .field private static initonly valuetype [GodotSharp]Godot.Color Boot
  .field private static initonly valuetype [GodotSharp]Godot.Color Gold
  .method public hidebysig virtual instance default void _Ready() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x75F4
    // Code size 47 (0x2F)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: call instance void class Player::BuildCollision()
    IL_0006: ldarg.0
    IL_0007: call instance void class Player::BuildBody()
    IL_000c: ldarg.0
    IL_000d: ldarg.0
    IL_000e: ldstr "../CameraRig"
    IL_0013: call [GodotSharp]Godot.NodePath class [GodotSharp]Godot.NodePath::op_Implicit(string)
    IL_0018: call instance !!0 class [GodotSharp]Godot.Node::GetNodeOrNull<class [GodotSharp]Godot.Node3D>(Godot.NodePath)
    IL_001d: stfld class [GodotSharp]Godot.Node3D Player::_camPivot
    IL_0022: ldarg.0
    IL_0023: ldarg.0
    IL_0024: call instance valuetype [GodotSharp]Godot.Vector3 class [GodotSharp]Godot.Node3D::get_GlobalPosition()
    IL_0029: stfld valuetype [GodotSharp]Godot.Vector3 Player::_spawn
    IL_002e: ret
  } // End of method System.Void Player::_Ready()
  .method public hidebysig virtual instance default void _PhysicsProcess(double delta) cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x7624
    // Code size 588 (0x24C)
    .maxstack 5
    .locals init(single V_0, valuetype [GodotSharp]Godot.Vector2 V_1, valuetype [GodotSharp]Godot.Vector2 V_2, valuetype [GodotSharp]Godot.Vector2 V_3, single V_4, valuetype [GodotSharp]Godot.Vector3 V_5, valuetype [GodotSharp]Godot.Vector3 V_6, valuetype [GodotSharp]Godot.Vector3 V_7, valuetype [GodotSharp]Godot.Vector3 V_8, bool V_9, bool V_10, single V_11, single V_12)
    IL_0000: ldarg.1
    IL_0001: conv.r4
    IL_0002: stloc.0
    IL_0003: ldsfld valuetype [GodotSharp]Godot.Vector2 VirtualJoystick::Motion
    IL_0008: stloc.1
    IL_0009: ldstr "move_left"
    IL_000e: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0013: ldstr "move_right"
    IL_0018: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_001d: ldstr "move_forward"
    IL_0022: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0027: ldstr "move_back"
    IL_002c: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0031: ldc.r4 -1
    IL_0036: call valuetype [GodotSharp]Godot.Vector2 class [GodotSharp]Godot.Input::GetVector([GodotSharp]Godot.StringName, [GodotSharp]Godot.StringName, [GodotSharp]Godot.StringName, [GodotSharp]Godot.StringName, single)
    IL_003b: stloc.2
    IL_003c: ldloca.s class V_1
    IL_003e: call instance single class valuetype [GodotSharp]Godot.Vector2::LengthSquared()
    IL_0043: ldloca.s class V_2
    IL_0045: call instance single class valuetype [GodotSharp]Godot.Vector2::LengthSquared()
    IL_004a: bgt.s     IL_004f
    IL_004c: ldloc.2
    IL_004d: br.s     IL_0050
    IL_004f: ldloc.1
    IL_0050: stloc.3
    IL_0051: ldarg.0
    IL_0052: ldfld class [GodotSharp]Godot.Node3D Player::_camPivot
    IL_0057: brtrue.s     IL_0060
    IL_0059: ldc.r4 0
    IL_005e: br.s     IL_0070
    IL_0060: ldarg.0
    IL_0061: ldfld class [GodotSharp]Godot.Node3D Player::_camPivot
    IL_0066: callvirt instance valuetype [GodotSharp]Godot.Vector3 class [GodotSharp]Godot.Node3D::get_Rotation()
    IL_006b: ldfld single valuetype [GodotSharp]Godot.Vector3::Y
    IL_0070: stloc.s class V_4
    IL_0072: ldloca.s class V_5
    IL_0074: ldloc.s class V_4
    IL_0076: call single class [GodotSharp]Godot.Mathf::Sin(single)
    IL_007b: ldc.r4 0
    IL_0080: ldloc.s class V_4
    IL_0082: call single class [GodotSharp]Godot.Mathf::Cos(single)
    IL_0087: call instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_008c: ldloc.s class V_4
    IL_008e: call single class [GodotSharp]Godot.Mathf::Cos(single)
    IL_0093: neg
    IL_0094: ldc.r4 0
    IL_0099: ldloc.s class V_4
    IL_009b: call single class [GodotSharp]Godot.Mathf::Sin(single)
    IL_00a0: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_00a5: ldloc.3
    IL_00a6: ldfld single valuetype [GodotSharp]Godot.Vector2::X
    IL_00ab: call valuetype [GodotSharp]Godot.Vector3 class valuetype [GodotSharp]Godot.Vector3::op_Multiply(valuetype [GodotSharp]Godot.Vector3, single)
    IL_00b0: ldloc.s class V_5
    IL_00b2: ldloc.3
    IL_00b3: ldfld single valuetype [GodotSharp]Godot.Vector2::Y
    IL_00b8: neg
    IL_00b9: call valuetype [GodotSharp]Godot.Vector3 class valuetype [GodotSharp]Godot.Vector3::op_Multiply(valuetype [GodotSharp]Godot.Vector3, single)
    IL_00be: call valuetype [GodotSharp]Godot.Vector3 class valuetype [GodotSharp]Godot.Vector3::op_Addition(valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Vector3)
    IL_00c3: stloc.s class V_6
    IL_00c5: ldloca.s class V_6
    IL_00c7: call instance single class valuetype [GodotSharp]Godot.Vector3::LengthSquared()
    IL_00cc: ldc.r4 1
    IL_00d1: ble.un.s     IL_00dc
    IL_00d3: ldloca.s class V_6
    IL_00d5: call instance valuetype [GodotSharp]Godot.Vector3 class valuetype [GodotSharp]Godot.Vector3::Normalized()
    IL_00da: stloc.s class V_6
    IL_00dc: ldarg.0
    IL_00dd: call instance valuetype [GodotSharp]Godot.Vector3 class [GodotSharp]Godot.CharacterBody3D::get_Velocity()
    IL_00e2: stloc.s class V_7
    IL_00e4: ldloc.s class V_6
    IL_00e6: ldarg.0
    IL_00e7: ldfld single Player::Speed
    IL_00ec: call valuetype [GodotSharp]Godot.Vector3 class valuetype [GodotSharp]Godot.Vector3::op_Multiply(valuetype [GodotSharp]Godot.Vector3, single)
    IL_00f1: stloc.s class V_8
    IL_00f3: ldloca.s class V_7
    IL_00f5: ldloc.s class V_7
    IL_00f7: ldfld single valuetype [GodotSharp]Godot.Vector3::X
    IL_00fc: ldloc.s class V_8
    IL_00fe: ldfld single valuetype [GodotSharp]Godot.Vector3::X
    IL_0103: ldarg.0
    IL_0104: ldfld single Player::Acceleration
    IL_0109: ldarg.0
    IL_010a: ldfld single Player::Speed
    IL_010f: mul
    IL_0110: ldloc.0
    IL_0111: mul
    IL_0112: call single class [GodotSharp]Godot.Mathf::MoveToward(single, single, single)
    IL_0117: stfld single valuetype [GodotSharp]Godot.Vector3::X
    IL_011c: ldloca.s class V_7
    IL_011e: ldloc.s class V_7
    IL_0120: ldfld single valuetype [GodotSharp]Godot.Vector3::Z
    IL_0125: ldloc.s class V_8
    IL_0127: ldfld single valuetype [GodotSharp]Godot.Vector3::Z
    IL_012c: ldarg.0
    IL_012d: ldfld single Player::Acceleration
    IL_0132: ldarg.0
    IL_0133: ldfld single Player::Speed
    IL_0138: mul
    IL_0139: ldloc.0
    IL_013a: mul
    IL_013b: call single class [GodotSharp]Godot.Mathf::MoveToward(single, single, single)
    IL_0140: stfld single valuetype [GodotSharp]Godot.Vector3::Z
    IL_0145: ldarg.0
    IL_0146: call instance bool class [GodotSharp]Godot.CharacterBody3D::IsOnFloor()
    IL_014b: stloc.s class V_9
    IL_014d: ldloc.s class V_9
    IL_014f: brtrue.s     IL_0166
    IL_0151: ldloca.s class V_7
    IL_0153: ldflda single valuetype [GodotSharp]Godot.Vector3::Y
    IL_0158: dup
    IL_0159: ldind.r4
    IL_015a: ldarg.0
    IL_015b: ldfld single Player::Gravity
    IL_0160: ldloc.0
    IL_0161: mul
    IL_0162: sub
    IL_0163: stind.r4
    IL_0164: br.s     IL_0180
    IL_0166: ldloc.s class V_7
    IL_0168: ldfld single valuetype [GodotSharp]Godot.Vector3::Y
    IL_016d: ldc.r4 0
    IL_0172: bge.un.s     IL_0180
    IL_0174: ldloca.s class V_7
    IL_0176: ldc.r4 0
    IL_017b: stfld single valuetype [GodotSharp]Godot.Vector3::Y
    IL_0180: ldsfld bool JumpButton::Pressed
    IL_0185: brtrue.s     IL_0199
    IL_0187: ldstr "jump"
    IL_018c: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0191: ldc.i4.0
    IL_0192: call bool class [GodotSharp]Godot.Input::IsActionPressed([GodotSharp]Godot.StringName, bool)
    IL_0197: br.s     IL_019a
    IL_0199: ldc.i4.1
    IL_019a: stloc.s class V_10
    IL_019c: ldloc.s class V_10
    IL_019e: brfalse.s     IL_01ab
    IL_01a0: ldarg.0
    IL_01a1: ldfld bool Player::_jumpPrev
    IL_01a6: ldc.i4.0
    IL_01a7: ceq
    IL_01a9: br.s     IL_01ac
    IL_01ab: ldc.i4.0
    IL_01ac: ldloc.s class V_9
    IL_01ae: and
    IL_01af: brfalse.s     IL_01be
    IL_01b1: ldloca.s class V_7
    IL_01b3: ldarg.0
    IL_01b4: ldfld single Player::JumpVelocity
    IL_01b9: stfld single valuetype [GodotSharp]Godot.Vector3::Y
    IL_01be: ldarg.0
    IL_01bf: ldloc.s class V_10
    IL_01c1: stfld bool Player::_jumpPrev
    IL_01c6: ldarg.0
    IL_01c7: ldloc.s class V_7
    IL_01c9: call instance void class [GodotSharp]Godot.CharacterBody3D::set_Velocity(valuetype [GodotSharp]Godot.Vector3)
    IL_01ce: ldarg.0
    IL_01cf: call instance bool class [GodotSharp]Godot.CharacterBody3D::MoveAndSlide()
    IL_01d4: pop
    IL_01d5: ldloca.s class V_6
    IL_01d7: call instance single class valuetype [GodotSharp]Godot.Vector3::LengthSquared()
    IL_01dc: ldc.r4 0.01
    IL_01e1: ble.un.s     IL_022b
    IL_01e3: ldloc.s class V_6
    IL_01e5: ldfld single valuetype [GodotSharp]Godot.Vector3::X
    IL_01ea: ldloc.s class V_6
    IL_01ec: ldfld single valuetype [GodotSharp]Godot.Vector3::Z
    IL_01f1: call single class [GodotSharp]Godot.Mathf::Atan2(single, single)
    IL_01f6: stloc.s class V_11
    IL_01f8: ldarg.0
    IL_01f9: call instance valuetype [GodotSharp]Godot.Vector3 class [GodotSharp]Godot.Node3D::get_Rotation()
    IL_01fe: ldfld single valuetype [GodotSharp]Godot.Vector3::Y
    IL_0203: ldloc.s class V_11
    IL_0205: ldarg.0
    IL_0206: ldfld single Player::TurnSpeed
    IL_020b: ldloc.0
    IL_020c: mul
    IL_020d: call single class [GodotSharp]Godot.Mathf::LerpAngle(single, single, single)
    IL_0212: stloc.s class V_12
    IL_0214: ldarg.0
    IL_0215: ldc.r4 0
    IL_021a: ldloc.s class V_12
    IL_021c: ldc.r4 0
    IL_0221: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0226: call instance void class [GodotSharp]Godot.Node3D::set_Rotation(valuetype [GodotSharp]Godot.Vector3)
    IL_022b: ldarg.0
    IL_022c: ldloc.0
    IL_022d: call instance void class Player::Animate(single)
    IL_0232: ldarg.0
    IL_0233: call instance valuetype [GodotSharp]Godot.Vector3 class [GodotSharp]Godot.Node3D::get_GlobalPosition()
    IL_0238: ldfld single valuetype [GodotSharp]Godot.Vector3::Y
    IL_023d: ldarg.0
    IL_023e: ldfld single Player::VoidY
    IL_0243: bge.un.s     IL_024b
    IL_0245: ldarg.0
    IL_0246: call instance void class Player::Respawn()
    IL_024b: ret
  } // End of method System.Void Player::_PhysicsProcess(System.Double)
  .method private hidebysig instance default void Animate(single dt) cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x787C
    // Code size 315 (0x13B)
    .maxstack 6
    .locals init(single V_0, single V_1, single V_2, valuetype [GodotSharp]Godot.Vector2 V_3)
    IL_0000: ldarg.0
    IL_0001: call instance valuetype [GodotSharp]Godot.Vector3 class [GodotSharp]Godot.CharacterBody3D::get_Velocity()
    IL_0006: ldfld single valuetype [GodotSharp]Godot.Vector3::X
    IL_000b: ldarg.0
    IL_000c: call instance valuetype [GodotSharp]Godot.Vector3 class [GodotSharp]Godot.CharacterBody3D::get_Velocity()
    IL_0011: ldfld single valuetype [GodotSharp]Godot.Vector3::Z
    IL_0016: newobj instance void class valuetype [GodotSharp]Godot.Vector2::.ctor(single, single)
    IL_001b: stloc.3
    IL_001c: ldloca.s class V_3
    IL_001e: call instance single class valuetype [GodotSharp]Godot.Vector2::Length()
    IL_0023: stloc.0
    IL_0024: ldloc.0
    IL_0025: ldarg.0
    IL_0026: ldfld single Player::Speed
    IL_002b: div
    IL_002c: ldc.r4 0
    IL_0031: ldc.r4 1
    IL_0036: call single class [GodotSharp]Godot.Mathf::Clamp(single, single, single)
    IL_003b: stloc.1
    IL_003c: ldarg.0
    IL_003d: ldarg.0
    IL_003e: ldfld single Player::_walkPhase
    IL_0043: ldarg.1
    IL_0044: ldc.r4 5
    IL_0049: ldloc.0
    IL_004a: ldc.r4 1.2
    IL_004f: mul
    IL_0050: add
    IL_0051: mul
    IL_0052: add
    IL_0053: stfld single Player::_walkPhase
    IL_0058: ldarg.0
    IL_0059: ldfld single Player::_walkPhase
    IL_005e: call single class [GodotSharp]Godot.Mathf::Sin(single)
    IL_0063: ldloc.1
    IL_0064: mul
    IL_0065: ldc.r4 0.7
    IL_006a: mul
    IL_006b: stloc.2
    IL_006c: ldarg.0
    IL_006d: ldfld class [GodotSharp]Godot.Node3D Player::_legL
    IL_0072: brfalse.s     IL_008f
    IL_0074: ldarg.0
    IL_0075: ldfld class [GodotSharp]Godot.Node3D Player::_legL
    IL_007a: ldloc.2
    IL_007b: ldc.r4 0
    IL_0080: ldc.r4 0
    IL_0085: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_008a: callvirt instance void class [GodotSharp]Godot.Node3D::set_Rotation(valuetype [GodotSharp]Godot.Vector3)
    IL_008f: ldarg.0
    IL_0090: ldfld class [GodotSharp]Godot.Node3D Player::_legR
    IL_0095: brfalse.s     IL_00b3
    IL_0097: ldarg.0
    IL_0098: ldfld class [GodotSharp]Godot.Node3D Player::_legR
    IL_009d: ldloc.2
    IL_009e: neg
    IL_009f: ldc.r4 0
    IL_00a4: ldc.r4 0
    IL_00a9: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_00ae: callvirt instance void class [GodotSharp]Godot.Node3D::set_Rotation(valuetype [GodotSharp]Godot.Vector3)
    IL_00b3: ldarg.0
    IL_00b4: ldfld class [GodotSharp]Godot.Node3D Player::_armL
    IL_00b9: brfalse.s     IL_00d7
    IL_00bb: ldarg.0
    IL_00bc: ldfld class [GodotSharp]Godot.Node3D Player::_armL
    IL_00c1: ldloc.2
    IL_00c2: neg
    IL_00c3: ldc.r4 0
    IL_00c8: ldc.r4 0
    IL_00cd: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_00d2: callvirt instance void class [GodotSharp]Godot.Node3D::set_Rotation(valuetype [GodotSharp]Godot.Vector3)
    IL_00d7: ldarg.0
    IL_00d8: ldfld class [GodotSharp]Godot.Node3D Player::_armR
    IL_00dd: brfalse.s     IL_00fa
    IL_00df: ldarg.0
    IL_00e0: ldfld class [GodotSharp]Godot.Node3D Player::_armR
    IL_00e5: ldloc.2
    IL_00e6: ldc.r4 0
    IL_00eb: ldc.r4 0
    IL_00f0: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_00f5: callvirt instance void class [GodotSharp]Godot.Node3D::set_Rotation(valuetype [GodotSharp]Godot.Vector3)
    IL_00fa: ldarg.0
    IL_00fb: ldfld class [GodotSharp]Godot.Node3D Player::_torso
    IL_0100: brfalse.s     IL_013a
    IL_0102: ldarg.0
    IL_0103: ldfld class [GodotSharp]Godot.Node3D Player::_torso
    IL_0108: ldc.r4 0
    IL_010d: ldc.r4 0.22
    IL_0112: ldarg.0
    IL_0113: ldfld single Player::_walkPhase
    IL_0118: call single class [GodotSharp]Godot.Mathf::Sin(single)
    IL_011d: call single class [GodotSharp]Godot.Mathf::Abs(single)
    IL_0122: ldloc.1
    IL_0123: mul
    IL_0124: ldc.r4 0.05
    IL_0129: mul
    IL_012a: add
    IL_012b: ldc.r4 0
    IL_0130: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0135: callvirt instance void class [GodotSharp]Godot.Node3D::set_Position(valuetype [GodotSharp]Godot.Vector3)
    IL_013a: ret
  } // End of method System.Void Player::Animate(System.Single)
  .method private hidebysig instance default void Respawn() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x79C3
    // Code size 24 (0x18)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: call valuetype [GodotSharp]Godot.Vector3 class valuetype [GodotSharp]Godot.Vector3::get_Zero()
    IL_0006: call instance void class [GodotSharp]Godot.CharacterBody3D::set_Velocity(valuetype [GodotSharp]Godot.Vector3)
    IL_000b: ldarg.0
    IL_000c: ldarg.0
    IL_000d: ldfld valuetype [GodotSharp]Godot.Vector3 Player::_spawn
    IL_0012: call instance void class [GodotSharp]Godot.Node3D::set_GlobalPosition(valuetype [GodotSharp]Godot.Vector3)
    IL_0017: ret
  } // End of method System.Void Player::Respawn()
  .method private hidebysig instance default void BuildCollision() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x79DC
    // Code size 48 (0x30)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: newobj instance void class [GodotSharp]Godot.CollisionShape3D::.ctor()
    IL_0006: dup
    IL_0007: newobj instance void class [GodotSharp]Godot.CapsuleShape3D::.ctor()
    IL_000c: dup
    IL_000d: ldc.r4 0.45
    IL_0012: callvirt instance void class [GodotSharp]Godot.CapsuleShape3D::set_Radius(single)
    IL_0017: dup
    IL_0018: ldc.r4 1.8
    IL_001d: callvirt instance void class [GodotSharp]Godot.CapsuleShape3D::set_Height(single)
    IL_0022: callvirt instance void class [GodotSharp]Godot.CollisionShape3D::set_Shape([GodotSharp]Godot.Shape3D)
    IL_0027: ldc.i4.0
    IL_0028: ldc.i4.0
    IL_0029: conv.i8
    IL_002a: call instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_002f: ret
  } // End of method System.Void Player::BuildCollision()
  .method private hidebysig instance default void BuildBody() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x7A10
    // Code size 1980 (0x7BC)
    .maxstack 7
    .locals init()
    IL_0000: ldarg.0
    IL_0001: newobj instance void class [GodotSharp]Godot.Node3D::.ctor()
    IL_0006: dup
    IL_0007: ldc.r4 0
    IL_000c: ldc.r4 0.22
    IL_0011: ldc.r4 0
    IL_0016: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_001b: callvirt instance void class [GodotSharp]Godot.Node3D::set_Position(valuetype [GodotSharp]Godot.Vector3)
    IL_0020: stfld class [GodotSharp]Godot.Node3D Player::_torso
    IL_0025: ldarg.0
    IL_0026: ldarg.0
    IL_0027: ldfld class [GodotSharp]Godot.Node3D Player::_torso
    IL_002c: ldc.i4.0
    IL_002d: ldc.i4.0
    IL_002e: conv.i8
    IL_002f: call instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0034: ldarg.0
    IL_0035: ldfld class [GodotSharp]Godot.Node3D Player::_torso
    IL_003a: newobj instance void class [GodotSharp]Godot.BoxMesh::.ctor()
    IL_003f: dup
    IL_0040: ldc.r4 0.5
    IL_0045: ldc.r4 0.72
    IL_004a: ldc.r4 0.3
    IL_004f: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0054: callvirt instance void class [GodotSharp]Godot.BoxMesh::set_Size(valuetype [GodotSharp]Godot.Vector3)
    IL_0059: ldc.r4 0
    IL_005e: ldc.r4 0
    IL_0063: ldc.r4 0
    IL_0068: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_006d: ldsfld valuetype [GodotSharp]Godot.Color Player::Tunic
    IL_0072: ldc.r4 0.85
    IL_0077: ldc.r4 0
    IL_007c: call [GodotSharp]Godot.MeshInstance3D class Player::Mesh([GodotSharp]Godot.Mesh, valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Color, single, single)
    IL_0081: ldc.i4.0
    IL_0082: ldc.i4.0
    IL_0083: conv.i8
    IL_0084: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0089: ldarg.0
    IL_008a: ldfld class [GodotSharp]Godot.Node3D Player::_torso
    IL_008f: newobj instance void class [GodotSharp]Godot.BoxMesh::.ctor()
    IL_0094: dup
    IL_0095: ldc.r4 0.56
    IL_009a: ldc.r4 0.74
    IL_009f: ldc.r4 0.16
    IL_00a4: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_00a9: callvirt instance void class [GodotSharp]Godot.BoxMesh::set_Size(valuetype [GodotSharp]Godot.Vector3)
    IL_00ae: ldc.r4 0
    IL_00b3: ldc.r4 0.02
    IL_00b8: ldc.r4 -0.16
    IL_00bd: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_00c2: ldsfld valuetype [GodotSharp]Godot.Color Player::Cloak
    IL_00c7: ldc.r4 0.95
    IL_00cc: ldc.r4 0
    IL_00d1: call [GodotSharp]Godot.MeshInstance3D class Player::Mesh([GodotSharp]Godot.Mesh, valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Color, single, single)
    IL_00d6: ldc.i4.0
    IL_00d7: ldc.i4.0
    IL_00d8: conv.i8
    IL_00d9: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_00de: ldarg.0
    IL_00df: ldfld class [GodotSharp]Godot.Node3D Player::_torso
    IL_00e4: newobj instance void class [GodotSharp]Godot.BoxMesh::.ctor()
    IL_00e9: dup
    IL_00ea: ldc.r4 0.64
    IL_00ef: ldc.r4 0.2
    IL_00f4: ldc.r4 0.34
    IL_00f9: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_00fe: callvirt instance void class [GodotSharp]Godot.BoxMesh::set_Size(valuetype [GodotSharp]Godot.Vector3)
    IL_0103: ldc.r4 0
    IL_0108: ldc.r4 0.31
    IL_010d: ldc.r4 0
    IL_0112: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0117: ldsfld valuetype [GodotSharp]Godot.Color Player::Cloak
    IL_011c: ldc.r4 0.95
    IL_0121: ldc.r4 0
    IL_0126: call [GodotSharp]Godot.MeshInstance3D class Player::Mesh([GodotSharp]Godot.Mesh, valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Color, single, single)
    IL_012b: ldc.i4.0
    IL_012c: ldc.i4.0
    IL_012d: conv.i8
    IL_012e: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0133: ldarg.0
    IL_0134: ldfld class [GodotSharp]Godot.Node3D Player::_torso
    IL_0139: newobj instance void class [GodotSharp]Godot.BoxMesh::.ctor()
    IL_013e: dup
    IL_013f: ldc.r4 0.54
    IL_0144: ldc.r4 0.12
    IL_0149: ldc.r4 0.33
    IL_014e: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0153: callvirt instance void class [GodotSharp]Godot.BoxMesh::set_Size(valuetype [GodotSharp]Godot.Vector3)
    IL_0158: ldc.r4 0
    IL_015d: ldc.r4 -0.26
    IL_0162: ldc.r4 0
    IL_0167: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_016c: ldsfld valuetype [GodotSharp]Godot.Color Player::Leather
    IL_0171: ldc.r4 0.6
    IL_0176: ldc.r4 0
    IL_017b: call [GodotSharp]Godot.MeshInstance3D class Player::Mesh([GodotSharp]Godot.Mesh, valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Color, single, single)
    IL_0180: ldc.i4.0
    IL_0181: ldc.i4.0
    IL_0182: conv.i8
    IL_0183: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0188: ldarg.0
    IL_0189: ldfld class [GodotSharp]Godot.Node3D Player::_torso
    IL_018e: newobj instance void class [GodotSharp]Godot.BoxMesh::.ctor()
    IL_0193: dup
    IL_0194: ldc.r4 0.12
    IL_0199: ldc.r4 0.12
    IL_019e: ldc.r4 0.34
    IL_01a3: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_01a8: callvirt instance void class [GodotSharp]Godot.BoxMesh::set_Size(valuetype [GodotSharp]Godot.Vector3)
    IL_01ad: ldc.r4 0
    IL_01b2: ldc.r4 -0.26
    IL_01b7: ldc.r4 0
    IL_01bc: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_01c1: ldsfld valuetype [GodotSharp]Godot.Color Player::Gold
    IL_01c6: ldc.r4 0.4
    IL_01cb: ldc.r4 0.25
    IL_01d0: call [GodotSharp]Godot.MeshInstance3D class Player::Mesh([GodotSharp]Godot.Mesh, valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Color, single, single)
    IL_01d5: ldc.i4.0
    IL_01d6: ldc.i4.0
    IL_01d7: conv.i8
    IL_01d8: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_01dd: ldarg.0
    IL_01de: ldfld class [GodotSharp]Godot.Node3D Player::_torso
    IL_01e3: newobj instance void class [GodotSharp]Godot.BoxMesh::.ctor()
    IL_01e8: dup
    IL_01e9: ldc.r4 0.1
    IL_01ee: ldc.r4 0.78
    IL_01f3: ldc.r4 0.33
    IL_01f8: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_01fd: callvirt instance void class [GodotSharp]Godot.BoxMesh::set_Size(valuetype [GodotSharp]Godot.Vector3)
    IL_0202: ldc.r4 -0.12
    IL_0207: ldc.r4 0.02
    IL_020c: ldc.r4 0
    IL_0211: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0216: ldsfld valuetype [GodotSharp]Godot.Color Player::Leather
    IL_021b: ldc.r4 0.6
    IL_0220: ldc.r4 0
    IL_0225: call [GodotSharp]Godot.MeshInstance3D class Player::Mesh([GodotSharp]Godot.Mesh, valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Color, single, single)
    IL_022a: ldc.i4.0
    IL_022b: ldc.i4.0
    IL_022c: conv.i8
    IL_022d: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0232: ldarg.0
    IL_0233: ldfld class [GodotSharp]Godot.Node3D Player::_torso
    IL_0238: newobj instance void class [GodotSharp]Godot.CylinderMesh::.ctor()
    IL_023d: dup
    IL_023e: ldc.r4 0.08
    IL_0243: callvirt instance void class [GodotSharp]Godot.CylinderMesh::set_TopRadius(single)
    IL_0248: dup
    IL_0249: ldc.r4 0.09
    IL_024e: callvirt instance void class [GodotSharp]Godot.CylinderMesh::set_BottomRadius(single)
    IL_0253: dup
    IL_0254: ldc.r4 0.12
    IL_0259: callvirt instance void class [GodotSharp]Godot.CylinderMesh::set_Height(single)
    IL_025e: ldc.r4 0
    IL_0263: ldc.r4 0.44
    IL_0268: ldc.r4 0
    IL_026d: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0272: ldsfld valuetype [GodotSharp]Godot.Color Player::Skin
    IL_0277: ldc.r4 0.7
    IL_027c: ldc.r4 0
    IL_0281: call [GodotSharp]Godot.MeshInstance3D class Player::Mesh([GodotSharp]Godot.Mesh, valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Color, single, single)
    IL_0286: ldc.i4.0
    IL_0287: ldc.i4.0
    IL_0288: conv.i8
    IL_0289: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_028e: ldarg.0
    IL_028f: ldfld class [GodotSharp]Godot.Node3D Player::_torso
    IL_0294: newobj instance void class [GodotSharp]Godot.SphereMesh::.ctor()
    IL_0299: dup
    IL_029a: ldc.r4 0.2
    IL_029f: callvirt instance void class [GodotSharp]Godot.SphereMesh::set_Radius(single)
    IL_02a4: dup
    IL_02a5: ldc.r4 0.4
    IL_02aa: callvirt instance void class [GodotSharp]Godot.SphereMesh::set_Height(single)
    IL_02af: ldc.r4 0
    IL_02b4: ldc.r4 0.62
    IL_02b9: ldc.r4 0
    IL_02be: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_02c3: ldsfld valuetype [GodotSharp]Godot.Color Player::Skin
    IL_02c8: ldc.r4 0.6
    IL_02cd: ldc.r4 0
    IL_02d2: call [GodotSharp]Godot.MeshInstance3D class Player::Mesh([GodotSharp]Godot.Mesh, valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Color, single, single)
    IL_02d7: ldc.i4.0
    IL_02d8: ldc.i4.0
    IL_02d9: conv.i8
    IL_02da: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_02df: ldarg.0
    IL_02e0: ldfld class [GodotSharp]Godot.Node3D Player::_torso
    IL_02e5: newobj instance void class [GodotSharp]Godot.SphereMesh::.ctor()
    IL_02ea: dup
    IL_02eb: ldc.r4 0.26
    IL_02f0: callvirt instance void class [GodotSharp]Godot.SphereMesh::set_Radius(single)
    IL_02f5: dup
    IL_02f6: ldc.r4 0.34
    IL_02fb: callvirt instance void class [GodotSharp]Godot.SphereMesh::set_Height(single)
    IL_0300: ldc.r4 0
    IL_0305: ldc.r4 0.62
    IL_030a: ldc.r4 -0.14
    IL_030f: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0314: ldsfld valuetype [GodotSharp]Godot.Color Player::Cloak
    IL_0319: ldc.r4 0.95
    IL_031e: ldc.r4 0
    IL_0323: call [GodotSharp]Godot.MeshInstance3D class Player::Mesh([GodotSharp]Godot.Mesh, valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Color, single, single)
    IL_0328: ldc.i4.0
    IL_0329: ldc.i4.0
    IL_032a: conv.i8
    IL_032b: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0330: ldarg.0
    IL_0331: ldfld class [GodotSharp]Godot.Node3D Player::_torso
    IL_0336: newobj instance void class [GodotSharp]Godot.BoxMesh::.ctor()
    IL_033b: dup
    IL_033c: ldc.r4 0.26
    IL_0341: ldc.r4 0.12
    IL_0346: ldc.r4 0.22
    IL_034b: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0350: callvirt instance void class [GodotSharp]Godot.BoxMesh::set_Size(valuetype [GodotSharp]Godot.Vector3)
    IL_0355: ldc.r4 0
    IL_035a: ldc.r4 0.47
    IL_035f: ldc.r4 0.05
    IL_0364: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0369: ldc.r4 0.52
    IL_036e: ldc.r4 0.4
    IL_0373: ldc.r4 0.28
    IL_0378: ldc.r4 1
    IL_037d: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_0382: ldc.r4 0.8
    IL_0387: ldc.r4 0
    IL_038c: call [GodotSharp]Godot.MeshInstance3D class Player::Mesh([GodotSharp]Godot.Mesh, valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Color, single, single)
    IL_0391: ldc.i4.0
    IL_0392: ldc.i4.0
    IL_0393: conv.i8
    IL_0394: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0399: ldarg.0
    IL_039a: ldfld class [GodotSharp]Godot.Node3D Player::_torso
    IL_039f: newobj instance void class [GodotSharp]Godot.BoxMesh::.ctor()
    IL_03a4: dup
    IL_03a5: ldc.r4 0.045
    IL_03aa: ldc.r4 0.035
    IL_03af: ldc.r4 0.02
    IL_03b4: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_03b9: callvirt instance void class [GodotSharp]Godot.BoxMesh::set_Size(valuetype [GodotSharp]Godot.Vector3)
    IL_03be: ldc.r4 -0.07
    IL_03c3: ldc.r4 0.63
    IL_03c8: ldc.r4 0.19
    IL_03cd: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_03d2: ldc.r4 0.15
    IL_03d7: ldc.r4 0.12
    IL_03dc: ldc.r4 0.1
    IL_03e1: ldc.r4 1
    IL_03e6: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_03eb: ldc.r4 0.5
    IL_03f0: ldc.r4 0
    IL_03f5: call [GodotSharp]Godot.MeshInstance3D class Player::Mesh([GodotSharp]Godot.Mesh, valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Color, single, single)
    IL_03fa: ldc.i4.0
    IL_03fb: ldc.i4.0
    IL_03fc: conv.i8
    IL_03fd: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0402: ldarg.0
    IL_0403: ldfld class [GodotSharp]Godot.Node3D Player::_torso
    IL_0408: newobj instance void class [GodotSharp]Godot.BoxMesh::.ctor()
    IL_040d: dup
    IL_040e: ldc.r4 0.045
    IL_0413: ldc.r4 0.035
    IL_0418: ldc.r4 0.02
    IL_041d: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0422: callvirt instance void class [GodotSharp]Godot.BoxMesh::set_Size(valuetype [GodotSharp]Godot.Vector3)
    IL_0427: ldc.r4 0.07
    IL_042c: ldc.r4 0.63
    IL_0431: ldc.r4 0.19
    IL_0436: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_043b: ldc.r4 0.15
    IL_0440: ldc.r4 0.12
    IL_0445: ldc.r4 0.1
    IL_044a: ldc.r4 1
    IL_044f: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_0454: ldc.r4 0.5
    IL_0459: ldc.r4 0
    IL_045e: call [GodotSharp]Godot.MeshInstance3D class Player::Mesh([GodotSharp]Godot.Mesh, valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Color, single, single)
    IL_0463: ldc.i4.0
    IL_0464: ldc.i4.0
    IL_0465: conv.i8
    IL_0466: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_046b: ldarg.0
    IL_046c: ldfld class [GodotSharp]Godot.Node3D Player::_torso
    IL_0471: newobj instance void class [GodotSharp]Godot.BoxMesh::.ctor()
    IL_0476: dup
    IL_0477: ldc.r4 0.26
    IL_047c: ldc.r4 0.28
    IL_0481: ldc.r4 0.16
    IL_0486: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_048b: callvirt instance void class [GodotSharp]Godot.BoxMesh::set_Size(valuetype [GodotSharp]Godot.Vector3)
    IL_0490: ldc.r4 0.32
    IL_0495: ldc.r4 -0.26
    IL_049a: ldc.r4 0.06
    IL_049f: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_04a4: ldsfld valuetype [GodotSharp]Godot.Color Player::Leather
    IL_04a9: ldc.r4 0.7
    IL_04ae: ldc.r4 0
    IL_04b3: call [GodotSharp]Godot.MeshInstance3D class Player::Mesh([GodotSharp]Godot.Mesh, valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Color, single, single)
    IL_04b8: ldc.i4.0
    IL_04b9: ldc.i4.0
    IL_04ba: conv.i8
    IL_04bb: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_04c0: ldarg.0
    IL_04c1: ldfld class [GodotSharp]Godot.Node3D Player::_torso
    IL_04c6: newobj instance void class [GodotSharp]Godot.BoxMesh::.ctor()
    IL_04cb: dup
    IL_04cc: ldc.r4 0.28
    IL_04d1: ldc.r4 0.08
    IL_04d6: ldc.r4 0.17
    IL_04db: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_04e0: callvirt instance void class [GodotSharp]Godot.BoxMesh::set_Size(valuetype [GodotSharp]Godot.Vector3)
    IL_04e5: ldc.r4 0.32
    IL_04ea: ldc.r4 -0.14
    IL_04ef: ldc.r4 0.06
    IL_04f4: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_04f9: ldc.r4 0.24
    IL_04fe: ldc.r4 0.16
    IL_0503: ldc.r4 0.09
    IL_0508: ldc.r4 1
    IL_050d: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_0512: ldc.r4 0.7
    IL_0517: ldc.r4 0
    IL_051c: call [GodotSharp]Godot.MeshInstance3D class Player::Mesh([GodotSharp]Godot.Mesh, valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Color, single, single)
    IL_0521: ldc.i4.0
    IL_0522: ldc.i4.0
    IL_0523: conv.i8
    IL_0524: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0529: ldarg.0
    IL_052a: ldarg.0
    IL_052b: ldc.r4 -0.36
    IL_0530: ldc.r4 0.3
    IL_0535: ldc.r4 0
    IL_053a: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_053f: ldc.r4 0.15
    IL_0544: ldc.r4 0.6
    IL_0549: ldc.r4 0.17
    IL_054e: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0553: ldc.r4 0.3
    IL_0558: ldsfld valuetype [GodotSharp]Godot.Color Player::Cloak
    IL_055d: call instance [GodotSharp]Godot.Node3D class Player::Limb3(valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Vector3, single, valuetype [GodotSharp]Godot.Color)
    IL_0562: stfld class [GodotSharp]Godot.Node3D Player::_armL
    IL_0567: ldarg.0
    IL_0568: ldarg.0
    IL_0569: ldc.r4 0.36
    IL_056e: ldc.r4 0.3
    IL_0573: ldc.r4 0
    IL_0578: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_057d: ldc.r4 0.15
    IL_0582: ldc.r4 0.6
    IL_0587: ldc.r4 0.17
    IL_058c: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0591: ldc.r4 0.3
    IL_0596: ldsfld valuetype [GodotSharp]Godot.Color Player::Cloak
    IL_059b: call instance [GodotSharp]Godot.Node3D class Player::Limb3(valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Vector3, single, valuetype [GodotSharp]Godot.Color)
    IL_05a0: stfld class [GodotSharp]Godot.Node3D Player::_armR
    IL_05a5: ldarg.0
    IL_05a6: ldfld class [GodotSharp]Godot.Node3D Player::_torso
    IL_05ab: ldarg.0
    IL_05ac: ldfld class [GodotSharp]Godot.Node3D Player::_armL
    IL_05b1: ldc.i4.0
    IL_05b2: ldc.i4.0
    IL_05b3: conv.i8
    IL_05b4: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_05b9: ldarg.0
    IL_05ba: ldfld class [GodotSharp]Godot.Node3D Player::_torso
    IL_05bf: ldarg.0
    IL_05c0: ldfld class [GodotSharp]Godot.Node3D Player::_armR
    IL_05c5: ldc.i4.0
    IL_05c6: ldc.i4.0
    IL_05c7: conv.i8
    IL_05c8: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_05cd: ldarg.0
    IL_05ce: ldfld class [GodotSharp]Godot.Node3D Player::_armL
    IL_05d3: newobj instance void class [GodotSharp]Godot.BoxMesh::.ctor()
    IL_05d8: dup
    IL_05d9: ldc.r4 0.14
    IL_05de: ldc.r4 0.14
    IL_05e3: ldc.r4 0.16
    IL_05e8: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_05ed: callvirt instance void class [GodotSharp]Godot.BoxMesh::set_Size(valuetype [GodotSharp]Godot.Vector3)
    IL_05f2: ldc.r4 0
    IL_05f7: ldc.r4 -0.58
    IL_05fc: ldc.r4 0
    IL_0601: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0606: ldsfld valuetype [GodotSharp]Godot.Color Player::Skin
    IL_060b: ldc.r4 0.6
    IL_0610: ldc.r4 0
    IL_0615: call [GodotSharp]Godot.MeshInstance3D class Player::Mesh([GodotSharp]Godot.Mesh, valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Color, single, single)
    IL_061a: ldc.i4.0
    IL_061b: ldc.i4.0
    IL_061c: conv.i8
    IL_061d: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0622: ldarg.0
    IL_0623: ldfld class [GodotSharp]Godot.Node3D Player::_armR
    IL_0628: newobj instance void class [GodotSharp]Godot.BoxMesh::.ctor()
    IL_062d: dup
    IL_062e: ldc.r4 0.14
    IL_0633: ldc.r4 0.14
    IL_0638: ldc.r4 0.16
    IL_063d: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0642: callvirt instance void class [GodotSharp]Godot.BoxMesh::set_Size(valuetype [GodotSharp]Godot.Vector3)
    IL_0647: ldc.r4 0
    IL_064c: ldc.r4 -0.58
    IL_0651: ldc.r4 0
    IL_0656: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_065b: ldsfld valuetype [GodotSharp]Godot.Color Player::Skin
    IL_0660: ldc.r4 0.6
    IL_0665: ldc.r4 0
    IL_066a: call [GodotSharp]Godot.MeshInstance3D class Player::Mesh([GodotSharp]Godot.Mesh, valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Color, single, single)
    IL_066f: ldc.i4.0
    IL_0670: ldc.i4.0
    IL_0671: conv.i8
    IL_0672: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0677: ldarg.0
    IL_0678: ldarg.0
    IL_0679: ldc.r4 -0.14
    IL_067e: ldc.r4 -0.14
    IL_0683: ldc.r4 0
    IL_0688: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_068d: ldc.r4 0.2
    IL_0692: ldc.r4 0.66
    IL_0697: ldc.r4 0.22
    IL_069c: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_06a1: ldc.r4 0.33
    IL_06a6: ldsfld valuetype [GodotSharp]Godot.Color Player::Leather
    IL_06ab: call instance [GodotSharp]Godot.Node3D class Player::Limb3(valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Vector3, single, valuetype [GodotSharp]Godot.Color)
    IL_06b0: stfld class [GodotSharp]Godot.Node3D Player::_legL
    IL_06b5: ldarg.0
    IL_06b6: ldarg.0
    IL_06b7: ldc.r4 0.14
    IL_06bc: ldc.r4 -0.14
    IL_06c1: ldc.r4 0
    IL_06c6: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_06cb: ldc.r4 0.2
    IL_06d0: ldc.r4 0.66
    IL_06d5: ldc.r4 0.22
    IL_06da: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_06df: ldc.r4 0.33
    IL_06e4: ldsfld valuetype [GodotSharp]Godot.Color Player::Leather
    IL_06e9: call instance [GodotSharp]Godot.Node3D class Player::Limb3(valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Vector3, single, valuetype [GodotSharp]Godot.Color)
    IL_06ee: stfld class [GodotSharp]Godot.Node3D Player::_legR
    IL_06f3: ldarg.0
    IL_06f4: ldarg.0
    IL_06f5: ldfld class [GodotSharp]Godot.Node3D Player::_legL
    IL_06fa: ldc.i4.0
    IL_06fb: ldc.i4.0
    IL_06fc: conv.i8
    IL_06fd: call instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0702: ldarg.0
    IL_0703: ldarg.0
    IL_0704: ldfld class [GodotSharp]Godot.Node3D Player::_legR
    IL_0709: ldc.i4.0
    IL_070a: ldc.i4.0
    IL_070b: conv.i8
    IL_070c: call instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0711: ldarg.0
    IL_0712: ldfld class [GodotSharp]Godot.Node3D Player::_legL
    IL_0717: newobj instance void class [GodotSharp]Godot.BoxMesh::.ctor()
    IL_071c: dup
    IL_071d: ldc.r4 0.22
    IL_0722: ldc.r4 0.14
    IL_0727: ldc.r4 0.34
    IL_072c: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0731: callvirt instance void class [GodotSharp]Godot.BoxMesh::set_Size(valuetype [GodotSharp]Godot.Vector3)
    IL_0736: ldc.r4 0
    IL_073b: ldc.r4 -0.62
    IL_0740: ldc.r4 0.06
    IL_0745: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_074a: ldsfld valuetype [GodotSharp]Godot.Color Player::Boot
    IL_074f: ldc.r4 0.7
    IL_0754: ldc.r4 0
    IL_0759: call [GodotSharp]Godot.MeshInstance3D class Player::Mesh([GodotSharp]Godot.Mesh, valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Color, single, single)
    IL_075e: ldc.i4.0
    IL_075f: ldc.i4.0
    IL_0760: conv.i8
    IL_0761: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0766: ldarg.0
    IL_0767: ldfld class [GodotSharp]Godot.Node3D Player::_legR
    IL_076c: newobj instance void class [GodotSharp]Godot.BoxMesh::.ctor()
    IL_0771: dup
    IL_0772: ldc.r4 0.22
    IL_0777: ldc.r4 0.14
    IL_077c: ldc.r4 0.34
    IL_0781: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_0786: callvirt instance void class [GodotSharp]Godot.BoxMesh::set_Size(valuetype [GodotSharp]Godot.Vector3)
    IL_078b: ldc.r4 0
    IL_0790: ldc.r4 -0.62
    IL_0795: ldc.r4 0.06
    IL_079a: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_079f: ldsfld valuetype [GodotSharp]Godot.Color Player::Boot
    IL_07a4: ldc.r4 0.7
    IL_07a9: ldc.r4 0
    IL_07ae: call [GodotSharp]Godot.MeshInstance3D class Player::Mesh([GodotSharp]Godot.Mesh, valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Color, single, single)
    IL_07b3: ldc.i4.0
    IL_07b4: ldc.i4.0
    IL_07b5: conv.i8
    IL_07b6: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_07bb: ret
  } // End of method System.Void Player::BuildBody()
  .method private hidebysig instance default [GodotSharp]Godot.Node3D Limb3(valuetype [GodotSharp]Godot.Vector3 pivot, valuetype [GodotSharp]Godot.Vector3 size, single dropHalf, valuetype [GodotSharp]Godot.Color color) cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x81D8
    // Code size 68 (0x44)
    .maxstack 7
    .locals init()
    IL_0000: newobj instance void class [GodotSharp]Godot.Node3D::.ctor()
    IL_0005: dup
    IL_0006: ldarg.1
    IL_0007: callvirt instance void class [GodotSharp]Godot.Node3D::set_Position(valuetype [GodotSharp]Godot.Vector3)
    IL_000c: dup
    IL_000d: newobj instance void class [GodotSharp]Godot.BoxMesh::.ctor()
    IL_0012: dup
    IL_0013: ldarg.2
    IL_0014: callvirt instance void class [GodotSharp]Godot.BoxMesh::set_Size(valuetype [GodotSharp]Godot.Vector3)
    IL_0019: ldc.r4 0
    IL_001e: ldarg.3
    IL_001f: neg
    IL_0020: ldc.r4 0
    IL_0025: newobj instance void class valuetype [GodotSharp]Godot.Vector3::.ctor(single, single, single)
    IL_002a: ldarg.s class color
    IL_002c: ldc.r4 0.85
    IL_0031: ldc.r4 0
    IL_0036: call [GodotSharp]Godot.MeshInstance3D class Player::Mesh([GodotSharp]Godot.Mesh, valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Color, single, single)
    IL_003b: ldc.i4.0
    IL_003c: ldc.i4.0
    IL_003d: conv.i8
    IL_003e: callvirt instance void class [GodotSharp]Godot.Node::AddChild([GodotSharp]Godot.Node, bool, valuetype [GodotSharp]Godot.Node/InternalMode)
    IL_0043: ret
  } // End of method Godot.Node3D Player::Limb3(Godot.Vector3,Godot.Vector3,System.Single,Godot.Color)
  .method private hidebysig static default [GodotSharp]Godot.MeshInstance3D Mesh(class [GodotSharp]Godot.Mesh mesh, valuetype [GodotSharp]Godot.Vector3 pos, valuetype [GodotSharp]Godot.Color color, single rough, single glow) cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x8228
    // Code size 90 (0x5A)
    .maxstack 4
    .locals init(class [GodotSharp]Godot.StandardMaterial3D V_0)
    IL_0000: newobj instance void class [GodotSharp]Godot.MeshInstance3D::.ctor()
    IL_0005: dup
    IL_0006: ldarg.0
    IL_0007: callvirt instance void class [GodotSharp]Godot.MeshInstance3D::set_Mesh([GodotSharp]Godot.Mesh)
    IL_000c: dup
    IL_000d: ldarg.1
    IL_000e: callvirt instance void class [GodotSharp]Godot.Node3D::set_Position(valuetype [GodotSharp]Godot.Vector3)
    IL_0013: newobj instance void class [GodotSharp]Godot.StandardMaterial3D::.ctor()
    IL_0018: dup
    IL_0019: ldarg.2
    IL_001a: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_AlbedoColor(valuetype [GodotSharp]Godot.Color)
    IL_001f: dup
    IL_0020: ldarg.3
    IL_0021: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_Roughness(single)
    IL_0026: dup
    IL_0027: ldc.r4 0.1
    IL_002c: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_Metallic(single)
    IL_0031: stloc.0
    IL_0032: ldarg.s class glow
    IL_0034: ldc.r4 0
    IL_0039: ble.un.s     IL_0051
    IL_003b: ldloc.0
    IL_003c: ldc.i4.1
    IL_003d: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_EmissionEnabled(bool)
    IL_0042: ldloc.0
    IL_0043: ldarg.2
    IL_0044: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_Emission(valuetype [GodotSharp]Godot.Color)
    IL_0049: ldloc.0
    IL_004a: ldarg.s class glow
    IL_004c: callvirt instance void class [GodotSharp]Godot.BaseMaterial3D::set_EmissionEnergyMultiplier(single)
    IL_0051: dup
    IL_0052: ldc.i4.0
    IL_0053: ldloc.0
    IL_0054: callvirt instance void class [GodotSharp]Godot.MeshInstance3D::SetSurfaceOverrideMaterial(int32, [GodotSharp]Godot.Material)
    IL_0059: ret
  } // End of method Godot.MeshInstance3D Player::Mesh(Godot.Mesh,Godot.Vector3,Godot.Color,System.Single,System.Single)
  .method hidebysig static default [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo> GetGodotMethodList() cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x8290
    // Code size 801 (0x321)
    .maxstack 14
    .locals init()
    IL_0000: ldc.i4.8
    IL_0001: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::.ctor(int32)
    IL_0006: dup
    IL_0007: ldsfld class [GodotSharp]Godot.StringName Player/MethodName::_Ready
    IL_000c: ldc.i4.0
    IL_000d: conv.i8
    IL_000e: ldstr ""
    IL_0013: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0018: ldc.i4.0
    IL_0019: conv.i8
    IL_001a: ldstr ""
    IL_001f: ldc.i4.6
    IL_0020: conv.i8
    IL_0021: ldc.i4.0
    IL_0022: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0027: ldc.i4.1
    IL_0028: conv.i8
    IL_0029: ldnull
    IL_002a: ldnull
    IL_002b: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_0030: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_0035: dup
    IL_0036: ldsfld class [GodotSharp]Godot.StringName Player/MethodName::_PhysicsProcess
    IL_003b: ldc.i4.0
    IL_003c: conv.i8
    IL_003d: ldstr ""
    IL_0042: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0047: ldc.i4.0
    IL_0048: conv.i8
    IL_0049: ldstr ""
    IL_004e: ldc.i4.6
    IL_004f: conv.i8
    IL_0050: ldc.i4.0
    IL_0051: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0056: ldc.i4.1
    IL_0057: conv.i8
    IL_0058: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_005d: dup
    IL_005e: ldc.i4.3
    IL_005f: conv.i8
    IL_0060: ldstr "delta"
    IL_0065: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_006a: ldc.i4.0
    IL_006b: conv.i8
    IL_006c: ldstr ""
    IL_0071: ldc.i4.6
    IL_0072: conv.i8
    IL_0073: ldc.i4.0
    IL_0074: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0079: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_007e: ldnull
    IL_007f: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_0084: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_0089: dup
    IL_008a: ldsfld class [GodotSharp]Godot.StringName Player/MethodName::Animate
    IL_008f: ldc.i4.0
    IL_0090: conv.i8
    IL_0091: ldstr ""
    IL_0096: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_009b: ldc.i4.0
    IL_009c: conv.i8
    IL_009d: ldstr ""
    IL_00a2: ldc.i4.6
    IL_00a3: conv.i8
    IL_00a4: ldc.i4.0
    IL_00a5: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_00aa: ldc.i4.1
    IL_00ab: conv.i8
    IL_00ac: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_00b1: dup
    IL_00b2: ldc.i4.3
    IL_00b3: conv.i8
    IL_00b4: ldstr "dt"
    IL_00b9: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_00be: ldc.i4.0
    IL_00bf: conv.i8
    IL_00c0: ldstr ""
    IL_00c5: ldc.i4.6
    IL_00c6: conv.i8
    IL_00c7: ldc.i4.0
    IL_00c8: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_00cd: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_00d2: ldnull
    IL_00d3: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_00d8: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_00dd: dup
    IL_00de: ldsfld class [GodotSharp]Godot.StringName Player/MethodName::Respawn
    IL_00e3: ldc.i4.0
    IL_00e4: conv.i8
    IL_00e5: ldstr ""
    IL_00ea: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_00ef: ldc.i4.0
    IL_00f0: conv.i8
    IL_00f1: ldstr ""
    IL_00f6: ldc.i4.6
    IL_00f7: conv.i8
    IL_00f8: ldc.i4.0
    IL_00f9: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_00fe: ldc.i4.1
    IL_00ff: conv.i8
    IL_0100: ldnull
    IL_0101: ldnull
    IL_0102: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_0107: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_010c: dup
    IL_010d: ldsfld class [GodotSharp]Godot.StringName Player/MethodName::BuildCollision
    IL_0112: ldc.i4.0
    IL_0113: conv.i8
    IL_0114: ldstr ""
    IL_0119: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_011e: ldc.i4.0
    IL_011f: conv.i8
    IL_0120: ldstr ""
    IL_0125: ldc.i4.6
    IL_0126: conv.i8
    IL_0127: ldc.i4.0
    IL_0128: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_012d: ldc.i4.1
    IL_012e: conv.i8
    IL_012f: ldnull
    IL_0130: ldnull
    IL_0131: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_0136: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_013b: dup
    IL_013c: ldsfld class [GodotSharp]Godot.StringName Player/MethodName::BuildBody
    IL_0141: ldc.i4.0
    IL_0142: conv.i8
    IL_0143: ldstr ""
    IL_0148: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_014d: ldc.i4.0
    IL_014e: conv.i8
    IL_014f: ldstr ""
    IL_0154: ldc.i4.6
    IL_0155: conv.i8
    IL_0156: ldc.i4.0
    IL_0157: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_015c: ldc.i4.1
    IL_015d: conv.i8
    IL_015e: ldnull
    IL_015f: ldnull
    IL_0160: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_0165: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_016a: dup
    IL_016b: ldsfld class [GodotSharp]Godot.StringName Player/MethodName::Limb3
    IL_0170: ldc.i4.s 24
    IL_0172: conv.i8
    IL_0173: ldstr ""
    IL_0178: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_017d: ldc.i4.0
    IL_017e: conv.i8
    IL_017f: ldstr ""
    IL_0184: ldc.i4.6
    IL_0185: conv.i8
    IL_0186: ldstr "Node3D"
    IL_018b: newobj instance void class [GodotSharp]Godot.StringName::.ctor(string)
    IL_0190: ldc.i4.0
    IL_0191: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, [GodotSharp]Godot.StringName, bool)
    IL_0196: ldc.i4.1
    IL_0197: conv.i8
    IL_0198: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_019d: dup
    IL_019e: ldc.i4.s 9
    IL_01a0: conv.i8
    IL_01a1: ldstr "pivot"
    IL_01a6: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_01ab: ldc.i4.0
    IL_01ac: conv.i8
    IL_01ad: ldstr ""
    IL_01b2: ldc.i4.6
    IL_01b3: conv.i8
    IL_01b4: ldc.i4.0
    IL_01b5: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_01ba: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_01bf: dup
    IL_01c0: ldc.i4.s 9
    IL_01c2: conv.i8
    IL_01c3: ldstr "size"
    IL_01c8: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_01cd: ldc.i4.0
    IL_01ce: conv.i8
    IL_01cf: ldstr ""
    IL_01d4: ldc.i4.6
    IL_01d5: conv.i8
    IL_01d6: ldc.i4.0
    IL_01d7: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_01dc: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_01e1: dup
    IL_01e2: ldc.i4.3
    IL_01e3: conv.i8
    IL_01e4: ldstr "dropHalf"
    IL_01e9: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_01ee: ldc.i4.0
    IL_01ef: conv.i8
    IL_01f0: ldstr ""
    IL_01f5: ldc.i4.6
    IL_01f6: conv.i8
    IL_01f7: ldc.i4.0
    IL_01f8: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_01fd: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0202: dup
    IL_0203: ldc.i4.s 20
    IL_0205: conv.i8
    IL_0206: ldstr "color"
    IL_020b: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0210: ldc.i4.0
    IL_0211: conv.i8
    IL_0212: ldstr ""
    IL_0217: ldc.i4.6
    IL_0218: conv.i8
    IL_0219: ldc.i4.0
    IL_021a: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_021f: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0224: ldnull
    IL_0225: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_022a: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_022f: dup
    IL_0230: ldsfld class [GodotSharp]Godot.StringName Player/MethodName::Mesh
    IL_0235: ldc.i4.s 24
    IL_0237: conv.i8
    IL_0238: ldstr ""
    IL_023d: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0242: ldc.i4.0
    IL_0243: conv.i8
    IL_0244: ldstr ""
    IL_0249: ldc.i4.6
    IL_024a: conv.i8
    IL_024b: ldstr "MeshInstance3D"
    IL_0250: newobj instance void class [GodotSharp]Godot.StringName::.ctor(string)
    IL_0255: ldc.i4.0
    IL_0256: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, [GodotSharp]Godot.StringName, bool)
    IL_025b: ldc.i4.s 33
    IL_025d: conv.i8
    IL_025e: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_0263: dup
    IL_0264: ldc.i4.s 24
    IL_0266: conv.i8
    IL_0267: ldstr "mesh"
    IL_026c: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0271: ldc.i4.0
    IL_0272: conv.i8
    IL_0273: ldstr ""
    IL_0278: ldc.i4.6
    IL_0279: conv.i8
    IL_027a: ldstr "Mesh"
    IL_027f: newobj instance void class [GodotSharp]Godot.StringName::.ctor(string)
    IL_0284: ldc.i4.0
    IL_0285: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, [GodotSharp]Godot.StringName, bool)
    IL_028a: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_028f: dup
    IL_0290: ldc.i4.s 9
    IL_0292: conv.i8
    IL_0293: ldstr "pos"
    IL_0298: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_029d: ldc.i4.0
    IL_029e: conv.i8
    IL_029f: ldstr ""
    IL_02a4: ldc.i4.6
    IL_02a5: conv.i8
    IL_02a6: ldc.i4.0
    IL_02a7: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_02ac: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_02b1: dup
    IL_02b2: ldc.i4.s 20
    IL_02b4: conv.i8
    IL_02b5: ldstr "color"
    IL_02ba: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_02bf: ldc.i4.0
    IL_02c0: conv.i8
    IL_02c1: ldstr ""
    IL_02c6: ldc.i4.6
    IL_02c7: conv.i8
    IL_02c8: ldc.i4.0
    IL_02c9: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_02ce: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_02d3: dup
    IL_02d4: ldc.i4.3
    IL_02d5: conv.i8
    IL_02d6: ldstr "rough"
    IL_02db: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_02e0: ldc.i4.0
    IL_02e1: conv.i8
    IL_02e2: ldstr ""
    IL_02e7: ldc.i4.6
    IL_02e8: conv.i8
    IL_02e9: ldc.i4.0
    IL_02ea: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_02ef: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_02f4: dup
    IL_02f5: ldc.i4.3
    IL_02f6: conv.i8
    IL_02f7: ldstr "glow"
    IL_02fc: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0301: ldc.i4.0
    IL_0302: conv.i8
    IL_0303: ldstr ""
    IL_0308: ldc.i4.6
    IL_0309: conv.i8
    IL_030a: ldc.i4.0
    IL_030b: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0310: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0315: ldnull
    IL_0316: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_031b: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_0320: ret
  } // End of method System.Collections.Generic.List`1<Godot.Bridge.MethodInfo> Player::GetGodotMethodList()
  .method hidebysig virtual instance default bool InvokeGodotClassMethod(requiredmodifier 'method', valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs args, byreference ret) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x85C0
    // Code size 466 (0x1D2)
    .maxstack 6
    .locals init(class [GodotSharp]Godot.Node3D V_0, class [GodotSharp]Godot.MeshInstance3D V_1)
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName Player/MethodName::_Ready
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_0025
    IL_000d: ldarga.s class args
    IL_000f: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0014: brtrue.s     IL_0025
    IL_0016: ldarg.0
    IL_0017: callvirt instance void class [GodotSharp]Godot.Node::_Ready()
    IL_001c: ldarg.3
    IL_001d: initobj class Godot.NativeInterop.godot_variant
    IL_0023: ldc.i4.1
    IL_0024: ret
    IL_0025: ldarg.1
    IL_0026: ldsfld class [GodotSharp]Godot.StringName Player/MethodName::_PhysicsProcess
    IL_002b: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0030: brfalse.s     IL_0058
    IL_0032: ldarga.s class args
    IL_0034: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0039: ldc.i4.1
    IL_003a: bne.un.s     IL_0058
    IL_003c: ldarg.0
    IL_003d: ldarga.s class args
    IL_003f: ldc.i4.0
    IL_0040: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_0045: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<double>(Godot.NativeInterop.godot_variant&)
    IL_004a: callvirt instance void class [GodotSharp]Godot.Node::_PhysicsProcess(double)
    IL_004f: ldarg.3
    IL_0050: initobj class Godot.NativeInterop.godot_variant
    IL_0056: ldc.i4.1
    IL_0057: ret
    IL_0058: ldarg.1
    IL_0059: ldsfld class [GodotSharp]Godot.StringName Player/MethodName::Animate
    IL_005e: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0063: brfalse.s     IL_008b
    IL_0065: ldarga.s class args
    IL_0067: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_006c: ldc.i4.1
    IL_006d: bne.un.s     IL_008b
    IL_006f: ldarg.0
    IL_0070: ldarga.s class args
    IL_0072: ldc.i4.0
    IL_0073: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_0078: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<single>(Godot.NativeInterop.godot_variant&)
    IL_007d: call instance void class Player::Animate(single)
    IL_0082: ldarg.3
    IL_0083: initobj class Godot.NativeInterop.godot_variant
    IL_0089: ldc.i4.1
    IL_008a: ret
    IL_008b: ldarg.1
    IL_008c: ldsfld class [GodotSharp]Godot.StringName Player/MethodName::Respawn
    IL_0091: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0096: brfalse.s     IL_00b0
    IL_0098: ldarga.s class args
    IL_009a: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_009f: brtrue.s     IL_00b0
    IL_00a1: ldarg.0
    IL_00a2: call instance void class Player::Respawn()
    IL_00a7: ldarg.3
    IL_00a8: initobj class Godot.NativeInterop.godot_variant
    IL_00ae: ldc.i4.1
    IL_00af: ret
    IL_00b0: ldarg.1
    IL_00b1: ldsfld class [GodotSharp]Godot.StringName Player/MethodName::BuildCollision
    IL_00b6: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_00bb: brfalse.s     IL_00d5
    IL_00bd: ldarga.s class args
    IL_00bf: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_00c4: brtrue.s     IL_00d5
    IL_00c6: ldarg.0
    IL_00c7: call instance void class Player::BuildCollision()
    IL_00cc: ldarg.3
    IL_00cd: initobj class Godot.NativeInterop.godot_variant
    IL_00d3: ldc.i4.1
    IL_00d4: ret
    IL_00d5: ldarg.1
    IL_00d6: ldsfld class [GodotSharp]Godot.StringName Player/MethodName::BuildBody
    IL_00db: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_00e0: brfalse.s     IL_00fa
    IL_00e2: ldarga.s class args
    IL_00e4: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_00e9: brtrue.s     IL_00fa
    IL_00eb: ldarg.0
    IL_00ec: call instance void class Player::BuildBody()
    IL_00f1: ldarg.3
    IL_00f2: initobj class Godot.NativeInterop.godot_variant
    IL_00f8: ldc.i4.1
    IL_00f9: ret
    IL_00fa: ldarg.1
    IL_00fb: ldsfld class [GodotSharp]Godot.StringName Player/MethodName::Limb3
    IL_0100: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0105: brfalse.s     IL_015b
    IL_0107: ldarga.s class args
    IL_0109: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_010e: ldc.i4.4
    IL_010f: bne.un.s     IL_015b
    IL_0111: ldarg.0
    IL_0112: ldarga.s class args
    IL_0114: ldc.i4.0
    IL_0115: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_011a: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<valuetype [GodotSharp]Godot.Vector3>(Godot.NativeInterop.godot_variant&)
    IL_011f: ldarga.s class args
    IL_0121: ldc.i4.1
    IL_0122: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_0127: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<valuetype [GodotSharp]Godot.Vector3>(Godot.NativeInterop.godot_variant&)
    IL_012c: ldarga.s class args
    IL_012e: ldc.i4.2
    IL_012f: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_0134: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<single>(Godot.NativeInterop.godot_variant&)
    IL_0139: ldarga.s class args
    IL_013b: ldc.i4.3
    IL_013c: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_0141: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<valuetype [GodotSharp]Godot.Color>(Godot.NativeInterop.godot_variant&)
    IL_0146: call instance [GodotSharp]Godot.Node3D class Player::Limb3(valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Vector3, single, valuetype [GodotSharp]Godot.Color)
    IL_014b: stloc.0
    IL_014c: ldarg.3
    IL_014d: ldloca.s class V_0
    IL_014f: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<class [GodotSharp]Godot.Node3D>(!!0&)
    IL_0154: stobj class Godot.NativeInterop.godot_variant
    IL_0159: ldc.i4.1
    IL_015a: ret
    IL_015b: ldarg.1
    IL_015c: ldsfld class [GodotSharp]Godot.StringName Player/MethodName::Mesh
    IL_0161: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0166: brfalse.s     IL_01c8
    IL_0168: ldarga.s class args
    IL_016a: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_016f: ldc.i4.5
    IL_0170: bne.un.s     IL_01c8
    IL_0172: ldarga.s class args
    IL_0174: ldc.i4.0
    IL_0175: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_017a: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<class [GodotSharp]Godot.Mesh>(Godot.NativeInterop.godot_variant&)
    IL_017f: ldarga.s class args
    IL_0181: ldc.i4.1
    IL_0182: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_0187: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<valuetype [GodotSharp]Godot.Vector3>(Godot.NativeInterop.godot_variant&)
    IL_018c: ldarga.s class args
    IL_018e: ldc.i4.2
    IL_018f: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_0194: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<valuetype [GodotSharp]Godot.Color>(Godot.NativeInterop.godot_variant&)
    IL_0199: ldarga.s class args
    IL_019b: ldc.i4.3
    IL_019c: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_01a1: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<single>(Godot.NativeInterop.godot_variant&)
    IL_01a6: ldarga.s class args
    IL_01a8: ldc.i4.4
    IL_01a9: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_01ae: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<single>(Godot.NativeInterop.godot_variant&)
    IL_01b3: call [GodotSharp]Godot.MeshInstance3D class Player::Mesh([GodotSharp]Godot.Mesh, valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Color, single, single)
    IL_01b8: stloc.1
    IL_01b9: ldarg.3
    IL_01ba: ldloca.s class V_1
    IL_01bc: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<class [GodotSharp]Godot.MeshInstance3D>(!!0&)
    IL_01c1: stobj class Godot.NativeInterop.godot_variant
    IL_01c6: ldc.i4.1
    IL_01c7: ret
    IL_01c8: ldarg.0
    IL_01c9: ldarg.1
    IL_01ca: ldarg.2
    IL_01cb: ldarg.3
    IL_01cc: call instance bool class [GodotSharp]Godot.CharacterBody3D::InvokeGodotClassMethod(requiredmodifier, valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs, byreference)
    IL_01d1: ret
  } // End of method System.Boolean Player::InvokeGodotClassMethod(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute),Godot.NativeInterop.NativeVariantPtrArgs,Godot.NativeInterop.godot_variant&)
  .method hidebysig static default bool InvokeGodotClassStaticMethod(byreference 'method', valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs args, byreference ret) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x87A0
    // Code size 118 (0x76)
    .maxstack 6
    .locals init(class [GodotSharp]Godot.MeshInstance3D V_0)
    IL_0000: ldarg.0
    IL_0001: ldsfld class [GodotSharp]Godot.StringName Player/MethodName::Mesh
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_006d
    IL_000d: ldarga.s class args
    IL_000f: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0014: ldc.i4.5
    IL_0015: bne.un.s     IL_006d
    IL_0017: ldarga.s class args
    IL_0019: ldc.i4.0
    IL_001a: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_001f: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<class [GodotSharp]Godot.Mesh>(Godot.NativeInterop.godot_variant&)
    IL_0024: ldarga.s class args
    IL_0026: ldc.i4.1
    IL_0027: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_002c: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<valuetype [GodotSharp]Godot.Vector3>(Godot.NativeInterop.godot_variant&)
    IL_0031: ldarga.s class args
    IL_0033: ldc.i4.2
    IL_0034: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_0039: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<valuetype [GodotSharp]Godot.Color>(Godot.NativeInterop.godot_variant&)
    IL_003e: ldarga.s class args
    IL_0040: ldc.i4.3
    IL_0041: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_0046: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<single>(Godot.NativeInterop.godot_variant&)
    IL_004b: ldarga.s class args
    IL_004d: ldc.i4.4
    IL_004e: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_0053: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<single>(Godot.NativeInterop.godot_variant&)
    IL_0058: call [GodotSharp]Godot.MeshInstance3D class Player::Mesh([GodotSharp]Godot.Mesh, valuetype [GodotSharp]Godot.Vector3, valuetype [GodotSharp]Godot.Color, single, single)
    IL_005d: stloc.0
    IL_005e: ldarg.2
    IL_005f: ldloca.s class V_0
    IL_0061: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<class [GodotSharp]Godot.MeshInstance3D>(!!0&)
    IL_0066: stobj class Godot.NativeInterop.godot_variant
    IL_006b: ldc.i4.1
    IL_006c: ret
    IL_006d: ldarg.2
    IL_006e: initobj class Godot.NativeInterop.godot_variant
    IL_0074: ldc.i4.0
    IL_0075: ret
  } // End of method System.Boolean Player::InvokeGodotClassStaticMethod(Godot.NativeInterop.godot_string_name&,Godot.NativeInterop.NativeVariantPtrArgs,Godot.NativeInterop.godot_variant&)
  .method hidebysig virtual instance default bool HasGodotClassMethod(requiredmodifier 'method') cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x8824
    // Code size 128 (0x80)
    .maxstack 2
    .locals init()
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName Player/MethodName::_Ready
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_000f
    IL_000d: ldc.i4.1
    IL_000e: ret
    IL_000f: ldarg.1
    IL_0010: ldsfld class [GodotSharp]Godot.StringName Player/MethodName::_PhysicsProcess
    IL_0015: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_001a: brfalse.s     IL_001e
    IL_001c: ldc.i4.1
    IL_001d: ret
    IL_001e: ldarg.1
    IL_001f: ldsfld class [GodotSharp]Godot.StringName Player/MethodName::Animate
    IL_0024: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0029: brfalse.s     IL_002d
    IL_002b: ldc.i4.1
    IL_002c: ret
    IL_002d: ldarg.1
    IL_002e: ldsfld class [GodotSharp]Godot.StringName Player/MethodName::Respawn
    IL_0033: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0038: brfalse.s     IL_003c
    IL_003a: ldc.i4.1
    IL_003b: ret
    IL_003c: ldarg.1
    IL_003d: ldsfld class [GodotSharp]Godot.StringName Player/MethodName::BuildCollision
    IL_0042: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0047: brfalse.s     IL_004b
    IL_0049: ldc.i4.1
    IL_004a: ret
    IL_004b: ldarg.1
    IL_004c: ldsfld class [GodotSharp]Godot.StringName Player/MethodName::BuildBody
    IL_0051: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0056: brfalse.s     IL_005a
    IL_0058: ldc.i4.1
    IL_0059: ret
    IL_005a: ldarg.1
    IL_005b: ldsfld class [GodotSharp]Godot.StringName Player/MethodName::Limb3
    IL_0060: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0065: brfalse.s     IL_0069
    IL_0067: ldc.i4.1
    IL_0068: ret
    IL_0069: ldarg.1
    IL_006a: ldsfld class [GodotSharp]Godot.StringName Player/MethodName::Mesh
    IL_006f: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0074: brfalse.s     IL_0078
    IL_0076: ldc.i4.1
    IL_0077: ret
    IL_0078: ldarg.0
    IL_0079: ldarg.1
    IL_007a: call instance bool class [GodotSharp]Godot.CharacterBody3D::HasGodotClassMethod(requiredmodifier)
    IL_007f: ret
  } // End of method System.Boolean Player::HasGodotClassMethod(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute))
  .method hidebysig virtual instance default bool SetGodotClassPropertyValue(requiredmodifier name, requiredmodifier 'value') cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    .param [2]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x88B0
    // Code size 414 (0x19E)
    .maxstack 3
    .locals init()
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::Speed
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_001b
    IL_000d: ldarg.0
    IL_000e: ldarg.2
    IL_000f: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<single>(Godot.NativeInterop.godot_variant&)
    IL_0014: stfld single Player::Speed
    IL_0019: ldc.i4.1
    IL_001a: ret
    IL_001b: ldarg.1
    IL_001c: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::Acceleration
    IL_0021: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0026: brfalse.s     IL_0036
    IL_0028: ldarg.0
    IL_0029: ldarg.2
    IL_002a: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<single>(Godot.NativeInterop.godot_variant&)
    IL_002f: stfld single Player::Acceleration
    IL_0034: ldc.i4.1
    IL_0035: ret
    IL_0036: ldarg.1
    IL_0037: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::TurnSpeed
    IL_003c: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0041: brfalse.s     IL_0051
    IL_0043: ldarg.0
    IL_0044: ldarg.2
    IL_0045: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<single>(Godot.NativeInterop.godot_variant&)
    IL_004a: stfld single Player::TurnSpeed
    IL_004f: ldc.i4.1
    IL_0050: ret
    IL_0051: ldarg.1
    IL_0052: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::Gravity
    IL_0057: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_005c: brfalse.s     IL_006c
    IL_005e: ldarg.0
    IL_005f: ldarg.2
    IL_0060: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<single>(Godot.NativeInterop.godot_variant&)
    IL_0065: stfld single Player::Gravity
    IL_006a: ldc.i4.1
    IL_006b: ret
    IL_006c: ldarg.1
    IL_006d: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::JumpVelocity
    IL_0072: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0077: brfalse.s     IL_0087
    IL_0079: ldarg.0
    IL_007a: ldarg.2
    IL_007b: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<single>(Godot.NativeInterop.godot_variant&)
    IL_0080: stfld single Player::JumpVelocity
    IL_0085: ldc.i4.1
    IL_0086: ret
    IL_0087: ldarg.1
    IL_0088: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::VoidY
    IL_008d: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0092: brfalse.s     IL_00a2
    IL_0094: ldarg.0
    IL_0095: ldarg.2
    IL_0096: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<single>(Godot.NativeInterop.godot_variant&)
    IL_009b: stfld single Player::VoidY
    IL_00a0: ldc.i4.1
    IL_00a1: ret
    IL_00a2: ldarg.1
    IL_00a3: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_camPivot
    IL_00a8: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_00ad: brfalse.s     IL_00bd
    IL_00af: ldarg.0
    IL_00b0: ldarg.2
    IL_00b1: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<class [GodotSharp]Godot.Node3D>(Godot.NativeInterop.godot_variant&)
    IL_00b6: stfld class [GodotSharp]Godot.Node3D Player::_camPivot
    IL_00bb: ldc.i4.1
    IL_00bc: ret
    IL_00bd: ldarg.1
    IL_00be: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_spawn
    IL_00c3: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_00c8: brfalse.s     IL_00d8
    IL_00ca: ldarg.0
    IL_00cb: ldarg.2
    IL_00cc: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<valuetype [GodotSharp]Godot.Vector3>(Godot.NativeInterop.godot_variant&)
    IL_00d1: stfld valuetype [GodotSharp]Godot.Vector3 Player::_spawn
    IL_00d6: ldc.i4.1
    IL_00d7: ret
    IL_00d8: ldarg.1
    IL_00d9: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_jumpPrev
    IL_00de: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_00e3: brfalse.s     IL_00f3
    IL_00e5: ldarg.0
    IL_00e6: ldarg.2
    IL_00e7: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<bool>(Godot.NativeInterop.godot_variant&)
    IL_00ec: stfld bool Player::_jumpPrev
    IL_00f1: ldc.i4.1
    IL_00f2: ret
    IL_00f3: ldarg.1
    IL_00f4: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_legL
    IL_00f9: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_00fe: brfalse.s     IL_010e
    IL_0100: ldarg.0
    IL_0101: ldarg.2
    IL_0102: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<class [GodotSharp]Godot.Node3D>(Godot.NativeInterop.godot_variant&)
    IL_0107: stfld class [GodotSharp]Godot.Node3D Player::_legL
    IL_010c: ldc.i4.1
    IL_010d: ret
    IL_010e: ldarg.1
    IL_010f: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_legR
    IL_0114: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0119: brfalse.s     IL_0129
    IL_011b: ldarg.0
    IL_011c: ldarg.2
    IL_011d: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<class [GodotSharp]Godot.Node3D>(Godot.NativeInterop.godot_variant&)
    IL_0122: stfld class [GodotSharp]Godot.Node3D Player::_legR
    IL_0127: ldc.i4.1
    IL_0128: ret
    IL_0129: ldarg.1
    IL_012a: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_armL
    IL_012f: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0134: brfalse.s     IL_0144
    IL_0136: ldarg.0
    IL_0137: ldarg.2
    IL_0138: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<class [GodotSharp]Godot.Node3D>(Godot.NativeInterop.godot_variant&)
    IL_013d: stfld class [GodotSharp]Godot.Node3D Player::_armL
    IL_0142: ldc.i4.1
    IL_0143: ret
    IL_0144: ldarg.1
    IL_0145: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_armR
    IL_014a: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_014f: brfalse.s     IL_015f
    IL_0151: ldarg.0
    IL_0152: ldarg.2
    IL_0153: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<class [GodotSharp]Godot.Node3D>(Godot.NativeInterop.godot_variant&)
    IL_0158: stfld class [GodotSharp]Godot.Node3D Player::_armR
    IL_015d: ldc.i4.1
    IL_015e: ret
    IL_015f: ldarg.1
    IL_0160: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_torso
    IL_0165: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_016a: brfalse.s     IL_017a
    IL_016c: ldarg.0
    IL_016d: ldarg.2
    IL_016e: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<class [GodotSharp]Godot.Node3D>(Godot.NativeInterop.godot_variant&)
    IL_0173: stfld class [GodotSharp]Godot.Node3D Player::_torso
    IL_0178: ldc.i4.1
    IL_0179: ret
    IL_017a: ldarg.1
    IL_017b: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_walkPhase
    IL_0180: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0185: brfalse.s     IL_0195
    IL_0187: ldarg.0
    IL_0188: ldarg.2
    IL_0189: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<single>(Godot.NativeInterop.godot_variant&)
    IL_018e: stfld single Player::_walkPhase
    IL_0193: ldc.i4.1
    IL_0194: ret
    IL_0195: ldarg.0
    IL_0196: ldarg.1
    IL_0197: ldarg.2
    IL_0198: call instance bool class [GodotSharp]Godot.GodotObject::SetGodotClassPropertyValue(requiredmodifier, requiredmodifier)
    IL_019d: ret
  } // End of method System.Boolean Player::SetGodotClassPropertyValue(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute),Godot.NativeInterop.godot_variant& modreq(System.Runtime.InteropServices.InAttribute))
  .method hidebysig virtual instance default bool GetGodotClassPropertyValue(requiredmodifier name, byreference 'value') cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x8A5C
    // Code size 489 (0x1E9)
    .maxstack 3
    .locals init()
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::Speed
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_0020
    IL_000d: ldarg.2
    IL_000e: ldarg.0
    IL_000f: ldflda single Player::Speed
    IL_0014: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<single>(!!0&)
    IL_0019: stobj class Godot.NativeInterop.godot_variant
    IL_001e: ldc.i4.1
    IL_001f: ret
    IL_0020: ldarg.1
    IL_0021: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::Acceleration
    IL_0026: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_002b: brfalse.s     IL_0040
    IL_002d: ldarg.2
    IL_002e: ldarg.0
    IL_002f: ldflda single Player::Acceleration
    IL_0034: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<single>(!!0&)
    IL_0039: stobj class Godot.NativeInterop.godot_variant
    IL_003e: ldc.i4.1
    IL_003f: ret
    IL_0040: ldarg.1
    IL_0041: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::TurnSpeed
    IL_0046: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_004b: brfalse.s     IL_0060
    IL_004d: ldarg.2
    IL_004e: ldarg.0
    IL_004f: ldflda single Player::TurnSpeed
    IL_0054: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<single>(!!0&)
    IL_0059: stobj class Godot.NativeInterop.godot_variant
    IL_005e: ldc.i4.1
    IL_005f: ret
    IL_0060: ldarg.1
    IL_0061: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::Gravity
    IL_0066: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_006b: brfalse.s     IL_0080
    IL_006d: ldarg.2
    IL_006e: ldarg.0
    IL_006f: ldflda single Player::Gravity
    IL_0074: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<single>(!!0&)
    IL_0079: stobj class Godot.NativeInterop.godot_variant
    IL_007e: ldc.i4.1
    IL_007f: ret
    IL_0080: ldarg.1
    IL_0081: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::JumpVelocity
    IL_0086: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_008b: brfalse.s     IL_00a0
    IL_008d: ldarg.2
    IL_008e: ldarg.0
    IL_008f: ldflda single Player::JumpVelocity
    IL_0094: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<single>(!!0&)
    IL_0099: stobj class Godot.NativeInterop.godot_variant
    IL_009e: ldc.i4.1
    IL_009f: ret
    IL_00a0: ldarg.1
    IL_00a1: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::VoidY
    IL_00a6: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_00ab: brfalse.s     IL_00c0
    IL_00ad: ldarg.2
    IL_00ae: ldarg.0
    IL_00af: ldflda single Player::VoidY
    IL_00b4: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<single>(!!0&)
    IL_00b9: stobj class Godot.NativeInterop.godot_variant
    IL_00be: ldc.i4.1
    IL_00bf: ret
    IL_00c0: ldarg.1
    IL_00c1: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_camPivot
    IL_00c6: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_00cb: brfalse.s     IL_00e0
    IL_00cd: ldarg.2
    IL_00ce: ldarg.0
    IL_00cf: ldflda class [GodotSharp]Godot.Node3D Player::_camPivot
    IL_00d4: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<class [GodotSharp]Godot.Node3D>(!!0&)
    IL_00d9: stobj class Godot.NativeInterop.godot_variant
    IL_00de: ldc.i4.1
    IL_00df: ret
    IL_00e0: ldarg.1
    IL_00e1: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_spawn
    IL_00e6: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_00eb: brfalse.s     IL_0100
    IL_00ed: ldarg.2
    IL_00ee: ldarg.0
    IL_00ef: ldflda valuetype [GodotSharp]Godot.Vector3 Player::_spawn
    IL_00f4: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<valuetype [GodotSharp]Godot.Vector3>(!!0&)
    IL_00f9: stobj class Godot.NativeInterop.godot_variant
    IL_00fe: ldc.i4.1
    IL_00ff: ret
    IL_0100: ldarg.1
    IL_0101: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_jumpPrev
    IL_0106: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_010b: brfalse.s     IL_0120
    IL_010d: ldarg.2
    IL_010e: ldarg.0
    IL_010f: ldflda bool Player::_jumpPrev
    IL_0114: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<bool>(!!0&)
    IL_0119: stobj class Godot.NativeInterop.godot_variant
    IL_011e: ldc.i4.1
    IL_011f: ret
    IL_0120: ldarg.1
    IL_0121: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_legL
    IL_0126: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_012b: brfalse.s     IL_0140
    IL_012d: ldarg.2
    IL_012e: ldarg.0
    IL_012f: ldflda class [GodotSharp]Godot.Node3D Player::_legL
    IL_0134: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<class [GodotSharp]Godot.Node3D>(!!0&)
    IL_0139: stobj class Godot.NativeInterop.godot_variant
    IL_013e: ldc.i4.1
    IL_013f: ret
    IL_0140: ldarg.1
    IL_0141: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_legR
    IL_0146: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_014b: brfalse.s     IL_0160
    IL_014d: ldarg.2
    IL_014e: ldarg.0
    IL_014f: ldflda class [GodotSharp]Godot.Node3D Player::_legR
    IL_0154: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<class [GodotSharp]Godot.Node3D>(!!0&)
    IL_0159: stobj class Godot.NativeInterop.godot_variant
    IL_015e: ldc.i4.1
    IL_015f: ret
    IL_0160: ldarg.1
    IL_0161: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_armL
    IL_0166: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_016b: brfalse.s     IL_0180
    IL_016d: ldarg.2
    IL_016e: ldarg.0
    IL_016f: ldflda class [GodotSharp]Godot.Node3D Player::_armL
    IL_0174: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<class [GodotSharp]Godot.Node3D>(!!0&)
    IL_0179: stobj class Godot.NativeInterop.godot_variant
    IL_017e: ldc.i4.1
    IL_017f: ret
    IL_0180: ldarg.1
    IL_0181: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_armR
    IL_0186: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_018b: brfalse.s     IL_01a0
    IL_018d: ldarg.2
    IL_018e: ldarg.0
    IL_018f: ldflda class [GodotSharp]Godot.Node3D Player::_armR
    IL_0194: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<class [GodotSharp]Godot.Node3D>(!!0&)
    IL_0199: stobj class Godot.NativeInterop.godot_variant
    IL_019e: ldc.i4.1
    IL_019f: ret
    IL_01a0: ldarg.1
    IL_01a1: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_torso
    IL_01a6: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_01ab: brfalse.s     IL_01c0
    IL_01ad: ldarg.2
    IL_01ae: ldarg.0
    IL_01af: ldflda class [GodotSharp]Godot.Node3D Player::_torso
    IL_01b4: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<class [GodotSharp]Godot.Node3D>(!!0&)
    IL_01b9: stobj class Godot.NativeInterop.godot_variant
    IL_01be: ldc.i4.1
    IL_01bf: ret
    IL_01c0: ldarg.1
    IL_01c1: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_walkPhase
    IL_01c6: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_01cb: brfalse.s     IL_01e0
    IL_01cd: ldarg.2
    IL_01ce: ldarg.0
    IL_01cf: ldflda single Player::_walkPhase
    IL_01d4: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<single>(!!0&)
    IL_01d9: stobj class Godot.NativeInterop.godot_variant
    IL_01de: ldc.i4.1
    IL_01df: ret
    IL_01e0: ldarg.0
    IL_01e1: ldarg.1
    IL_01e2: ldarg.2
    IL_01e3: call instance bool class [GodotSharp]Godot.GodotObject::GetGodotClassPropertyValue(requiredmodifier, byreference)
    IL_01e8: ret
  } // End of method System.Boolean Player::GetGodotClassPropertyValue(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute),Godot.NativeInterop.godot_variant&)
  .method hidebysig static default [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo> GetGodotPropertyList() cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x8C54
    // Code size 493 (0x1ED)
    .maxstack 8
    .locals init()
    IL_0000: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_0005: dup
    IL_0006: ldc.i4.3
    IL_0007: conv.i8
    IL_0008: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::Speed
    IL_000d: ldc.i4.0
    IL_000e: conv.i8
    IL_000f: ldstr ""
    IL_0014: ldc.i4 4102
    IL_0019: conv.i8
    IL_001a: ldc.i4.1
    IL_001b: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0020: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0025: dup
    IL_0026: ldc.i4.3
    IL_0027: conv.i8
    IL_0028: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::Acceleration
    IL_002d: ldc.i4.0
    IL_002e: conv.i8
    IL_002f: ldstr ""
    IL_0034: ldc.i4 4102
    IL_0039: conv.i8
    IL_003a: ldc.i4.1
    IL_003b: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0040: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0045: dup
    IL_0046: ldc.i4.3
    IL_0047: conv.i8
    IL_0048: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::TurnSpeed
    IL_004d: ldc.i4.0
    IL_004e: conv.i8
    IL_004f: ldstr ""
    IL_0054: ldc.i4 4102
    IL_0059: conv.i8
    IL_005a: ldc.i4.1
    IL_005b: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0060: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0065: dup
    IL_0066: ldc.i4.3
    IL_0067: conv.i8
    IL_0068: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::Gravity
    IL_006d: ldc.i4.0
    IL_006e: conv.i8
    IL_006f: ldstr ""
    IL_0074: ldc.i4 4102
    IL_0079: conv.i8
    IL_007a: ldc.i4.1
    IL_007b: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0080: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0085: dup
    IL_0086: ldc.i4.3
    IL_0087: conv.i8
    IL_0088: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::JumpVelocity
    IL_008d: ldc.i4.0
    IL_008e: conv.i8
    IL_008f: ldstr ""
    IL_0094: ldc.i4 4102
    IL_0099: conv.i8
    IL_009a: ldc.i4.1
    IL_009b: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_00a0: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_00a5: dup
    IL_00a6: ldc.i4.3
    IL_00a7: conv.i8
    IL_00a8: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::VoidY
    IL_00ad: ldc.i4.0
    IL_00ae: conv.i8
    IL_00af: ldstr ""
    IL_00b4: ldc.i4 4102
    IL_00b9: conv.i8
    IL_00ba: ldc.i4.1
    IL_00bb: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_00c0: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_00c5: dup
    IL_00c6: ldc.i4.s 24
    IL_00c8: conv.i8
    IL_00c9: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_camPivot
    IL_00ce: ldc.i4.0
    IL_00cf: conv.i8
    IL_00d0: ldstr ""
    IL_00d5: ldc.i4 4096
    IL_00da: conv.i8
    IL_00db: ldc.i4.0
    IL_00dc: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_00e1: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_00e6: dup
    IL_00e7: ldc.i4.s 9
    IL_00e9: conv.i8
    IL_00ea: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_spawn
    IL_00ef: ldc.i4.0
    IL_00f0: conv.i8
    IL_00f1: ldstr ""
    IL_00f6: ldc.i4 4096
    IL_00fb: conv.i8
    IL_00fc: ldc.i4.0
    IL_00fd: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0102: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0107: dup
    IL_0108: ldc.i4.1
    IL_0109: conv.i8
    IL_010a: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_jumpPrev
    IL_010f: ldc.i4.0
    IL_0110: conv.i8
    IL_0111: ldstr ""
    IL_0116: ldc.i4 4096
    IL_011b: conv.i8
    IL_011c: ldc.i4.0
    IL_011d: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0122: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0127: dup
    IL_0128: ldc.i4.s 24
    IL_012a: conv.i8
    IL_012b: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_legL
    IL_0130: ldc.i4.0
    IL_0131: conv.i8
    IL_0132: ldstr ""
    IL_0137: ldc.i4 4096
    IL_013c: conv.i8
    IL_013d: ldc.i4.0
    IL_013e: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0143: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0148: dup
    IL_0149: ldc.i4.s 24
    IL_014b: conv.i8
    IL_014c: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_legR
    IL_0151: ldc.i4.0
    IL_0152: conv.i8
    IL_0153: ldstr ""
    IL_0158: ldc.i4 4096
    IL_015d: conv.i8
    IL_015e: ldc.i4.0
    IL_015f: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0164: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0169: dup
    IL_016a: ldc.i4.s 24
    IL_016c: conv.i8
    IL_016d: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_armL
    IL_0172: ldc.i4.0
    IL_0173: conv.i8
    IL_0174: ldstr ""
    IL_0179: ldc.i4 4096
    IL_017e: conv.i8
    IL_017f: ldc.i4.0
    IL_0180: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0185: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_018a: dup
    IL_018b: ldc.i4.s 24
    IL_018d: conv.i8
    IL_018e: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_armR
    IL_0193: ldc.i4.0
    IL_0194: conv.i8
    IL_0195: ldstr ""
    IL_019a: ldc.i4 4096
    IL_019f: conv.i8
    IL_01a0: ldc.i4.0
    IL_01a1: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_01a6: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_01ab: dup
    IL_01ac: ldc.i4.s 24
    IL_01ae: conv.i8
    IL_01af: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_torso
    IL_01b4: ldc.i4.0
    IL_01b5: conv.i8
    IL_01b6: ldstr ""
    IL_01bb: ldc.i4 4096
    IL_01c0: conv.i8
    IL_01c1: ldc.i4.0
    IL_01c2: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_01c7: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_01cc: dup
    IL_01cd: ldc.i4.3
    IL_01ce: conv.i8
    IL_01cf: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_walkPhase
    IL_01d4: ldc.i4.0
    IL_01d5: conv.i8
    IL_01d6: ldstr ""
    IL_01db: ldc.i4 4096
    IL_01e0: conv.i8
    IL_01e1: ldc.i4.0
    IL_01e2: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_01e7: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_01ec: ret
  } // End of method System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo> Player::GetGodotPropertyList()
  .method hidebysig virtual instance default void SaveGodotObjectData(class [GodotSharp]Godot.Bridge.GodotSerializationInfo info) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x8E50
    // Code size 338 (0x152)
    .maxstack 3
    .locals init()
    IL_0000: ldarg.0
    IL_0001: ldarg.1
    IL_0002: call instance void class [GodotSharp]Godot.GodotObject::SaveGodotObjectData([GodotSharp]Godot.Bridge.GodotSerializationInfo)
    IL_0007: ldarg.1
    IL_0008: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::Speed
    IL_000d: ldarg.0
    IL_000e: ldflda single Player::Speed
    IL_0013: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<single>(!!0&)
    IL_0018: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_001d: ldarg.1
    IL_001e: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::Acceleration
    IL_0023: ldarg.0
    IL_0024: ldflda single Player::Acceleration
    IL_0029: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<single>(!!0&)
    IL_002e: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_0033: ldarg.1
    IL_0034: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::TurnSpeed
    IL_0039: ldarg.0
    IL_003a: ldflda single Player::TurnSpeed
    IL_003f: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<single>(!!0&)
    IL_0044: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_0049: ldarg.1
    IL_004a: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::Gravity
    IL_004f: ldarg.0
    IL_0050: ldflda single Player::Gravity
    IL_0055: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<single>(!!0&)
    IL_005a: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_005f: ldarg.1
    IL_0060: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::JumpVelocity
    IL_0065: ldarg.0
    IL_0066: ldflda single Player::JumpVelocity
    IL_006b: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<single>(!!0&)
    IL_0070: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_0075: ldarg.1
    IL_0076: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::VoidY
    IL_007b: ldarg.0
    IL_007c: ldflda single Player::VoidY
    IL_0081: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<single>(!!0&)
    IL_0086: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_008b: ldarg.1
    IL_008c: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_camPivot
    IL_0091: ldarg.0
    IL_0092: ldflda class [GodotSharp]Godot.Node3D Player::_camPivot
    IL_0097: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<class [GodotSharp]Godot.Node3D>(!!0&)
    IL_009c: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_00a1: ldarg.1
    IL_00a2: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_spawn
    IL_00a7: ldarg.0
    IL_00a8: ldflda valuetype [GodotSharp]Godot.Vector3 Player::_spawn
    IL_00ad: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<valuetype [GodotSharp]Godot.Vector3>(!!0&)
    IL_00b2: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_00b7: ldarg.1
    IL_00b8: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_jumpPrev
    IL_00bd: ldarg.0
    IL_00be: ldflda bool Player::_jumpPrev
    IL_00c3: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<bool>(!!0&)
    IL_00c8: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_00cd: ldarg.1
    IL_00ce: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_legL
    IL_00d3: ldarg.0
    IL_00d4: ldflda class [GodotSharp]Godot.Node3D Player::_legL
    IL_00d9: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<class [GodotSharp]Godot.Node3D>(!!0&)
    IL_00de: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_00e3: ldarg.1
    IL_00e4: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_legR
    IL_00e9: ldarg.0
    IL_00ea: ldflda class [GodotSharp]Godot.Node3D Player::_legR
    IL_00ef: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<class [GodotSharp]Godot.Node3D>(!!0&)
    IL_00f4: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_00f9: ldarg.1
    IL_00fa: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_armL
    IL_00ff: ldarg.0
    IL_0100: ldflda class [GodotSharp]Godot.Node3D Player::_armL
    IL_0105: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<class [GodotSharp]Godot.Node3D>(!!0&)
    IL_010a: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_010f: ldarg.1
    IL_0110: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_armR
    IL_0115: ldarg.0
    IL_0116: ldflda class [GodotSharp]Godot.Node3D Player::_armR
    IL_011b: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<class [GodotSharp]Godot.Node3D>(!!0&)
    IL_0120: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_0125: ldarg.1
    IL_0126: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_torso
    IL_012b: ldarg.0
    IL_012c: ldflda class [GodotSharp]Godot.Node3D Player::_torso
    IL_0131: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<class [GodotSharp]Godot.Node3D>(!!0&)
    IL_0136: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_013b: ldarg.1
    IL_013c: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_walkPhase
    IL_0141: ldarg.0
    IL_0142: ldflda single Player::_walkPhase
    IL_0147: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<single>(!!0&)
    IL_014c: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_0151: ret
  } // End of method System.Void Player::SaveGodotObjectData(Godot.Bridge.GodotSerializationInfo)
  .method hidebysig virtual instance default void RestoreGodotObjectData(class [GodotSharp]Godot.Bridge.GodotSerializationInfo info) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x8FB0
    // Code size 428 (0x1AC)
    .maxstack 3
    .locals init(valuetype [GodotSharp]Godot.Variant V_0, valuetype [GodotSharp]Godot.Variant V_1, valuetype [GodotSharp]Godot.Variant V_2, valuetype [GodotSharp]Godot.Variant V_3, valuetype [GodotSharp]Godot.Variant V_4, valuetype [GodotSharp]Godot.Variant V_5, valuetype [GodotSharp]Godot.Variant V_6, valuetype [GodotSharp]Godot.Variant V_7, valuetype [GodotSharp]Godot.Variant V_8, valuetype [GodotSharp]Godot.Variant V_9, valuetype [GodotSharp]Godot.Variant V_10, valuetype [GodotSharp]Godot.Variant V_11, valuetype [GodotSharp]Godot.Variant V_12, valuetype [GodotSharp]Godot.Variant V_13, valuetype [GodotSharp]Godot.Variant V_14)
    IL_0000: ldarg.0
    IL_0001: ldarg.1
    IL_0002: call instance void class [GodotSharp]Godot.GodotObject::RestoreGodotObjectData([GodotSharp]Godot.Bridge.GodotSerializationInfo)
    IL_0007: ldarg.1
    IL_0008: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::Speed
    IL_000d: ldloca.s class V_0
    IL_000f: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_0014: brfalse.s     IL_0023
    IL_0016: ldarg.0
    IL_0017: ldloca.s class V_0
    IL_0019: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<single>()
    IL_001e: stfld single Player::Speed
    IL_0023: ldarg.1
    IL_0024: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::Acceleration
    IL_0029: ldloca.s class V_1
    IL_002b: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_0030: brfalse.s     IL_003f
    IL_0032: ldarg.0
    IL_0033: ldloca.s class V_1
    IL_0035: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<single>()
    IL_003a: stfld single Player::Acceleration
    IL_003f: ldarg.1
    IL_0040: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::TurnSpeed
    IL_0045: ldloca.s class V_2
    IL_0047: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_004c: brfalse.s     IL_005b
    IL_004e: ldarg.0
    IL_004f: ldloca.s class V_2
    IL_0051: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<single>()
    IL_0056: stfld single Player::TurnSpeed
    IL_005b: ldarg.1
    IL_005c: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::Gravity
    IL_0061: ldloca.s class V_3
    IL_0063: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_0068: brfalse.s     IL_0077
    IL_006a: ldarg.0
    IL_006b: ldloca.s class V_3
    IL_006d: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<single>()
    IL_0072: stfld single Player::Gravity
    IL_0077: ldarg.1
    IL_0078: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::JumpVelocity
    IL_007d: ldloca.s class V_4
    IL_007f: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_0084: brfalse.s     IL_0093
    IL_0086: ldarg.0
    IL_0087: ldloca.s class V_4
    IL_0089: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<single>()
    IL_008e: stfld single Player::JumpVelocity
    IL_0093: ldarg.1
    IL_0094: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::VoidY
    IL_0099: ldloca.s class V_5
    IL_009b: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_00a0: brfalse.s     IL_00af
    IL_00a2: ldarg.0
    IL_00a3: ldloca.s class V_5
    IL_00a5: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<single>()
    IL_00aa: stfld single Player::VoidY
    IL_00af: ldarg.1
    IL_00b0: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_camPivot
    IL_00b5: ldloca.s class V_6
    IL_00b7: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_00bc: brfalse.s     IL_00cb
    IL_00be: ldarg.0
    IL_00bf: ldloca.s class V_6
    IL_00c1: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<class [GodotSharp]Godot.Node3D>()
    IL_00c6: stfld class [GodotSharp]Godot.Node3D Player::_camPivot
    IL_00cb: ldarg.1
    IL_00cc: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_spawn
    IL_00d1: ldloca.s class V_7
    IL_00d3: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_00d8: brfalse.s     IL_00e7
    IL_00da: ldarg.0
    IL_00db: ldloca.s class V_7
    IL_00dd: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<valuetype [GodotSharp]Godot.Vector3>()
    IL_00e2: stfld valuetype [GodotSharp]Godot.Vector3 Player::_spawn
    IL_00e7: ldarg.1
    IL_00e8: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_jumpPrev
    IL_00ed: ldloca.s class V_8
    IL_00ef: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_00f4: brfalse.s     IL_0103
    IL_00f6: ldarg.0
    IL_00f7: ldloca.s class V_8
    IL_00f9: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<bool>()
    IL_00fe: stfld bool Player::_jumpPrev
    IL_0103: ldarg.1
    IL_0104: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_legL
    IL_0109: ldloca.s class V_9
    IL_010b: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_0110: brfalse.s     IL_011f
    IL_0112: ldarg.0
    IL_0113: ldloca.s class V_9
    IL_0115: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<class [GodotSharp]Godot.Node3D>()
    IL_011a: stfld class [GodotSharp]Godot.Node3D Player::_legL
    IL_011f: ldarg.1
    IL_0120: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_legR
    IL_0125: ldloca.s class V_10
    IL_0127: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_012c: brfalse.s     IL_013b
    IL_012e: ldarg.0
    IL_012f: ldloca.s class V_10
    IL_0131: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<class [GodotSharp]Godot.Node3D>()
    IL_0136: stfld class [GodotSharp]Godot.Node3D Player::_legR
    IL_013b: ldarg.1
    IL_013c: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_armL
    IL_0141: ldloca.s class V_11
    IL_0143: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_0148: brfalse.s     IL_0157
    IL_014a: ldarg.0
    IL_014b: ldloca.s class V_11
    IL_014d: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<class [GodotSharp]Godot.Node3D>()
    IL_0152: stfld class [GodotSharp]Godot.Node3D Player::_armL
    IL_0157: ldarg.1
    IL_0158: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_armR
    IL_015d: ldloca.s class V_12
    IL_015f: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_0164: brfalse.s     IL_0173
    IL_0166: ldarg.0
    IL_0167: ldloca.s class V_12
    IL_0169: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<class [GodotSharp]Godot.Node3D>()
    IL_016e: stfld class [GodotSharp]Godot.Node3D Player::_armR
    IL_0173: ldarg.1
    IL_0174: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_torso
    IL_0179: ldloca.s class V_13
    IL_017b: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_0180: brfalse.s     IL_018f
    IL_0182: ldarg.0
    IL_0183: ldloca.s class V_13
    IL_0185: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<class [GodotSharp]Godot.Node3D>()
    IL_018a: stfld class [GodotSharp]Godot.Node3D Player::_torso
    IL_018f: ldarg.1
    IL_0190: ldsfld class [GodotSharp]Godot.StringName Player/PropertyName::_walkPhase
    IL_0195: ldloca.s class V_14
    IL_0197: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_019c: brfalse.s     IL_01ab
    IL_019e: ldarg.0
    IL_019f: ldloca.s class V_14
    IL_01a1: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<single>()
    IL_01a6: stfld single Player::_walkPhase
    IL_01ab: ret
  } // End of method System.Void Player::RestoreGodotObjectData(Godot.Bridge.GodotSerializationInfo)
  .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x9168
    // Code size 73 (0x49)
    .maxstack 2
    .locals init()
    IL_0000: ldarg.0
    IL_0001: ldc.r4 6
    IL_0006: stfld single Player::Speed
    IL_000b: ldarg.0
    IL_000c: ldc.r4 12
    IL_0011: stfld single Player::Acceleration
    IL_0016: ldarg.0
    IL_0017: ldc.r4 12
    IL_001c: stfld single Player::TurnSpeed
    IL_0021: ldarg.0
    IL_0022: ldc.r4 22
    IL_0027: stfld single Player::Gravity
    IL_002c: ldarg.0
    IL_002d: ldc.r4 9
    IL_0032: stfld single Player::JumpVelocity
    IL_0037: ldarg.0
    IL_0038: ldc.r4 -12
    IL_003d: stfld single Player::VoidY
    IL_0042: ldarg.0
    IL_0043: call instance void class [GodotSharp]Godot.CharacterBody3D::.ctor()
    IL_0048: ret
  } // End of method System.Void Player::.ctor()
  .method private hidebysig specialname rtspecialname static default void .cctor() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x91C0
    // Code size 181 (0xB5)
    .maxstack 4
    .locals init()
    IL_0000: ldc.r4 0.44
    IL_0005: ldc.r4 0.35
    IL_000a: ldc.r4 0.24
    IL_000f: ldc.r4 1
    IL_0014: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_0019: stsfld valuetype [GodotSharp]Godot.Color Player::Cloak
    IL_001e: ldc.r4 0.66
    IL_0023: ldc.r4 0.58
    IL_0028: ldc.r4 0.44
    IL_002d: ldc.r4 1
    IL_0032: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_0037: stsfld valuetype [GodotSharp]Godot.Color Player::Tunic
    IL_003c: ldc.r4 0.82
    IL_0041: ldc.r4 0.63
    IL_0046: ldc.r4 0.48
    IL_004b: ldc.r4 1
    IL_0050: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_0055: stsfld valuetype [GodotSharp]Godot.Color Player::Skin
    IL_005a: ldc.r4 0.3
    IL_005f: ldc.r4 0.2
    IL_0064: ldc.r4 0.12
    IL_0069: ldc.r4 1
    IL_006e: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_0073: stsfld valuetype [GodotSharp]Godot.Color Player::Leather
    IL_0078: ldc.r4 0.2
    IL_007d: ldc.r4 0.14
    IL_0082: ldc.r4 0.09
    IL_0087: ldc.r4 1
    IL_008c: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_0091: stsfld valuetype [GodotSharp]Godot.Color Player::Boot
    IL_0096: ldc.r4 0.86
    IL_009b: ldc.r4 0.7
    IL_00a0: ldc.r4 0.33
    IL_00a5: ldc.r4 1
    IL_00aa: newobj instance void class valuetype [GodotSharp]Godot.Color::.ctor(single, single, single, single)
    IL_00af: stsfld valuetype [GodotSharp]Godot.Color Player::Gold
    IL_00b4: ret
  } // End of method System.Void Player::.cctor()

  .class nested public auto ansi beforefieldinit MethodName extends [GodotSharp]Godot.CharacterBody3D/MethodName
  {
    .field public static initonly class [GodotSharp]Godot.StringName _Ready
    .field public static initonly class [GodotSharp]Godot.StringName _PhysicsProcess
    .field public static initonly class [GodotSharp]Godot.StringName Animate
    .field public static initonly class [GodotSharp]Godot.StringName Respawn
    .field public static initonly class [GodotSharp]Godot.StringName BuildCollision
    .field public static initonly class [GodotSharp]Godot.StringName BuildBody
    .field public static initonly class [GodotSharp]Godot.StringName Limb3
    .field public static initonly class [GodotSharp]Godot.StringName Mesh
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0xA419
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.CharacterBody3D/MethodName::.ctor()
      IL_0006: ret
    } // End of method System.Void Player/MethodName::.ctor()
    .method private hidebysig specialname rtspecialname static default void .cctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0xA424
      // Code size 121 (0x79)
      .maxstack 1
      .locals init()
      IL_0000: ldstr "_Ready"
      IL_0005: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_000a: stsfld class [GodotSharp]Godot.StringName Player/MethodName::_Ready
      IL_000f: ldstr "_PhysicsProcess"
      IL_0014: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0019: stsfld class [GodotSharp]Godot.StringName Player/MethodName::_PhysicsProcess
      IL_001e: ldstr "Animate"
      IL_0023: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0028: stsfld class [GodotSharp]Godot.StringName Player/MethodName::Animate
      IL_002d: ldstr "Respawn"
      IL_0032: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0037: stsfld class [GodotSharp]Godot.StringName Player/MethodName::Respawn
      IL_003c: ldstr "BuildCollision"
      IL_0041: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0046: stsfld class [GodotSharp]Godot.StringName Player/MethodName::BuildCollision
      IL_004b: ldstr "BuildBody"
      IL_0050: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0055: stsfld class [GodotSharp]Godot.StringName Player/MethodName::BuildBody
      IL_005a: ldstr "Limb3"
      IL_005f: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0064: stsfld class [GodotSharp]Godot.StringName Player/MethodName::Limb3
      IL_0069: ldstr "Mesh"
      IL_006e: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0073: stsfld class [GodotSharp]Godot.StringName Player/MethodName::Mesh
      IL_0078: ret
    } // End of method System.Void Player/MethodName::.cctor()
  } // End of class Player/MethodName

  .class nested public auto ansi beforefieldinit PropertyName extends [GodotSharp]Godot.CharacterBody3D/PropertyName
  {
    .field public static initonly class [GodotSharp]Godot.StringName Speed
    .field public static initonly class [GodotSharp]Godot.StringName Acceleration
    .field public static initonly class [GodotSharp]Godot.StringName TurnSpeed
    .field public static initonly class [GodotSharp]Godot.StringName Gravity
    .field public static initonly class [GodotSharp]Godot.StringName JumpVelocity
    .field public static initonly class [GodotSharp]Godot.StringName VoidY
    .field public static initonly class [GodotSharp]Godot.StringName _camPivot
    .field public static initonly class [GodotSharp]Godot.StringName _spawn
    .field public static initonly class [GodotSharp]Godot.StringName _jumpPrev
    .field public static initonly class [GodotSharp]Godot.StringName _legL
    .field public static initonly class [GodotSharp]Godot.StringName _legR
    .field public static initonly class [GodotSharp]Godot.StringName _armL
    .field public static initonly class [GodotSharp]Godot.StringName _armR
    .field public static initonly class [GodotSharp]Godot.StringName _torso
    .field public static initonly class [GodotSharp]Godot.StringName _walkPhase
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0xA4A9
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.CharacterBody3D/PropertyName::.ctor()
      IL_0006: ret
    } // End of method System.Void Player/PropertyName::.ctor()
    .method private hidebysig specialname rtspecialname static default void .cctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0xA4B4
      // Code size 226 (0xE2)
      .maxstack 1
      .locals init()
      IL_0000: ldstr "Speed"
      IL_0005: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_000a: stsfld class [GodotSharp]Godot.StringName Player/PropertyName::Speed
      IL_000f: ldstr "Acceleration"
      IL_0014: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0019: stsfld class [GodotSharp]Godot.StringName Player/PropertyName::Acceleration
      IL_001e: ldstr "TurnSpeed"
      IL_0023: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0028: stsfld class [GodotSharp]Godot.StringName Player/PropertyName::TurnSpeed
      IL_002d: ldstr "Gravity"
      IL_0032: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0037: stsfld class [GodotSharp]Godot.StringName Player/PropertyName::Gravity
      IL_003c: ldstr "JumpVelocity"
      IL_0041: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0046: stsfld class [GodotSharp]Godot.StringName Player/PropertyName::JumpVelocity
      IL_004b: ldstr "VoidY"
      IL_0050: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0055: stsfld class [GodotSharp]Godot.StringName Player/PropertyName::VoidY
      IL_005a: ldstr "_camPivot"
      IL_005f: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0064: stsfld class [GodotSharp]Godot.StringName Player/PropertyName::_camPivot
      IL_0069: ldstr "_spawn"
      IL_006e: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0073: stsfld class [GodotSharp]Godot.StringName Player/PropertyName::_spawn
      IL_0078: ldstr "_jumpPrev"
      IL_007d: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0082: stsfld class [GodotSharp]Godot.StringName Player/PropertyName::_jumpPrev
      IL_0087: ldstr "_legL"
      IL_008c: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0091: stsfld class [GodotSharp]Godot.StringName Player/PropertyName::_legL
      IL_0096: ldstr "_legR"
      IL_009b: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_00a0: stsfld class [GodotSharp]Godot.StringName Player/PropertyName::_legR
      IL_00a5: ldstr "_armL"
      IL_00aa: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_00af: stsfld class [GodotSharp]Godot.StringName Player/PropertyName::_armL
      IL_00b4: ldstr "_armR"
      IL_00b9: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_00be: stsfld class [GodotSharp]Godot.StringName Player/PropertyName::_armR
      IL_00c3: ldstr "_torso"
      IL_00c8: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_00cd: stsfld class [GodotSharp]Godot.StringName Player/PropertyName::_torso
      IL_00d2: ldstr "_walkPhase"
      IL_00d7: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_00dc: stsfld class [GodotSharp]Godot.StringName Player/PropertyName::_walkPhase
      IL_00e1: ret
    } // End of method System.Void Player/PropertyName::.cctor()
  } // End of class Player/PropertyName

  .class nested public auto ansi beforefieldinit SignalName extends [GodotSharp]Godot.CharacterBody3D/SignalName
  {
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0xA5A2
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.CharacterBody3D/SignalName::.ctor()
      IL_0006: ret
    } // End of method System.Void Player/SignalName::.ctor()
  } // End of class Player/SignalName
} // End of class Player

.class public auto ansi beforefieldinit VirtualJoystick extends [GodotSharp]Godot.Control
{
  .custom instance void class [GodotSharp]Godot.ScriptPathAttribute::.ctor(string) = ( 01 00 20 72 65 73 3A 2F 2F 73 63 72 69 70 74 73 2F 56 69 72 74 75 61 6C 4A 6F 79 73 74 69 63 6B 2E 63 73 00 00 ) // ...res...scripts.VirtualJoystick.cs..
  .field public static valuetype [GodotSharp]Godot.Vector2 Motion
  .field private static int32 None
  .field private static int32 Mouse
  .field public single Radius
  .custom instance void class [GodotSharp]Godot.ExportAttribute::.ctor() = ( 01 00 00 00 00 00 00 00 00 00 00 00 00 ) // .............
  .field public single Deadzone
  .custom instance void class [GodotSharp]Godot.ExportAttribute::.ctor() = ( 01 00 00 00 00 00 00 00 00 00 00 00 00 ) // .............
  .field private class [GodotSharp]Godot.Control _base
  .field private class [GodotSharp]Godot.Control _knob
  .field private int32 _active
  .method public hidebysig virtual instance default void _Ready() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x9281
    // Code size 61 (0x3D)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: ldarg.0
    IL_0002: ldstr "Base"
    IL_0007: call [GodotSharp]Godot.NodePath class [GodotSharp]Godot.NodePath::op_Implicit(string)
    IL_000c: call instance !!0 class [GodotSharp]Godot.Node::GetNode<class [GodotSharp]Godot.Control>(Godot.NodePath)
    IL_0011: stfld class [GodotSharp]Godot.Control VirtualJoystick::_base
    IL_0016: ldarg.0
    IL_0017: ldarg.0
    IL_0018: ldstr "Base/Knob"
    IL_001d: call [GodotSharp]Godot.NodePath class [GodotSharp]Godot.NodePath::op_Implicit(string)
    IL_0022: call instance !!0 class [GodotSharp]Godot.Node::GetNode<class [GodotSharp]Godot.Control>(Godot.NodePath)
    IL_0027: stfld class [GodotSharp]Godot.Control VirtualJoystick::_knob
    IL_002c: call valuetype [GodotSharp]Godot.Vector2 class valuetype [GodotSharp]Godot.Vector2::get_Zero()
    IL_0031: stsfld valuetype [GodotSharp]Godot.Vector2 VirtualJoystick::Motion
    IL_0036: ldarg.0
    IL_0037: call instance void class VirtualJoystick::Reset()
    IL_003c: ret
  } // End of method System.Void VirtualJoystick::_Ready()
  .method private hidebysig instance default valuetype [GodotSharp]Godot.Vector2 Center() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x92BF
    // Code size 38 (0x26)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: ldfld class [GodotSharp]Godot.Control VirtualJoystick::_base
    IL_0006: callvirt instance valuetype [GodotSharp]Godot.Vector2 class [GodotSharp]Godot.Control::get_GlobalPosition()
    IL_000b: ldarg.0
    IL_000c: ldfld class [GodotSharp]Godot.Control VirtualJoystick::_base
    IL_0011: callvirt instance valuetype [GodotSharp]Godot.Vector2 class [GodotSharp]Godot.Control::get_Size()
    IL_0016: ldc.r4 0.5
    IL_001b: call valuetype [GodotSharp]Godot.Vector2 class valuetype [GodotSharp]Godot.Vector2::op_Multiply(valuetype [GodotSharp]Godot.Vector2, single)
    IL_0020: call valuetype [GodotSharp]Godot.Vector2 class valuetype [GodotSharp]Godot.Vector2::op_Addition(valuetype [GodotSharp]Godot.Vector2, valuetype [GodotSharp]Godot.Vector2)
    IL_0025: ret
  } // End of method Godot.Vector2 VirtualJoystick::Center()
  .method private hidebysig instance default bool InZone(valuetype [GodotSharp]Godot.Vector2 p) cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x92E6
    // Code size 31 (0x1F)
    .maxstack 8
    IL_0000: ldarga.s class p
    IL_0002: ldarg.0
    IL_0003: call instance valuetype [GodotSharp]Godot.Vector2 class VirtualJoystick::Center()
    IL_0008: call instance single class valuetype [GodotSharp]Godot.Vector2::DistanceTo(valuetype [GodotSharp]Godot.Vector2)
    IL_000d: ldarg.0
    IL_000e: ldfld single VirtualJoystick::Radius
    IL_0013: ldc.r4 1.6
    IL_0018: mul
    IL_0019: cgt.un
    IL_001b: ldc.i4.0
    IL_001c: ceq
    IL_001e: ret
  } // End of method System.Boolean VirtualJoystick::InZone(Godot.Vector2)
  .method public hidebysig virtual instance default void _Input(class [GodotSharp]Godot.InputEvent e) cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x9308
    // Code size 286 (0x11E)
    .maxstack 2
    .locals init(class [GodotSharp]Godot.InputEventScreenTouch V_0, class [GodotSharp]Godot.InputEventScreenTouch V_1, class [GodotSharp]Godot.InputEventScreenDrag V_2, class [GodotSharp]Godot.InputEventMouseButton V_3, class [GodotSharp]Godot.InputEventMouseMotion V_4, class [GodotSharp]Godot.InputEvent V_5)
    IL_0000: ldarg.1
    IL_0001: stloc.s class V_5
    IL_0003: ldloc.s class V_5
    IL_0005: isinst class Godot.InputEventScreenTouch
    IL_000a: stloc.0
    IL_000b: ldloc.0
    IL_000c: brtrue.s     IL_0038
    IL_000e: ldloc.s class V_5
    IL_0010: isinst class Godot.InputEventScreenDrag
    IL_0015: stloc.2
    IL_0016: ldloc.2
    IL_0017: brtrue.s     IL_0096
    IL_0019: ldloc.s class V_5
    IL_001b: isinst class Godot.InputEventMouseButton
    IL_0020: stloc.3
    IL_0021: ldloc.3
    IL_0022: brtrue     IL_00b1
    IL_0027: ldloc.s class V_5
    IL_0029: isinst class Godot.InputEventMouseMotion
    IL_002e: stloc.s class V_4
    IL_0030: ldloc.s class V_4
    IL_0032: brtrue     IL_0107
    IL_0037: ret
    IL_0038: ldloc.0
    IL_0039: callvirt instance bool class [GodotSharp]Godot.InputEventScreenTouch::get_Pressed()
    IL_003e: brfalse.s     IL_0071
    IL_0040: ldarg.0
    IL_0041: ldfld int32 VirtualJoystick::_active
    IL_0046: ldc.i4.s -99
    IL_0048: bne.un.s     IL_0071
    IL_004a: ldarg.0
    IL_004b: ldloc.0
    IL_004c: callvirt instance valuetype [GodotSharp]Godot.Vector2 class [GodotSharp]Godot.InputEventScreenTouch::get_Position()
    IL_0051: call instance bool class VirtualJoystick::InZone(valuetype [GodotSharp]Godot.Vector2)
    IL_0056: brfalse.s     IL_0071
    IL_0058: ldarg.0
    IL_0059: ldloc.0
    IL_005a: callvirt instance int32 class [GodotSharp]Godot.InputEventScreenTouch::get_Index()
    IL_005f: stfld int32 VirtualJoystick::_active
    IL_0064: ldarg.0
    IL_0065: ldloc.0
    IL_0066: callvirt instance valuetype [GodotSharp]Godot.Vector2 class [GodotSharp]Godot.InputEventScreenTouch::get_Position()
    IL_006b: call instance void class VirtualJoystick::UpdateStick(valuetype [GodotSharp]Godot.Vector2)
    IL_0070: ret
    IL_0071: ldloc.0
    IL_0072: stloc.1
    IL_0073: ldloc.1
    IL_0074: callvirt instance bool class [GodotSharp]Godot.InputEventScreenTouch::get_Pressed()
    IL_0079: brtrue     IL_011d
    IL_007e: ldloc.1
    IL_007f: callvirt instance int32 class [GodotSharp]Godot.InputEventScreenTouch::get_Index()
    IL_0084: ldarg.0
    IL_0085: ldfld int32 VirtualJoystick::_active
    IL_008a: bne.un     IL_011d
    IL_008f: ldarg.0
    IL_0090: call instance void class VirtualJoystick::Release()
    IL_0095: ret
    IL_0096: ldloc.2
    IL_0097: callvirt instance int32 class [GodotSharp]Godot.InputEventScreenDrag::get_Index()
    IL_009c: ldarg.0
    IL_009d: ldfld int32 VirtualJoystick::_active
    IL_00a2: bne.un.s     IL_011d
    IL_00a4: ldarg.0
    IL_00a5: ldloc.2
    IL_00a6: callvirt instance valuetype [GodotSharp]Godot.Vector2 class [GodotSharp]Godot.InputEventScreenDrag::get_Position()
    IL_00ab: call instance void class VirtualJoystick::UpdateStick(valuetype [GodotSharp]Godot.Vector2)
    IL_00b0: ret
    IL_00b1: ldloc.3
    IL_00b2: callvirt instance valuetype [GodotSharp]Godot.MouseButton class [GodotSharp]Godot.InputEventMouseButton::get_ButtonIndex()
    IL_00b7: ldc.i4.1
    IL_00b8: conv.i8
    IL_00b9: bne.un.s     IL_011d
    IL_00bb: ldloc.3
    IL_00bc: callvirt instance bool class [GodotSharp]Godot.InputEventMouseButton::get_Pressed()
    IL_00c1: brfalse.s     IL_00ef
    IL_00c3: ldarg.0
    IL_00c4: ldfld int32 VirtualJoystick::_active
    IL_00c9: ldc.i4.s -99
    IL_00cb: bne.un.s     IL_00ef
    IL_00cd: ldarg.0
    IL_00ce: ldloc.3
    IL_00cf: callvirt instance valuetype [GodotSharp]Godot.Vector2 class [GodotSharp]Godot.InputEventMouse::get_Position()
    IL_00d4: call instance bool class VirtualJoystick::InZone(valuetype [GodotSharp]Godot.Vector2)
    IL_00d9: brfalse.s     IL_00ef
    IL_00db: ldarg.0
    IL_00dc: ldc.i4.m1
    IL_00dd: stfld int32 VirtualJoystick::_active
    IL_00e2: ldarg.0
    IL_00e3: ldloc.3
    IL_00e4: callvirt instance valuetype [GodotSharp]Godot.Vector2 class [GodotSharp]Godot.InputEventMouse::get_Position()
    IL_00e9: call instance void class VirtualJoystick::UpdateStick(valuetype [GodotSharp]Godot.Vector2)
    IL_00ee: ret
    IL_00ef: ldloc.3
    IL_00f0: callvirt instance bool class [GodotSharp]Godot.InputEventMouseButton::get_Pressed()
    IL_00f5: brtrue.s     IL_011d
    IL_00f7: ldarg.0
    IL_00f8: ldfld int32 VirtualJoystick::_active
    IL_00fd: ldc.i4.m1
    IL_00fe: bne.un.s     IL_011d
    IL_0100: ldarg.0
    IL_0101: call instance void class VirtualJoystick::Release()
    IL_0106: ret
    IL_0107: ldarg.0
    IL_0108: ldfld int32 VirtualJoystick::_active
    IL_010d: ldc.i4.m1
    IL_010e: bne.un.s     IL_011d
    IL_0110: ldarg.0
    IL_0111: ldloc.s class V_4
    IL_0113: callvirt instance valuetype [GodotSharp]Godot.Vector2 class [GodotSharp]Godot.InputEventMouse::get_Position()
    IL_0118: call instance void class VirtualJoystick::UpdateStick(valuetype [GodotSharp]Godot.Vector2)
    IL_011d: ret
  } // End of method System.Void VirtualJoystick::_Input(Godot.InputEvent)
  .method private hidebysig instance default void UpdateStick(valuetype [GodotSharp]Godot.Vector2 pos) cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x9434
    // Code size 153 (0x99)
    .maxstack 4
    .locals init(valuetype [GodotSharp]Godot.Vector2 V_0, valuetype [GodotSharp]Godot.Vector2 V_1)
    IL_0000: ldarg.1
    IL_0001: ldarg.0
    IL_0002: call instance valuetype [GodotSharp]Godot.Vector2 class VirtualJoystick::Center()
    IL_0007: call valuetype [GodotSharp]Godot.Vector2 class valuetype [GodotSharp]Godot.Vector2::op_Subtraction(valuetype [GodotSharp]Godot.Vector2, valuetype [GodotSharp]Godot.Vector2)
    IL_000c: stloc.0
    IL_000d: ldloca.s class V_0
    IL_000f: call instance single class valuetype [GodotSharp]Godot.Vector2::Length()
    IL_0014: ldarg.0
    IL_0015: ldfld single VirtualJoystick::Radius
    IL_001a: ble.un.s     IL_002f
    IL_001c: ldloca.s class V_0
    IL_001e: call instance valuetype [GodotSharp]Godot.Vector2 class valuetype [GodotSharp]Godot.Vector2::Normalized()
    IL_0023: ldarg.0
    IL_0024: ldfld single VirtualJoystick::Radius
    IL_0029: call valuetype [GodotSharp]Godot.Vector2 class valuetype [GodotSharp]Godot.Vector2::op_Multiply(valuetype [GodotSharp]Godot.Vector2, single)
    IL_002e: stloc.0
    IL_002f: ldarg.0
    IL_0030: ldfld class [GodotSharp]Godot.Control VirtualJoystick::_knob
    IL_0035: ldarg.0
    IL_0036: ldfld class [GodotSharp]Godot.Control VirtualJoystick::_base
    IL_003b: callvirt instance valuetype [GodotSharp]Godot.Vector2 class [GodotSharp]Godot.Control::get_Size()
    IL_0040: ldc.r4 0.5
    IL_0045: call valuetype [GodotSharp]Godot.Vector2 class valuetype [GodotSharp]Godot.Vector2::op_Multiply(valuetype [GodotSharp]Godot.Vector2, single)
    IL_004a: ldloc.0
    IL_004b: call valuetype [GodotSharp]Godot.Vector2 class valuetype [GodotSharp]Godot.Vector2::op_Addition(valuetype [GodotSharp]Godot.Vector2, valuetype [GodotSharp]Godot.Vector2)
    IL_0050: ldarg.0
    IL_0051: ldfld class [GodotSharp]Godot.Control VirtualJoystick::_knob
    IL_0056: callvirt instance valuetype [GodotSharp]Godot.Vector2 class [GodotSharp]Godot.Control::get_Size()
    IL_005b: ldc.r4 0.5
    IL_0060: call valuetype [GodotSharp]Godot.Vector2 class valuetype [GodotSharp]Godot.Vector2::op_Multiply(valuetype [GodotSharp]Godot.Vector2, single)
    IL_0065: call valuetype [GodotSharp]Godot.Vector2 class valuetype [GodotSharp]Godot.Vector2::op_Subtraction(valuetype [GodotSharp]Godot.Vector2, valuetype [GodotSharp]Godot.Vector2)
    IL_006a: callvirt instance void class [GodotSharp]Godot.Control::set_Position(valuetype [GodotSharp]Godot.Vector2)
    IL_006f: ldloc.0
    IL_0070: ldarg.0
    IL_0071: ldfld single VirtualJoystick::Radius
    IL_0076: call valuetype [GodotSharp]Godot.Vector2 class valuetype [GodotSharp]Godot.Vector2::op_Division(valuetype [GodotSharp]Godot.Vector2, single)
    IL_007b: stloc.1
    IL_007c: ldloca.s class V_1
    IL_007e: call instance single class valuetype [GodotSharp]Godot.Vector2::Length()
    IL_0083: ldarg.0
    IL_0084: ldfld single VirtualJoystick::Deadzone
    IL_0089: blt.s     IL_008e
    IL_008b: ldloc.1
    IL_008c: br.s     IL_0093
    IL_008e: call valuetype [GodotSharp]Godot.Vector2 class valuetype [GodotSharp]Godot.Vector2::get_Zero()
    IL_0093: stsfld valuetype [GodotSharp]Godot.Vector2 VirtualJoystick::Motion
    IL_0098: ret
  } // End of method System.Void VirtualJoystick::UpdateStick(Godot.Vector2)
  .method private hidebysig instance default void Release() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x94D9
    // Code size 15 (0xF)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: ldc.i4.s -99
    IL_0003: stfld int32 VirtualJoystick::_active
    IL_0008: ldarg.0
    IL_0009: call instance void class VirtualJoystick::Reset()
    IL_000e: ret
  } // End of method System.Void VirtualJoystick::Release()
  .method private hidebysig instance default void Reset() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x94EC
    // Code size 77 (0x4D)
    .maxstack 4
    .locals init()
    IL_0000: call valuetype [GodotSharp]Godot.Vector2 class valuetype [GodotSharp]Godot.Vector2::get_Zero()
    IL_0005: stsfld valuetype [GodotSharp]Godot.Vector2 VirtualJoystick::Motion
    IL_000a: ldarg.0
    IL_000b: ldfld class [GodotSharp]Godot.Control VirtualJoystick::_knob
    IL_0010: brfalse.s     IL_004c
    IL_0012: ldarg.0
    IL_0013: ldfld class [GodotSharp]Godot.Control VirtualJoystick::_knob
    IL_0018: ldarg.0
    IL_0019: ldfld class [GodotSharp]Godot.Control VirtualJoystick::_base
    IL_001e: callvirt instance valuetype [GodotSharp]Godot.Vector2 class [GodotSharp]Godot.Control::get_Size()
    IL_0023: ldc.r4 0.5
    IL_0028: call valuetype [GodotSharp]Godot.Vector2 class valuetype [GodotSharp]Godot.Vector2::op_Multiply(valuetype [GodotSharp]Godot.Vector2, single)
    IL_002d: ldarg.0
    IL_002e: ldfld class [GodotSharp]Godot.Control VirtualJoystick::_knob
    IL_0033: callvirt instance valuetype [GodotSharp]Godot.Vector2 class [GodotSharp]Godot.Control::get_Size()
    IL_0038: ldc.r4 0.5
    IL_003d: call valuetype [GodotSharp]Godot.Vector2 class valuetype [GodotSharp]Godot.Vector2::op_Multiply(valuetype [GodotSharp]Godot.Vector2, single)
    IL_0042: call valuetype [GodotSharp]Godot.Vector2 class valuetype [GodotSharp]Godot.Vector2::op_Subtraction(valuetype [GodotSharp]Godot.Vector2, valuetype [GodotSharp]Godot.Vector2)
    IL_0047: callvirt instance void class [GodotSharp]Godot.Control::set_Position(valuetype [GodotSharp]Godot.Vector2)
    IL_004c: ret
  } // End of method System.Void VirtualJoystick::Reset()
  .method hidebysig static default [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo> GetGodotMethodList() cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x9548
    // Code size 458 (0x1CA)
    .maxstack 14
    .locals init()
    IL_0000: ldc.i4.7
    IL_0001: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::.ctor(int32)
    IL_0006: dup
    IL_0007: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/MethodName::_Ready
    IL_000c: ldc.i4.0
    IL_000d: conv.i8
    IL_000e: ldstr ""
    IL_0013: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0018: ldc.i4.0
    IL_0019: conv.i8
    IL_001a: ldstr ""
    IL_001f: ldc.i4.6
    IL_0020: conv.i8
    IL_0021: ldc.i4.0
    IL_0022: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0027: ldc.i4.1
    IL_0028: conv.i8
    IL_0029: ldnull
    IL_002a: ldnull
    IL_002b: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_0030: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_0035: dup
    IL_0036: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/MethodName::Center
    IL_003b: ldc.i4.5
    IL_003c: conv.i8
    IL_003d: ldstr ""
    IL_0042: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0047: ldc.i4.0
    IL_0048: conv.i8
    IL_0049: ldstr ""
    IL_004e: ldc.i4.6
    IL_004f: conv.i8
    IL_0050: ldc.i4.0
    IL_0051: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0056: ldc.i4.1
    IL_0057: conv.i8
    IL_0058: ldnull
    IL_0059: ldnull
    IL_005a: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_005f: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_0064: dup
    IL_0065: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/MethodName::InZone
    IL_006a: ldc.i4.1
    IL_006b: conv.i8
    IL_006c: ldstr ""
    IL_0071: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0076: ldc.i4.0
    IL_0077: conv.i8
    IL_0078: ldstr ""
    IL_007d: ldc.i4.6
    IL_007e: conv.i8
    IL_007f: ldc.i4.0
    IL_0080: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0085: ldc.i4.1
    IL_0086: conv.i8
    IL_0087: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_008c: dup
    IL_008d: ldc.i4.5
    IL_008e: conv.i8
    IL_008f: ldstr "p"
    IL_0094: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0099: ldc.i4.0
    IL_009a: conv.i8
    IL_009b: ldstr ""
    IL_00a0: ldc.i4.6
    IL_00a1: conv.i8
    IL_00a2: ldc.i4.0
    IL_00a3: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_00a8: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_00ad: ldnull
    IL_00ae: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_00b3: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_00b8: dup
    IL_00b9: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/MethodName::_Input
    IL_00be: ldc.i4.0
    IL_00bf: conv.i8
    IL_00c0: ldstr ""
    IL_00c5: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_00ca: ldc.i4.0
    IL_00cb: conv.i8
    IL_00cc: ldstr ""
    IL_00d1: ldc.i4.6
    IL_00d2: conv.i8
    IL_00d3: ldc.i4.0
    IL_00d4: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_00d9: ldc.i4.1
    IL_00da: conv.i8
    IL_00db: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_00e0: dup
    IL_00e1: ldc.i4.s 24
    IL_00e3: conv.i8
    IL_00e4: ldstr "e"
    IL_00e9: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_00ee: ldc.i4.0
    IL_00ef: conv.i8
    IL_00f0: ldstr ""
    IL_00f5: ldc.i4.6
    IL_00f6: conv.i8
    IL_00f7: ldstr "InputEvent"
    IL_00fc: newobj instance void class [GodotSharp]Godot.StringName::.ctor(string)
    IL_0101: ldc.i4.0
    IL_0102: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, [GodotSharp]Godot.StringName, bool)
    IL_0107: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_010c: ldnull
    IL_010d: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_0112: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_0117: dup
    IL_0118: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/MethodName::UpdateStick
    IL_011d: ldc.i4.0
    IL_011e: conv.i8
    IL_011f: ldstr ""
    IL_0124: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_0129: ldc.i4.0
    IL_012a: conv.i8
    IL_012b: ldstr ""
    IL_0130: ldc.i4.6
    IL_0131: conv.i8
    IL_0132: ldc.i4.0
    IL_0133: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0138: ldc.i4.1
    IL_0139: conv.i8
    IL_013a: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_013f: dup
    IL_0140: ldc.i4.5
    IL_0141: conv.i8
    IL_0142: ldstr "pos"
    IL_0147: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_014c: ldc.i4.0
    IL_014d: conv.i8
    IL_014e: ldstr ""
    IL_0153: ldc.i4.6
    IL_0154: conv.i8
    IL_0155: ldc.i4.0
    IL_0156: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_015b: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0160: ldnull
    IL_0161: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_0166: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_016b: dup
    IL_016c: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/MethodName::Release
    IL_0171: ldc.i4.0
    IL_0172: conv.i8
    IL_0173: ldstr ""
    IL_0178: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_017d: ldc.i4.0
    IL_017e: conv.i8
    IL_017f: ldstr ""
    IL_0184: ldc.i4.6
    IL_0185: conv.i8
    IL_0186: ldc.i4.0
    IL_0187: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_018c: ldc.i4.1
    IL_018d: conv.i8
    IL_018e: ldnull
    IL_018f: ldnull
    IL_0190: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_0195: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_019a: dup
    IL_019b: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/MethodName::Reset
    IL_01a0: ldc.i4.0
    IL_01a1: conv.i8
    IL_01a2: ldstr ""
    IL_01a7: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
    IL_01ac: ldc.i4.0
    IL_01ad: conv.i8
    IL_01ae: ldstr ""
    IL_01b3: ldc.i4.6
    IL_01b4: conv.i8
    IL_01b5: ldc.i4.0
    IL_01b6: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_01bb: ldc.i4.1
    IL_01bc: conv.i8
    IL_01bd: ldnull
    IL_01be: ldnull
    IL_01bf: newobj instance void class valuetype [GodotSharp]Godot.Bridge.MethodInfo::.ctor([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Bridge.PropertyInfo, valuetype [GodotSharp]Godot.MethodFlags, [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>, [System.Collections]System.Collections.Generic.List`1<Godot.Variant>)
    IL_01c4: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.MethodInfo>::Add(var)
    IL_01c9: ret
  } // End of method System.Collections.Generic.List`1<Godot.Bridge.MethodInfo> VirtualJoystick::GetGodotMethodList()
  .method hidebysig virtual instance default bool InvokeGodotClassMethod(requiredmodifier 'method', valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs args, byreference ret) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x9720
    // Code size 325 (0x145)
    .maxstack 4
    .locals init(valuetype [GodotSharp]Godot.Vector2 V_0, bool V_1)
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/MethodName::_Ready
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_0025
    IL_000d: ldarga.s class args
    IL_000f: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0014: brtrue.s     IL_0025
    IL_0016: ldarg.0
    IL_0017: callvirt instance void class [GodotSharp]Godot.Node::_Ready()
    IL_001c: ldarg.3
    IL_001d: initobj class Godot.NativeInterop.godot_variant
    IL_0023: ldc.i4.1
    IL_0024: ret
    IL_0025: ldarg.1
    IL_0026: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/MethodName::Center
    IL_002b: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0030: brfalse.s     IL_0051
    IL_0032: ldarga.s class args
    IL_0034: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0039: brtrue.s     IL_0051
    IL_003b: ldarg.0
    IL_003c: call instance valuetype [GodotSharp]Godot.Vector2 class VirtualJoystick::Center()
    IL_0041: stloc.0
    IL_0042: ldarg.3
    IL_0043: ldloca.s class V_0
    IL_0045: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<valuetype [GodotSharp]Godot.Vector2>(!!0&)
    IL_004a: stobj class Godot.NativeInterop.godot_variant
    IL_004f: ldc.i4.1
    IL_0050: ret
    IL_0051: ldarg.1
    IL_0052: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/MethodName::InZone
    IL_0057: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_005c: brfalse.s     IL_008b
    IL_005e: ldarga.s class args
    IL_0060: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0065: ldc.i4.1
    IL_0066: bne.un.s     IL_008b
    IL_0068: ldarg.0
    IL_0069: ldarga.s class args
    IL_006b: ldc.i4.0
    IL_006c: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_0071: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<valuetype [GodotSharp]Godot.Vector2>(Godot.NativeInterop.godot_variant&)
    IL_0076: call instance bool class VirtualJoystick::InZone(valuetype [GodotSharp]Godot.Vector2)
    IL_007b: stloc.1
    IL_007c: ldarg.3
    IL_007d: ldloca.s class V_1
    IL_007f: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<bool>(!!0&)
    IL_0084: stobj class Godot.NativeInterop.godot_variant
    IL_0089: ldc.i4.1
    IL_008a: ret
    IL_008b: ldarg.1
    IL_008c: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/MethodName::_Input
    IL_0091: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0096: brfalse.s     IL_00be
    IL_0098: ldarga.s class args
    IL_009a: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_009f: ldc.i4.1
    IL_00a0: bne.un.s     IL_00be
    IL_00a2: ldarg.0
    IL_00a3: ldarga.s class args
    IL_00a5: ldc.i4.0
    IL_00a6: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_00ab: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<class [GodotSharp]Godot.InputEvent>(Godot.NativeInterop.godot_variant&)
    IL_00b0: callvirt instance void class [GodotSharp]Godot.Node::_Input([GodotSharp]Godot.InputEvent)
    IL_00b5: ldarg.3
    IL_00b6: initobj class Godot.NativeInterop.godot_variant
    IL_00bc: ldc.i4.1
    IL_00bd: ret
    IL_00be: ldarg.1
    IL_00bf: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/MethodName::UpdateStick
    IL_00c4: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_00c9: brfalse.s     IL_00f1
    IL_00cb: ldarga.s class args
    IL_00cd: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_00d2: ldc.i4.1
    IL_00d3: bne.un.s     IL_00f1
    IL_00d5: ldarg.0
    IL_00d6: ldarga.s class args
    IL_00d8: ldc.i4.0
    IL_00d9: call instance byreference class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Item(int32)
    IL_00de: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<valuetype [GodotSharp]Godot.Vector2>(Godot.NativeInterop.godot_variant&)
    IL_00e3: call instance void class VirtualJoystick::UpdateStick(valuetype [GodotSharp]Godot.Vector2)
    IL_00e8: ldarg.3
    IL_00e9: initobj class Godot.NativeInterop.godot_variant
    IL_00ef: ldc.i4.1
    IL_00f0: ret
    IL_00f1: ldarg.1
    IL_00f2: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/MethodName::Release
    IL_00f7: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_00fc: brfalse.s     IL_0116
    IL_00fe: ldarga.s class args
    IL_0100: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_0105: brtrue.s     IL_0116
    IL_0107: ldarg.0
    IL_0108: call instance void class VirtualJoystick::Release()
    IL_010d: ldarg.3
    IL_010e: initobj class Godot.NativeInterop.godot_variant
    IL_0114: ldc.i4.1
    IL_0115: ret
    IL_0116: ldarg.1
    IL_0117: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/MethodName::Reset
    IL_011c: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0121: brfalse.s     IL_013b
    IL_0123: ldarga.s class args
    IL_0125: call instance int32 class valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs::get_Count()
    IL_012a: brtrue.s     IL_013b
    IL_012c: ldarg.0
    IL_012d: call instance void class VirtualJoystick::Reset()
    IL_0132: ldarg.3
    IL_0133: initobj class Godot.NativeInterop.godot_variant
    IL_0139: ldc.i4.1
    IL_013a: ret
    IL_013b: ldarg.0
    IL_013c: ldarg.1
    IL_013d: ldarg.2
    IL_013e: ldarg.3
    IL_013f: call instance bool class [GodotSharp]Godot.Control::InvokeGodotClassMethod(requiredmodifier, valuetype [GodotSharp]Godot.NativeInterop.NativeVariantPtrArgs, byreference)
    IL_0144: ret
  } // End of method System.Boolean VirtualJoystick::InvokeGodotClassMethod(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute),Godot.NativeInterop.NativeVariantPtrArgs,Godot.NativeInterop.godot_variant&)
  .method hidebysig virtual instance default bool HasGodotClassMethod(requiredmodifier 'method') cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x9874
    // Code size 113 (0x71)
    .maxstack 2
    .locals init()
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/MethodName::_Ready
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_000f
    IL_000d: ldc.i4.1
    IL_000e: ret
    IL_000f: ldarg.1
    IL_0010: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/MethodName::Center
    IL_0015: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_001a: brfalse.s     IL_001e
    IL_001c: ldc.i4.1
    IL_001d: ret
    IL_001e: ldarg.1
    IL_001f: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/MethodName::InZone
    IL_0024: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0029: brfalse.s     IL_002d
    IL_002b: ldc.i4.1
    IL_002c: ret
    IL_002d: ldarg.1
    IL_002e: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/MethodName::_Input
    IL_0033: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0038: brfalse.s     IL_003c
    IL_003a: ldc.i4.1
    IL_003b: ret
    IL_003c: ldarg.1
    IL_003d: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/MethodName::UpdateStick
    IL_0042: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0047: brfalse.s     IL_004b
    IL_0049: ldc.i4.1
    IL_004a: ret
    IL_004b: ldarg.1
    IL_004c: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/MethodName::Release
    IL_0051: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0056: brfalse.s     IL_005a
    IL_0058: ldc.i4.1
    IL_0059: ret
    IL_005a: ldarg.1
    IL_005b: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/MethodName::Reset
    IL_0060: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0065: brfalse.s     IL_0069
    IL_0067: ldc.i4.1
    IL_0068: ret
    IL_0069: ldarg.0
    IL_006a: ldarg.1
    IL_006b: call instance bool class [GodotSharp]Godot.Control::HasGodotClassMethod(requiredmodifier)
    IL_0070: ret
  } // End of method System.Boolean VirtualJoystick::HasGodotClassMethod(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute))
  .method hidebysig virtual instance default bool SetGodotClassPropertyValue(requiredmodifier name, requiredmodifier 'value') cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    .param [2]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x98F4
    // Code size 144 (0x90)
    .maxstack 3
    .locals init()
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/PropertyName::Radius
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_001b
    IL_000d: ldarg.0
    IL_000e: ldarg.2
    IL_000f: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<single>(Godot.NativeInterop.godot_variant&)
    IL_0014: stfld single VirtualJoystick::Radius
    IL_0019: ldc.i4.1
    IL_001a: ret
    IL_001b: ldarg.1
    IL_001c: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/PropertyName::Deadzone
    IL_0021: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0026: brfalse.s     IL_0036
    IL_0028: ldarg.0
    IL_0029: ldarg.2
    IL_002a: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<single>(Godot.NativeInterop.godot_variant&)
    IL_002f: stfld single VirtualJoystick::Deadzone
    IL_0034: ldc.i4.1
    IL_0035: ret
    IL_0036: ldarg.1
    IL_0037: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/PropertyName::_base
    IL_003c: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0041: brfalse.s     IL_0051
    IL_0043: ldarg.0
    IL_0044: ldarg.2
    IL_0045: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<class [GodotSharp]Godot.Control>(Godot.NativeInterop.godot_variant&)
    IL_004a: stfld class [GodotSharp]Godot.Control VirtualJoystick::_base
    IL_004f: ldc.i4.1
    IL_0050: ret
    IL_0051: ldarg.1
    IL_0052: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/PropertyName::_knob
    IL_0057: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_005c: brfalse.s     IL_006c
    IL_005e: ldarg.0
    IL_005f: ldarg.2
    IL_0060: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<class [GodotSharp]Godot.Control>(Godot.NativeInterop.godot_variant&)
    IL_0065: stfld class [GodotSharp]Godot.Control VirtualJoystick::_knob
    IL_006a: ldc.i4.1
    IL_006b: ret
    IL_006c: ldarg.1
    IL_006d: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/PropertyName::_active
    IL_0072: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_0077: brfalse.s     IL_0087
    IL_0079: ldarg.0
    IL_007a: ldarg.2
    IL_007b: call !!0 class [GodotSharp]Godot.NativeInterop.VariantUtils::ConvertTo<int32>(Godot.NativeInterop.godot_variant&)
    IL_0080: stfld int32 VirtualJoystick::_active
    IL_0085: ldc.i4.1
    IL_0086: ret
    IL_0087: ldarg.0
    IL_0088: ldarg.1
    IL_0089: ldarg.2
    IL_008a: call instance bool class [GodotSharp]Godot.GodotObject::SetGodotClassPropertyValue(requiredmodifier, requiredmodifier)
    IL_008f: ret
  } // End of method System.Boolean VirtualJoystick::SetGodotClassPropertyValue(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute),Godot.NativeInterop.godot_variant& modreq(System.Runtime.InteropServices.InAttribute))
  .method hidebysig virtual instance default bool GetGodotClassPropertyValue(requiredmodifier name, byreference 'value') cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    .param [1]
    .custom instance void class [System.Runtime]System.Runtime.CompilerServices.IsReadOnlyAttribute::.ctor() = ( 01 00 00 00 ) // ....
    // Method begins at Relative Virtual Address (RVA) 0x9990
    // Code size 169 (0xA9)
    .maxstack 3
    .locals init()
    IL_0000: ldarg.1
    IL_0001: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/PropertyName::Radius
    IL_0006: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_000b: brfalse.s     IL_0020
    IL_000d: ldarg.2
    IL_000e: ldarg.0
    IL_000f: ldflda single VirtualJoystick::Radius
    IL_0014: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<single>(!!0&)
    IL_0019: stobj class Godot.NativeInterop.godot_variant
    IL_001e: ldc.i4.1
    IL_001f: ret
    IL_0020: ldarg.1
    IL_0021: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/PropertyName::Deadzone
    IL_0026: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_002b: brfalse.s     IL_0040
    IL_002d: ldarg.2
    IL_002e: ldarg.0
    IL_002f: ldflda single VirtualJoystick::Deadzone
    IL_0034: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<single>(!!0&)
    IL_0039: stobj class Godot.NativeInterop.godot_variant
    IL_003e: ldc.i4.1
    IL_003f: ret
    IL_0040: ldarg.1
    IL_0041: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/PropertyName::_base
    IL_0046: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_004b: brfalse.s     IL_0060
    IL_004d: ldarg.2
    IL_004e: ldarg.0
    IL_004f: ldflda class [GodotSharp]Godot.Control VirtualJoystick::_base
    IL_0054: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<class [GodotSharp]Godot.Control>(!!0&)
    IL_0059: stobj class Godot.NativeInterop.godot_variant
    IL_005e: ldc.i4.1
    IL_005f: ret
    IL_0060: ldarg.1
    IL_0061: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/PropertyName::_knob
    IL_0066: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_006b: brfalse.s     IL_0080
    IL_006d: ldarg.2
    IL_006e: ldarg.0
    IL_006f: ldflda class [GodotSharp]Godot.Control VirtualJoystick::_knob
    IL_0074: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<class [GodotSharp]Godot.Control>(!!0&)
    IL_0079: stobj class Godot.NativeInterop.godot_variant
    IL_007e: ldc.i4.1
    IL_007f: ret
    IL_0080: ldarg.1
    IL_0081: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/PropertyName::_active
    IL_0086: call bool class [GodotSharp]Godot.StringName::op_Equality(byreference, [GodotSharp]Godot.StringName)
    IL_008b: brfalse.s     IL_00a0
    IL_008d: ldarg.2
    IL_008e: ldarg.0
    IL_008f: ldflda int32 VirtualJoystick::_active
    IL_0094: call Godot.NativeInterop.godot_variant class [GodotSharp]Godot.NativeInterop.VariantUtils::CreateFrom<int32>(!!0&)
    IL_0099: stobj class Godot.NativeInterop.godot_variant
    IL_009e: ldc.i4.1
    IL_009f: ret
    IL_00a0: ldarg.0
    IL_00a1: ldarg.1
    IL_00a2: ldarg.2
    IL_00a3: call instance bool class [GodotSharp]Godot.GodotObject::GetGodotClassPropertyValue(requiredmodifier, byreference)
    IL_00a8: ret
  } // End of method System.Boolean VirtualJoystick::GetGodotClassPropertyValue(Godot.NativeInterop.godot_string_name& modreq(System.Runtime.InteropServices.InAttribute),Godot.NativeInterop.godot_variant&)
  .method hidebysig static default [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo> GetGodotPropertyList() cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x9A48
    // Code size 168 (0xA8)
    .maxstack 8
    .locals init()
    IL_0000: newobj instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::.ctor()
    IL_0005: dup
    IL_0006: ldc.i4.3
    IL_0007: conv.i8
    IL_0008: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/PropertyName::Radius
    IL_000d: ldc.i4.0
    IL_000e: conv.i8
    IL_000f: ldstr ""
    IL_0014: ldc.i4 4102
    IL_0019: conv.i8
    IL_001a: ldc.i4.1
    IL_001b: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0020: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0025: dup
    IL_0026: ldc.i4.3
    IL_0027: conv.i8
    IL_0028: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/PropertyName::Deadzone
    IL_002d: ldc.i4.0
    IL_002e: conv.i8
    IL_002f: ldstr ""
    IL_0034: ldc.i4 4102
    IL_0039: conv.i8
    IL_003a: ldc.i4.1
    IL_003b: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0040: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0045: dup
    IL_0046: ldc.i4.s 24
    IL_0048: conv.i8
    IL_0049: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/PropertyName::_base
    IL_004e: ldc.i4.0
    IL_004f: conv.i8
    IL_0050: ldstr ""
    IL_0055: ldc.i4 4096
    IL_005a: conv.i8
    IL_005b: ldc.i4.0
    IL_005c: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0061: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0066: dup
    IL_0067: ldc.i4.s 24
    IL_0069: conv.i8
    IL_006a: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/PropertyName::_knob
    IL_006f: ldc.i4.0
    IL_0070: conv.i8
    IL_0071: ldstr ""
    IL_0076: ldc.i4 4096
    IL_007b: conv.i8
    IL_007c: ldc.i4.0
    IL_007d: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_0082: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_0087: dup
    IL_0088: ldc.i4.2
    IL_0089: conv.i8
    IL_008a: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/PropertyName::_active
    IL_008f: ldc.i4.0
    IL_0090: conv.i8
    IL_0091: ldstr ""
    IL_0096: ldc.i4 4096
    IL_009b: conv.i8
    IL_009c: ldc.i4.0
    IL_009d: newobj instance void class valuetype [GodotSharp]Godot.Bridge.PropertyInfo::.ctor(valuetype [GodotSharp]Godot.Variant/Type, [GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.PropertyHint, string, valuetype [GodotSharp]Godot.PropertyUsageFlags, bool)
    IL_00a2: callvirt instance void class [System.Collections]System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo>::Add(var)
    IL_00a7: ret
  } // End of method System.Collections.Generic.List`1<Godot.Bridge.PropertyInfo> VirtualJoystick::GetGodotPropertyList()
  .method hidebysig virtual instance default void SaveGodotObjectData(class [GodotSharp]Godot.Bridge.GodotSerializationInfo info) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x9AFC
    // Code size 118 (0x76)
    .maxstack 3
    .locals init()
    IL_0000: ldarg.0
    IL_0001: ldarg.1
    IL_0002: call instance void class [GodotSharp]Godot.GodotObject::SaveGodotObjectData([GodotSharp]Godot.Bridge.GodotSerializationInfo)
    IL_0007: ldarg.1
    IL_0008: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/PropertyName::Radius
    IL_000d: ldarg.0
    IL_000e: ldflda single VirtualJoystick::Radius
    IL_0013: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<single>(!!0&)
    IL_0018: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_001d: ldarg.1
    IL_001e: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/PropertyName::Deadzone
    IL_0023: ldarg.0
    IL_0024: ldflda single VirtualJoystick::Deadzone
    IL_0029: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<single>(!!0&)
    IL_002e: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_0033: ldarg.1
    IL_0034: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/PropertyName::_base
    IL_0039: ldarg.0
    IL_003a: ldflda class [GodotSharp]Godot.Control VirtualJoystick::_base
    IL_003f: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<class [GodotSharp]Godot.Control>(!!0&)
    IL_0044: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_0049: ldarg.1
    IL_004a: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/PropertyName::_knob
    IL_004f: ldarg.0
    IL_0050: ldflda class [GodotSharp]Godot.Control VirtualJoystick::_knob
    IL_0055: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<class [GodotSharp]Godot.Control>(!!0&)
    IL_005a: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_005f: ldarg.1
    IL_0060: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/PropertyName::_active
    IL_0065: ldarg.0
    IL_0066: ldflda int32 VirtualJoystick::_active
    IL_006b: call Godot.Variant class valuetype [GodotSharp]Godot.Variant::From<int32>(!!0&)
    IL_0070: callvirt instance void class [GodotSharp]Godot.Bridge.GodotSerializationInfo::AddProperty([GodotSharp]Godot.StringName, valuetype [GodotSharp]Godot.Variant)
    IL_0075: ret
  } // End of method System.Void VirtualJoystick::SaveGodotObjectData(Godot.Bridge.GodotSerializationInfo)
  .method hidebysig virtual instance default void RestoreGodotObjectData(class [GodotSharp]Godot.Bridge.GodotSerializationInfo info) cil managed
  {
    .custom instance void class [System.Runtime]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System.Runtime]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) // ........
    // Method begins at Relative Virtual Address (RVA) 0x9B80
    // Code size 148 (0x94)
    .maxstack 3
    .locals init(valuetype [GodotSharp]Godot.Variant V_0, valuetype [GodotSharp]Godot.Variant V_1, valuetype [GodotSharp]Godot.Variant V_2, valuetype [GodotSharp]Godot.Variant V_3, valuetype [GodotSharp]Godot.Variant V_4)
    IL_0000: ldarg.0
    IL_0001: ldarg.1
    IL_0002: call instance void class [GodotSharp]Godot.GodotObject::RestoreGodotObjectData([GodotSharp]Godot.Bridge.GodotSerializationInfo)
    IL_0007: ldarg.1
    IL_0008: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/PropertyName::Radius
    IL_000d: ldloca.s class V_0
    IL_000f: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_0014: brfalse.s     IL_0023
    IL_0016: ldarg.0
    IL_0017: ldloca.s class V_0
    IL_0019: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<single>()
    IL_001e: stfld single VirtualJoystick::Radius
    IL_0023: ldarg.1
    IL_0024: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/PropertyName::Deadzone
    IL_0029: ldloca.s class V_1
    IL_002b: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_0030: brfalse.s     IL_003f
    IL_0032: ldarg.0
    IL_0033: ldloca.s class V_1
    IL_0035: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<single>()
    IL_003a: stfld single VirtualJoystick::Deadzone
    IL_003f: ldarg.1
    IL_0040: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/PropertyName::_base
    IL_0045: ldloca.s class V_2
    IL_0047: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_004c: brfalse.s     IL_005b
    IL_004e: ldarg.0
    IL_004f: ldloca.s class V_2
    IL_0051: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<class [GodotSharp]Godot.Control>()
    IL_0056: stfld class [GodotSharp]Godot.Control VirtualJoystick::_base
    IL_005b: ldarg.1
    IL_005c: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/PropertyName::_knob
    IL_0061: ldloca.s class V_3
    IL_0063: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_0068: brfalse.s     IL_0077
    IL_006a: ldarg.0
    IL_006b: ldloca.s class V_3
    IL_006d: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<class [GodotSharp]Godot.Control>()
    IL_0072: stfld class [GodotSharp]Godot.Control VirtualJoystick::_knob
    IL_0077: ldarg.1
    IL_0078: ldsfld class [GodotSharp]Godot.StringName VirtualJoystick/PropertyName::_active
    IL_007d: ldloca.s class V_4
    IL_007f: callvirt instance bool class [GodotSharp]Godot.Bridge.GodotSerializationInfo::TryGetProperty([GodotSharp]Godot.StringName, byreference)
    IL_0084: brfalse.s     IL_0093
    IL_0086: ldarg.0
    IL_0087: ldloca.s class V_4
    IL_0089: call instance !!0 class valuetype [GodotSharp]Godot.Variant::As<int32>()
    IL_008e: stfld int32 VirtualJoystick::_active
    IL_0093: ret
  } // End of method System.Void VirtualJoystick::RestoreGodotObjectData(Godot.Bridge.GodotSerializationInfo)
  .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x9C20
    // Code size 37 (0x25)
    .maxstack 8
    IL_0000: ldarg.0
    IL_0001: ldc.r4 130
    IL_0006: stfld single VirtualJoystick::Radius
    IL_000b: ldarg.0
    IL_000c: ldc.r4 0.15
    IL_0011: stfld single VirtualJoystick::Deadzone
    IL_0016: ldarg.0
    IL_0017: ldc.i4.s -99
    IL_0019: stfld int32 VirtualJoystick::_active
    IL_001e: ldarg.0
    IL_001f: call instance void class [GodotSharp]Godot.Control::.ctor()
    IL_0024: ret
  } // End of method System.Void VirtualJoystick::.ctor()
  .method private hidebysig specialname rtspecialname static default void .cctor() cil managed
  {
    // Method begins at Relative Virtual Address (RVA) 0x9C46
    // Code size 11 (0xB)
    .maxstack 8
    IL_0000: call valuetype [GodotSharp]Godot.Vector2 class valuetype [GodotSharp]Godot.Vector2::get_Zero()
    IL_0005: stsfld valuetype [GodotSharp]Godot.Vector2 VirtualJoystick::Motion
    IL_000a: ret
  } // End of method System.Void VirtualJoystick::.cctor()

  .class nested public auto ansi beforefieldinit MethodName extends [GodotSharp]Godot.Control/MethodName
  {
    .field public static initonly class [GodotSharp]Godot.StringName _Ready
    .field public static initonly class [GodotSharp]Godot.StringName Center
    .field public static initonly class [GodotSharp]Godot.StringName InZone
    .field public static initonly class [GodotSharp]Godot.StringName _Input
    .field public static initonly class [GodotSharp]Godot.StringName UpdateStick
    .field public static initonly class [GodotSharp]Godot.StringName Release
    .field public static initonly class [GodotSharp]Godot.StringName Reset
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0xA5AA
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.Control/MethodName::.ctor()
      IL_0006: ret
    } // End of method System.Void VirtualJoystick/MethodName::.ctor()
    .method private hidebysig specialname rtspecialname static default void .cctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0xA5B4
      // Code size 106 (0x6A)
      .maxstack 1
      .locals init()
      IL_0000: ldstr "_Ready"
      IL_0005: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_000a: stsfld class [GodotSharp]Godot.StringName VirtualJoystick/MethodName::_Ready
      IL_000f: ldstr "Center"
      IL_0014: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0019: stsfld class [GodotSharp]Godot.StringName VirtualJoystick/MethodName::Center
      IL_001e: ldstr "InZone"
      IL_0023: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0028: stsfld class [GodotSharp]Godot.StringName VirtualJoystick/MethodName::InZone
      IL_002d: ldstr "_Input"
      IL_0032: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0037: stsfld class [GodotSharp]Godot.StringName VirtualJoystick/MethodName::_Input
      IL_003c: ldstr "UpdateStick"
      IL_0041: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0046: stsfld class [GodotSharp]Godot.StringName VirtualJoystick/MethodName::UpdateStick
      IL_004b: ldstr "Release"
      IL_0050: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0055: stsfld class [GodotSharp]Godot.StringName VirtualJoystick/MethodName::Release
      IL_005a: ldstr "Reset"
      IL_005f: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0064: stsfld class [GodotSharp]Godot.StringName VirtualJoystick/MethodName::Reset
      IL_0069: ret
    } // End of method System.Void VirtualJoystick/MethodName::.cctor()
  } // End of class VirtualJoystick/MethodName

  .class nested public auto ansi beforefieldinit PropertyName extends [GodotSharp]Godot.Control/PropertyName
  {
    .field public static initonly class [GodotSharp]Godot.StringName Radius
    .field public static initonly class [GodotSharp]Godot.StringName Deadzone
    .field public static initonly class [GodotSharp]Godot.StringName _base
    .field public static initonly class [GodotSharp]Godot.StringName _knob
    .field public static initonly class [GodotSharp]Godot.StringName _active
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0xA62A
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.Control/PropertyName::.ctor()
      IL_0006: ret
    } // End of method System.Void VirtualJoystick/PropertyName::.ctor()
    .method private hidebysig specialname rtspecialname static default void .cctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0xA634
      // Code size 76 (0x4C)
      .maxstack 1
      .locals init()
      IL_0000: ldstr "Radius"
      IL_0005: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_000a: stsfld class [GodotSharp]Godot.StringName VirtualJoystick/PropertyName::Radius
      IL_000f: ldstr "Deadzone"
      IL_0014: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0019: stsfld class [GodotSharp]Godot.StringName VirtualJoystick/PropertyName::Deadzone
      IL_001e: ldstr "_base"
      IL_0023: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0028: stsfld class [GodotSharp]Godot.StringName VirtualJoystick/PropertyName::_base
      IL_002d: ldstr "_knob"
      IL_0032: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0037: stsfld class [GodotSharp]Godot.StringName VirtualJoystick/PropertyName::_knob
      IL_003c: ldstr "_active"
      IL_0041: call [GodotSharp]Godot.StringName class [GodotSharp]Godot.StringName::op_Implicit(string)
      IL_0046: stsfld class [GodotSharp]Godot.StringName VirtualJoystick/PropertyName::_active
      IL_004b: ret
    } // End of method System.Void VirtualJoystick/PropertyName::.cctor()
  } // End of class VirtualJoystick/PropertyName

  .class nested public auto ansi beforefieldinit SignalName extends [GodotSharp]Godot.Control/SignalName
  {
    .method public hidebysig specialname rtspecialname instance default void .ctor() cil managed
    {
      // Method begins at Relative Virtual Address (RVA) 0xA68C
      // Code size 7 (0x7)
      .maxstack 8
      IL_0000: ldarg.0
      IL_0001: call instance void class [GodotSharp]Godot.Control/SignalName::.ctor()
      IL_0006: ret
    } // End of method System.Void VirtualJoystick/SignalName::.ctor()
  } // End of class VirtualJoystick/SignalName
} // End of class VirtualJoystick

.class private abstract auto ansi sealed beforefieldinit GodotPlugins.Game.Main extends [System.Runtime]System.Object
{
  .method private hidebysig static default valuetype [GodotSharp]Godot.NativeInterop.godot_bool InitializeFromGameProject(native int godotDllHandle, native int outManagedCallbacks, native int unmanagedCallbacks, int32 unmanagedCallbacksSize) cil managed
  {
    .custom instance void class [System.Runtime.InteropServices]System.Runtime.InteropServices.UnmanagedCallersOnlyAttribute::.ctor() = ( 01 00 01 00 53 0E 0A 45 6E 74 72 79 50 6F 69 6E 74 19 67 6F 64 6F 74 73 68 61 72 70 5F 67 61 6D 65 5F 6D 61 69 6E 5F 69 6E 69 74 ) // ....S..EntryPoint.godotsharp_game_main_init
    // Method begins at Relative Virtual Address (RVA) 0x9C54
    // Code size 99 (0x63)
    .maxstack 2
    .locals init(class [System.Runtime.InteropServices]System.Runtime.InteropServices.DllImportResolver V_0, valuetype [GodotSharp]Godot.NativeInterop.godot_bool V_1, class [System.Runtime]System.Exception V_2)
    .try
    {
      IL_0000: ldarg.0
      IL_0001: newobj instance void class [GodotSharp]Godot.NativeInterop.GodotDllImportResolver::.ctor([System.Runtime]System.IntPtr)
      IL_0006: ldftn instance [System.Runtime]System.IntPtr class [GodotSharp]Godot.NativeInterop.GodotDllImportResolver::OnResolveDllImport(string, [System.Runtime]System.Reflection.Assembly, [System.Runtime]System.Nullable`1<System.Runtime.InteropServices.DllImportSearchPath>)
      IL_000c: newobj instance void class [System.Runtime.InteropServices]System.Runtime.InteropServices.DllImportResolver::.ctor([System.Runtime]System.Object, [System.Runtime]System.IntPtr)
      IL_0011: stloc.0
      IL_0012: ldtoken class Godot.GodotObject
      IL_0017: call [System.Runtime]System.Type class [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
      IL_001c: callvirt instance [System.Runtime]System.Reflection.Assembly class [System.Runtime]System.Type::get_Assembly()
      IL_0021: ldloc.0
      IL_0022: call void class [System.Runtime.InteropServices]System.Runtime.InteropServices.NativeLibrary::SetDllImportResolver([System.Runtime]System.Reflection.Assembly, [System.Runtime.InteropServices]System.Runtime.InteropServices.DllImportResolver)
      IL_0027: ldarg.2
      IL_0028: ldarg.3
      IL_0029: call void class [GodotSharp]Godot.NativeInterop.NativeFuncs::Initialize([System.Runtime]System.IntPtr, int32)
      IL_002e: ldarg.1
      IL_002f: call void class [GodotSharp]Godot.Bridge.ManagedCallbacks::Create([System.Runtime]System.IntPtr)
      IL_0034: ldtoken class GodotPlugins.Game.Main
      IL_0039: call [System.Runtime]System.Type class [System.Runtime]System.Type::GetTypeFromHandle(valuetype [System.Runtime]System.RuntimeTypeHandle)
      IL_003e: callvirt instance [System.Runtime]System.Reflection.Assembly class [System.Runtime]System.Type::get_Assembly()
      IL_0043: call void class [GodotSharp]Godot.Bridge.ScriptManagerBridge::LookupScriptsInAssembly([System.Runtime]System.Reflection.Assembly)
      IL_0048: ldc.i4.1
      IL_0049: stloc.1
      IL_004a: leave.s       IL_0061
    }
    catch [System.Runtime]System.Exception
    {
      IL_004c: stloc.2
      IL_004d: call [System.Runtime]System.IO.TextWriter class [System.Console]System.Console::get_Error()
      IL_0052: ldloc.2
      IL_0053: callvirt instance void class [System.Runtime]System.IO.TextWriter::WriteLine([System.Runtime]System.Object)
      IL_0058: ldc.i4.0
      IL_0059: call valuetype [GodotSharp]Godot.NativeInterop.godot_bool class [GodotSharp]Godot.NativeInterop.GodotBoolExtensions::ToGodotBool(bool)
      IL_005e: stloc.1
      IL_005f: leave.s       IL_0061
    }
    IL_0061: ldloc.1
    IL_0062: ret
  } // End of method Godot.NativeInterop.godot_bool GodotPlugins.Game.Main::InitializeFromGameProject(System.IntPtr,System.IntPtr,System.IntPtr,System.Int32)
} // End of class GodotPlugins.Game.Main

.class private auto ansi sealed <PrivateImplementationDetails> extends [System.Runtime]System.Object
{
  .custom instance void class [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) // ....
  .field static initonly <PrivateImplementationDetails>/__StaticArrayInitTypeSize=40 715353EAF130190ADDC94A0CE073380034A323DE69B928FA21CED11990A9E7CF
  .field static initonly <PrivateImplementationDetails>/__StaticArrayInitTypeSize=56 F25564A650504A5C719A18D6AEB45B40B68D931B7C4EA951A75B73C7C9BB3FC2

  .class ansi sealed __StaticArrayInitTypeSize=40 extends [System.Runtime]System.ValueType
  {
  } // End of class <PrivateImplementationDetails>/__StaticArrayInitTypeSize=40

  .class ansi sealed __StaticArrayInitTypeSize=56 extends [System.Runtime]System.ValueType
  {
  } // End of class <PrivateImplementationDetails>/__StaticArrayInitTypeSize=56
} // End of class <PrivateImplementationDetails>
