using System;
using System.Collections.Generic;
using System.ComponentModel;
using Godot;
using Godot.Bridge;
using Godot.NativeInterop;

namespace SaltCrown.Art;

[ScriptPath("res://scripts/Art/Humanoid.cs")]
public class Humanoid : Node3D
{
	public sealed class Config
	{
		public float Height = 1.78f;

		public float Bulk = 1f;

		public float ShoulderScale = 1f;

		public Material Robe;

		public Material Skin;

		public Material Leather;

		public Material Void;
	}

	public new class MethodName : Node3D.MethodName
	{
		public new static readonly StringName _Ready = (StringName)"_Ready";

		public static readonly StringName BuildSkeleton = (StringName)"BuildSkeleton";

		public static readonly StringName BuildRobe = (StringName)"BuildRobe";

		public static readonly StringName Leg = (StringName)"Leg";

		public static readonly StringName Walk = (StringName)"Walk";

		public static readonly StringName Rot = (StringName)"Rot";

		public static readonly StringName Smooth = (StringName)"Smooth";

		public static readonly StringName Node = (StringName)"Node";

		public static readonly StringName Mesh = (StringName)"Mesh";

		public static readonly StringName HangDown = (StringName)"HangDown";
	}

	public new class PropertyName : Node3D.PropertyName
	{
		public static readonly StringName Height = (StringName)"Height";

		public static readonly StringName Head = (StringName)"Head";

		public static readonly StringName ShoulderY = (StringName)"ShoulderY";

		public static readonly StringName HemY = (StringName)"HemY";

		public static readonly StringName HipY = (StringName)"HipY";

		public static readonly StringName ChinY = (StringName)"ChinY";

		public static readonly StringName ShoulderHalf = (StringName)"ShoulderHalf";

		public static readonly StringName Root = (StringName)"Root";

		public static readonly StringName Chest = (StringName)"Chest";

		public static readonly StringName Neck = (StringName)"Neck";

		public static readonly StringName HeadNode = (StringName)"HeadNode";

		public static readonly StringName ShoulderL = (StringName)"ShoulderL";

		public static readonly StringName ShoulderR = (StringName)"ShoulderR";

		public static readonly StringName ArmL = (StringName)"ArmL";

		public static readonly StringName ArmR = (StringName)"ArmR";

		public static readonly StringName ForeL = (StringName)"ForeL";

		public static readonly StringName ForeR = (StringName)"ForeR";

		public static readonly StringName LegL = (StringName)"LegL";

		public static readonly StringName LegR = (StringName)"LegR";

		public static readonly StringName ShinL = (StringName)"ShinL";

		public static readonly StringName ShinR = (StringName)"ShinR";
	}

	public new class SignalName : Node3D.SignalName
	{
	}

	public Node3D Root;

	public Node3D Chest;

	public Node3D Neck;

	public Node3D HeadNode;

	public Node3D ShoulderL;

	public Node3D ShoulderR;

	public Node3D ArmL;

	public Node3D ArmR;

	public Node3D ForeL;

	public Node3D ForeR;

	public Node3D LegL;

	public Node3D LegR;

	public Node3D ShinL;

	public Node3D ShinR;

	public Config Cfg { get; private set; }

	public float Height => Cfg.Height;

	public float Head => Cfg.Height / 6.75f;

	public float ShoulderY => Cfg.Height * 0.815f;

	public float HemY => Cfg.Height * 0.42f;

	public float HipY => Cfg.Height * 0.5f;

	public float ChinY => Cfg.Height - Head;

	public float ShoulderHalf => Head * 1.05f * Cfg.ShoulderScale;

	public Humanoid(Config cfg)
	{
		Cfg = cfg;
	}

	public Humanoid()
	{
		Cfg = new Config();
	}

	public override void _Ready()
	{
		BuildSkeleton();
	}

