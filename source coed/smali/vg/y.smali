###### Class vg.y (vg.y)
.class public final Lvg/y;
.super Lvg/x;


# virtual methods
.method public final R()Landroid/net/Uri;
    .registers 2

    invoke-virtual {p0}, Lvg/y;->V()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public final V()Ljava/io/File;
    .registers 6

    new-instance v0, Ljava/io/File;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    iget-object v2, p0, Log/m;->a:Log/a0$a;

    const/4 v3, 0x0

    if-eqz v2, :cond_13

    move-object v4, v2

    goto :goto_14

    :cond_13
    move-object v4, v3

    :goto_14
    iget-object v4, v4, Log/a0$a;->e:Ljava/lang/String;

    if-nez v4, :cond_24

    if-eqz v2, :cond_1b

    goto :goto_1c

    :cond_1b
    move-object v2, v3

    :goto_1c
    iget v2, v2, Log/a0$a;->a:I

    const-string v3, ".playlist"

    invoke-static {v2, v3}, Lcom/applovin/impl/v8;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :cond_24
    invoke-direct {v0, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public final t()Z
    .registers 9

    invoke-virtual {p0}, Lvg/y;->V()Ljava/io/File;

    move-result-object v0

    sget-object v1, Lkg/g3;->t1:Lkg/g3;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lkg/g3;->t(Z)J

    move-result-wide v3

    long-to-int v1, v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    if-lez v1, :cond_13

    goto :goto_14

    :cond_13
    const/4 v3, 0x0

    :goto_14
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1b

    goto :goto_39

    :cond_1b
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/16 v6, 0x64

    cmp-long v1, v4, v6

    if-gtz v1, :cond_26

    goto :goto_39

    :cond_26
    if-eqz v3, :cond_3b

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/high16 v4, 0x100000

    mul-int v3, v3, v4

    int-to-long v3, v3

    cmp-long v5, v0, v3

    if-ltz v5, :cond_3b

    :goto_39
    const/4 v0, 0x0

    return v0

    :cond_3b
    return v2
.end method
