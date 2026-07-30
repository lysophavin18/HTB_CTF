using System;
using System.Collections.Generic;
using System.ComponentModel;
using Godot;
using Godot.Bridge;
using Godot.NativeInterop;
using SaltCrown.Art;

namespace SaltCrown;

[ScriptPath("res://scripts/Bell.cs")]
public class Bell : Node3D
{
	[Signal]
	public delegate void StruckEventHandler(int index, float force);

	public new class MethodName : Node3D.MethodName
	{
		public new static readonly StringName _Ready = (StringName)"_Ready";

		public new static readonly StringName _Process = (StringName)"_Process";
	}

	public new class PropertyName : Node3D.PropertyName
	{
		public static readonly StringName Cohesion = (StringName)"Cohesion";

		public static readonly StringName StrikeIndex = (StringName)"StrikeIndex";

		public static readonly StringName Phase = (StringName)"Phase";

		public static readonly StringName CurrentInterval = (StringName)"CurrentInterval";

		public static readonly StringName CurrentForce = (StringName)"CurrentForce";

		public static readonly StringName BaseInterval = (StringName)"BaseInterval";

		public static readonly StringName MinInterval = (StringName)"MinInterval";

		public static readonly StringName BaseForce = (StringName)"BaseForce";

		public static readonly StringName MaxForce = (StringName)"MaxForce";

		public static readonly StringName _timer = (StringName)"_timer";

		public static readonly StringName _strikeIndex = (StringName)"_strikeIndex";

		public static readonly StringName _voice = (StringName)"_voice";
	}

	public new class SignalName : Node3D.SignalName
	{
		public static readonly StringName Struck = (StringName)"Struck";
	}

	[Export(PropertyHint.None, "")]
	public float BaseInterval = 1.6f;

	[Export(PropertyHint.None, "")]
	public float MinInterval = 0.55f;

	[Export(PropertyHint.None, "")]
	public float BaseForce = 1f;

	[Export(PropertyHint.None, "")]
	public float MaxForce = 2.6f;

	private float _timer;

	private int _strikeIndex;

	private BellVoice _voice;

	private StruckEventHandler backing_Struck;

	public float Cohesion { get; set; } = 1f;


	public int StrikeIndex => _strikeIndex;

	public float Phase => _timer / CurrentInterval;

	public float CurrentInterval => Mathf.Lerp(MinInterval, BaseInterval, Cohesion);

	public float CurrentForce => Mathf.Lerp(MaxForce, BaseForce, Cohesion);

	public event StruckEventHandler Struck
	{
		add
		{
			backing_Struck = (StruckEventHandler)Delegate.Combine(backing_Struck, value);
		}
		remove
		{
			backing_Struck = (StruckEventHandler)Delegate.Remove(backing_Struck, value);
		}
	}

	public override void _Ready()
	{
		_voice = new BellVoice
		{
			Name = (StringName)"Voice",
			Position = new Vector3(0f, 20.4f, 0f)
		};
		AddChild(_voice, forceReadableName: false, InternalMode.Disabled);
	}

