# Coseedo CLI for Homebrew

支持 macOS（Apple 芯片）和 Linux（x86_64，glibc 2.28 或更高）。无需另装 Node.js。

## 安装

```sh
brew tap emma-alpha/coseedo
brew install coseedo
coseedo --version
```

首次运行需要引擎的命令时，CLI 会自动安装引擎。要立即安装引擎，请运行 `coseedo update`。
如果也装了其他版本，使用 `type -a coseedo` 查看当前终端优先使用哪个命令。

## 升级

```sh
coseedo update --check
brew upgrade coseedo
coseedo update
```

第一条命令只检查版本。Homebrew 管理 CLI，`coseedo update` 只更新用户目录里的兼容引擎。

## 卸载

```sh
brew uninstall coseedo
brew untap emma-alpha/coseedo
```

卸载不会删除用户目录里的引擎、登录信息和会话。
