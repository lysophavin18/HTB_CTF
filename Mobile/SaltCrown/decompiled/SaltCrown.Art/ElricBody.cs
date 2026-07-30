using System.Collections.Generic;
using System.ComponentModel;
using Godot;
using Godot.Bridge;
using Godot.NativeInterop;

namespace SaltCrown.Art;

[ScriptPath("res://scripts/Art/ElricBody.cs")]
public class ElricBody : Humanoid
{
	public new class MethodName : Humanoid.MethodName
	{
		public new static readonly StringName _Ready = (StringName)"_Ready";

		public static readonly StringName Dress = (StringName)"Dress";

		public new static readonly StringName _Process = (StringName)"_Process";

		public static readonly StringName PoseSeating = (StringName)"PoseSeating";

		public static readonly StringName SwayCloak = (StringName)"SwayCloak";
	}

	public new class PropertyName : Humanoid.PropertyName
	{
		public static readonly StringName Gait = (StringName)"Gait";

		public static readonly StringName SeatingBlend = (StringName)"SeatingBlend";

		public static readonly StringName _cloakRoot = (StringName)"_cloakRoot";

		public static readonly StringName _phase = (StringName)"_phase";
	}

	public new class SignalName : Humanoid.SignalName
	{
	}

	public const float TotalHeight = 1.78f;

	private Node3D _cloakRoot;

	private float _phase;

	public float Gait { get; set; }

	public float SeatingBlend { get; set; }

	public ElricBody()
		: base(new Config
		{
			Height = 1.78f,
			Bulk = 1.05f,
			ShoulderScale = 1.06f,
			Robe = Palette.Surface(Palette.Tunic, 0.95f, 0.18f),
			Skin = Palette.Surface(Palette.Skin, 0.92f, 0.12f),
			Leather = Palette.Surface(Palette.Leather, 0.8f, 0.2f),
			Void = Palette.Surface(new Color(0.03f, 0.028f, 0.032f), 1f, 0f)
		})
	{
	}

	public override void _Ready()
	{
		BuildSkeleton();
		Dress();
	}

	private void Dress()
	{
		StandardMaterial3D mat = Palette.Surface(Palette.Hood, 0.95f, 0.28f);
		StandardMaterial3D mat2 = Palette.Surface(Palette.Leather, 0.8f, 0.2f);
		MeshInstance3D meshInstance3D = Humanoid.Mesh("Hood", HeadNode, MeshFactory.Hood(base.Head * 1.02f, base.Head * 0.52f), mat);
		meshInstance3D.Position = new Vector3(0f, (0f - base.Head) * 0.36f, -0.012f);
		meshInstance3D.Scale = new Vector3(1.02f, 1f, 1.12f);
		MeshInstance3D meshInstance3D2 = Humanoid.Mesh("Mantle", Chest, MeshFactory.Lathe((float t) => Mathf.Lerp(base.ShoulderHalf * 1.02f, base.ShoulderHalf * 0.52f, Humanoid.Smooth(t)), base.Head * 0.54f, 8, 24, capBottom: false, capTop: false), mat);
		meshInstance3D2.Position = new Vector3(0f, base.ShoulderY - base.HipY - base.Head * 0.5f, 0f);
		meshInstance3D2.Scale = new Vector3(1f, 1f, 0.86f);
		StandardMaterial3D materialOverride = Palette.Surface(Palette.EyeGlow, 0.3f, 0f, Palette.EyeGlow, 3.6f);
		int[] array = new int[2] { -1, 1 };
		foreach (int num in array)
		{
			MeshInstance3D node = new MeshInstance3D
			{
				Mesh = MeshFactory.Joint(base.Head * 0.05f),
				MaterialOverride = materialOverride,
				Position = new Vector3((float)num * base.Head * 0.115f, base.Head * 0.02f, base.Head * 0.34f),
				Scale = new Vector3(1.7f, 0.62f, 0.5f),
				CastShadow = GeometryInstance3D.ShadowCastingSetting.Off
			};
			HeadNode.AddChild(node, forceReadableName: false, InternalMode.Disabled);
		}
		MeshInstance3D meshInstance3D3 = Humanoid.Mesh("Apron", Chest, MeshFactory.Lathe((float t) => Mathf.Lerp(base.Head * 0.8f, base.Head * 0.56f, Humanoid.Smooth(t)), base.Head * 1.25f, 8, 14, capBottom: false, capTop: false), mat2);
		meshInstance3D3.Position = new Vector3(0f, base.HemY - base.HipY + base.Head * 0.1f, base.Head * 0.05f);
		meshInstance3D3.Scale = new Vector3(0.86f, 1f, 0.5f);
		MeshInstance3D meshInstance3D4 = Humanoid.Mesh("Belt", Chest, MeshFactory.Lathe((float t) => base.Head * 0.64f, base.Head * 0.14f, 3, 14, capBottom: false, capTop: false), mat2);
		meshInstance3D4.Position = new Vector3(0f, base.HemY - base.HipY + base.Head * 1.05f, 0f);
		meshInstance3D4.Scale = new Vector3(1.02f, 1f, 0.76f);
		MeshInstance3D meshInstance3D5 = Humanoid.Mesh("ToolRoll", Chest, MeshFactory.Lathe((float t) => Mathf.Lerp(base.Head * 0.075f, base.Head * 0.09f, t), base.Head * 0.6f, 4, 8), mat2);
		meshInstance3D5.Position = new Vector3(base.Head * 0.6f, base.HemY - base.HipY + base.Head * 0.95f, (0f - base.Head) * 0.16f);
		meshInstance3D5.RotationDegrees = new Vector3(10f, 0f, -68f);
		_cloakRoot = Humanoid.Node("CloakRoot", Chest, new Vector3(0f, base.ShoulderY - base.HipY - base.Head * 0.44f, (0f - base.Head) * 0.26f));
		StandardMaterial3D standardMaterial3D = Palette.Surface(Palette.CloakOuter, 0.95f, 0.3f);
		standardMaterial3D.CullMode = BaseMaterial3D.CullModeEnum.Disabled;
		MeshInstance3D node2 = new MeshInstance3D
		{
			Name = (StringName)"Cloak",
			Mesh = MeshFactory.Cloak(0.712f, base.ShoulderHalf * 1.05f, base.ShoulderHalf * 2.4f, 0.42f),
			MaterialOverride = standardMaterial3D
		};
		_cloakRoot.AddChild(node2, forceReadableName: false, InternalMode.Disabled);
	}

