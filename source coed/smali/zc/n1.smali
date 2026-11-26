###### Class zc.n1 (zc.n1)
.class public final synthetic Lzc/n1;
.super Lkotlin/jvm/internal/k;

# interfaces
.implements Lpc/l;


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Ljava/lang/Throwable;

    iget-object v0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast v0, Lzc/f1;

    invoke-interface {v0, p1}, Lzc/f1;->a(Ljava/lang/Throwable;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
