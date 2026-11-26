###### Class l0.l (l0.l)
.class public final Ll0/l;
.super Ll0/k;


# virtual methods
.method public final i(Lq0/j;)Landroid/graphics/fonts/Font;
    .registers 6

    iget-object v0, p1, Lq0/j;->a:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    const-string v2, "systemfont"

    invoke-static {v1, v2}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    iget-object p1, p1, Lq0/j;->e:Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v1, :cond_16

    invoke-virtual {v0}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v0

    goto :goto_17

    :cond_16
    move-object v0, v2

    :goto_17
    if-nez v0, :cond_1a

    goto :goto_38

    :cond_1a
    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {v3, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    if-eqz v0, :cond_2e

    invoke-virtual {v0, v1}, Landroid/graphics/Typeface;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2e

    goto :goto_2f

    :cond_2e
    move-object v0, v2

    :goto_2f
    if-nez v0, :cond_32

    goto :goto_38

    :cond_32
    invoke-static {v0}, Ll0/f;->d(Landroid/graphics/Typeface;)Landroid/graphics/fonts/Font;

    move-result-object v0

    if-nez v0, :cond_39

    :goto_38
    return-object v2

    :cond_39
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_40

    return-object v0

    :cond_40
    :try_start_40
    new-instance v1, Landroid/graphics/fonts/Font$Builder;

    invoke-direct {v1, v0}, Landroid/graphics/fonts/Font$Builder;-><init>(Landroid/graphics/fonts/Font;)V

    invoke-virtual {v1, p1}, Landroid/graphics/fonts/Font$Builder;->setFontVariationSettings(Ljava/lang/String;)Landroid/graphics/fonts/Font$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/fonts/Font$Builder;->build()Landroid/graphics/fonts/Font;

    move-result-object p1
    :try_end_4d
    .catch Ljava/io/IOException; {:try_start_40 .. :try_end_4d} :catch_4e

    return-object p1

    :catch_4e
    const-string p1, "TypefaceCompatApi31Impl"

    const-string v0, "Failed to clone Font instance. Fall back to provider font."

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2
.end method
