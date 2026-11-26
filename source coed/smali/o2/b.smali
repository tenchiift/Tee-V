###### Class o2.b (o2.b)
.class public final Lo2/b;
.super Ljava/lang/Object;

# interfaces
.implements Ll2/d;


# static fields
.field public static final e:Ljava/lang/String;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Landroid/app/job/JobScheduler;

.field public final c:Ll2/j;

.field public final d:Lo2/a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "SystemJobScheduler"

    invoke-static {v0}, Lk2/k;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lo2/b;->e:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ll2/j;)V
    .registers 5

    const-string v0, "jobscheduler"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/job/JobScheduler;

    new-instance v1, Lo2/a;

    invoke-direct {v1, p1}, Lo2/a;-><init>(Landroid/content/Context;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo2/b;->a:Landroid/content/Context;

    iput-object p2, p0, Lo2/b;->c:Ll2/j;

    iput-object v0, p0, Lo2/b;->b:Landroid/app/job/JobScheduler;

    iput-object v1, p0, Lo2/b;->d:Lo2/a;

    return-void
.end method

.method public static b(Landroid/app/job/JobScheduler;I)V
    .registers 7

    :try_start_0
    invoke-virtual {p0, p1}, Landroid/app/job/JobScheduler;->cancel(I)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    return-void

    :catchall_4
    move-exception p0

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    const-string p1, "Exception while trying to cancel job (%d)"

    invoke-static {v1, p1, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-array v1, v2, [Ljava/lang/Throwable;

    aput-object p0, v1, v4

    sget-object p0, Lo2/b;->e:Ljava/lang/String;

    invoke-virtual {v0, p0, p1, v1}, Lk2/k;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    return-void
.end method

.method public static d(Landroid/content/Context;Landroid/app/job/JobScheduler;Ljava/lang/String;)Ljava/util/ArrayList;
    .registers 10

    invoke-static {p0, p1}, Lo2/b;->e(Landroid/content/Context;Landroid/app/job/JobScheduler;)Ljava/util/ArrayList;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_8

    return-object p1

    :cond_8
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :cond_13
    :goto_13
    if-ge v2, v1, :cond_44

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Landroid/app/job/JobInfo;

    const-string v4, "EXTRA_WORK_SPEC_ID"

    invoke-virtual {v3}, Landroid/app/job/JobInfo;->getExtras()Landroid/os/PersistableBundle;

    move-result-object v5

    if-eqz v5, :cond_31

    :try_start_25
    invoke-virtual {v5, v4}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_31

    invoke-virtual {v5, v4}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4
    :try_end_2f
    .catch Ljava/lang/NullPointerException; {:try_start_25 .. :try_end_2f} :catch_30

    goto :goto_32

    :catch_30
    nop

    :cond_31
    move-object v4, p1

    :goto_32
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_13

    invoke-virtual {v3}, Landroid/app/job/JobInfo;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_13

    :cond_44
    return-object v0
.end method

.method public static e(Landroid/content/Context;Landroid/app/job/JobScheduler;)Ljava/util/ArrayList;
    .registers 6

    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p1}, Landroid/app/job/JobScheduler;->getAllPendingJobs()Ljava/util/List;

    move-result-object p1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_6

    goto :goto_19

    :catchall_6
    move-exception p1

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Throwable;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    sget-object p1, Lo2/b;->e:Ljava/lang/String;

    const-string v3, "getAllPendingJobs() is not reliable on this device."

    invoke-virtual {v1, p1, v3, v2}, Lk2/k;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    move-object p1, v0

    :goto_19
    if-nez p1, :cond_1c

    return-object v0

    :cond_1c
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    new-instance v1, Landroid/content/ComponentName;

    const-class v2, Landroidx/work/impl/background/systemjob/SystemJobService;

    invoke-direct {v1, p0, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_30
    :goto_30
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_4a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/job/JobInfo;

    invoke-virtual {p1}, Landroid/app/job/JobInfo;->getService()Landroid/content/ComponentName;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_30

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_30

    :cond_4a
    return-object v0
.end method


# virtual methods
.method public final a(Ljava/lang/String;)V
    .registers 7

    iget-object v0, p0, Lo2/b;->a:Landroid/content/Context;

    iget-object v1, p0, Lo2/b;->b:Landroid/app/job/JobScheduler;

    invoke-static {v0, v1, p1}, Lo2/b;->d(Landroid/content/Context;Landroid/app/job/JobScheduler;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_32

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_32

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_15
    if-ge v3, v2, :cond_27

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-static {v1, v4}, Lo2/b;->b(Landroid/app/job/JobScheduler;I)V

    goto :goto_15

    :cond_27
    iget-object v0, p0, Lo2/b;->c:Ll2/j;

    iget-object v0, v0, Ll2/j;->c:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {v0}, Landroidx/work/impl/WorkDatabase;->k()Lt2/h;

    move-result-object v0

    invoke-virtual {v0, p1}, Lt2/h;->c(Ljava/lang/String;)V

    :cond_32
    return-void
.end method

.method public final c()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final varargs f([Lt2/p;)V
    .registers 13

    iget-object v0, p0, Lo2/b;->c:Ll2/j;

    iget-object v1, v0, Ll2/j;->c:Landroidx/work/impl/WorkDatabase;

    new-instance v2, Lu2/e;

    invoke-direct {v2, v1}, Lu2/e;-><init>(Landroidx/work/impl/WorkDatabase;)V

    array-length v3, p1

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_c
    if-ge v5, v3, :cond_f6

    aget-object v6, p1, v5

    invoke-virtual {v1}, Lv1/g;->c()V

    :try_start_13
    invoke-virtual {v1}, Landroidx/work/impl/WorkDatabase;->n()Lt2/q;

    move-result-object v7

    iget-object v8, v6, Lt2/p;->a:Ljava/lang/String;

    check-cast v7, Lt2/z;

    invoke-virtual {v7, v8}, Lt2/z;->h(Ljava/lang/String;)Lt2/p;

    move-result-object v7
    :try_end_1f
    .catchall {:try_start_13 .. :try_end_1f} :catchall_4c

    const-string v8, "Skipping scheduling "

    sget-object v9, Lo2/b;->e:Ljava/lang/String;

    if-nez v7, :cond_4f

    :try_start_25
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v7

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v6, Lt2/p;->a:Ljava/lang/String;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " because it\'s no longer in the DB"

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-array v8, v4, [Ljava/lang/Throwable;

    invoke-virtual {v7, v9, v6, v8}, Lk2/k;->f(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    invoke-virtual {v1}, Lv1/g;->h()V
    :try_end_47
    .catchall {:try_start_25 .. :try_end_47} :catchall_4c

    :goto_47
    invoke-virtual {v1}, Lv1/g;->f()V

    goto/16 :goto_ee

    :catchall_4c
    move-exception p1

    goto/16 :goto_f2

    :cond_4f
    :try_start_4f
    iget-object v7, v7, Lt2/p;->b:Lk2/p;

    sget-object v10, Lk2/p;->a:Lk2/p;

    if-eq v7, v10, :cond_78

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v7

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v6, Lt2/p;->a:Ljava/lang/String;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " because it is no longer enqueued"

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-array v8, v4, [Ljava/lang/Throwable;

    invoke-virtual {v7, v9, v6, v8}, Lk2/k;->f(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    invoke-virtual {v1}, Lv1/g;->h()V

    goto :goto_47

    :cond_78
    invoke-virtual {v1}, Landroidx/work/impl/WorkDatabase;->k()Lt2/h;

    move-result-object v7

    iget-object v8, v6, Lt2/p;->a:Ljava/lang/String;

    invoke-virtual {v7, v8}, Lt2/h;->a(Ljava/lang/String;)Lt2/e;

    move-result-object v7

    if-eqz v7, :cond_87

    iget v8, v7, Lt2/e;->b:I

    goto :goto_94

    :cond_87
    iget-object v8, v0, Ll2/j;->b:Landroidx/work/a;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v8, v0, Ll2/j;->b:Landroidx/work/a;

    iget v8, v8, Landroidx/work/a;->g:I

    invoke-virtual {v2, v8}, Lu2/e;->b(I)I

    move-result v8

    :goto_94
    if-nez v7, :cond_a6

    new-instance v7, Lt2/e;

    iget-object v9, v6, Lt2/p;->a:Ljava/lang/String;

    invoke-direct {v7, v9, v8}, Lt2/e;-><init>(Ljava/lang/String;I)V

    iget-object v9, v0, Ll2/j;->c:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {v9}, Landroidx/work/impl/WorkDatabase;->k()Lt2/h;

    move-result-object v9

    invoke-virtual {v9, v7}, Lt2/h;->b(Lt2/e;)V

    :cond_a6
    invoke-virtual {p0, v6, v8}, Lo2/b;->g(Lt2/p;I)V

    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v9, 0x17

    if-ne v7, v9, :cond_e9

    iget-object v7, p0, Lo2/b;->a:Landroid/content/Context;

    iget-object v9, p0, Lo2/b;->b:Landroid/app/job/JobScheduler;

    iget-object v10, v6, Lt2/p;->a:Ljava/lang/String;

    invoke-static {v7, v9, v10}, Lo2/b;->d(Landroid/content/Context;Landroid/app/job/JobScheduler;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v7

    if-eqz v7, :cond_e9

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v8

    if-ltz v8, :cond_c8

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_c8
    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_d9

    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    goto :goto_e6

    :cond_d9
    iget-object v7, v0, Ll2/j;->b:Landroidx/work/a;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v7, v0, Ll2/j;->b:Landroidx/work/a;

    iget v7, v7, Landroidx/work/a;->g:I

    invoke-virtual {v2, v7}, Lu2/e;->b(I)I

    move-result v7

    :goto_e6
    invoke-virtual {p0, v6, v7}, Lo2/b;->g(Lt2/p;I)V

    :cond_e9
    invoke-virtual {v1}, Lv1/g;->h()V
    :try_end_ec
    .catchall {:try_start_4f .. :try_end_ec} :catchall_4c

    goto/16 :goto_47

    :goto_ee
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_c

    :goto_f2
    invoke-virtual {v1}, Lv1/g;->f()V

    throw p1

    :cond_f6
    return-void
.end method

.method public final g(Lt2/p;I)V
    .registers 11

    iget-object v0, p0, Lo2/b;->b:Landroid/app/job/JobScheduler;

    const-string v1, "Unable to schedule work ID "

    iget-object v2, p0, Lo2/b;->d:Lo2/a;

    invoke-virtual {v2, p1, p2}, Lo2/a;->a(Lt2/p;I)Landroid/app/job/JobInfo;

    move-result-object v2

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v3

    sget-object v4, Lo2/b;->e:Ljava/lang/String;

    const/4 v5, 0x0

    new-array v6, v5, [Ljava/lang/Throwable;

    invoke-virtual {v3, v6}, Lk2/k;->a([Ljava/lang/Throwable;)V

    const/4 v3, 0x1

    :try_start_17
    invoke-virtual {v0, v2}, Landroid/app/job/JobScheduler;->schedule(Landroid/app/job/JobInfo;)I

    move-result v2

    if-nez v2, :cond_51

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v2

    iget-object v6, p1, Lt2/p;->a:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-array v6, v5, [Ljava/lang/Throwable;

    invoke-virtual {v2, v4, v1, v6}, Lk2/k;->f(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    iget-boolean v1, p1, Lt2/p;->q:Z

    if-eqz v1, :cond_51

    iget-object v1, p1, Lt2/p;->r:Lk2/o;

    sget-object v2, Lk2/o;->a:Lk2/o;

    if-ne v1, v2, :cond_51

    iput-boolean v5, p1, Lt2/p;->q:Z

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v1

    new-array v2, v5, [Ljava/lang/Throwable;

    invoke-virtual {v1, v2}, Lk2/k;->a([Ljava/lang/Throwable;)V

    invoke-virtual {p0, p1, p2}, Lo2/b;->g(Lt2/p;I)V
    :try_end_4c
    .catch Ljava/lang/IllegalStateException; {:try_start_17 .. :try_end_4c} :catch_4f
    .catchall {:try_start_17 .. :try_end_4c} :catchall_4d

    return-void

    :catchall_4d
    move-exception p2

    goto :goto_52

    :catch_4f
    move-exception p1

    goto :goto_6c

    :cond_51
    return-void

    :goto_52
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unable to schedule "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-array v1, v3, [Ljava/lang/Throwable;

    aput-object p2, v1, v5

    invoke-virtual {v0, v4, p1, v1}, Lk2/k;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    return-void

    :goto_6c
    iget-object p2, p0, Lo2/b;->a:Landroid/content/Context;

    invoke-static {p2, v0}, Lo2/b;->e(Landroid/content/Context;Landroid/app/job/JobScheduler;)Ljava/util/ArrayList;

    move-result-object p2

    if-eqz p2, :cond_79

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    goto :goto_7a

    :cond_79
    const/4 p2, 0x0

    :goto_7a
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iget-object v1, p0, Lo2/b;->c:Ll2/j;

    iget-object v2, v1, Ll2/j;->c:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {v2}, Landroidx/work/impl/WorkDatabase;->n()Lt2/q;

    move-result-object v2

    check-cast v2, Lt2/z;

    invoke-virtual {v2}, Lt2/z;->e()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v1, v1, Ll2/j;->b:Landroidx/work/a;

    iget v1, v1, Landroidx/work/a;->h:I

    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x17

    if-ne v6, v7, :cond_a4

    div-int/lit8 v1, v1, 0x2

    :cond_a4
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v6, 0x3

    new-array v6, v6, [Ljava/lang/Object;

    aput-object p2, v6, v5

    aput-object v2, v6, v3

    const/4 p2, 0x2

    aput-object v1, v6, p2

    const-string p2, "JobScheduler 100 job limit exceeded.  We count %d WorkManager jobs in JobScheduler; we have %d tracked jobs in our DB; our Configuration limit is %d."

    invoke-static {v0, p2, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    new-array v1, v5, [Ljava/lang/Throwable;

    invoke-virtual {v0, v4, p2, v1}, Lk2/k;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method
