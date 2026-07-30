using System;
using System.Collections.Generic;
using System.ComponentModel;
using Godot;
using Godot.Bridge;
using Godot.NativeInterop;
using SaltCrown.Art;
using SaltCrown.Mechanism;

namespace SaltCrown;

[ScriptPath("res://scripts/ShardSeat.cs")]
public class ShardSeat : Node3D
{
	public new class MethodName : Node3D.MethodName
	{
		public static readonly StringName Bed = (StringName)"Bed";

		public static readonly StringName Resolve = (StringName)"Resolve";

		public static readonly StringName Build = (StringName)"Build";

		public new static readonly StringName _Process = (StringName)"_Process";
	}

	public new class PropertyName : Node3D.PropertyName
	{
		public static readonly StringName ChokeIndex = (StringName)"ChokeIndex";

		public static readonly StringName BeddedPhase = (StringName)"BeddedPhase";

		public static readonly StringName Bites = (StringName)"Bites";

		public static readonly StringName _shard = (StringName)"_shard";

		public static readonly StringName _glow = (StringName)"_glow";

		public static readonly StringName _t = (StringName)"_t";
	}

	public new class SignalName : Node3D.SignalName
	{
	}

	public const float Reach = 4.2f;

	public const float Authority = 0.62f;

	private MeshInstance3D _shard;

	private OmniLight3D _glow;

	private float _t;

	public int ChokeIndex { get; private set; } = -1;


	public float BeddedPhase { get; private set; }

	public bool Bites { get; private set; }

	public static ShardSeat Bed(Node parent, Vector3 pos, float phase)
	{
		ShardSeat shardSeat = new ShardSeat();
		parent.AddChild(shardSeat, forceReadableName: false, InternalMode.Disabled);
		shardSeat.GlobalPosition = pos;
		shardSeat.Resolve(pos, phase);
		return shardSeat;
	}

	private void Resolve(Vector3 pos, float phase)
	{
		BeddedPhase = phase;
		int index;
		bool flag = Tolerances.SeatsAtChoke(pos, out index);
		ChokeIndex = index;
		Bites = flag && Tolerances.EngagesCleanly(index, phase);
		Build();
	}

	private void Build()
	{
		StandardMaterial3D materialOverride = Palette.Surface(Palette.Leather, 0.55f, 0.4f);
		MeshInstance3D node = new MeshInstance3D
		{
			Mesh = MeshFactory.Lathe((float t) => Mathf.Lerp(0.28f, 0.17f, t), 0.22f, 4, 6),
			MaterialOverride = materialOverride
		};
		AddChild(node, forceReadableName: false, InternalMode.Disabled);
		_shard = new MeshInstance3D
		{
			Mesh = MeshFactory.Lathe((float t) => 0.11f * Mathf.Sin(t * (float)Math.PI * 0.85f + 0.25f), 0.46f, 5, 5, capBottom: false, capTop: false),
			MaterialOverride = Palette.ShardMetal(),
			Position = new Vector3(0f, 0.2f, 0f),
			RotationDegrees = new Vector3(13f, 24f, 7f)
		};
		AddChild(_shard, forceReadableName: false, InternalMode.Disabled);
		_glow = new OmniLight3D
		{
			Position = new Vector3(0f, 0.45f, 0f),
			LightColor = (Bites ? Palette.ShardGlow : new Color(0.35f, 0.33f, 0.36f)),
			LightEnergy = (Bites ? 2.1f : 0.18f),
			OmniRange = (Bites ? 6.5f : 1.6f),
			ShadowEnabled = false
		};
		AddChild(_glow, forceReadableName: false, InternalMode.Disabled);
		if (!Bites)
		{
			StandardMaterial3D materialOverride2 = Palette.Surface(new Color(0.2f, 0.21f, 0.22f), 0.7f, 0.3f);
			_shard.MaterialOverride = materialOverride2;
		}
	}

