###### Class q2.g (q2.g)
.class public final Lq2/g;
.super Lq2/c;


# virtual methods
.method public final b(Lt2/p;)Z
    .registers 4

    iget-object p1, p1, Lt2/p;->j:Lk2/c;

    iget-object p1, p1, Lk2/c;->a:Lk2/l;

    sget-object v0, Lk2/l;->c:Lk2/l;

    if-eq p1, v0, :cond_15

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_13

    sget-object v0, Lk2/l;->f:Lk2/l;

    if-ne p1, v0, :cond_13

    goto :goto_15

    :cond_13
    const/4 p1, 0x0

    return p1

    :cond_15
    :goto_15
    const/4 p1, 0x1

    return p1
.end method

.method public final c(Ljava/lang/Object;)Z
    .registers 3

    check-cast p1, Lp2/b;

    iget-boolean v0, p1, Lp2/b;->a:Z

    if-eqz v0, :cond_d

    iget-boolean p1, p1, Lp2/b;->c:Z

    if-eqz p1, :cond_b

    goto :goto_d

    :cond_b
    const/4 p1, 0x0

    return p1

    :cond_d
    :goto_d
    const/4 p1, 0x1

    return p1
.end method
