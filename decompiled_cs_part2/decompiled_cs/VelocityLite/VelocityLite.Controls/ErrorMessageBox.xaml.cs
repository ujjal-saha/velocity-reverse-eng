using System;
using System.Runtime.InteropServices;
using System.Windows;
using System.Windows.Input;
using System.Windows.Interop;
using System.Windows.Markup;

namespace VelocityLite.Controls;

public partial class ErrorMessageBox : Window, IComponentConnector
{
	internal enum AccentState
	{
		ACCENT_DISABLED,
		ACCENT_ENABLE_GRADIENT,
		ACCENT_ENABLE_TRANSPARENTGRADIENT,
		ACCENT_ENABLE_BLURBEHIND,
		ACCENT_ENABLE_ACRYLICBLURBEHIND,
		ACCENT_ENABLE_HOSTBACKDROP,
		ACCENT_INVALID_STATE
	}

	internal struct AccentPolicy
	{
		public AccentState AccentState;

		public int AccentFlags;

		public int GradientColor;

		public int AnimationId;
	}

	internal enum WindowCompositionAttribute
	{
		WCA_ACCENT_POLICY = 19
	}

	internal struct WindowCompositionAttributeData
	{
		public WindowCompositionAttribute Attribute;

		public nint Data;

		public int SizeOfData;
	}

	private enum DWM_WINDOW_CORNER_PREFERENCE
	{
		DWMWCP_DEFAULT,
		DWMWCP_DONOTROUND,
		DWMWCP_ROUND,
		DWMWCP_ROUNDSMALL
	}

	private enum Monitor_DPI_Type
	{
		MDT_EFFECTIVE_DPI
	}

	private struct POINT
	{
		public int x;

		public int y;
	}

	private struct MINMAXINFO
	{
		public POINT ptReserved;

		public POINT ptMaxSize;

		public POINT ptMaxPosition;

		public POINT ptMinTrackSize;

		public POINT ptMaxTrackSize;
	}

	private struct RECT
	{
		public int left;

		public int top;

		public int right;

		public int bottom;
	}

	private struct MONITORINFO
	{
		public int cbSize;

		public RECT rcMonitor;

		public RECT rcWork;

		public int dwFlags;
	}

	private struct MARGINS
	{
		public int cxLeftWidth;

		public int cxRightWidth;

		public int cyTopHeight;

		public int cyBottomHeight;
	}

	private const int DWMWA_WINDOW_CORNER_PREFERENCE = 33;

	private const int GWL_STYLE = -16;

	private const int WS_SYSMENU = 524288;

	private const int WS_CAPTION = 12582912;

	private const int WS_THICKFRAME = 262144;

	private const int WS_MINIMIZEBOX = 131072;

	private const int DWMWA_NCRENDERING_POLICY = 2;

	private const int DWMNCRP_ENABLED = 2;

	private const int WM_GETMINMAXINFO = 36;

	private const int WM_DPICHANGED = 736;

	private const int MONITOR_DEFAULTTONEAREST = 2;

	private const uint SWP_NOZORDER = 4u;

	private const uint SWP_NOACTIVATE = 16u;

	public string ErrorDetails
	{
		get
		{
			return ErrorCodeTextBox.Text;
		}
		set
		{
			ErrorCodeTextBox.Text = value;
		}
	}

	public ErrorMessageBox()
	{
		InitializeComponent();
	}

	private void CopyButton_Click(object sender, RoutedEventArgs e)
	{
		Clipboard.SetText(ErrorCodeTextBox.Text);
	}

	private void OkButton_Click(object sender, RoutedEventArgs e)
	{
		Close();
	}

	private void ReportButton_Click(object sender, RoutedEventArgs e)
	{
		MessageBox.Show("Report functionality not implemented yet.", "Info", MessageBoxButton.OK, MessageBoxImage.Asterisk);
	}

	private void CloseButton_Click(object sender, RoutedEventArgs e)
	{
		Close();
	}

	private void TitleBar_MouseLeftButtonDown(object sender, MouseButtonEventArgs e)
	{
		if (e.LeftButton == MouseButtonState.Pressed)
		{
			DragMove();
		}
	}

	protected override void OnSourceInitialized(EventArgs e)
	{
		base.OnSourceInitialized(e);
		nint handle = new WindowInteropHelper(this).Handle;
		HwndSource.FromHwnd(handle)?.AddHook(WndProc);
		EnableDwmNonClientRendering(handle);
		int windowLong = GetWindowLong(handle, -16);
		windowLong |= 0x80000;
		windowLong |= 0xC00000;
		windowLong |= 0x20000;
		windowLong |= 0x40000;
		SetWindowLong(handle, -16, windowLong);
	}

	protected override void OnStateChanged(EventArgs e)
	{
		base.OnStateChanged(e);
		if (IsWindows11OrGreater())
		{
			nint handle = new WindowInteropHelper(this).Handle;
			int attrValue = ((WindowState == WindowState.Maximized) ? 1 : 2);
			DwmSetWindowAttribute(handle, 33, ref attrValue, 4);
		}
	}

