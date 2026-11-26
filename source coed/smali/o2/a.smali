###### Class o2.a (o2.a)
.class public final Lo2/a;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/content/ComponentName;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "SystemJobInfoConverter"

    invoke-static {v0}, Lk2/k;->e(Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    new-instance v0, Landroid/content/ComponentName;

    const-class v1, Landroidx/work/impl/background/systemjob/SystemJobService;

    invoke-direct {v0, p1, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iput-object v0, p0, Lo2/a;->a:Landroid/content/ComponentName;

    return-void
.end method


# virtual methods
.method public final a(Lt2/p;I)Landroid/app/job/JobInfo;
    .registers 15

    iget-object v0, p1, Lt2/p;->j:Lk2/c;

    new-instance v1, Landroid/os/PersistableBundle;

    invoke-direct {v1}, Landroid/os/PersistableBundle;-><init>()V

    const-string v2, "EXTRA_WORK_SPEC_ID"

    iget-object v3, p1, Lt2/p;->a:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "EXTRA_IS_PERIODIC"

    invoke-virtual {p1}, Lt2/p;->c()Z

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    new-instance v2, Landroid/app/job/JobInfo$Builder;

    iget-object v3, p0, Lo2/a;->a:Landroid/content/ComponentName;

    invoke-direct {v2, p2, v3}, Landroid/app/job/JobInfo$Builder;-><init>(ILandroid/content/ComponentName;)V

    iget-boolean p2, v0, Lk2/c;->b:Z

    invoke-virtual {v2, p2}, Landroid/app/job/JobInfo$Builder;->setRequiresCharging(Z)Landroid/app/job/JobInfo$Builder;

    move-result-object p2

    iget-boolean v2, v0, Lk2/c;->c:Z

    invoke-virtual {p2, v2}, Landroid/app/job/JobInfo$Builder;->setRequiresDeviceIdle(Z)Landroid/app/job/JobInfo$Builder;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/app/job/JobInfo$Builder;->setExtras(Landroid/os/PersistableBundle;)Landroid/app/job/JobInfo$Builder;

    move-result-object p2

    iget-object v1, v0, Lk2/c;->a:Lk2/l;

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    const/16 v4, 0x18

    const/16 v5, 0x1a

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-lt v2, v3, :cond_53

    sget-object v3, Lk2/l;->f:Lk2/l;

    if-ne v1, v3, :cond_53

    new-instance v1, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v1}, Landroid/net/NetworkRequest$Builder;-><init>()V

    const/16 v3, 0x19

    invoke-virtual {v1, v3}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/app/job/JobInfo$Builder;->setRequiredNetwork(Landroid/net/NetworkRequest;)Landroid/app/job/JobInfo$Builder;

    goto :goto_7d

    :cond_53
    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    if-eqz v3, :cond_79

    if-eq v3, v7, :cond_77

    const/4 v8, 0x2

    if-eq v3, v8, :cond_7a

    const/4 v8, 0x3

    if-eq v3, v8, :cond_68

    const/4 v8, 0x4

    if-eq v3, v8, :cond_65

    goto :goto_6b

    :cond_65
    if-lt v2, v5, :cond_6b

    goto :goto_7a

    :cond_68
    if-lt v2, v4, :cond_6b

    goto :goto_7a

    :cond_6b
    :goto_6b
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v3

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    new-array v1, v6, [Ljava/lang/Throwable;

    invoke-virtual {v3, v1}, Lk2/k;->a([Ljava/lang/Throwable;)V

    :cond_77
    const/4 v8, 0x1

    goto :goto_7a

    :cond_79
    const/4 v8, 0x0

    :cond_7a
    :goto_7a
    invoke-virtual {p2, v8}, Landroid/app/job/JobInfo$Builder;->setRequiredNetworkType(I)Landroid/app/job/JobInfo$Builder;

    :goto_7d
    iget-boolean v1, v0, Lk2/c;->c:Z

    if-nez v1, :cond_8f

    iget-object v1, p1, Lt2/p;->l:Lk2/a;

    sget-object v3, Lk2/a;->b:Lk2/a;

    if-ne v1, v3, :cond_89

    const/4 v1, 0x0

    goto :goto_8a

    :cond_89
    const/4 v1, 0x1

    :goto_8a
    iget-wide v8, p1, Lt2/p;->m:J

    invoke-virtual {p2, v8, v9, v1}, Landroid/app/job/JobInfo$Builder;->setBackoffCriteria(JI)Landroid/app/job/JobInfo$Builder;

    :cond_8f
    invoke-virtual {p1}, Lt2/p;->a()J

    move-result-wide v8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    sub-long/2addr v8, v10

    const-wide/16 v10, 0x0

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    const/16 v1, 0x1c

    if-gt v2, v1, :cond_a6

    invoke-virtual {p2, v8, v9}, Landroid/app/job/JobInfo$Builder;->setMinimumLatency(J)Landroid/app/job/JobInfo$Builder;

    goto :goto_b5

    :cond_a6
    cmp-long v1, v8, v10

    if-lez v1, :cond_ae

    invoke-virtual {p2, v8, v9}, Landroid/app/job/JobInfo$Builder;->setMinimumLatency(J)Landroid/app/job/JobInfo$Builder;

    goto :goto_b5

    :cond_ae
    iget-boolean v1, p1, Lt2/p;->q:Z

    if-nez v1, :cond_b5

    invoke-virtual {p2, v7}, Landroid/app/job/JobInfo$Builder;->setImportantWhileForeground(Z)Landroid/app/job/JobInfo$Builder;

    :cond_b5
    :goto_b5
    if-lt v2, v4, :cond_ee

    iget-object v1, v0, Lk2/c;->h:Lk2/d;

    iget-object v1, v1, Lk2/d;->a:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->size()I

    move-result v1

    if-lez v1, :cond_ee

    iget-object v1, v0, Lk2/c;->h:Lk2/d;

    iget-object v1, v1, Lk2/d;->a:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_c9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_e4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lk2/d$a;

    iget-boolean v3, v2, Lk2/d$a;->b:Z

    new-instance v4, Landroid/app/job/JobInfo$TriggerContentUri;

    iget-object v2, v2, Lk2/d$a;->a:Landroid/net/Uri;

    new-instance v4, Landroid/app/job/JobInfo$TriggerContentUri;

    invoke-direct {v4, v2, v3}, Landroid/app/job/JobInfo$TriggerContentUri;-><init>(Landroid/net/Uri;I)V

    invoke-virtual {p2, v4}, Landroid/app/job/JobInfo$Builder;->addTriggerContentUri(Landroid/app/job/JobInfo$TriggerContentUri;)Landroid/app/job/JobInfo$Builder;

    goto :goto_c9

    :cond_e4
    iget-wide v1, v0, Lk2/c;->f:J

    invoke-virtual {p2, v1, v2}, Landroid/app/job/JobInfo$Builder;->setTriggerContentUpdateDelay(J)Landroid/app/job/JobInfo$Builder;

    iget-wide v1, v0, Lk2/c;->g:J

    invoke-virtual {p2, v1, v2}, Landroid/app/job/JobInfo$Builder;->setTriggerContentMaxDelay(J)Landroid/app/job/JobInfo$Builder;

    :cond_ee
    invoke-virtual {p2, v6}, Landroid/app/job/JobInfo$Builder;->setPersisted(Z)Landroid/app/job/JobInfo$Builder;

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v1, v5, :cond_ff

    iget-boolean v1, v0, Lk2/c;->d:Z

    invoke-virtual {p2, v1}, Landroid/app/job/JobInfo$Builder;->setRequiresBatteryNotLow(Z)Landroid/app/job/JobInfo$Builder;

    iget-boolean v0, v0, Lk2/c;->e:Z

    invoke-virtual {p2, v0}, Landroid/app/job/JobInfo$Builder;->setRequiresStorageNotLow(Z)Landroid/app/job/JobInfo$Builder;

    :cond_ff
    iget v0, p1, Lt2/p;->k:I

    if-lez v0, :cond_105

    const/4 v0, 0x1

    goto :goto_106

    :cond_105
    const/4 v0, 0x0

    :goto_106
    cmp-long v1, v8, v10

    if-lez v1, :cond_10b

    const/4 v6, 0x1

    :cond_10b
    invoke-static {}, Lp0/a;->a()Z

    move-result v1

    if-eqz v1, :cond_11c

    iget-boolean p1, p1, Lt2/p;->q:Z

    if-eqz p1, :cond_11c

    if-nez v0, :cond_11c

    if-nez v6, :cond_11c

    invoke-virtual {p2, v7}, Landroid/app/job/JobInfo$Builder;->setExpedited(Z)Landroid/app/job/JobInfo$Builder;

    :cond_11c
    invoke-virtual {p2}, Landroid/app/job/JobInfo$Builder;->build()Landroid/app/job/JobInfo;

    move-result-object p1

    return-object p1
.end method
