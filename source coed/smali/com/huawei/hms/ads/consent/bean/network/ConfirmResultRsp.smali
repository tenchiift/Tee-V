###### Class com.huawei.hms.ads.consent.bean.network.ConfirmResultRsp (com.huawei.hms.ads.consent.bean.network.ConfirmResultRsp)
.class public Lcom/huawei/hms/ads/consent/bean/network/ConfirmResultRsp;
.super Ljava/lang/Object;


# instance fields
.field private retcode:I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/huawei/hms/ads/consent/bean/network/ConfirmResultRsp;->retcode:I

    return-void
.end method


# virtual methods
.method public getRetcode()I
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget v0, p0, Lcom/huawei/hms/ads/consent/bean/network/ConfirmResultRsp;->retcode:I

    return v0
.end method

.method public setRetcode(I)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iput p1, p0, Lcom/huawei/hms/ads/consent/bean/network/ConfirmResultRsp;->retcode:I

    return-void
.end method
