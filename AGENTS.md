# Agent Guide — laravelv/validation

Standalone validation package. No dependencies beyond the V stdlib (facade
needs `laravelv/laravel` in `.vmodules/laravelv/laravel`).

- Rules live in `validation.v` (`Validator.validate`); custom rules in
  `validation_custom.v` (`RuleRegistry`, `flatten_nested`).
- Unknown rule names are ignored by design (registries layer on top).
- Keep error strings stable (`validation: <field> <reason>`) — skeleton
  feature tests assert on them.
- Verify: `v vet . && v test .` (plus stock 0.5.3 loop before push).
