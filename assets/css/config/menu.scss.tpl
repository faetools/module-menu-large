{{ with site.Params.style.menu }}
$menu-color: {{ .color }};
$menu-color-hover: {{ .colorhover }};
$menu-color-border: {{ .colorborder }};
$menu-color-text: {{ .colortext | default "contrast($menu-color)" }};
{{ end }}
