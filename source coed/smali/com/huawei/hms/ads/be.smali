###### Class com.huawei.hms.ads.be (com.huawei.hms.ads.be)
.class public Lcom/huawei/hms/ads/be;
.super Lcom/huawei/hms/ads/as;


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "pps.download.reserveapp"

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/as;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/be;Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/hms/ads/be;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    move-result-object p0

    return-object p0
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask$a;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask$a;-><init>()V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask$a;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Lcom/huawei/openalliance/ad/download/app/AppDownloadTask$a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask$a;->Code()Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    move-result-object p1

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aE()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->C(I)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->K()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->D(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->F()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->I(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->D()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->Z(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->L()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->C(Ljava/lang/String;)V

    return-object p1
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/be;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/ag;->Code:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/be;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Z)V
    .registers 3

    invoke-virtual {p0, p1, p2}, Lcom/huawei/hms/ads/ag;->V(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Z)V

    return-void
.end method

.method public static synthetic V(Lcom/huawei/hms/ads/be;)Ljava/lang/String;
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

    new-instance v0, Lcom/huawei/hms/ads/be$1;

    invoke-direct {v0, p0, p1, p3}, Lcom/huawei/hms/ads/be$1;-><init>(Lcom/huawei/hms/ads/be;Landroid/content/Context;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V

    invoke-virtual {p0, p1, p2, v0}, Lcom/huawei/hms/ads/ag;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/hms/ads/ac;)V

    return-void
.end method

###### Class com.huawei.hms.ads.be.AnonymousClass1 (com.huawei.hms.ads.be$1)
.class Lcom/huawei/hms/ads/be$1;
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

.field final synthetic I:Lcom/huawei/hms/ads/be;

.field final synthetic V:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/be;Landroid/content/Context;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/be$1;->I:Lcom/huawei/hms/ads/be;

    iput-object p2, p0, Lcom/huawei/hms/ads/be$1;->Code:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/hms/ads/be$1;->V:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 7

    const/4 v0, 0x0

    const/16 v1, 0xbba

    const/4 v2, 0x1

    if-eqz p1, :cond_38

    new-instance v3, Lcom/huawei/openalliance/ad/inter/data/t;

    invoke-direct {v3, p1}, Lcom/huawei/openalliance/ad/inter/data/t;-><init>(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/inter/data/t;->w()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v4

    if-eqz v4, :cond_2c

    iget-object v0, p0, Lcom/huawei/hms/ads/be$1;->I:Lcom/huawei/hms/ads/be;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/inter/data/t;->w()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lcom/huawei/hms/ads/be;->Code(Lcom/huawei/hms/ads/be;Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/hms/ads/be$1;->Code:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/download/app/b;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/download/app/b;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/download/app/b;->Code(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/be$1;->I:Lcom/huawei/hms/ads/be;

    iget-object v0, p0, Lcom/huawei/hms/ads/be$1;->V:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    invoke-static {p1, v0, v2}, Lcom/huawei/hms/ads/be;->Code(Lcom/huawei/hms/ads/be;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Z)V

    return-void

    :cond_2c
    iget-object p1, p0, Lcom/huawei/hms/ads/be$1;->V:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v3, p0, Lcom/huawei/hms/ads/be$1;->I:Lcom/huawei/hms/ads/be;

    invoke-static {v3}, Lcom/huawei/hms/ads/be;->Code(Lcom/huawei/hms/ads/be;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3, v1, v0, v2}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void

    :cond_38
    iget-object p1, p0, Lcom/huawei/hms/ads/be$1;->V:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v3, p0, Lcom/huawei/hms/ads/be$1;->I:Lcom/huawei/hms/ads/be;

    invoke-static {v3}, Lcom/huawei/hms/ads/be;->V(Lcom/huawei/hms/ads/be;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3, v1, v0, v2}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void
.end method
