
## 安装

```bash
sudo apt install golang-go
```

## 常见用法

| 命令                           | 用途                                                    |
|--------------------------------|---------------------------------------------------------|
| `go version`                   | 查看 Go 版本                                            |
| `go help run`                  | 查看 `run` 的用法，换成其他子命令可查对应帮助           |
| `go run main.go hello world`   | 运行单个 Go 文件，并把 `hello` 和 `world` 传给程序      |
| `go run .`                     | 运行当前目录的 `main` 包                                |
| `go build -o app .`            | 将当前目录的 `main` 包编译成可执行文件 `app`            |
| `go test ./...`                | 运行当前目录及子目录中各包的测试                        |
| `go fmt ./...`                 | 格式化各包的 Go 源码                                    |
| `go mod init example.com/demo` | 初始化模块并生成 `go.mod`，把示例路径换成自己的模块路径 |
| `go mod tidy`                  | 补齐缺失的模块依赖，移除未使用的依赖                    |
| `go install 工具包路径@版本`   | 安装指定版本的命令行工具                                |

在模块目录下，`.` 表示当前目录的包，`./...` 包含当前目录及其子目录中的包。
