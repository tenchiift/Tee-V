###### Class com.huawei.openalliance.ad.ppskit.views.j (com.huawei.openalliance.ad.ppskit.views.j)
.class public Lcom/huawei/openalliance/ad/ppskit/views/j;
.super Lcom/huawei/openalliance/ad/ppskit/views/a;


# static fields
.field public static final f:Ljava/lang/String; = "ExtandAppDownloadButtonStyleHm"

.field public static final g:I = 0x14

.field public static final h:I = 0x12


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 13

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/a;-><init>(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->h(Landroid/content/Context;)Z

    move-result v0

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    if-eqz v0, :cond_11

    const v2, 0x7f0801b7

    goto :goto_14

    :cond_11
    const v2, 0x7f0801b6

    :goto_14
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->a:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/huawei/openalliance/ad/ppskit/views/a$a;->a(Landroid/graphics/drawable/Drawable;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->a:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    const v3, 0x7f0600f5

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/huawei/openalliance/ad/ppskit/views/a$a;->a(I)V

    if-eqz v0, :cond_2f

    const v2, 0x7f0801e9

    goto :goto_32

    :cond_2f
    const v2, 0x7f0801e8

    :goto_32
    invoke-virtual {p0, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/a;->a(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    check-cast v2, Landroid/graphics/drawable/LayerDrawable;

    const v4, 0x102000d

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/LayerDrawable;->findDrawableByLayerId(I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    instance-of v6, v5, Landroid/graphics/drawable/ClipDrawable;

    const-string v7, "not clipDrawable"

    const-string v8, "ExtandAppDownloadButtonStyleHm"

    if-nez v6, :cond_5d

    invoke-static {v8, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_50

    const v2, 0x7f0801b1

    goto :goto_53

    :cond_50
    const v2, 0x7f0801b0

    :goto_53
    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->b:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    invoke-virtual {p0, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/a;->a(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    :goto_59
    invoke-virtual {v5, v2}, Lcom/huawei/openalliance/ad/ppskit/views/a$a;->a(Landroid/graphics/drawable/Drawable;)V

    goto :goto_6e

    :cond_5d
    new-instance v6, Lcom/huawei/openalliance/ad/ppskit/views/h;

    const/16 v9, 0x11

    const/4 v10, 0x1

    invoke-direct {v6, v5, v9, v10}, Lcom/huawei/openalliance/ad/ppskit/views/h;-><init>(Landroid/graphics/drawable/Drawable;II)V

    invoke-virtual {v2}, Landroid/graphics/drawable/LayerDrawable;->mutate()Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, v4, v6}, Landroid/graphics/drawable/LayerDrawable;->setDrawableByLayerId(ILandroid/graphics/drawable/Drawable;)Z

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->b:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    goto :goto_59

    :goto_6e
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->b:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    const v5, 0x7f0600ee

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    invoke-virtual {v2, v5}, Lcom/huawei/openalliance/ad/ppskit/views/a$a;->a(I)V

    if-eqz v0, :cond_80

    const v2, 0x7f0801e5

    goto :goto_83

    :cond_80
    const v2, 0x7f0801e4

    :goto_83
    invoke-virtual {p0, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/a;->a(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    check-cast v2, Landroid/graphics/drawable/LayerDrawable;

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/LayerDrawable;->findDrawableByLayerId(I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    instance-of v5, v5, Landroid/graphics/drawable/ClipDrawable;

    const v6, 0x7f0801e2

    const v9, 0x7f0801e3

    if-nez v5, :cond_ad

    invoke-static {v8, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_a0

    const v2, 0x7f0801e3

    goto :goto_a3

    :cond_a0
    const v2, 0x7f0801e2

    :goto_a3
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->e:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    invoke-virtual {p0, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/a;->a(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v4, p1}, Lcom/huawei/openalliance/ad/ppskit/views/a$a;->a(Landroid/graphics/drawable/Drawable;)V

    goto :goto_cd

    :cond_ad
    if-eqz v0, :cond_b2

    const/16 v5, 0x14

    goto :goto_b4

    :cond_b2
    const/16 v5, 0x12

    :goto_b4
    int-to-float v5, v5

    invoke-static {p1, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    new-instance v5, Lcom/huawei/openalliance/ad/ppskit/views/f;

    invoke-direct {v5, p1}, Lcom/huawei/openalliance/ad/ppskit/views/f;-><init>(F)V

    invoke-virtual {v2}, Landroid/graphics/drawable/LayerDrawable;->mutate()Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/LayerDrawable;->setDrawableByLayerId(ILandroid/graphics/drawable/Drawable;)Z

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->e:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/a$a;->a(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/views/f;->a()V

    :goto_cd
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->e:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/a$a;->a(I)V

    if-eqz v0, :cond_db

    const v6, 0x7f0801e3

    :cond_db
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->c:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    invoke-virtual {v1, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/a$a;->a(Landroid/graphics/drawable/Drawable;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->c:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/a$a;->a(I)V

    return-void
.end method
