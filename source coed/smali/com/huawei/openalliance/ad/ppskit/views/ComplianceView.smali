###### Class com.huawei.openalliance.ad.ppskit.views.ComplianceView (com.huawei.openalliance.ad.ppskit.views.ComplianceView)
.class public Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;
.super Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;


# static fields
.field private static final p:Ljava/lang/String; = "ComplianceView"

.field private static final x:Ljava/lang/String; = ", "


# instance fields
.field private q:Landroid/view/View;

.field private r:Landroid/widget/TextView;

.field private s:Landroid/widget/RelativeLayout;

.field private t:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

.field private u:Landroid/widget/ImageView;

.field private v:Landroid/widget/TextView;

.field private w:Lcom/huawei/openalliance/ad/ppskit/yt;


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

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;->t:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    return-object p0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;)Lcom/huawei/openalliance/ad/ppskit/yt;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;->w:Lcom/huawei/openalliance/ad/ppskit/yt;

    return-object p0
.end method

.method private d()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;->q:Landroid/view/View;

    const-string v1, "ComplianceView"

    if-eqz v0, :cond_31

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;->s:Landroid/widget/RelativeLayout;

    if-nez v0, :cond_b

    goto :goto_31

    :cond_b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->m:Ljava/lang/Boolean;

    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1b

    const-string v0, "not need show why this ad"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;->q:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;->s:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;->s:Landroid/widget/RelativeLayout;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView$1;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    :cond_31
    :goto_31
    const-string v0, "partingLine or whyThisAdClick view not init"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private e()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;->t:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    if-eqz v0, :cond_52

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->az()Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v2

    if-eqz v2, :cond_1b

    const-string v0, "ComplianceView"

    const-string v1, "complianceInfo is null"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1b
    const/4 v2, 0x0

    :goto_1c
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_4b

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-eq v2, v3, :cond_3d

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdvertiserInfo;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdvertiserInfo;->getValue()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v3, ", "

    :goto_39
    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_48

    :cond_3d
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdvertiserInfo;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdvertiserInfo;->getValue()Ljava/lang/String;

    move-result-object v3

    goto :goto_39

    :goto_48
    add-int/lit8 v2, v2, 0x1

    goto :goto_1c

    :cond_4b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;->r:Landroid/widget/TextView;

    if-eqz v0, :cond_52

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_52
    return-void
.end method

.method private f()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;->d()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;->e()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;->a()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;->g()V

    return-void
.end method

.method private g()V
    .registers 4

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->h(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;->r:Landroid/widget/TextView;

    if-eqz v0, :cond_1d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;->v:Landroid/widget/TextView;

    if-eqz v1, :cond_1d

    const/4 v1, 0x1

    const/high16 v2, 0x41e00000    # 28.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;->v:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_1d
    return-void
.end method


# virtual methods
.method public a()V
    .registers 8

    const-string v0, "ComplianceView"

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
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0d00b3

    invoke-virtual {p1, v0, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f0a0580

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->b:Landroid/view/View;

    const v0, 0x7f0a13b2

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;->q:Landroid/view/View;

    const v0, 0x7f0a057e

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;->r:Landroid/widget/TextView;

    const v0, 0x7f0a13b1

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;->s:Landroid/widget/RelativeLayout;

    const v0, 0x7f0a057f

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->c:Landroid/view/View;

    const v0, 0x7f0a13b4

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;->v:Landroid/widget/TextView;
    :try_end_47
    .catchall {:try_start_0 .. :try_end_47} :catchall_48

    return-void

    :catchall_48
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "ComplianceView"

    const-string v1, "initView error, %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public b(Landroid/content/Context;)V
    .registers 3

    const p1, 0x7f0a0f7c

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;->u:Landroid/widget/ImageView;

    if-eqz p1, :cond_27

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0801bc

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->c()Z

    move-result v0

    if-eqz v0, :cond_27

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->b(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;->u:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_27
    return-void
.end method

.method public setAdContentData(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;)V
    .registers 2

    if-nez p1, :cond_3

    return-void

    :cond_3
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;->t:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;->f()V

    return-void
.end method

.method public setContentInfo(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    :cond_3
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;->t:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->bb()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->j(Ljava/util/List;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;->t:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ad()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->z(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;->f()V

    return-void
.end method

.method public setViewClickListener(Lcom/huawei/openalliance/ad/ppskit/yt;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;->w:Lcom/huawei/openalliance/ad/ppskit/yt;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.ComplianceView.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.ComplianceView$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;->a(Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    move-result-object p1

    if-eqz p1, :cond_34

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;->a(Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;)Z

    move-result p1

    if-eqz p1, :cond_23

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->n:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView$a;

    if-eqz p1, :cond_23

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView$a;->a()V

    :cond_23
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;->b(Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;)Lcom/huawei/openalliance/ad/ppskit/yt;

    move-result-object p1

    if-eqz p1, :cond_34

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;->b(Lcom/huawei/openalliance/ad/ppskit/views/ComplianceView;)Lcom/huawei/openalliance/ad/ppskit/yt;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/yt;->a()V

    :cond_34
    return-void
.end method
