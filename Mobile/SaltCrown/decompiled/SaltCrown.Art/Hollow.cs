using System;
using System.Collections.Generic;
using System.ComponentModel;
using Godot;
using Godot.Bridge;
using Godot.NativeInterop;

namespace SaltCrown.Art;

[ScriptPath("res://scripts/Art/Hollow.cs")]
public class Hollow : Humanoid
{
	public new class MethodName : Humanoid.MethodName
	{
		public new static readonly StringName _Ready = (StringName)"_Ready";

		public static readonly StringName Dress = (StringName)"Dress";

		public static readonly StringName StepPose = (StringName)"StepPose";
	}

	public new class PropertyName : Humanoid.PropertyName
	{
		public static readonly StringName PhaseOffset = (StringName)"PhaseOffset";

		public static readonly StringName _seed = (StringName)"_seed";

		public static readonly StringName _lurch = (StringName)"_lurch";
	}

	public new class SignalName : Humanoid.SignalName
	{
	}

	private static readonly Material s_armor = Palette.Surface(Palette.HollowArmor, 0.72f, 0.3f);

	private static readonly Material s_cloth = Palette.Surface(Palette.HollowCloth, 0.98f, 0.18f);

	private static readonly Material s_void = Palette.Surface(new Color(0.018f, 0.018f, 0.022f), 1f, 0f);

	private static readonly Material s_ash = Palette.Surface(Palette.RedAsh, 0.9f, 0.3f, Palette.RedAshGlow, 1.6f);

	private readonly float _seed;

	private float _lurch;

	public float PhaseOffset { get; set; }

	public Hollow(float seed)
		: base(new Config
		{
			Height = 1.68f + (Mathf.Sin(seed * 12.9898f) * 0.5f + 0.5f) * 0.15f,
			Bulk = 0.88f,
			ShoulderScale = 1.14f,
			Robe = s_cloth,
			Skin = s_cloth,
			Leather = s_armor,
			Void = s_void
		})
	{
		_seed = seed;
	}

	public override void _Ready()
	{
		BuildSkeleton();
		Dress();
		Walk(0f, 0f);
	}

	private void Dress()
	{
		MeshInstance3D meshInstance3D = Humanoid.Mesh("Helm", HeadNode, MeshFactory.Hood(base.Head * 1.16f, base.Head * 0.6f), s_armor);
		meshInstance3D.Position = new Vector3(0f, (0f - base.Head) * 0.38f, -0.01f);
		meshInstance3D.Scale = new Vector3(1f, 1f, 1.08f);
		MeshInstance3D meshInstance3D2 = Humanoid.Mesh("AshMouth", HeadNode, MeshFactory.Joint(base.Head * 0.055f), s_ash);
		meshInstance3D2.Position = new Vector3(0f, (0f - base.Head) * 0.12f, base.Head * 0.3f);
		meshInstance3D2.Scale = new Vector3(1.15f, 0.36f, 0.36f);
		meshInstance3D2.CastShadow = GeometryInstance3D.ShadowCastingSetting.Off;
		MeshInstance3D meshInstance3D3 = Humanoid.Mesh("Cuirass", Chest, MeshFactory.Lathe(delegate(float t)
		{
			float num4 = Mathf.Sin(Mathf.Clamp(t * 0.9f + 0.16f, 0f, 1f) * (float)Math.PI);
			return base.Head * 0.86f * (0.62f + 0.4f * num4);
		}, base.Head * 1.3f, 10, 14, capBottom: false, capTop: false), s_armor);
		meshInstance3D3.Position = new Vector3(0f, base.ShoulderY - base.HipY - base.Head * 1.5f, 0f);
		meshInstance3D3.Scale = new Vector3(1.02f, 1f, 0.76f);
		MeshInstance3D meshInstance3D4 = Humanoid.Mesh("AshSeam", Chest, MeshFactory.Limb(base.Head * 1f, base.Head * 0.02f, base.Head * 0.02f), s_ash);
		meshInstance3D4.Position = new Vector3(0f, base.ShoulderY - base.HipY - base.Head * 1.42f, base.Head * 0.63f);
		meshInstance3D4.CastShadow = GeometryInstance3D.ShadowCastingSetting.Off;
		(Node3D, float)[] array = new(Node3D, float)[2]
		{
			(ShoulderL, -1f),
			(ShoulderR, 1f)
		};
		for (int i = 0; i < array.Length; i++)
		{
			var (parent, num) = array[i];
			Humanoid.Mesh("Pauldron", parent, MeshFactory.Lathe(delegate(float t)
			{
				float num3 = Mathf.Sin(Mathf.Clamp((1f - t) * 0.9f + 0.1f, 0f, 1f) * (float)Math.PI * 0.5f);
				return base.Head * (0.2f + 0.2f * num3);
			}, base.Head * 0.46f, 8, 12, capBottom: false), s_armor).Position = new Vector3(num * base.Head * 0.02f, (0f - base.Head) * 0.3f, 0f);
		}
		float num2 = Mathf.Sin(_seed * 78.233f) * 10f;
		HeadNode.RotationDegrees = new Vector3(14f + Mathf.Abs(num2) * 0.4f, num2, num2 * 0.5f);
	}

