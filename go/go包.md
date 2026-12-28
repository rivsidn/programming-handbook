# Go 包

Go 语言中，包基于路径.

- 一个目录下一个包(不允许包含多个)，同一个包可以包含多个文件.
  同一个包下的多个文件之间变量可以相互引用.
- 一个包不允许存在多个目录下

## 包导入方式


```go

//常规导入
import "fmt"

//别名导入，针对于package 重名的情况
import alias_name "package"

//. 导入，可以直接使用，无需前缀
. import "package"

```

## 同包跨文件调用

### 目录结构

```text
same-package/
├── main.go
└── output.go
```

### 示例代码

**main.go** 文件.

<!-- go-run: same-package/main.go -->

```go
package main

func main() {
	output()
}
```

**output.go** 文件.

<!-- go-run: same-package/output.go -->

```go
package main

import "fmt"

func output() {
	fmt.Println("nihao")
}
```


### 运行命令

在 `same-package/` 运行，输出 `nihao`。

```bash
go run main.go output.go
```

## 同模块子包导入

### 目录结构

```text
shop/
├── main.go          # package main
└── price/
    ├── total.go     # package price
    └── discount.go  # package price
```

### 示例代码

`total.go` 和 `discount.go` 同属 `price` 包，因此 `Total` 可以直接调用另一个文件定义的 `discount`。

**price/total.go** 文件.

<!-- go-run: shop/price/total.go -->

```go
package price

func Total(amount int) int {
	return amount - discount(amount)
}
```

**price/discount.go** 文件.

<!-- go-run: shop/price/discount.go -->

```go
package price

func discount(amount int) int {
	return amount / 10
}
```

**main.go** 文件.

<!-- go-run: shop/main.go -->

```go
package main

import (
	"fmt"

	"example.com/shop/price"
)

func main() {
	fmt.Println(price.Total(100))
}
```


### 运行命令

在 `shop/` 目录执行以下命令。已有 `go.mod` 时，跳过 `go mod init`。

```bash
go mod init example.com/shop
go run .
```

输出 `90`。


## 导入第三方包

使用第三方包 `github.com/google/go-cmp/cmp` 比较两个切片的内容。

### 示例代码

**main.go** 文件.

<!-- go-run: compare-demo/main.go -->

```go
package main

import (
	"fmt"

	"github.com/google/go-cmp/cmp"
)

func main() {
	a := []int{1, 2, 3}
	b := []int{1, 2, 3}

	fmt.Println(cmp.Equal(a, b))
}
```


### 运行命令

在 `compare-demo/` 执行以下命令。已有 `go.mod` 时，跳过 `go mod init`。

```bash
go mod init example/m
go mod tidy
go run .
```

输出 `true`。
