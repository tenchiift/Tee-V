###### Class com.huawei.openalliance.ad.download.app.AppDownloadTask (com.huawei.openalliance.ad.download.app.AppDownloadTask)
.class public Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;
.super Lcom/huawei/openalliance/ad/download/DownloadTask;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/openalliance/ad/download/app/AppDownloadTask$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "AppDownloadTask"


# instance fields
.field private adContentData:Lcom/huawei/openalliance/ad/inter/data/AdContentData;
    .annotation runtime Lcom/huawei/openalliance/ad/annotations/d;
    .end annotation
.end field

.field private agdDownloadSource:Ljava/lang/Integer;

.field private apiVer:I

.field private appInfo:Lcom/huawei/openalliance/ad/inter/data/AppInfo;
    .annotation runtime Lcom/huawei/openalliance/ad/annotations/d;
    .end annotation
.end field

.field private apptaskInfo:Ljava/lang/String;

.field private contentId:Ljava/lang/String;

.field private curInstallWay:Ljava/lang/String;

.field private customData:Ljava/lang/String;

.field private downloadSource:Ljava/lang/Integer;

.field private downloadSourceMutable:Ljava/lang/Integer;

.field private installResult:I
    .annotation runtime Lcom/huawei/openalliance/ad/annotations/d;
    .end annotation
.end field

.field private installWayQueue:Ljava/util/Queue;
    .annotation runtime Lcom/huawei/openalliance/ad/annotations/d;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private requestId:Ljava/lang/String;

.field private showId:Ljava/lang/String;

.field private slotId:Ljava/lang/String;

.field private startTime:J
    .annotation runtime Lcom/huawei/openalliance/ad/annotations/d;
    .end annotation
.end field

.field private templateId:Ljava/lang/String;

