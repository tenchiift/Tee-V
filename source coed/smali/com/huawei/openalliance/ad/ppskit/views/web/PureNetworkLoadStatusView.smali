###### Class com.huawei.openalliance.ad.ppskit.views.web.PureNetworkLoadStatusView (com.huawei.openalliance.ad.ppskit.views.web.PureNetworkLoadStatusView)
.class public Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;
.super Landroid/widget/RelativeLayout;


# static fields
.field public static final a:I = 0x1

.field public static final b:I = 0x0

.field public static final c:I = -0x1

.field public static final d:I = -0x2

.field private static final g:Ljava/lang/String; = "PureNetworkLoadStatusView"

.field private static final h:F = 0.4f

.field private static final i:F = 0.5f

.field private static final j:F = 0.5f

.field private static final k:F = 0.33f


# instance fields
.field e:Ljava/lang/String;

.field public f:Landroid/view/View$OnClickListener;

.field private l:I

.field private m:Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$b;

.field private n:Landroid/widget/ImageView;

.field private o:Landroid/widget/TextView;

.field private p:Landroid/widget/TextView;

.field private q:Z

.field private r:Z

.field private s:Z

.field private t:Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$a;

.field private u:Ljava/lang/Integer;

.field private v:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->l:I

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$2;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->f:Landroid/view/View$OnClickListener;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->a()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->l:I

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->f:Landroid/view/View$OnClickListener;

    sget-object v0, Lga/d;->c:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 p2, 0x0

    :try_start_14
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->e:Ljava/lang/String;
    :try_end_1a
    .catchall {:try_start_14 .. :try_end_1a} :catchall_21

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->a()V

    return-void

    :catchall_21
    move-exception p2

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    throw p2
.end method

.method private a(Landroid/view/View;F)I
    .registers 5

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v1, v0

    mul-float v1, v1, p2

    float-to-int p2, v1

    sub-int/2addr p2, v0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    add-int/2addr p1, p2

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->n:Landroid/widget/ImageView;

    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    iget p2, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    div-int/lit8 p2, p2, 0x2

    sub-int/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const-string p2, "PureNetworkLoadStatusView"

    const-string v1, "topMargin:%s"

    invoke-static {p2, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return p1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;)Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$b;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->m:Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$b;

    return-object p0
.end method

