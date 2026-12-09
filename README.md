# laravelv/validation

[![CI](https://github.com/laravelv/validation/actions/workflows/ci.yml/badge.svg)](https://github.com/laravelv/validation/actions/workflows/ci.yml) [![Version](https://img.shields.io/github/v/tag/laravelv/validation)](https://github.com/laravelv/validation/releases)

Validation engine for Laravel V (`import laravelv.validation`). Composable
pipe rules, custom rule registry, nested validation. Analog: Laravel
`Validator`.

## Install

```sh
mkdir -p .vmodules/laravelv
git clone https://github.com/laravelv/validation .vmodules/laravelv/validation
git -C .vmodules/laravelv/validation checkout v0.6.0
# framework is also required:
git clone https://github.com/laravelv/laravel .vmodules/laravelv/laravel
git -C .vmodules/laravelv/laravel checkout v0.6.0
```

## Use

```v
import laravelv.validation

v := validation.new_validator()
data := v.validate({'title': 'hi'}, {'title': 'required|max:255'})!
mut r := validation.new_rule_registry()
r.register('shouty', fn (field string, value string, data map[string]string) ?string {
    return if value == value.to_upper() { none } else { '${field} must shout' }
})
```

Rules: `required | nullable | min:n | max:n | email | numeric | boolean |
url | in:a,b,c | same:other | different:other | confirmed | regex:pattern`.
Nested maps: `flatten_nested` + `validate_nested`. Facade:
`validation.app_validator(app)`.

## License

MIT — see [LICENSE](LICENSE).
