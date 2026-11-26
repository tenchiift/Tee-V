###### Class com.huawei.openalliance.ad.ppskit.download.local.AppLocalDownloadTask (com.huawei.openalliance.ad.ppskit.download.local.AppLocalDownloadTask)
.class public Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;
.super Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "AppDownloadTask"


# instance fields
.field private agdDownloadSource:Ljava/lang/Integer;

.field private apiVer:I

.field private appInfo:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/f;
    .end annotation
.end field

.field private apptaskInfo:Ljava/lang/String;

.field private callerPackageName:Ljava/lang/String;

.field private contentId:Ljava/lang/String;

.field private contentRecord:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/f;
    .end annotation
.end field

.field private curInstallWay:Ljava/lang/String;

.field private customData:Ljava/lang/String;

.field private downloadSource:Ljava/lang/Integer;

.field private downloadSourceMutable:Ljava/lang/Integer;

.field private installResult:I
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/f;
    .end annotation
.end field

.field private installWayQueue:Ljava/util/Queue;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/f;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private isInHmsTaskStack:Z

.field private requestId:Ljava/lang/String;

.field private sdkVersion:Ljava/lang/String;

.field private showId:Ljava/lang/String;

.field private slotId:Ljava/lang/String;

.field private templateId:Ljava/lang/String;

.field private userId:Ljava/lang/String;

.field private venusExt:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->isInHmsTaskStack:Z

    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->installWayQueue:Ljava/util/Queue;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->b(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    return-void
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V
    .registers 8

    if-nez p1, :cond_3

    return-void

    :cond_3
    const/4 v0, 0x0

    :try_start_4
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->installWayQueue:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Collection;->clear()V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->c()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1b

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->installWayQueue:Ljava/util/Queue;

    invoke-interface {v2, v1}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z

    goto :goto_1b

    :catchall_19
    move-exception v1

    goto :goto_55

    :cond_1b
    :goto_1b
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->A()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_23
    .catchall {:try_start_4 .. :try_end_23} :catchall_19

    if-eqz v2, :cond_2c

    :cond_25
    :goto_25
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->c()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->curInstallWay:Ljava/lang/String;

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

    invoke-direct {p0, v4}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->p(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_4d

    invoke-direct {p0, v4}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->o(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_4d

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->y()Z

    move-result v5

    if-nez v5, :cond_52

    :cond_4d
    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->installWayQueue:Ljava/util/Queue;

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

    invoke-static {v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_69
    .catchall {:try_start_55 .. :try_end_69} :catchall_6a

    goto :goto_25

    :catchall_6a
    move-exception v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->c()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->curInstallWay:Ljava/lang/String;

    throw v0
.end method

.method private c(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Z
    .registers 4

    const/4 v0, 0x1

    if-nez p1, :cond_4

    return v0

    :cond_4
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->isCheckSha256()Z

    move-result v1

    if-eqz v1, :cond_15

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getSha256()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_15

    return v0

    :cond_15
    const/4 p1, 0x0

    return p1
.end method

.method private o(Ljava/lang/String;)Z
    .registers 3

    const-string v0, "7"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_18

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->appInfo:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-eqz p1, :cond_18

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->l()Ljava/lang/String;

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

.method private p(Ljava/lang/String;)Z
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

.method private y()Z
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->appInfo:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-eqz v0, :cond_31

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_31

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->appInfo:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getDownloadUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_31

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->appInfo:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->c(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Z

    move-result v0

    if-nez v0, :cond_31

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->appInfo:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getFileSize()J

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

.method private z()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->installWayQueue:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_15

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->agdDownloadSource:Ljava/lang/Integer;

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
.method public a()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->appInfo:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    return-object v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->installResult:I

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->contentRecord:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->appInfo:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    return-void
.end method

.method public a(Ljava/lang/Integer;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->downloadSource:Ljava/lang/Integer;

    if-nez v0, :cond_6

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->downloadSource:Ljava/lang/Integer;

    :cond_6
    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->venusExt:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_a

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->venusExt:Ljava/lang/String;

    :cond_a
    return-void
.end method

.method public a(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->isInHmsTaskStack:Z

    return-void
.end method

.method public b()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->downloadSourceMutable:Ljava/lang/Integer;

    return-object v0
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->apiVer:I

    return-void
.end method

.method public b(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->downloadSourceMutable:Ljava/lang/Integer;

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->showId:Ljava/lang/String;

    return-void
.end method

.method public c()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->agdDownloadSource:Ljava/lang/Integer;

    return-object v0
.end method

.method public c(Ljava/lang/Integer;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->agdDownloadSource:Ljava/lang/Integer;

    if-nez v0, :cond_6

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->agdDownloadSource:Ljava/lang/Integer;

    :cond_6
    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->requestId:Ljava/lang/String;

    return-void
.end method

.method public d()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->venusExt:Ljava/lang/String;

    return-object v0
.end method

.method public d(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->slotId:Ljava/lang/String;

    return-void
.end method

.method public e()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->showId:Ljava/lang/String;

    return-object v0
.end method

.method public e(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->apptaskInfo:Ljava/lang/String;

    return-void
.end method

.method public f()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->requestId:Ljava/lang/String;

    return-object v0
.end method

.method public f(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->callerPackageName:Ljava/lang/String;

    return-void
.end method

.method public g()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->appInfo:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public g(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->sdkVersion:Ljava/lang/String;

    return-void
.end method

.method public h()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->callerPackageName:Ljava/lang/String;

    return-object v0
.end method

.method public h(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->contentId:Ljava/lang/String;

    return-void
.end method

.method public i()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->sdkVersion:Ljava/lang/String;

    return-object v0
.end method

.method public i(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->customData:Ljava/lang/String;

    return-void
.end method

.method public j(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->userId:Ljava/lang/String;

    return-void
.end method

.method public j()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->isInHmsTaskStack:Z

    return v0
.end method

.method public k()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->customData:Ljava/lang/String;

    return-object v0
.end method

.method public k(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->templateId:Ljava/lang/String;

    return-void
.end method

.method public l()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->userId:Ljava/lang/String;

    return-object v0
.end method

.method public l(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->curInstallWay:Ljava/lang/String;

    return-void
.end method

.method public m()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->contentRecord:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-object v0
.end method

.method public n()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->installResult:I

    return v0
.end method

.method public o()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->curInstallWay:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->curInstallWay:Ljava/lang/String;

    return-object v0

    :cond_b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->appInfo:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->c()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_14
    const-string v0, "4"

    return-object v0
.end method

.method public p()Z
    .registers 3

    const-string v0, "7"

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->o()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public q()Z
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->z()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->installWayQueue:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->installWayQueue:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_19

    const/4 v1, 0x1

    :cond_19
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->installWayQueue:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->l(Ljava/lang/String;)V

    return v1
.end method

.method public r()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->appInfo:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1a

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->o()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->p(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    const/4 v0, 0x1

    return v0

    :cond_1a
    const/4 v0, 0x0

    return v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.local.AppLocalDownloadTask.a (com.huawei.openalliance.ad.ppskit.download.local.AppLocalDownloadTask$a)
.class public Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

.field private b:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask$a;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    return-object p0
.end method

.method public a(Z)Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask$a;
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask$a;->b:Z

    return-object p0
.end method

.method public a()Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask$a;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;-><init>()V

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask$a;->b:Z

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->setAllowedMobileNetowrk(Z)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask$a;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask$a;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getDownloadUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->m(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask$a;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getSha256()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->n(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask$a;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getFileSize()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->a(J)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->d(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask$a;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->a(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    return-object v0
.end method