	public void BuildSkeleton()
	{
		if (Root == null)
		{
			Root = Node("Root", this, Vector3.Zero);
			Chest = Node("Chest", Root, new Vector3(0f, HipY, 0f));
			BuildRobe();
			Neck = Node("Neck", Chest, new Vector3(0f, ShoulderY - HipY, 0f));
			Mesh("NeckMesh", Neck, MeshFactory.Lathe((float t) => Mathf.Lerp(Head * 0.3f, Head * 0.17f, t), Head * 0.26f, 6, 10, capBottom: false, capTop: false), Cfg.Void).Position = new Vector3(0f, (0f - Head) * 0.06f, 0f);
			HeadNode = Node("Head", Neck, new Vector3(0f, Head * 0.22f, 0f));
			MeshInstance3D meshInstance3D = Mesh("Skull", HeadNode, MeshFactory.Lathe(delegate(float t)
			{
				float num = Mathf.Sin(Mathf.Clamp(t * 0.86f + 0.1f, 0f, 1f) * (float)Math.PI);
				return Head * 0.44f * (0.34f + 0.66f * num);
			}, Head * 0.92f, 14, 14, capBottom: false, capTop: false), Cfg.Void);
			meshInstance3D.Position = new Vector3(0f, (0f - Head) * 0.16f, 0f);
			meshInstance3D.Scale = new Vector3(1f, 1f, 1.08f);
			ShoulderL = Node("ShoulderL", Chest, new Vector3((0f - ShoulderHalf) * 0.82f, ShoulderY - HipY - Head * 0.3f, 0f));
			ShoulderR = Node("ShoulderR", Chest, new Vector3(ShoulderHalf * 0.82f, ShoulderY - HipY - Head * 0.3f, 0f));
			ShoulderL.RotationDegrees = new Vector3(-3f, 0f, 8f);
			ShoulderR.RotationDegrees = new Vector3(-6f, 0f, -6f);
			ArmL = Arm(ShoulderL, "L", out ForeL);
			ArmR = Arm(ShoulderR, "R", out ForeR);
			LegL = Node("LegL", Root, new Vector3((0f - Head) * 0.3f, HipY, 0f));
			LegR = Node("LegR", Root, new Vector3(Head * 0.3f, HipY, 0f));
			ShinL = Leg(LegL);
			ShinR = Leg(LegR);
		}
	}

	private void BuildRobe()
	{
		float num = ShoulderY - HipY;
		float num2 = HemY - HipY;
		float length = num - num2;
		float b = Cfg.Bulk;
		MeshInstance3D meshInstance3D = Mesh("Robe", Chest, MeshFactory.Lathe(delegate(float t)
		{
			float from = Head * 0.92f * b;
			float num3 = Head * 0.62f * b;
			float num4 = Head * 0.84f * b;
			float to = Head * 0.44f * b;
			if (t < 0.42f)
			{
				return Mathf.Lerp(from, num3, Smooth(t / 0.42f));
			}
			return (t < 0.78f) ? Mathf.Lerp(num3, num4, Smooth((t - 0.42f) / 0.36f)) : Mathf.Lerp(num4, to, Smooth((t - 0.78f) / 0.22f));
		}, length, 20, 16, capBottom: false), Cfg.Robe);
		meshInstance3D.Position = new Vector3(0f, num2, 0f);
		meshInstance3D.Scale = new Vector3(1f, 1f, 0.74f);
	}

