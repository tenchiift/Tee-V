###### Class com.huawei.openalliance.ad.views.dsa.DomesticDsaView (com.huawei.openalliance.ad.views.dsa.DomesticDsaView)
.class public Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;
.super Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;


# static fields
.field private static final g:Ljava/lang/String; = "DomesticDsaView"

.field private static final h:F = 0.56f

.field private static final i:F = 0.4f

.field private static final j:F = 0.4f


# instance fields
.field protected f:Ljava/lang/Boolean;

.field private k:Landroid/widget/RelativeLayout;

.field private l:Landroid/widget/TextView;

.field private m:Landroid/view/View;

.field private n:Landroid/widget/RelativeLayout;

.field private o:Landroid/widget/TextView;

.field private p:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

.field private q:Lcom/huawei/openalliance/ad/views/PPSLabelView$d;

.field private r:Lcom/huawei/openalliance/ad/views/dsa/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public static synthetic B(Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;)Landroid/widget/TextView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->l:Landroid/widget/TextView;

    return-object p0
.end method

.method private B()V
    .registers 4

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/w;->d(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_1c

    :cond_b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->l:Landroid/widget/TextView;

    const/high16 v1, 0x41e00000    # 28.0f

    const/4 v2, 0x1

    if-eqz v0, :cond_15

    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_15
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->o:Landroid/widget/TextView;

    if-eqz v0, :cond_1c

    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_1c
    :goto_1c
    return-void
.end method

.method private C()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->l:Landroid/widget/TextView;

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_14

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->l:Landroid/widget/TextView;

    new-instance v1, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView$3;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView$3;-><init>(Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_14
    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;)Lcom/huawei/openalliance/ad/views/PPSLabelView$d;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->q:Lcom/huawei/openalliance/ad/views/PPSLabelView$d;

    return-object p0
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;)Lcom/huawei/openalliance/ad/views/dsa/a;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->r:Lcom/huawei/openalliance/ad/views/dsa/a;

    return-object p0
.end method

