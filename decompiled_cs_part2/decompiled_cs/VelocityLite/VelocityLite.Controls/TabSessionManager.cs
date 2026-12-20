using System;
using System.Collections.Generic;
using System.IO;
using System.Text.Json;
using System.Threading.Tasks;

namespace VelocityLite.Controls;

internal static class TabSessionManager
{
	private static readonly string BaseDir = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData), "Velocity Ui");

	private static readonly string TabsPath = Path.Combine(BaseDir, "Tabs.json");

	public static async Task SaveAsync(IEnumerable<MainWindow.SavedTab> tabs)
	{
		try
		{
			if (!Directory.Exists(BaseDir))
			{
				Directory.CreateDirectory(BaseDir);
			}
			string contents = JsonSerializer.Serialize(tabs, new JsonSerializerOptions
			{
				WriteIndented = true
			});
			await File.WriteAllTextAsync(TabsPath, contents);
		}
		catch
		{
		}
	}

	public static async Task<List<MainWindow.SavedTab>> LoadAsync()
	{
		try
		{
			if (!File.Exists(TabsPath))
			{
				return new List<MainWindow.SavedTab>();
			}
			return JsonSerializer.Deserialize<List<MainWindow.SavedTab>>(await File.ReadAllTextAsync(TabsPath)) ?? new List<MainWindow.SavedTab>();
		}
		catch
		{
			return new List<MainWindow.SavedTab>();
		}
	}

	public static void Delete()
	{
		try
		{
			if (File.Exists(TabsPath))
			{
				File.Delete(TabsPath);
			}
		}
		catch
		{
		}
	}
}
