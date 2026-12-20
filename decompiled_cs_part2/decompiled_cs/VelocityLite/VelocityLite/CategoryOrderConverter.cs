using System;
using System.Collections.Generic;
using System.Globalization;
using System.Windows.Data;

namespace VelocityLite;

public class CategoryOrderConverter : IValueConverter
{
	private static readonly Dictionary<string, int> OrderMap = new Dictionary<string, int>
	{
		["FAVOURITES"] = 1,
		["COMMUNITY"] = 2,
		["FILES"] = 5
	};

	public object Convert(object value, Type targetType, object parameter, CultureInfo culture)
	{
		if (value is string key)
		{
			if (OrderMap.TryGetValue(key, out var value2))
			{
				return value2;
			}
			return 4;
		}
		return int.MaxValue;
	}

	public object ConvertBack(object value, Type targetType, object parameter, CultureInfo culture)
	{
		throw new NotImplementedException();
	}
}
