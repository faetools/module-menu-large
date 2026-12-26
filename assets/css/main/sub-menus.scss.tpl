// we need to have sufficient specificity
.menu  {

	// get the depth of the menu
	{{ $depth := partial "menu-depth" site.Menus.main }}

	// if it is multilingual, we have a depth of at least 1
	// for the language toggle
	{{ if hugo.IsMultilingual }}
		{{ $depth = $depth | math.Max 1 }}
	{{ end }}

	// create padding for submenus as deep as required
	{{ range (seq $depth) }}
	.sub-menu {
		a {
			padding-left: {{ mul . 20 }}px;
		}
	{{ end }}

	// close the brackets
	{{ range (seq $depth) }}
	}
	{{ end }}
}
