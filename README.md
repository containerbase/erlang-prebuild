# containerbase Erlang/OTP releases

[![build](https://github.com/containerbase/erlang-prebuild/actions/workflows/build-push.yml/badge.svg?branch=main)](https://github.com/containerbase/erlang-prebuild/actions/workflows/build-push.yml?query=branch%3Amain)
![GitHub release (latest SemVer)](https://img.shields.io/github/v/release/containerbase/erlang-prebuild)
![License: MIT](https://img.shields.io/github/license/containerbase/erlang-prebuild)

Prebuild Erlang/OTP releases used by [containerbase/base](https://github.com/containerbase/base).

**Note:** `v24.2.0` is first available version for Ubuntu 22.04 (`jammy`).
Ubuntu 24.04 (`noble`) only gets versions released since it was added.

## Local development

`mise install` installs Node.js, pnpm, jactionlint, shellcheck and zizmor, then `pnpm install --frozen-lockfile` installs the dependencies.

```bash
pnpm lint            # pnpm oxfmt-fix to fix the formatting
jactionlint          # the GitHub workflows
zizmor .github/      # security audit of the GitHub workflows
```

CI runs jactionlint and zizmor through mise in the `lint` job, and the commit hook runs them on staged workflow files.

Build the image

```bash
docker build -t builder --build-arg APT_PROXY=http://apt-proxy:3142 --build-arg DISTRO=jammy .
```

Test the image

```bash
docker run --rm -it -v ${PWD}/.cache:/cache -e DEBURG=true builder 3.0.0
```

`${PWD}/.cache` will contain packed releases after successful build.

Optional environment variables

| Name        | Description                                                  | Default   |
| ----------- | ------------------------------------------------------------ | --------- |
| `DISTRO`    | Set an ubuntu base distro, `jammy` and `noble` are supported | `jammy`   |
| `APT_PROXY` | Set an APT http proxy for installing build deps              | `<empty>` |
| `DEBUG`     | Show verbose php build output                                | `<empty>` |
