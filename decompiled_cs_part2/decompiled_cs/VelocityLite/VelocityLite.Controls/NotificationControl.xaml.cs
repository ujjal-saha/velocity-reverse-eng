using System;
using System.Diagnostics;
using System.Text.RegularExpressions;
using System.Threading;
using System.Threading.Tasks;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Markup;
using System.Windows.Media;
using System.Windows.Media.Animation;
using System.Windows.Media.Imaging;

namespace VelocityLite.Controls;

public partial class NotificationControl : UserControl, IComponentConnector
{
	private CancellationTokenSource? _lifetimeCts;

	private int _remainingMs;

	private bool _isHovered;

	private static readonly Regex LinkRegex = new Regex("\\[(?<text>[^\\]]+)\\]\\((?<url>[^)]+)\\)", RegexOptions.Compiled);

	public NotificationControl()
	{
		InitializeComponent();
		MouseEnter += (object _, MouseEventArgs _) =>
		{
			PauseLifetime();
		};
		MouseLeave += (object _, MouseEventArgs _) =>
		{
			ResumeLifetime();
		};
	}

	public async Task ShowAsync(string title, string description, string? iconPath = null, int durationMs = 5000)
	{
		TitleText.Text = title;
		SetDescriptionWithLinks(description);
		if (!string.IsNullOrEmpty(iconPath))
		{
			try
			{
				IconImage.Source = new BitmapImage(new Uri("pack://application:,,,/" + iconPath, UriKind.Absolute));
				IconImage.Visibility = Visibility.Visible;
			}
			catch
			{
				IconImage.Visibility = Visibility.Collapsed;
			}
		}
		else
		{
			IconImage.Visibility = Visibility.Collapsed;
		}
		Visibility = Visibility.Visible;
		CubicEase easingFunction = new CubicEase
		{
			EasingMode = EasingMode.EaseInOut
		};
		TranslateTransform.BeginAnimation(TranslateTransform.XProperty, new DoubleAnimation(380.0, 0.0, TimeSpan.FromMilliseconds(400L))
		{
			EasingFunction = easingFunction
		});
		RootBorder.BeginAnimation(UIElement.OpacityProperty, new DoubleAnimation(0.0, 1.0, TimeSpan.FromMilliseconds(350L))
		{
			EasingFunction = easingFunction
		});
		_remainingMs = durationMs;
		_lifetimeCts = new CancellationTokenSource();
		await RunLifetimeAsync(_lifetimeCts.Token);
	}

	private void SetDescriptionWithLinks(string text)
	{
		DescriptionText.Inlines.Clear();
		int num = 0;
		foreach (Match item in LinkRegex.Matches(text))
		{
			if (item.Index > num)
			{
				DescriptionText.Inlines.Add(new Run(text.Substring(num, item.Index - num)));
			}
			string value = item.Groups["text"].Value;
			string linkUrl = item.Groups["url"].Value;
			Hyperlink hyperlink = new Hyperlink(new Run(value))
			{
				NavigateUri = (Uri.TryCreate(linkUrl, UriKind.Absolute, out Uri result) ? result : null),
				Foreground = Brushes.DeepSkyBlue,
				Cursor = Cursors.Hand,
				ToolTip = linkUrl
			};
			hyperlink.Click += (object _, RoutedEventArgs _) =>
			{
				try
				{
					Process.Start(new ProcessStartInfo
					{
						FileName = linkUrl,
						UseShellExecute = true
					});
				}
				catch
				{
				}
			};
			DescriptionText.Inlines.Add(hyperlink);
			num = item.Index + item.Length;
		}
		if (num < text.Length)
		{
			DescriptionText.Inlines.Add(new Run(text.Substring(num)));
		}
	}

	private async Task RunLifetimeAsync(CancellationToken token)
	{
		_ = 1;
		try
		{
			while (_remainingMs > 0)
			{
				await Task.Delay(50, token);
				if (!_isHovered)
				{
					_remainingMs -= 50;
				}
			}
			await HideAsync();
		}
		catch (TaskCanceledException)
		{
		}
	}

	private void PauseLifetime()
	{
		_isHovered = true;
	}

	private void ResumeLifetime()
	{
		_isHovered = false;
	}

	private async void CloseButton_Click(object sender, RoutedEventArgs e)
	{
		await HideAsync();
	}

	public void AnimateToOffset(double yOffset)
	{
		CubicEase easingFunction = new CubicEase
		{
			EasingMode = EasingMode.EaseOut
		};
		DoubleAnimation animation = new DoubleAnimation
		{
			To = yOffset,
			Duration = TimeSpan.FromMilliseconds(260L),
			EasingFunction = easingFunction
		};
		TranslateTransform.BeginAnimation(TranslateTransform.YProperty, animation);
	}

	private async Task HideAsync()
	{
		CubicEase easingFunction = new CubicEase
		{
			EasingMode = EasingMode.EaseInOut
		};
		DoubleAnimation animation = new DoubleAnimation
		{
			From = 0.0,
			To = 380.0,
			Duration = TimeSpan.FromMilliseconds(350L),
			EasingFunction = easingFunction
		};
		DoubleAnimation animation2 = new DoubleAnimation(1.0, 0.0, TimeSpan.FromMilliseconds(300L))
		{
			EasingFunction = easingFunction
		};
		TranslateTransform.BeginAnimation(TranslateTransform.XProperty, animation);
		RootBorder.BeginAnimation(UIElement.OpacityProperty, animation2);
		await Task.Delay(350);
		Visibility = Visibility.Collapsed;
		if (Parent is Panel panel)
		{
			panel.Children.Remove(this);
		}
	}
}
