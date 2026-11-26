###### Class com.huawei.openalliance.ad.views.AppDownBtnContainer (com.huawei.openalliance.ad.views.AppDownBtnContainer)
.class public abstract Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;
.super Landroid/widget/RelativeLayout;

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/huawei/openalliance/ad/views/ProgressButton$a;


# instance fields
.field private B:Lcom/huawei/openalliance/ad/views/ProgressButton;

.field private C:Landroid/widget/ImageView;

.field private D:Z

.field private F:I

.field private L:Z

.field private S:Landroid/widget/RelativeLayout$LayoutParams;

.field protected V:Lcom/huawei/openalliance/ad/views/a;

.field private a:I

.field private b:I

.field private c:I

.field private d:I

.field private e:Z

.field private f:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->D:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->L:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->e:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->f:Z

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->Code(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 5

    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->D:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->L:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->e:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->f:Z

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->Code(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x0

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->D:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->L:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->e:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->f:Z

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->Code(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 5
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 p3, 0x0

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->D:Z

    const/4 p4, 0x1

    iput-boolean p4, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->L:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->e:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->f:Z

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->Code(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private Code(Landroid/content/Context;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    :cond_3
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->C:Landroid/widget/ImageView;

    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->F:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/huawei/hms/ads/nativead/R$drawable;->hiad_app_down_cancel_btn:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->C:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v0, -0x2

    invoke-direct {p1, v0, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->S:Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->B:Lcom/huawei/openalliance/ad/views/ProgressButton;

    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v0

    const/16 v1, 0x13

    invoke-virtual {p1, v1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->S:Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v0, 0xf

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    return-void
.end method

.method private Code(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 6

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->V(Landroid/content/Context;Landroid/util/AttributeSet;)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->D:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "AppDownBtnContainer"

    const-string v2, "init, create with attrs: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v0, Lcom/huawei/openalliance/ad/views/ProgressButton;

    invoke-direct {v0, p1, p2}, Lcom/huawei/openalliance/ad/views/ProgressButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->B:Lcom/huawei/openalliance/ad/views/ProgressButton;

    sget p2, Lcom/huawei/hms/ads/nativead/R$id;->haid_down_btn_cancel_btn:I

    invoke-virtual {v0, p2}, Landroid/view/View;->setId(I)V

    invoke-virtual {p0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->B:Lcom/huawei/openalliance/ad/views/ProgressButton;

    invoke-virtual {p2, p0}, Lcom/huawei/openalliance/ad/views/ProgressButton;->setResetListener(Lcom/huawei/openalliance/ad/views/ProgressButton$a;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->B:Lcom/huawei/openalliance/ad/views/ProgressButton;

    invoke-virtual {p2, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->B:Lcom/huawei/openalliance/ad/views/ProgressButton;

    invoke-virtual {p0, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->V(I)V

    return-void
.end method

.method private static Code(Lcom/huawei/openalliance/ad/download/app/k;)Z
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/download/app/k;->B:Lcom/huawei/openalliance/ad/download/app/k;

    if-eq v0, p0, :cond_b

    sget-object v0, Lcom/huawei/openalliance/ad/download/app/k;->V:Lcom/huawei/openalliance/ad/download/app/k;

    if-ne v0, p0, :cond_9

    goto :goto_b

    :cond_9
    const/4 p0, 0x0

    return p0

    :cond_b
    :goto_b
    const/4 p0, 0x1

    return p0
.end method

.method private I(I)V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->L:Z

    if-nez v0, :cond_9

    iget v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->c:I

    if-lez v0, :cond_9

    return-void

    :cond_9
    iget v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->a:I

    if-lez v0, :cond_12

    if-le p1, v0, :cond_12

    iput v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->c:I

    return-void

    :cond_12
    iget v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->b:I

    if-lez v0, :cond_1b

    if-ge p1, v0, :cond_1b

    iput v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->c:I

    return-void

    :cond_1b
    iput p1, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->c:I

    return-void
.end method

.method private V()V
    .registers 3

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_11

    iget v1, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->d:I

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget v1, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->c:I

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_11
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->e:Z

    if-eqz v0, :cond_1a

    iget v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->d:I

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->V(I)V

    :cond_1a
    return-void
.end method

.method private V(I)V
    .registers 9

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x42200000    # 40.0f

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result v0

    const/high16 v1, 0x41400000    # 12.0f

    if-ge p1, v0, :cond_17

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result v0

    goto :goto_21

    :cond_17
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result v0

    :goto_21
    iput v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->F:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v2, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->F:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    const/4 v0, 0x1

    aput-object v2, v4, v0

    const-string v2, "AppDownBtnContainer"

    const-string v6, "btnHeight: %s, cancelBtnSize: %s"

    invoke-static {v2, v6, v4}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->S:Landroid/widget/RelativeLayout$LayoutParams;

    iput p1, v4, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    iput p1, v4, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    iget v4, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->F:I

    sub-int/2addr p1, v4

    div-int/2addr p1, v3

    if-gtz p1, :cond_5e

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->S:Landroid/widget/RelativeLayout$LayoutParams;

    iput v4, p1, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    iput v4, p1, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v1}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    const/4 p1, 0x0

    :cond_5e
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->C:Landroid/widget/ImageView;

    invoke-virtual {v1, p1, p1, p1, p1}, Landroid/view/View;->setPaddingRelative(IIII)V

    :try_start_63
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->C:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eq p1, p0, :cond_75

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->C:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->S:Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {p0, p1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_72
    .catchall {:try_start_63 .. :try_end_72} :catchall_73

    return-void

    :catchall_73
    move-exception p1

    goto :goto_76

    :cond_75
    return-void

    :goto_76
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v5

    const-string p1, "add cancel btn ex: %s"

    invoke-static {v2, p1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private V(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 7

    if-eqz p1, :cond_48

    if-nez p2, :cond_5

    goto :goto_48

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->D:Z

    sget-object v1, Lcom/huawei/hms/ads/nativead/R$styleable;->hiad_progress_button:[I

    invoke-virtual {p1, p2, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 p2, 0x0

    :try_start_f
    sget v1, Lcom/huawei/hms/ads/nativead/R$styleable;->hiad_progress_button_hiad_resetWidth:I

    invoke-virtual {p1, v1, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v1

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->L:Z

    sget v1, Lcom/huawei/hms/ads/nativead/R$styleable;->hiad_progress_button_hiad_maxWidth:I

    invoke-virtual {p1, v1, p2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->a:I

    sget v1, Lcom/huawei/hms/ads/nativead/R$styleable;->hiad_progress_button_hiad_minWidth:I

    invoke-virtual {p1, v1, p2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->b:I
    :try_end_27
    .catchall {:try_start_f .. :try_end_27} :catchall_2b

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void

    :catchall_2b
    move-exception v1

    :try_start_2c
    const-string v2, "AppDownBtnContainer"

    const-string v3, "parseAttrs ex: %s"

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v1, v0, p2

    invoke-static {v2, v3, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_3f
    .catchall {:try_start_2c .. :try_end_3f} :catchall_43

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void

    :catchall_43
    move-exception p2

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    throw p2

    :cond_48
    :goto_48
    return-void
.end method

.method private getCancelBtnDrawable()Landroid/graphics/drawable/Drawable;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->V:Lcom/huawei/openalliance/ad/views/a;

    if-nez v0, :cond_13

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/huawei/hms/ads/nativead/R$drawable;->hiad_app_down_cancel_btn:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0

    :cond_13
    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/a;->B:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method


# virtual methods
.method public Code(II)V
    .registers 7

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    const-string v0, "AppDownBtnContainer"

    const-string v1, "on size reset: %s, %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-lez p1, :cond_2e

    if-gtz p2, :cond_1d

    goto :goto_2e

    :cond_1d
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->f:Z

    if-eqz v0, :cond_26

    iput p1, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->c:I

    iput-boolean v3, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->f:Z

    goto :goto_29

    :cond_26
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->I(I)V

    :goto_29
    iput p2, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->d:I

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->V()V

    :cond_2e
    :goto_2e
    return-void
.end method

.method public Code(IIII)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->B:Lcom/huawei/openalliance/ad/views/ProgressButton;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/view/View;->setPadding(IIII)V

    return-void
.end method

.method public Code(Landroid/graphics/drawable/Drawable;I)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->B:Lcom/huawei/openalliance/ad/views/ProgressButton;

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/views/ProgressButton;->Code(Landroid/graphics/drawable/Drawable;I)V

    return-void
.end method

.method public Code(Landroid/view/View$OnClickListener;)V
    .registers 3

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->B:Lcom/huawei/openalliance/ad/views/ProgressButton;

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public Code()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->B:Lcom/huawei/openalliance/ad/views/ProgressButton;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/ProgressButton;->Code()Z

    move-result v0

    return v0
.end method

.method public V(IIII)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->B:Lcom/huawei/openalliance/ad/views/ProgressButton;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/view/View;->setPaddingRelative(IIII)V

    return-void
.end method

.method public V(Lcom/huawei/openalliance/ad/download/app/k;)V
    .registers 6

    if-nez p1, :cond_3

    goto :goto_2a

    :cond_3
    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->Code(Lcom/huawei/openalliance/ad/download/app/k;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->e:Z

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "AppDownBtnContainer"

    const-string v3, "configCancelBtn, status: %s"

    invoke-static {p1, v3, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->e:Z

    if-nez v1, :cond_3d

    :try_start_1a
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->C:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-ne v1, p0, :cond_2a

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->C:Landroid/widget/ImageView;

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_27
    .catchall {:try_start_1a .. :try_end_27} :catchall_28

    return-void

    :catchall_28
    move-exception v1

    goto :goto_2b

    :cond_2a
    :goto_2a
    return-void

    :goto_2b
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v1, v0, v2

    const-string v1, "remove cancel btn ex: %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_3d
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->C:Landroid/widget/ImageView;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->getCancelBtnDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    if-gtz p1, :cond_55

    new-instance p1, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer$1;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer$1;-><init>(Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_55
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->V(I)V

    return-void
.end method

.method public getProgress()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->B:Lcom/huawei/openalliance/ad/views/ProgressButton;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/ProgressButton;->getProgress()I

    move-result v0

    return v0
.end method

.method public getProgressDrawable()Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->B:Lcom/huawei/openalliance/ad/views/ProgressButton;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/ProgressButton;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method public getPromptRect()Landroid/graphics/Rect;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->B:Lcom/huawei/openalliance/ad/views/ProgressButton;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/ProgressButton;->getPromptRect()Landroid/graphics/Rect;

    move-result-object v0

    return-object v0
.end method

.method public abstract getStatus()Lcom/huawei/openalliance/ad/download/app/k;
.end method

.method public getText()Ljava/lang/CharSequence;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->B:Lcom/huawei/openalliance/ad/views/ProgressButton;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/ProgressButton;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .registers 2

    return-void
.end method

.method public onMeasure(II)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->B:Lcom/huawei/openalliance/ad/views/ProgressButton;

    if-eqz v0, :cond_49

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->D:Z

    if-eqz v1, :cond_49

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget v1, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->d:I

    if-lez v1, :cond_1e

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_1e
    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->L:Z

    if-eqz v1, :cond_28

    iget v1, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->c:I

    if-lez v1, :cond_28

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    :cond_28
    iget v1, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->a:I

    if-lez v1, :cond_32

    iget v2, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-le v2, v1, :cond_32

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    :cond_32
    iget v1, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->b:I

    if-lez v1, :cond_3c

    iget v2, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-ge v2, v1, :cond_3c

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    :cond_3c
    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-lez v1, :cond_49

    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-lez v1, :cond_49

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->B:Lcom/huawei/openalliance/ad/views/ProgressButton;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_49
    invoke-super {p0, p1, p2}, Landroid/widget/RelativeLayout;->onMeasure(II)V

    return-void
.end method

.method public setCancelBtnClickListener(Landroid/view/View$OnClickListener;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->C:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setFixedWidth(Z)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->B:Lcom/huawei/openalliance/ad/views/ProgressButton;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/ProgressButton;->setFixedWidth(Z)V

    return-void
.end method

.method public setFontFamily(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->B:Lcom/huawei/openalliance/ad/views/ProgressButton;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/ProgressButton;->setFontFamily(Ljava/lang/String;)V

    return-void
.end method

.method public setLayoutParamsSkipSizeReset(Landroid/view/ViewGroup$LayoutParams;)V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->f:Z

    invoke-virtual {p0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setMax(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->B:Lcom/huawei/openalliance/ad/views/ProgressButton;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/ProgressButton;->setMax(I)V

    return-void
.end method

.method public setMaxWidth(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->B:Lcom/huawei/openalliance/ad/views/ProgressButton;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/ProgressButton;->setMaxWidth(I)V

    return-void
.end method

.method public setMinWidth(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->B:Lcom/huawei/openalliance/ad/views/ProgressButton;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/ProgressButton;->setMinWidth(I)V

    return-void
.end method

.method public setPaintTypeface(Landroid/graphics/Typeface;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->B:Lcom/huawei/openalliance/ad/views/ProgressButton;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/ProgressButton;->setPaintTypeface(Landroid/graphics/Typeface;)V

    return-void
.end method

.method public setProgress(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->B:Lcom/huawei/openalliance/ad/views/ProgressButton;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/ProgressButton;->setProgress(I)V

    return-void
.end method

.method public setProgressDrawable(Landroid/graphics/drawable/Drawable;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->B:Lcom/huawei/openalliance/ad/views/ProgressButton;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/ProgressButton;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setResetWidth(Z)V
    .registers 3

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->L:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->B:Lcom/huawei/openalliance/ad/views/ProgressButton;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/ProgressButton;->setResetWidth(Z)V

    return-void
.end method

.method public setText(Ljava/lang/CharSequence;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->B:Lcom/huawei/openalliance/ad/views/ProgressButton;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->getStatus()Lcom/huawei/openalliance/ad/download/app/k;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->Code(Lcom/huawei/openalliance/ad/download/app/k;)Z

    move-result v1

    invoke-virtual {v0, p1, v1}, Lcom/huawei/openalliance/ad/views/ProgressButton;->Code(Ljava/lang/CharSequence;Z)V

    return-void
.end method

.method public setTextColor(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->B:Lcom/huawei/openalliance/ad/views/ProgressButton;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/ProgressButton;->setTextColor(I)V

    return-void
.end method

.method public setTextSize(F)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->B:Lcom/huawei/openalliance/ad/views/ProgressButton;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/ProgressButton;->setTextSize(F)V

    return-void
.end method

.method public setVisibilityInner(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->B:Lcom/huawei/openalliance/ad/views/ProgressButton;

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.AppDownBtnContainer.AnonymousClass1 (com.huawei.openalliance.ad.views.AppDownBtnContainer$1)
.class Lcom/huawei/openalliance/ad/views/AppDownBtnContainer$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer$1;->Code:Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v0, "AppDownBtnContainer"

    const-string v1, "post run"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer$1;->Code:Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->Code(Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;I)V

    return-void
.end method
