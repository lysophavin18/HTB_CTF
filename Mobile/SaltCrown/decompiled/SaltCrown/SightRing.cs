using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Runtime.CompilerServices;
using Godot;
using Godot.Bridge;
using Godot.NativeInterop;
using SaltCrown.Mechanism;

namespace SaltCrown;

public class SightRing : Control
{
	public new class MethodName : Control.MethodName
	{
		public static readonly StringName Update = (StringName)"Update";

		public new static readonly StringName _Draw = (StringName)"_Draw";
	}

	public new class PropertyName : Control.PropertyName
	{
		public static readonly StringName AtChoke = (StringName)"AtChoke";

		public static readonly StringName Phase = (StringName)"Phase";

		public static readonly StringName _choke = (StringName)"_choke";
	}

	public new class SignalName : Control.SignalName
	{
	}

	public float Phase;

	private int _choke = -1;

	public bool AtChoke => _choke >= 0;

	public void Update(Vector3 elricPos)
	{
		_choke = (Tolerances.SeatsAtChoke(elricPos, out var index) ? index : (-1));
		QueueRedraw();
	}

	public override void _Draw()
	{
		Vector2 vector = base.Size * 0.5f;
		float num = Mathf.Min(base.Size.X, base.Size.Y) * 0.42f;
		DrawArc(vector, num, 0f, (float)Math.PI * 2f, 64, new Color(0.5f, 0.55f, 0.62f, 0.55f), 3f, antialiased: true);
		for (int i = 0; i < 4; i++)
		{
			float s = (float)i * (float)Math.PI * 0.5f - (float)Math.PI / 2f;
			Vector2 vector2 = new Vector2(Mathf.Cos(s), Mathf.Sin(s));
			DrawLine(vector + vector2 * (num - 7f), vector + vector2 * (num + 7f), new Color(0.55f, 0.6f, 0.68f, 0.7f), 2f, antialiased: true);
		}
		if (_choke >= 0)
		{
			float s2 = Phase * ((float)Math.PI * 2f) - (float)Math.PI / 2f;
			Vector2 vector3 = vector + new Vector2(Mathf.Cos(s2), Mathf.Sin(s2)) * num;
			Color color = new Color(0.95f, 0.75f, 0.4f);
			DrawLine(vector, vector3, color, 3.5f, antialiased: true);
			DrawCircle(vector3, 6f, color);
			Font fallbackFont = ThemeDB.FallbackFont;
			Vector2 pos = vector + new Vector2(-34f, 6f);
			DefaultInterpolatedStringHandler defaultInterpolatedStringHandler = new DefaultInterpolatedStringHandler(0, 1);
			defaultInterpolatedStringHandler.AppendFormatted(Phase, "F3");
			DrawString(fallbackFont, pos, defaultInterpolatedStringHandler.ToStringAndClear(), HorizontalAlignment.Left, -1f, 20, new Color(0.92f, 0.94f, 0.98f), TextServer.JustificationFlag.Kashida | TextServer.JustificationFlag.WordBound, TextServer.Direction.Auto, TextServer.Orientation.Horizontal, 0f);
			Font fallbackFont2 = ThemeDB.FallbackFont;
			Vector2 pos2 = vector + new Vector2(-32f, num + 24f);
			defaultInterpolatedStringHandler = new DefaultInterpolatedStringHandler(6, 1);
			defaultInterpolatedStringHandler.AppendLiteral("CHOKE ");
			defaultInterpolatedStringHandler.AppendFormatted(_choke);
			DrawString(fallbackFont2, pos2, defaultInterpolatedStringHandler.ToStringAndClear(), HorizontalAlignment.Left, -1f, 14, new Color(0.8f, 0.85f, 0.9f), TextServer.JustificationFlag.Kashida | TextServer.JustificationFlag.WordBound, TextServer.Direction.Auto, TextServer.Orientation.Horizontal, 0f);
		}
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static List<MethodInfo> GetGodotMethodList()
	{
		return new List<MethodInfo>(2)
		{
			new MethodInfo(MethodName.Update, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Vector3, "elricPos", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null),
			new MethodInfo(MethodName._Draw, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null)
		};
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool InvokeGodotClassMethod(in godot_string_name method, NativeVariantPtrArgs args, out godot_variant ret)
	{
		if (method == MethodName.Update && args.Count == 1)
		{
			Update(VariantUtils.ConvertTo<Vector3>(in args[0]));
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName._Draw && args.Count == 0)
		{
			_Draw();
			ret = default(godot_variant);
			return true;
		}
		return base.InvokeGodotClassMethod(in method, args, out ret);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool HasGodotClassMethod(in godot_string_name method)
	{
		if (method == MethodName.Update)
		{
			return true;
		}
		if (method == MethodName._Draw)
		{
			return true;
		}
		return base.HasGodotClassMethod(in method);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool SetGodotClassPropertyValue(in godot_string_name name, in godot_variant value)
	{
		if (name == PropertyName.Phase)
		{
			Phase = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		if (name == PropertyName._choke)
		{
			_choke = VariantUtils.ConvertTo<int>(in value);
			return true;
		}
		return base.SetGodotClassPropertyValue(in name, in value);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool GetGodotClassPropertyValue(in godot_string_name name, out godot_variant value)
	{
		if (name == PropertyName.AtChoke)
		{
			bool from = AtChoke;
			value = VariantUtils.CreateFrom(in from);
			return true;
		}
		if (name == PropertyName.Phase)
		{
			value = VariantUtils.CreateFrom(in Phase);
			return true;
		}
		if (name == PropertyName._choke)
		{
			value = VariantUtils.CreateFrom(in _choke);
			return true;
		}
		return base.GetGodotClassPropertyValue(in name, out value);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static List<PropertyInfo> GetGodotPropertyList()
	{
		return new List<PropertyInfo>
		{
			new PropertyInfo(Variant.Type.Float, PropertyName.Phase, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Int, PropertyName._choke, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Bool, PropertyName.AtChoke, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false)
		};
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void SaveGodotObjectData(GodotSerializationInfo info)
	{
		base.SaveGodotObjectData(info);
		info.AddProperty(PropertyName.Phase, Variant.From(in Phase));
		info.AddProperty(PropertyName._choke, Variant.From(in _choke));
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void RestoreGodotObjectData(GodotSerializationInfo info)
	{
		base.RestoreGodotObjectData(info);
		if (info.TryGetProperty(PropertyName.Phase, out var value))
		{
			Phase = value.As<float>();
		}
		if (info.TryGetProperty(PropertyName._choke, out var value2))
		{
			_choke = value2.As<int>();
		}
	}
}
