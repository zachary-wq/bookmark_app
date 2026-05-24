# 0001: Retain Inherited Authentication Baseline During M0

## Status

Noted on 2026-05-24.

## Context

`开发计划.md` sequences project initialization and quality setup in M0 before
authentication work in M1. When execution of M0 began, the repository baseline
already contained user/session migrations, authentication controllers, views, and
tests merged into `main`.

## Decision

M0 tasks retain those existing files unchanged and do not claim that M1 acceptance
has been performed. M0 changes are limited to project documentation, local setup,
and continuous verification.

## Consequences

- M0 validation may run pre-existing authentication tests as part of the full test
  suite.
- No new authentication, business model, API, or extension behavior is added in
  M0.
- Before further authentication work or M2 business modeling begins, the existing
  M1 behavior must be explicitly reviewed against the plan.
