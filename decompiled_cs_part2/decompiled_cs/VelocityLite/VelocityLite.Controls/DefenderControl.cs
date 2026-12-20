using System;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Text.Json;
using System.Threading.Tasks;
using System.Windows;
using System.Windows.Controls;

namespace VelocityLite.Controls;

internal static class DefenderControl
{
	private class DefenderStatus
	{
		public bool? AMServiceEnabled { get; set; }

		public bool? AntispywareEnabled { get; set; }

		public bool? RealTimeProtectionEnabled { get; set; }

		public bool? NISEnabled { get; set; }

		public string[]? ExclusionPath { get; set; }
	}

	private static readonly string TargetFolder = AppDomain.CurrentDomain.BaseDirectory;

	public static async Task CheckAndWarnAsync()
	{
		DefenderStatus defenderStatus = await GetDefenderStatusExternalAsync();
		if (defenderStatus != null && defenderStatus.RealTimeProtectionEnabled == true && !IsFolderExcluded(defenderStatus, TargetFolder))
		{
			ShowWarning();
		}
	}

	private static async Task<DefenderStatus?> GetDefenderStatusExternalAsync()
	{
		return await Task.Run(() =>
		{
			using Process process = Process.Start(new ProcessStartInfo
			{
				FileName = "powershell.exe",
				Arguments = "-NoProfile -NonInteractive -WindowStyle Hidden -Command \"Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass -Force; Import-Module ConfigDefender; $status = Get-MpComputerStatus; $prefs = Get-MpPreference; [PSCustomObject]@{ AMServiceEnabled = $status.AMServiceEnabled; AntispywareEnabled = $status.AntispywareEnabled; RealTimeProtectionEnabled = $status.RealTimeProtectionEnabled; NISEnabled = $status.NISEnabled; ExclusionPath = $prefs.ExclusionPath } | ConvertTo-Json -Depth 3\"",
				RedirectStandardOutput = true,
				RedirectStandardError = true,
				UseShellExecute = false,
				CreateNoWindow = true
			});
			if (process == null)
			{
				return (DefenderStatus)null;
			}
			string text = process.StandardOutput.ReadToEnd();
			process.WaitForExit();
			if (string.IsNullOrWhiteSpace(text))
			{
				return (DefenderStatus)null;
			}
			return JsonSerializer.Deserialize<DefenderStatus>(text);
		});
	}

	private static void ShowWarning()
	{
		Grid parentGrid = Application.Current.Windows.OfType<MainWindow>().FirstOrDefault()?.MessageBoxSpawnParent;
		if (parentGrid == null)
		{
			MessageBox.Show("Due to Velocity behavior that may resemble malware patterns, your antivirus may flag or block it.\n\nIt is recommended to add an exclusion for the Velocity folder or temporarily disable antivirus protection while using it.", "Antivirus Warning", MessageBoxButton.OK, MessageBoxImage.Exclamation);
			return;
		}
		MessageBoxStandard dialog = new MessageBoxStandard();
		parentGrid.Children.Add(dialog);
		parentGrid.UpdateLayout();
		Panel.SetZIndex(dialog, 999);
		dialog.ShowDialogAsync("Antivirus Warning", "Due to Velocity behavior that may resemble malware patterns, your antivirus may flag or block it.\n\nIt is recommended to add an exclusion for the Velocity folder or temporarily disable antivirus protection while using it.", "Ok", null, "Resource/Msg/BoxType_AntiVirus.png").ContinueWith((Task<DialogResult> _) =>
		{
			if (parentGrid.Children.Contains(dialog))
			{
				parentGrid.Children.Remove(dialog);
			}
		}, TaskScheduler.FromCurrentSynchronizationContext());
	}

	private static bool IsFolderExcluded(DefenderStatus status, string folderPath)
	{
		if (status.ExclusionPath == null || status.ExclusionPath.Length == 0)
		{
			return false;
		}
		string normalizedTarget = Path.GetFullPath(folderPath).TrimEnd(Path.DirectorySeparatorChar).ToUpperInvariant();
		return status.ExclusionPath.Any((string excluded) =>
		{
			if (string.IsNullOrWhiteSpace(excluded))
			{
				return false;
			}
			string value = Path.GetFullPath(excluded).TrimEnd(Path.DirectorySeparatorChar).ToUpperInvariant();
			return normalizedTarget.StartsWith(value);
		});
	}
}
