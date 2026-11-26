###### Class com.huawei.hms.ads.w (com.huawei.hms.ads.w)
.class public Lcom/huawei/hms/ads/w;
.super Lcom/huawei/hms/ads/Video;


# instance fields
.field private Code:Landroid/net/Uri;

.field private I:I

.field private V:Ljava/lang/Float;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/data/u;)V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/hms/ads/Video;-><init>()V

    if-eqz p1, :cond_1b

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/u;->V()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/w;->Code:Landroid/net/Uri;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/u;->g()Ljava/lang/Float;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/w;->V:Ljava/lang/Float;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/u;->I()I

    move-result p1

    iput p1, p0, Lcom/huawei/hms/ads/w;->I:I

    :cond_1b
    return-void
.end method


# virtual methods
.method public getAspectRatio()F
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/w;->V:Ljava/lang/Float;

    if-nez v0, :cond_8

    const v0, 0x3fe38e39

    return v0

    :cond_8
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    return v0
.end method

.method public getDuration()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/w;->I:I

    return v0
.end method

.method public getUri()Landroid/net/Uri;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/w;->Code:Landroid/net/Uri;

    return-object v0
.end method
