###### Class k2.q (k2.q)
.class public abstract Lk2/q;
.super Ljava/lang/Object;


# virtual methods
.method public final a(Lk2/r;)V
    .registers 6

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    move-object v0, p0

    check-cast v0, Ll2/j;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3e

    new-instance v1, Ll2/f;

    invoke-direct {v1, v0, p1}, Ll2/f;-><init>(Ll2/j;Ljava/util/List;)V

    iget-boolean p1, v1, Ll2/f;->f:Z

    if-nez p1, :cond_21

    new-instance p1, Lu2/d;

    invoke-direct {p1, v1}, Lu2/d;-><init>(Ll2/f;)V

    iget-object v0, v0, Ll2/j;->d:Lw2/b;

    invoke-virtual {v0, p1}, Lw2/b;->a(Ljava/lang/Runnable;)V

    goto :goto_3d

    :cond_21
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object p1

    sget-object v0, Ll2/f;->g:Ljava/lang/String;

    const-string v2, ", "

    iget-object v1, v1, Ll2/f;->d:Ljava/util/ArrayList;

    invoke-static {v2, v1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Already enqueued work ids ("

    const-string v3, ")"

    invoke-static {v2, v1, v3}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Throwable;

    invoke-virtual {p1, v0, v1, v2}, Lk2/k;->f(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    :goto_3d
    return-void

    :cond_3e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "enqueue needs at least one WorkRequest."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
