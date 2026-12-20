using System;
using System.Runtime.InteropServices;
using System.Windows;
using System.Windows.Interop;
using System.Windows.Markup;

namespace VelocityLite.Controls;

public partial class NotificationOverlayWindow : Window, IComponentConnector
{
	public NotificationOverlayWindow()
	{
		InitializeComponent();
		Loaded += (object _, RoutedEventArgs _) =>
		{
			PositionBottomRight();
		};
	}

	private void PositionBottomRight()
	{
		//IL_0000: Unknown result type (might be due to invalid IL or missing references)
		//IL_0005: Unknown result type (might be due to invalid IL or missing references)
		Rect workArea = SystemParameters.WorkArea;
		Left = workArea.Right - Width;
		Top = workArea.Bottom - Height;
	}

	public void ShowToast(NotificationControl toast)
	{
		ToastHost.Children.Add(toast);
	}

	public void RemoveToast(NotificationControl toast)
	{
		ToastHost.Children.Remove(toast);
	}

	protected override void OnSourceInitialized(EventArgs e)
	{
		base.OnSourceInitialized(e);
		nint handle = new WindowInteropHelper(this).Handle;
		int windowLong = GetWindowLong(handle, -20);
		SetWindowLong(handle, -20, windowLong | 0x80);
	}

	[DllImport("user32.dll")]
	private static extern int GetWindowLong(nint hwnd, int index);

	[DllImport("user32.dll")]
	private static extern int SetWindowLong(nint hwnd, int index, int value);
}
