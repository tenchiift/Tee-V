###### Class com.huawei.openalliance.ad.ppskit.views.PPSLabelSourceView (com.huawei.openalliance.ad.ppskit.views.PPSLabelSourceView)
.class public Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelSourceView;
.super Landroid/widget/RelativeLayout;


# instance fields
.field private a:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

.field private b:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private a(Z)I
    .registers 2

    if-eqz p1, :cond_6

    const p1, 0x7f0d009f

    return p1

    :cond_6
    const p1, 0x7f0d009d

    return p1
.end method


# virtual methods
.method public a(Landroid/content/Context;Z)V
    .registers 3

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelSourceView;->a(Z)I

    move-result p2

    invoke-static {p1, p2, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    const p1, 0x7f0a0994

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelSourceView;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

    const p1, 0x7f0a0996

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelSourceView;->b:Landroid/widget/TextView;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/nz;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Z)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelSourceView;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->a(Lcom/huawei/openalliance/ad/ppskit/nz;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Z)V

    :cond_7
    return-void
.end method

.method public getAdLabel()Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelSourceView;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

    return-object v0
.end method

.method public getAdSource()Landroid/widget/TextView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelSourceView;->b:Landroid/widget/TextView;

    return-object v0
.end method
