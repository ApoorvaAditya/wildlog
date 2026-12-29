# 1. Clean architecture with DDD layers

Status: accepted

## Context

The template must stay understandable and testable as features are added, and must let a feature change its storage or backend without touching its screens.

## Decision

Each feature has four layers: **domain** (entities, value objects, failures, repository interfaces; pure Dart), **application** (one use case per file), **data** (data sources, DTOs, repository implementations) and **presentation** (blocs, pages, widgets, routes). Dependencies point inward: presentation → application → domain ← data. Shared kernel types live in `packages/app_core`, implementations of its interfaces in `lib/infrastructure/`.

## Consequences

A feature costs more files than a single widget with a `setState`. In return each layer is tested on its own, domain code never imports Flutter, and replacing Hive, Dio or a backend only touches `data/`. A mason brick (`bricks/feature`) generates and wires a whole feature so the file count is not a burden.
