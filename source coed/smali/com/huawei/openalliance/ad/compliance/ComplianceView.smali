###### Class com.huawei.openalliance.ad.compliance.ComplianceView (com.huawei.openalliance.ad.compliance.ComplianceView)
.class public Lcom/huawei/openalliance/ad/compliance/ComplianceView;
.super Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;


# static fields
.field private static final f:Ljava/lang/String; = "ComplianceView"

.field private static final n:Ljava/lang/String; = ", "


# instance fields
.field private g:Landroid/view/View;

.field private h:Landroid/widget/TextView;

.field private i:Landroid/widget/RelativeLayout;

.field private j:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

.field private k:Landroid/widget/TextView;

.field private l:Lcom/huawei/hms/ads/eu;

.field private m:Landroid/widget/ImageView;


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

.method private B()V
    .registers 4

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/w;->d(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/compliance/ComplianceView;->h:Landroid/widget/TextView;

    if-eqz v0, :cond_1d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/compliance/ComplianceView;->k:Landroid/widget/TextView;

    if-eqz v1, :cond_1d

    const/4 v1, 0x1

    const/high16 v2, 0x41e00000    # 28.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/compliance/ComplianceView;->k:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_1d
    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/compliance/ComplianceView;)Lcom/huawei/openalliance/ad/inter/data/AdContentData;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/compliance/ComplianceView;->j:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    return-object p0
.end method

.method private I()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/compliance/ComplianceView;->g:Landroid/view/View;

    const-string v1, "ComplianceView"

    if-eqz v0, :cond_31

    iget-object v0, p0, Lcom/huawei/openalliance/ad/compliance/ComplianceView;->i:Landroid/widget/RelativeLayout;

    if-nez v0, :cond_b

    goto :goto_31

    :cond_b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->d:Ljava/lang/Boolean;

    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1b

    const-string v0, "not need show why this ad"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/compliance/ComplianceView;->g:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/compliance/ComplianceView;->i:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/compliance/ComplianceView;->i:Landroid/widget/RelativeLayout;

    new-instance v1, Lcom/huawei/openalliance/ad/compliance/ComplianceView$1;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/compliance/ComplianceView$1;-><init>(Lcom/huawei/openalliance/ad/compliance/ComplianceView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    :cond_31
    :goto_31
    const-string v0, "partingLine or whyThisAdClick view not init"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/compliance/ComplianceView;)Lcom/huawei/hms/ads/eu;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/compliance/ComplianceView;->l:Lcom/huawei/hms/ads/eu;

    return-object p0
.end method

.method private Z()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/compliance/ComplianceView;->j:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_52

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aK()Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v2

    if-eqz v2, :cond_1b

    const-string v0, "ComplianceView"

    const-string v1, "complianceInfo is null"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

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

    check-cast v3, Lcom/huawei/hms/ads/AdvertiserInfo;

    invoke-virtual {v3}, Lcom/huawei/hms/ads/AdvertiserInfo;->getValue()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v3, ", "

    :goto_39
    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_48

    :cond_3d
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/huawei/hms/ads/AdvertiserInfo;

    invoke-virtual {v3}, Lcom/huawei/hms/ads/AdvertiserInfo;->getValue()Ljava/lang/String;

    move-result-object v3

    goto :goto_39

    :goto_48
    add-int/lit8 v2, v2, 0x1

    goto :goto_1c

    :cond_4b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/compliance/ComplianceView;->h:Landroid/widget/TextView;

    if-eqz v0, :cond_52

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_52
    return-void
.end method


# virtual methods
.method public Code()V
    .registers 8

    const-string v0, "ComplianceView"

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
    .registers 3

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcom/huawei/hms/ads/base/R$layout;->hiad_compliance_choice_view:I

    invoke-virtual {p1, v0, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    sget v0, Lcom/huawei/hms/ads/base/R$id;->compliance_view_root:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->I:Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/base/R$id;->why_this_ad_line:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/compliance/ComplianceView;->g:Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/base/R$id;->compliance_info:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/compliance/ComplianceView;->h:Landroid/widget/TextView;

    sget v0, Lcom/huawei/hms/ads/base/R$id;->why_this_ad_btn:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/compliance/ComplianceView;->i:Landroid/widget/RelativeLayout;

    sget v0, Lcom/huawei/hms/ads/base/R$id;->compliance_scrollview:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->B:Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/base/R$id;->why_this_ad_tv:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/compliance/ComplianceView;->k:Landroid/widget/TextView;

    return-void
.end method

.method public V(Landroid/content/Context;)V
    .registers 3

    sget p1, Lcom/huawei/hms/ads/base/R$id;->right_arrow:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/compliance/ComplianceView;->m:Landroid/widget/ImageView;

    if-eqz p1, :cond_25

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/huawei/hms/ads/base/R$drawable;->hiad_feedback_right_arrow:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/bb;->I()Z

    move-result v0

    if-eqz v0, :cond_25

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/z;->V(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/compliance/ComplianceView;->m:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_25
    return-void
.end method

.method public setAdContentData(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 2

    if-nez p1, :cond_3

    return-void

    :cond_3
    iput-object p1, p0, Lcom/huawei/openalliance/ad/compliance/ComplianceView;->j:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/compliance/ComplianceView;->I()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/compliance/ComplianceView;->Z()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/compliance/ComplianceView;->Code()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/compliance/ComplianceView;->B()V

    return-void
.end method

.method public setViewClickListener(Lcom/huawei/hms/ads/eu;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/compliance/ComplianceView;->l:Lcom/huawei/hms/ads/eu;

    return-void
.end method

###### Class com.huawei.openalliance.ad.compliance.ComplianceView.AnonymousClass1 (com.huawei.openalliance.ad.compliance.ComplianceView$1)
.class Lcom/huawei/openalliance/ad/compliance/ComplianceView$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/compliance/ComplianceView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/compliance/ComplianceView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/compliance/ComplianceView$1;->Code:Lcom/huawei/openalliance/ad/compliance/ComplianceView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/compliance/ComplianceView$1;->Code:Lcom/huawei/openalliance/ad/compliance/ComplianceView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/compliance/ComplianceView;->Code(Lcom/huawei/openalliance/ad/compliance/ComplianceView;)Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object p1

    if-eqz p1, :cond_28

    iget-object p1, p0, Lcom/huawei/openalliance/ad/compliance/ComplianceView$1;->Code:Lcom/huawei/openalliance/ad/compliance/ComplianceView;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/compliance/ComplianceView$1;->Code:Lcom/huawei/openalliance/ad/compliance/ComplianceView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/compliance/ComplianceView;->Code(Lcom/huawei/openalliance/ad/compliance/ComplianceView;)Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/utils/w;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z

    iget-object p1, p0, Lcom/huawei/openalliance/ad/compliance/ComplianceView$1;->Code:Lcom/huawei/openalliance/ad/compliance/ComplianceView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/compliance/ComplianceView;->V(Lcom/huawei/openalliance/ad/compliance/ComplianceView;)Lcom/huawei/hms/ads/eu;

    move-result-object p1

    if-eqz p1, :cond_28

    iget-object p1, p0, Lcom/huawei/openalliance/ad/compliance/ComplianceView$1;->Code:Lcom/huawei/openalliance/ad/compliance/ComplianceView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/compliance/ComplianceView;->V(Lcom/huawei/openalliance/ad/compliance/ComplianceView;)Lcom/huawei/hms/ads/eu;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/hms/ads/eu;->Code()V

    :cond_28
    return-void
.end method
