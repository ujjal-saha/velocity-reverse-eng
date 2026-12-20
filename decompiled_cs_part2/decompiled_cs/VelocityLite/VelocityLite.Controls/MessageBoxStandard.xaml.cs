using System;
using System.Linq;
using System.Threading.Tasks;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Markup;
using System.Windows.Media;
using System.Windows.Media.Animation;
using System.Windows.Media.Imaging;

namespace VelocityLite.Controls;

public partial class MessageBoxStandard : UserControl, IComponentConnector
{
	private TaskCompletionSource<DialogResult>? _tcs;

	public string InputText => InputBox.Text;

	public MessageBoxStandard()
	{
		InitializeComponent();
		PrimaryButton.Click += PrimaryButton_Click;
		SecondaryButton.Click += SecondaryButton_Click;
	}

	public Task<DialogResult> ShowDialogAsync(string title, string description, string yesText = "Yes", string noText = "No", string? iconPath = null, bool showInput = false, string inputDefaultText = "")
	{
		_tcs = new TaskCompletionSource<DialogResult>();
		TitleText.Text = title;
		SubtitleText.Text = description;
		PrimaryButton.Content = yesText;
		InputPanel.Visibility = ((!showInput) ? Visibility.Collapsed : Visibility.Visible);
		if (showInput)
		{
			InputBox.Text = inputDefaultText;
			InputBox.Focus();
			InputBox.CaretIndex = InputBox.Text.Length;
		}
		SecondaryButton.Visibility = (string.IsNullOrEmpty(noText) ? Visibility.Collapsed : Visibility.Visible);
		if (!string.IsNullOrEmpty(noText))
		{
			SecondaryButton.Content = noText;
		}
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
		if (OverlayBackground.Visibility != Visibility.Visible)
		{
			OverlayBackground.Visibility = Visibility.Visible;
			AnimateBackgroundFade(OverlayBackground, 0.0, 0.5);
		}
		AnimatePopIn(DialogBorder);
		return _tcs.Task;
	}

	private void HideDialog(DialogResult result)
	{
		AnimatePopOut(DialogBorder);
		AnimateBackgroundFade(OverlayBackground, OverlayBackground.Opacity, 0.0, () =>
		{
			Visibility = Visibility.Collapsed;
			_tcs?.TrySetResult(result);
			if (Parent is Panel panel)
			{
				panel.Children.Remove(this);
				if (!panel.Children.OfType<MessageBoxStandard>().Any())
				{
					OverlayBackground.Visibility = Visibility.Collapsed;
				}
			}
		});
	}

	private void PrimaryButton_Click(object sender, RoutedEventArgs e)
	{
		HideDialog(DialogResult.Yes);
	}

	private void SecondaryButton_Click(object sender, RoutedEventArgs e)
	{
		HideDialog(DialogResult.No);
	}

	private void AnimatePopIn(UIElement element, int durationMs = 180)
	{
		element.Visibility = Visibility.Visible;
		ScaleTransform scaleTransform = element.RenderTransform as ScaleTransform;
		if (scaleTransform == null)
		{
			scaleTransform = (ScaleTransform)(element.RenderTransform = new ScaleTransform(0.94, 0.94));
		}
		element.Opacity = 0.0;
		QuinticEase easingFunction = new QuinticEase
		{
			EasingMode = EasingMode.EaseOut
		};
		scaleTransform.BeginAnimation(ScaleTransform.ScaleXProperty, new DoubleAnimation(0.94, 1.0, TimeSpan.FromMilliseconds(durationMs))
		{
			EasingFunction = easingFunction
		});
		scaleTransform.BeginAnimation(ScaleTransform.ScaleYProperty, new DoubleAnimation(0.94, 1.0, TimeSpan.FromMilliseconds(durationMs))
		{
			EasingFunction = easingFunction
		});
		element.BeginAnimation(UIElement.OpacityProperty, new DoubleAnimation(0.0, 1.0, TimeSpan.FromMilliseconds(durationMs)));
	}

	private void AnimatePopOut(UIElement element, int durationMs = 180)
	{
		ScaleTransform scaleTransform = element.RenderTransform as ScaleTransform;
		if (scaleTransform == null)
		{
			scaleTransform = (ScaleTransform)(element.RenderTransform = new ScaleTransform(1.0, 1.0));
		}
		QuinticEase easingFunction = new QuinticEase
		{
			EasingMode = EasingMode.EaseIn
		};
		scaleTransform.BeginAnimation(ScaleTransform.ScaleXProperty, new DoubleAnimation(1.0, 0.94, TimeSpan.FromMilliseconds(durationMs))
		{
			EasingFunction = easingFunction
		});
		scaleTransform.BeginAnimation(ScaleTransform.ScaleYProperty, new DoubleAnimation(1.0, 0.94, TimeSpan.FromMilliseconds(durationMs))
		{
			EasingFunction = easingFunction
		});
		DoubleAnimation doubleAnimation = new DoubleAnimation(1.0, 0.0, TimeSpan.FromMilliseconds(durationMs))
		{
			EasingFunction = easingFunction
		};
		doubleAnimation.Completed += (object? s, EventArgs e) =>
		{
			element.Visibility = Visibility.Collapsed;
		};
		element.BeginAnimation(UIElement.OpacityProperty, doubleAnimation);
	}

	private void AnimateBackgroundFade(UIElement element, double from, double to, Action? onComplete = null, int durationMs = 300)
	{
		DoubleAnimation doubleAnimation = new DoubleAnimation(from, to, TimeSpan.FromMilliseconds(durationMs))
		{
			EasingFunction = new QuadraticEase
			{
				EasingMode = EasingMode.EaseOut
			}
		};
		if (onComplete != null)
		{
			doubleAnimation.Completed += (object? s, EventArgs e) =>
			{
				onComplete();
			};
		}
		element.BeginAnimation(UIElement.OpacityProperty, doubleAnimation);
	}
}