	public void StepPose(float step, float compliance)
	{
		float num = Mathf.Sin(step * ((float)Math.PI * 2f)) * compliance;
		Humanoid.Rot(LegL, num * 18f);
		Humanoid.Rot(LegR, (0f - num) * 18f);
		Humanoid.Rot(ShinL, (0f - Mathf.Max(0f, Mathf.Sin(step * ((float)Math.PI * 2f) - 0.7f))) * 26f);
		Humanoid.Rot(ShinR, (0f - Mathf.Max(0f, Mathf.Sin(step * ((float)Math.PI * 2f) - 0.7f + (float)Math.PI))) * 26f);
		Humanoid.Rot(ArmL, 3f + num * 2f);
		Humanoid.Rot(ArmR, 3f - num * 2f);
		Humanoid.Rot(ForeL, -10f);
		Humanoid.Rot(ForeR, -10f);
		_lurch = Mathf.Lerp(_lurch, Mathf.Abs(PhaseOffset), 0.15f);
		Root.Position = new Vector3(Mathf.Sin(_seed * 4.1f + step * 6f) * 0.045f * _lurch, (0f - Mathf.Abs(Mathf.Sin(step * ((float)Math.PI * 2f) * 2f))) * 0.018f * compliance, 0f);
		Chest.Rotation = new Vector3(Mathf.DegToRad(5f + _lurch * 13f), Mathf.DegToRad(_lurch * Mathf.Sin(_seed * 9f) * 20f), Mathf.DegToRad(_lurch * Mathf.Cos(_seed * 5f) * 11f));
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal new static List<MethodInfo> GetGodotMethodList()
	{
		return new List<MethodInfo>(3)
		{
			new MethodInfo(MethodName._Ready, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null),
			new MethodInfo(MethodName.Dress, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null),
			new MethodInfo(MethodName.StepPose, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Float, "step", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false),
				new PropertyInfo(Variant.Type.Float, "compliance", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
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
		if (method == MethodName.StepPose && args.Count == 2)
		{
			StepPose(VariantUtils.ConvertTo<float>(in args[0]), VariantUtils.ConvertTo<float>(in args[1]));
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
		if (method == MethodName.StepPose)
		{
			return true;
		}
		return base.HasGodotClassMethod(in method);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool SetGodotClassPropertyValue(in godot_string_name name, in godot_variant value)
	{
		if (name == PropertyName.PhaseOffset)
		{
			PhaseOffset = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		if (name == PropertyName._lurch)
		{
			_lurch = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		return base.SetGodotClassPropertyValue(in name, in value);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool GetGodotClassPropertyValue(in godot_string_name name, out godot_variant value)
	{
		if (name == PropertyName.PhaseOffset)
		{
			float from = PhaseOffset;
			value = VariantUtils.CreateFrom(in from);
			return true;
		}
		if (name == PropertyName._seed)
		{
			value = VariantUtils.CreateFrom(in _seed);
			return true;
		}
		if (name == PropertyName._lurch)
		{
			value = VariantUtils.CreateFrom(in _lurch);
			return true;
		}
		return base.GetGodotClassPropertyValue(in name, out value);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal new static List<PropertyInfo> GetGodotPropertyList()
	{
		return new List<PropertyInfo>
		{
			new PropertyInfo(Variant.Type.Float, PropertyName.PhaseOffset, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Float, PropertyName._seed, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Float, PropertyName._lurch, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false)
		};
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void SaveGodotObjectData(GodotSerializationInfo info)
	{
		base.SaveGodotObjectData(info);
		StringName phaseOffset = PropertyName.PhaseOffset;
		float from = PhaseOffset;
		info.AddProperty(phaseOffset, Variant.From(in from));
		info.AddProperty(PropertyName._lurch, Variant.From(in _lurch));
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void RestoreGodotObjectData(GodotSerializationInfo info)
	{
		base.RestoreGodotObjectData(info);
		if (info.TryGetProperty(PropertyName.PhaseOffset, out var value))
		{
			PhaseOffset = value.As<float>();
		}
		if (info.TryGetProperty(PropertyName._lurch, out var value2))
		{
			_lurch = value2.As<float>();
		}
	}
}
