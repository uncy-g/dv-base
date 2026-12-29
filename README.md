# dv-base

Common foundation, bootstrap and deployment conventions for the daVinci
(DV-*) appliance family.

## Purpose

`dv-base` provides the common operating environment and conventions upon
which all DV components are built.

It establishes a consistent foundation across physical and virtual
appliance deployments, avoiding duplication of common installation and
operational functionality.

## Responsibilities

The base component is responsible for:

- Validating the supported operating system.
- Establishing common filesystem conventions.
- Providing shared libraries and utilities.
- Establishing common configuration handling.
- Defining common ownership and permission conventions.
- Establishing logging and operational conventions.

Application-specific services and dependencies belong to their respective
components, not `dv-base`.

## Platform

Initial supported platform:

- Debian GNU/Linux 13 (Trixie)
- x86_64 and other architectures supported by Debian, subject to component
  requirements.

## Installation layout

Installed software:

    /opt/dv/dvbase/

Shared operational state:

    /var/opt/dv/

Shared logs:

    /var/log/dv/

Build definitions and tooling:

    /opt/dv/build/dv-build

Individual DV components are installed in their own directories under
`/opt/dv/`, using their component names.

## Source structure

    dv-base/
    ├── README.md
    ├── .gitignore
    ├── install.sh
    ├── bin/
    ├── sbin/
    ├── lib/
    ├── etc/
    └── docs/

## Configuration

Sample configuration is maintained in the source repository.

Live configuration is maintained in the installed component directory.
Installation and upgrade procedures must preserve existing live
configuration.

## Design principles

- Keep the foundation small.
- Keep component responsibilities separate.
- Make installation repeatable.
- Do not overwrite deployment-specific configuration.
- Keep source, installed software, configuration and operational state
  separate.
- Avoid introducing infrastructure dependencies without a demonstrated need.
