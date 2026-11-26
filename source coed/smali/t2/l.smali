###### Class t2.l (t2.l)
.class public final Lt2/l;
.super Lv1/b;


# virtual methods
.method public final b()Ljava/lang/String;
    .registers 2

    const-string v0, "INSERT OR REPLACE INTO `WorkProgress` (`work_spec_id`,`progress`) VALUES (?,?)"

    return-object v0
.end method

.method public final d(La2/e;Ljava/lang/Object;)V
    .registers 5

    check-cast p2, Lt2/k;

    iget-object v0, p2, Lt2/k;->a:Ljava/lang/String;

    const/4 v1, 0x1

    if-nez v0, :cond_b

    invoke-virtual {p1, v1}, La2/d;->d(I)V

    goto :goto_e

    :cond_b
    invoke-virtual {p1, v1, v0}, La2/d;->h(ILjava/lang/String;)V

    :goto_e
    iget-object p2, p2, Lt2/k;->b:Landroidx/work/b;

    invoke-static {p2}, Landroidx/work/b;->d(Landroidx/work/b;)[B

    move-result-object p2

    const/4 v0, 0x2

    if-nez p2, :cond_1b

    invoke-virtual {p1, v0}, La2/d;->d(I)V

    return-void

    :cond_1b
    invoke-virtual {p1, v0, p2}, La2/d;->a(I[B)V

    return-void
.end method
