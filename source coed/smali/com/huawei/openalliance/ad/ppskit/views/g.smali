###### Class com.huawei.openalliance.ad.ppskit.views.g (com.huawei.openalliance.ad.ppskit.views.g)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/views/g;
.super Landroid/graphics/drawable/ClipDrawable;


# static fields
.field private static final a:Ljava/lang/String; = "HwEclipseClipDrawable"

.field private static final b:I = 0x2710


# instance fields
.field private c:Landroid/graphics/drawable/Drawable;

.field private d:Landroid/graphics/Paint;

.field private e:Landroid/graphics/Bitmap;

.field private f:Landroid/graphics/Bitmap;

.field private g:Landroid/graphics/Canvas;

.field private h:Landroid/graphics/PorterDuffXfermode;

.field private i:Z


# direct methods
.method public constructor <init>(Landroid/graphics/drawable/Drawable;II)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/graphics/drawable/ClipDrawable;-><init>(Landroid/graphics/drawable/Drawable;II)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/g;->a(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private a()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->e:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_5

    return-void

    :cond_5
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/g;->b()V

    return-void
.end method

.method private a(Landroid/graphics/drawable/Drawable;)V
    .registers 4

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->d:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->d:Landroid/graphics/Paint;

    const v1, -0xff0100

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->c:Landroid/graphics/drawable/Drawable;

    sget-object p1, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/g;->a(Landroid/graphics/PorterDuff$Mode;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->l()Z

    move-result p1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->i:Z

    return-void
.end method

.method private b()V
    .registers 5

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    if-lez v1, :cond_4b

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    if-gtz v1, :cond_11

    goto :goto_4b

    :cond_11
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->e:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_18

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_18
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->e:Landroid/graphics/Bitmap;

    new-instance v1, Landroid/graphics/Canvas;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->e:Landroid/graphics/Bitmap;

    invoke-direct {v1, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->c:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, v0}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->c:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getLevel()I

    move-result v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->c:Landroid/graphics/drawable/Drawable;

    const/16 v3, 0x2710

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->c:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->c:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    :cond_4b
    :goto_4b
    return-void
.end method

.method private c()V
    .registers 4

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    if-lez v1, :cond_31

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    if-gtz v1, :cond_11

    goto :goto_31

    :cond_11
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->f:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_18

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_18
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v0, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->f:Landroid/graphics/Bitmap;

    new-instance v0, Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->f:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->g:Landroid/graphics/Canvas;

    :cond_31
    :goto_31
    return-void
.end method

.method private d()V
    .registers 4

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/g;->c()V

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getLevel()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/g;->b(I)Landroid/graphics/Path;

    move-result-object v0

    if-eqz v0, :cond_17

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->g:Landroid/graphics/Canvas;

    if-eqz v1, :cond_17

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->d:Landroid/graphics/Paint;

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void

    :cond_17
    const-string v0, "HwEclipseClipDrawable"

    const-string v1, "getClipPath fail."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public a(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->d:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method public a(Landroid/graphics/PorterDuff$Mode;)V
    .registers 3

    new-instance v0, Landroid/graphics/PorterDuffXfermode;

    invoke-direct {v0, p1}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->h:Landroid/graphics/PorterDuffXfermode;

    return-void
.end method

.method public abstract b(I)Landroid/graphics/Path;
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .registers 10

    if-nez p1, :cond_3

    goto :goto_5f

    :cond_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/g;->a()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/g;->d()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->e:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_5f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->f:Landroid/graphics/Bitmap;

    if-nez v0, :cond_12

    goto :goto_5f

    :cond_12
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->i:Z

    if-eqz v1, :cond_2f

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    const/high16 v2, -0x40800000    # -1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {p1, v2, v4, v1, v3}, Landroid/graphics/Canvas;->scale(FFFF)V

    :cond_2f
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v5, v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v6, v0

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->f:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->d:Landroid/graphics/Paint;

    invoke-virtual {v2, v0, v3, v3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->d:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->h:Landroid/graphics/PorterDuffXfermode;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->e:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->d:Landroid/graphics/Paint;

    invoke-virtual {v2, v0, v3, v3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->d:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    invoke-virtual {v2, p1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    :cond_5f
    :goto_5f
    return-void
.end method

.method public setBounds(IIII)V
    .registers 6

    invoke-super {p0, p1, p2, p3, p4}, Landroid/graphics/drawable/ClipDrawable;->setBounds(IIII)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->c:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->e:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_f

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/g;->b()V

    :cond_f
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->f:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_2f

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/g;->c()V

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getLevel()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/g;->b(I)Landroid/graphics/Path;

    move-result-object p1

    if-eqz p1, :cond_28

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->g:Landroid/graphics/Canvas;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/g;->d:Landroid/graphics/Paint;

    invoke-virtual {p2, p1, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void

    :cond_28
    const-string p1, "HwEclipseClipDrawable"

    const-string p2, "getClipPath fail."

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2f
    return-void
.end method