	public override void _Process(double delta)
	{
		_timer += (float)delta;
		if (!(_timer < CurrentInterval))
		{
			_timer = 0f;
			_strikeIndex++;
			_voice?.Strike(CurrentForce);
			EmitSignal(SignalName.Struck, _strikeIndex, CurrentForce);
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
		if (name == PropertyName.Cohesion)
		{
			Cohesion = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		if (name == PropertyName.BaseInterval)
		{
			BaseInterval = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		if (name == PropertyName.MinInterval)
		{
			MinInterval = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		if (name == PropertyName.BaseForce)
		{
			BaseForce = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		if (name == PropertyName.MaxForce)
		{
			MaxForce = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		if (name == PropertyName._timer)
		{
			_timer = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		if (name == PropertyName._strikeIndex)
		{
			_strikeIndex = VariantUtils.ConvertTo<int>(in value);
			return true;
		}
		if (name == PropertyName._voice)
		{
			_voice = VariantUtils.ConvertTo<BellVoice>(in value);
			return true;
		}
		return base.SetGodotClassPropertyValue(in name, in value);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool GetGodotClassPropertyValue(in godot_string_name name, out godot_variant value)
	{
		float from;
		if (name == PropertyName.Cohesion)
		{
			from = Cohesion;
			value = VariantUtils.CreateFrom(in from);
			return true;
		}
		if (name == PropertyName.StrikeIndex)
		{
			int from2 = StrikeIndex;
			value = VariantUtils.CreateFrom(in from2);
			return true;
		}
		if (name == PropertyName.Phase)
		{
			from = Phase;
			value = VariantUtils.CreateFrom(in from);
			return true;
		}
		if (name == PropertyName.CurrentInterval)
		{
			from = CurrentInterval;
			value = VariantUtils.CreateFrom(in from);
			return true;
		}
		if (name == PropertyName.CurrentForce)
		{
			from = CurrentForce;
			value = VariantUtils.CreateFrom(in from);
			return true;
		}
		if (name == PropertyName.BaseInterval)
		{
			value = VariantUtils.CreateFrom(in BaseInterval);
			return true;
		}
		if (name == PropertyName.MinInterval)
		{
			value = VariantUtils.CreateFrom(in MinInterval);
			return true;
		}
		if (name == PropertyName.BaseForce)
		{
			value = VariantUtils.CreateFrom(in BaseForce);
			return true;
		}
		if (name == PropertyName.MaxForce)
		{
			value = VariantUtils.CreateFrom(in MaxForce);
			return true;
		}
		if (name == PropertyName._timer)
		{
			value = VariantUtils.CreateFrom(in _timer);
			return true;
		}
		if (name == PropertyName._strikeIndex)
		{
			value = VariantUtils.CreateFrom(in _strikeIndex);
			return true;
		}
		if (name == PropertyName._voice)
		{
			value = VariantUtils.CreateFrom(in _voice);
			return true;
		}
		return base.GetGodotClassPropertyValue(in name, out value);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static List<PropertyInfo> GetGodotPropertyList()
	{
		return new List<PropertyInfo>
		{
			new PropertyInfo(Variant.Type.Float, PropertyName.BaseInterval, PropertyHint.None, "", PropertyUsageFlags.Default | PropertyUsageFlags.ScriptVariable, exported: true),
			new PropertyInfo(Variant.Type.Float, PropertyName.MinInterval, PropertyHint.None, "", PropertyUsageFlags.Default | PropertyUsageFlags.ScriptVariable, exported: true),
			new PropertyInfo(Variant.Type.Float, PropertyName.BaseForce, PropertyHint.None, "", PropertyUsageFlags.Default | PropertyUsageFlags.ScriptVariable, exported: true),
			new PropertyInfo(Variant.Type.Float, PropertyName.MaxForce, PropertyHint.None, "", PropertyUsageFlags.Default | PropertyUsageFlags.ScriptVariable, exported: true),
			new PropertyInfo(Variant.Type.Float, PropertyName._timer, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Int, PropertyName._strikeIndex, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName._voice, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Float, PropertyName.Cohesion, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Int, PropertyName.StrikeIndex, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Float, PropertyName.Phase, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Float, PropertyName.CurrentInterval, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Float, PropertyName.CurrentForce, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false)
		};
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void SaveGodotObjectData(GodotSerializationInfo info)
	{
		base.SaveGodotObjectData(info);
		StringName cohesion = PropertyName.Cohesion;
		float from = Cohesion;
		info.AddProperty(cohesion, Variant.From(in from));
		info.AddProperty(PropertyName.BaseInterval, Variant.From(in BaseInterval));
		info.AddProperty(PropertyName.MinInterval, Variant.From(in MinInterval));
		info.AddProperty(PropertyName.BaseForce, Variant.From(in BaseForce));
		info.AddProperty(PropertyName.MaxForce, Variant.From(in MaxForce));
		info.AddProperty(PropertyName._timer, Variant.From(in _timer));
		info.AddProperty(PropertyName._strikeIndex, Variant.From(in _strikeIndex));
		info.AddProperty(PropertyName._voice, Variant.From(in _voice));
		info.AddSignalEventDelegate(SignalName.Struck, backing_Struck);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void RestoreGodotObjectData(GodotSerializationInfo info)
	{
		base.RestoreGodotObjectData(info);
		if (info.TryGetProperty(PropertyName.Cohesion, out var value))
		{
			Cohesion = value.As<float>();
		}
		if (info.TryGetProperty(PropertyName.BaseInterval, out var value2))
		{
			BaseInterval = value2.As<float>();
		}
		if (info.TryGetProperty(PropertyName.MinInterval, out var value3))
		{
			MinInterval = value3.As<float>();
		}
		if (info.TryGetProperty(PropertyName.BaseForce, out var value4))
		{
			BaseForce = value4.As<float>();
		}
		if (info.TryGetProperty(PropertyName.MaxForce, out var value5))
		{
			MaxForce = value5.As<float>();
		}
		if (info.TryGetProperty(PropertyName._timer, out var value6))
		{
			_timer = value6.As<float>();
		}
		if (info.TryGetProperty(PropertyName._strikeIndex, out var value7))
		{
			_strikeIndex = value7.As<int>();
		}
		if (info.TryGetProperty(PropertyName._voice, out var value8))
		{
			_voice = value8.As<BellVoice>();
		}
		if (info.TryGetSignalEventDelegate<StruckEventHandler>(SignalName.Struck, out var value9))
		{
			backing_Struck = value9;
		}
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static List<MethodInfo> GetGodotSignalList()
	{
		return new List<MethodInfo>(1)
		{
			new MethodInfo(SignalName.Struck, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Int, "index", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false),
				new PropertyInfo(Variant.Type.Float, "force", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null)
		};
	}

	protected void EmitSignalStruck(int index, float force)
	{
		StringName struck = SignalName.Struck;
		_003C_003Ey__InlineArray2<Variant> buffer = default(_003C_003Ey__InlineArray2<Variant>);
		_003CPrivateImplementationDetails_003E.InlineArrayElementRef<_003C_003Ey__InlineArray2<Variant>, Variant>(ref buffer, 0) = index;
		_003CPrivateImplementationDetails_003E.InlineArrayElementRef<_003C_003Ey__InlineArray2<Variant>, Variant>(ref buffer, 1) = force;
		EmitSignal(struck, _003CPrivateImplementationDetails_003E.InlineArrayAsReadOnlySpan<_003C_003Ey__InlineArray2<Variant>, Variant>(in buffer, 2));
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void RaiseGodotClassSignalCallbacks(in godot_string_name signal, NativeVariantPtrArgs args)
	{
		if (signal == SignalName.Struck && args.Count == 2)
		{
			backing_Struck?.Invoke(VariantUtils.ConvertTo<int>(in args[0]), VariantUtils.ConvertTo<float>(in args[1]));
		}
		else
		{
			base.RaiseGodotClassSignalCallbacks(in signal, args);
		}
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool HasGodotClassSignal(in godot_string_name signal)
	{
		if (signal == SignalName.Struck)
		{
			return true;
		}
		return base.HasGodotClassSignal(in signal);
	}
}
