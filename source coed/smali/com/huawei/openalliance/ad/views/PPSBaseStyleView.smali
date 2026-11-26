###### Class com.huawei.openalliance.ad.views.PPSBaseStyleView (com.huawei.openalliance.ad.views.PPSBaseStyleView)
.class public Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;
.super Landroid/widget/RelativeLayout;


# instance fields
.field protected B:Z

.field protected C:I

.field protected Code:Landroid/view/View;

.field protected I:Landroid/widget/TextView;

.field protected V:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->C:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x1

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->C:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x1

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->C:I

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 4

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->B:Z

    if-nez v0, :cond_23

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->C:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_23

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_23

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/bb;->I(Landroid/content/Context;)I

    move-result v2

    add-int/2addr v2, v1

    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_23
    return-void
.end method

.method public Code(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->V:Landroid/widget/TextView;

    if-eqz v0, :cond_f

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->V:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_f
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->I:Landroid/widget/TextView;

    if-eqz p1, :cond_1e

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1e

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->I:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1e
    return-void
.end method

.method public setOrientation(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->C:I

    return-void
.end method

.method public setShowLogo(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->B:Z

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->Code()V

    return-void
.end method