	public override void _Process(double delta)
	{
		float num = (float)delta;
		_phase += num * Mathf.Lerp(2.2f, 8f, Gait);
		Walk(_phase, Gait);
		HeadNode.Rotation = new Vector3(Mathf.DegToRad(-2f * Gait), 0f, 0f);
		if (SeatingBlend > 0.001f)
		{
			PoseSeating(SeatingBlend);
		}
		SwayCloak(num, Mathf.Sin(_phase), Gait);
	}

	private void PoseSeating(float s)
	{
		Root.Position = new Vector3(0f, -0.2f * s, 0f);
		Chest.Rotation = new Vector3(Mathf.DegToRad(26f * s), 0f, 0f);
		HeadNode.Rotation = new Vector3(Mathf.DegToRad(20f * s), 0f, 0f);
		Humanoid.Rot(LegL, -34f * s);
		Humanoid.Rot(LegR, -34f * s);
		Humanoid.Rot(ShinL, 44f * s);
		Humanoid.Rot(ShinR, 44f * s);
		Humanoid.Rot(ArmL, -58f * s);
		Humanoid.Rot(ArmR, -58f * s);
		Humanoid.Rot(ForeL, -52f * s);
		Humanoid.Rot(ForeR, -52f * s);
	}

	private void SwayCloak(float dt, float swing, float g)
	{
		if (_cloakRoot != null)
		{
			float to = Mathf.DegToRad(0f - Mathf.Lerp(0f, 14f, g) + swing * 3f * g);
			Vector3 rotation = _cloakRoot.Rotation;
			float weight = Mathf.Clamp(dt * 5f, 0f, 1f);
			rotation.X = Mathf.Lerp(rotation.X, to, weight);
			rotation.Z = Mathf.Lerp(rotation.Z, Mathf.DegToRad(swing * 3.5f * g), weight);
			_cloakRoot.Rotation = rotation;
		}
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal new static List<MethodInfo> GetGodotMethodList()
	{
		return new List<MethodInfo>(5)
		{
			new MethodInfo(MethodName._Ready, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null),
			new MethodInfo(MethodName.Dress, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null),
			new MethodInfo(MethodName._Process, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Float, "delta", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null),
			new MethodInfo(MethodName.PoseSeating, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Float, "s", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null),
			new MethodInfo(MethodName.SwayCloak, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Float, "dt", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false),
				new PropertyInfo(Variant.Type.Float, "swing", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false),
				new PropertyInfo(Variant.Type.Float, "g", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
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
		if (method == MethodName.Dress && args.Count == 0)
		{
			Dress();
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName._Process && args.Count == 1)
		{
			_Process(VariantUtils.ConvertTo<double>(in args[0]));
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.PoseSeating && args.Count == 1)
		{
			PoseSeating(VariantUtils.ConvertTo<float>(in args[0]));
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.SwayCloak && args.Count == 3)
		{
			SwayCloak(VariantUtils.ConvertTo<float>(in args[0]), VariantUtils.ConvertTo<float>(in args[1]), VariantUtils.ConvertTo<float>(in args[2]));
			ret = default(godot_variant);
			return true;
		}
		return base.InvokeGodotClassMethod(in method, args, out ret);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool HasGodotClassMethod(in godot_string_name method)
	{
		if (method == MethodName._Ready)
		{
			return true;
		}
		if (method == MethodName.Dress)
		{
			return true;
		}
		if (method == MethodName._Process)
		{
			return true;
		}
		if (method == MethodName.PoseSeating)
		{
			return true;
		}
		if (method == MethodName.SwayCloak)
		{
			return true;
		}
		return base.HasGodotClassMethod(in method);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool SetGodotClassPropertyValue(in godot_string_name name, in godot_variant value)
	{
		if (name == PropertyName.Gait)
		{
			Gait = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		if (name == PropertyName.SeatingBlend)
		{
			SeatingBlend = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		if (name == PropertyName._cloakRoot)
		{
			_cloakRoot = VariantUtils.ConvertTo<Node3D>(in value);
			return true;
		}
		if (name == PropertyName._phase)
		{
			_phase = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		return base.SetGodotClassPropertyValue(in name, in value);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool GetGodotClassPropertyValue(in godot_string_name name, out godot_variant value)
	{
		float from;
		if (name == PropertyName.Gait)
		{
			from = Gait;
			value = VariantUtils.CreateFrom(in from);
			return true;
		}
		if (name == PropertyName.SeatingBlend)
		{
			from = SeatingBlend;
			value = VariantUtils.CreateFrom(in from);
			return true;
		}
		if (name == PropertyName._cloakRoot)
		{
			value = VariantUtils.CreateFrom(in _cloakRoot);
			return true;
		}
		if (name == PropertyName._phase)
		{
			value = VariantUtils.CreateFrom(in _phase);
			return true;
		}
		return base.GetGodotClassPropertyValue(in name, out value);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal new static List<PropertyInfo> GetGodotPropertyList()
	{
		return new List<PropertyInfo>
		{
			new PropertyInfo(Variant.Type.Object, PropertyName._cloakRoot, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Float, PropertyName._phase, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Float, PropertyName.Gait, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Float, PropertyName.SeatingBlend, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false)
		};
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void SaveGodotObjectData(GodotSerializationInfo info)
	{
		base.SaveGodotObjectData(info);
		StringName gait = PropertyName.Gait;
		float from = Gait;
		info.AddProperty(gait, Variant.From(in from));
		StringName seatingBlend = PropertyName.SeatingBlend;
		from = SeatingBlend;
		info.AddProperty(seatingBlend, Variant.From(in from));
		info.AddProperty(PropertyName._cloakRoot, Variant.From(in _cloakRoot));
		info.AddProperty(PropertyName._phase, Variant.From(in _phase));
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void RestoreGodotObjectData(GodotSerializationInfo info)
	{
		base.RestoreGodotObjectData(info);
		if (info.TryGetProperty(PropertyName.Gait, out var value))
		{
			Gait = value.As<float>();
		}
		if (info.TryGetProperty(PropertyName.SeatingBlend, out var value2))
		{
			SeatingBlend = value2.As<float>();
		}
		if (info.TryGetProperty(PropertyName._cloakRoot, out var value3))
		{
			_cloakRoot = value3.As<Node3D>();
		}
		if (info.TryGetProperty(PropertyName._phase, out var value4))
		{
			_phase = value4.As<float>();
		}
	}
}
