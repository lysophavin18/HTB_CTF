using System;
using System.Diagnostics;
using System.Reflection;
using System.Runtime.CompilerServices;
using System.Runtime.Versioning;
using Godot;
using SaltCrown;
using SaltCrown.Art;
using SaltCrown.Mechanism;

[assembly: AssemblyCompany("SaltCrown")]
[assembly: AssemblyConfiguration("ExportRelease")]
[assembly: AssemblyFileVersion("1.0.0.0")]
[assembly: AssemblyInformationalVersion("1.0.0")]
[assembly: AssemblyProduct("SaltCrown")]
[assembly: AssemblyTitle("SaltCrown")]
[assembly: AssemblyHasScripts(new Type[]
{
	typeof(BellVoice),
	typeof(ElricBody),
	typeof(Hollow),
	typeof(Humanoid),
	typeof(Bell),
	typeof(Crownspire),
	typeof(Director),
	typeof(Elric),
	typeof(Hud),
	typeof(Intro),
	typeof(MarchColumn),
	typeof(StrikePlate),
	typeof(ShardSeat)
})]
[assembly: AssemblyVersion("1.0.0.0")]
[module: RefSafetyRules(11)]
