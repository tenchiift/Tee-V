###### Class t2.j (t2.j)
.class public final Lt2/j;
.super Lv1/b;


# virtual methods
.method public final b()Ljava/lang/String;
    .registers 2

    const-string v0, "INSERT OR IGNORE INTO `WorkName` (`name`,`work_spec_id`) VALUES (?,?)"

    return-object v0
.end method

.method public final d(La2/e;Ljava/lang/Object;)V
    .registers 4

    check-cast p2, Lt2/i;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, La2/d;->d(I)V

    iget-object p2, p2, Lt2/i;->a:Ljava/lang/String;

    const/4 v0, 0x2

    if-nez p2, :cond_12

    invoke-virtual {p1, v0}, La2/d;->d(I)V

    return-void

    :cond_12
    invoke-virtual {p1, v0, p2}, La2/d;->h(ILjava/lang/String;)V

    return-void
.end method
