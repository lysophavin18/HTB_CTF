using System;
using Godot;

namespace SaltCrown.Art;

public static class MeshFactory
{
	public static ArrayMesh Lathe(Func<float, float> radius, float length, int rings = 12, int segments = 14, bool capBottom = true, bool capTop = true)
	{
		SurfaceTool surfaceTool = new SurfaceTool();
		surfaceTool.Begin(Mesh.PrimitiveType.Triangles);
		for (int i = 0; i <= rings; i++)
		{
			float num = (float)i / (float)rings;
			float y = num * length;
			float num2 = Mathf.Max(radius(num), 0.0001f);
			for (int j = 0; j <= segments; j++)
			{
				float num3 = (float)j / (float)segments;
				float s = num3 * ((float)Math.PI * 2f);
				surfaceTool.SetUV(new Vector2(num3, num));
				surfaceTool.AddVertex(new Vector3(Mathf.Cos(s) * num2, y, Mathf.Sin(s) * num2));
			}
		}
		int num4 = segments + 1;
		for (int k = 0; k < rings; k++)
		{
			for (int l = 0; l < segments; l++)
			{
				int num5 = k * num4 + l;
				int index = num5 + 1;
				int num6 = num5 + num4;
				int index2 = num6 + 1;
				surfaceTool.AddIndex(num5);
				surfaceTool.AddIndex(num6);
				surfaceTool.AddIndex(index);
				surfaceTool.AddIndex(index);
				surfaceTool.AddIndex(num6);
				surfaceTool.AddIndex(index2);
			}
		}
		int num7 = (rings + 1) * num4;
		if (capBottom && radius(0f) > 0.0005f)
		{
			AddCap(surfaceTool, radius(0f), 0f, segments, up: false, num7);
			num7 += segments + 2;
		}
		if (capTop && radius(1f) > 0.0005f)
		{
			AddCap(surfaceTool, radius(1f), length, segments, up: true, num7);
		}
		surfaceTool.GenerateNormals();
		surfaceTool.GenerateTangents();
		return surfaceTool.Commit(null, 0uL);
	}

	private static void AddCap(SurfaceTool st, float rad, float y, int segments, bool up, int center)
	{
		st.SetUV(new Vector2(0.5f, 0.5f));
		st.AddVertex(new Vector3(0f, y, 0f));
		for (int i = 0; i <= segments; i++)
		{
			float s = (float)i / (float)segments * ((float)Math.PI * 2f);
			st.SetUV(new Vector2(0.5f + Mathf.Cos(s) * 0.5f, 0.5f + Mathf.Sin(s) * 0.5f));
			st.AddVertex(new Vector3(Mathf.Cos(s) * rad, y, Mathf.Sin(s) * rad));
		}
		for (int j = 0; j < segments; j++)
		{
			int index = center + 1 + j;
			int index2 = center + 2 + j;
			if (up)
			{
				st.AddIndex(center);
				st.AddIndex(index);
				st.AddIndex(index2);
			}
			else
			{
				st.AddIndex(center);
				st.AddIndex(index2);
				st.AddIndex(index);
			}
		}
	}

	public static ArrayMesh Limb(float length, float rTop, float rBottom, int rings = 14, int seg = 12)
	{
		float num = Mathf.Min(rTop, rBottom) * 0.9f;
		float cap = Mathf.Clamp(num / Mathf.Max(length, 0.001f), 0.02f, 0.28f);
		return Lathe(delegate(float t)
		{
			float num2 = Mathf.Lerp(rBottom, rTop, Smooth(t));
			float weight = 1f;
			if (t < cap)
			{
				weight = Mathf.Sqrt(Mathf.Max(0f, 1f - Pow2((cap - t) / cap)));
			}
			else if (t > 1f - cap)
			{
				weight = Mathf.Sqrt(Mathf.Max(0f, 1f - Pow2((t - (1f - cap)) / cap)));
			}
			return num2 * Mathf.Lerp(0.55f, 1f, weight);
		}, length, rings, seg, capBottom: false, capTop: false);
	}

	public static SphereMesh Joint(float radius)
	{
		return new SphereMesh
		{
			Radius = radius,
			Height = radius * 2f,
			RadialSegments = 12,
			Rings = 6
		};
	}

	public static ArrayMesh Hood(float length = 0.3f, float radius = 0.135f)
	{
		return Lathe(delegate(float t)
		{
			float num = Mathf.Sin(t * (float)Math.PI * 0.92f + 0.16f);
			return radius * (0.62f + 0.55f * num) * Mathf.Lerp(1.08f, 0.82f, t * t);
		}, length, 16, 16, capBottom: false);
	}