	private Node3D Arm(Node3D shoulder, string side, out Node3D fore)
	{
		float b = Cfg.Bulk;
		float num = Head * 1.3f;
		float num2 = Head * 1.18f;
		Node3D node3D = Node("Arm" + side, shoulder, Vector3.Zero);
		HangDown("Sleeve", node3D, MeshFactory.Lathe((float t) => Mathf.Lerp(Head * 0.32f, Head * 0.22f, Smooth(t)) * b, num * 1.08f, 8, 12, capBottom: false), Cfg.Robe);
		fore = Node("Fore" + side, node3D, new Vector3(0f, 0f - num, 0f));
		HangDown("Cuff", fore, MeshFactory.Lathe((float t) => Mathf.Lerp(Head * 0.24f, Head * 0.19f, t) * b, num2 * 0.4f, 6, 12, capBottom: false), Cfg.Leather);
		HangDown("Mesh", fore, MeshFactory.Lathe(delegate(float t)
		{
			float num4 = Mathf.Sin(Mathf.Clamp((0.8f - t) / 0.6f, 0f, 1f) * (float)Math.PI * 0.5f) * 0.045f;
			return (Mathf.Lerp(Head * 0.175f, Head * 0.1f, Smooth(t)) + Head * num4) * b;
		}, num2, 10, 12, capBottom: false, capTop: false), Cfg.Skin);
		MeshInstance3D meshInstance3D = Mesh("Mitt", fore, MeshFactory.Lathe(delegate(float t)
		{
			float num3 = Mathf.Sin(Mathf.Clamp(t * 0.9f + 0.12f, 0f, 1f) * (float)Math.PI);
			return Head * 0.15f * (0.42f + 0.58f * num3) * b;
		}, Head * 0.48f, 8, 10, capBottom: false, capTop: false), Cfg.Skin);
		meshInstance3D.Position = new Vector3(0f, 0f - num2 - Head * 0.44f, 0f);
		meshInstance3D.Scale = new Vector3(1f, 1f, 0.58f);
		return node3D;
	}

	private Node3D Leg(Node3D hip)
	{
		float b = Cfg.Bulk;
		float num = Head * 0.26f;
		float num2 = HipY - num;
		float num3 = num2 * 0.52f;
		float num4 = num2 * 0.48f;
		HangDown("Thigh", hip, MeshFactory.Lathe((float t) => Mathf.Lerp(Head * 0.3f, Head * 0.2f, Smooth(t)) * b, num3 * 1.12f, 10, 12, capBottom: false, capTop: false), Cfg.Robe);
		Node3D node3D = Node("Shin", hip, new Vector3(0f, 0f - num3, 0f));
		HangDown("Mesh", node3D, MeshFactory.Lathe(delegate(float t)
		{
			float num6 = Mathf.Sin(Mathf.Clamp((0.85f - t) / 0.55f, 0f, 1f) * (float)Math.PI) * 0.05f;
			return (Mathf.Lerp(Head * 0.215f, Head * 0.095f, Smooth(t)) + Head * num6) * b;
		}, num4, 12, 12, capBottom: false, capTop: false), Cfg.Skin).Scale = new Vector3(0.92f, 1f, 1.12f);
		MeshInstance3D meshInstance3D = Mesh("Foot", node3D, MeshFactory.Lathe(delegate(float t)
		{
			float num5 = Mathf.Sin(Mathf.Clamp(t * 0.92f + 0.14f, 0f, 1f) * (float)Math.PI);
			return Head * 0.17f * (0.44f + 0.56f * num5) * b;
		}, Head * 0.62f, 6, 10, capBottom: false, capTop: false), Cfg.Leather);
		meshInstance3D.Position = new Vector3(0f, 0f - num4, (0f - Head) * 0.1f);
		meshInstance3D.RotationDegrees = new Vector3(-90f, 0f, 0f);
		meshInstance3D.Scale = new Vector3(0.8f, 1f, 0.55f);
		return node3D;
	}

	public void Walk(float phase, float gait, float stride = 24f)
	{
		float num = Mathf.Sin(phase);
		float s = Mathf.Sin(phase * 2f);
		Rot(LegL, num * stride * gait);
		Rot(LegR, (0f - num) * stride * gait);
		Rot(ShinL, (0f - Mathf.Max(0f, Mathf.Sin(phase - 0.7f))) * 40f * gait);
		Rot(ShinR, (0f - Mathf.Max(0f, Mathf.Sin(phase - 0.7f + (float)Math.PI))) * 40f * gait);
		Rot(ArmL, (0f - num) * 20f * gait);
		Rot(ArmR, num * 20f * gait);
		Rot(ForeL, (0f - Mathf.Abs(num)) * 16f * gait - 10f);
		Rot(ForeR, (0f - Mathf.Abs(num)) * 16f * gait - 14f);
		Root.Position = new Vector3(0f, (0f - Mathf.Abs(s)) * 0.028f * gait, 0f);
		Chest.Rotation = new Vector3(Mathf.DegToRad(3f * gait), Mathf.DegToRad((0f - num) * 6f * gait), Mathf.DegToRad(num * 2.5f * gait));
	}

