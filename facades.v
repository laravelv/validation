module validation

import laravel

// app_validator resolves the shared Validator from the container.
// Bind it in a provider: `app.bind[validation.Validator](validation.new_validator())`.
pub fn app_validator(app &laravel.Application) &Validator {
	return app.make[Validator]()
}
