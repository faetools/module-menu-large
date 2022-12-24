$menu-color: #940000;
$menu-color-hover: #b4151b;
$menu-text-color: contrast($menu-color);

{{ if site.Params.skippostcss }}
$menu-text-color: white;
{{ end }}