.field private userId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/download/DownloadTask;-><init>()V

    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->installWayQueue:Ljava/util/Queue;

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->V(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    return-void
.end method

.method private I(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Z
    .registers 4

    const/4 v0, 0x1

    if-nez p1, :cond_4

    return v0

    :cond_4
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->S()Z

    move-result v1

    if-eqz v1, :cond_15

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->C()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_15

    return v0

    :cond_15
    const/4 p1, 0x0

    return p1
.end method

.method private V(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 8

    if-nez p1, :cond_3

    return-void

    :cond_3
    const/4 v0, 0x0

    :try_start_4
    iget-object v1, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->installWayQueue:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Collection;->clear()V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->i()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1b

    iget-object v2, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->installWayQueue:Ljava/util/Queue;

    invoke-interface {v2, v1}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z

    goto :goto_1b

    :catchall_19
    move-exception v1

    goto :goto_55

    :cond_1b
    :goto_1b
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->v()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_23
    .catchall {:try_start_4 .. :try_end_23} :catchall_19

    if-eqz v2, :cond_2c

    :cond_25
    :goto_25
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->i()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->curInstallWay:Ljava/lang/String;

    return-void

    :cond_2c
    :try_start_2c
    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    if-lez v2, :cond_25

    array-length v2, v1

    const/4 v3, 0x0

    :goto_37
    if-ge v3, v2, :cond_25

    aget-object v4, v1, v3

    invoke-direct {p0, v4}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->c(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_4d

    invoke-direct {p0, v4}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->b(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_4d

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->p()Z

    move-result v5

    if-nez v5, :cond_52

    :cond_4d
    iget-object v5, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->installWayQueue:Ljava/util/Queue;

    invoke-interface {v5, v4}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z
    :try_end_52
    .catchall {:try_start_2c .. :try_end_52} :catchall_19

    :cond_52
    add-int/lit8 v3, v3, 0x1

    goto :goto_37

    :goto_55
    :try_start_55
    const-string v2, "AppDownloadTask"

    const-string v3, "parse install way exception: %s"

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v1, v4, v0

    invoke-static {v2, v3, v4}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_69
    .catchall {:try_start_55 .. :try_end_69} :catchall_6a

    goto :goto_25

    :catchall_6a
    move-exception v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->i()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->curInstallWay:Ljava/lang/String;

    throw v0
.end method

.method private b(Ljava/lang/String;)Z
    .registers 3

    const-string v0, "7"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_18

    iget-object p1, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->appInfo:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    if-eqz p1, :cond_18

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->j()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_18

    const/4 p1, 0x1

    return p1

    :cond_18
    const/4 p1, 0x0

    return p1
.end method

.method private c(Ljava/lang/String;)Z
    .registers 3

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_20

    const-string v0, "8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1e

    const-string v0, "6"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1e

    const-string v0, "5"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_20

    :cond_1e
    const/4 p1, 0x1

    return p1

    :cond_20
    const/4 p1, 0x0

    return p1
.end method

.method private p()Z
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->appInfo:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    if-eqz v0, :cond_31

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_31

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->appInfo:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Z()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_31

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->appInfo:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->I(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Z

    move-result v0

    if-nez v0, :cond_31

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->appInfo:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->B()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_2f

    goto :goto_31

    :cond_2f
    const/4 v0, 0x0

    return v0

    :cond_31
    :goto_31
    const/4 v0, 0x1

    return v0
.end method

.method private q()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->installWayQueue:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_15

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->agdDownloadSource:Ljava/lang/Integer;

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_15

    :cond_14
    return v1

    :cond_15
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public B(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->installResult:I

    return-void
.end method

.method public B(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->apptaskInfo:Ljava/lang/String;

    return-void
.end method

.method public C(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->apiVer:I

    return-void
.end method

.method public C(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->contentId:Ljava/lang/String;

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->adContentData:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->appInfo:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    return-void
.end method

.method public Code(Ljava/lang/Integer;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->downloadSource:Ljava/lang/Integer;

    if-nez v0, :cond_6

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->downloadSource:Ljava/lang/Integer;

    :cond_6
    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->downloadSourceMutable:Ljava/lang/Integer;

    return-void
.end method

.method public D(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->requestId:Ljava/lang/String;

    return-void
.end method

.method public F()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->appInfo:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public F(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->userId:Ljava/lang/String;

    return-void
.end method

.method public I(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->startTime:J

    return-void
.end method

.method public I(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->agdDownloadSource:Ljava/lang/Integer;

    return-void
.end method

.method public I(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->showId:Ljava/lang/String;

    return-void
.end method

.method public L()Lcom/huawei/openalliance/ad/inter/data/AppInfo;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->appInfo:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->e()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->appInfo:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->V(Ljava/lang/String;)V

    :cond_1b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->appInfo:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    return-object v0
.end method

.method public L(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->curInstallWay:Ljava/lang/String;

    return-void
.end method

.method public S(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->customData:Ljava/lang/String;

    return-void
.end method

.method public V(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->downloadSourceMutable:Ljava/lang/Integer;

    return-void
.end method

.method public Z(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->slotId:Ljava/lang/String;

    return-void
.end method

.method public a()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->downloadSourceMutable:Ljava/lang/Integer;

    return-object v0
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->templateId:Ljava/lang/String;

    return-void
.end method

.method public b()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->downloadSource:Ljava/lang/Integer;

    return-object v0
.end method

.method public c()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->agdDownloadSource:Ljava/lang/Integer;

    return-object v0
.end method

.method public d()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->showId:Ljava/lang/String;

    return-object v0
.end method

.method public e()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->contentId:Ljava/lang/String;

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 2

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/download/DownloadTask;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public f()Lcom/huawei/openalliance/ad/inter/data/AdContentData;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->adContentData:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    return-object v0
.end method

.method public g()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->customData:Ljava/lang/String;

    return-object v0
.end method

.method public h()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->userId:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    invoke-super {p0}, Lcom/huawei/openalliance/ad/download/DownloadTask;->hashCode()I

    move-result v0

    return v0
.end method

.method public i()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->requestId:Ljava/lang/String;

    return-object v0
.end method

.method public j()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->curInstallWay:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->curInstallWay:Ljava/lang/String;

    return-object v0

    :cond_b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->appInfo:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->i()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_14
    const-string v0, "4"

    return-object v0
.end method

.method public k()Z
    .registers 3

    const-string v0, "7"

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->j()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public l()Z
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->q()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->installWayQueue:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->installWayQueue:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_19

    const/4 v1, 0x1

    :cond_19
    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->installWayQueue:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->L(Ljava/lang/String;)V

    return v1
.end method

.method public m()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->appInfo:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1a

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->j()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->c(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    const/4 v0, 0x1

    return v0

    :cond_1a
    const/4 v0, 0x0

    return v0
.end method

.method public n()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->installResult:I

    return v0
.end method

.method public o()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->startTime:J

    return-wide v0
.end method

###### Class com.huawei.openalliance.ad.download.app.AppDownloadTask.a (com.huawei.openalliance.ad.download.app.AppDownloadTask$a)
.class public Lcom/huawei/openalliance/ad/download/app/AppDownloadTask$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private Code:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

.field private V:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Lcom/huawei/openalliance/ad/download/app/AppDownloadTask$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask$a;->Code:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    return-object p0
.end method

.method public Code(Z)Lcom/huawei/openalliance/ad/download/app/AppDownloadTask$a;
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask$a;->V:Z

    return-object p0
.end method

.method public Code()Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask$a;->Code:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    new-instance v0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;-><init>()V

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask$a;->V:Z

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/DownloadTask;->Code(Z)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask$a;->Code:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask$a;->Code:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Z()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/DownloadTask;->Code(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask$a;->Code:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->C()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/DownloadTask;->V(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask$a;->Code:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->B()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/download/DownloadTask;->Code(J)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/DownloadTask;->V(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask$a;->Code:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->Code(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    return-object v0
.end method
