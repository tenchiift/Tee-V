###### Class com.huawei.openalliance.ad.views.ScanningRelativeLayout (com.huawei.openalliance.ad.views.ScanningRelativeLayout)
.class public Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;
.super Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;


# instance fields
.field private B:I

.field private C:I

.field private D:Landroid/graphics/Paint;

.field private F:Landroid/graphics/Bitmap;

.field private L:Landroid/graphics/Paint;

.field private S:Landroid/graphics/Bitmap;

.field private a:F

.field private b:F

.field private c:F

.field private d:Landroid/animation/ValueAnimator;

.field private e:Landroid/graphics/PorterDuffXfermode;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->B()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    sget-object p3, Lcom/huawei/hms/ads/splash/R$styleable;->ScanningRelativeLayout:[I

    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    sget p2, Lcom/huawei/hms/ads/splash/R$styleable;->ScanningRelativeLayout_layoutScanImage:I

    sget p3, Lcom/huawei/hms/ads/splash/R$drawable;->hiad_scan:I

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->B:I

    sget p2, Lcom/huawei/hms/ads/splash/R$styleable;->ScanningRelativeLayout_layoutRadius:I

    const/16 p3, 0x24

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p2

    iput p2, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->C:I

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->B()V

    return-void
.end method

.method private B()V
    .registers 5

    const-string v0, "init"

    const-string v1, "ScanningRelativeLayout"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    :try_start_8
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget v3, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->B:I

    invoke-static {v2, v3}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->F:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    neg-int v2, v2

    int-to-float v2, v2

    iput v2, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->b:F

    iput v2, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->a:F

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->L:Landroid/graphics/Paint;

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setDither(Z)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->L:Landroid/graphics/Paint;

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->D:Landroid/graphics/Paint;

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setDither(Z)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->D:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->D:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->D:Landroid/graphics/Paint;

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    new-instance v2, Landroid/graphics/PorterDuffXfermode;

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v2, v3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    iput-object v2, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->e:Landroid/graphics/PorterDuffXfermode;
    :try_end_52
    .catchall {:try_start_8 .. :try_end_52} :catchall_53

    return-void

    :catchall_53
    move-exception v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v2, v0, v3

    const-string v2, "init exception: %s"

    invoke-static {v1, v2, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private C()V
    .registers 6

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    if-lez v0, :cond_68

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    if-gtz v0, :cond_d

    goto :goto_68

    :cond_d
    :try_start_d
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->S:Landroid/graphics/Bitmap;

    new-instance v0, Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->S:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v1, Landroid/graphics/RectF;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/4 v4, 0x0

    invoke-direct {v1, v4, v4, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    iget v3, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->C:I

    int-to-float v3, v3

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget v4, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->C:I

    int-to-float v4, v4

    invoke-static {v3, v4}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->D:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
    :try_end_51
    .catchall {:try_start_d .. :try_end_51} :catchall_52

    return-void

    :catchall_52
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "ScanningRelativeLayout"

    const-string v2, "createBitMapException: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_68
    :goto_68
    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;)Landroid/animation/ValueAnimator;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->d:Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method private S()V
    .registers 9

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_2
    sget-object v2, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;

    iget v3, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->b:F

    const/4 v4, 0x0

    invoke-static {v4, v3}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v3

    iget v5, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->c:F

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6, v5}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v5

    const/4 v7, 0x2

    new-array v7, v7, [Landroid/animation/Keyframe;

    aput-object v3, v7, v1

    aput-object v5, v7, v0

    invoke-static {v2, v7}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Landroid/util/Property;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v2

    new-array v3, v0, [Landroid/animation/PropertyValuesHolder;

    aput-object v2, v3, v1

    invoke-static {v3}, Landroid/animation/ValueAnimator;->ofPropertyValuesHolder([Landroid/animation/PropertyValuesHolder;)Landroid/animation/ValueAnimator;

    move-result-object v2

    iput-object v2, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->d:Landroid/animation/ValueAnimator;

    new-instance v3, Lcom/huawei/hms/ads/ed;

    const v5, 0x3e4ccccd    # 0.2f

    invoke-direct {v3, v5, v4, v5, v6}, Lcom/huawei/hms/ads/ed;-><init>(FFFF)V

    invoke-virtual {v2, v3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->d:Landroid/animation/ValueAnimator;

    const-wide/16 v3, 0x5dc

    invoke-virtual {v2, v3, v4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->d:Landroid/animation/ValueAnimator;

    new-instance v3, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout$a;

    invoke-direct {v3, p0}, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout$a;-><init>(Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;)V

    invoke-virtual {v2, v3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    :try_end_44
    .catchall {:try_start_2 .. :try_end_44} :catchall_45

    return-void

    :catchall_45
    move-exception v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v2, v0, v1

    const-string v1, "ScanningRelativeLayout"

    const-string v2, "init animator exception: %s"

    invoke-static {v1, v2, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->S()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 5

    const-string v0, "prepare"

    const-string v1, "ScanningRelativeLayout"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->d:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_11

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->S()V

    return-void

    :catchall_f
    move-exception v0

    goto :goto_1d

    :cond_11
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->d:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V
    :try_end_1c
    .catchall {:try_start_7 .. :try_end_1c} :catchall_f

    :cond_1c
    return-void

    :goto_1d
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "prepare scan exception: %s"

    invoke-static {v1, v0, v2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public I()V
    .registers 5

    const-string v0, "stop"

    const-string v1, "ScanningRelativeLayout"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->d:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_2b

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_2b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->d:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_17

    goto :goto_2b

    :catchall_17
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "cancel animation exception: %s"

    invoke-static {v1, v0, v2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2b
    :goto_2b
    iget v0, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->b:F

    iput v0, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->a:F

    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    return-void
.end method

.method public V()V
    .registers 3

    const-string v0, "ScanningRelativeLayout"

    const-string v1, "start"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout$1;-><init>(Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 13

    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->S:Landroid/graphics/Bitmap;

    if-nez v0, :cond_8

    return-void

    :cond_8
    :try_start_8
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->F:Landroid/graphics/Bitmap;

    iget v1, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->a:F

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->L:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v1, v3, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v7, v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v8, v0

    iget-object v9, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->L:Landroid/graphics/Paint;

    const/16 v10, 0x1f

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v4, p1

    invoke-virtual/range {v4 .. v10}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;I)I

    move-result p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->L:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->e:Landroid/graphics/PorterDuffXfermode;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->S:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->L:Landroid/graphics/Paint;

    invoke-virtual {v4, v0, v3, v3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->L:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    invoke-virtual {v4, p1}, Landroid/graphics/Canvas;->restoreToCount(I)V
    :try_end_3e
    .catchall {:try_start_8 .. :try_end_3e} :catchall_3f

    return-void

    :catchall_3f
    move-exception v0

    move-object p1, v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "ScanningRelativeLayout"

    const-string v1, "dispatchDraw exception: %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public onDetachedFromWindow()V
    .registers 2

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->d:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->d:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_12
    return-void
.end method

.method public onSizeChanged(IIII)V
    .registers 5

    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/RelativeLayout;->onSizeChanged(IIII)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->C()V

    int-to-float p1, p1

    iput p1, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->c:F

    return-void
.end method

.method public setLeft(F)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->a:F

    return-void
.end method

.method public setRadius(I)V
    .registers 3

    iput p1, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->C:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    int-to-float p1, p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->setRectCornerRadius(F)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.ScanningRelativeLayout.AnonymousClass1 (com.huawei.openalliance.ad.views.ScanningRelativeLayout$1)
.class Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout$1;->Code:Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout$1;->Code:Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->Code(Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;)Landroid/animation/ValueAnimator;

    move-result-object v0

    if-nez v0, :cond_10

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout$1;->Code:Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->V(Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;)V

    goto :goto_25

    :catchall_e
    move-exception v0

    goto :goto_2f

    :cond_10
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout$1;->Code:Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->Code(Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;)Landroid/animation/ValueAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_25

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout$1;->Code:Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->Code(Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;)Landroid/animation/ValueAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_25
    :goto_25
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout$1;->Code:Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->Code(Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;)Landroid/animation/ValueAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V
    :try_end_2e
    .catchall {:try_start_0 .. :try_end_2e} :catchall_e

    return-void

    :goto_2f
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "ScanningRelativeLayout"

    const-string v2, "start scan exception: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.ScanningRelativeLayout.a (com.huawei.openalliance.ad.views.ScanningRelativeLayout$a)
.class Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private Code:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout$a;->Code:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout$a;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;

    if-eqz v0, :cond_1c

    if-eqz p1, :cond_1c

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/ScanningRelativeLayout;->setLeft(F)V

    invoke-virtual {v0}, Landroid/view/View;->postInvalidate()V

    :cond_1c
    return-void
.end method
