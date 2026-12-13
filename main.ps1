Add-Type -AssemblyName PresentationFramework
Add-Type -AssemblyName PresentationCore
Add-Type -AssemblyName WindowsBase
[xml]$xaml = @"
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml" Width="270" Height="250" WindowStyle="None" AllowsTransparency="True" Background="Transparent" Topmost="True" ShowInTaskbar="False" ResizeMode="NoResize">
  <Canvas x:Name="RootCanvas" Background="Transparent">
    <Canvas.ContextMenu><ContextMenu><MenuItem Header="退出桌宠" x:Name="ExitItem"/></ContextMenu></Canvas.ContextMenu>
    <Ellipse Canvas.Left="12" Canvas.Top="158" Width="142" Height="53" Fill="#D9A56D" Stroke="#F1CC98" StrokeThickness="4"/>
    <Ellipse Canvas.Left="78" Canvas.Top="91" Width="135" Height="123" Fill="#D9A56D" Stroke="#F1CC98" StrokeThickness="4"/>
    <Ellipse Canvas.Left="100" Canvas.Top="119" Width="87" Height="82" Fill="#F1CC98"/>
    <Polygon Points="74,83 81,31 123,62" Fill="#D9A56D" Stroke="#F1CC98" StrokeThickness="4"/>
    <Polygon Points="158,60 202,28 207,87" Fill="#D9A56D" Stroke="#F1CC98" StrokeThickness="4"/>
    <Ellipse Canvas.Left="69" Canvas.Top="48" Width="143" Height="120" Fill="#D9A56D" Stroke="#F1CC98" StrokeThickness="4"/>
    <Ellipse Canvas.Left="83" Canvas.Top="99" Width="115" Height="62" Fill="#F1CC98"/>
    <Ellipse Canvas.Left="99" Canvas.Top="100" Width="28" Height="19" Fill="#B58A3C" Stroke="#65472F" StrokeThickness="2"/>
    <Ellipse Canvas.Left="155" Canvas.Top="100" Width="28" Height="19" Fill="#B58A3C" Stroke="#65472F" StrokeThickness="2"/>
    <Ellipse Canvas.Left="109" Canvas.Top="102" Width="8" Height="16" Fill="#211C18"/>
    <Ellipse Canvas.Left="165" Canvas.Top="102" Width="8" Height="16" Fill="#211C18"/>
    <Polygon Points="132,127 146,127 139,135" Fill="#8A5546"/>
    <TextBlock Canvas.Left="84" Canvas.Top="220" Width="120" TextAlignment="Center" FontSize="13" Foreground="#65472F" Text="双击摸摸我"/>
    <TextBlock x:Name="Heart" Canvas.Left="210" Canvas.Top="50" FontSize="25" Foreground="#E77D79" Text="♥" Visibility="Collapsed"/>
  </Canvas>
</Window>
"@
$reader = New-Object System.Xml.XmlNodeReader $xaml
$window = [Windows.Markup.XamlReader]::Load($reader)
$canvas = $window.Content
$canvas.ContextMenu.Items[0].Add_Click({ $window.Close() })
$canvas.Add_MouseLeftButtonDown({
    if ($_.ClickCount -ge 2) {
        $heart = $canvas.Children | Where-Object { $_ -is [System.Windows.Controls.TextBlock] -and $_.Text -eq '♥' } | Select-Object -First 1
        $heart.Visibility = 'Visible'
        $timer = New-Object System.Windows.Threading.DispatcherTimer
        $timer.Interval = [TimeSpan]::FromSeconds(1.4)
        $timer.Add_Tick({ $heart.Visibility = 'Collapsed'; $timer.Stop() })
        $timer.Start()
    } else { $window.DragMove() }
})
$window.ShowDialog() | Out-Null



