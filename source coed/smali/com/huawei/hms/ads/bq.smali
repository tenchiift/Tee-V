###### Class com.huawei.hms.ads.bq (com.huawei.hms.ads.bq)
.class public Lcom/huawei/hms/ads/bq;
.super Lcom/huawei/hms/ads/bi;


# static fields
.field private static final Z:Ljava/lang/String; = "JsbReportShowStartEvent"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "pps.event.showstart"

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/bi;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/bq;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Z)V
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

    const-string v0, "JsbReportShowStartEvent"

    const-string v1, "start"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/hms/ads/bq$1;

    invoke-direct {v0, p0, p1, p3}, Lcom/huawei/hms/ads/bq$1;-><init>(Lcom/huawei/hms/ads/bq;Landroid/content/Context;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V

    invoke-virtual {p0, p1, p2, v0}, Lcom/huawei/hms/ads/ag;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/hms/ads/ac;)V

    return-void
.end method

###### Class com.huawei.hms.ads.bq.AnonymousClass1 (com.huawei.hms.ads.bq$1)
.class Lcom/huawei/hms/ads/bq$1;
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

.field final synthetic I:Lcom/huawei/hms/ads/bq;

.field final synthetic V:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/bq;Landroid/content/Context;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/bq$1;->I:Lcom/huawei/hms/ads/bq;

    iput-object p2, p0, Lcom/huawei/hms/ads/bq$1;->Code:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/hms/ads/bq$1;->V:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/bq$1;->Code:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/bq$1;->I:Lcom/huawei/hms/ads/bq;

    iget-object v0, p0, Lcom/huawei/hms/ads/bq$1;->V:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lcom/huawei/hms/ads/bq;->Code(Lcom/huawei/hms/ads/bq;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Z)V

    return-void
.end method
