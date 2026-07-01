
```dot
digraph {
    rankdir=LR;
    splines=true;

    PC1 [shape=circle, label="2.2.2.2"]
    DUT [shape=box, label="2.2.2.3"]

    PC1 -> DUT [
        taillabel="eth0:1.1.1.1",
        headlabel="eth1:1.1.1.2",
        labeldistance=4.5,
        minlen=3
    ]
}
```

- node 表示设备
- edge 表示设备之间的网络连接
- node label 中标识的是设备的管理IP
- edge label 中表示的是设备的接口IP，其中 headlabel 是头接口;


