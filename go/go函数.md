# Go 函数

## 入口函数

**main.go**

<!-- go-run: function-basics/main.go -->

```go
package main

import "fmt"

func main() {
    fmt.Println("hello world")
}
```

`main` 函数没有参数和返回值。在 `function-basics/` 运行，输出 `hello world`。

```bash
go run main.go
```

## 返回值

**main.go**

<!-- go-run: function-return/main.go -->

```go
package main

import (
	"fmt"
)

func sum(a int, b int) int {    //声明函数返回值为 int
	return a + b
}

func main() {
	fmt.Println(sum(1, 2))
}
```

在 `function-return/` 运行，输出 `3`。

```bash
go run main.go
```

## 初始化函数

| 函数名称 | 说明                  |
|----------|-----------------------|
| init     | main 函数执行之前调用 |