	public override void _Process(double delta)
	{
		if (Bites && _shard != null)
		{
			_t += (float)delta;
			_shard.Rotation = new Vector3(_shard.Rotation.X, _shard.Rotation.Y + (float)delta * 0.6f, _shard.Rotation.Z);
			_glow.LightEnergy = 2.1f + Mathf.Sin(_t * 3.1f) * 0.35f;
		}
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static List<MethodInfo> GetGodotMethodList()
	{
		return new List<MethodInfo>(4)
		{
			new MethodInfo(MethodName.Bed, new PropertyInfo(Variant.Type.Object, "", PropertyHint.None, "", PropertyUsageFlags.Default, new StringName("Node3D"), exported: false), MethodFlags.Normal | MethodFlags.Static, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Object, "parent", PropertyHint.None, "", PropertyUsageFlags.Default, new StringName("Node"), exported: false),
				new PropertyInfo(Variant.Type.Vector3, "pos", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false),
				new PropertyInfo(Variant.Type.Float, "phase", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null),
			new MethodInfo(MethodName.Resolve, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Vector3, "pos", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false),
				new PropertyInfo(Variant.Type.Float, "phase", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null),
			new MethodInfo(MethodName.Build, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null),
			new MethodInfo(MethodName._Process, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Float, "delta", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null)
		};
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool InvokeGodotClassMethod(in godot_string_name method, NativeVariantPtrArgs args, out godot_variant ret)
	{
		if (method == MethodName.Bed && args.Count == 3)
		{
			ShardSeat from = Bed(VariantUtils.ConvertTo<Node>(in args[0]), VariantUtils.ConvertTo<Vector3>(in args[1]), VariantUtils.ConvertTo<float>(in args[2]));
			ret = VariantUtils.CreateFrom(in from);
			return true;
		}
		if (method == MethodName.Resolve && args.Count == 2)
		{
			Resolve(VariantUtils.ConvertTo<Vector3>(in args[0]), VariantUtils.ConvertTo<float>(in args[1]));
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.Build && args.Count == 0)
		{
			Build();
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName._Process && args.Count == 1)
		{
			_Process(VariantUtils.ConvertTo<double>(in args[0]));
			ret = default(godot_variant);
			return true;
		}
		return base.InvokeGodotClassMethod(in method, args, out ret);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static bool InvokeGodotClassStaticMethod(in godot_string_name method, NativeVariantPtrArgs args, out godot_variant ret)
	{
		if (method == MethodName.Bed && args.Count == 3)
		{
			ShardSeat from = Bed(VariantUtils.ConvertTo<Node>(in args[0]), VariantUtils.ConvertTo<Vector3>(in args[1]), VariantUtils.ConvertTo<float>(in args[2]));
			ret = VariantUtils.CreateFrom(in from);
			return true;
		}
		ret = default(godot_variant);
		return false;
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool HasGodotClassMethod(in godot_string_name method)
	{
		if (method == MethodName.Bed)
		{
			return true;
		}
		if (method == MethodName.Resolve)
		{
			return true;
		}
		if (method == MethodName.Build)
		{
			return true;
		}
		if (method == MethodName._Process)
		{
			return true;
		}
		return base.HasGodotClassMethod(in method);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool SetGodotClassPropertyValue(in godot_string_name name, in godot_variant value)
	{
		if (name == PropertyName.ChokeIndex)
		{
			ChokeIndex = VariantUtils.ConvertTo<int>(in value);
			return true;
		}
		if (name == PropertyName.BeddedPhase)
		{
			BeddedPhase = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		if (name == PropertyName.Bites)
		{
			Bites = VariantUtils.ConvertTo<bool>(in value);
			return true;
		}
		if (name == PropertyName._shard)
		{
			_shard = VariantUtils.ConvertTo<MeshInstance3D>(in value);
			return true;
		}
		if (name == PropertyName._glow)
		{
			_glow = VariantUtils.ConvertTo<OmniLight3D>(in value);
			return true;
		}
		if (name == PropertyName._t)
		{
			_t = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		return base.SetGodotClassPropertyValue(in name, in value);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool GetGodotClassPropertyValue(in godot_string_name name, out godot_variant value)
	{
		if (name == PropertyName.ChokeIndex)
		{
			int from = ChokeIndex;
			value = VariantUtils.CreateFrom(in from);
			return true;
		}
		if (name == PropertyName.BeddedPhase)
		{
			float from2 = BeddedPhase;
			value = VariantUtils.CreateFrom(in from2);
			return true;
		}
		if (name == PropertyName.Bites)
		{
			bool from3 = Bites;
			value = VariantUtils.CreateFrom(in from3);
			return true;
		}
		if (name == PropertyName._shard)
		{
			value = VariantUtils.CreateFrom(in _shard);
			return true;
		}
		if (name == PropertyName._glow)
		{
			value = VariantUtils.CreateFrom(in _glow);
			return true;
		}
		if (name == PropertyName._t)
		{
			value = VariantUtils.CreateFrom(in _t);
			return true;
		}
		return base.GetGodotClassPropertyValue(in name, out value);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static List<PropertyInfo> GetGodotPropertyList()
	{
		return new List<PropertyInfo>
		{
			new PropertyInfo(Variant.Type.Int, PropertyName.ChokeIndex, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Float, PropertyName.BeddedPhase, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Bool, PropertyName.Bites, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName._shard, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName._glow, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Float, PropertyName._t, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false)
		};
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void SaveGodotObjectData(GodotSerializationInfo info)
	{
		base.SaveGodotObjectData(info);
		StringName chokeIndex = PropertyName.ChokeIndex;
		int from = ChokeIndex;
		info.AddProperty(chokeIndex, Variant.From(in from));
		StringName beddedPhase = PropertyName.BeddedPhase;
		float from2 = BeddedPhase;
		info.AddProperty(beddedPhase, Variant.From(in from2));
		StringName bites = PropertyName.Bites;
		bool from3 = Bites;
		info.AddProperty(bites, Variant.From(in from3));
		info.AddProperty(PropertyName._shard, Variant.From(in _shard));
		info.AddProperty(PropertyName._glow, Variant.From(in _glow));
		info.AddProperty(PropertyName._t, Variant.From(in _t));
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void RestoreGodotObjectData(GodotSerializationInfo info)
	{
		base.RestoreGodotObjectData(info);
		if (info.TryGetProperty(PropertyName.ChokeIndex, out var value))
		{
			ChokeIndex = value.As<int>();
		}
		if (info.TryGetProperty(PropertyName.BeddedPhase, out var value2))
		{
			BeddedPhase = value2.As<float>();
		}
		if (info.TryGetProperty(PropertyName.Bites, out var value3))
		{
			Bites = value3.As<bool>();
		}
		if (info.TryGetProperty(PropertyName._shard, out var value4))
		{
			_shard = value4.As<MeshInstance3D>();
		}
		if (info.TryGetProperty(PropertyName._glow, out var value5))
		{
			_glow = value5.As<OmniLight3D>();
		}
		if (info.TryGetProperty(PropertyName._t, out var value6))
		{
			_t = value6.As<float>();
		}
	}
}
