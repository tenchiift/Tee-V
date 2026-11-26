###### Class com.huawei.openalliance.ad.views.PPSSplashTwistView (com.huawei.openalliance.ad.views.PPSSplashTwistView)
.class public Lcom/huawei/openalliance/ad/views/PPSSplashTwistView;
.super Lcom/huawei/openalliance/ad/views/PPSBaseTwistView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSBaseTwistView;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashTwistView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/PPSBaseTwistView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashTwistView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/PPSBaseTwistView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashTwistView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method private Code(Landroid/content/Context;)V
    .registers 4

    const-string v0, "init"

    const-string v1, "PPSSplashTwistView"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_7
    sget v0, Lcom/huawei/hms/ads/splash/R$layout;->hiad_layout_splash_twist:I

    invoke-static {p1, v0, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->Code:Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/splash/R$id;->hiad_phone_jpg:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseTwistView;->F:Landroid/widget/ImageView;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->Code:Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/splash/R$id;->hiad_twist_string:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->V:Landroid/widget/TextView;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->Code:Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/splash/R$id;->hiad_twist_desc:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->I:Landroid/widget/TextView;
    :try_end_31
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_31} :catch_38
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_31} :catch_32

    return-void

    :catch_32
    const-string p1, "init error"

    :goto_34
    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3b

    :catch_38
    const-string p1, "init RuntimeException"

    goto :goto_34

    :goto_3b
    return-void
.end method
