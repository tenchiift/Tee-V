###### Class com.huawei.openalliance.ad.jsb.JsbPlacementProxy (com.huawei.openalliance.ad.jsb.JsbPlacementProxy)
.class public Lcom/huawei/openalliance/ad/jsb/JsbPlacementProxy;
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

    if-eqz p1, :cond_c

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_e

    :cond_c
    move-object v5, p3

    goto :goto_22

    :cond_e
    invoke-static {}, Lcom/huawei/hms/ads/eh;->Code()Lcom/huawei/hms/ads/eh;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/huawei/hms/ads/eh;->Code(Ljava/lang/String;)Lcom/huawei/hms/ads/ad;

    move-result-object v2

    new-instance v0, Lcom/huawei/hms/ads/ai$a;

    move-object v1, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/huawei/hms/ads/ai$a;-><init>(Landroid/content/Context;Lcom/huawei/hms/ads/ad;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->Code(Ljava/lang/Runnable;)V

    return-void

    :goto_22
    const-string p1, "JsbPlacementProxy"

    const-string p2, "param is invalid, please check it!"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    const/4 p2, 0x1

    const/4 p3, -0x1

    invoke-static {v5, v3, p3, p1, p2}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void
.end method
