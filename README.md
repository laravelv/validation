# laravel-v/validation

Validation engine for Laravel V (`import validation`). Composable pipe rules,
custom rule registry, nested validation. Analog: Laravel `Validator`.

## Install

```sh
mkdir -p .vmodules
git clone https://github.com/laravel-v/validation .vmodules/validation
git -C .vmodules/validation checkout v0.1.0
# framework is also required:
git clone https://github.com/laravel-v/framework .vmodules/laravel
git -C .vmodules/laravel checkout v0.1.0
```

## Use

```v
import validation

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
