###### Class com.huawei.openalliance.ad.activity.PPSNotificationActivity (com.huawei.openalliance.ad.activity.PPSNotificationActivity)
.class public Lcom/huawei/openalliance/ad/activity/PPSNotificationActivity;
.super Lcom/huawei/openalliance/ad/activity/c;


# static fields
.field private static final Code:Ljava/lang/String; = "PPSNotificationActivity"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/activity/c;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .registers 3

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/activity/c;->onCreate(Landroid/os/Bundle;)V

    const-string p1, "PPSNotificationActivity"

    const-string v0, "PPSNotification onCreate"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/huawei/hms/ads/gj;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/gj;

    move-result-object p1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/activity/c;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Lcom/huawei/hms/ads/gj;->Code(Landroid/content/Context;Landroid/content/Intent;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/activity/c;->finish()V

    return-void
.end method
