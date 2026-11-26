###### Class com.huawei.hms.ads.bg (com.huawei.hms.ads.bg)
.class public Lcom/huawei/hms/ads/bg;
.super Lcom/huawei/hms/ads/as;


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "pps.download.start"

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/as;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/bg;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/ag;->Code:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/bg;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z
    .registers 2

    invoke-virtual {p0, p1}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z

    move-result p0

    return p0
.end method

.method public static synthetic I(Lcom/huawei/hms/ads/bg;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/ag;->Code:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic V(Lcom/huawei/hms/ads/bg;)Ljava/lang/String;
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

    new-instance v0, Lcom/huawei/hms/ads/bg$1;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/huawei/hms/ads/bg$1;-><init>(Lcom/huawei/hms/ads/bg;Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V

    const/4 p3, 0x1

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/huawei/hms/ads/ag;->Code(Landroid/content/Context;Ljava/lang/String;ZLcom/huawei/hms/ads/ac;)V

    return-void
.end method

###### Class com.huawei.hms.ads.bg.AnonymousClass1 (com.huawei.hms.ads.bg$1)
.class Lcom/huawei/hms/ads/bg$1;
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

.field final synthetic Z:Lcom/huawei/hms/ads/bg;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/bg;Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/hms/ads/bg$1;->Z:Lcom/huawei/hms/ads/bg;

    iput-object p2, p0, Lcom/huawei/hms/ads/bg$1;->Code:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/hms/ads/bg$1;->V:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/hms/ads/bg$1;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_28

    new-instance v2, Lcom/huawei/openalliance/ad/inter/data/t;

    invoke-direct {v2, p1}, Lcom/huawei/openalliance/ad/inter/data/t;-><init>(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    iget-object v3, p0, Lcom/huawei/hms/ads/bg$1;->Z:Lcom/huawei/hms/ads/bg;

    invoke-static {v3, p1}, Lcom/huawei/hms/ads/bg;->Code(Lcom/huawei/hms/ads/bg;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z

    move-result p1

    if-eqz p1, :cond_1a

    new-instance p1, Lcom/huawei/hms/ads/bg$1$1;

    invoke-direct {p1, p0, v2}, Lcom/huawei/hms/ads/bg$1$1;-><init>(Lcom/huawei/hms/ads/bg$1;Lcom/huawei/openalliance/ad/inter/data/t;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void

    :cond_1a
    iget-object p1, p0, Lcom/huawei/hms/ads/bg$1;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v2, p0, Lcom/huawei/hms/ads/bg$1;->Z:Lcom/huawei/hms/ads/bg;

    invoke-static {v2}, Lcom/huawei/hms/ads/bg;->V(Lcom/huawei/hms/ads/bg;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xbbc

    invoke-static {p1, v2, v3, v1, v0}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void

    :cond_28
    iget-object p1, p0, Lcom/huawei/hms/ads/bg$1;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v2, p0, Lcom/huawei/hms/ads/bg$1;->Z:Lcom/huawei/hms/ads/bg;

    invoke-static {v2}, Lcom/huawei/hms/ads/bg;->I(Lcom/huawei/hms/ads/bg;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xbba

    invoke-static {p1, v2, v3, v1, v0}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void
.end method

###### Class com.huawei.hms.ads.bg.AnonymousClass1.RunnableC01051 (com.huawei.hms.ads.bg$1$1)
.class Lcom/huawei/hms/ads/bg$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/inter/data/t;

.field final synthetic V:Lcom/huawei/hms/ads/bg$1;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/bg$1;Lcom/huawei/openalliance/ad/inter/data/t;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/bg$1$1;->V:Lcom/huawei/hms/ads/bg$1;

    iput-object p2, p0, Lcom/huawei/hms/ads/bg$1$1;->Code:Lcom/huawei/openalliance/ad/inter/data/t;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/bg$1$1;->V:Lcom/huawei/hms/ads/bg$1;

    iget-object v1, v0, Lcom/huawei/hms/ads/bg$1;->Z:Lcom/huawei/hms/ads/bg;

    iget-object v2, v0, Lcom/huawei/hms/ads/bg$1;->Code:Landroid/content/Context;

    iget-object v0, v0, Lcom/huawei/hms/ads/bg$1;->V:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Lcom/huawei/hms/ads/as;->V(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/bg$1$1;->V:Lcom/huawei/hms/ads/bg$1;

    iget-object v1, v1, Lcom/huawei/hms/ads/bg$1;->Code:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/hms/ads/bg$1$1;->Code:Lcom/huawei/openalliance/ad/inter/data/t;

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)I

    move-result v0

    iget-object v1, p0, Lcom/huawei/hms/ads/bg$1$1;->V:Lcom/huawei/hms/ads/bg$1;

    iget-object v2, v1, Lcom/huawei/hms/ads/bg$1;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v1, v1, Lcom/huawei/hms/ads/bg$1;->Z:Lcom/huawei/hms/ads/bg;

    invoke-static {v1}, Lcom/huawei/hms/ads/bg;->Code(Lcom/huawei/hms/ads/bg;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v3, 0x1

    const/16 v4, 0x3e8

    invoke-static {v2, v1, v4, v0, v3}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void
.end method
