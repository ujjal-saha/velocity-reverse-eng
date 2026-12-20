using System.Collections;
using System.Collections.Generic;

namespace VelocityLite;

public class CategoryComparer : IComparer
{
	private static readonly Dictionary<string, int> OrderMap = new Dictionary<string, int>
	{
		["FAVOURITES"] = 1,
		["SCRIPTBLOX (CLOUD)"] = 2,
		["COMMUNITY"] = 3,
		["FILES"] = 5
	};

	public int Compare(object? x, object? y)
	{
		string text = x as string;
		string text2 = y as string;
		if (text == null && text2 == null)
		{
			return 0;
		}
		if (text == null)
		{
			return -1;
		}
		if (text2 == null)
		{
			return 1;
		}
		int num = (OrderMap.TryGetValue(text, out var value) ? value : 4);
		int value2 = (OrderMap.TryGetValue(text2, out var value3) ? value3 : 4);
		return num.CompareTo(value2);
	}
}
