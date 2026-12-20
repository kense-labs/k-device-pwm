# k-device-pwm

K1130 · 脉宽调制接口 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

脉宽调制（PWM）控制器，约束占空比严格落在 0..period 之间并换算千分比占空比，拒绝禁用通道写入。

## 架构与安装

根门面 [`device_pwm.k`](device_pwm.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import device_pwm;`：

```sh
k add kense-labs/k-device-pwm --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](device_pwm.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：通道使能、周期 100 与占空比 -1..101 共 32 组 PWM 占空比设定。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
