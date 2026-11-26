###### Class dd.j (dd.j)
.class public final Ldd/j;
.super Led/w;


# virtual methods
.method public final H(Ljava/lang/Throwable;)Z
    .registers 3

    instance-of v0, p1, Ldd/g;

    if-eqz v0, :cond_6

    const/4 p1, 0x1

    return p1

    :cond_6
    invoke-virtual {p0, p1}, Lzc/p1;->C(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
