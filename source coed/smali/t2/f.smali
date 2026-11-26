###### Class t2.f (t2.f)
.class public final Lt2/f;
.super Lv1/b;


# virtual methods
.method public final b()Ljava/lang/String;
    .registers 2

    const-string v0, "INSERT OR REPLACE INTO `SystemIdInfo` (`work_spec_id`,`system_id`) VALUES (?,?)"

    return-object v0
.end method

.method public final d(La2/e;Ljava/lang/Object;)V
    .registers 5

    check-cast p2, Lt2/e;

    iget-object v0, p2, Lt2/e;->a:Ljava/lang/String;

    const/4 v1, 0x1

    if-nez v0, :cond_b

    invoke-virtual {p1, v1}, La2/d;->d(I)V

    goto :goto_e

    :cond_b
    invoke-virtual {p1, v1, v0}, La2/d;->h(ILjava/lang/String;)V

    :goto_e
    iget p2, p2, Lt2/e;->b:I

    int-to-long v0, p2

    const/4 p2, 0x2

    invoke-virtual {p1, p2, v0, v1}, La2/d;->b(IJ)V

    return-void
.end method
