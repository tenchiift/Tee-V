###### Class com.huawei.openalliance.ad.ppskit.activity.InnerPPSInterstitialAdActivity (com.huawei.openalliance.ad.ppskit.activity.InnerPPSInterstitialAdActivity)
.class public Lcom/huawei/openalliance/ad/ppskit/activity/InnerPPSInterstitialAdActivity;
.super Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public b()Ljava/lang/String;
    .registers 2

    const-string v0, "InnerPPSInterstitialAdActivity"

    return-object v0
.end method

.method public c()Ljava/lang/String;
    .registers 4

    :try_start_0
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_17

    const-string v1, "caller_package_name"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_d

    return-object v0

    :catchall_d
    move-exception v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/InnerPPSInterstitialAdActivity;->b()Ljava/lang/String;

    move-result-object v1

    const-string v2, "get caller error:"

    invoke-static {v2, v1, v0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_17
    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->c()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
