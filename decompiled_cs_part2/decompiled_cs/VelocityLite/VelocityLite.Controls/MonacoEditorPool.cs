using System;
using System.Collections.Generic;
using System.Threading.Tasks;
using System.Windows;

namespace VelocityLite.Controls;

public static class MonacoEditorPool
{
	private static readonly Queue<WebViewAPI> _pool = new Queue<WebViewAPI>();

	private static readonly object _lock = new object();

	private const int PreloadCount = 1;

	public static async Task InitializePool()
	{
		for (int i = 0; i < 1; i++)
		{
			await AddNewInstance();
		}
	}

	public static WebViewAPI GetEditor()
	{
		lock (_lock)
		{
			if (_pool.Count > 0)
			{
				return _pool.Dequeue();
			}
		}
		WebViewAPI result = CreateEditorInstance();
		PreloadOneAsync();
		return result;
	}

	public static async Task PreloadOneAsync()
	{
		await AddNewInstance();
	}

	private static async Task AddNewInstance()
	{
		WebViewAPI editor = CreateEditorInstance();
		await WaitUntilEditorReady(editor);
		lock (_lock)
		{
			_pool.Enqueue(editor);
		}
	}

	private static WebViewAPI CreateEditorInstance()
	{
		return new WebViewAPI
		{
			HorizontalAlignment = HorizontalAlignment.Stretch,
			VerticalAlignment = VerticalAlignment.Stretch,
			Source = new Uri("http://localhost:3000/"),
			Visibility = Visibility.Hidden
		};
	}

	public static void ReturnToPool(WebViewAPI editor)
	{
		if (editor == null)
		{
			return;
		}
		lock (_lock)
		{
			_pool.Enqueue(editor);
		}
	}

	private static Task WaitUntilEditorReady(WebViewAPI editor)
	{
		TaskCompletionSource<bool> tcs = new TaskCompletionSource<bool>();
		EventHandler handler = null;
		handler = (object? sender, EventArgs e) =>
		{
			editor.EditorReady -= handler;
			tcs.TrySetResult(result: true);
		};
		editor.EditorReady += handler;
		return tcs.Task;
	}
}
