###### Class com.huawei.hms.ads.az (com.huawei.hms.ads.az)
.class public Lcom/huawei/hms/ads/az;
.super Lcom/huawei/hms/ads/ax;


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "pps.listener.appstatus"

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/ax;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public execute(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 5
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

    invoke-virtual {p0}, Lcom/huawei/hms/ads/ax;->V()Lcom/huawei/hms/ads/ax$a;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/hms/ads/ag;->Code:Ljava/lang/String;

    iget-object v0, p0, Lcom/huawei/hms/ads/ag;->I:Ljava/lang/String;

    invoke-virtual {p1, p3, p2, v0}, Lcom/huawei/hms/ads/ax$a;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