	public static ArrayMesh Cloak(float length = 0.95f, float topWidth = 0.62f, float bottomWidth = 1.15f, float wrap = 0.55f, int cols = 14, int rows = 12)
	{
		SurfaceTool surfaceTool = new SurfaceTool();
		surfaceTool.Begin(Mesh.PrimitiveType.Triangles);
		for (int i = 0; i <= rows; i++)
		{
			float num = (float)i / (float)rows;
			float y = (0f - num) * length;
			float num2 = Mathf.Lerp(topWidth, bottomWidth, Smooth(num));
			for (int j = 0; j <= cols; j++)
			{
				float num3 = (float)j / (float)cols;
				float s = (num3 - 0.5f) * (float)Math.PI * wrap * 2f;
				float num4 = num2 * 0.5f;
				float x = Mathf.Sin(s) * num4;
				float num5 = (0f - Mathf.Cos(s)) * num4 * 0.55f + num4 * 0.35f;
				num5 -= num * num * 0.18f;
				surfaceTool.SetUV(new Vector2(num3, num));
				surfaceTool.AddVertex(new Vector3(x, y, num5));
			}
		}
		int num6 = cols + 1;
		for (int k = 0; k < rows; k++)
		{
			for (int l = 0; l < cols; l++)
			{
				int num7 = k * num6 + l;
				int index = num7 + 1;
				int num8 = num7 + num6;
				int index2 = num8 + 1;
				surfaceTool.AddIndex(num7);
				surfaceTool.AddIndex(num8);
				surfaceTool.AddIndex(index);
				surfaceTool.AddIndex(index);
				surfaceTool.AddIndex(num8);
				surfaceTool.AddIndex(index2);
			}
		}
		surfaceTool.GenerateNormals();
		surfaceTool.GenerateTangents();
		return surfaceTool.Commit(null, 0uL);
	}

	public static ArrayMesh Block(Vector3 size, float taper = 0.06f)
	{
		SurfaceTool surfaceTool = new SurfaceTool();
		surfaceTool.Begin(Mesh.PrimitiveType.Triangles);
		Vector3 vector = size * 0.5f;
		float num = 1f - taper;
		Vector3[] array = new Vector3[8]
		{
			new Vector3(0f - vector.X, 0f - vector.Y, 0f - vector.Z),
			new Vector3(vector.X, 0f - vector.Y, 0f - vector.Z),
			new Vector3(vector.X, 0f - vector.Y, vector.Z),
			new Vector3(0f - vector.X, 0f - vector.Y, vector.Z),
			new Vector3((0f - vector.X) * num, vector.Y, (0f - vector.Z) * num),
			new Vector3(vector.X * num, vector.Y, (0f - vector.Z) * num),
			new Vector3(vector.X * num, vector.Y, vector.Z * num),
			new Vector3((0f - vector.X) * num, vector.Y, vector.Z * num)
		};
		int[][] obj = new int[6][]
		{
			new int[4] { 0, 1, 2, 3 },
			new int[4] { 7, 6, 5, 4 },
			new int[4] { 0, 4, 5, 1 },
			new int[4] { 1, 5, 6, 2 },
			new int[4] { 2, 6, 7, 3 },
			new int[4] { 3, 7, 4, 0 }
		};
		int num2 = 0;
		int[][] array2 = obj;
		foreach (int[] array3 in array2)
		{
			surfaceTool.SetUV(new Vector2(0f, 0f));
			surfaceTool.AddVertex(array[array3[0]]);
			surfaceTool.SetUV(new Vector2(1f, 0f));
			surfaceTool.AddVertex(array[array3[1]]);
			surfaceTool.SetUV(new Vector2(1f, 1f));
			surfaceTool.AddVertex(array[array3[2]]);
			surfaceTool.SetUV(new Vector2(0f, 1f));
			surfaceTool.AddVertex(array[array3[3]]);
			surfaceTool.AddIndex(num2);
			surfaceTool.AddIndex(num2 + 2);
			surfaceTool.AddIndex(num2 + 1);
			surfaceTool.AddIndex(num2);
			surfaceTool.AddIndex(num2 + 3);
			surfaceTool.AddIndex(num2 + 2);
			num2 += 4;
		}
		surfaceTool.GenerateNormals();
		surfaceTool.GenerateTangents();
		return surfaceTool.Commit(null, 0uL);
	}

	private static float Smooth(float t)
	{
		return t * t * (3f - 2f * t);
	}

	private static float Pow2(float x)
	{
		return x * x;
	}
}
