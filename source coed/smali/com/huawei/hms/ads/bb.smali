###### Class com.huawei.hms.ads.bb (com.huawei.hms.ads.bb)
.class public Lcom/huawei/hms/ads/bb;
.super Lcom/huawei/hms/ads/as;


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "pps.download.progress"

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/as;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/bb;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/ag;->Code:Ljava/lang/String;

    return-object p0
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

    new-instance v0, Lcom/huawei/hms/ads/bb$1;

    invoke-direct {v0, p0, p1, p3}, Lcom/huawei/hms/ads/bb$1;-><init>(Lcom/huawei/hms/ads/bb;Landroid/content/Context;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V

    invoke-virtual {p0, p1, p2, v0}, Lcom/huawei/hms/ads/ag;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/hms/ads/ac;)V

    return-void
.end method

###### Class com.huawei.hms.ads.bb.AnonymousClass1 (com.huawei.hms.ads.bb$1)
.class Lcom/huawei/hms/ads/bb$1;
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

.field final synthetic I:Lcom/huawei/hms/ads/bb;

.field final synthetic V:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/bb;Landroid/content/Context;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/bb$1;->I:Lcom/huawei/hms/ads/bb;

    iput-object p2, p0, Lcom/huawei/hms/ads/bb$1;->Code:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/hms/ads/bb$1;->V:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 6

    if-eqz p1, :cond_18

    new-instance v0, Lcom/huawei/openalliance/ad/inter/data/t;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/inter/data/t;-><init>(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/bb$1;->Code:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/hms/ads/jsb/a;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/jsb/a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/jsb/a;->Code()Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;

    move-result-object p1

    iget-object v1, p0, Lcom/huawei/hms/ads/bb$1;->Code:Landroid/content/Context;

    invoke-interface {p1, v1, v0}, Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;->F(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)I

    move-result p1

    goto :goto_19

    :cond_18
    const/4 p1, 0x0

    :goto_19
    iget-object v0, p0, Lcom/huawei/hms/ads/bb$1;->V:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v1, p0, Lcom/huawei/hms/ads/bb$1;->I:Lcom/huawei/hms/ads/bb;

    invoke-static {v1}, Lcom/huawei/hms/ads/bb;->Code(Lcom/huawei/hms/ads/bb;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v2, 0x1

    const/16 v3, 0x3e8

    invoke-static {v0, v1, v3, p1, v2}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void
.end method
