###### Class vg.b (vg.b)
.class public final Lvg/b;
.super Lvg/x;


# virtual methods
.method public final O()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final R()Landroid/net/Uri;
    .registers 6

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    goto :goto_7

    :cond_6
    move-object v0, v1

    :goto_7
    iget-object v0, v0, Log/a0$a;->e:Ljava/lang/String;

    if-nez v0, :cond_c

    goto :goto_4f

    :cond_c
    const/16 v2, 0x3a

    invoke-static {v0, v2}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v3

    if-nez v3, :cond_1a

    const-string v3, ":8000"

    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_1a
    const-string v3, "://"

    const/4 v4, 0x0

    invoke-static {v0, v3, v4}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-nez v3, :cond_29

    const-string v3, "http://"

    invoke-static {v3, v0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_29
    const-string v3, "m3u8"

    invoke-static {v0, v3, v4}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-nez v3, :cond_45

    const/16 v3, 0x2f

    invoke-static {v0, v3}, Lxc/n;->B(Ljava/lang/String;C)Z

    move-result v3

    if-nez v3, :cond_3f

    const-string v3, "/"

    invoke-static {v0, v3}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_3f
    const-string v3, "playlist.m3u8"

    invoke-static {v0, v3}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_45
    iget-object v3, p0, Log/m;->a:Log/a0$a;

    if-eqz v3, :cond_4a

    goto :goto_4b

    :cond_4a
    move-object v3, v1

    :goto_4b
    iget-object v3, v3, Log/a0$a;->h:Ljava/lang/String;

    if-nez v3, :cond_50

    :goto_4f
    return-object v1

    :cond_50
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-static {v3, v2}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v1

    if-eqz v1, :cond_64

    const-string v1, "auth"

    invoke-virtual {v0, v1, v3}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    goto :goto_69

    :cond_64
    const-string v1, "token"

    invoke-virtual {v0, v1, v3}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    :goto_69
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method
