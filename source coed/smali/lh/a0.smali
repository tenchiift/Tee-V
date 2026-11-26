###### Class lh.a0 (lh.a0)
.class public final Llh/a0;
.super Ljava/lang/Object;

# interfaces
.implements Ld3/i;


# virtual methods
.method public final a(Ld3/k;Lgc/d;)Ljava/lang/Object;
    .registers 14

    instance-of v0, p2, Llh/z;

    if-eqz v0, :cond_13

    move-object v0, p2

    check-cast v0, Llh/z;

    iget v1, v0, Llh/z;->c:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Llh/z;->c:I

    goto :goto_1a

    :cond_13
    new-instance v0, Llh/z;

    check-cast p2, Lic/c;

    invoke-direct {v0, p0, p2}, Llh/z;-><init>(Llh/a0;Lic/c;)V

    :goto_1a
    iget-object p2, v0, Llh/z;->a:Ljava/lang/Object;

    iget v1, v0, Llh/z;->c:I

    const/4 v2, 0x1

    if-eqz v1, :cond_2f

    if-ne v1, v2, :cond_27

    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_3f

    :cond_27
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2f
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object p2, p1, Ld3/k;->d:Lh3/g;

    iput v2, v0, Llh/z;->c:I

    invoke-virtual {p1, p2, v0}, Ld3/k;->c(Lh3/g;Lic/c;)Ljava/lang/Object;

    move-result-object p2

    sget-object p1, Lhc/a;->a:Lhc/a;

    if-ne p2, p1, :cond_3f

    return-object p1

    :cond_3f
    :goto_3f
    check-cast p2, Lh3/h;

    instance-of p1, p2, Lh3/p;

    if-eqz p1, :cond_7b

    move-object p1, p2

    check-cast p1, Lh3/p;

    iget-object v0, p1, Lh3/p;->a:Landroid/graphics/drawable/Drawable;

    instance-of v1, v0, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v1, :cond_7b

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_7b

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_7b

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    if-ne v1, v2, :cond_7b

    new-instance v4, Llh/x;

    invoke-direct {v4, v0}, Llh/x;-><init>(Landroid/graphics/Bitmap;)V

    iget-object v5, p1, Lh3/p;->b:Lh3/g;

    iget-object v6, p1, Lh3/p;->c:Lz2/d;

    iget-object v7, p1, Lh3/p;->d:Lcoil/memory/MemoryCache$Key;

    iget-object v8, p1, Lh3/p;->e:Ljava/lang/String;

    iget-boolean v9, p1, Lh3/p;->f:Z

    iget-boolean v10, p1, Lh3/p;->g:Z

    new-instance v3, Lh3/p;

    invoke-direct/range {v3 .. v10}, Lh3/p;-><init>(Landroid/graphics/drawable/Drawable;Lh3/g;Lz2/d;Lcoil/memory/MemoryCache$Key;Ljava/lang/String;ZZ)V

    return-object v3

    :cond_7b
    return-object p2
.end method
