using System;
using System.Collections.Generic;
using System.ComponentModel;
using Godot;
using Godot.Bridge;
using Godot.NativeInterop;

namespace SaltCrown.Art;

[ScriptPath("res://scripts/Art/BellVoice.cs")]
public class BellVoice : Node3D
{
	public new class MethodName : Node3D.MethodName
	{
		public static readonly StringName Strike = (StringName)"Strike";

		public new static readonly StringName _Ready = (StringName)"_Ready";

		public static readonly StringName Synthesise = (StringName)"Synthesise";
	}

	public new class PropertyName : Node3D.PropertyName
	{
		public static readonly StringName _player = (StringName)"_player";

		public static readonly StringName _wav = (StringName)"_wav";
	}

	public new class SignalName : Node3D.SignalName
	{
	}

	private AudioStreamPlayer3D _player;

	private AudioStreamWav _wav;

	private const int Rate = 22050;

	private const float Length = 3.4f;

	public void Strike(float force)
	{
		if (_player != null)
		{
			_player.PitchScale = 1f + (force - 1f) * 0.06f;
			_player.VolumeDb = Mathf.Lerp(-6f, 3f, Mathf.Clamp((force - 1f) / 1.6f, 0f, 1f));
			_player.Play();
		}
	}

	public override void _Ready()
	{
		_wav = Synthesise();
		_player = new AudioStreamPlayer3D
		{
			Stream = _wav,
			UnitSize = 42f,
			MaxDb = 4f,
			Bus = (StringName)"Master",
			AttenuationModel = AudioStreamPlayer3D.AttenuationModelEnum.InverseSquareDistance
		};
		AddChild(_player, forceReadableName: false, InternalMode.Disabled);
	}

	private static AudioStreamWav Synthesise()
	{
		int num = 74970;
		byte[] array = new byte[num * 2];
		(float, float, float)[] array2 = new(float, float, float)[8]
		{
			(0.5f, 0.62f, 0.55f),
			(1f, 1f, 0.85f),
			(1.19f, 0.52f, 1.3f),
			(1.51f, 0.36f, 1.7f),
			(2f, 0.44f, 2.2f),
			(2.51f, 0.2f, 3.4f),
			(3.01f, 0.14f, 4.3f),
			(4.13f, 0.09f, 6f)
		};
		Random random = new Random(23063);
		for (int i = 0; i < num; i++)
		{
			float num2 = (float)i / 22050f;
			float num3 = 0f;
			(float, float, float)[] array3 = array2;
			for (int j = 0; j < array3.Length; j++)
			{
				(float, float, float) tuple = array3[j];
				float item = tuple.Item1;
				float item2 = tuple.Item2;
				float item3 = tuple.Item3;
				float num4 = 138f * item * (1f + 0.0015f * (item - 1f));
				num3 += item2 * Mathf.Sin((float)Math.PI * 2f * num4 * num2) * Mathf.Exp((0f - item3) * num2);
			}
			if (num2 < 0.035f)
			{
				num3 += (float)(random.NextDouble() * 2.0 - 1.0) * 0.5f * Mathf.Exp(-90f * num2);
			}
			num3 *= Mathf.Min(1f, num2 / 0.004f);
			num3 *= 0.3f;
			num3 = Mathf.Clamp((float)Math.Tanh((double)num3 * 1.6), -1f, 1f);
			short num5 = (short)(num3 * 32767f);
			array[i * 2] = (byte)((uint)num5 & 0xFFu);
			array[i * 2 + 1] = (byte)((uint)(num5 >> 8) & 0xFFu);
		}
		return new AudioStreamWav
		{
			Data = array,
			Format = AudioStreamWav.FormatEnum.Format16Bits,
			MixRate = 22050,
			Stereo = false
		};
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static List<MethodInfo> GetGodotMethodList()
	{
		return new List<MethodInfo>(3)
		{
			new MethodInfo(MethodName.Strike, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Float, "force", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null),
			new MethodInfo(MethodName._Ready, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null),
			new MethodInfo(MethodName.Synthesise, new PropertyInfo(Variant.Type.Object, "", PropertyHint.None, "", PropertyUsageFlags.Default, new StringName("AudioStreamWAV"), exported: false), MethodFlags.Normal | MethodFlags.Static, null, null)
		};
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool InvokeGodotClassMethod(in godot_string_name method, NativeVariantPtrArgs args, out godot_variant ret)
	{
		if (method == MethodName.Strike && args.Count == 1)
		{
			Strike(VariantUtils.ConvertTo<float>(in args[0]));
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName._Ready && args.Count == 0)
		{
			_Ready();
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.Synthesise && args.Count == 0)
		{
			AudioStreamWav from = Synthesise();
			ret = VariantUtils.CreateFrom(in from);
			return true;
		}
		return base.InvokeGodotClassMethod(in method, args, out ret);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static bool InvokeGodotClassStaticMethod(in godot_string_name method, NativeVariantPtrArgs args, out godot_variant ret)
	{
		if (method == MethodName.Synthesise && args.Count == 0)
		{
			AudioStreamWav from = Synthesise();
			ret = VariantUtils.CreateFrom(in from);
			return true;
		}
		ret = default(godot_variant);
		return false;
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool HasGodotClassMethod(in godot_string_name method)
	{
		if (method == MethodName.Strike)
		{
			return true;
		}
		if (method == MethodName._Ready)
		{
			return true;
		}
		if (method == MethodName.Synthesise)
		{
			return true;
		}
		return base.HasGodotClassMethod(in method);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool SetGodotClassPropertyValue(in godot_string_name name, in godot_variant value)
	{
		if (name == PropertyName._player)
		{
			_player = VariantUtils.ConvertTo<AudioStreamPlayer3D>(in value);
			return true;
		}
		if (name == PropertyName._wav)
		{
			_wav = VariantUtils.ConvertTo<AudioStreamWav>(in value);
			return true;
		}
		return base.SetGodotClassPropertyValue(in name, in value);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool GetGodotClassPropertyValue(in godot_string_name name, out godot_variant value)
	{
		if (name == PropertyName._player)
		{
			value = VariantUtils.CreateFrom(in _player);
			return true;
		}
		if (name == PropertyName._wav)
		{
			value = VariantUtils.CreateFrom(in _wav);
			return true;
		}
		return base.GetGodotClassPropertyValue(in name, out value);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static List<PropertyInfo> GetGodotPropertyList()
	{
		return new List<PropertyInfo>
		{
			new PropertyInfo(Variant.Type.Object, PropertyName._player, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName._wav, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false)
		};
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void SaveGodotObjectData(GodotSerializationInfo info)
	{
		base.SaveGodotObjectData(info);
		info.AddProperty(PropertyName._player, Variant.From(in _player));
		info.AddProperty(PropertyName._wav, Variant.From(in _wav));
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void RestoreGodotObjectData(GodotSerializationInfo info)
	{
		base.RestoreGodotObjectData(info);
		if (info.TryGetProperty(PropertyName._player, out var value))
		{
			_player = value.As<AudioStreamPlayer3D>();
		}
		if (info.TryGetProperty(PropertyName._wav, out var value2))
		{
			_wav = value2.As<AudioStreamWav>();
		}
	}
}
