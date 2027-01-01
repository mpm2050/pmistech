---
url: nodejs-p1-0000
title: node js
chapters:
  - nodejs
subtitle: yarn important commands
description: In this post We know about **yarn important commands**
categories:
  - nodejs
tags:
  - YARN
companies: []
date: 2014-08-25 12:00:00
lastmod: 2014-08-25 12:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

# Yarn – Important Commands

Yarn is a JavaScript package manager used to install, manage, and maintain project dependencies. It is an alternative to npm.

## 1. Installation and Version

| Command | Description |
|---|---|
| `npm install -g yarn` | Install Yarn globally |
| `yarn --version` | Display Yarn version |
| `yarn --help` | Display help |
| `yarn set version stable` | Update to the latest stable Yarn |

## 2. Project Management

| Command | Description |
|---|---|
| `yarn init` | Create a new project |
| `yarn init -y` | Initialize project with default settings |
| `yarn install` | Install all dependencies |
| `yarn` | Same as `yarn install` |
| `yarn install --frozen-lockfile` | Install using existing lockfile (Yarn Classic) |
| `yarn add <package>` | Install a package |
| `yarn add <package>@<version>` | Install a specific version |
| `yarn remove <package>` | Remove a package |
| `yarn upgrade` | Upgrade dependencies (Yarn Classic) |

## 3. Package Installation

| Command | Description |
|---|---|
| `yarn add react` | Install React |
| `yarn add angular` | Install Angular package |
| `yarn add typescript` | Install TypeScript |
| `yarn add axios` | Install Axios |
| `yarn add -D eslint` | Install as development dependency |
| `yarn add -P <package>` | Install as peer dependency |
| `yarn global add <package>` | Install globally (Yarn Classic) |

**Development dependencies:**
```bash
yarn add -D typescript
yarn add --dev eslint
```

## 4. Running Scripts

Suppose your `package.json` contains:

```json
{
  "scripts": {
    "start": "ng serve",
    "build": "ng build",
    "test": "ng test",
    "lint": "ng lint"
  }
}
```

Run these commands:

| Command | Description |
|---|---|
| `yarn start` | Start application |
| `yarn build` | Build application |
| `yarn test` | Execute tests |
| `yarn lint` | Run linting |
| `yarn run <script>` | Execute a custom script |

## 5. Dependency Management

| Command | Description |
|---|---|
| `yarn list` | List installed packages |
| `yarn info <package>` | Display package information |
| `yarn why <package>` | Find why a package is installed |
| `yarn outdated` | Show outdated packages |
| `yarn upgrade-interactive` | Interactively upgrade packages (Yarn Classic) |
| `yarn cache clean` | Clear Yarn cache |

## 6. Useful Commands for Troubleshooting

| Command | Description |
|---|---|
| `yarn cache clean` | Clear package cache |
| `yarn install --force` | Force package reinstallation |
| `yarn install --check-files` | Check installed files (Yarn Classic) |
| `yarn config list` | Display configuration |
| `yarn config get registry` | Display package registry |
| `yarn config set registry https://registry.npmjs.org` | Change package registry |

## 7. Yarn vs npm Commands

| npm | Yarn |
|---|---|
| `npm init` | `yarn init` |
| `npm install` | `yarn install` |
| `npm install express` | `yarn add express` |
| `npm uninstall express` | `yarn remove express` |
| `npm install -D typescript` | `yarn add -D typescript` |
| `npm run start` | `yarn start` |
| `npm run build` | `yarn build` |
| `npm list` | `yarn list` |
| `npm outdated` | `yarn outdated` |
| `npm cache clean --force` | `yarn cache clean` |

## 8. Important Yarn Files

| File | Purpose |
|---|---|
| `package.json` | Project configuration and dependencies |
| `yarn.lock` | Locks dependency versions |
| `.yarnrc.yml` | Yarn configuration (Modern Yarn) |
| `.yarn/` | Yarn-related files and cache (depending on configuration) |
| `node_modules/` | Installed packages (when using node-modules linker) |

## 9. Yarn Classic vs Modern Yarn

There are two major versions:

| Feature | Yarn Classic (v1) | Modern Yarn (v2+) |
|---|---|---|
| Version | 1.x | 2.x, 3.x, 4.x |
| Install | `yarn install` | `yarn install` |
| Add package | `yarn add express` | `yarn add express` |
| Remove package | `yarn remove express` | `yarn remove express` |
| Upgrade | `yarn upgrade` | `yarn up` |
| Global packages | Supported | Not supported in the same way |
| Configuration | `.yarnrc` | `.yarnrc.yml` |
| Lock file | `yarn.lock` | `yarn.lock` |

**My recommendation:** If you are working with Angular, React, or other JavaScript projects, learn these commands first:

```bash
yarn --version
yarn init -y
yarn install
yarn add <package>
yarn add -D <package>
yarn remove <package>
yarn start
yarn build
yarn upgrade
yarn cache clean
```

**Note:** Some commands differ between Yarn Classic (v1) and Modern Yarn (v2+). Always check your version using `yarn --version`.
