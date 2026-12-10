# T-Joins

A formalization of T-joins in infinite graphs in Lean 4.

[![License: Apache 2.0](https://img.shields.io/badge/License-Apache_2.0-lightblue.svg)](https://opensource.org/licenses/Apache-2.0)
[![Website](https://img.shields.io/badge/Website-Visit-blue)](https://Louis-Le-Grand.github.io/T-Joins/)
[![Blueprint](https://github.com/Louis-Le-Grand/T-Joins/actions/workflows/blueprint.yml/badge.svg)](https://Louis-Le-Grand.github.io/T-Joins/blueprint/)
[![Documentation](https://github.com/Louis-Le-Grand/T-Joins/actions/workflows/docs.yml/badge.svg)](https://Louis-Le-Grand.github.io/T-Joins/docs/)
[![Lean Build](https://github.com/Louis-Le-Grand/T-Joins/actions/workflows/lean_action_ci.yml/badge.svg)](https://github.com/Louis-Le-Grand/T-Joins/actions/workflows/lean_action_ci.yml)

## About

This project aims to formalize fundamentals about T-Joins using Lean 4 and Mathlib. 
Currently the work focus finite simple undirected graph with and without Vote, but maybe extended to the infinit setting.

## Building the project

To build this project after [installing Lean](https://www.lean-lang.org/lean-get-started) and cloning this repository, follow these steps:

```Bash
cd equational_theories/
lake exe cache get
lake build
```