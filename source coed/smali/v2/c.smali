###### Class v2.c (v2.c)
.class public final Lv2/c;
.super Lv2/a;


# virtual methods
.method public final i(Ljava/lang/Object;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)Z"
        }
    .end annotation

    if-nez p1, :cond_4

    sget-object p1, Lv2/a;->g:Ljava/lang/Object;

    :cond_4
    sget-object v0, Lv2/a;->f:Lv2/a$a;

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1, p1}, Lv2/a$a;->b(Lv2/a;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12

    invoke-static {p0}, Lv2/a;->c(Lv2/a;)V

    const/4 p1, 0x1

    return p1

    :cond_12
    const/4 p1, 0x0

    return p1
.end method

.method public final j(Ljava/lang/Throwable;)Z
    .registers 4

    new-instance v0, Lv2/a$c;

    invoke-direct {v0, p1}, Lv2/a$c;-><init>(Ljava/lang/Throwable;)V

    sget-object p1, Lv2/a;->f:Lv2/a$a;

    const/4 v1, 0x0

    invoke-virtual {p1, p0, v1, v0}, Lv2/a$a;->b(Lv2/a;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_13

    invoke-static {p0}, Lv2/a;->c(Lv2/a;)V

    const/4 p1, 0x1

    return p1

    :cond_13
    const/4 p1, 0x0

    return p1
.end method

.method public final k(Lt9/a;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lt9/a<",
            "+TV;>;)Z"
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lv2/a;->a:Ljava/lang/Object;

    const/4 v1, 0x0

    if-nez v0, :cond_44

    invoke-interface {p1}, Ljava/util/concurrent/Future;->isDone()Z

    move-result v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_20

    invoke-static {p1}, Lv2/a;->f(Lt9/a;)Ljava/lang/Object;

    move-result-object p1

    sget-object v0, Lv2/a;->f:Lv2/a$a;

    invoke-virtual {v0, p0, v3, p1}, Lv2/a$a;->b(Lv2/a;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4f

    invoke-static {p0}, Lv2/a;->c(Lv2/a;)V

    return v2

    :cond_20
    new-instance v0, Lv2/a$f;

    invoke-direct {v0, p0, p1}, Lv2/a$f;-><init>(Lv2/c;Lt9/a;)V

    sget-object v4, Lv2/a;->f:Lv2/a$a;

    invoke-virtual {v4, p0, v3, v0}, Lv2/a$a;->b(Lv2/a;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_42

    :try_start_2d
    sget-object v1, Lv2/b;->a:Lv2/b;

    invoke-interface {p1, v0, v1}, Lt9/a;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V
    :try_end_32
    .catchall {:try_start_2d .. :try_end_32} :catchall_33

    return v2

    :catchall_33
    move-exception p1

    :try_start_34
    new-instance v1, Lv2/a$c;

    invoke-direct {v1, p1}, Lv2/a$c;-><init>(Ljava/lang/Throwable;)V
    :try_end_39
    .catchall {:try_start_34 .. :try_end_39} :catchall_3a

    goto :goto_3c

    :catchall_3a
    sget-object v1, Lv2/a$c;->b:Lv2/a$c;

    :goto_3c
    sget-object p1, Lv2/a;->f:Lv2/a$a;

    invoke-virtual {p1, p0, v0, v1}, Lv2/a$a;->b(Lv2/a;Ljava/lang/Object;Ljava/lang/Object;)Z

    return v2

    :cond_42
    iget-object v0, p0, Lv2/a;->a:Ljava/lang/Object;

    :cond_44
    instance-of v2, v0, Lv2/a$b;

    if-eqz v2, :cond_4f

    check-cast v0, Lv2/a$b;

    iget-boolean v0, v0, Lv2/a$b;->a:Z

    invoke-interface {p1, v0}, Ljava/util/concurrent/Future;->cancel(Z)Z

    :cond_4f
    return v1
.end method
