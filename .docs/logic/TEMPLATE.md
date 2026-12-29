# Logic Specification: <Area or Calculation Name>

- **Owner Module**: `<path to owning domain/service file>`
- **Source / Standard**: `<user requirement, PRD section, or external standard/regulation>`
- **Updated**: `YYYY-MM-DD`

## 1. Purpose and Invariants

State what this rule decides or calculates and list invariants that must always hold.

## 2. Inputs and Types

| Input | Type / Unit | Constraints |
| --- | --- | --- |
| `<field>` | `<type and unit, e.g. integer minor units>` | `<bounds or validation rule>` |

## 3. Calculation or State Transition Rules

1. `<Exact formula, rounding rule, or allowed state transition>`
2. `<Fallback or rejection rule for missing, zero, or out-of-range values>`

## 4. Edge Cases and Examples

| Case | Input | Expected Output |
| --- | --- | --- |
| `<normal case>` | `<values>` | `<result>` |
| `<boundary or rejection case>` | `<values>` | `<result or typed error>` |

## 5. Verification

List the exact test files that verify this specification.