.method private I()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->m:Landroid/view/View;

    const-string v1, "DomesticDsaView"

    if-eqz v0, :cond_50

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->k:Landroid/widget/RelativeLayout;

    if-nez v0, :cond_b

    goto :goto_50

    :cond_b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->f:Ljava/lang/Boolean;

    if-eqz v0, :cond_4a

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_16

    goto :goto_4a

    :cond_16
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->m:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->k:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->k:Landroid/widget/RelativeLayout;

    new-instance v1, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView$1;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView$1;-><init>(Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->p:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aP()Z

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->p:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aO()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/w;->Code(ZLjava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_49

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->n:Landroid/widget/RelativeLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->m:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_49
    return-void

    :cond_4a
    :goto_4a
    const-string v0, "not need show splash feedback"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_50
    :goto_50
    const-string v0, "partingLine or splashFeedbackClick view not init"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;)Lcom/huawei/openalliance/ad/inter/data/AdContentData;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->p:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    return-object p0
.end method

.method public static synthetic Z(Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;)Landroid/widget/TextView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->o:Landroid/widget/TextView;

    return-object p0
.end method

.method private Z()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->n:Landroid/widget/RelativeLayout;

    new-instance v1, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView$2;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView$2;-><init>(Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 8

    const-string v0, "DomesticDsaView"

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_4
    const-string v3, "adapterView mFeedbackViewPaddingLeft = %s, mFeedbackViewPaddingRight= %s"

    iget v4, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->b:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v5, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->c:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v4, v6, v2

    aput-object v5, v6, v1

    invoke-static {v0, v3, v6}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->V()Z

    move-result v3

    if-nez v3, :cond_23

    return-void

    :cond_23
    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->I:Landroid/view/View;

    iget v4, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->b:I

    iget v5, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->c:I

    invoke-virtual {v3, v4, v2, v5, v2}, Landroid/view/View;->setPadding(IIII)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->I:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->requestLayout()V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->I:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->e:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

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

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public Code(Landroid/content/Context;)V
    .registers 4

    :try_start_0
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcom/huawei/hms/ads/base/R$layout;->hiad_domestic_dsa_view:I

    invoke-virtual {p1, v0, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    sget v0, Lcom/huawei/hms/ads/base/R$id;->dom_dsa_view_root:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->I:Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/base/R$id;->dsa_scrollview:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->B:Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/base/R$id;->splash_feedback_line:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->m:Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/base/R$id;->splash_feedback_btn:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->k:Landroid/widget/RelativeLayout;

    sget v0, Lcom/huawei/hms/ads/base/R$id;->splash_feedback_tv:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->l:Landroid/widget/TextView;

    sget v0, Lcom/huawei/hms/ads/base/R$id;->why_this_ad_btn:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->n:Landroid/widget/RelativeLayout;

    sget v0, Lcom/huawei/hms/ads/base/R$id;->why_this_ad_tv:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->o:Landroid/widget/TextView;
    :try_end_4a
    .catchall {:try_start_0 .. :try_end_4a} :catchall_4b

    return-void

    :catchall_4b
    move-exception p1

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

    invoke-static {p1, v1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public Code(ZLcom/huawei/openalliance/ad/views/PPSLabelView$d;)V
    .registers 3

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->f:Ljava/lang/Boolean;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->q:Lcom/huawei/openalliance/ad/views/PPSLabelView$d;

    return-void
.end method

.method public I(Landroid/content/Context;)V
    .registers 4

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/m;->B(Landroid/content/Context;)Z

    move-result v0

    const v1, 0x3ecccccd    # 0.4f

    if-eqz v0, :cond_c

    iput v1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->C:F

    return-void

    :cond_c
    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/m;->S(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/m;->F(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_1b

    iput v1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->C:F

    return-void

    :cond_1b
    const p1, 0x3f0f5c29    # 0.56f

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->C:F

    return-void
.end method

.method public V(Landroid/content/Context;)V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/bb;->I()Z

    move-result p1

    if-nez p1, :cond_7

    goto :goto_2f

    :cond_7
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/huawei/hms/ads/base/R$drawable;->hiad_feedback_right_arrow:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/z;->V(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object p1

    sget v0, Lcom/huawei/hms/ads/base/R$id;->why_this_ad_right_arrow:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    if-eqz v0, :cond_22

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_22
    sget v0, Lcom/huawei/hms/ads/base/R$id;->splash_feedback_right_arrow:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    if-eqz v0, :cond_2f

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_2f
    :goto_2f
    return-void
.end method

.method public Z(Landroid/content/Context;)V
    .registers 3

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->Z(Landroid/content/Context;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->B:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    const/4 v0, -0x2

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->B:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->o:Landroid/widget/TextView;

    if-eqz p1, :cond_22

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_22

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->o:Landroid/widget/TextView;

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->L:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMaxWidth(I)V

    :cond_22
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->l:Landroid/widget/TextView;

    if-eqz p1, :cond_33

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_33

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->l:Landroid/widget/TextView;

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->L:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMaxWidth(I)V

    :cond_33
    return-void
.end method

.method public setAdContentData(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 2

    if-nez p1, :cond_3

    return-void

    :cond_3
    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->p:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->Z()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->I()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->Code()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->B()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->C()V

    return-void
.end method

.method public setDsaJumpListener(Lcom/huawei/openalliance/ad/views/dsa/a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->r:Lcom/huawei/openalliance/ad/views/dsa/a;

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.dsa.DomesticDsaView.AnonymousClass1 (com.huawei.openalliance.ad.views.dsa.DomesticDsaView$1)
.class Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView$1;->Code:Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView$1;->Code:Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->Code(Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;)Lcom/huawei/openalliance/ad/views/PPSLabelView$d;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView$1;->Code:Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->Code(Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;)Lcom/huawei/openalliance/ad/views/PPSLabelView$d;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/views/PPSLabelView$d;->Code(Landroid/view/View;)V

    :cond_11
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.dsa.DomesticDsaView.AnonymousClass2 (com.huawei.openalliance.ad.views.dsa.DomesticDsaView$2)
.class Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView$2;->Code:Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView$2;->Code:Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView$2;->Code:Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->V(Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;)Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/utils/w;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z

    move-result p1

    if-eqz p1, :cond_23

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView$2;->Code:Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->I(Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;)Lcom/huawei/openalliance/ad/views/dsa/a;

    move-result-object p1

    if-eqz p1, :cond_23

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView$2;->Code:Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->I(Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;)Lcom/huawei/openalliance/ad/views/dsa/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/views/dsa/a;->Code()V

    :cond_23
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.dsa.DomesticDsaView.AnonymousClass3 (com.huawei.openalliance.ad.views.dsa.DomesticDsaView$3)
.class Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView$3;->Code:Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView$3;->Code:Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->Z(Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_3e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView$3;->Code:Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->Z(Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView$3;->Code:Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->Z(Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView$3;->Code:Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->B(Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView$3;->Code:Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->Z(Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setWidth(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView$3;->Code:Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->B(Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setWidth(I)V

    :cond_3e
    return-void
.end method
