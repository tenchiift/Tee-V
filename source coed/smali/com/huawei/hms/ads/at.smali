###### Class com.huawei.hms.ads.at (com.huawei.hms.ads.at)
.class public Lcom/huawei/hms/ads/at;
.super Lcom/huawei/hms/ads/as;


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "pps.download.cancel"

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/as;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/at;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/ag;->Code:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/at;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Z)V
    .registers 3

    invoke-virtual {p0, p1, p2}, Lcom/huawei/hms/ads/ag;->V(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Z)V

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

    new-instance v0, Lcom/huawei/hms/ads/at$1;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/huawei/hms/ads/at$1;-><init>(Lcom/huawei/hms/ads/at;Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V

    invoke-virtual {p0, p1, p2, v0}, Lcom/huawei/hms/ads/ag;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/hms/ads/ac;)V

    return-void
.end method

###### Class com.huawei.hms.ads.at.AnonymousClass1 (com.huawei.hms.ads.at$1)
.class Lcom/huawei/hms/ads/at$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/ac;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/content/Context;

.field final synthetic I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

.field final synthetic V:Ljava/lang/String;

.field final synthetic Z:Lcom/huawei/hms/ads/at;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/at;Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/hms/ads/at$1;->Z:Lcom/huawei/hms/ads/at;

    iput-object p2, p0, Lcom/huawei/hms/ads/at$1;->Code:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/hms/ads/at$1;->V:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/hms/ads/at$1;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 6

    const/4 v0, 0x1

    if-eqz p1, :cond_1f

    new-instance v1, Lcom/huawei/openalliance/ad/inter/data/t;

    invoke-direct {v1, p1}, Lcom/huawei/openalliance/ad/inter/data/t;-><init>(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/at$1;->Z:Lcom/huawei/hms/ads/at;

    iget-object v2, p0, Lcom/huawei/hms/ads/at$1;->Code:Landroid/content/Context;

    iget-object v3, p0, Lcom/huawei/hms/ads/at$1;->V:Ljava/lang/String;

    invoke-virtual {p1, v2, v3}, Lcom/huawei/hms/ads/as;->V(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;

    move-result-object p1

    iget-object v2, p0, Lcom/huawei/hms/ads/at$1;->Code:Landroid/content/Context;

    invoke-interface {p1, v2, v1}, Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;->C(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/at$1;->Z:Lcom/huawei/hms/ads/at;

    iget-object v1, p0, Lcom/huawei/hms/ads/at$1;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    invoke-static {p1, v1, v0}, Lcom/huawei/hms/ads/at;->Code(Lcom/huawei/hms/ads/at;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Z)V

    return-void

    :cond_1f
    iget-object p1, p0, Lcom/huawei/hms/ads/at$1;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v1, p0, Lcom/huawei/hms/ads/at$1;->Z:Lcom/huawei/hms/ads/at;

    invoke-static {v1}, Lcom/huawei/hms/ads/at;->Code(Lcom/huawei/hms/ads/at;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xbba

    const/4 v3, 0x0

    invoke-static {p1, v1, v2, v3, v0}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void
.end method
