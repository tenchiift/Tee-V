###### Class q2.b (q2.b)
.class public final Lq2/b;
.super Lq2/c;


# virtual methods
.method public final b(Lt2/p;)Z
    .registers 2

    iget-object p1, p1, Lt2/p;->j:Lk2/c;

    iget-boolean p1, p1, Lk2/c;->d:Z

    return p1
.end method

.method public final c(Ljava/lang/Object;)Z
    .registers 2

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method
