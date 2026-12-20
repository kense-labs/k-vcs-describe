# k-vcs-describe

K0934 · 版本描述生成 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Git 版本描述生成器，精确命中标签（distance==0）输出纯标签名，领先提交则拼接 <tag>-<dist>-g<short> 并按需追加 -dirty 后缀。

## 架构与安装

根门面 [`vcs_describe.k`](vcs_describe.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import vcs_describe;`：

```sh
k add kense-labs/k-vcs-describe --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](vcs_describe.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：标签合法性、领先提交距离 0..2、短哈希合法性与脏树标志共 32 组版本描述生成。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
