###### Class com.huawei.hms.ads.bc (com.huawei.hms.ads.bc)
.class public Lcom/huawei/hms/ads/bc;
.super Lcom/huawei/hms/ads/as;


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "pps.download.status"

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/as;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/bc;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/ag;->Code:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/bc;Lcom/huawei/openalliance/ad/download/app/k;)Ljava/lang/String;
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/bc;->Code(Lcom/huawei/openalliance/ad/download/app/k;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private Code(Lcom/huawei/openalliance/ad/download/app/k;)Ljava/lang/String;
    .registers 2

    if-nez p1, :cond_9

    sget-object p1, Lcom/huawei/openalliance/ad/download/app/k;->Code:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_9
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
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

    new-instance v0, Lcom/huawei/hms/ads/bc$1;

    invoke-direct {v0, p0, p1, p3}, Lcom/huawei/hms/ads/bc$1;-><init>(Lcom/huawei/hms/ads/bc;Landroid/content/Context;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V

    invoke-virtual {p0, p1, p2, v0}, Lcom/huawei/hms/ads/ag;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/hms/ads/ac;)V

    return-void
.end method

###### Class com.huawei.hms.ads.bc.AnonymousClass1 (com.huawei.hms.ads.bc$1)
.class Lcom/huawei/hms/ads/bc$1;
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

.field final synthetic I:Lcom/huawei/hms/ads/bc;

.field final synthetic V:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/bc;Landroid/content/Context;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/bc$1;->I:Lcom/huawei/hms/ads/bc;

    iput-object p2, p0, Lcom/huawei/hms/ads/bc$1;->Code:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/hms/ads/bc$1;->V:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 6

    sget-object v0, Lcom/huawei/openalliance/ad/download/app/k;->Code:Lcom/huawei/openalliance/ad/download/app/k;

    if-eqz p1, :cond_19

    new-instance v0, Lcom/huawei/openalliance/ad/inter/data/t;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/inter/data/t;-><init>(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/bc$1;->Code:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/hms/ads/jsb/a;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/jsb/a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/jsb/a;->Code()Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;

    move-result-object p1

    iget-object v1, p0, Lcom/huawei/hms/ads/bc$1;->Code:Landroid/content/Context;

    invoke-interface {p1, v1, v0}, Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;->S(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)Lcom/huawei/openalliance/ad/download/app/k;

    move-result-object v0

    :cond_19
    iget-object p1, p0, Lcom/huawei/hms/ads/bc$1;->V:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v1, p0, Lcom/huawei/hms/ads/bc$1;->I:Lcom/huawei/hms/ads/bc;

    invoke-static {v1}, Lcom/huawei/hms/ads/bc;->Code(Lcom/huawei/hms/ads/bc;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/hms/ads/bc$1;->I:Lcom/huawei/hms/ads/bc;

    invoke-static {v2, v0}, Lcom/huawei/hms/ads/bc;->Code(Lcom/huawei/hms/ads/bc;Lcom/huawei/openalliance/ad/download/app/k;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    const/16 v3, 0x3e8

    invoke-static {p1, v1, v3, v0, v2}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void
.end method
