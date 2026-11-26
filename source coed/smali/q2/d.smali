###### Class q2.d (q2.d)
.class public final Lq2/d;
.super Lq2/c;


# virtual methods
.method public final b(Lt2/p;)Z
    .registers 3

    iget-object p1, p1, Lt2/p;->j:Lk2/c;

    iget-object p1, p1, Lk2/c;->a:Lk2/l;

    sget-object v0, Lk2/l;->b:Lk2/l;

    if-ne p1, v0, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method

.method public final c(Ljava/lang/Object;)Z
    .registers 5

    check-cast p1, Lp2/b;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    const/4 v2, 0x1

    if-lt v0, v1, :cond_15

    iget-boolean v0, p1, Lp2/b;->a:Z

    if-eqz v0, :cond_14

    iget-boolean p1, p1, Lp2/b;->b:Z

    if-nez p1, :cond_12

    goto :goto_14

    :cond_12
    const/4 p1, 0x0

    return p1

    :cond_14
    :goto_14
    return v2

    :cond_15
    iget-boolean p1, p1, Lp2/b;->a:Z

    xor-int/2addr p1, v2

    return p1
.end method
