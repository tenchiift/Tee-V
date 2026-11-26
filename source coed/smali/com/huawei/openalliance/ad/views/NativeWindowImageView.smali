###### Class com.huawei.openalliance.ad.views.NativeWindowImageView (com.huawei.openalliance.ad.views.NativeWindowImageView)
.class public Lcom/huawei/openalliance/ad/views/NativeWindowImageView;
.super Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
.implements Landroid/view/ViewTreeObserver$OnScrollChangedListener;
.implements Lcom/huawei/hms/ads/ju;
.implements Lcom/huawei/openalliance/ad/utils/am;


# instance fields
.field private B:Landroid/view/View;

.field private C:Landroid/widget/ImageView;

.field private D:Landroid/graphics/drawable/Drawable;

.field private F:Lcom/huawei/openalliance/ad/inter/data/g;

.field private L:Landroid/graphics/Rect;

.field private S:Landroid/widget/ProgressBar;

.field private a:Landroid/graphics/Rect;

.field private b:F

.field private c:I

.field private d:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->a:Landroid/graphics/Rect;

    const v0, 0x3fa68000    # 1.3007812f

    iput v0, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->b:F

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->c:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->d:Z

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->a:Landroid/graphics/Rect;

    const p2, 0x3fa68000    # 1.3007812f

    iput p2, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->b:F

    const/4 p2, 0x0

    iput p2, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->c:I

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->d:Z

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->a:Landroid/graphics/Rect;

    const p2, 0x3fa68000    # 1.3007812f

    iput p2, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->b:F

    const/4 p2, 0x0

    iput p2, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->c:I

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->d:Z

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method private B()V
    .registers 3

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_10

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnScrollChangedListener(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_10
    return-void
.end method

.method private C()V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->S()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->V()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->D()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->L()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->a()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->F()V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/NativeWindowImageView;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->D:Landroid/graphics/drawable/Drawable;

    return-object p1
.end method

.method private Code(Landroid/content/Context;)V
    .registers 5

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/huawei/hms/ads/nativead/R$layout;->hiad_window_image_layout:I

    invoke-virtual {v0, v1, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    iput-object p0, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->B:Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/nativead/R$id;->window_image_content:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->C:Landroid/widget/ImageView;

    sget v0, Lcom/huawei/hms/ads/nativead/R$id;->window_image_progress:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->S:Landroid/widget/ProgressBar;

    const v0, 0x3fe38e39

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->setRatio(Ljava/lang/Float;)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    new-instance v0, Landroid/graphics/Rect;

    iget v1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget p1, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    const/4 v2, 0x0

    invoke-direct {v0, v2, v2, v1, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->L:Landroid/graphics/Rect;

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/NativeWindowImageView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->b()V

    return-void
.end method

.method private Code(I)Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->L:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    if-ge v0, p1, :cond_a

    const/4 p1, 0x0

    return p1

    :cond_a
    const/4 p1, 0x1

    return p1
.end method

.method private Code(Ljava/lang/Object;)Z
    .registers 3

    instance-of v0, p1, Lcom/huawei/openalliance/ad/views/PPSNativeView;

    if-nez v0, :cond_b

    instance-of p1, p1, Lcom/huawei/hms/ads/nativead/NativeView;

    if-eqz p1, :cond_9

    goto :goto_b

    :cond_9
    const/4 p1, 0x0

    return p1

    :cond_b
    :goto_b
    const/4 p1, 0x1

    return p1
.end method

.method private D()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->B:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_10

    const-string v0, "NativeWindowImageView"

    const-string v1, "invalid parent obj"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_10
    check-cast v0, Landroid/view/View;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->L:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    return-void
.end method

.method private F()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->D:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->C:Landroid/widget/ImageView;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->D:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    if-eqz v0, :cond_1c

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    int-to-float v0, v0

    div-float/2addr v1, v0

    goto :goto_1e

    :cond_1c
    const/high16 v1, 0x3f800000    # 1.0f

    :goto_1e
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    invoke-virtual {v0, v1, v1}, Landroid/graphics/Matrix;->setScale(FF)V

    iget v1, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->c:I

    int-to-float v1, v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->C:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->C:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method private I()V
    .registers 3

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnScrollChangedListener(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnScrollChangedListener(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_16
    return-void
.end method

.method private L()V
    .registers 6

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/View;->getLocalVisibleRect(Landroid/graphics/Rect;)Z

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p0, v1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->a:Landroid/graphics/Rect;

    iget v3, v1, Landroid/graphics/Rect;->left:I

    iget v4, v0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v3, v4

    iput v3, v2, Landroid/graphics/Rect;->left:I

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v4

    add-int/2addr v4, v3

    iput v4, v2, Landroid/graphics/Rect;->right:I

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->a:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    iget v0, v0, Landroid/graphics/Rect;->top:I

    sub-int/2addr v1, v0

    iput v1, v2, Landroid/graphics/Rect;->top:I

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    add-int/2addr v0, v1

    iput v0, v2, Landroid/graphics/Rect;->bottom:I

    return-void
.end method

.method private S()Z
    .registers 3

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    if-lez v1, :cond_16

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    if-lez v0, :cond_16

    const/4 v0, 0x1

    return v0

    :cond_16
    const/4 v0, 0x0

    return v0
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/NativeWindowImageView;)Landroid/graphics/drawable/Drawable;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->D:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method private V()V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->d:Z

    if-nez v0, :cond_5

    goto :goto_22

    :cond_5
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->B:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    :goto_b
    if-eqz v0, :cond_18

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->Code(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_18

    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    goto :goto_b

    :cond_18
    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->Code(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    check-cast v0, Landroid/view/View;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->B:Landroid/view/View;

    :cond_22
    :goto_22
    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/NativeWindowImageView;Landroid/graphics/drawable/Drawable;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private a()V
    .registers 8

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->b:F

    mul-float v0, v0, v1

    float-to-int v0, v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->Code(I)Z

    move-result v1

    if-nez v1, :cond_11

    return-void

    :cond_11
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->L:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    sub-int/2addr v1, v0

    div-int/lit8 v1, v1, 0x2

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->a:Landroid/graphics/Rect;

    iget v3, v2, Landroid/graphics/Rect;->top:I

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->L:Landroid/graphics/Rect;

    iget v5, v4, Landroid/graphics/Rect;->top:I

    sub-int v6, v3, v5

    if-gt v6, v1, :cond_2a

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->c:I

    return-void

    :cond_2a
    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    iget v6, v2, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v4, v6

    if-gt v4, v1, :cond_39

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v1

    sub-int/2addr v1, v0

    iput v1, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->c:I

    return-void

    :cond_39
    add-int/2addr v5, v1

    sub-int/2addr v5, v3

    iput v5, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->c:I

    return-void
.end method

.method private b()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->D:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->D:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    if-eqz v1, :cond_15

    if-eqz v0, :cond_15

    int-to-float v1, v1

    int-to-float v0, v0

    div-float/2addr v1, v0

    iput v1, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->b:F

    :cond_15
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->C()V

    return-void
.end method

.method private setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    .registers 4

    if-eqz p1, :cond_21

    instance-of v0, p1, Lcom/huawei/hms/ads/dt;

    if-eqz v0, :cond_12

    move-object v0, p1

    check-cast v0, Lcom/huawei/hms/ads/dt;

    new-instance v1, Lcom/huawei/openalliance/ad/views/NativeWindowImageView$1;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/views/NativeWindowImageView$1;-><init>(Lcom/huawei/openalliance/ad/views/NativeWindowImageView;)V

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/dt;->Code(Lcom/huawei/hms/ads/dv;)V

    goto :goto_15

    :cond_12
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->b()V

    :goto_15
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->C:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->S:Landroid/widget/ProgressBar;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_21
    return-void
.end method


# virtual methods
.method public Code()V
    .registers 3

    const-string v0, "NativeWindowImageView"

    const-string v1, "load image fail"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public Code(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .registers 3

    new-instance p1, Lcom/huawei/openalliance/ad/views/NativeWindowImageView$2;

    invoke-direct {p1, p0, p2}, Lcom/huawei/openalliance/ad/views/NativeWindowImageView$2;-><init>(Lcom/huawei/openalliance/ad/views/NativeWindowImageView;Landroid/graphics/drawable/Drawable;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onAttachedToWindow()V
    .registers 1

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAttachedToWindow()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->I()V

    return-void
.end method

.method public onDetachedFromWindow()V
    .registers 1

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->B()V

    return-void
.end method

.method public onGlobalLayout()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->C()V

    return-void
.end method

.method public onLayout(ZIIII)V
    .registers 6

    invoke-super/range {p0 .. p5}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->onLayout(ZIIII)V

    move-object p1, p0

    iget-object p2, p1, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->C:Landroid/widget/ImageView;

    invoke-virtual {p2}, Landroid/view/View;->getMeasuredWidth()I

    move-result p3

    iget-object p4, p1, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->C:Landroid/widget/ImageView;

    invoke-virtual {p4}, Landroid/view/View;->getMeasuredHeight()I

    move-result p4

    const/4 p5, 0x0

    invoke-virtual {p2, p5, p5, p3, p4}, Landroid/view/View;->layout(IIII)V

    return-void
.end method

.method public onMeasure(II)V
    .registers 5

    const/4 p2, 0x0

    invoke-static {p2, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    invoke-super {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->onMeasure(II)V

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    int-to-float p2, p1

    iget v0, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->b:F

    mul-float p2, p2, v0

    float-to-int p2, p2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->C:Landroid/widget/ImageView;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {p1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    invoke-static {p2, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    invoke-virtual {v0, p1, p2}, Landroid/view/View;->measure(II)V

    return-void
.end method

.method public onScrollChanged()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->C()V

    return-void
.end method

.method public setDisplayView(Landroid/view/View;)V
    .registers 3

    if-eqz p1, :cond_7

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->d:Z

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->B:Landroid/view/View;

    :cond_7
    return-void
.end method

.method public setNativeAd(Lcom/huawei/openalliance/ad/inter/data/g;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->F:Lcom/huawei/openalliance/ad/inter/data/g;

    if-eqz p1, :cond_3f

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/g;->Z()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/inter/data/k;

    if-nez v0, :cond_1b

    goto :goto_c

    :cond_1b
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/k;->Z()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;-><init>()V

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->I(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/k;->I()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->V(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/k;->S()Z

    move-result p1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->V(Z)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, v1, p0}, Lcom/huawei/openalliance/ad/utils/z;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/beans/inner/SourceParam;Lcom/huawei/openalliance/ad/utils/am;)V

    :cond_3c
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    :cond_3f
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.NativeWindowImageView.AnonymousClass1 (com.huawei.openalliance.ad.views.NativeWindowImageView$1)
.class Lcom/huawei/openalliance/ad/views/NativeWindowImageView$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/dv;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/NativeWindowImageView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/NativeWindowImageView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView$1;->Code:Lcom/huawei/openalliance/ad/views/NativeWindowImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView$1;->Code:Lcom/huawei/openalliance/ad/views/NativeWindowImageView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->Code(Lcom/huawei/openalliance/ad/views/NativeWindowImageView;)V

    return-void
.end method

.method public I()V
    .registers 1

    return-void
.end method

.method public V()V
    .registers 1

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.NativeWindowImageView.AnonymousClass2 (com.huawei.openalliance.ad.views.NativeWindowImageView$2)
.class Lcom/huawei/openalliance/ad/views/NativeWindowImageView$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/graphics/drawable/Drawable;

.field final synthetic V:Lcom/huawei/openalliance/ad/views/NativeWindowImageView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/NativeWindowImageView;Landroid/graphics/drawable/Drawable;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView$2;->V:Lcom/huawei/openalliance/ad/views/NativeWindowImageView;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView$2;->Code:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView$2;->V:Lcom/huawei/openalliance/ad/views/NativeWindowImageView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView$2;->Code:Landroid/graphics/drawable/Drawable;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->Code(Lcom/huawei/openalliance/ad/views/NativeWindowImageView;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeWindowImageView$2;->V:Lcom/huawei/openalliance/ad/views/NativeWindowImageView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->V(Lcom/huawei/openalliance/ad/views/NativeWindowImageView;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;->V(Lcom/huawei/openalliance/ad/views/NativeWindowImageView;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