	protected static void Rot(Node3D n, float deg)
	{
		if (n != null)
		{
			n.Rotation = new Vector3(Mathf.DegToRad(deg), 0f, 0f);
		}
	}

	protected static float Smooth(float t)
	{
		return t * t * (3f - 2f * t);
	}

	protected static Node3D Node(string name, Node parent, Vector3 pos)
	{
		Node3D node3D = new Node3D
		{
			Name = (StringName)name,
			Position = pos
		};
		parent.AddChild(node3D, forceReadableName: false, InternalMode.Disabled);
		return node3D;
	}

	protected static MeshInstance3D Mesh(string name, Node parent, Mesh mesh, Material mat)
	{
		MeshInstance3D meshInstance3D = new MeshInstance3D
		{
			Name = (StringName)name,
			Mesh = mesh,
			MaterialOverride = mat
		};
		parent.AddChild(meshInstance3D, forceReadableName: false, InternalMode.Disabled);
		return meshInstance3D;
	}

	protected static MeshInstance3D HangDown(string name, Node parent, Mesh mesh, Material mat)
	{
		MeshInstance3D meshInstance3D = Mesh(name, parent, mesh, mat);
		meshInstance3D.Position = Vector3.Zero;
		meshInstance3D.RotationDegrees = new Vector3(180f, 0f, 0f);
		return meshInstance3D;
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static List<MethodInfo> GetGodotMethodList()
	{
		return new List<MethodInfo>(10)
		{
			new MethodInfo(MethodName._Ready, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null),
			new MethodInfo(MethodName.BuildSkeleton, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null),
			new MethodInfo(MethodName.BuildRobe, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null),
			new MethodInfo(MethodName.Leg, new PropertyInfo(Variant.Type.Object, "", PropertyHint.None, "", PropertyUsageFlags.Default, new StringName("Node3D"), exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Object, "hip", PropertyHint.None, "", PropertyUsageFlags.Default, new StringName("Node3D"), exported: false)
			}, null),
			new MethodInfo(MethodName.Walk, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Float, "phase", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false),
				new PropertyInfo(Variant.Type.Float, "gait", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false),
				new PropertyInfo(Variant.Type.Float, "stride", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null),
			new MethodInfo(MethodName.Rot, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal | MethodFlags.Static, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Object, "n", PropertyHint.None, "", PropertyUsageFlags.Default, new StringName("Node3D"), exported: false),
				new PropertyInfo(Variant.Type.Float, "deg", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null),
			new MethodInfo(MethodName.Smooth, new PropertyInfo(Variant.Type.Float, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal | MethodFlags.Static, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Float, "t", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null),
			new MethodInfo(MethodName.Node, new PropertyInfo(Variant.Type.Object, "", PropertyHint.None, "", PropertyUsageFlags.Default, new StringName("Node3D"), exported: false), MethodFlags.Normal | MethodFlags.Static, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.String, "name", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false),
				new PropertyInfo(Variant.Type.Object, "parent", PropertyHint.None, "", PropertyUsageFlags.Default, new StringName("Node"), exported: false),
				new PropertyInfo(Variant.Type.Vector3, "pos", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null),
			new MethodInfo(MethodName.Mesh, new PropertyInfo(Variant.Type.Object, "", PropertyHint.None, "", PropertyUsageFlags.Default, new StringName("MeshInstance3D"), exported: false), MethodFlags.Normal | MethodFlags.Static, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.String, "name", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false),
				new PropertyInfo(Variant.Type.Object, "parent", PropertyHint.None, "", PropertyUsageFlags.Default, new StringName("Node"), exported: false),
				new PropertyInfo(Variant.Type.Object, "mesh", PropertyHint.None, "", PropertyUsageFlags.Default, new StringName("Mesh"), exported: false),
				new PropertyInfo(Variant.Type.Object, "mat", PropertyHint.None, "", PropertyUsageFlags.Default, new StringName("Material"), exported: false)
			}, null),
			new MethodInfo(MethodName.HangDown, new PropertyInfo(Variant.Type.Object, "", PropertyHint.None, "", PropertyUsageFlags.Default, new StringName("MeshInstance3D"), exported: false), MethodFlags.Normal | MethodFlags.Static, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.String, "name", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false),
				new PropertyInfo(Variant.Type.Object, "parent", PropertyHint.None, "", PropertyUsageFlags.Default, new StringName("Node"), exported: false),
				new PropertyInfo(Variant.Type.Object, "mesh", PropertyHint.None, "", PropertyUsageFlags.Default, new StringName("Mesh"), exported: false),
				new PropertyInfo(Variant.Type.Object, "mat", PropertyHint.None, "", PropertyUsageFlags.Default, new StringName("Material"), exported: false)
			}, null)
		};
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool InvokeGodotClassMethod(in godot_string_name method, NativeVariantPtrArgs args, out godot_variant ret)
	{
		if (method == MethodName._Ready && args.Count == 0)
		{
			_Ready();
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.BuildSkeleton && args.Count == 0)
		{
			BuildSkeleton();
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.BuildRobe && args.Count == 0)
		{
			BuildRobe();
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.Leg && args.Count == 1)
		{
			Node3D from = Leg(VariantUtils.ConvertTo<Node3D>(in args[0]));
			ret = VariantUtils.CreateFrom(in from);
			return true;
		}
		if (method == MethodName.Walk && args.Count == 3)
		{
			Walk(VariantUtils.ConvertTo<float>(in args[0]), VariantUtils.ConvertTo<float>(in args[1]), VariantUtils.ConvertTo<float>(in args[2]));
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.Rot && args.Count == 2)
		{
			Rot(VariantUtils.ConvertTo<Node3D>(in args[0]), VariantUtils.ConvertTo<float>(in args[1]));
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.Smooth && args.Count == 1)
		{
			float from2 = Smooth(VariantUtils.ConvertTo<float>(in args[0]));
			ret = VariantUtils.CreateFrom(in from2);
			return true;
		}
		if (method == MethodName.Node && args.Count == 3)
		{
			Node3D from3 = Node(VariantUtils.ConvertTo<string>(in args[0]), VariantUtils.ConvertTo<Node>(in args[1]), VariantUtils.ConvertTo<Vector3>(in args[2]));
			ret = VariantUtils.CreateFrom(in from3);
			return true;
		}
		if (method == MethodName.Mesh && args.Count == 4)
		{
			MeshInstance3D from4 = Mesh(VariantUtils.ConvertTo<string>(in args[0]), VariantUtils.ConvertTo<Node>(in args[1]), VariantUtils.ConvertTo<Mesh>(in args[2]), VariantUtils.ConvertTo<Material>(in args[3]));
			ret = VariantUtils.CreateFrom(in from4);
			return true;
		}
		if (method == MethodName.HangDown && args.Count == 4)
		{
			MeshInstance3D from5 = HangDown(VariantUtils.ConvertTo<string>(in args[0]), VariantUtils.ConvertTo<Node>(in args[1]), VariantUtils.ConvertTo<Mesh>(in args[2]), VariantUtils.ConvertTo<Material>(in args[3]));
			ret = VariantUtils.CreateFrom(in from5);
			return true;
		}
		return base.InvokeGodotClassMethod(in method, args, out ret);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static bool InvokeGodotClassStaticMethod(in godot_string_name method, NativeVariantPtrArgs args, out godot_variant ret)
	{
		if (method == MethodName.Rot && args.Count == 2)
		{
			Rot(VariantUtils.ConvertTo<Node3D>(in args[0]), VariantUtils.ConvertTo<float>(in args[1]));
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.Smooth && args.Count == 1)
		{
			float from = Smooth(VariantUtils.ConvertTo<float>(in args[0]));
			ret = VariantUtils.CreateFrom(in from);
			return true;
		}
		if (method == MethodName.Node && args.Count == 3)
		{
			Node3D from2 = Node(VariantUtils.ConvertTo<string>(in args[0]), VariantUtils.ConvertTo<Node>(in args[1]), VariantUtils.ConvertTo<Vector3>(in args[2]));
			ret = VariantUtils.CreateFrom(in from2);
			return true;
		}
		if (method == MethodName.Mesh && args.Count == 4)
		{
			MeshInstance3D from3 = Mesh(VariantUtils.ConvertTo<string>(in args[0]), VariantUtils.ConvertTo<Node>(in args[1]), VariantUtils.ConvertTo<Mesh>(in args[2]), VariantUtils.ConvertTo<Material>(in args[3]));
			ret = VariantUtils.CreateFrom(in from3);
			return true;
		}
		if (method == MethodName.HangDown && args.Count == 4)
		{
			MeshInstance3D from4 = HangDown(VariantUtils.ConvertTo<string>(in args[0]), VariantUtils.ConvertTo<Node>(in args[1]), VariantUtils.ConvertTo<Mesh>(in args[2]), VariantUtils.ConvertTo<Material>(in args[3]));
			ret = VariantUtils.CreateFrom(in from4);
			return true;
		}
		ret = default(godot_variant);
		return false;
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool HasGodotClassMethod(in godot_string_name method)
	{
		if (method == MethodName._Ready)
		{
			return true;
		}
		if (method == MethodName.BuildSkeleton)
		{
			return true;
		}
		if (method == MethodName.BuildRobe)
		{
			return true;
		}
		if (method == MethodName.Leg)
		{
			return true;
		}
		if (method == MethodName.Walk)
		{
			return true;
		}
		if (method == MethodName.Rot)
		{
			return true;
		}
		if (method == MethodName.Smooth)
		{
			return true;
		}
		if (method == MethodName.Node)
		{
			return true;
		}
		if (method == MethodName.Mesh)
		{
			return true;
		}
		if (method == MethodName.HangDown)
		{
			return true;
		}
		return base.HasGodotClassMethod(in method);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool SetGodotClassPropertyValue(in godot_string_name name, in godot_variant value)
	{
		if (name == PropertyName.Root)
		{
			Root = VariantUtils.ConvertTo<Node3D>(in value);
			return true;
		}
		if (name == PropertyName.Chest)
		{
			Chest = VariantUtils.ConvertTo<Node3D>(in value);
			return true;
		}
		if (name == PropertyName.Neck)
		{
			Neck = VariantUtils.ConvertTo<Node3D>(in value);
			return true;
		}
		if (name == PropertyName.HeadNode)
		{
			HeadNode = VariantUtils.ConvertTo<Node3D>(in value);
			return true;
		}
		if (name == PropertyName.ShoulderL)
		{
			ShoulderL = VariantUtils.ConvertTo<Node3D>(in value);
			return true;
		}
		if (name == PropertyName.ShoulderR)
		{
			ShoulderR = VariantUtils.ConvertTo<Node3D>(in value);
			return true;
		}
		if (name == PropertyName.ArmL)
		{
			ArmL = VariantUtils.ConvertTo<Node3D>(in value);
			return true;
		}
		if (name == PropertyName.ArmR)
		{
			ArmR = VariantUtils.ConvertTo<Node3D>(in value);
			return true;
		}
		if (name == PropertyName.ForeL)
		{
			ForeL = VariantUtils.ConvertTo<Node3D>(in value);
			return true;
		}
		if (name == PropertyName.ForeR)
		{
			ForeR = VariantUtils.ConvertTo<Node3D>(in value);
			return true;
		}
		if (name == PropertyName.LegL)
		{
			LegL = VariantUtils.ConvertTo<Node3D>(in value);
			return true;
		}
		if (name == PropertyName.LegR)
		{
			LegR = VariantUtils.ConvertTo<Node3D>(in value);
			return true;
		}
		if (name == PropertyName.ShinL)
		{
			ShinL = VariantUtils.ConvertTo<Node3D>(in value);
			return true;
		}
		if (name == PropertyName.ShinR)
		{
			ShinR = VariantUtils.ConvertTo<Node3D>(in value);
			return true;
		}
		return base.SetGodotClassPropertyValue(in name, in value);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool GetGodotClassPropertyValue(in godot_string_name name, out godot_variant value)
	{
		float from;
		if (name == PropertyName.Height)
		{
			from = Height;
			value = VariantUtils.CreateFrom(in from);
			return true;
		}
		if (name == PropertyName.Head)
		{
			from = Head;
			value = VariantUtils.CreateFrom(in from);
			return true;
		}
		if (name == PropertyName.ShoulderY)
		{
			from = ShoulderY;
			value = VariantUtils.CreateFrom(in from);
			return true;
		}
		if (name == PropertyName.HemY)
		{
			from = HemY;
			value = VariantUtils.CreateFrom(in from);
			return true;
		}
		if (name == PropertyName.HipY)
		{
			from = HipY;
			value = VariantUtils.CreateFrom(in from);
			return true;
		}
		if (name == PropertyName.ChinY)
		{
			from = ChinY;
			value = VariantUtils.CreateFrom(in from);
			return true;
		}
		if (name == PropertyName.ShoulderHalf)
		{
			from = ShoulderHalf;
			value = VariantUtils.CreateFrom(in from);
			return true;
		}
		if (name == PropertyName.Root)
		{
			value = VariantUtils.CreateFrom(in Root);
			return true;
		}
		if (name == PropertyName.Chest)
		{
			value = VariantUtils.CreateFrom(in Chest);
			return true;
		}
		if (name == PropertyName.Neck)
		{
			value = VariantUtils.CreateFrom(in Neck);
			return true;
		}
		if (name == PropertyName.HeadNode)
		{
			value = VariantUtils.CreateFrom(in HeadNode);
			return true;
		}
		if (name == PropertyName.ShoulderL)
		{
			value = VariantUtils.CreateFrom(in ShoulderL);
			return true;
		}
		if (name == PropertyName.ShoulderR)
		{
			value = VariantUtils.CreateFrom(in ShoulderR);
			return true;
		}
		if (name == PropertyName.ArmL)
		{
			value = VariantUtils.CreateFrom(in ArmL);
			return true;
		}
		if (name == PropertyName.ArmR)
		{
			value = VariantUtils.CreateFrom(in ArmR);
			return true;
		}
		if (name == PropertyName.ForeL)
		{
			value = VariantUtils.CreateFrom(in ForeL);
			return true;
		}
		if (name == PropertyName.ForeR)
		{
			value = VariantUtils.CreateFrom(in ForeR);
			return true;
		}
		if (name == PropertyName.LegL)
		{
			value = VariantUtils.CreateFrom(in LegL);
			return true;
		}
		if (name == PropertyName.LegR)
		{
			value = VariantUtils.CreateFrom(in LegR);
			return true;
		}
		if (name == PropertyName.ShinL)
		{
			value = VariantUtils.CreateFrom(in ShinL);
			return true;
		}
		if (name == PropertyName.ShinR)
		{
			value = VariantUtils.CreateFrom(in ShinR);
			return true;
		}
		return base.GetGodotClassPropertyValue(in name, out value);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static List<PropertyInfo> GetGodotPropertyList()
	{
		return new List<PropertyInfo>
		{
			new PropertyInfo(Variant.Type.Float, PropertyName.Height, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Float, PropertyName.Head, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Float, PropertyName.ShoulderY, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Float, PropertyName.HemY, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Float, PropertyName.HipY, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Float, PropertyName.ChinY, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Float, PropertyName.ShoulderHalf, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName.Root, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName.Chest, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName.Neck, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName.HeadNode, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName.ShoulderL, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName.ShoulderR, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName.ArmL, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName.ArmR, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName.ForeL, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName.ForeR, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName.LegL, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName.LegR, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName.ShinL, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName.ShinR, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false)
		};
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void SaveGodotObjectData(GodotSerializationInfo info)
	{
		base.SaveGodotObjectData(info);
		info.AddProperty(PropertyName.Root, Variant.From(in Root));
		info.AddProperty(PropertyName.Chest, Variant.From(in Chest));
		info.AddProperty(PropertyName.Neck, Variant.From(in Neck));
		info.AddProperty(PropertyName.HeadNode, Variant.From(in HeadNode));
		info.AddProperty(PropertyName.ShoulderL, Variant.From(in ShoulderL));
		info.AddProperty(PropertyName.ShoulderR, Variant.From(in ShoulderR));
		info.AddProperty(PropertyName.ArmL, Variant.From(in ArmL));
		info.AddProperty(PropertyName.ArmR, Variant.From(in ArmR));
		info.AddProperty(PropertyName.ForeL, Variant.From(in ForeL));
		info.AddProperty(PropertyName.ForeR, Variant.From(in ForeR));
		info.AddProperty(PropertyName.LegL, Variant.From(in LegL));
		info.AddProperty(PropertyName.LegR, Variant.From(in LegR));
		info.AddProperty(PropertyName.ShinL, Variant.From(in ShinL));
		info.AddProperty(PropertyName.ShinR, Variant.From(in ShinR));
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void RestoreGodotObjectData(GodotSerializationInfo info)
	{
		base.RestoreGodotObjectData(info);
		if (info.TryGetProperty(PropertyName.Root, out var value))
		{
			Root = value.As<Node3D>();
		}
		if (info.TryGetProperty(PropertyName.Chest, out var value2))
		{
			Chest = value2.As<Node3D>();
		}
		if (info.TryGetProperty(PropertyName.Neck, out var value3))
		{
			Neck = value3.As<Node3D>();
		}
		if (info.TryGetProperty(PropertyName.HeadNode, out var value4))
		{
			HeadNode = value4.As<Node3D>();
		}
		if (info.TryGetProperty(PropertyName.ShoulderL, out var value5))
		{
			ShoulderL = value5.As<Node3D>();
		}
		if (info.TryGetProperty(PropertyName.ShoulderR, out var value6))
		{
			ShoulderR = value6.As<Node3D>();
		}
		if (info.TryGetProperty(PropertyName.ArmL, out var value7))
		{
			ArmL = value7.As<Node3D>();
		}
		if (info.TryGetProperty(PropertyName.ArmR, out var value8))
		{
			ArmR = value8.As<Node3D>();
		}
		if (info.TryGetProperty(PropertyName.ForeL, out var value9))
		{
			ForeL = value9.As<Node3D>();
		}
		if (info.TryGetProperty(PropertyName.ForeR, out var value10))
		{
			ForeR = value10.As<Node3D>();
		}
		if (info.TryGetProperty(PropertyName.LegL, out var value11))
		{
			LegL = value11.As<Node3D>();
		}
		if (info.TryGetProperty(PropertyName.LegR, out var value12))
		{
			LegR = value12.As<Node3D>();
		}
		if (info.TryGetProperty(PropertyName.ShinL, out var value13))
		{
			ShinL = value13.As<Node3D>();
		}
		if (info.TryGetProperty(PropertyName.ShinR, out var value14))
		{
			ShinR = value14.As<Node3D>();
		}
	}
}
