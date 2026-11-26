###### Class x3.d (x3.d)
.class public final Lx3/d;
.super Ljava/lang/Object;

# interfaces
.implements Lx3/m;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ly3/c;

.field public final c:Lx3/f;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ly3/c;Lx3/f;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lx3/d;->a:Landroid/content/Context;

    iput-object p2, p0, Lx3/d;->b:Ly3/c;

    iput-object p3, p0, Lx3/d;->c:Lx3/f;

    return-void
.end method


# virtual methods
.method public final a(Ls3/i;I)V
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    new-instance v3, Landroid/content/ComponentName;

    const-class v4, Lcom/google/android/datatransport/runtime/scheduling/jobscheduling/JobInfoSchedulerService;

    iget-object v5, v0, Lx3/d;->a:Landroid/content/Context;

    invoke-direct {v3, v5, v4}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v4, "jobscheduler"

    invoke-virtual {v5, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/job/JobScheduler;

    new-instance v6, Ljava/util/zip/Adler32;

    invoke-direct {v6}, Ljava/util/zip/Adler32;-><init>()V

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const-string v7, "UTF-8"

    invoke-static {v7}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/util/zip/Adler32;->update([B)V

    invoke-virtual {v1}, Ls3/i;->a()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/util/zip/Adler32;->update([B)V

    const/4 v5, 0x4

    invoke-static {v5}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v7

    invoke-virtual {v1}, Ls3/i;->c()Lp3/c;

    move-result-object v8

    invoke-static {v8}, Lb4/a;->a(Lp3/c;)I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/zip/Adler32;->update([B)V

    invoke-virtual {v1}, Ls3/i;->b()[B

    move-result-object v7

    if-eqz v7, :cond_61

    invoke-virtual {v1}, Ls3/i;->b()[B

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/zip/Adler32;->update([B)V

    :cond_61
    invoke-virtual {v6}, Ljava/util/zip/Adler32;->getValue()J

    move-result-wide v6

    long-to-int v7, v6

    invoke-virtual {v4}, Landroid/app/job/JobScheduler;->getAllPendingJobs()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_6e
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const/4 v9, 0x0

    const/4 v10, 0x1

    const-string v11, "JobInfoScheduler"

    const-string v12, "attemptNumber"

    if-eqz v8, :cond_9d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/app/job/JobInfo;

    invoke-virtual {v8}, Landroid/app/job/JobInfo;->getExtras()Landroid/os/PersistableBundle;

    move-result-object v13

    invoke-virtual {v13, v12}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v13

    invoke-virtual {v8}, Landroid/app/job/JobInfo;->getId()I

    move-result v8

    if-ne v8, v7, :cond_6e

    if-lt v13, v2, :cond_9d

    invoke-static {v11}, Lh3/k;->b(Ljava/lang/String;)Ljava/lang/String;

    new-array v2, v10, [Ljava/lang/Object;

    aput-object v1, v2, v9

    const-string v1, "Upload for context %s is already scheduled. Returning..."

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    return-void

    :cond_9d
    iget-object v6, v0, Lx3/d;->b:Ly3/c;

    invoke-interface {v6, v1}, Ly3/c;->N(Ls3/i;)J

    move-result-wide v13

    new-instance v6, Landroid/app/job/JobInfo$Builder;

    invoke-direct {v6, v7, v3}, Landroid/app/job/JobInfo$Builder;-><init>(ILandroid/content/ComponentName;)V

    invoke-virtual {v1}, Ls3/i;->c()Lp3/c;

    move-result-object v3

    iget-object v8, v0, Lx3/d;->c:Lx3/f;

    invoke-virtual {v8, v3, v13, v14, v2}, Lx3/f;->b(Lp3/c;JI)J

    move-result-wide v9

    invoke-virtual {v6, v9, v10}, Landroid/app/job/JobInfo$Builder;->setMinimumLatency(J)Landroid/app/job/JobInfo$Builder;

    invoke-virtual {v8}, Lx3/f;->c()Ljava/util/Map;

    move-result-object v9

    invoke-interface {v9, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx3/f$a;

    invoke-virtual {v3}, Lx3/f$a;->b()Ljava/util/Set;

    move-result-object v3

    sget-object v9, Lx3/f$b;->a:Lx3/f$b;

    invoke-interface {v3, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    const/4 v10, 0x2

    if-eqz v9, :cond_d1

    invoke-virtual {v6, v10}, Landroid/app/job/JobInfo$Builder;->setRequiredNetworkType(I)Landroid/app/job/JobInfo$Builder;

    const/4 v15, 0x1

    goto :goto_d5

    :cond_d1
    const/4 v15, 0x1

    invoke-virtual {v6, v15}, Landroid/app/job/JobInfo$Builder;->setRequiredNetworkType(I)Landroid/app/job/JobInfo$Builder;

    :goto_d5
    sget-object v9, Lx3/f$b;->c:Lx3/f$b;

    invoke-interface {v3, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_e0

    invoke-virtual {v6, v15}, Landroid/app/job/JobInfo$Builder;->setRequiresCharging(Z)Landroid/app/job/JobInfo$Builder;

    :cond_e0
    sget-object v9, Lx3/f$b;->b:Lx3/f$b;

    invoke-interface {v3, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_eb

    invoke-virtual {v6, v15}, Landroid/app/job/JobInfo$Builder;->setRequiresDeviceIdle(Z)Landroid/app/job/JobInfo$Builder;

    :cond_eb
    new-instance v3, Landroid/os/PersistableBundle;

    invoke-direct {v3}, Landroid/os/PersistableBundle;-><init>()V

    invoke-virtual {v3, v12, v2}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string v9, "backendName"

    invoke-virtual {v1}, Ls3/i;->a()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v3, v9, v12}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Ls3/i;->c()Lp3/c;

    move-result-object v9

    invoke-static {v9}, Lb4/a;->a(Lp3/c;)I

    move-result v9

    const-string v12, "priority"

    invoke-virtual {v3, v12, v9}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {v1}, Ls3/i;->b()[B

    move-result-object v9

    if-eqz v9, :cond_11d

    invoke-virtual {v1}, Ls3/i;->b()[B

    move-result-object v9

    const/4 v12, 0x0

    invoke-static {v9, v12}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v9

    const-string v12, "extras"

    invoke-virtual {v3, v12, v9}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_11d
    invoke-virtual {v6, v3}, Landroid/app/job/JobInfo$Builder;->setExtras(Landroid/os/PersistableBundle;)Landroid/app/job/JobInfo$Builder;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1}, Ls3/i;->c()Lp3/c;

    move-result-object v7

    invoke-virtual {v8, v7, v13, v14, v2}, Lx3/f;->b(Lp3/c;JI)J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v9, 0x5

    new-array v9, v9, [Ljava/lang/Object;

    const/16 v16, 0x0

    aput-object v1, v9, v16

    const/4 v15, 0x1

    aput-object v3, v9, v15

    aput-object v7, v9, v10

    const/4 v1, 0x3

    aput-object v8, v9, v1

    aput-object v2, v9, v5

    invoke-static {v11}, Lh3/k;->b(Ljava/lang/String;)Ljava/lang/String;

    const-string v1, "Scheduling upload for context %s with jobId=%d in %dms(Backend next call timestamp %d). Attempt %d"

    invoke-static {v1, v9}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    invoke-virtual {v6}, Landroid/app/job/JobInfo$Builder;->build()Landroid/app/job/JobInfo;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/app/job/JobScheduler;->schedule(Landroid/app/job/JobInfo;)I

    return-void
.end method
