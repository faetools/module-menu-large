Import the module in the site's configuration, with module-css-bundler, which bundles its styles:

```yaml
module:
  imports:
    - path: github.com/faetools/module-menu-large
    - path: github.com/faetools/module-css-bundler
```

Render `head/css` of module-css-bundler in the page's head, and the menu in its body:

```go-html-template
{{ partial "menu" . }}
```

It shows the site's `main` menu. An entry's `post` is its description, on large screens only. In the front matter of a page:

```yaml
menu:
  main:
    identifier: start
    name: Start Here
    post: For those who are new
```

An entry with children needs an `identifier`.

On a site in several languages, each needs a `label`, which the switch shows, translated where `i18n` has it:

```yaml
languages:
  en:
    label: English
  de:
    label: German
```

The colors are parameters, for the whole site or for a language:

```yaml
params:
  style:
    menu:
      color: '#940000'
      colorHover: '#b4151b'
      colorBorder: '#930000'
      colorText: white # by default, whatever contrasts with color
```
