###### Class com.huawei.hms.ads.bk (com.huawei.hms.ads.bk)
.class public Lcom/huawei/hms/ads/bk;
.super Lcom/huawei/hms/ads/bi;


# static fields
.field private static final Z:Ljava/lang/String; = "JsbReportCloseEvent"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "pps.event.close"

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/bi;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/bk;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Z)V
    .registers 3

    invoke-virtual {p0, p1, p2}, Lcom/huawei/hms/ads/ag;->V(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Z)V

    return-void
.end method


# virtual methods
.method public execute(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 6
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

    const-string v0, "JsbReportCloseEvent"

    invoke-static {v0, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Class;

    const-class v1, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    invoke-static {p2, v1, v0}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    new-instance v1, Lcom/huawei/hms/ads/bk$1;

    invoke-direct {v1, p0, v0, p1, p3}, Lcom/huawei/hms/ads/bk$1;-><init>(Lcom/huawei/hms/ads/bk;Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;Landroid/content/Context;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V

    invoke-virtual {p0, p1, p2, v1}, Lcom/huawei/hms/ads/ag;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/hms/ads/ac;)V

    return-void
.end method

###### Class com.huawei.hms.ads.bk.AnonymousClass1 (com.huawei.hms.ads.bk$1)
.class Lcom/huawei/hms/ads/bk$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/ac;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

.field final synthetic I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

.field final synthetic V:Landroid/content/Context;

.field final synthetic Z:Lcom/huawei/hms/ads/bk;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/bk;Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;Landroid/content/Context;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/hms/ads/bk$1;->Z:Lcom/huawei/hms/ads/bk;

    iput-object p2, p0, Lcom/huawei/hms/ads/bk$1;->Code:Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    iput-object p3, p0, Lcom/huawei/hms/ads/bk$1;->V:Landroid/content/Context;

    iput-object p4, p0, Lcom/huawei/hms/ads/bk$1;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 5

    if-eqz p1, :cond_1a

    iget-object v0, p0, Lcom/huawei/hms/ads/bk$1;->Code:Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->i()Ljava/util/List;

    move-result-object v0

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    iget-object v1, p0, Lcom/huawei/hms/ads/bk$1;->V:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-static {v1, p1, v2, v2, v0}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/util/List;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/bk$1;->Z:Lcom/huawei/hms/ads/bk;

    iget-object v0, p0, Lcom/huawei/hms/ads/bk$1;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lcom/huawei/hms/ads/bk;->Code(Lcom/huawei/hms/ads/bk;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Z)V

    :cond_1a
    return-void
.end method
