using System.Collections.Generic;
using System.ComponentModel;
using Godot;
using Godot.Bridge;
using Godot.NativeInterop;

namespace SaltCrown;

public class Flicker : Node
{
	public new class MethodName : Node.MethodName
	{
		public new static readonly StringName _Ready = (StringName)"_Ready";

		public new static readonly StringName _Process = (StringName)"_Process";
	}

	public new class PropertyName : Node.PropertyName
	{
		public static readonly StringName Target = (StringName)"Target";

		public static readonly StringName Ember = (StringName)"Ember";

		public static readonly StringName BaseEnergy = (StringName)"BaseEnergy";

		public static readonly StringName _t = (StringName)"_t";

		public static readonly StringName _seed = (StringName)"_seed";
	}

	public new class SignalName : Node.SignalName
	{
	}

	public OmniLight3D Target;

	public MeshInstance3D Ember;

	public float BaseEnergy = 3.4f;

	private float _t;

	private float _seed;

	public override void _Ready()
	{
		_seed = GD.Randf() * 100f;
	}

	public override void _Process(double delta)
	{
		if (Target != null)
		{
			_t += (float)delta;
			float num = Mathf.Sin((_t + _seed) * 8.3f) * 0.5f + Mathf.Sin((_t + _seed) * 19.7f) * 0.3f;
			Target.LightEnergy = BaseEnergy * (1f + num * 0.14f);
			if (Ember != null)
			{
				Ember.Scale = new Vector3(1f + num * 0.05f, 0.55f + num * 0.04f, 1f + num * 0.05f);
			}
		}
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static List<MethodInfo> GetGodotMethodList()
	{
		return new List<MethodInfo>(2)
		{
			new MethodInfo(MethodName._Ready, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null),
			new MethodInfo(MethodName._Process, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Float, "delta", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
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
		if (method == MethodName._Process && args.Count == 1)
		{
			_Process(VariantUtils.ConvertTo<double>(in args[0]));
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
		if (method == MethodName._Process)
		{
			return true;
		}
		return base.HasGodotClassMethod(in method);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool SetGodotClassPropertyValue(in godot_string_name name, in godot_variant value)
	{
		if (name == PropertyName.Target)
		{
			Target = VariantUtils.ConvertTo<OmniLight3D>(in value);
			return true;
		}
		if (name == PropertyName.Ember)
		{
			Ember = VariantUtils.ConvertTo<MeshInstance3D>(in value);
			return true;
		}
		if (name == PropertyName.BaseEnergy)
		{
			BaseEnergy = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		if (name == PropertyName._t)
		{
			_t = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		if (name == PropertyName._seed)
		{
			_seed = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		return base.SetGodotClassPropertyValue(in name, in value);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool GetGodotClassPropertyValue(in godot_string_name name, out godot_variant value)
	{
		if (name == PropertyName.Target)
		{
			value = VariantUtils.CreateFrom(in Target);
			return true;
		}
		if (name == PropertyName.Ember)
		{
			value = VariantUtils.CreateFrom(in Ember);
			return true;
		}
		if (name == PropertyName.BaseEnergy)
		{
			value = VariantUtils.CreateFrom(in BaseEnergy);
			return true;
		}
		if (name == PropertyName._t)
		{
			value = VariantUtils.CreateFrom(in _t);
			return true;
		}
		if (name == PropertyName._seed)
		{
			value = VariantUtils.CreateFrom(in _seed);
			return true;
		}
		return base.GetGodotClassPropertyValue(in name, out value);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static List<PropertyInfo> GetGodotPropertyList()
	{
		return new List<PropertyInfo>
		{
			new PropertyInfo(Variant.Type.Object, PropertyName.Target, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName.Ember, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Float, PropertyName.BaseEnergy, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Float, PropertyName._t, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Float, PropertyName._seed, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false)
		};
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void SaveGodotObjectData(GodotSerializationInfo info)
	{
		base.SaveGodotObjectData(info);
		info.AddProperty(PropertyName.Target, Variant.From(in Target));
		info.AddProperty(PropertyName.Ember, Variant.From(in Ember));
		info.AddProperty(PropertyName.BaseEnergy, Variant.From(in BaseEnergy));
		info.AddProperty(PropertyName._t, Variant.From(in _t));
		info.AddProperty(PropertyName._seed, Variant.From(in _seed));
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void RestoreGodotObjectData(GodotSerializationInfo info)
	{
		base.RestoreGodotObjectData(info);
		if (info.TryGetProperty(PropertyName.Target, out var value))
		{
			Target = value.As<OmniLight3D>();
		}
		if (info.TryGetProperty(PropertyName.Ember, out var value2))
		{
			Ember = value2.As<MeshInstance3D>();
		}
		if (info.TryGetProperty(PropertyName.BaseEnergy, out var value3))
		{
			BaseEnergy = value3.As<float>();
		}
		if (info.TryGetProperty(PropertyName._t, out var value4))
		{
			_t = value4.As<float>();
		}
		if (info.TryGetProperty(PropertyName._seed, out var value5))
		{
			_seed = value5.As<float>();
		}
	}
}
