using System;
using System.CodeDom.Compiler;
using System.Collections;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.Diagnostics;
using System.IO;
using System.IO.Compression;
using System.Linq;
using System.Media;
using System.Net.Http;
using System.Net.WebSockets;
using System.Reflection;
using System.Runtime.CompilerServices;
using System.Runtime.InteropServices;
using System.Text;
using System.Text.Json;
using System.Threading;
using System.Threading.Tasks;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Controls.Primitives;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Interop;
using System.Windows.Markup;
using System.Windows.Media;
using System.Windows.Media.Animation;
using System.Windows.Media.Imaging;
using System.Windows.Navigation;
using System.Windows.Threading;
using Microsoft.Win32;
using VelocityAPI;
using VelocityLite.Controls;
using XamlAnimatedGif;

namespace VelocityLite;

public partial class MainWindow : Window, IComponentConnector
{
	public class ClientEntry
	{
		public int Pid { get; set; }

		public bool IsSelected { get; set; }
	}

	public class GlobalAnnouncement
	{
		public string? Title { get; set; } = "";

		public string? Body { get; set; } = "";

		public int Duration { get; set; } = 5;
	}

	public class AppSettings
	{
		public bool AutoInject { get; set; }

		public bool SaveScripts { get; set; } = true;

		public bool UnlockFPS { get; set; }

		public bool TopMost { get; set; }

		public bool SaveWindowSize { get; set; }

		public bool IsNew { get; set; } = true;

		public string HideVelocityMode { get; set; } = "Never";

		public bool SaveOutputLocally { get; set; }

		public bool ExtendedLogging { get; set; }

		public bool StartMinimized { get; set; }

		public bool EnableGifSupport { get; set; }

		public bool FetchRobloxVersionAuto { get; set; }

		public bool AutomaticSelection { get; set; } = true;

		public string AccentColor { get; set; } = "#2D7DFF";

		public bool AutoMaticBackUps { get; set; } = true;

		public bool EnableBackground { get; set; }

		public string BgImgUrl { get; set; } = "";

		public double WindowWidth { get; set; } = 920.0;

		public double WindowHeight { get; set; } = 620.0;

		public bool PreserveUiElementSize { get; set; }

		public double SavedExplorerWidth { get; set; } = 310.0;

		public double SavedTerminalHeight { get; set; } = 170.0;

		public double BackgroundImageTransparency { get; set; } = 0.3;
	}

