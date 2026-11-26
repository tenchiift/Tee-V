###### Class com.huawei.openalliance.ad.jsb.JsbInterstitialProxy (com.huawei.openalliance.ad.jsb.JsbInterstitialProxy)
.class public Lcom/huawei/openalliance/ad/jsb/JsbInterstitialProxy;
.super Lcom/huawei/hms/ads/ag;


# direct methods
.method public constructor <init>()V
    .registers 1
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    invoke-direct {p0}, Lcom/huawei/hms/ads/ag;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 10
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-static {p2}, Lcom/huawei/hms/ads/ai;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz p1, :cond_12

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_12

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_14

    :cond_12
    move-object v5, p3

    goto :goto_46

    :cond_14
    invoke-static {}, Lcom/huawei/hms/ads/ef;->Code()Lcom/huawei/hms/ads/ef;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/huawei/hms/ads/ef;->Code(Ljava/lang/String;)Lcom/huawei/hms/ads/ad;

    move-result-object v2

    if-eqz v2, :cond_3a

    invoke-static {}, Lcom/huawei/hms/ads/ai;->Code()Lcom/huawei/hms/ads/ai;

    move-result-object v0

    invoke-virtual {p0, p1}, Lcom/huawei/hms/ads/ag;->Code(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Lcom/huawei/hms/ads/ai;->Code(Ljava/lang/String;Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_35

    invoke-virtual {p0, p1}, Lcom/huawei/hms/ads/ag;->Code(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-interface {v2, v0}, Lcom/huawei/hms/ads/ad;->Code(Landroid/app/Activity;)V

    :cond_35
    iget-object v0, p0, Lcom/huawei/hms/ads/ag;->V:Ljava/lang/String;

    invoke-interface {v2, v0}, Lcom/huawei/hms/ads/ad;->Code(Ljava/lang/String;)V

    :cond_3a
    new-instance v0, Lcom/huawei/hms/ads/ai$a;

    move-object v1, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/huawei/hms/ads/ai$a;-><init>(Landroid/content/Context;Lcom/huawei/hms/ads/ad;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->Code(Ljava/lang/Runnable;)V

    return-void

    :goto_46
    const-string p1, "JsbInterstitialProxy"

    const-string p2, "param is invalid, please check it!"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    const/4 p2, 0x1

    const/4 p3, -0x1

    invoke-static {v5, v3, p3, p1, p2}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void
.end method
