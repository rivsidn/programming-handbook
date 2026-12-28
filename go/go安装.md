# Go 安装

## 安装 Go

```bash
sudo apt install golang-go
```

## 验证安装

下面的程序会打印编译它的 Go 版本。

**main.go**

<!-- go-run: verify-install/main.go -->

```go
package main

import (
	"fmt"
	"runtime"
)

func main() {
	fmt.Println(runtime.Version())
}
```

将示例放在 `verify-install/main.go`，在示例顶层目录 `verify-install/` 运行。

```bash
go run main.go
```