	public static class SettingsManager
	{
		private static readonly string ConfigPath = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData), "Velocity Ui", "config.json");

		public static AppSettings Load()
		{
			try
			{
				if (!File.Exists(ConfigPath))
				{
					return new AppSettings();
				}
				return JsonSerializer.Deserialize<AppSettings>(File.ReadAllText(ConfigPath)) ?? new AppSettings();
			}
			catch
			{
				return new AppSettings();
			}
		}

		public static void Save(AppSettings settings)
		{
			try
			{
				string directoryName = Path.GetDirectoryName(ConfigPath);
				if (!string.IsNullOrEmpty(directoryName) && !Directory.Exists(directoryName))
				{
					Directory.CreateDirectory(directoryName);
				}
				string contents = JsonSerializer.Serialize(settings, new JsonSerializerOptions
				{
					WriteIndented = true
				});
				File.WriteAllText(ConfigPath, contents);
			}
			catch
			{
			}
		}
	}

	private class StatusJson
	{
		public string? currentVelocityVersion { get; set; }

		public string? changeLog { get; set; }
	}

	public class SettingItem
	{
		public string Name { get; set; }

		public string Icon { get; set; }

		public string Category { get; set; }

		public SettingItem(string name, string category, string icon)
		{
			Name = name;
			Category = category;
			Icon = icon;
		}
	}

	public class FileItem : INotifyPropertyChanged
	{
		private bool _isLoading;

		public string? Name { get; set; }

		public string? Icon { get; set; }

		public bool IsFavourite { get; set; }

		public string? Category { get; set; }

		public string? ScriptSource { get; set; }

		public string? FullPath { get; set; }

		public bool IsLoading
		{
			get
			{
				return _isLoading;
			}
			set
			{
				if (_isLoading != value)
				{
					_isLoading = value;
					OnPropertyChanged("IsLoading");
				}
			}
		}

		public event PropertyChangedEventHandler? PropertyChanged;

		protected void OnPropertyChanged(string propertyName)
		{
			PropertyChanged?.Invoke(this, new PropertyChangedEventArgs(propertyName));
		}
	}

	public class SavedTab
	{
		public string? Title { get; set; } = "";

		public string? IconPath { get; set; } = "";

		public string? Content { get; set; } = "";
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

	public class NativeScrollInterceptor
	{
		private readonly ScrollViewer _scrollViewer;

		private double _targetOffset;

		private const int WM_MOUSEWHEEL = 522;

		public NativeScrollInterceptor(ScrollViewer scrollViewer, Window window)
		{
			_scrollViewer = scrollViewer;
			_targetOffset = scrollViewer.VerticalOffset;
			HwndSource.FromHwnd(new WindowInteropHelper(window).EnsureHandle()).AddHook(WndProc);
			CompositionTarget.Rendering += OnRender;
		}

		private nint WndProc(nint hwnd, int msg, nint wParam, nint lParam, ref bool handled)
		{
			if (msg == 522)
			{
				int num = (short)((((IntPtr)wParam).ToInt64() >> 16) & 0xFFFF);
				_targetOffset -= num;
				_targetOffset = Math.Max(0.0, Math.Min(_scrollViewer.ScrollableHeight, _targetOffset));
				handled = true;
			}
			return IntPtr.Zero;
		}

		private void OnRender(object? sender, EventArgs e)
		{
			double verticalOffset = _scrollViewer.VerticalOffset;
			double num = 0.2;
			double num2 = verticalOffset + (_targetOffset - verticalOffset) * num;
			if (Math.Abs(num2 - verticalOffset) > 0.1)
			{
				_scrollViewer.ScrollToVerticalOffset(num2);
			}
		}
	}

	public struct CHOOSECOLOR
	{
		public int lStructSize;

		public nint hwndOwner;

		public nint hInstance;

		public int rgbResult;

		public nint lpCustColors;

		public int Flags;

		public nint lCustData;

		public nint lpfnHook;

		public nint lpTemplateName;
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

	private int TabCounter;

	private VelAPI velocityApi = new VelAPI();

	private bool _isRefreshing;

	private ListCollectionView? _explorerView;

	private AppSettings _appSettings;

	private bool _isInitializing;

	private TabItem? _tabToRename;

	private CancellationTokenSource? _autoInjectCts;

	private readonly Dictionary<int, ClientEntry> _clientEntries = new Dictionary<int, ClientEntry>();

	private bool _isAutoInjectRunning;

	private Border? _currentVisiblePage;

	private MemoryStream? _gifStream;

	private readonly HashSet<TabItem> _openedTabs = new HashSet<TabItem>();

	private DispatcherTimer? _versionCheckTimer;

	private ClientWebSocket _webSocket = new ClientWebSocket();

	private string localVersion = "0.0.0";

	private string apiVersion = "0.0.0";

	private DispatcherTimer _clientScanTimer;

	private SettingItem? _previousSelectedItem;

	private Border? _selectedButton;

	private string? _logFilePath;

	private readonly SolidColorBrush _titlebarBgBrush = new SolidColorBrush(Color.FromRgb(8, 8, 8));

	private readonly SolidColorBrush _titlebarBorderBrush = new SolidColorBrush(Color.FromRgb(25, 25, 25));

	private SolidColorBrush? _accentBrush;

	private readonly Color DefaultAccentColor = (Color)ColorConverter.ConvertFromString("#2D7DFF");

	private bool isInjecting;

	private const int DWMWA_WINDOW_CORNER_PREFERENCE = 33;

	private const int GWL_STYLE = -16;

	private const int WS_SYSMENU = 524288;

	private const int WS_CAPTION = 12582912;

	private const int CS_DROPSHADOW = 131072;

	private const int GCL_STYLE = -26;

	private const int WS_THICKFRAME = 262144;

	private const int WS_MINIMIZEBOX = 131072;

	private const int WS_MAXIMIZEBOX = 65536;

	private const int DWMWA_NCRENDERING_POLICY = 2;

	private const int DWMNCRP_ENABLED = 2;

	private const int WM_GETMINMAXINFO = 36;

	private const int WM_DPICHANGED = 736;

	private const int MONITOR_DEFAULTTONEAREST = 2;

	private const uint SWP_NOZORDER = 4u;

	private const uint SWP_NOACTIVATE = 16u;

	private const uint WDA_NONE = 0u;

	private const uint WDA_EXCLUDEFROMCAPTURE = 17u;

	public MainWindow()
	{
		//IL_0114: Unknown result type (might be due to invalid IL or missing references)
		//IL_0119: Unknown result type (might be due to invalid IL or missing references)
		//IL_012b: Expected Obj, but got Unknown
		InitializeComponent();
		Titlebar.Background = _titlebarBgBrush;
		Titlebar.BorderBrush = _titlebarBorderBrush;
		SplashScreen.Visibility = Visibility.Visible;
		SetTimeBasedSplash();
		Loaded += MainWindow_Loaded;
		Closing += MainWindow_Closing;
		Activated += Window_Activated;
		Deactivated += Window_Deactivated;
		_appSettings = SettingsManager.Load();
		_clientScanTimer = new DispatcherTimer
		{
			Interval = TimeSpan.FromSeconds(1L)
		};
		_clientScanTimer.Tick += ClientScanTimer_Tick;
	}

	private void StartVersionCheckTimer()
	{
		//IL_0001: Unknown result type (might be due to invalid IL or missing references)
		//IL_000b: Expected Obj, but got Unknown
		_versionCheckTimer = new DispatcherTimer();
		_versionCheckTimer.Interval = TimeSpan.FromSeconds(60L);
		_versionCheckTimer.Tick += async (object? s, EventArgs e) =>
		{
			await CheckVersionAsync();
		};
		_versionCheckTimer.Start();
	}

	private async Task CheckVersionAsync()
	{
		ReadLocalVersion();
		try
		{
			using HttpClient httpClient = new HttpClient();
			string json = await httpClient.GetStringAsync("https://realvelocity.xyz/status.json");
			JsonSerializerOptions options = new JsonSerializerOptions
			{
				PropertyNameCaseInsensitive = true
			};
			StatusJson statusJson = JsonSerializer.Deserialize<StatusJson>(json, options);
			if (statusJson != null && statusJson.currentVelocityVersion != null)
			{
				apiVersion = statusJson.currentVelocityVersion.Trim();
				CompareAndUpdateStatus();
			}
			else
			{
				SetStatusUnknown("Could not read remote version");
			}
		}
		catch (Exception ex)
		{
			SetStatusUnknown("Error fetching version: " + ex.Message);
		}
	}

	private void ReadLocalVersion()
	{
		try
		{
			string path = Path.Combine(Directory.GetCurrentDirectory(), "bin", "current_version.txt");
			if (File.Exists(path))
			{
				localVersion = File.ReadAllText(path).Trim();
			}
			else
			{
				localVersion = "0.0.0";
			}
		}
		catch
		{
			localVersion = "0.0.0";
		}
	}

	private void CompareAndUpdateStatus()
	{
		bool parsedLocal = Version.TryParse(localVersion, out Version localVer);
		bool parsedApi = Version.TryParse(apiVersion, out Version apiVer);
		((DispatcherObject)this).Dispatcher.Invoke((Action)(() =>
		{
			if (UpToDateStatus != null && VelVersionLocal != null)
			{
				if ((parsedLocal & parsedApi) && localVer >= apiVer)
				{
					UpToDateStatus.Text = "You are up to date!";
					UpToDateStatus.Foreground = Brushes.White;
					if (!string.Equals(VelVersionLocal.Text.Trim(), localVersion, StringComparison.Ordinal))
					{
						VelVersionLocal.Text = localVersion;
					}
				}
				else if (parsedLocal & parsedApi)
				{
					UpToDateStatus.Text = "You are not up to date! Restart Velocity to update";
					UpToDateStatus.Foreground = Brushes.OrangeRed;
				}
				else
				{
					bool flag = string.Equals(localVersion, apiVersion, StringComparison.OrdinalIgnoreCase);
					UpToDateStatus.Text = (flag ? "You are up to date!" : "You are not up to date! Restart Velocity to update");
					UpToDateStatus.Foreground = (flag ? Brushes.LimeGreen : Brushes.OrangeRed);
					if (flag && !string.Equals(VelVersionLocal.Text.Trim(), localVersion, StringComparison.Ordinal))
					{
						VelVersionLocal.Text = localVersion;
					}
				}
			}
		}));
	}

	private void SetStatusUnknown(string message)
	{
		((DispatcherObject)this).Dispatcher.Invoke((Action)(() =>
		{
			UpToDateStatus.Text = message;
			UpToDateStatus.Foreground = Brushes.Gray;
		}));
	}

	private void ClientScanTimer_Tick(object? sender, EventArgs e)
	{
		Process[] processesByName = Process.GetProcessesByName("RobloxPlayerBeta");
		foreach (int pid in _clientEntries.Keys.ToList())
		{
			if (!processesByName.Any((Process p) => p.Id == pid))
			{
				_clientEntries.Remove(pid);
				RemoveClientControl(pid);
			}
		}
		Process[] array = processesByName;
		foreach (Process process in array)
		{
			if (!_clientEntries.ContainsKey(process.Id))
			{
				ClientEntry clientEntry = new ClientEntry
				{
					Pid = process.Id
				};
				_clientEntries[process.Id] = clientEntry;
				AddClientControl(clientEntry);
			}
		}
	}

	private List<int> GetTargetPids()
	{
		if (_appSettings.AutomaticSelection)
		{
			return (from p in Process.GetProcessesByName("RobloxPlayerBeta")
				where !p.HasExited
				select p.Id).ToList();
		}
		return (from e in _clientEntries.Values
			where e.IsSelected
			select e.Pid).ToList();
	}

	private void AddClientControl(ClientEntry entry)
	{
		if (ClientPickerPanel != null && entry != null)
		{
			Border border = new Border
			{
				BorderBrush = (Brush)(new BrushConverter().ConvertFrom("#191919") ?? Brushes.Gray),
				BorderThickness = new Thickness(0.0, 0.0, 0.0, 1.3),
				Margin = new Thickness(10.0, 0.0, 10.0, 10.0),
				Padding = new Thickness(10.0),
				VerticalAlignment = VerticalAlignment.Center,
				Tag = entry.Pid
			};
			Grid grid = new Grid
			{
				VerticalAlignment = VerticalAlignment.Center
			};
			grid.ColumnDefinitions.Add(new ColumnDefinition
			{
				Width = GridLength.Auto
			});
			grid.ColumnDefinitions.Add(new ColumnDefinition
			{
				Width = new GridLength(1.0, GridUnitType.Star)
			});
			grid.ColumnDefinitions.Add(new ColumnDefinition
			{
				Width = GridLength.Auto
			});
			Image image = new Image
			{
				Source = new BitmapImage(new Uri("pack://application:,,,/Resource/Client/BloxRoblox.png")),
				Width = 32.0,
				Height = 32.0,
				Margin = new Thickness(0.0, 0.0, 16.0, 10.0),
				VerticalAlignment = VerticalAlignment.Center
			};
			RenderOptions.SetBitmapScalingMode((DependencyObject)(object)image, BitmapScalingMode.HighQuality);
			Grid.SetColumn(image, 0);
			StackPanel stackPanel = new StackPanel
			{
				Orientation = Orientation.Vertical,
				VerticalAlignment = VerticalAlignment.Center
			};
			FontFamily fontFamily = (TryFindResource("Inter") as FontFamily) ?? new FontFamily("Segoe UI");
			TextBlock element = new TextBlock
			{
				Text = $"RobloxPlayerBeta_{entry.Pid}",
				Foreground = Brushes.White,
				FontFamily = fontFamily,
				FontWeight = FontWeights.SemiBold,
				FontSize = 16.0,
				Margin = new Thickness(0.0, 0.0, 0.0, 4.0)
			};
			bool flag = velocityApi?.IsAttached(entry.Pid) ?? false;
			TextBlock element2 = new TextBlock
			{
				Text = (flag ? "Attached" : "Not Attached"),
				Foreground = (flag ? Brushes.LightGreen : Brushes.Gray),
				FontFamily = fontFamily,
				FontWeight = FontWeights.Normal,
				FontSize = 14.0,
				Margin = new Thickness(0.0, 0.0, 0.0, 10.0)
			};
			stackPanel.Children.Add(element);
			stackPanel.Children.Add(element2);
			Grid.SetColumn(stackPanel, 1);
			Style style = TryFindResource("ToggleSwitchStyle") as Style;
			CheckBox checkBox = new CheckBox
			{
				VerticalAlignment = VerticalAlignment.Center,
				Style = style,
				IsChecked = entry.IsSelected,
				Margin = new Thickness(20.0, 0.0, 0.0, 10.0)
			};
			checkBox.Checked += (object _, RoutedEventArgs _) =>
			{
				entry.IsSelected = true;
			};
			checkBox.Unchecked += (object _, RoutedEventArgs _) =>
			{
				entry.IsSelected = false;
			};
			Grid.SetColumn(checkBox, 2);
			grid.Children.Add(image);
			grid.Children.Add(stackPanel);
			grid.Children.Add(checkBox);
			border.Child = grid;
			ClientPickerPanel.Children.Add(border);
		}
	}

	private void RemoveClientControl(int pid)
	{
		if (ClientPickerPanel != null)
		{
			Border border = ClientPickerPanel.Children.OfType<Border>().FirstOrDefault((Border b) => (int?)b.Tag == pid);
			if (border != null)
			{
				ClientPickerPanel.Children.Remove(border);
			}
		}
	}

	private void HandleSocketMessage(string base64)
	{
		try
		{
			byte[] bytes = Convert.FromBase64String(base64);
			string json = Encoding.UTF8.GetString(bytes);
			JsonSerializerOptions options = new JsonSerializerOptions
			{
				PropertyNameCaseInsensitive = true
			};
			GlobalAnnouncement annc = JsonSerializer.Deserialize<GlobalAnnouncement>(json, options);
			if (annc != null)
			{
				((DispatcherObject)Application.Current).Dispatcher.Invoke((Action)(() =>
				{
					ShowToastAnnouncement(annc);
				}));
			}
		}
		catch
		{
		}
	}

	private async Task ShowToastAnnouncement(GlobalAnnouncement annc)
	{
		try
		{
			NotificationControl toast = new NotificationControl
			{
				Margin = new Thickness(0.0, 0.0, 0.0, 10.0),
				IsHitTestVisible = true
			};
			new SoundPlayer("C:\\Windows\\Media\\Windows Notify System Generic.wav").Play();
			toast.MouseLeftButtonUp += (object _, MouseButtonEventArgs _) =>
			{
			};
			if (App.Overlay != null)
			{
				App.Overlay.ShowToast(toast);
				string title = annc.Title ?? "Notification";
				string description = annc.Body ?? "";
				await toast.ShowAsync(title, description, "Resource/Vel/Vel_meteor-HQ.png", annc.Duration);
				App.Overlay.RemoveToast(toast);
			}
		}
		catch
		{
		}
	}

	private async Task ListenForAnnouncementsAsync()
	{
		while (true)
		{
			try
			{
				await _webSocket.ConnectAsync(new Uri("wss://realvelocity.xyz/socket/global_announcement"), CancellationToken.None);
				byte[] buffer = new byte[4096];
				while (_webSocket.State == WebSocketState.Open)
				{
					WebSocketReceiveResult webSocketReceiveResult = await _webSocket.ReceiveAsync(new ArraySegment<byte>(buffer), CancellationToken.None);
					if (webSocketReceiveResult.MessageType == WebSocketMessageType.Close)
					{
						await _webSocket.CloseAsync(WebSocketCloseStatus.NormalClosure, "Closed by client", CancellationToken.None);
						break;
					}
					if (webSocketReceiveResult.MessageType == WebSocketMessageType.Text)
					{
						string @base = Encoding.UTF8.GetString(buffer, 0, webSocketReceiveResult.Count);
						HandleSocketMessage(@base);
					}
				}
			}
			catch
			{
			}
			await Task.Delay(2000);
			_webSocket = new ClientWebSocket();
		}
	}

	private async Task LoadBackgroundImageAsync(string imageUrl)
	{
		if (!_appSettings.EnableBackground)
		{
			CleanupBackground();
			return;
		}
		if (string.IsNullOrWhiteSpace(imageUrl))
		{
			FadeOutBackground();
			CleanupBackground();
			return;
		}
		try
		{
			using HttpClient client = new HttpClient();
			HttpResponseMessage httpResponseMessage = await client.GetAsync(imageUrl);
			httpResponseMessage.EnsureSuccessStatusCode();
			byte[] buffer = await httpResponseMessage.Content.ReadAsByteArrayAsync();
			_gifStream?.Dispose();
			_gifStream = null;
			AnimationBehavior.SetSourceStream((DependencyObject)(object)BackgroundImage, null);
			BackgroundImage.Source = null;
			if (_appSettings.EnableGifSupport)
			{
				_gifStream = new MemoryStream(buffer);
				_gifStream.Position = 0L;
				AnimationBehavior.SetSourceStream((DependencyObject)(object)BackgroundImage, _gifStream);
			}
			else
			{
				using MemoryStream streamSource = new MemoryStream(buffer);
				BitmapImage bitmapImage = new BitmapImage();
				bitmapImage.BeginInit();
				bitmapImage.CacheOption = BitmapCacheOption.OnLoad;
				bitmapImage.StreamSource = streamSource;
				bitmapImage.EndInit();
				((Freezable)bitmapImage).Freeze();
				BackgroundImage.Source = bitmapImage;
			}
			BackgroundImage.Visibility = Visibility.Visible;
			AnimateOpacity(BackgroundImage, ImageTransparencySlider.Value);
			if (ImageTransparencySlider.Value <= 0.01)
			{
				GlobalAnnouncement annc = new GlobalAnnouncement
				{
					Title = "Background Transparency",
					Body = "The background image is loaded with 0 opacity. You might want to increase the transparency slider or disable the background since it can cause performance issues.",
					Duration = 10000
				};
				ShowToastAnnouncement(annc);
			}
		}
		catch
		{
			CleanupBackground();
		}
	}

	private void ResetImageTransparencyButton_Click(object sender, RoutedEventArgs e)
	{
		ImageTransparencySlider.Value = 0.3;
		_appSettings.BackgroundImageTransparency = 0.3;
		SettingsManager.Save(_appSettings);
	}

	private void ImageTransparencySlider_ValueChanged(object sender, RoutedPropertyChangedEventArgs<double> e)
	{
		if (IsLoaded && BackgroundImage != null && _appSettings != null)
		{
			AnimateOpacity(BackgroundImage, e.NewValue);
			_appSettings.BackgroundImageTransparency = e.NewValue;
			SettingsManager.Save(_appSettings);
		}
	}

	private void CleanupBackground()
	{
		BackgroundImage.Visibility = Visibility.Collapsed;
		BackgroundImage.Source = null;
		AnimationBehavior.SetSourceStream((DependencyObject)(object)BackgroundImage, null);
		_gifStream?.Dispose();
		_gifStream = null;
	}

	private void FadeOutBackground()
	{
		DoubleAnimation doubleAnimation = new DoubleAnimation(BackgroundImage.Opacity, 0.0, TimeSpan.FromMilliseconds(300L));
		doubleAnimation.Completed += (object? s, EventArgs e) =>
		{
			BackgroundImage.Visibility = Visibility.Collapsed;
		};
		BackgroundImage.BeginAnimation(UIElement.OpacityProperty, doubleAnimation);
	}

	private async void ToggleEnableBackground_Checked(object sender, RoutedEventArgs e)
	{
		if (!_isInitializing)
		{
			_appSettings.EnableBackground = true;
			SettingsManager.Save(_appSettings);
			BackgroundUrlContainer.Visibility = Visibility.Visible;
			await LoadBackgroundImageAsync(_appSettings.BgImgUrl);
			DoubleAnimation animation = new DoubleAnimation(0.0, 1.0, TimeSpan.FromMilliseconds(150L))
			{
				EasingFunction = new QuadraticEase
				{
					EasingMode = EasingMode.EaseOut
				}
			};
			ThicknessAnimation animation2 = new ThicknessAnimation(new Thickness(10.0, -10.0, 10.0, 0.0), new Thickness(10.0, 10.0, 10.0, 0.0), TimeSpan.FromMilliseconds(150L))
			{
				EasingFunction = new QuadraticEase
				{
					EasingMode = EasingMode.EaseOut
				}
			};
			DoubleAnimation animation3 = new DoubleAnimation(0.0, 41.0, TimeSpan.FromMilliseconds(300L))
			{
				EasingFunction = new QuadraticEase
				{
					EasingMode = EasingMode.EaseInOut
				}
			};
			BackgroundUrlContainer.BeginAnimation(UIElement.OpacityProperty, animation);
			BackgroundUrlContainer.BeginAnimation(FrameworkElement.MarginProperty, animation2);
			BackgroundUrlContainer.BeginAnimation(FrameworkElement.HeightProperty, animation3);
		}
	}

	private void ToggleEnableBackground_Unchecked(object sender, RoutedEventArgs e)
	{
		if (!_isInitializing)
		{
			_appSettings.EnableBackground = false;
			SettingsManager.Save(_appSettings);
			DoubleAnimation animation = new DoubleAnimation(1.0, 0.0, TimeSpan.FromMilliseconds(150L))
			{
				EasingFunction = new QuadraticEase
				{
					EasingMode = EasingMode.EaseIn
				}
			};
			ThicknessAnimation animation2 = new ThicknessAnimation(new Thickness(10.0, 10.0, 10.0, 0.0), new Thickness(10.0, -10.0, 10.0, 0.0), TimeSpan.FromMilliseconds(150L))
			{
				EasingFunction = new QuadraticEase
				{
					EasingMode = EasingMode.EaseIn
				}
			};
			DoubleAnimation doubleAnimation = new DoubleAnimation(41.0, 0.0, TimeSpan.FromMilliseconds(300L))
			{
				EasingFunction = new QuadraticEase
				{
					EasingMode = EasingMode.EaseInOut
				}
			};
			doubleAnimation.Completed += (object? s, EventArgs _) =>
			{
				BackgroundUrlContainer.Visibility = Visibility.Collapsed;
				BackgroundImage.Source = null;
				BackgroundImage.Visibility = Visibility.Collapsed;
			};
			BackgroundUrlContainer.BeginAnimation(UIElement.OpacityProperty, animation);
			BackgroundUrlContainer.BeginAnimation(FrameworkElement.MarginProperty, animation2);
			BackgroundUrlContainer.BeginAnimation(FrameworkElement.HeightProperty, doubleAnimation);
		}
	}

	private async void BackgroundUrlTextBox_TextChanged(object sender, TextChangedEventArgs e)
	{
		if (!_isInitializing)
		{
			_appSettings.BgImgUrl = BackgroundUrlTextBox.Text;
			SettingsManager.Save(_appSettings);
			await LoadBackgroundImageAsync(_appSettings.BgImgUrl);
		}
	}

	private void ToggleSaveWindowSize_CheckedChanged(object sender, RoutedEventArgs e)
	{
		if (!_isInitializing)
		{
			_appSettings.SaveWindowSize = ToggleSaveWindowSize.IsChecked == true;
			SettingsManager.Save(_appSettings);
		}
	}

	private async void SetToggleStatesFromSettings()
	{
		if (IsLoaded)
		{
			_isInitializing = true;
			ToggleAutoInject.IsChecked = _appSettings.AutoInject;
			ToggleSaveScripts.IsChecked = _appSettings.SaveScripts;
			ToggleAutoBackups.IsChecked = _appSettings.AutoMaticBackUps;
			ToggleAutoReport.IsChecked = _appSettings.UnlockFPS;
			ToggleTopMost.IsChecked = _appSettings.TopMost;
			SettingsToggleGifSupport.IsChecked = _appSettings.EnableGifSupport;
			ToggleHideVelocity.IsChecked = _appSettings.HideVelocityMode == "Always";
			DiscordRPCToggle.IsChecked = _appSettings.SaveOutputLocally;
			TogleExtLog.IsChecked = _appSettings.ExtendedLogging;
			ToggleStartMinimized.IsChecked = _appSettings.StartMinimized;
			ToggleAutoPick.IsChecked = _appSettings.AutomaticSelection;
			ToggleSaveWindowSize.IsChecked = _appSettings.SaveWindowSize;
			ToggleEnablePreserve.IsChecked = _appSettings.PreserveUiElementSize;
			ToggleEnableBackground.IsChecked = _appSettings.EnableBackground;
			BackgroundUrlTextBox.Text = _appSettings.BgImgUrl ?? "";
			BackgroundUrlContainer.Visibility = ((!_appSettings.EnableBackground) ? Visibility.Collapsed : Visibility.Visible);
			BackgroundUrlContainer.Opacity = (_appSettings.EnableBackground ? 1 : 0);
			ImageTransparencySlider.Value = _appSettings.BackgroundImageTransparency;
			_isInitializing = false;
			await LoadTabsAsync();
		}
	}

	private void ToggleHideVelocity_CheckedChanged(object sender, RoutedEventArgs e)
	{
		if (IsLoaded && !_isInitializing)
		{
			bool valueOrDefault = ToggleHideVelocity.IsChecked == true;
			_appSettings.HideVelocityMode = (valueOrDefault ? "Always" : "Never");
			SettingsManager.Save(_appSettings);
			if (IsLoaded)
			{
				nint handle = new WindowInteropHelper(this).Handle;
				SetExcludeFromCapture(handle, valueOrDefault);
			}
			if (_appSettings.ExtendedLogging)
			{
				WriteToTerminal("Hide Velocity from capture toggled: " + _appSettings.HideVelocityMode);
			}
		}
	}

	private void ToggleAutoPick_Checked(object sender, RoutedEventArgs e)
	{
		_appSettings.AutomaticSelection = true;
		SettingsManager.Save(_appSettings);
		SettingsNotice.Visibility = Visibility.Visible;
		ClientPickerPanel.Visibility = Visibility.Collapsed;
		_clientScanTimer.Stop();
	}

	private async void ToggleGifSupport_CheckedChanged(object sender, RoutedEventArgs e)
	{
		if (IsLoaded && !_isInitializing)
		{
			_appSettings.EnableGifSupport = SettingsToggleGifSupport.IsChecked == true;
			SettingsManager.Save(_appSettings);
			if (_appSettings.ExtendedLogging)
			{
				WriteToTerminal($"GIF support toggled: {_appSettings.EnableGifSupport}");
			}
			if (_appSettings.EnableBackground)
			{
				await LoadBackgroundImageAsync(_appSettings.BgImgUrl);
			}
		}
	}

	private void ToggleAutoPick_Unchecked(object sender, RoutedEventArgs e)
	{
		if (!_isInitializing)
		{
			_appSettings.AutomaticSelection = false;
			SettingsManager.Save(_appSettings);
			SettingsNotice.Visibility = Visibility.Collapsed;
			ClientPickerPanel.Visibility = Visibility.Visible;
			_clientScanTimer.Start();
			ClientScanTimer_Tick(null, EventArgs.Empty);
		}
	}

	private void Toggle_CheckedChanged(object sender, RoutedEventArgs e)
	{
		if (IsLoaded && !_isInitializing)
		{
			_appSettings.AutoInject = ToggleAutoInject.IsChecked == true;
			_appSettings.SaveScripts = ToggleSaveScripts.IsChecked == true;
			_appSettings.UnlockFPS = ToggleAutoReport.IsChecked == true;
			_appSettings.TopMost = ToggleTopMost.IsChecked == true;
			Topmost = _appSettings.TopMost;
			_appSettings.PreserveUiElementSize = ToggleEnablePreserve.IsChecked == true;
			_appSettings.SaveOutputLocally = DiscordRPCToggle.IsChecked == true;
			_appSettings.AutomaticSelection = ToggleAutoPick.IsChecked == true;
			_appSettings.ExtendedLogging = TogleExtLog.IsChecked == true;
			_appSettings.StartMinimized = ToggleStartMinimized.IsChecked == true;
			SettingsManager.Save(_appSettings);
			if (ToggleAutoInject.IsChecked == true)
			{
				StartAutoInjectWatcher();
			}
			else
			{
				StopAutoInjectWatcher();
			}
		}
	}

	private async Task LoadChangelogAsync()
	{
		try
		{
			using HttpClient httpClient = new HttpClient();
			string json = await httpClient.GetStringAsync("https://realvelocity.xyz/status.json");
			JsonSerializerOptions options = new JsonSerializerOptions
			{
				PropertyNameCaseInsensitive = true
			};
			StatusJson statusJson = JsonSerializer.Deserialize<StatusJson>(json, options);
			if (statusJson == null)
			{
				return;
			}
			VersionsContainer.Children.Clear();
			StackPanel stackPanel = CreateVersionBlock("Version " + statusJson.currentVelocityVersion);
			string[] array = (statusJson.changeLog ?? string.Empty).Split(new char[2] { '\n', '\r' }, StringSplitOptions.RemoveEmptyEntries);
			if (stackPanel.Children[1] is StackPanel entriesPanel)
			{
				string[] array2 = array;
				foreach (string text in array2)
				{
					AddChangelogEntry(entriesPanel, text.Trim());
				}
				VersionsContainer.Children.Add(stackPanel);
			}
			LastFetchedTextBlock.Text = $"Last fetched at: {DateTime.Now:yyyy-MM-dd HH:mm:ss}";
		}
		catch (HttpRequestException ex)
		{
			ShowMessageBoxInGridAsync("Changelog Error", "Failed to fetch changelog.\n\n" + ex.Message, "Ok", null, "Resource/Msg/BoxType_Error.png");
		}
	}

	private StackPanel CreateVersionBlock(string versionTitle)
	{
		StackPanel stackPanel = new StackPanel
		{
			Margin = new Thickness(0.0, 20.0, 0.0, 25.0)
		};
		TextBlock element = new TextBlock
		{
			Text = versionTitle,
			FontSize = 20.0,
			Opacity = 0.8,
			Foreground = Brushes.White,
			Margin = new Thickness(10.0, 0.0, 0.0, 10.0)
		};
		StackPanel element2 = new StackPanel
		{
			Margin = new Thickness(15.0, 0.0, 0.0, 0.0)
		};
		stackPanel.Children.Add(element);
		stackPanel.Children.Add(element2);
		return stackPanel;
	}

	private void AddChangelogEntry(StackPanel entriesPanel, string entryText)
	{
		TextBlock element = new TextBlock
		{
			Text = ((entryText.StartsWith("[+]") || entryText.StartsWith("[!]")) ? entryText : ("• " + entryText)),
			FontSize = 14.0,
			TextWrapping = TextWrapping.Wrap,
			Foreground = Brushes.White,
			Margin = new Thickness(0.0, 10.0, 0.0, 0.0),
			FontFamily = new FontFamily("JetBrains Mono")
		};
		entriesPanel.Children.Add(element);
	}

	private async void ReloadExplorer_Click(object sender, RoutedEventArgs e)
	{
		await LoadChangelogAsync();
	}

	private void DiscordButton_Click(object sender, RoutedEventArgs e)
	{
		OpenUrl("https://discord.com/invite/velocityide");
	}

	private void WebsiteButton_Click(object sender, RoutedEventArgs e)
	{
		OpenUrl("https://realvelocity.xyz");
	}

	private void OpenUrl(string url)
	{
		try
		{
			Process.Start(new ProcessStartInfo(url)
			{
				UseShellExecute = true
			});
		}
		catch (Exception ex)
		{
			MessageBox.Show("Failed to open URL: " + ex.Message);
		}
	}

	private async Task SetSplashStatusAsync(string text, int delayMs = 150)
	{
		await ((DispatcherObject)this).Dispatcher.InvokeAsync((Action)(() =>
		{
			StatusBlockSplash.Text = text;
		}));
		if (delayMs > 0)
		{
			await Task.Delay(delayMs);
		}
	}

	private void SetTimeBasedSplash()
	{
		int hour = DateTime.Now.Hour;
		string text;
		if (hour >= 5 && hour < 12)
		{
			text = "Moring.png";
		}
		else if (hour >= 12 && hour < 18)
		{
			text = "Afternoon.png";
		}
		else if (hour >= 18 && hour < 21)
		{
			text = "Evening.png";
		}
		else
		{
			text = ((hour >= 22 && hour < 4) ? "Night.png" : "Night.png");
		}
		SplashImage.Source = new BitmapImage(new Uri("pack://application:,,,/Resource/Splash/" + text, UriKind.Absolute));
	}

	public static void CheckWebView2Dll()
	{
		string path = "WebView2Loader.dll";
		File.Exists(Path.Combine(AppContext.BaseDirectory, path));
	}

	private async void MainWindow_Loaded(object sender, RoutedEventArgs e)
	{
		await DefenderControl.CheckAndWarnAsync();
		CheckWebView2Dll();
		StartVersionCheckTimer();
		velocityApi.StartCommunication();
		if (_appSettings.ExtendedLogging)
		{
			WriteToTerminal("Started API communications");
		}
		SettingsToggleGifSupport.Checked += ToggleGifSupport_CheckedChanged;
		SettingsToggleGifSupport.Unchecked += ToggleGifSupport_CheckedChanged;
		ToggleAutoInject.Checked += Toggle_CheckedChanged;
		ToggleAutoInject.Unchecked += Toggle_CheckedChanged;
		ToggleHideVelocity.Checked += ToggleHideVelocity_CheckedChanged;
		ToggleHideVelocity.Unchecked += ToggleHideVelocity_CheckedChanged;
		ToggleSaveScripts.Checked += Toggle_CheckedChanged;
		ToggleSaveScripts.Unchecked += Toggle_CheckedChanged;
		ToggleAutoReport.Checked += Toggle_CheckedChanged;
		ToggleAutoReport.Unchecked += Toggle_CheckedChanged;
		ToggleTopMost.Checked += Toggle_CheckedChanged;
		ToggleTopMost.Unchecked += Toggle_CheckedChanged;
		ToggleEnablePreserve.Checked += Toggle_CheckedChanged;
		ToggleEnablePreserve.Unchecked += Toggle_CheckedChanged;
		DiscordRPCToggle.Checked += Toggle_CheckedChanged;
		DiscordRPCToggle.Unchecked += Toggle_CheckedChanged;
		TogleExtLog.Checked += Toggle_CheckedChanged;
		TogleExtLog.Unchecked += Toggle_CheckedChanged;
		ToggleEnableBackground.Checked += ToggleEnableBackground_Checked;
		ToggleEnableBackground.Unchecked += ToggleEnableBackground_Unchecked;
		ToggleSaveWindowSize.Checked += ToggleSaveWindowSize_CheckedChanged;
		ToggleSaveWindowSize.Unchecked += ToggleSaveWindowSize_CheckedChanged;
		ToggleAutoPick.Checked += ToggleAutoPick_Checked;
		ToggleAutoPick.Unchecked += ToggleAutoPick_Unchecked;
		await SetSplashStatusAsync("Fetching Version..");
		await CheckVersionAsync();
		await SetSplashStatusAsync("Fetching Changelogs..");
		await LoadChangelogAsync();
		await SetSplashStatusAsync("Preparing Editor..");
		try
		{
			await EnsureMonacoEditorExtracted();
			if (_appSettings.ExtendedLogging)
			{
				WriteToTerminal("Monaco Editor ensured/extracted.");
			}
		}
		catch (Exception ex)
		{
			ShowMessageBoxInGridAsync("Startup Error", "Failed to open link: " + ex.Message, "Ok", null, "Resource/Msg/BoxType_Error.png");
		}
		await SetSplashStatusAsync("Restoring Interface..");
		await SelectItem(HomeButton, BlueBarHome, BlueBarHomeFullyFilled);
		nint handle = new WindowInteropHelper(this).Handle;
		SetExcludeFromCapture(handle, _appSettings.HideVelocityMode == "Always");
		LoadAccentColorOnStartup();
		SetToggleStatesFromSettings();
		if (_appSettings.ExtendedLogging)
		{
			WriteToTerminal("Set toggle states from settings.");
		}
		if (_appSettings.SaveWindowSize && WindowState == WindowState.Normal)
		{
			Width = _appSettings.WindowWidth;
			Height = _appSettings.WindowHeight;
		}
		if (!_appSettings.AutomaticSelection)
		{
			SettingsNotice.Visibility = Visibility.Collapsed;
			ClientPickerPanel.Visibility = Visibility.Visible;
			_clientScanTimer.Start();
			ClientScanTimer_Tick(null, EventArgs.Empty);
		}
		else
		{
			SettingsNotice.Visibility = Visibility.Visible;
			ClientPickerPanel.Visibility = Visibility.Collapsed;
		}
		if (_appSettings.EnableBackground)
		{
			await LoadBackgroundImageAsync(_appSettings.BgImgUrl);
		}
		else
		{
			BackgroundImage.Visibility = Visibility.Collapsed;
		}
		if (_appSettings.PreserveUiElementSize)
		{
			PrimaryHost.ColumnDefinitions[0].Width = new GridLength(_appSettings.SavedExplorerWidth, GridUnitType.Pixel);
			PrimaryHostInside.RowDefinitions[2].Height = new GridLength(_appSettings.SavedTerminalHeight, GridUnitType.Pixel);
		}
		Topmost = _appSettings.TopMost;
		if (_appSettings.SaveOutputLocally)
		{
			string text = Path.Combine(Directory.GetCurrentDirectory(), "Logs");
			Directory.CreateDirectory(text);
			_logFilePath = Path.Combine(text, $"{DateTime.Now:yyyyMMdd_HHmmss}.txt");
		}
		if (_appSettings.StartMinimized)
		{
			WindowState = WindowState.Minimized;
		}
		string folderPath = Path.Combine(Directory.GetCurrentDirectory(), "Scripts");
		LoadFiles(folderPath);
		await LoadSettings();
		GeneralBorder.Visibility = Visibility.Visible;
		TabCtrl.AddTabClicked += (object s, RoutedEventArgs e2) =>
		{
			TabCounter++;
			CreateEditorInstance($"New Tab {TabCounter}", "", "pack://application:,,,/Resource/Exp/Script-File_Alt.png");
		};
		if (_appSettings.AutoInject)
		{
			StartAutoInjectWatcher();
		}
		await Task.Delay(1000);
		if (_appSettings.IsNew)
		{
			WelcomeMessage.Visibility = Visibility.Visible;
			WelcomeBackDrop.Opacity = 0.0;
			WelcomeBorderMessageHost.Opacity = 0.0;
			((Storyboard)FindResource("OpenWelcomeStoryboard")).Begin();
		}
		else
		{
			WelcomeMessage.Visibility = Visibility.Collapsed;
		}
		LoadVersionText();
		AnimateOpacity(TitleRightSideSplashScreen, 0.0);
		await SetSplashStatusAsync("Welcome to Velocity!");
		await AnimatePageOut(SplashScreen, 300);
		ListenForAnnouncementsAsync();
	}

	private async Task KillDecompilerIfRunning()
	{
		Process[] processesByName = Process.GetProcessesByName("Decompiler");
		foreach (Process process in processesByName)
		{
			try
			{
				process.Kill(entireProcessTree: true);
				process.WaitForExit(2000);
			}
			catch (Win32Exception ex) when (ex.NativeErrorCode == 5)
			{
				MessageBox.Show("Velocity can't access Decompiler.exe.\n\n" + ex.Message, "Access Denied", MessageBoxButton.OK, MessageBoxImage.Hand);
				break;
			}
			catch (Exception ex2)
			{
				MessageBox.Show("Failed to terminate Decompiler.exe.\n\n" + ex2.Message, "Error", MessageBoxButton.OK, MessageBoxImage.Hand);
				break;
			}
		}
	}

	private static async Task<DialogResult> ShowMessageBoxInGridAsync(string title, string message, string primaryButtonText = "Ok", string? secondaryButtonText = null, string? iconPath = null)
	{
		Grid parentGrid = Application.Current.Windows.OfType<MainWindow>().FirstOrDefault()?.MessageBoxSpawnParent;
		if (parentGrid == null)
		{
			MessageBoxButton button = ((secondaryButtonText != null) ? MessageBoxButton.YesNo : MessageBoxButton.OK);
			return MessageBox.Show(message, title, button, MessageBoxImage.Asterisk) switch
			{
				MessageBoxResult.Yes => VelocityLite.Controls.DialogResult.Yes, 
				MessageBoxResult.No => VelocityLite.Controls.DialogResult.No, 
				_ => VelocityLite.Controls.DialogResult.None, 
			};
		}
		MessageBoxStandard dialog = new MessageBoxStandard();
		Panel.SetZIndex(dialog, 999);
		parentGrid.Children.Add(dialog);
		DialogResult result = await dialog.ShowDialogAsync(title, message, primaryButtonText, secondaryButtonText, iconPath);
		if (parentGrid.Children.Contains(dialog))
		{
			parentGrid.Children.Remove(dialog);
		}
		return result;
	}

	private async void MainWindow_Closing(object? sender, CancelEventArgs e)
	{
		_ = 1;
		try
		{
			e.Cancel = true;
			if (_appSettings.SaveWindowSize && WindowState == WindowState.Normal)
			{
				_appSettings.WindowWidth = Width;
				_appSettings.WindowHeight = Height;
			}
			if (_appSettings.PreserveUiElementSize)
			{
				_appSettings.SavedExplorerWidth = ExplorerBorder.ActualWidth;
				_appSettings.SavedTerminalHeight = BottomHostTerminal.ActualHeight;
			}
			SettingsManager.Save(_appSettings);
			StopAutoInjectWatcher();
			WriteToTerminal("Stopping Velocity API communication...");
			velocityApi.StopCommunication();
			await KillDecompilerIfRunning();
			await Task.Delay(200);
			Application.Current.Shutdown();
		}
		catch (Exception ex)
		{
			MessageBox.Show("Error while closing: " + ex.Message, "Shutdown Error", MessageBoxButton.OK, MessageBoxImage.Hand);
			Environment.Exit(0);
		}
	}

	private void AnimateBrushColor(SolidColorBrush brush, Color to, int durationMs = 220)
	{
		ColorAnimation animation = new ColorAnimation
		{
			To = to,
			Duration = TimeSpan.FromMilliseconds(durationMs),
			EasingFunction = new CubicEase
			{
				EasingMode = EasingMode.EaseOut
			}
		};
		brush.BeginAnimation(SolidColorBrush.ColorProperty, animation);
	}

	private void Window_Deactivated(object? sender, EventArgs e)
	{
		AnimateBrushColor(_titlebarBgBrush, Color.FromRgb(28, 28, 28), 580);
		AnimateBrushColor(_titlebarBorderBrush, Color.FromRgb(32, 32, 32), 580);
		AnimateOpacity(Tilebarcontent, 0.5, 260);
	}

	private void Window_Activated(object? sender, EventArgs e)
	{
		AnimateBrushColor(_titlebarBgBrush, Color.FromRgb(8, 8, 8), 580);
		AnimateBrushColor(_titlebarBorderBrush, Color.FromRgb(25, 25, 25), 580);
		AnimateOpacity(Tilebarcontent, 1.0, 250);
	}

	private async Task ShowChangeLogHost(int durationMs = 200)
	{
		if (PrimaryHost.Visibility == Visibility.Visible)
		{
			await AnimatePageOut(PrimaryHost, durationMs);
		}
		if (ScriptHubHost.Visibility == Visibility.Visible)
		{
			await AnimatePageOut(ScriptHubHost, durationMs);
		}
		if (ScriptsHost.Visibility == Visibility.Visible)
		{
			await AnimatePageOut(ScriptsHost, durationMs);
		}
		AnimatePageIn(ChangeLogHost, durationMs + 50);
	}

	private async Task ShowScriptsHost(int durationMs = 200)
	{
		if (PrimaryHost.Visibility == Visibility.Visible)
		{
			await AnimatePageOut(PrimaryHost, durationMs);
		}
		if (ChangeLogHost.Visibility == Visibility.Visible)
		{
			await AnimatePageOut(ChangeLogHost, durationMs);
		}
		if (ScriptHubHost.Visibility == Visibility.Visible)
		{
			await AnimatePageOut(ScriptHubHost, durationMs);
		}
		AnimatePageIn(ScriptsHost, durationMs + 50);
	}

	private async Task ShowPrimaryHost(int durationMs = 200)
	{
		if (ChangeLogHost.Visibility == Visibility.Visible)
		{
			await AnimatePageOut(ChangeLogHost, durationMs);
		}
		if (ScriptsHost.Visibility == Visibility.Visible)
		{
			await AnimatePageOut(ScriptsHost, durationMs);
		}
		if (ScriptHubHost.Visibility == Visibility.Visible)
		{
			await AnimatePageOut(ScriptHubHost, durationMs);
		}
		AnimatePageIn(PrimaryHost, durationMs + 50);
	}

	private async void HomeButton_MouseLeftButtonDown(object sender, MouseButtonEventArgs e)
	{
		await SelectItem(HomeButton, BlueBarHome, BlueBarHomeFullyFilled);
		await ShowPrimaryHost();
	}

	private void HomeButton_MouseEnter(object sender, MouseEventArgs e)
	{
		Sidebar_MouseEnter(HomeButton, BlueBarHome, BlueBarHomeFullyFilled);
	}

	private void HomeButton_MouseLeave(object sender, MouseEventArgs e)
	{
		Sidebar_MouseLeave(HomeButton, BlueBarHome, BlueBarHomeFullyFilled);
	}

	private void ScriptButton_MouseEnter(object sender, MouseEventArgs e)
	{
		Sidebar_MouseEnter(ScriptButton, BlueBarScripts, BlueBarScriptsFullyFilled);
	}

	private void ScriptButton_MouseLeave(object sender, MouseEventArgs e)
	{
		Sidebar_MouseLeave(ScriptButton, BlueBarScripts, BlueBarScriptsFullyFilled);
	}

	private async void ScriptButton_MouseLeftButtonDown(object sender, MouseButtonEventArgs e)
	{
		await SelectItem(ScriptButton, BlueBarScripts, BlueBarScriptsFullyFilled);
		await ShowScriptsHost();
	}

	private void ChangeLogsNewsButton_MouseEnter(object sender, MouseEventArgs e)
	{
		Sidebar_MouseEnter(ChangeLogsNewsButton, BlueBarNewsChangeLogs, BlueBarNewsChangeLogsFullyFilled);
	}

	private void ChangeLogsNewsButton_MouseLeave(object sender, MouseEventArgs e)
	{
		Sidebar_MouseLeave(ChangeLogsNewsButton, BlueBarNewsChangeLogs, BlueBarNewsChangeLogsFullyFilled);
	}

	private async void ChangeLogsNewsButton_MouseLeftButtonDown(object sender, MouseButtonEventArgs e)
	{
		await SelectItem(ChangeLogsNewsButton, BlueBarNewsChangeLogs, BlueBarNewsChangeLogsFullyFilled);
		await ShowChangeLogHost();
	}

	private void CloudButton_MouseEnter(object sender, MouseEventArgs e)
	{
		Sidebar_MouseEnter(CloudButton, BlueBarCloud, BlueBarCloudFullyFilled);
	}

	private void CloudButton_MouseLeave(object sender, MouseEventArgs e)
	{
		Sidebar_MouseLeave(CloudButton, BlueBarCloud, BlueBarCloudFullyFilled);
	}

	private async void CloudButton_MouseLeftButtonDown(object sender, MouseButtonEventArgs e)
	{
		await SelectItem(CloudButton, BlueBarCloud, BlueBarCloudFullyFilled);
		if (PrimaryHost.Visibility == Visibility.Visible)
		{
			await AnimatePageOut(PrimaryHost);
		}
		if (ChangeLogHost.Visibility == Visibility.Visible)
		{
			await AnimatePageOut(ChangeLogHost);
		}
		if (ScriptsHost.Visibility == Visibility.Visible)
		{
			await AnimatePageOut(ScriptsHost);
		}
		AnimatePageIn(ScriptHubHost);
	}

	private void Sidebar_MouseEnter(Border button, Border animatedBar, Border fullBar)
	{
		if (_selectedButton != button && fullBar.Visibility != Visibility.Visible)
		{
			AnimateBlueBar(animatedBar, 0.6, 0.6, 160);
		}
	}

	private void Sidebar_MouseLeave(Border button, Border animatedBar, Border fullBar)
	{
		if (_selectedButton != button && fullBar.Visibility != Visibility.Visible)
		{
			AnimateBlueBar(animatedBar, 0.0, 0.0, 160);
		}
	}

	private void AnimateBlueBar(Border bar, double scaleY, double opacity, int ms = 380)
	{
		CubicEase easingFunction = new CubicEase
		{
			EasingMode = EasingMode.EaseInOut
		};
		DoubleAnimation doubleAnimation = new DoubleAnimation
		{
			To = scaleY,
			Duration = TimeSpan.FromMilliseconds(ms),
			EasingFunction = easingFunction,
			FillBehavior = FillBehavior.Stop
		};
		DoubleAnimation animation = new DoubleAnimation
		{
			To = opacity,
			Duration = TimeSpan.FromMilliseconds(ms),
			EasingFunction = easingFunction,
			FillBehavior = FillBehavior.Stop
		};
		doubleAnimation.Completed += (object? _, EventArgs __) =>
		{
			((ScaleTransform)bar.RenderTransform).ScaleY = scaleY;
			bar.Opacity = opacity;
		};
		((ScaleTransform)bar.RenderTransform).BeginAnimation(ScaleTransform.ScaleYProperty, doubleAnimation);
		bar.BeginAnimation(UIElement.OpacityProperty, animation);
	}

	private async Task SelectItem(Border button, Border animatedBar, Border fullBar)
	{
		if (_selectedButton != null)
		{
			_selectedButton.Background = Brushes.Transparent;
		}
		BlueBarHomeFullyFilled.Visibility = Visibility.Collapsed;
		BlueBarNewsChangeLogsFullyFilled.Visibility = Visibility.Collapsed;
		BlueBarCloudFullyFilled.Visibility = Visibility.Collapsed;
		BlueBarScriptsFullyFilled.Visibility = Visibility.Collapsed;
		AnimateBlueBar(BlueBarHome, 0.0, 0.0, 140);
		AnimateBlueBar(BlueBarNewsChangeLogs, 0.0, 0.0, 140);
		AnimateBlueBar(BlueBarCloud, 0.0, 0.0, 140);
		AnimateBlueBar(BlueBarScripts, 0.0, 0.0, 140);
		_selectedButton = button;
		button.Background = new SolidColorBrush(Color.FromRgb(18, 18, 18));
		AnimateBlueBar(animatedBar, 1.0, 1.0);
		await Task.Delay(200);
		fullBar.Visibility = Visibility.Visible;
	}

	private void ChromeDrag(object sender, MouseButtonEventArgs e)
	{
		if (e.LeftButton != MouseButtonState.Pressed)
		{
			return;
		}
		if (e.ClickCount == 2)
		{
			if (WindowState == WindowState.Maximized)
			{
				WindowState = WindowState.Normal;
			}
			else
			{
				WindowState = WindowState.Maximized;
			}
		}
		else
		{
			DragMove();
		}
	}

	private void MinimizeButton_Click(object sender, RoutedEventArgs e)
	{
		WindowState = WindowState.Minimized;
	}

	private void MaximizeButton_Click(object sender, RoutedEventArgs e)
	{
		if (WindowState == WindowState.Maximized)
		{
			WindowState = WindowState.Normal;
		}
		else
		{
			WindowState = WindowState.Maximized;
		}
	}

	private async void CloseButton_Click(object sender, RoutedEventArgs e)
	{
		try
		{
			await SaveTabsAsync();
		}
		catch (Exception)
		{
		}
		Application.Current.Shutdown();
	}

	private void StartAutoInjectWatcher()
	{
		if (_isAutoInjectRunning)
		{
			return;
		}
		_autoInjectCts = new CancellationTokenSource();
		CancellationToken token = _autoInjectCts.Token;
		_isAutoInjectRunning = true;
		Task.Run(async () =>
		{
			WriteToTerminal("Watcher Started");
			try
			{
				while (!token.IsCancellationRequested)
				{
					List<int> targetPids = GetTargetPids();
					if (targetPids.Count == 0)
					{
						await Task.Delay(2000, token);
					}
					else
					{
						foreach (int pid in targetPids)
						{
							if (token.IsCancellationRequested)
							{
								return;
							}
							Process proc;
							try
							{
								proc = Process.GetProcessById(pid);
							}
							catch
							{
								continue;
							}
							if (proc.HasExited)
							{
								((DispatcherObject)Application.Current).Dispatcher.Invoke((Action)(() =>
								{
									UpdateClientStatus(pid, "Not Attached");
								}));
							}
							else if (velocityApi.IsAttached(pid))
							{
								((DispatcherObject)Application.Current).Dispatcher.Invoke((Action)(() =>
								{
									UpdateClientStatus(pid, "Attached");
								}));
							}
							else
							{
								int attempts = 0;
								bool printedWaiting = false;
								while (proc.MainWindowHandle == IntPtr.Zero && attempts < 30)
								{
									if (token.IsCancellationRequested)
									{
										return;
									}
									if (!printedWaiting)
									{
										WriteToTerminal("Waiting for HWND..");
										((DispatcherObject)Application.Current).Dispatcher.Invoke((Action)(() =>
										{
											UpdateClientStatus(pid, "Waiting for HWND..");
										}));
										printedWaiting = true;
									}
									await Task.Delay(500, token);
									attempts++;
									proc.Refresh();
								}
								if (proc.MainWindowHandle != IntPtr.Zero)
								{
									WriteToTerminal($"Found HWND: {proc.MainWindowHandle}");
									WriteToTerminal($"Injecting into {pid}...");
									((DispatcherObject)Application.Current).Dispatcher.Invoke((Action)(() =>
									{
										UpdateClientStatus(pid, "Injecting");
									}));
									try
									{
										await velocityApi.Attach(pid);
										WriteToTerminal($"Injected into {pid}");
										((DispatcherObject)Application.Current).Dispatcher.Invoke((Action)(() =>
										{
											UpdateClientStatus(pid, "Attached");
										}));
									}
									catch (Exception ex)
									{
										WriteToTerminal($"Failed to inject into {pid}: {ex.Message}");
										((DispatcherObject)Application.Current).Dispatcher.Invoke((Action)(() =>
										{
											UpdateClientStatus(pid, "Not Attached");
										}));
									}
								}
							}
						}
						await Task.Delay(2000, token);
					}
				}
			}
			catch (TaskCanceledException)
			{
			}
			finally
			{
				_isAutoInjectRunning = false;
				WriteToTerminal("Watcher stopped.");
			}
		}, token);
	}

	private void UpdateClientStatus(int pid, string status)
	{
		((DispatcherObject)this).Dispatcher.Invoke((Action)(() =>
		{
			if (ClientPickerPanel.Children.OfType<Border>().FirstOrDefault((Border b) => b.Tag is int num && num == pid)?.Child is Grid grid)
			{
				StackPanel stackPanel = grid.Children.OfType<StackPanel>().FirstOrDefault();
				if ((stackPanel == null || stackPanel.Children.Count >= 2) && stackPanel?.Children[1] is TextBlock textBlock)
				{
					textBlock.Text = status;
					textBlock.Foreground = ((status == "Attached") ? Brushes.LimeGreen : ((status == "Injecting" || status.StartsWith("Waiting for HWND")) ? Brushes.Orange : Brushes.Gray));
				}
			}
		}));
	}

	private void StopAutoInjectWatcher()
	{
		if (_autoInjectCts != null)
		{
			_autoInjectCts.Cancel();
			_autoInjectCts.Dispose();
			_autoInjectCts = null;
		}
	}

	private void CloseTheme_Click(object sender, RoutedEventArgs e)
	{
		Storyboard sb = FindResource("CloseThemeStoryboard") as Storyboard;
		if (sb != null)
		{
			EventHandler handler = null;
			handler = (object? s, EventArgs _) =>
			{
				ThemeHost.Visibility = Visibility.Collapsed;
				ThemeHostPrimary.Opacity = 1.0;
				ThemeBackdrop.Opacity = 0.6;
				ThemeScale.ScaleX = 1.0;
				ThemeScale.ScaleY = 1.0;
				sb.Completed -= handler;
			};
			sb.Completed += handler;
			sb.Begin();
		}
	}

	private void OpenTheme()
	{
		ThemeHost.Visibility = Visibility.Visible;
		((Storyboard)FindResource("OpenThemeStoryboard")).Begin();
	}

	private void OpenTheme_Click(object sender, RoutedEventArgs e)
	{
		if (ThemeHost.Visibility != Visibility.Visible)
		{
			ThemeHostPrimary.Opacity = 0.0;
			ThemeBackdrop.Opacity = 0.0;
			ThemeScale.ScaleX = 0.94;
			ThemeScale.ScaleY = 0.94;
			OpenTheme();
		}
	}

	private void ContinueButton_Click(object sender, RoutedEventArgs e)
	{
		Storyboard closeSb = (Storyboard)TryFindResource("CloseWelcomeStoryboard");
		if (closeSb == null)
		{
			MessageBox.Show("Failed to find resource 'CloseWelcomeStoryboard'.");
			return;
		}
		EventHandler handler = null;
		handler = (object? s, EventArgs args) =>
		{
			WelcomeMessage.Visibility = Visibility.Collapsed;
			_appSettings.IsNew = false;
			SettingsManager.Save(_appSettings);
			closeSb.Completed -= handler;
		};
		closeSb.Completed += handler;
		closeSb.Begin();
	}

	private void CloseSettings_Click(object sender, RoutedEventArgs e)
	{
		Storyboard storyboard = (Storyboard)FindResource("CloseSettingsStoryboard");
		storyboard.Completed += (object? _, EventArgs _) =>
		{
			SettingsHost.Visibility = Visibility.Collapsed;
			SettingsHostBorder.Opacity = 1.0;
			SettingsBackDrop.Opacity = 0.6;
			SettingsScale.ScaleX = 1.0;
			SettingsScale.ScaleY = 1.0;
		};
		storyboard.Begin();
	}

	private void OpenSettings()
	{
		SettingsHost.Visibility = Visibility.Visible;
		((Storyboard)FindResource("OpenSettingsStoryboard")).Begin();
	}

	private void OpenSettings_Click(object sender, RoutedEventArgs e)
	{
		if (SettingsHost.Visibility != Visibility.Visible)
		{
			SettingsHostBorder.Opacity = 0.0;
			SettingsBackDrop.Opacity = 0.0;
			SettingsScale.ScaleX = 0.94;
			SettingsScale.ScaleY = 0.94;
			OpenSettings();
		}
	}

	private async Task LoadSettings()
	{
		List<SettingItem> list = new List<SettingItem>();
		Dictionary<string, string[]> dictionary = new Dictionary<string, string[]>();
		dictionary.Add("GENERAL", new string[2] { "General", "Interface" });
		dictionary.Add("DEBUG", new string[2] { "Logs", "Help & Support" });
		string text = "Resource\\Settings\\Settings_Logging.png";
		string value = "Resource\\Settings\\Settings_Window.png";
		string value2 = "Resource\\Settings\\Settings_Support.png";
		string value3 = "Resource\\Settings\\Settings_Module.png";
		Dictionary<string, string> dictionary2 = new Dictionary<string, string>
		{
			{ "General", value3 },
			{ "Interface", value },
			{ "Logs", text },
			{ "Help & Support", value2 }
		};
		foreach (KeyValuePair<string, string[]> item in dictionary)
		{
			string[] value4 = item.Value;
			foreach (string text2 in value4)
			{
				string icon = (dictionary2.ContainsKey(text2) ? dictionary2[text2] : text);
				list.Add(new SettingItem(text2, item.Key, icon));
			}
		}
		ListCollectionView listCollectionView = new ListCollectionView(list);
		listCollectionView.GroupDescriptions.Add((GroupDescription)(object)new PropertyGroupDescription("Category"));
		SettingsListBox.ItemsSource = listCollectionView;
		SettingItem settingItem = list.FirstOrDefault((SettingItem settingItem2) => settingItem2.Name == "General");
		if (settingItem != null)
		{
			SettingsListBox.SelectedItem = settingItem;
			GeneralBorder.Visibility = Visibility.Visible;
			_currentVisiblePage = GeneralBorder;
		}
	}

	private void SettingsListBox_SelectionChanged(object sender, SelectionChangedEventArgs e)
	{
		if (!(SettingsListBox.SelectedItem is SettingItem settingItem))
		{
			return;
		}
		switch (settingItem.Name)
		{
		case "General":
			ShowSettingsPage(GeneralBorder);
			break;
		case "Interface":
			ShowSettingsPage(InterfaceBorder);
			break;
		case "Logs":
			ShowSettingsPage(DebugBorderSettings);
			break;
		case "Help & Support":
		{
			MainWindow mainWindow = Application.Current.Windows.OfType<MainWindow>().FirstOrDefault();
			if (mainWindow?.MessageBoxSpawnParent == null)
			{
				if (MessageBox.Show("Hello!\n\nWould you like to join the Discord server for support?\n\nPlease note: support is available in English only.", "Join Discord", MessageBoxButton.YesNo, MessageBoxImage.Question) == MessageBoxResult.Yes)
				{
					try
					{
						Process.Start(new ProcessStartInfo("https://discord.com/invite/velocityide")
						{
							UseShellExecute = true
						});
					}
					catch (Exception ex)
					{
						ShowMessageBoxInGridAsync("Startup Error", "Failed to open link: " + ex.Message, "Ok", null, "Resource/Msg/BoxType_Error.png");
					}
				}
				break;
			}
			MessageBoxStandard discordDialog = new MessageBoxStandard();
			Panel.SetZIndex(discordDialog, 999);
			mainWindow.MessageBoxSpawnParent.Children.Add(discordDialog);
			discordDialog.ShowDialogAsync("Join Discord", "Would you like to join the Discord server for support?\n\nPlease note: support is available in English only.", "Yes", "No", "Resource/Sidebar/Discord.png").ContinueWith((Func<Task<DialogResult>, Task>)(async (Task<DialogResult> t) =>
			{
				if (t.Result == VelocityLite.Controls.DialogResult.Yes)
				{
					try
					{
						Process.Start(new ProcessStartInfo("https://discord.com/invite/velocityide")
						{
							UseShellExecute = true
						});
					}
					catch (Exception ex2)
					{
						await ShowMessageBoxInGridAsync("Startup Error", "Failed to open link: " + ex2.Message, "Ok", null, "Resource/Msg/BoxType_Error.png");
					}
				}
				if (mainWindow.MessageBoxSpawnParent.Children.Contains(discordDialog))
				{
					mainWindow.MessageBoxSpawnParent.Children.Remove(discordDialog);
				}
			}), TaskScheduler.FromCurrentSynchronizationContext());
			break;
		}
		}
		_previousSelectedItem = settingItem;
	}

	private void ShowSettingsPage(Border pageToShow)
	{
		if (_currentVisiblePage != pageToShow)
		{
			if (_currentVisiblePage != null)
			{
				AnimatePageOut(_currentVisiblePage);
			}
			AnimatePageIn(pageToShow);
			_currentVisiblePage = pageToShow;
		}
	}

	private void AnimatePageIn(UIElement element, int durationMs = 350)
	{
		if (element != null)
		{
			element.Visibility = Visibility.Visible;
			TranslateTransform translateTransform = element.RenderTransform as TranslateTransform;
			if (translateTransform == null)
			{
				translateTransform = (TranslateTransform)(element.RenderTransform = new TranslateTransform());
			}
			translateTransform.Y = 20.0;
			element.Opacity = 0.0;
			((DispatcherObject)element).Dispatcher.BeginInvoke((Delegate)(Action)(() =>
			{
				AnimateSlide(element, 20.0, 0.0, durationMs);
				AnimateOpacity(element, 1.0, durationMs + 50);
			}), (DispatcherPriority)6, Array.Empty<object>());
		}
	}

	private Task Fade(UIElement element, double to, double duration = 0.25)
	{
		TaskCompletionSource<bool> tcs = new TaskCompletionSource<bool>();
		DoubleAnimation doubleAnimation = new DoubleAnimation
		{
			To = to,
			Duration = TimeSpan.FromSeconds(duration),
			EasingFunction = new CubicEase
			{
				EasingMode = EasingMode.EaseInOut
			}
		};
		doubleAnimation.Completed += (object? _, EventArgs __) =>
		{
			tcs.SetResult(result: true);
		};
		element.BeginAnimation(UIElement.OpacityProperty, doubleAnimation);
		return tcs.Task;
	}

	private void AnimateRenamePopIn(UIElement element, int durationMs = 350)
	{
		if (element != null)
		{
			element.Visibility = Visibility.Visible;
			Transform renderTransform = element.RenderTransform;
			TranslateTransform transform = renderTransform as TranslateTransform;
			if (transform == null)
			{
				element.RenderTransform = (transform = new TranslateTransform());
			}
			transform.Y = 20.0;
			element.Opacity = 0.0;
			((DispatcherObject)element).Dispatcher.BeginInvoke((Delegate)(Action)(() =>
			{
				DoubleAnimation animation = new DoubleAnimation
				{
					From = 30.0,
					To = 0.0,
					Duration = TimeSpan.FromMilliseconds(durationMs),
					EasingFunction = new CubicEase
					{
						EasingMode = EasingMode.EaseOut
					}
				};
				transform.BeginAnimation(TranslateTransform.YProperty, animation);
				DoubleAnimation animation2 = new DoubleAnimation
				{
					From = 0.0,
					To = 1.0,
					Duration = TimeSpan.FromMilliseconds(durationMs),
					EasingFunction = new CubicEase
					{
						EasingMode = EasingMode.EaseOut
					}
				};
				element.BeginAnimation(UIElement.OpacityProperty, animation2);
			}), (DispatcherPriority)6, Array.Empty<object>());
		}
	}

	private void AnimateRenamePopOut(UIElement element, int durationMs = 250)
	{
		if (element != null)
		{
			TranslateTransform translateTransform = element.RenderTransform as TranslateTransform;
			if (translateTransform == null)
			{
				translateTransform = (TranslateTransform)(element.RenderTransform = new TranslateTransform());
			}
			DoubleAnimation animation = new DoubleAnimation
			{
				From = 0.0,
				To = -30.0,
				Duration = TimeSpan.FromMilliseconds(durationMs),
				EasingFunction = new CubicEase
				{
					EasingMode = EasingMode.EaseIn
				}
			};
			translateTransform.BeginAnimation(TranslateTransform.YProperty, animation);
			DoubleAnimation doubleAnimation = new DoubleAnimation
			{
				From = element.Opacity,
				To = 0.0,
				Duration = TimeSpan.FromMilliseconds(durationMs),
				EasingFunction = new CubicEase
				{
					EasingMode = EasingMode.EaseIn
				}
			};
			doubleAnimation.Completed += (object? s, EventArgs e) =>
			{
				element.Visibility = Visibility.Collapsed;
			};
			element.BeginAnimation(UIElement.OpacityProperty, doubleAnimation);
		}
	}

	private void AnimateOpacity(UIElement element, double to, int durationMs = 300)
	{
		DoubleAnimation animation = new DoubleAnimation
		{
			To = to,
			Duration = TimeSpan.FromMilliseconds(durationMs),
			EasingFunction = new QuadraticEase
			{
				EasingMode = EasingMode.EaseInOut
			}
		};
		element.BeginAnimation(UIElement.OpacityProperty, animation);
	}

	private Task AnimatePageOut(UIElement element, int durationMs = 250)
	{
		TaskCompletionSource<bool> tcs = new TaskCompletionSource<bool>();
		if (element == null)
		{
			tcs.SetResult(result: true);
			return tcs.Task;
		}
		Transform renderTransform = element.RenderTransform;
		TranslateTransform transform = renderTransform as TranslateTransform;
		if (transform == null)
		{
			element.RenderTransform = (transform = new TranslateTransform());
		}
		((DispatcherObject)element).Dispatcher.InvokeAsync((Action)(() =>
		{
			DoubleAnimation doubleAnimation = new DoubleAnimation
			{
				From = 1.0,
				To = 0.0,
				Duration = TimeSpan.FromMilliseconds(durationMs),
				EasingFunction = new QuadraticEase
				{
					EasingMode = EasingMode.EaseInOut
				}
			};
			doubleAnimation.Completed += (object? s, EventArgs e) =>
			{
				element.Visibility = Visibility.Collapsed;
				transform.Y = 0.0;
				element.Opacity = 1.0;
				tcs.TrySetResult(result: true);
			};
			element.BeginAnimation(UIElement.OpacityProperty, doubleAnimation);
			AnimateSlide(element, 0.0, -20.0, durationMs);
		}), (DispatcherPriority)6);
		return tcs.Task;
	}

	private void AnimateSlide(UIElement element, double fromY, double toY, int durationMs = 350)
	{
		TranslateTransform translateTransform = element.RenderTransform as TranslateTransform;
		if (translateTransform == null)
		{
			translateTransform = (TranslateTransform)(element.RenderTransform = new TranslateTransform());
		}
		DoubleAnimation animation = new DoubleAnimation
		{
			From = fromY,
			To = toY,
			Duration = TimeSpan.FromMilliseconds(durationMs),
			EasingFunction = new CubicEase
			{
				EasingMode = EasingMode.EaseOut
			}
		};
		translateTransform.BeginAnimation(TranslateTransform.YProperty, animation);
	}

	private void HideVelComboBox_SelectionChanged(object sender, SelectionChangedEventArgs e)
	{
	}

	private Color? GetCurrentAccentColor()
	{
		if (SettingsAccentColorPreview.Background is SolidColorBrush solidColorBrush)
		{
			return solidColorBrush.Color;
		}
		return null;
	}

	private void SettingsAccentColorContainer_MouseLeftButtonDown(object sender, MouseButtonEventArgs e)
	{
		Color? currentAccentColor = GetCurrentAccentColor();
		Color? color = ShowWin32ColorPicker(this, currentAccentColor);
		if (color.HasValue)
		{
			ApplyAccentColor(color.Value);
			SaveAccentColor(color.Value);
		}
	}

	private void ApplyAccentColor(Color color)
	{
		_accentBrush = new SolidColorBrush(color);
		((Freezable)_accentBrush).Freeze();
		BlueBarHome.Background = _accentBrush;
		BlueBarHomeFullyFilled.Background = _accentBrush;
		BlueBarCloud.Background = _accentBrush;
		BlueBarCloudFullyFilled.Background = _accentBrush;
		BlueBarScripts.Background = _accentBrush;
		BlueBarScriptsFullyFilled.Background = _accentBrush;
		BlueBarNewsChangeLogs.Background = _accentBrush;
		BlueBarNewsChangeLogsFullyFilled.Background = _accentBrush;
		SettingsAccentColorPreview.Background = _accentBrush;
		SettingsAccentColorPreview.Background = _accentBrush;
		SettingsAccentColorPreview.BorderBrush = _accentBrush;
		SettingsAccentColorPreview.BorderBrush = _accentBrush;
		Application.Current.Resources["TabTopBarBrush"] = _accentBrush;
		Application.Current.Resources["TabTopBarColor"] = color;
		Application.Current.Resources["AccentColorBrush"] = new SolidColorBrush(color);
	}

	private void ResetAccentColorButton_Click(object sender, RoutedEventArgs e)
	{
		ApplyAccentColor(DefaultAccentColor);
		SaveAccentColor(DefaultAccentColor);
	}

	private void LoadAccentColorOnStartup()
	{
		if (string.IsNullOrEmpty(_appSettings.AccentColor))
		{
			ApplyAccentColor(DefaultAccentColor);
			return;
		}
		try
		{
			Color color = (Color)ColorConverter.ConvertFromString(_appSettings.AccentColor);
			ApplyAccentColor(color);
		}
		catch
		{
			ApplyAccentColor(DefaultAccentColor);
		}
	}

	private void SaveAccentColor(Color color)
	{
		string accentColor = $"#{color.R:X2}{color.G:X2}{color.B:X2}";
		_appSettings.AccentColor = accentColor;
		SettingsManager.Save(_appSettings);
	}

	private void SpinReloadIcon()
	{
		if (ReloadImage.RenderTransform is RotateTransform rotateTransform)
		{
			DoubleAnimation animation = new DoubleAnimation
			{
				From = 0.0,
				To = 360.0,
				Duration = TimeSpan.FromMilliseconds(1000L),
				EasingFunction = new CubicEase
				{
					EasingMode = EasingMode.EaseInOut
				}
			};
			rotateTransform.BeginAnimation(RotateTransform.AngleProperty, animation);
		}
	}

	private void ReloadExplroer_Click(object sender, RoutedEventArgs e)
	{
		SpinReloadIcon();
		string folderPath = Path.Combine(Directory.GetCurrentDirectory(), "Scripts");
		LoadFiles(folderPath);
	}

	private void LoadFiles(string folderPath)
	{
		//IL_0224: Unknown result type (might be due to invalid IL or missing references)
		if (!Directory.Exists(folderPath))
		{
			return;
		}
		_isRefreshing = true;
		List<FileItem> list = new List<FileItem>();
		string path = Path.Combine(folderPath, "Favourites");
		if (Directory.Exists(path))
		{
			IEnumerable<FileItem> source = from f in Directory.GetFiles(path, "*.*", SearchOption.TopDirectoryOnly)
				select new FileItem
				{
					Name = Path.GetFileName(f),
					Icon = "/Resource/Exp/Star_Gold.png",
					IsFavourite = true,
					Category = "FAVOURITES",
					FullPath = f
				};
			list.AddRange(source.OrderBy((FileItem f) => f.Name));
		}
		string[] directories = Directory.GetDirectories(folderPath);
		foreach (string path2 in directories)
		{
			string dirName = Path.GetFileName(path2);
			if (!dirName.Equals("Favourites", StringComparison.OrdinalIgnoreCase))
			{
				bool isCommunity = dirName.Equals("Community", StringComparison.OrdinalIgnoreCase);
				IEnumerable<FileItem> source2 = from f in Directory.GetFiles(path2, "*.*", SearchOption.TopDirectoryOnly)
					select new FileItem
					{
						Name = Path.GetFileName(f),
						Icon = (isCommunity ? "/Resource/Exp/CommunityGlobe.png" : GetIconForFile(f)),
						IsFavourite = false,
						Category = (isCommunity ? "COMMUNITY" : dirName.ToUpperInvariant()),
						FullPath = f
					};
				list.AddRange(source2.OrderBy((FileItem f) => f.Name));
			}
		}
		IEnumerable<FileItem> source3 = from f in Directory.GetFiles(folderPath, "*.*", SearchOption.TopDirectoryOnly)
			where !f.Contains("Favourites") && !f.EndsWith("ScriptBloxOnline.json", StringComparison.OrdinalIgnoreCase)
			select new FileItem
			{
				Name = Path.GetFileName(f),
				Icon = GetIconForFile(f),
				IsFavourite = false,
				Category = "FILES",
				FullPath = f
			};
		list.AddRange(source3.OrderBy((FileItem f) => f.Name));
		_explorerView = new ListCollectionView(list);
		_explorerView.GroupDescriptions.Clear();
		_explorerView.GroupDescriptions.Add((GroupDescription)(object)new PropertyGroupDescription("Category"));
		_explorerView.GroupDescriptions[0].CustomSort = new CategoryComparer();
		((Collection<SortDescription>)(object)_explorerView.SortDescriptions).Clear();
		((Collection<SortDescription>)(object)_explorerView.SortDescriptions).Add(new SortDescription("Name", ListSortDirection.Ascending));
		ExplorerListBox.ItemsSource = _explorerView;
		ExplorerListBox.SelectedIndex = -1;
		_isRefreshing = false;
	}

	private string GetIconForFile(string filePath)
	{
		return Path.GetExtension(filePath).ToLower() switch
		{
			".txt" => "/Resource/Exp/TXT-File.png", 
			".lua" => "/Resource/Exp/Script-File_Alt.png", 
			".luau" => "/Resource/Exp/Script-File_Alt.png", 
			_ => "/Resource/Exp//File-Default.png", 
		};
	}

	private async void ExplorerListBox_SelectionChanged(object sender, SelectionChangedEventArgs e)
	{
		if (_isRefreshing || Mouse.RightButton == MouseButtonState.Pressed || !ExplorerListBox.IsLoaded)
		{
			return;
		}
		object selectedItem = ExplorerListBox.SelectedItem;
		if (!(selectedItem is FileItem selectedFile) || string.IsNullOrEmpty(selectedFile.FullPath))
		{
			return;
		}
		if (!File.Exists(selectedFile.FullPath))
		{
			ExplorerListBox.SelectedIndex = -1;
			return;
		}
		string content;
		try
		{
			content = await File.ReadAllTextAsync(selectedFile.FullPath);
		}
		catch (Exception)
		{
			ExplorerListBox.SelectedIndex = -1;
			return;
		}
		CreateEditorInstance(selectedFile.Name, content, selectedFile.Icon ?? "/Assets/Explorer/File-Default.png");
		ExplorerListBox.SelectedIndex = -1;
	}

	private void ExplorerListBox_PreviewMouseRightButtonDown(object sender, MouseButtonEventArgs e)
	{
		object originalSource = e.OriginalSource;
		ListBoxItem listBoxItem = VisualUpwardSearch<ListBoxItem>((DependencyObject?)((originalSource is DependencyObject) ? originalSource : null));
		if (listBoxItem != null)
		{
			listBoxItem.IsSelected = true;
			listBoxItem.Focus();
		}
	}

	private static T? VisualUpwardSearch<T>(DependencyObject? source) where T : DependencyObject
	{
		while (source != null && !(source is T))
		{
			source = VisualTreeHelper.GetParent(source);
		}
		return (T)(object)((source is T) ? source : null);
	}

	private bool ExplorerFilter(object obj)
	{
		if (!(obj is FileItem fileItem))
		{
			return false;
		}
		if (string.IsNullOrWhiteSpace(SearchTextBoxExp.Text))
		{
			return true;
		}
		string? name = fileItem.Name;
		if (name == null)
		{
			return false;
		}
		return name.IndexOf(SearchTextBoxExp.Text, StringComparison.OrdinalIgnoreCase) >= 0;
	}

	private void SearchTextBox_TextChanged(object sender, TextChangedEventArgs e)
	{
		if (_explorerView != null)
		{
			_explorerView.Filter = ExplorerFilter;
			_explorerView.Refresh();
		}
	}

	private async void InjectButton_Click(object sender, RoutedEventArgs e)
	{
		if (isInjecting)
		{
			WriteToTerminal("Already injecting!");
			return;
		}
		string baseDirectory = AppDomain.CurrentDomain.BaseDirectory;
		string path = Path.Combine(baseDirectory, "Bin", "erto3e4rortoergn.exe");
		string path2 = Path.Combine(baseDirectory, "Bin", "current_version.txt");
		if (!File.Exists(path))
		{
			try
			{
				if (File.Exists(path2))
				{
					File.Delete(path2);
				}
			}
			catch (Exception ex)
			{
				WriteToTerminal("Failed to clean version file: " + ex.Message);
			}
			ShowMessageBoxInGridAsync("Injector Missing", "The injector is missing!\n\nPlease re-open Velocity to reinstall it.\n\nYou should disable your antivirus or add an exclusion to prevent this from happening again.", "Ok", null, "Resource/Msg/BoxType_Error.png");
			GlobalAnnouncement annc = new GlobalAnnouncement
			{
				Title = "Ready to reinstall",
				Body = "Simply restart Velocity to re-download the injector.",
				Duration = 15000
			};
			ShowToastAnnouncement(annc);
			WriteToTerminal("The injector is missing!");
			WriteToTerminal("Scheduling a reinstall on run..");
			return;
		}
		isInjecting = true;
		await Task.Run(async () =>
		{
			List<int> targetPids = GetTargetPids();
			if (targetPids.Count == 0)
			{
				WriteToTerminal(_appSettings.AutomaticSelection ? "Open Roblox first." : "No clients selected.");
				isInjecting = false;
			}
			else
			{
				WriteToTerminal($"Targeting {targetPids.Count} instance(s)");
				if (targetPids.All((int pid2) =>
				{
					try
					{
						return velocityApi.IsAttached(pid2);
					}
					catch
					{
						return false;
					}
				}))
				{
					WriteToTerminal("Already injected into all target instances!");
					isInjecting = false;
				}
				else
				{
					List<int> injectedPids = new List<int>();
					foreach (int pid in targetPids)
					{
						try
						{
							if (!velocityApi.IsAttached(pid))
							{
								((DispatcherObject)Application.Current).Dispatcher.Invoke((Action)(() =>
								{
									UpdateClientStatus(pid, "Injecting");
								}));
								WriteToTerminal($"Injecting into {pid}...");
								await velocityApi.Attach(pid);
								injectedPids.Add(pid);
								((DispatcherObject)Application.Current).Dispatcher.Invoke((Action)(() =>
								{
									UpdateClientStatus(pid, "Attached");
								}));
								WriteToTerminal($"Injected into {pid}");
							}
						}
						catch (Exception ex2)
						{
							WriteToTerminal($"Failed to inject into {pid}: {ex2.Message}");
							((DispatcherObject)Application.Current).Dispatcher.Invoke((Action)(() =>
							{
								UpdateClientStatus(pid, "Not Attached");
							}));
						}
					}
					if (injectedPids.Count == 0)
					{
						WriteToTerminal("No new instances were injected.");
					}
					isInjecting = false;
				}
			}
		});
	}

	private async void ExecuteButton_Click(object sender, RoutedEventArgs e)
	{
		List<int> targetPids = GetTargetPids();
		if (!targetPids.Any((int pid) =>
		{
			try
			{
				return velocityApi.IsAttached(pid);
			}
			catch
			{
				return false;
			}
		}))
		{
			WriteToTerminal("Inject first.");
		}
		else
		{
			if (!(TabCtrl.SelectedItem is TabItem { Content: Grid content }))
			{
				return;
			}
			WebViewAPI webViewAPI = content.Children.OfType<WebViewAPI>().FirstOrDefault();
			if (webViewAPI == null)
			{
				return;
			}
			string text = await webViewAPI.GetText();
			if (!string.IsNullOrWhiteSpace(text))
			{
				try
				{
					int num = 0;
					foreach (int item in targetPids)
					{
						if (velocityApi.IsAttached(item))
						{
							velocityApi.Execute(text, item);
							num++;
						}
					}
					WriteToTerminal((num > 0) ? $"Script executed on {num} client(s)." : "No attached clients found.");
					return;
				}
				catch (Exception ex)
				{
					WriteToTerminal("Failed to execute script: " + ex.Message);
					return;
				}
			}
			WriteToTerminal("No script to execute.");
		}
	}

	private async void ClearButton_Click(object sender, RoutedEventArgs e)
	{
		if (!(TabCtrl.SelectedItem is TabItem { Content: Grid content }))
		{
			return;
		}
		foreach (object child in content.Children)
		{
			if (child is WebViewAPI webViewAPI)
			{
				try
				{
					await webViewAPI.SetText("");
				}
				catch (Exception ex)
				{
					Console.WriteLine("[Editor] Failed to clear tab: " + ex.Message);
				}
				break;
			}
		}
	}

	private async void SaveButton_Click(object sender, RoutedEventArgs e)
	{
		object selectedItem = TabCtrl.SelectedItem;
		if (!(selectedItem is TabItem { Content: Grid content } activeTab))
		{
			return;
		}
		WebViewAPI webViewAPI = null;
		foreach (object child in content.Children)
		{
			if (child is WebViewAPI webViewAPI2)
			{
				webViewAPI = webViewAPI2;
				break;
			}
		}
		if (webViewAPI == null)
		{
			return;
		}
		string text = await webViewAPI.GetText();
		if (string.IsNullOrWhiteSpace(text))
		{
			return;
		}
		SaveFileDialog saveFileDialog = new SaveFileDialog
		{
			Title = "Save your script",
			Filter = "All Files (*.*)|*.*|Lua Script (*.lua)|*.lua|Luau Script (*.luau)|*.luau|Text File (*.txt)|*.txt",
			FilterIndex = 2,
			FileName = (activeTab.Header?.ToString() ?? "NewScript")
		};
		if (saveFileDialog.ShowDialog() != true)
		{
			return;
		}
		try
		{
			await File.WriteAllTextAsync(saveFileDialog.FileName, text);
		}
		catch
		{
		}
	}

	private async void OpenButton_Click(object sender, RoutedEventArgs e)
	{
		OpenFileDialog openFileDialog = new OpenFileDialog
		{
			Title = "Open a script file",
			Filter = "All Files (*.*)|*.*|Storm Script (*.str)|*.str|Lua Script (*.lua)|*.lua|Luau Script (*.luau)|*.luau|Text File (*.txt)|*.txt",
			FilterIndex = 0,
			Multiselect = false
		};
		if (openFileDialog.ShowDialog() != true)
		{
			return;
		}
		string fileName = openFileDialog.FileName;
		string fileName2 = Path.GetFileName(fileName);
		string fileContent;
		try
		{
			fileContent = await File.ReadAllTextAsync(fileName);
		}
		catch
		{
			return;
		}
		if (TabCtrl.Items.Count == 0)
		{
			CreateEditorInstance(fileName2, fileContent, "Assets/Explorer/Script-File_Alt.png");
			return;
		}
		object selectedItem = TabCtrl.SelectedItem;
		TabItem activeTab = selectedItem as TabItem;
		if (activeTab != null && activeTab.Content is Grid grid)
		{
			WebViewAPI editor = null;
			foreach (object child in grid.Children)
			{
				if (child is WebViewAPI webViewAPI)
				{
					editor = webViewAPI;
					break;
				}
			}
			if (editor != null)
			{
				DoubleAnimation doubleAnimation = new DoubleAnimation
				{
					From = 1.0,
					To = 0.0,
					Duration = TimeSpan.FromMilliseconds(150L),
					EasingFunction = new CubicEase
					{
						EasingMode = EasingMode.EaseInOut
					}
				};
				DoubleAnimation fadeIn = new DoubleAnimation
				{
					From = 0.0,
					To = 1.0,
					Duration = TimeSpan.FromMilliseconds(150L),
					EasingFunction = new CubicEase
					{
						EasingMode = EasingMode.EaseInOut
					}
				};
				TaskCompletionSource<bool> fadeTcs = new TaskCompletionSource<bool>();
				doubleAnimation.Completed += async (object? s2, EventArgs e2) =>
				{
					try
					{
						await editor.SetText(fileContent);
						activeTab.Header = fileName2;
					}
					catch (Exception ex)
					{
						Console.WriteLine("[Editor] Failed to load file: " + ex.Message);
					}
					editor.BeginAnimation(UIElement.OpacityProperty, fadeIn);
					fadeTcs.SetResult(result: true);
				};
				editor.BeginAnimation(UIElement.OpacityProperty, doubleAnimation);
				await fadeTcs.Task;
			}
			else
			{
				CreateEditorInstance(fileName2, fileContent, "Assets/Explorer/Script-File_Alt.png");
			}
		}
		else
		{
			CreateEditorInstance(fileName2, fileContent, "Assets/Explorer/Script-File_Alt.png");
		}
	}

	private void CopyTerminalOutput_Click(object sender, RoutedEventArgs e)
	{
		if (TerminalBox.Document != null)
		{
			string text = new TextRange(TerminalBox.Document.ContentStart, TerminalBox.Document.ContentEnd).Text;
			if (!string.IsNullOrEmpty(text))
			{
				Clipboard.SetText(text);
			}
			WriteToTerminal("Copied to clipboard!");
		}
	}

	private void SaveTerminalOutput_Click(object sender, RoutedEventArgs e)
	{
		if (TerminalBox.Document == null)
		{
			return;
		}
		string text = new TextRange(TerminalBox.Document.ContentStart, TerminalBox.Document.ContentEnd).Text;
		SaveFileDialog saveFileDialog = new SaveFileDialog
		{
			Filter = "Text file (*.txt)|*.txt|All files (*.*)|*.*",
			DefaultExt = ".txt",
			FileName = "TerminalOutput.txt"
		};
		if (saveFileDialog.ShowDialog() == true)
		{
			try
			{
				File.WriteAllText(saveFileDialog.FileName, text);
			}
			catch (Exception ex)
			{
				ShowMessageBoxInGridAsync("Error", "Failed to save file:\n" + ex.Message, "Ok", null, "Resource/Msg/BoxType_Error.png");
			}
		}
	}

	private void ClearTerminal_Click(object sender, RoutedEventArgs e)
	{
		TerminalBox.Document.Blocks.Clear();
	}

	public void WriteToTerminal(string message)
	{
		((DispatcherObject)TerminalBox).Dispatcher.Invoke((Action)(() =>
		{
			if (TerminalBox.Document == null)
			{
				TerminalBox.Document = new FlowDocument
				{
					PagePadding = new Thickness(0.0),
					ColumnWidth = double.PositiveInfinity,
					TextAlignment = TextAlignment.Left,
					LineHeight = 18.0
				};
			}
			FlowDocument document = TerminalBox.Document;
			Paragraph paragraph2;
			if (document.Blocks.FirstBlock is Paragraph paragraph)
			{
				paragraph2 = paragraph;
			}
			else
			{
				paragraph2 = new Paragraph
				{
					Margin = new Thickness(0.0)
				};
				document.Blocks.Add(paragraph2);
			}
			string text = DateTime.Now.ToString("HH:mm:ss");
			paragraph2.Inlines.Add(new Run("[" + text + "] - ")
			{
				Foreground = new SolidColorBrush(Color.FromArgb(128, byte.MaxValue, byte.MaxValue, byte.MaxValue))
			});
			paragraph2.Inlines.Add(new Run(message)
			{
				Foreground = new SolidColorBrush(Color.FromArgb(204, byte.MaxValue, byte.MaxValue, byte.MaxValue))
			});
			paragraph2.Inlines.Add(new LineBreak());
			TerminalBox.ScrollToEnd();
			if (_appSettings.SaveOutputLocally && !string.IsNullOrEmpty(_logFilePath))
			{
				try
				{
					string contents = $"[{text}] - {message}{Environment.NewLine}";
					File.AppendAllText(_logFilePath, contents);
				}
				catch (Exception ex)
				{
					WriteToTerminal("Failed to save log: " + ex.Message);
				}
			}
		}));
	}

	public void WriteToTerminal(string message, string? linkText, string? linkUrl)
	{
		((DispatcherObject)TerminalBox).Dispatcher.Invoke((Action)(() =>
		{
			if (TerminalBox.Document == null)
			{
				TerminalBox.Document = new FlowDocument
				{
					PagePadding = new Thickness(0.0),
					ColumnWidth = double.PositiveInfinity,
					TextAlignment = TextAlignment.Left,
					LineHeight = 18.0
				};
			}
			FlowDocument document = TerminalBox.Document;
			Paragraph paragraph2;
			if (document.Blocks.FirstBlock is Paragraph paragraph)
			{
				paragraph2 = paragraph;
			}
			else
			{
				paragraph2 = new Paragraph
				{
					Margin = new Thickness(0.0)
				};
				document.Blocks.Add(paragraph2);
			}
			paragraph2.Inlines.Add(new Run($"[{DateTime.Now:HH:mm:ss}] - ")
			{
				Foreground = new SolidColorBrush(Color.FromArgb(128, byte.MaxValue, byte.MaxValue, byte.MaxValue))
			});
			paragraph2.Inlines.Add(new Run(message + " ")
			{
				Foreground = new SolidColorBrush(Color.FromArgb(204, byte.MaxValue, byte.MaxValue, byte.MaxValue))
			});
			if (!string.IsNullOrEmpty(linkText) && !string.IsNullOrEmpty(linkUrl))
			{
				Hyperlink hyperlink = new Hyperlink(new Run(linkText))
				{
					Foreground = Brushes.DodgerBlue,
					TextDecorations = TextDecorations.Underline,
					NavigateUri = new Uri(linkUrl),
					ToolTip = "Download Version from rdd.weao.gg"
				};
				hyperlink.Cursor = Cursors.Hand;
				hyperlink.RequestNavigate += (object _, RequestNavigateEventArgs e) =>
				{
					try
					{
						Process.Start(new ProcessStartInfo(e.Uri.AbsoluteUri)
						{
							UseShellExecute = true
						});
					}
					catch (Exception ex)
					{
						WriteToTerminal("Failed to open link: " + ex.Message);
					}
				};
				paragraph2.Inlines.Add(hyperlink);
			}
			paragraph2.Inlines.Add(new LineBreak());
			TerminalBox.ScrollToEnd();
		}));
	}

	public async Task WriteSupportedRblxVersionAsync(string exploit)
	{
		try
		{
			using HttpClient client = new HttpClient();
			client.DefaultRequestHeaders.UserAgent.ParseAdd("WEAO-3PService");
			string requestUri = "https://weao.xyz/api/status/exploits/" + exploit;
			using JsonDocument jsonDocument = JsonDocument.Parse(await client.GetStringAsync(requestUri));
			string text = jsonDocument.RootElement.GetProperty("rbxversion").GetString();
			if (string.IsNullOrEmpty(text))
			{
				WriteToTerminal("Supported version: Unknown");
				return;
			}
			string linkUrl = "https://rdd.weao.gg/?channel=LIVE&binaryType=WindowsPlayer&version=" + text + "&includeLauncher=true";
			WriteToTerminal("Supported version:", text, linkUrl);
		}
		catch (Exception ex)
		{
			WriteToTerminal("(NOTE: If you see this Error, it does NOT mean you can not use Velocity!");
			WriteToTerminal("Failed to fetch supported version: " + ex.Message);
		}
	}

	private void LoadVersionText()
	{
		try
		{
			string path = Path.Combine(Directory.GetCurrentDirectory(), "bin", "current_version.txt");
			if (File.Exists(path))
			{
				string text = File.ReadAllText(path).Trim();
				VelVersionLocal.Text = text;
			}
			else
			{
				VelVersionLocal.Text = "0.0.0";
			}
		}
		catch (Exception)
		{
		}
	}

	public void CreateEditorInstance(string title, string content = "", string? iconPath = null)
	{
		WebViewAPI MonacoTextEditor = new WebViewAPI
		{
			HorizontalAlignment = HorizontalAlignment.Stretch,
			VerticalAlignment = VerticalAlignment.Stretch,
			Visibility = Visibility.Hidden
		};
		string text = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "Velocity Ui", "Monaco Editor", "index.html");
		if (File.Exists(text))
		{
			MonacoTextEditor.Source = new Uri(text);
			if (MonacoTextEditor.Parent is Panel panel)
			{
				panel.Children.Remove(MonacoTextEditor);
			}
			else if (MonacoTextEditor.Parent is ContentControl contentControl)
			{
				contentControl.Content = null;
			}
			Grid contentGrid = new Grid
			{
				HorizontalAlignment = HorizontalAlignment.Stretch,
				VerticalAlignment = VerticalAlignment.Stretch,
				Opacity = 0.0
			};
			contentGrid.Children.Add(MonacoTextEditor);
			TabItem tabItem = new TabItem
			{
				Header = title,
				Content = contentGrid,
				Style = (TryFindResource("Tab") as Style),
				Tag = (string.IsNullOrEmpty(iconPath) ? "/Resource/FileImage/file_type_lua.png" : iconPath),
				HorizontalContentAlignment = HorizontalAlignment.Stretch,
				VerticalContentAlignment = VerticalAlignment.Stretch
			};
			TabCtrl.Items.Add(tabItem);
			TabCtrl.SelectedItem = tabItem;
			if (TabCtrl.Items.Count == 1)
			{
				Fade(EmptyStatePanel, 0.0);
			}
			tabItem.Loaded += async (object s, RoutedEventArgs e) =>
			{
				Button button = FindCloseButtonInTemplate(tabItem);
				if (button != null)
				{
					button.Click += async (object obj, RoutedEventArgs e2) =>
					{
						Grid grid = tabItem.Template.FindName("RootGrid", tabItem) as Grid;
						Task task = Task.CompletedTask;
						if (grid != null)
						{
							DoubleAnimation animation2 = new DoubleAnimation
							{
								To = -50.0,
								Duration = TimeSpan.FromSeconds(0.25),
								EasingFunction = new CubicEase
								{
									EasingMode = EasingMode.EaseInOut
								}
							};
							DoubleAnimation doubleAnimation = new DoubleAnimation
							{
								To = 0.0,
								Duration = TimeSpan.FromSeconds(0.25),
								EasingFunction = new CubicEase
								{
									EasingMode = EasingMode.EaseInOut
								}
							};
							TaskCompletionSource<bool> tcs = new TaskCompletionSource<bool>();
							doubleAnimation.Completed += (object? a, EventArgs b) =>
							{
								tcs.SetResult(result: true);
							};
							grid.RenderTransform = new TranslateTransform();
							grid.RenderTransform.BeginAnimation(TranslateTransform.XProperty, animation2);
							grid.BeginAnimation(UIElement.OpacityProperty, doubleAnimation);
							task = tcs.Task;
						}
						Grid contentGridLocal = tabItem.Content as Grid;
						Task task2 = Task.CompletedTask;
						if (contentGridLocal != null)
						{
							DoubleAnimation doubleAnimation2 = new DoubleAnimation
							{
								To = 0.0,
								Duration = TimeSpan.FromSeconds(0.25),
								EasingFunction = new CubicEase
								{
									EasingMode = EasingMode.EaseInOut
								}
							};
							TaskCompletionSource<bool> tcs2 = new TaskCompletionSource<bool>();
							doubleAnimation2.Completed += (object? a, EventArgs b) =>
							{
								tcs2.SetResult(result: true);
							};
							contentGridLocal.BeginAnimation(UIElement.OpacityProperty, doubleAnimation2);
							task2 = tcs2.Task;
						}
						InlineArray2<Task> buffer = default;
						buffer[0] = task;
						buffer[1] = task2;
						await Task.WhenAll(buffer);
						if (contentGridLocal != null)
						{
							WebViewAPI editor = contentGridLocal.Children.OfType<WebViewAPI>().FirstOrDefault();
							if (editor != null)
							{
								await editor.SetText("");
								editor.Visibility = Visibility.Hidden;
							}
						}
						TabCtrl.Items.Remove(tabItem);
						if (TabCtrl.Items.Count == 0)
						{
							await Fade(EmptyStatePanel, 1.0);
						}
					};
				}
				ContextMenu cm = tabItem.Template.FindName("TabContextMenu", tabItem) as ContextMenu;
				if (cm != null)
				{
					tabItem.ContextMenu = cm;
					cm.Opened += (object sender2, RoutedEventArgs args2) =>
					{
						RegisterContextMenuItems(cm, tabItem);
					};
				}
				TaskCompletionSource<bool> readyTcs = new TaskCompletionSource<bool>();
				EventHandler readyHandler = null;
				readyHandler = (object? obj, EventArgs args2) =>
				{
					_openedTabs.Add(tabItem);
					MonacoTextEditor.EditorReady -= readyHandler;
					readyTcs.SetResult(result: true);
				};
				MonacoTextEditor.EditorReady += readyHandler;
				await readyTcs.Task;
				await MonacoTextEditor.SetText(content);
				MonacoTextEditor.Visibility = Visibility.Visible;
				DoubleAnimation animation = new DoubleAnimation
				{
					From = 0.0,
					To = 1.0,
					Duration = TimeSpan.FromSeconds(0.25),
					EasingFunction = new CubicEase
					{
						EasingMode = EasingMode.EaseOut
					}
				};
				contentGrid.BeginAnimation(UIElement.OpacityProperty, animation);
			};
			tabItem.PreviewMouseRightButtonDown += (object s, MouseButtonEventArgs e) =>
			{
				e.Handled = true;
				if (tabItem.ContextMenu != null)
				{
					tabItem.ContextMenu.PlacementTarget = tabItem;
					tabItem.ContextMenu.Placement = PlacementMode.MousePoint;
					tabItem.ContextMenu.IsOpen = true;
				}
			};
		}
		else
		{
			ShowMessageBoxInGridAsync("Error", "Monaco HTML not found at: " + text, "Ok", null, "Resource/Msg/BoxType_Error.png");
		}
		void AttachHandler(MenuItem? item, string name)
		{
			if (item != null)
			{
				item.Click -= MenuItemClickHandler;
				item.Click += MenuItemClickHandler;
			}
		}
		async Task ExecuteTabScriptAsync(TabItem tab)
		{
			if (!Process.GetProcessesByName("RobloxPlayerBeta").Any((Process p) => !p.HasExited && velocityApi.IsAttached(p.Id)))
			{
				WriteToTerminal("Inject first!");
			}
			else if (tab.Content is Grid grid)
			{
				WebViewAPI webViewAPI = grid.Children.OfType<WebViewAPI>().FirstOrDefault();
				if (webViewAPI != null)
				{
					string text2 = await webViewAPI.GetText();
					if (!string.IsNullOrWhiteSpace(text2))
					{
						try
						{
							velocityApi.Execute(text2);
							WriteToTerminal("Script Executed");
							return;
						}
						catch (Exception ex)
						{
							WriteToTerminal("Failed to execute script: " + ex.Message);
							return;
						}
					}
					WriteToTerminal("No script to execute.");
				}
			}
		}
		static T? FindVisualChild<T>(DependencyObject parent, string name) where T : notnull, FrameworkElement
		{
			if (parent == null)
			{
				return null;
			}
			int childrenCount = VisualTreeHelper.GetChildrenCount(parent);
			for (int i = 0; i < childrenCount; i++)
			{
				DependencyObject child = VisualTreeHelper.GetChild(parent, i);
				if (child is T val && val.Name == name)
				{
					return val;
				}
				T val2 = FindVisualChild<T>(child, name);
				if (val2 != null)
				{
					return val2;
				}
			}
			return null;
		}
		async void MenuItemClickHandler(object sender2, RoutedEventArgs args2)
		{
			if (sender2 is MenuItem { Parent: ContextMenu parent } menuItem)
			{
				UIElement placementTarget = parent.PlacementTarget;
				TabItem tab = placementTarget as TabItem;
				if (tab != null && menuItem.Tag is string text2)
				{
					switch (text2)
					{
					case "CopyyTab":
					{
						string text3 = ((!((tab.Content as Grid)?.Children[0] is WebViewAPI webViewAPI)) ? "" : (await webViewAPI.GetText()));
						string content2 = text3;
						CreateEditorInstance("Copy of " + tab.Header.ToString(), content2, tab.Tag?.ToString());
						break;
					}
					case "CloseAllButThis":
					{
						MainWindow mainWindow = Application.Current.Windows.OfType<MainWindow>().FirstOrDefault();
						if (mainWindow?.MessageBoxSpawnParent == null)
						{
							if (MessageBox.Show($"Are you sure you want to close all other tabs except '{tab.Header}'?", "Close Other Tabs", MessageBoxButton.YesNo, MessageBoxImage.Exclamation) != MessageBoxResult.Yes)
							{
								break;
							}
						}
						else
						{
							MessageBoxStandard dialog = new MessageBoxStandard();
							Panel.SetZIndex(dialog, 999);
							mainWindow.MessageBoxSpawnParent.Children.Add(dialog);
							if (await dialog.ShowDialogAsync("Close Other Tabs", $"Are you sure you want to close all other tabs except '{tab.Header}'?", "Yes", "No", "Resource/Msg/BoxType_Warn.png") != VelocityLite.Controls.DialogResult.Yes)
							{
								mainWindow.MessageBoxSpawnParent.Children.Remove(dialog);
								break;
							}
							mainWindow.MessageBoxSpawnParent.Children.Remove(dialog);
						}
						foreach (TabItem item in (from TabItem t in TabCtrl.Items
							where t != tab
							select t).ToList())
						{
							TabCtrl.Items.Remove(item);
						}
						break;
					}
					case "RenameTab":
						ShowRenamePopup(tab);
						break;
					case "ExecuteTab":
						await ExecuteTabScriptAsync(tab);
						break;
					}
				}
			}
		}
		void RegisterContextMenuItems(ContextMenu cm, TabItem tab)
		{
			AttachHandler(FindVisualChild<MenuItem>((DependencyObject)(object)cm, "DuplicateMenuItem"), "DuplicateMenuItem");
			AttachHandler(FindVisualChild<MenuItem>((DependencyObject)(object)cm, "RenameMenuItem"), "RenameMenuItem");
			AttachHandler(FindVisualChild<MenuItem>((DependencyObject)(object)cm, "ExecuteMenuItem"), "ExecuteMenuItem");
			AttachHandler(FindVisualChild<MenuItem>((DependencyObject)(object)cm, "CloseOtherMenuItem"), "CloseOtherMenuItem");
		}
	}

	private void OkButton_Click(object sender, RoutedEventArgs e)
	{
		if (_tabToRename != null)
		{
			_tabToRename.Header = RenameTabTextBox.Text;
		}
		HideRenamePopup();
	}

	private void CancelButton_Click(object sender, RoutedEventArgs e)
	{
		HideRenamePopup();
	}

	private void ShowRenamePopup(TabItem tab)
	{
		_tabToRename = tab;
		RenameTabTextBox.Text = tab.Header?.ToString() ?? "";
		RenamePopup.Visibility = Visibility.Visible;
		AnimateRenamePopIn(CoreBorderRename);
		AnimateOpacity(ShadowBlockRenameTab, 0.5);
	}

	private async void HideRenamePopup()
	{
		AnimateRenamePopOut(CoreBorderRename);
		AnimateOpacity(ShadowBlockRenameTab, 0.0);
		_tabToRename = null;
		await Task.Delay(400);
		RenamePopup.Visibility = Visibility.Collapsed;
	}

	private Button? FindCloseButtonInTemplate(TabItem tabItem)
	{
		return tabItem.Template.FindName("CloseButton", tabItem) as Button;
	}

	private void CloseHandler(object sender, RoutedEventArgs e)
	{
		if (sender is Button { TemplatedParent: TabItem templatedParent })
		{
			RemoveTab(templatedParent);
		}
	}

	private async void RemoveTab(TabItem tabItem)
	{
		if (tabItem?.Content is Grid grid)
		{
			WebViewAPI editor = grid.Children.OfType<WebViewAPI>().FirstOrDefault();
			if (editor != null)
			{
				await editor.SetText("");
				editor.Visibility = Visibility.Hidden;
			}
		}
		TabCtrl.Items.Remove(tabItem);
	}

	private async Task EnsureMonacoEditorExtracted()
	{
		string targetDir = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "Velocity Ui", "Monaco Editor");
		if (Directory.Exists(targetDir) && Directory.EnumerateFileSystemEntries(targetDir).Any())
		{
			return;
		}
		Directory.CreateDirectory(targetDir);
		Assembly executingAssembly = Assembly.GetExecutingAssembly();
		using Stream zipStream = executingAssembly.GetManifestResourceStream("VelocityLite.Monaco Editor.zip");
		if (zipStream == null)
		{
			throw new FileNotFoundException("Embedded resource not found: VelocityLite.Monaco Editor.zip");
		}
		using ZipArchive zip = new ZipArchive(zipStream, ZipArchiveMode.Read);
		int totalFiles = Enumerable.Count(zip.Entries, (ZipArchiveEntry e) => !string.IsNullOrEmpty(e.Name));
		int currentFileIndex = 0;
		await SetSplashStatusAsync($"Extracting Monaco Editor... 0/{totalFiles} (0%)");
		foreach (ZipArchiveEntry entry in zip.Entries)
		{
			string destinationPath = Path.Combine(targetDir, entry.FullName);
			if (string.IsNullOrEmpty(entry.Name))
			{
				Directory.CreateDirectory(destinationPath);
				continue;
			}
			Directory.CreateDirectory(Path.GetDirectoryName(destinationPath));
			currentFileIndex++;
			int value = (int)((double)currentFileIndex / (double)totalFiles * 100.0);
			await SetSplashStatusAsync($"Extracting... {entry.FullName} {currentFileIndex}/{totalFiles} ({value}%)");
			entry.ExtractToFile(destinationPath, overwrite: true);
		}
		await SetSplashStatusAsync("Monaco Editor extraction complete.");
	}

	private async Task SaveTabsAsync()
	{
		if (!_appSettings.SaveScripts)
		{
			return;
		}
		List<SavedTab> list = await TabSessionManager.LoadAsync();
		Dictionary<string, SavedTab> existingTabsDict = new Dictionary<string, SavedTab>();
		foreach (SavedTab item in list)
		{
			if (!string.IsNullOrEmpty(item.Title))
			{
				existingTabsDict[item.Title] = item;
			}
		}
		List<SavedTab> tabsToSave = new List<SavedTab>();
		foreach (TabItem tab in (IEnumerable)TabCtrl.Items)
		{
			string title = tab.Header?.ToString() ?? "Untitled";
			SavedTab value;
			if (_openedTabs.Contains(tab))
			{
				string content = "";
				if (tab.Content is Grid grid)
				{
					WebViewAPI webViewAPI = grid.Children.OfType<WebViewAPI>().FirstOrDefault();
					if (webViewAPI != null)
					{
						content = await webViewAPI.GetText();
					}
				}
				tabsToSave.Add(new SavedTab
				{
					Title = title,
					IconPath = (tab.Tag?.ToString() ?? ""),
					Content = content
				});
			}
			else if (existingTabsDict.TryGetValue(title, out value))
			{
				tabsToSave.Add(value);
			}
			else
			{
				tabsToSave.Add(new SavedTab
				{
					Title = title,
					IconPath = (tab.Tag?.ToString() ?? ""),
					Content = ""
				});
			}
		}
		await TabSessionManager.SaveAsync(tabsToSave);
	}

	private async Task LoadTabsAsync()
	{
		if (!_appSettings.SaveScripts)
		{
			return;
		}
		foreach (SavedTab item in await TabSessionManager.LoadAsync())
		{
			CreateEditorInstance(item.Title ?? "Untitled", item.Content ?? "", item.IconPath);
		}
	}

	private Color? ShowWin32ColorPicker(Window owner, Color? initialColor = null)
	{
		int[] source = new int[16];
		nint handle = new WindowInteropHelper(owner).Handle;
		CHOOSECOLOR cc = new CHOOSECOLOR
		{
			lStructSize = Marshal.SizeOf<CHOOSECOLOR>(),
			hwndOwner = handle,
			lpCustColors = Marshal.AllocHGlobal(64),
			Flags = 3
		};
		Marshal.Copy(source, 0, cc.lpCustColors, 16);
		if (initialColor.HasValue)
		{
			Color value = initialColor.Value;
			cc.rgbResult = value.R | (value.G << 8) | (value.B << 16);
		}
		if (!ChooseColor(ref cc))
		{
			Marshal.FreeHGlobal(cc.lpCustColors);
			return null;
		}
		byte r = (byte)(cc.rgbResult & 0xFF);
		byte g = (byte)((cc.rgbResult >> 8) & 0xFF);
		byte b = (byte)((cc.rgbResult >> 16) & 0xFF);
		Marshal.FreeHGlobal(cc.lpCustColors);
		return Color.FromRgb(r, g, b);
	}

	protected override void OnSourceInitialized(EventArgs e)
	{
		base.OnSourceInitialized(e);
		if (_appSettings.ExtendedLogging)
		{
			WriteToTerminal("Patching Window..");
		}
		nint handle = new WindowInteropHelper(this).Handle;
		if (_appSettings.ExtendedLogging)
		{
			WriteToTerminal($"HWND ->: {handle}");
		}
		HwndSource.FromHwnd(handle)?.AddHook(WndProc);
		EnableDwmNonClientRendering(handle);
		int windowLong = GetWindowLong(handle, -16);
		windowLong |= 0xCF0000;
		SetWindowLong(handle, -16, windowLong);
		if (_appSettings.ExtendedLogging)
		{
			WriteToTerminal("HWND patched");
		}
	}

	protected override void OnContentRendered(EventArgs e)
	{
		base.OnContentRendered(e);
		nint handle = new WindowInteropHelper(this).Handle;
		if (_appSettings.ExtendedLogging)
		{
			WriteToTerminal("HWND_OnRendered triggered");
		}
		if (IsWindows11OrGreater())
		{
			SetWindowCornerPreference(handle);
		}
	}

	protected override void OnStateChanged(EventArgs e)
	{
		base.OnStateChanged(e);
		nint hwnd = new WindowInteropHelper(this).Handle;
		if (_appSettings.ExtendedLogging)
		{
			WriteToTerminal("HWND_StateChanged triggered");
		}
		if (IsWindows11OrGreater())
		{
			SetWindowCornerPreference(hwnd);
		}
		Task.Delay(50).ContinueWith((Task _) =>
		{
			((DispatcherObject)this).Dispatcher.Invoke((Action)(() =>
			{
				EnableDropShadow(hwnd);
			}));
		});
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
		structure.ptMinTrackSize.x = 750;
		structure.ptMinTrackSize.y = 498;
		Marshal.StructureToPtr(structure, lParam, fDeleteOld: true);
	}

	private void EnableDropShadow(nint hwnd)
	{
		int classLong = GetClassLong(hwnd, -26);
		classLong |= 0x20000;
		SetClassLong(hwnd, -26, classLong);
	}

	private bool SetExcludeFromCapture(nint hwnd, bool enable)
	{
		uint dwAffinity = (enable ? 17u : 0u);
		if (_appSettings.ExtendedLogging)
		{
			WriteToTerminal("Setting Window Affinity -> " + (enable ? "ALL" : "NONE"));
		}
		return SetWindowDisplayAffinity(hwnd, dwAffinity);
	}

	[DllImport("user32.dll")]
	private static extern bool SetWindowDisplayAffinity(nint hwnd, uint dwAffinity);

	[DllImport("user32.dll")]
	private static extern nint GetDC(nint hWnd);

	[DllImport("user32.dll")]
	private static extern int ReleaseDC(nint hWnd, nint hDC);

	[DllImport("gdi32.dll")]
	private static extern bool Rectangle(nint hdc, int left, int top, int right, int bottom);

	[DllImport("user32.dll")]
	private static extern int GetClassLong(nint hwnd, int nIndex);

	[DllImport("user32.dll")]
	private static extern int SetClassLong(nint hwnd, int nIndex, int dwNewLong);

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

	[DllImport("comdlg32.dll", CharSet = CharSet.Auto)]
	private static extern bool ChooseColor(ref CHOOSECOLOR cc);

	private void EnableDwmNonClientRendering(nint hwnd)
	{
		int attrValue = 2;
		DwmSetWindowAttribute(hwnd, 2, ref attrValue, 4);
	}

	[DebuggerNonUserCode]
	[GeneratedCode("PresentationBuildTasks", "10.0.9.0")]
	internal Delegate _CreateDelegate(Type delegateType, string handler)
	{
		return Delegate.CreateDelegate(delegateType, this, handler);
	}
}
