# fhir.experimental.template

An experimental FHIR IG template with a [just-the-docs](https://just-the-docs.com/) look:
a left sidebar for navigation, a top bar with search, a language selector and light and dark colour schemes.
It supports multilingual IGs (`i18n-lang`), RTL languages and translation notices.

The template is self-contained: it doesn't depend on another template. It includes the content of
`fhir2.base.template` 1.1.0 (build 20261209170542): its `config.json`, `scripts/`, `liquid/`,
`translations/` and the includes, layouts and assets that this template doesn't replace.
Changes to `fhir2.base.template` after that build don't reach this template unless they are copied in.

## Use it in an IG

In the IG's `ig.ini`:

```ini
template = fhir.experimental.template#current
```

To try local changes to the template, run `_installDev.bat` (Windows) or `./_installDev.sh`.
They copy the template into the local FHIR package cache as `fhir.experimental.template#dev`; then use:

```ini
template = fhir.experimental.template#dev
```

Run the install again after each change to the template.
The IG Publisher can't load a local template (`template = #folder`) from outside the IG's own folder.

The template contains scripts (the `scripts/` run by the IG Publisher, and `.js` files for the published pages),
so the first build asks you to trust it. Run the IG Publisher once with
`-trust-template fhir.experimental.template`; the choice is recorded in `~/.fhir/fhir-settings.json`.

## Repository layout

The layout follows [ig-template-base2](https://github.com/HL7/ig-template-base2):

| Path | Content |
|---|---|
| `package/package.json` | The package id, version and description |
| `config.json` | The template's configuration for the IG Publisher (scripts, extra pages, formats) |
| `config/`, `content/`, `includes/`, `layouts/`, `liquid/`, `data/` | The Jekyll configuration, assets, page includes, layouts and Liquid narratives |
| `scripts/` | The ant script and XSLTs the IG Publisher runs while it builds an IG |
| `translations/` | The template's own strings in each language |
| `_installDev.bat`, `_installDev.sh` | Install the template in the local package cache as `#dev` |
| `STYLING-GUIDE.md` | How the styles are organised and how to change them |

The repository holds only the template; test it with any IG that uses `fhir.experimental.template#dev`.

## Status

Experimental: the package id and the content can still change.
