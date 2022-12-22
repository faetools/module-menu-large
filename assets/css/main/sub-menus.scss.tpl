// we need to have sufficient specificity
.nav-primary .menu  {

	// get the depth of the menu
	{{ $depth := partial "menu-depth" site.Menus.main }}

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
