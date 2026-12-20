using System;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Media;
using System.Windows.Media.Animation;

namespace VelocityLite;

public class AnimatedTabPanel : Panel
{
	protected override Size MeasureOverride(Size availableSize)
	{
		//IL_002f: Unknown result type (might be due to invalid IL or missing references)
		//IL_0037: Unknown result type (might be due to invalid IL or missing references)
		//IL_003c: Unknown result type (might be due to invalid IL or missing references)
		//IL_0049: Unknown result type (might be due to invalid IL or missing references)
		//IL_004e: Unknown result type (might be due to invalid IL or missing references)
		//IL_0094: Unknown result type (might be due to invalid IL or missing references)
		double num = 0.0;
		double num2 = 0.0;
		foreach (UIElement internalChild in InternalChildren)
		{
			internalChild.Measure(availableSize);
			double num3 = num;
			Size desiredSize = internalChild.DesiredSize;
			num = num3 + desiredSize.Width;
			double val = num2;
			desiredSize = internalChild.DesiredSize;
			num2 = Math.Max(val, desiredSize.Height);
		}
		return new Size(double.IsInfinity(availableSize.Width) ? num : availableSize.Width, num2);
	}

	protected override Size ArrangeOverride(Size finalSize)
	{
		//IL_0028: Unknown result type (might be due to invalid IL or missing references)
		//IL_002d: Unknown result type (might be due to invalid IL or missing references)
		//IL_00be: Unknown result type (might be due to invalid IL or missing references)
		//IL_00ed: Unknown result type (might be due to invalid IL or missing references)
		double num = 0.0;
		foreach (UIElement internalChild in InternalChildren)
		{
			Size desiredSize = internalChild.DesiredSize;
			double width = desiredSize.Width;
			TranslateTransform translateTransform = internalChild.RenderTransform as TranslateTransform;
			if (translateTransform == null)
			{
				translateTransform = (TranslateTransform)(internalChild.RenderTransform = new TranslateTransform());
			}
			DoubleAnimation animation = new DoubleAnimation
			{
				To = num,
				Duration = TimeSpan.FromSeconds(0.25),
				EasingFunction = new CubicEase
				{
					EasingMode = EasingMode.EaseOut
				}
			};
			translateTransform.BeginAnimation(TranslateTransform.XProperty, animation);
			internalChild.Arrange(new Rect(0.0, 0.0, width, finalSize.Height));
			num += width;
		}
		return finalSize;
	}
}
