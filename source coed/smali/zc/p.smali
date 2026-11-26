###### Class zc.p (zc.p)
.class public final Lzc/p;
.super Lzc/p1;

# interfaces
.implements Lzc/o;


# virtual methods
.method public final h(Ljava/lang/Throwable;)Z
    .registers 4

    new-instance v0, Lzc/s;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lzc/s;-><init>(Ljava/lang/Throwable;Z)V

    invoke-virtual {p0, v0}, Lzc/p1;->Y(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final p()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    invoke-virtual {p0}, Lzc/p1;->R()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lzc/d1;

    if-nez v1, :cond_16

    instance-of v1, v0, Lzc/s;

    if-nez v1, :cond_11

    invoke-static {v0}, Lzc/j;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_11
    check-cast v0, Lzc/s;

    iget-object v0, v0, Lzc/s;->a:Ljava/lang/Throwable;

    throw v0

    :cond_16
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "This job has not completed yet"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
