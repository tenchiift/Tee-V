###### Class com.huawei.openalliance.ad.download.app.n (com.huawei.openalliance.ad.download.app.n)
.class public Lcom/huawei/openalliance/ad/download/app/n;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Ljava/lang/String; = "TaskDelTimer"

.field private static final V:J = 0x7d0L


# instance fields
.field private I:Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

.field private Z:Ljava/util/Timer;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/n;->I:Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/n;->Z:Ljava/util/Timer;

    if-nez v0, :cond_b

    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/download/app/n;->Z:Ljava/util/Timer;

    :cond_b
    const-string v0, "TaskDelTimer"

    const-string v1, "start timer"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/n;->Z:Ljava/util/Timer;

    new-instance v1, Lcom/huawei/openalliance/ad/download/app/n$a;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/download/app/n;->I:Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    invoke-direct {v1, v2}, Lcom/huawei/openalliance/ad/download/app/n$a;-><init>(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/n;->I:Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    return-void
.end method

.method public V()Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/n;->I:Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.download.app.n.a (com.huawei.openalliance.ad.download.app.n$a)
.class Lcom/huawei/openalliance/ad/download/app/n$a;
.super Ljava/util/TimerTask;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private Code:Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 2

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/n$a;->Code:Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v0, "TaskDelTimer"

    const-string v1, "del task"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/download/app/g;->I()Lcom/huawei/openalliance/ad/download/app/g;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/download/app/n$a;->Code:Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/b;->V(Lcom/huawei/openalliance/ad/download/DownloadTask;)V

    return-void
.end method
