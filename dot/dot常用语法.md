
## 布局属性

## node属性

### node设置形状

```dot
digraph G {
    node1 [shape=box]
}
```

| 形状   | 属性值  |
|--------|---------|
| 椭圆形 | ellipse |
| 方形   | box     |
| 圆形   | circle  |
| 菱形   | diamond |


### node添加标签

```dot
digraph G {
    node1 [label="node1"]
}
```


### node填充颜色

```dot
digraph G {
    node [fillcolor=red, style=filled]
}
```

## edge属性

### 方向

```dot
digraph {
    A[shape=circle]
    B[shape=circle]

    A -> B[dir=none]
}
```

| 方向   | 属性值  |
|--------|---------|
| 向前   | forward |
| 向后   | back    |
| 双向   | both    |
| 无方向 | none    |


