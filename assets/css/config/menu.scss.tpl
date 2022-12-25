$menu-color: #940000;
$menu-color-hover: #b4151b; // a big lighter than the menu color
$menu-border-color: #930000;
$menu-text-color: contrast($menu-color);

{{ if site.Params.skippostcss }}
$menu-text-color: white;
{{ end }}
