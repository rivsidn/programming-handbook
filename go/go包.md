
Go 语言中，包基于路径.

- 一个目录下一个包(不允许包含多个)，同一个包可以包含多个文件.
  同一个包下的多个文件之间变量可以相互引用.
- 一个包不允许存在多个目录下

### 包导入


```go

//常规导入
import "fmt"

//别名导入，针对于package 重名的情况
alias_name import "package"

//. 导入，可以直接使用，无需前缀
. import "package"

```

### 程序示例(一)

相同package 下函数可以相互访问.

#### 目录结构

```bash
$ tree -t
.
├── output.go
└── main.go

1 directory, 2 files
```

#### 函数实现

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


### 示例程序(二)

包（package）是一组一起编译的 Go 源文件，也是代码对外提供功能的边界。这个示例用两个包演示同包跨文件调用和跨包调用。

#### 目录结构

手动运行时，在 `shop/` 目录执行 `go mod init example.com/shop` 创建 `go.mod`，然后按下面的结构组织源码。

```text
shop/
├── go.mod           # module example.com/shop
├── main.go          # package main
└── price/
    ├── total.go     # package price
    └── discount.go  # package price
```

- **包名** `price` 由 `package price` 声明。默认使用包名调用导出的函数，比如 `price.Total`。
- **导入路径** `example.com/shop/price` 指明要导入哪个包。
  这里由模块路径 `example.com/shop` 和包目录的相对路径 `price` 组成。
- **模块** `example.com/shop` 由 `go.mod` 中的 `module` 行声明。一个模块可以包含多个包，`go.mod` 记录模块的依赖。

在 Emacs 里点击 `main.go` 的 **Run** 时，下面的代码块会写入本次运行的临时目录。

<!-- go-run: shop/go.mod -->

```gomod
module example.com/shop
```

#### 函数实现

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

包级函数名以大写字母开头时会导出。其他包可以调用 `price.Total`，而 `discount` 只在 `price` 包内可见。
`package main` 是可执行程序的入口包，程序从该包的 `func main()` 开始执行。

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

在 `shop/` 目录运行 `go run .`，输出 `90`。

### 示例程序(三)

使用第三方包 `github.com/google/go-cmp/cmp` 比较两个切片的内容。

**go.mod** 文件.

<!-- go-run: compare-demo/go.mod -->

```gomod
module example.com/compare-demo

go 1.21

require github.com/google/go-cmp v0.7.0
```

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

`import` 写的是包路径 `github.com/google/go-cmp/cmp`。
`require` 写的是提供该包的模块 `github.com/google/go-cmp` 及其版本。`fmt` 来自标准库，无需写入 `require`。

首次运行时，在 `compare-demo/` 目录或 Emacs 的 Run 终端执行以下命令。`go mod tidy` 会下载依赖并生成 `go.sum`。

```bash
go mod tidy
go run .
```

程序输出 `true`。