	private void EnableBlur()
	{
		nint handle = new WindowInteropHelper(this).Handle;
		AccentPolicy structure = new AccentPolicy
		{
			AccentState = AccentState.ACCENT_ENABLE_ACRYLICBLURBEHIND,
			AccentFlags = 2,
			GradientColor = -1861152495
		};
		int num = Marshal.SizeOf(structure);
		nint num2 = Marshal.AllocHGlobal(num);
		Marshal.StructureToPtr(structure, num2, fDeleteOld: false);
		WindowCompositionAttributeData data = new WindowCompositionAttributeData
		{
			Attribute = WindowCompositionAttribute.WCA_ACCENT_POLICY,
			SizeOfData = num,
			Data = num2
		};
		SetWindowCompositionAttribute(handle, ref data);
		Marshal.FreeHGlobal(num2);
	}

	[DllImport("user32.dll")]
	internal static extern int SetWindowCompositionAttribute(nint hwnd, ref WindowCompositionAttributeData data);

	[DllImport("dwmapi.dll")]
	private static extern int DwmSetWindowAttribute(nint hwnd, int attr, ref int attrValue, int attrSize);

	private static bool IsWindows11OrGreater()
	{
		Version version = Environment.OSVersion.Version;
		if (version.Major >= 10)
		{
			return version.Build >= 22000;
		}
		return false;
	}

	private void SetWindowCornerPreference(nint hwnd)
	{
		if (IsWindows11OrGreater())
		{
			int attrValue = 2;
			DwmSetWindowAttribute(hwnd, 33, ref attrValue, 4);
		}
	}

	private nint WndProc(nint hwnd, int msg, nint wParam, nint lParam, ref bool handled)
	{
		switch (msg)
		{
		case 36:
			WmGetMinMaxInfo(hwnd, lParam);
			handled = true;
			break;
		case 736:
		{
			RECT rECT = Marshal.PtrToStructure<RECT>(lParam);
			SetWindowPos(hwnd, IntPtr.Zero, rECT.left, rECT.top, rECT.right - rECT.left, rECT.bottom - rECT.top, 20u);
			handled = true;
			break;
		}
		}
		return IntPtr.Zero;
	}

	private void WmGetMinMaxInfo(nint hwnd, nint lParam)
	{
		MINMAXINFO structure = Marshal.PtrToStructure<MINMAXINFO>(lParam);
		nint num = MonitorFromWindow(hwnd, 2);
		if (num != IntPtr.Zero)
		{
			MONITORINFO lpmi = new MONITORINFO
			{
				cbSize = Marshal.SizeOf(typeof(MONITORINFO))
			};
			GetMonitorInfo(num, ref lpmi);
			RECT rcWork = lpmi.rcWork;
			uint dpiX = 96u;
			uint dpiY = 96u;
			GetDpiForMonitor(num, Monitor_DPI_Type.MDT_EFFECTIVE_DPI, out dpiX, out dpiY);
			double num2 = (double)dpiX / 96.0;
			double num3 = (double)dpiY / 96.0;
			_ = SystemParameters.WindowNonClientFrameThickness.Left;
			int num4 = (int)(SystemParameters.WindowNonClientFrameThickness.Top * num3);
			structure.ptMaxPosition.x = rcWork.left;
			structure.ptMaxPosition.y = rcWork.top;
			structure.ptMaxSize.x = rcWork.right - rcWork.left;
			structure.ptMaxSize.y = rcWork.bottom - rcWork.top - num4 + 25;
		}
		Marshal.StructureToPtr(structure, lParam, fDeleteOld: true);
	}

	[DllImport("user32.dll")]
	private static extern int GetWindowLong(nint hWnd, int nIndex);

	[DllImport("user32.dll")]
	private static extern int SetWindowLong(nint hWnd, int nIndex, int dwNewLong);

	[DllImport("user32.dll")]
	private static extern bool SetWindowPos(nint hWnd, nint hWndInsertAfter, int X, int Y, int cx, int cy, uint uFlags);

	[DllImport("user32.dll")]
	private static extern nint MonitorFromWindow(nint hwnd, int dwFlags);

	[DllImport("user32.dll")]
	private static extern bool GetMonitorInfo(nint hMonitor, ref MONITORINFO lpmi);

	[DllImport("shcore.dll")]
	private static extern int GetDpiForMonitor(nint hmonitor, Monitor_DPI_Type dpiType, out uint dpiX, out uint dpiY);

	[DllImport("dwmapi.dll")]
	private static extern int DwmExtendFrameIntoClientArea(nint hwnd, ref MARGINS pMarInset);

	private void EnableDwmNonClientRendering(nint hwnd)
	{
		int attrValue = 2;
		DwmSetWindowAttribute(hwnd, 2, ref attrValue, 4);
	}
}
