###### Class sg.a (sg.a)
.class public final Lsg/a;
.super Ljava/lang/Object;


# direct methods
.method public static a(Landroid/app/Activity;Lcom/google/android/exoplayer2/ui/SubtitleView;)V
    .registers 13

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/google/android/exoplayer2/ui/SubtitleView;->setApplyEmbeddedStyles(Z)V

    invoke-virtual {p1, v0}, Lcom/google/android/exoplayer2/ui/SubtitleView;->setApplyEmbeddedFontSizes(Z)V

    sget-object v1, Lkg/f3;->b0:Lcg/z;

    invoke-virtual {v1}, Lcg/z;->d()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    const/high16 v2, 0x41900000    # 18.0f

    mul-float v1, v1, v2

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    if-nez v2, :cond_20

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v2

    goto :goto_24

    :cond_20
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    :goto_24
    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    const/4 v3, 0x2

    invoke-static {v3, v1, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v1

    iput v3, p1, Lcom/google/android/exoplayer2/ui/SubtitleView;->c:I

    iput v1, p1, Lcom/google/android/exoplayer2/ui/SubtitleView;->d:F

    invoke-virtual {p1}, Lcom/google/android/exoplayer2/ui/SubtitleView;->a()V

    new-instance v4, Lcom/google/android/exoplayer2/ui/a;

    sget-object v1, Lkg/x2;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    sget-object v1, Lkg/d3;->e:Lcc/n;

    sget-object v1, Lkg/f3;->Y:Lcg/z;

    invoke-virtual {v1}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkg/d3$a;->a(Ljava/lang/String;)Lkg/d3$a$a;

    move-result-object v1

    if-eqz v1, :cond_49

    iget v1, v1, Lkg/d3$a$a;->d:I

    goto :goto_4c

    :cond_49
    const v1, 0xffffff

    :goto_4c
    const/16 v2, 0x64

    invoke-static {v1, v2}, Lkg/x2;->c(II)I

    move-result v5

    sget-object v1, Lkg/f3;->Z:Lcg/z;

    invoke-virtual {v1}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lkg/d3$a;->a(Ljava/lang/String;)Lkg/d3$a$a;

    move-result-object v6

    if-eqz v6, :cond_61

    iget v6, v6, Lkg/d3$a$a;->d:I

    goto :goto_62

    :cond_61
    const/4 v6, 0x0

    :goto_62
    sget-object v7, Lkg/f3;->a0:Lcg/z;

    invoke-virtual {v7}, Lcg/z;->d()I

    move-result v8

    invoke-static {v6, v8}, Lkg/x2;->c(II)I

    move-result v6

    invoke-virtual {v1}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkg/d3$a;->a(Ljava/lang/String;)Lkg/d3$a$a;

    move-result-object v1

    if-eqz v1, :cond_78

    iget v0, v1, Lkg/d3$a$a;->d:I

    :cond_78
    invoke-virtual {v7}, Lcg/z;->d()I

    move-result v1

    add-int/2addr v1, v2

    div-int/2addr v1, v3

    invoke-static {v0, v1}, Lkg/x2;->c(II)I

    move-result v9

    const/high16 v0, 0x7f090000

    invoke-static {v0, p0}, Lk0/h;->b(ILandroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v10

    const/4 v7, 0x0

    const/4 v8, 0x1

    invoke-direct/range {v4 .. v10}, Lcom/google/android/exoplayer2/ui/a;-><init>(IIIIILandroid/graphics/Typeface;)V

    invoke-virtual {p1, v4}, Lcom/google/android/exoplayer2/ui/SubtitleView;->setStyle(Lcom/google/android/exoplayer2/ui/a;)V

    return-void
.end method
