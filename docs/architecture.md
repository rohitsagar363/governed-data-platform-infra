# Architecture notes

## Design goal

Provide a public Terraform example that proves environment management and operational discipline without requiring a full enterprise account footprint.

## Key choices

1. Separate overlays for `dev`, `stage`, and `prod`.
2. Reusable modules for storage, IAM, and observability.
3. Mandatory tagging and predictable naming via a shared context module.
4. Security defaults built into modules instead of left to environment authors.

## Tradeoffs

- This repo favors clarity over full production breadth.
- It does not yet model networking or Lake Formation.
- It is still valuable because the structure is realistic and directly extensible.
