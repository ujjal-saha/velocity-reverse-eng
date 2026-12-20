using System;
using System.Windows;
using System.Windows.Threading;
using VelocityLite.Controls;

namespace VelocityLite;

public partial class App : Application
{
	public static NotificationOverlayWindow? Overlay { get; private set; }

	protected override void OnStartup(StartupEventArgs e)
	{
		//IL_000f: Unknown result type (might be due to invalid IL or missing references)
		//IL_0019: Expected Obj, but got Unknown
		base.OnStartup(e);
		DispatcherUnhandledException += App_DispatcherUnhandledException;
		AppDomain.CurrentDomain.UnhandledException += CurrentDomain_UnhandledException;
		Overlay = new NotificationOverlayWindow();
		Overlay.Show();
	}

	private void App_DispatcherUnhandledException(object sender, DispatcherUnhandledExceptionEventArgs e)
	{
		ShowErrorDialog(e.Exception);
		e.Handled = true;
	}

	private void CurrentDomain_UnhandledException(object sender, UnhandledExceptionEventArgs e)
	{
		object exceptionObject = e.ExceptionObject;
		Exception ex = exceptionObject as Exception;
		if (ex != null)
		{
			((DispatcherObject)Application.Current).Dispatcher.Invoke((Action)(() =>
			{
				ShowErrorDialog(ex);
			}));
		}
	}

	private void ShowErrorDialog(Exception ex)
	{
		ErrorMessageBox errorMessageBox = new ErrorMessageBox();
		errorMessageBox.Owner = Application.Current.MainWindow;
		errorMessageBox.ErrorDetails = ex.ToString();
		errorMessageBox.ShowDialog();
	}
}
