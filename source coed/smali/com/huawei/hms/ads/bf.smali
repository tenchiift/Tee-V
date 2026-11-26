###### Class com.huawei.hms.ads.bf (com.huawei.hms.ads.bf)
.class public Lcom/huawei/hms/ads/bf;
.super Lcom/huawei/hms/ads/as;


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "pps.download.resume"

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/as;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/bf;)Ljava/lang/String;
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

    new-instance v0, Lcom/huawei/hms/ads/bf$1;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/huawei/hms/ads/bf$1;-><init>(Lcom/huawei/hms/ads/bf;Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V

    invoke-virtual {p0, p1, p2, v0}, Lcom/huawei/hms/ads/ag;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/hms/ads/ac;)V

    return-void
.end method

###### Class com.huawei.hms.ads.bf.AnonymousClass1 (com.huawei.hms.ads.bf$1)
.class Lcom/huawei/hms/ads/bf$1;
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

.field final synthetic Z:Lcom/huawei/hms/ads/bf;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/bf;Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/hms/ads/bf$1;->Z:Lcom/huawei/hms/ads/bf;

    iput-object p2, p0, Lcom/huawei/hms/ads/bf$1;->Code:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/hms/ads/bf$1;->V:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/hms/ads/bf$1;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 6

    const/4 v0, -0x1

    filled-new-array {v0}, [I

    move-result-object v0

    if-eqz p1, :cond_14

    new-instance v1, Lcom/huawei/openalliance/ad/inter/data/t;

    invoke-direct {v1, p1}, Lcom/huawei/openalliance/ad/inter/data/t;-><init>(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    new-instance p1, Lcom/huawei/hms/ads/bf$1$1;

    invoke-direct {p1, p0, v0, v1}, Lcom/huawei/hms/ads/bf$1$1;-><init>(Lcom/huawei/hms/ads/bf$1;[ILcom/huawei/openalliance/ad/inter/data/t;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    :cond_14
    iget-object p1, p0, Lcom/huawei/hms/ads/bf$1;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v1, p0, Lcom/huawei/hms/ads/bf$1;->Z:Lcom/huawei/hms/ads/bf;

    invoke-static {v1}, Lcom/huawei/hms/ads/bf;->Code(Lcom/huawei/hms/ads/bf;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aget v0, v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    const/16 v3, 0x3e8

    invoke-static {p1, v1, v3, v0, v2}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void
.end method

###### Class com.huawei.hms.ads.bf.AnonymousClass1.RunnableC01041 (com.huawei.hms.ads.bf$1$1)
.class Lcom/huawei/hms/ads/bf$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:[I

.field final synthetic I:Lcom/huawei/hms/ads/bf$1;

.field final synthetic V:Lcom/huawei/openalliance/ad/inter/data/t;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/bf$1;[ILcom/huawei/openalliance/ad/inter/data/t;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/bf$1$1;->I:Lcom/huawei/hms/ads/bf$1;

    iput-object p2, p0, Lcom/huawei/hms/ads/bf$1$1;->Code:[I

    iput-object p3, p0, Lcom/huawei/hms/ads/bf$1$1;->V:Lcom/huawei/openalliance/ad/inter/data/t;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/bf$1$1;->Code:[I

    iget-object v1, p0, Lcom/huawei/hms/ads/bf$1$1;->I:Lcom/huawei/hms/ads/bf$1;

    iget-object v2, v1, Lcom/huawei/hms/ads/bf$1;->Z:Lcom/huawei/hms/ads/bf;

    iget-object v3, v1, Lcom/huawei/hms/ads/bf$1;->Code:Landroid/content/Context;

    iget-object v1, v1, Lcom/huawei/hms/ads/bf$1;->V:Ljava/lang/String;

    invoke-virtual {v2, v3, v1}, Lcom/huawei/hms/ads/as;->V(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/hms/ads/bf$1$1;->I:Lcom/huawei/hms/ads/bf$1;

    iget-object v2, v2, Lcom/huawei/hms/ads/bf$1;->Code:Landroid/content/Context;

    iget-object v3, p0, Lcom/huawei/hms/ads/bf$1$1;->V:Lcom/huawei/openalliance/ad/inter/data/t;

    invoke-interface {v1, v2, v3}, Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;->Z(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)I

    move-result v1

    const/4 v2, 0x0

    aput v1, v0, v2

    return-void
.end method
