# k-storage-pager

K0662 · 分页文件 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

固定 4096 字节页，单页钉住、修改及原子整文件写回。仅用于小文件且要求外部独占。

## 架构与安装

公开接口与实现位于 [`storage_pager.k`](storage_pager.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import storage_pager;`：

```sh
k add kense-labs/k-storage-pager --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](storage_pager.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：四页与前后越界索引，额外检查末页截断。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
