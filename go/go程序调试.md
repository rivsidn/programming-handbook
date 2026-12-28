# Go 程序调试

## 安装 Delve

```bash
# 设置模块代理
go env -w GOPROXY=https://goproxy.cn,direct
# 安装
go install github.com/go-delve/delve/cmd/dlv@latest
```

## 调试流程

### 启动调试

在待调试程序的顶层目录运行。

```bash
dlv debug .
```

### 断点与继续执行

| 命令        | 说明     |
|-------------|----------|
| b main.main | 设置断点 |
| c           | 继续执行 |


