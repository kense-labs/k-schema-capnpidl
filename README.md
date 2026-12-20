# k-schema-capnpidl

K0395 · 对象模式生成 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Cap'n Proto 对象模式解析与布局生成器，严格核验字段序号 @0, @1, ..., @(N-1) 连续无间隙且不重复，计算数据字与指针槽位。

## 架构与安装

根门面 [`schema_capnpidl.k`](schema_capnpidl.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import schema_capnpidl;`：

```sh
k add kense-labs/k-schema-capnpidl --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](schema_capnpidl.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：覆盖连续序号、跳号间隙、重复序号与未闭合结构体共 32 组样本。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
