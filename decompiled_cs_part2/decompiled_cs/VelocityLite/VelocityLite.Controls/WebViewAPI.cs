using System;
using System.Runtime.InteropServices;
using System.Threading.Tasks;
using System.Web;
using System.Windows;
using Microsoft.Web.WebView2.Core;
using Microsoft.Web.WebView2.Wpf;

namespace VelocityLite.Controls;

public class WebViewAPI : WebView2CompositionControl
{
	private string LatestRecievedText;

	private TaskCompletionSource<string> _getTextTcs;

	public string PendingText { get; set; }

	public bool isDOMLoaded { get; set; }

	public event EventHandler EditorReady;

	[DllImport("user32.dll")]
	private static extern nint SendMessage(nint hWnd, uint Msg, nint wParam, nint lParam);

	[DllImport("user32.dll", SetLastError = true)]
	private static extern bool SetWindowPos(nint hWnd, nint hWndInsertAfter, int X, int Y, int cx, int cy, uint uFlags);

	public WebViewAPI(string text = "")
	{
		CoreWebView2InitializationCompleted += WebViewAPI_CoreWebView2InitializationCompleted;
		InitializeAsync();
	}

	private async void InitializeAsync()
	{
		try
		{
			await EnsureCoreWebView2Async(null);
		}
		catch (Exception)
		{
		}
	}

	protected virtual void OnEditorReady()
	{
		if (!string.IsNullOrEmpty(PendingText))
		{
			SetText(PendingText);
		}
		EditorReady?.Invoke(this, EventArgs.Empty);
	}

	private void WebViewAPI_CoreWebView2InitializationCompleted(object sender, CoreWebView2InitializationCompletedEventArgs e)
	{
		if (e.IsSuccess)
		{
			CoreWebView2.DOMContentLoaded += CoreWebView2_DOMContentLoaded;
			CoreWebView2.WebMessageReceived += CoreWebView2_WebMessageReceived;
			CoreWebView2.Settings.AreDefaultContextMenusEnabled = false;
			CoreWebView2.Settings.AreDevToolsEnabled = false;
		}
	}

	private async void CoreWebView2_DOMContentLoaded(object sender, CoreWebView2DOMContentLoadedEventArgs e)
	{
		await Task.Delay(500);
		isDOMLoaded = true;
		OnEditorReady();
	}

	private void CoreWebView2_WebMessageReceived(object sender, CoreWebView2WebMessageReceivedEventArgs e)
	{
		string text = e.TryGetWebMessageAsString();
		if (_getTextTcs != null && !_getTextTcs.Task.IsCompleted)
		{
			_getTextTcs.SetResult(text);
		}
		LatestRecievedText = text;
	}

	public async Task<string> GetText()
	{
		if (!isDOMLoaded)
		{
			return string.Empty;
		}
		_getTextTcs = new TaskCompletionSource<string>();
		await ExecuteScriptAsync("window.chrome.webview.postMessage(editor.getValue());");
		return await _getTextTcs.Task;
	}

	public async Task SetText(string text)
	{
		if (!isDOMLoaded)
		{
			PendingText = text;
			return;
		}
		try
		{
			string text2 = HttpUtility.JavaScriptStringEncode(text);
			string javaScript = "editor.setValue('" + text2 + "');";
			await CoreWebView2.ExecuteScriptAsync(javaScript);
			PendingText = null;
		}
		catch (Exception ex)
		{
			MessageBox.Show("Exception in SetText: " + ex.Message);
		}
	}

	public void AddIntellisense(string label, Types type, string description, string insert)
	{
		if (isDOMLoaded)
		{
			string value = ((type == Types.None) ? "" : type.ToString());
			label = HttpUtility.JavaScriptStringEncode(label);
			description = HttpUtility.JavaScriptStringEncode(description);
			insert = HttpUtility.JavaScriptStringEncode(insert);
			string javaScript = $"AddIntellisense('{label}', '{value}', '{description}', '{insert}');";
			ExecuteScriptAsync(javaScript);
		}
	}

	public void Refresh()
	{
		CoreWebView2?.Reload();
	}

	public async Task EnableMiniMap()
	{
		if (isDOMLoaded)
		{
			await ExecuteScriptAsync("window.EnableMiniMap();");
		}
	}

	public async Task DisableMiniMap()
	{
		if (isDOMLoaded)
		{
			await ExecuteScriptAsync("window.DisableMiniMap();");
		}
	}
}
