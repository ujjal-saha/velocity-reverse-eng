using System.Windows;
using System.Windows.Controls;

namespace VelocityLite;

public class EditorTabControl : TabControl
{
	public event RoutedEventHandler? AddTabClicked;

	public override void OnApplyTemplate()
	{
		base.OnApplyTemplate();
		if (GetTemplateChild("AddTabButton") is Button button)
		{
			button.Click += (object s, RoutedEventArgs e) =>
			{
				AddTabClicked?.Invoke(this, e);
			};
		}
	}
}
