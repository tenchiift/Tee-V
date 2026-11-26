###### Class zc.k0 (zc.k0)
.class public Lzc/k0;
.super Lzc/a;

# interfaces
.implements Lzc/j0;


# virtual methods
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
