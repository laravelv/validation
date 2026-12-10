module validation

fn test_required_and_max() {
	v := new_validator()
	out := v.validate({
		'title': 'hello'
	}, {
		'title': 'required|max:255'
	}) or { panic(err) }
	assert out['title'] == 'hello'
	if _ := v.validate({
		'title': ''
	}, {
		'title': 'required'
	}) {
		assert false, 'empty title must fail required'
	}
	if _ := v.validate({
		'title': 'toolong'
	}, {
		'title': 'max:3'
	}) {
		assert false, 'over-limit title must fail max'
	}
}

fn shouty(field string, value string, data map[string]string) ?string {
	_ = data
	if value != value.to_upper() {
		return '${field} must shout'
	}
	return none
}

fn test_custom_rule_and_nested() {
	mut r := new_rule_registry()
	assert !r.has('shouty')
	r.register('shouty', shouty)
	assert r.has('shouty')
	out := r.validate({
		'name': 'V'
	}, {
		'name': 'required'
	}, {
		'name': 'shouty'
	}) or {
		panic(err)
	}
	assert out['name'] == 'V'
	if _ := r.validate({
		'name': 'quiet'
	}, {
		'name': 'required'
	}, {
		'name': 'shouty'
	}) {
		assert false, 'lowercase must fail shouty'
	}
	flat := flatten_nested({
		'user': {
			'email': 'a@x.io'
		}
	})
	assert flat['user.email'] == 'a@x.io'
}

struct NamedThing {
	name string
}

fn (n NamedThing) validate() ! {
	if n.name == '' {
		return error('validation: name is required')
	}
}

fn test_validatable_interface() {
	ok := NamedThing{'x'}
	ok.validate() or { panic(err) }
	mut failed := false
	NamedThing{''}.validate() or { failed = true }
	assert failed
}
