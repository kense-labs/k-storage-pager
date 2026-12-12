# k-storage-pager

K 语言的分页文件库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

固定 4096 字节页，单页钉住、修改及原子整文件写回。仅用于小文件且要求外部独占。

## 使用

```k
import storage_pager from "kense-labs/k-storage-pager@main";
```

[实际接口](storage_pager.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为四页与前后越界索引，额外检查末页截断。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
