// we need to have sufficient specificity
.menu  {

	// get the depth of the menu
	{{ $depth := partial "menu-depth" site.Menus.main }}

	// if it is multilingual, we have a depth of at least 1
	// for the language toggle
	{{ if site.IsMultiLingual }}
		{{ $depth = $depth | math.Max 1 }}
	{{ end }}

	{{ range (seq $depth) }}
	.sub-menu {

		// create padding for submenus as deep as required
		a {
			padding-left: 1.2rem;;
		}

		{{ if ne $depth . }}
		// shift each sub-submenu 20rem to the right
		li:hover>.sub-menu,
		.sub-menu:hover {
			left: {{ mul . 20 }}rem;
		}
		{{ end }}
	{{ end }}

	// close the brackets
	{{ range (seq $depth) }}
	}
	{{ end }}
}
