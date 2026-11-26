###### Class com.huawei.openalliance.ad.ppskit.views.dsa.DomesticDsaView (com.huawei.openalliance.ad.ppskit.views.dsa.DomesticDsaView)
.class public Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;
.super Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;


# static fields
.field private static final q:Ljava/lang/String; = "DomesticDsaView"

.field private static final r:F = 0.66f

.field private static final s:F = 0.5f

.field private static final t:F = 0.5f

.field private static final u:F = 0.28f


# instance fields
.field private A:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field private B:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$c;

.field private C:Lcom/huawei/openalliance/ad/ppskit/views/dsa/a;

.field protected p:Ljava/lang/Boolean;

.field private v:Landroid/widget/RelativeLayout;

.field private w:Landroid/widget/TextView;

.field private x:Landroid/view/View;

.field private y:Landroid/widget/RelativeLayout;

.field private z:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;)Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$c;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->B:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$c;

    return-object p0
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/views/dsa/a;)V
    .registers 4

    const-string v0, "DomesticDsaView"

    const-string v1, "initWhyThisAd"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->y:Landroid/widget/RelativeLayout;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView$2;

    invoke-direct {v1, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;Lcom/huawei/openalliance/ad/ppskit/views/dsa/a;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->A:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-object p0
.end method

.method private d()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->C:Lcom/huawei/openalliance/ad/ppskit/views/dsa/a;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->a(Lcom/huawei/openalliance/ad/ppskit/views/dsa/a;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->e()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->a()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->f()V

    return-void
.end method

.method private e()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->x:Landroid/view/View;

    const-string v1, "DomesticDsaView"

    if-eqz v0, :cond_50

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->v:Landroid/widget/RelativeLayout;

    if-nez v0, :cond_b

    goto :goto_50

    :cond_b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->p:Ljava/lang/Boolean;

    if-eqz v0, :cond_4a

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_16

    goto :goto_4a

    :cond_16
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->x:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->v:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->v:Landroid/widget/RelativeLayout;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView$1;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->A:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->bl()Z

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->A:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->bk()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(ZLjava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_49

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->y:Landroid/widget/RelativeLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->x:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_49
    return-void

    :cond_4a
    :goto_4a
    const-string v0, "not need show splash feedback"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_50
    :goto_50
    const-string v0, "partingLine or splashFeedbackClick view not init"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private f()V
    .registers 4

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->h(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_1c

    :cond_b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->w:Landroid/widget/TextView;

    const/high16 v1, 0x41e00000    # 28.0f

    const/4 v2, 0x1

    if-eqz v0, :cond_15

    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_15
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->z:Landroid/widget/TextView;

    if-eqz v0, :cond_1c

    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_1c
    :goto_1c
    return-void
.end method

.method private g()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->c:Landroid/view/View;

    if-eqz v0, :cond_43

    const/4 v0, 0x0

    invoke-static {v0, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    invoke-static {v0, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->c:Landroid/view/View;

    invoke-virtual {v3, v1, v2}, Landroid/view/View;->measure(II)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->c:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->p(Landroid/content/Context;)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->d:F

    mul-float v2, v2, v1

    float-to-int v2, v2

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->h:I

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->h:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v1, v3, v0

    const/4 v0, 0x1

    aput-object v2, v3, v0

    const-string v0, "DomesticDsaView"

    const-string v1, "fitTvViewWidth: viewWidthPercent: %s, mViewWidth: %s"

    invoke-static {v0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_43
    return-void
.end method


# virtual methods
.method public a()V
    .registers 8

    const-string v0, "DomesticDsaView"

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_4
    const-string v3, "adapterView mFeedbackViewPaddingLeft = %s, mFeedbackViewPaddingRight= %s"

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->k:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->l:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v4, v6, v2

    aput-object v5, v6, v1

    invoke-static {v0, v3, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->b()Z

    move-result v3

    if-nez v3, :cond_23

    return-void

    :cond_23
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->b:Landroid/view/View;

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->k:I

    iget v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->l:I

    invoke-virtual {v3, v4, v2, v5, v2}, Landroid/view/View;->setPadding(IIII)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->b:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->requestLayout()V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->b:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->o:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {v3, v4}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
    :try_end_3c
    .catchall {:try_start_4 .. :try_end_3c} :catchall_3d

    return-void

    :catchall_3d
    move-exception v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v3, v1, v2

    const-string v2, "adapterView error, %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public a(Landroid/content/Context;)V
    .registers 4

    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->z(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0d00b8

    invoke-virtual {p1, v0, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    goto :goto_23

    :catchall_16
    move-exception p1

    goto :goto_6e

    :cond_18
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0d00b7

    invoke-virtual {p1, v0, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    :goto_23
    if-nez p1, :cond_26

    return-void

    :cond_26
    const v0, 0x7f0a068e

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->b:Landroid/view/View;

    const v0, 0x7f0a06c0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->c:Landroid/view/View;

    const v0, 0x7f0a10f6

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->x:Landroid/view/View;

    const v0, 0x7f0a10f5

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->v:Landroid/widget/RelativeLayout;

    const v0, 0x7f0a10f8

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->w:Landroid/widget/TextView;

    const v0, 0x7f0a13b1

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->y:Landroid/widget/RelativeLayout;

    const v0, 0x7f0a13b4

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->z:Landroid/widget/TextView;
    :try_end_6d
    .catchall {:try_start_0 .. :try_end_6d} :catchall_16

    return-void

    :goto_6e
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "DomesticDsaView"

    const-string v1, "initView error, %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public a(ZLcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$c;)V
    .registers 3

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->p:Ljava/lang/Boolean;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->B:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$c;

    return-void
.end method

.method public b(Landroid/content/Context;)V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->c()Z

    move-result p1

    if-nez p1, :cond_7

    goto :goto_32

    :cond_7
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0801bc

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->b(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object p1

    const v0, 0x7f0a13b3

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    if-eqz v0, :cond_24

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_24
    const v0, 0x7f0a10f7

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    if-eqz v0, :cond_32

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_32
    :goto_32
    return-void
.end method

.method public c()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->y:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/view/View;->performClick()Z

    :cond_7
    return-void
.end method

.method public c(Landroid/content/Context;)V
    .registers 4

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->l(Landroid/content/Context;)Z

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    if-eqz v0, :cond_b

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->d:F

    return-void

    :cond_b
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->m(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->n(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1a

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->d:F

    return-void

    :cond_1a
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->z(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_26

    const p1, 0x3e8f5c29    # 0.28f

    :goto_23
    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->d:F

    return-void

    :cond_26
    const p1, 0x3f28f5c3    # 0.66f

    goto :goto_23
.end method

.method public d(Landroid/content/Context;)V
    .registers 3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->z(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->g()V

    return-void

    :cond_e
    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->d(Landroid/content/Context;)V

    return-void
.end method

.method public setAdContentData(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    :cond_3
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->A:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->aC()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->X(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->A:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->aD()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->A:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->i()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->e(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->A:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->h()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->A:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->av()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->v(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->A:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->aw()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->A:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->aE()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->x(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->d()V

    return-void
.end method

.method public setContentInfo(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 2

    if-nez p1, :cond_3

    return-void

    :cond_3
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->A:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->d()V

    return-void
.end method

.method public setDsaJumpListener(Lcom/huawei/openalliance/ad/ppskit/views/dsa/a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->C:Lcom/huawei/openalliance/ad/ppskit/views/dsa/a;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.dsa.DomesticDsaView.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.dsa.DomesticDsaView$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->a(Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;)Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$c;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->a(Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;)Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$c;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$c;->a(Landroid/view/View;)V

    :cond_11
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.dsa.DomesticDsaView.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.views.dsa.DomesticDsaView$2)
.class Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/dsa/a;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;Lcom/huawei/openalliance/ad/ppskit/views/dsa/a;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView$2;->b:Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/dsa/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    const-string p1, "why this ad click"

    const-string v0, "DomesticDsaView"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView$2;->b:Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView$2;->b:Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->b(Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "jump to dsa page: %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p1, :cond_2f

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/dsa/a;

    if-eqz p1, :cond_2f

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/views/dsa/a;->a()V

    :cond_2f
    return-void
.end method
