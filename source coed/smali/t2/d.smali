###### Class t2.d (t2.d)
.class public final Lt2/d;
.super Lv1/b;


# virtual methods
.method public final b()Ljava/lang/String;
    .registers 2

    const-string v0, "INSERT OR REPLACE INTO `Preference` (`key`,`long_value`) VALUES (?,?)"

    return-object v0
.end method

.method public final d(La2/e;Ljava/lang/Object;)V
    .registers 6

    check-cast p2, Lt2/c;

    iget-object v0, p2, Lt2/c;->a:Ljava/lang/String;

    const/4 v1, 0x1

    if-nez v0, :cond_b

    invoke-virtual {p1, v1}, La2/d;->d(I)V

    goto :goto_e

    :cond_b
    invoke-virtual {p1, v1, v0}, La2/d;->h(ILjava/lang/String;)V

    :goto_e
    iget-object p2, p2, Lt2/c;->b:Ljava/lang/Long;

    const/4 v0, 0x2

    if-nez p2, :cond_17

    invoke-virtual {p1, v0}, La2/d;->d(I)V

    return-void

    :cond_17
    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, La2/d;->b(IJ)V

    return-void
.end method
