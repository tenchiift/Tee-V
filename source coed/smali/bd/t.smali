###### Class bd.t (bd.t)
.class public final Lbd/t;
.super Lbd/h;

# interfaces
.implements Lbd/u;


# virtual methods
.method public final j0(Ljava/lang/Throwable;Z)V
    .registers 5

    iget-object v0, p0, Lbd/h;->d:Lbd/b;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lbd/b;->l(Ljava/lang/Throwable;Z)Z

    move-result v0

    if-nez v0, :cond_10

    if-nez p2, :cond_10

    iget-object p2, p0, Lzc/a;->c:Lgc/f;

    invoke-static {p2, p1}, Lzc/a0;->a(Lgc/f;Ljava/lang/Throwable;)V

    :cond_10
    return-void
.end method

.method public final k0(Ljava/lang/Object;)V
    .registers 3

    check-cast p1, Lcc/r;

    iget-object p1, p0, Lbd/h;->d:Lbd/b;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lbd/b;->g(Ljava/lang/Throwable;)Z

    return-void
.end method