.method private a()V
    .registers 5

    const-string v0, "PureNetworkLoadStatusView"

    const-string v1, "initView"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_6c

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->k(Landroid/content/Context;)Z

    move-result v2

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->r:Z

    const/4 v3, 0x0

    if-nez v2, :cond_23

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->z(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_23

    const/4 v2, 0x1

    goto :goto_24

    :cond_23
    const/4 v2, 0x0

    :goto_24
    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->q:Z

    if-eqz v2, :cond_30

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_2f

    goto :goto_30

    :cond_2f
    const/4 v1, 0x0

    :cond_30
    :goto_30
    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->s:Z

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0d01ab

    invoke-virtual {v0, v1, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0a072a

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->n:Landroid/widget/ImageView;

    const v1, 0x7f0a072b

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->o:Landroid/widget/TextView;

    const v1, 0x7f0a0ede

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->p:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->f:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$1;

    invoke-direct {v1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_6c
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "StatusView can host only one direct child"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private a(Landroid/view/View;)V
    .registers 4

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_14

    invoke-direct {p0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->a(Landroid/view/View;Z)V

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->setButtonOnDeviceReDraw(Z)V

    return-void

    :cond_14
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->r:Z

    const/4 v1, 0x0

    if-nez v0, :cond_1c

    invoke-direct {p0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->a(Landroid/view/View;Z)V

    :cond_1c
    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->setButtonOnDeviceReDraw(Z)V

    return-void
.end method

.method private a(Landroid/view/View;Z)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->n:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    if-eqz p2, :cond_14

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->b(Landroid/view/View;)I

    move-result p1

    goto :goto_18

    :cond_14
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->c(Landroid/view/View;)I

    move-result p1

    :goto_18
    iput p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->n:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->a(Landroid/view/View;)V

    return-void
.end method

.method private b(Landroid/view/View;)I
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->u:Ljava/lang/Integer;

    if-nez v0, :cond_11

    const v0, 0x3ecccccd    # 0.4f

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->a(Landroid/view/View;F)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->u:Ljava/lang/Integer;

    :cond_11
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->u:Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method private b()V
    .registers 5

    const-string v0, "PureNetworkLoadStatusView"

    const-string v1, "displayError"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->l:I

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->setIconRes(Z)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->n:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->o:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->q:Z

    if-eqz v3, :cond_21

    const v3, 0x7f13027f

    goto :goto_24

    :cond_21
    const v3, 0x7f13028b

    :goto_24
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->o:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->p:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private c(Landroid/view/View;)I
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->v:Ljava/lang/Integer;

    if-nez v0, :cond_10

    const/high16 v0, 0x3f000000    # 0.5f

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->a(Landroid/view/View;F)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->v:Ljava/lang/Integer;

    :cond_10
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->v:Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method private c()V
    .registers 4

    const-string v0, "PureNetworkLoadStatusView"

    const-string v1, "displayNotNetwork"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x2

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->l:I

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->setIconRes(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->n:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->o:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->e:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->o:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->s:Z

    if-eqz v0, :cond_36

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->p:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->f:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->p:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->p:Landroid/widget/TextView;

    :goto_32
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_36
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->p:Landroid/widget/TextView;

    const/16 v1, 0x8

    goto :goto_32
.end method

.method private setButtonOnDeviceReDraw(Z)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->p:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->r:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_16

    if-eqz p1, :cond_16

    const/high16 p1, 0x3f000000    # 0.5f

    :goto_11
    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->width:I

    goto :goto_22

    :cond_16
    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->q:Z

    if-eqz p1, :cond_1e

    const/4 p1, -0x2

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->width:I

    goto :goto_22

    :cond_1e
    const p1, 0x3ea8f5c3    # 0.33f

    goto :goto_11

    :goto_22
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->p:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private setChildViewVisibility(I)V
    .registers 8

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v0, :cond_25

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v4

    const v5, 0x7f0a1133

    if-ne v4, v5, :cond_1f

    if-nez p1, :cond_1a

    const/16 v4, 0x8

    goto :goto_1b

    :cond_1a
    const/4 v4, 0x0

    :goto_1b
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_22

    :cond_1f
    invoke-virtual {v3, p1}, Landroid/view/View;->setVisibility(I)V

    :goto_22
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_25
    return-void
.end method

.method private setIconRes(Z)V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->q:Z

    if-eqz v0, :cond_d

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->n:Landroid/widget/ImageView;

    const v0, 0x7f0801de

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void

    :cond_d
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->e()Z

    move-result v0

    if-eqz v0, :cond_22

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->n:Landroid/widget/ImageView;

    if-eqz p1, :cond_1b

    const p1, 0x7f0803aa

    goto :goto_1e

    :cond_1b
    const p1, 0x7f0803a7

    :goto_1e
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void

    :cond_22
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->n:Landroid/widget/ImageView;

    if-eqz p1, :cond_2a

    const p1, 0x7f0803a9

    goto :goto_2d

    :cond_2a
    const p1, 0x7f0803a6

    :goto_2d
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method


# virtual methods
.method public getCurrentState()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->l:I

    return v0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 3

    const-string p1, "PureNetworkLoadStatusView"

    const-string v0, "onConfigurationChanged"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->l:I

    if-nez p1, :cond_c

    return-void

    :cond_c
    invoke-virtual {p0}, Landroid/view/ViewGroup;->removeAllViews()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->a()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->t:Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$a;

    if-eqz p1, :cond_19

    invoke-interface {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$a;->a(Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;)V

    :cond_19
    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->l:I

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->setState(I)V

    return-void
.end method

.method public setErrorText(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->e:Ljava/lang/String;

    return-void
.end method

.method public setOnConfigurationChangedListener(Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->t:Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$a;

    return-void
.end method

.method public setOnEmptyClickListener(Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->m:Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$b;

    return-void
.end method

.method public setState(I)V
    .registers 7

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "PureNetworkLoadStatusView"

    const-string v4, "setState:%s"

    invoke-static {v0, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->l:I

    const/4 v0, -0x2

    const/16 v2, 0x8

    if-eq p1, v0, :cond_2b

    const/4 v0, -0x1

    if-eq p1, v0, :cond_24

    if-eqz p1, :cond_20

    if-eq p1, v1, :cond_20

    return-void

    :cond_20
    invoke-direct {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->setChildViewVisibility(I)V

    return-void

    :cond_24
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->b()V

    :goto_27
    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->setChildViewVisibility(I)V

    return-void

    :cond_2b
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->c()V

    goto :goto_27
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.web.PureNetworkLoadStatusView.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.web.PureNetworkLoadStatusView$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/view/View;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;Landroid/view/View;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$1;->a:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$1;->a:Landroid/view/View;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->a(Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;Landroid/view/View;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.web.PureNetworkLoadStatusView.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.views.web.PureNetworkLoadStatusView$2)
.class Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->a(Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;)Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$b;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;->a(Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;)Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$b;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$b;->a(Landroid/view/View;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.web.PureNetworkLoadStatusView.a (com.huawei.openalliance.ad.ppskit.views.web.PureNetworkLoadStatusView$a)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView;)V
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.web.PureNetworkLoadStatusView.b (com.huawei.openalliance.ad.ppskit.views.web.PureNetworkLoadStatusView$b)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/views/web/PureNetworkLoadStatusView$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract a(Landroid/view/View;)V
.end method
