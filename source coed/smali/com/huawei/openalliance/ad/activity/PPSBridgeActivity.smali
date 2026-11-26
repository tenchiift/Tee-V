###### Class com.huawei.openalliance.ad.activity.PPSBridgeActivity (com.huawei.openalliance.ad.activity.PPSBridgeActivity)
.class public Lcom/huawei/openalliance/ad/activity/PPSBridgeActivity;
.super Lcom/huawei/openalliance/ad/activity/c;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/activity/c;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .registers 2

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/activity/c;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/activity/c;->finish()V

    return-void
.end method
