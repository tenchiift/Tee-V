###### Class com.huawei.openalliance.ad.views.PPSLabelSourceView (com.huawei.openalliance.ad.views.PPSLabelSourceView)
.class public Lcom/huawei/openalliance/ad/views/PPSLabelSourceView;
.super Landroid/widget/RelativeLayout;


# instance fields
.field private Code:Lcom/huawei/openalliance/ad/views/PPSLabelView;

.field private I:Z

.field private V:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSLabelSourceView;->I:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSLabelSourceView;->I:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSLabelSourceView;->I:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSLabelSourceView;->I:Z

    return-void
.end method

.method private Code(Z)I
    .registers 2

    if-eqz p1, :cond_5

    sget p1, Lcom/huawei/hms/ads/base/R$layout;->hiad_ad_label_source_with_click:I

    return p1

    :cond_5
    sget p1, Lcom/huawei/hms/ads/base/R$layout;->hiad_ad_label_source:I

    return p1
.end method


# virtual methods
.method public Code(Landroid/content/Context;Z)V
    .registers 4

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLabelSourceView;->I:Z

    if-nez v0, :cond_b

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/views/PPSLabelSourceView;->Code(Z)I

    move-result p2

    invoke-static {p1, p2, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    :cond_b
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSLabelSourceView;->I:Z

    sget p1, Lcom/huawei/hms/ads/base/R$id;->hiad_ad_label:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/views/PPSLabelView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLabelSourceView;->Code:Lcom/huawei/openalliance/ad/views/PPSLabelView;

    sget p1, Lcom/huawei/hms/ads/base/R$id;->hiad_ad_source:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLabelSourceView;->V:Landroid/widget/TextView;

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/views/PPSLabelView$a;Lcom/huawei/hms/ads/gb;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Z)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLabelSourceView;->Code:Lcom/huawei/openalliance/ad/views/PPSLabelView;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/views/PPSLabelView;->Code(Lcom/huawei/openalliance/ad/views/PPSLabelView$a;Lcom/huawei/hms/ads/gb;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Z)V

    :cond_7
    return-void
.end method

.method public getAdLabel()Lcom/huawei/openalliance/ad/views/PPSLabelView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLabelSourceView;->Code:Lcom/huawei/openalliance/ad/views/PPSLabelView;

    return-object v0
.end method

.method public getAdSource()Landroid/widget/TextView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLabelSourceView;->V:Landroid/widget/TextView;

    return-object v0
.end method
