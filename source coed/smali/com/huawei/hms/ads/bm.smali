###### Class com.huawei.hms.ads.bm (com.huawei.hms.ads.bm)
.class public Lcom/huawei/hms/ads/bm;
.super Lcom/huawei/hms/ads/bi;


# static fields
.field private static final Z:Ljava/lang/String; = "JsbReportPlayPauseEvent"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "pps.event.show"

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/bi;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/bm;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Z)V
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

    const-string v0, "JsbReportPlayPauseEvent"

    const-string v1, "start"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Class;

    const-class v1, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    invoke-static {p2, v1, v0}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    new-instance v1, Lcom/huawei/hms/ads/bm$1;

    invoke-direct {v1, p0, v0, p1, p3}, Lcom/huawei/hms/ads/bm$1;-><init>(Lcom/huawei/hms/ads/bm;Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;Landroid/content/Context;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V

    invoke-virtual {p0, p1, p2, v1}, Lcom/huawei/hms/ads/ag;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/hms/ads/ac;)V

    return-void
.end method

###### Class com.huawei.hms.ads.bm.AnonymousClass1 (com.huawei.hms.ads.bm$1)
.class Lcom/huawei/hms/ads/bm$1;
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

.field final synthetic Z:Lcom/huawei/hms/ads/bm;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/bm;Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;Landroid/content/Context;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/hms/ads/bm$1;->Z:Lcom/huawei/hms/ads/bm;

    iput-object p2, p0, Lcom/huawei/hms/ads/bm$1;->Code:Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    iput-object p3, p0, Lcom/huawei/hms/ads/bm$1;->V:Landroid/content/Context;

    iput-object p4, p0, Lcom/huawei/hms/ads/bm$1;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 15

    iget-object v0, p0, Lcom/huawei/hms/ads/bm$1;->Code:Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    if-eqz v0, :cond_6b

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->b()Ljava/lang/Long;

    move-result-object v0

    const-wide/16 v1, 0x0

    if-nez v0, :cond_e

    move-wide v3, v1

    goto :goto_18

    :cond_e
    iget-object v0, p0, Lcom/huawei/hms/ads/bm$1;->Code:Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->b()Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    :goto_18
    iget-object v0, p0, Lcom/huawei/hms/ads/bm$1;->Code:Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->c()Ljava/lang/Long;

    move-result-object v0

    if-nez v0, :cond_21

    goto :goto_2b

    :cond_21
    iget-object v0, p0, Lcom/huawei/hms/ads/bm$1;->Code:Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->c()Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    :goto_2b
    iget-object v0, p0, Lcom/huawei/hms/ads/bm$1;->Code:Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->d()Ljava/lang/Integer;

    move-result-object v0

    const/4 v5, 0x0

    if-nez v0, :cond_36

    const/4 v0, 0x0

    goto :goto_40

    :cond_36
    iget-object v0, p0, Lcom/huawei/hms/ads/bm$1;->Code:Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->d()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_40
    iget-object v6, p0, Lcom/huawei/hms/ads/bm$1;->Code:Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->e()Ljava/lang/Integer;

    move-result-object v6

    if-nez v6, :cond_49

    goto :goto_53

    :cond_49
    iget-object v5, p0, Lcom/huawei/hms/ads/bm$1;->Code:Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->e()Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    :goto_53
    iget-object v6, p0, Lcom/huawei/hms/ads/bm$1;->V:Landroid/content/Context;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v8, "playPause"

    move-object v7, p1

    invoke-static/range {v6 .. v12}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V

    :cond_6b
    iget-object p1, p0, Lcom/huawei/hms/ads/bm$1;->Z:Lcom/huawei/hms/ads/bm;

    iget-object v0, p0, Lcom/huawei/hms/ads/bm$1;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lcom/huawei/hms/ads/bm;->Code(Lcom/huawei/hms/ads/bm;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Z)V

    return-void
.end method
