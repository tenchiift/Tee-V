###### Class androidx.work.impl.utils.ForceStopRunnable (androidx.work.impl.utils.ForceStopRunnable)
.class public final Landroidx/work/impl/utils/ForceStopRunnable;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field public static final d:Ljava/lang/String;

.field public static final e:J


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ll2/j;

.field public c:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const-string v0, "ForceStopRunnable"

    invoke-static {v0}, Lk2/k;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroidx/work/impl/utils/ForceStopRunnable;->d:Ljava/lang/String;

    sget-object v0, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0xe42

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Landroidx/work/impl/utils/ForceStopRunnable;->e:J

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ll2/j;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Landroidx/work/impl/utils/ForceStopRunnable;->a:Landroid/content/Context;

    iput-object p2, p0, Landroidx/work/impl/utils/ForceStopRunnable;->b:Ll2/j;

    const/4 p1, 0x0

    iput p1, p0, Landroidx/work/impl/utils/ForceStopRunnable;->c:I

    return-void
.end method

.method public static b(Landroid/content/Context;)V
    .registers 6
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ClassVerificationFailure"
        }
    .end annotation

    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    invoke-static {}, Lp0/a;->a()Z

    move-result v1

    if-eqz v1, :cond_11

    const/high16 v1, 0xa000000

    goto :goto_13

    :cond_11
    const/high16 v1, 0x8000000

    :goto_13
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    new-instance v3, Landroid/content/ComponentName;

    const-class v4, Landroidx/work/impl/utils/ForceStopRunnable$BroadcastReceiver;

    invoke-direct {v3, p0, v4}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    const-string v3, "ACTION_FORCE_STOP_RESCHEDULE"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v3, -0x1

    invoke-static {p0, v3, v2, v1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v3, Landroidx/work/impl/utils/ForceStopRunnable;->e:J

    add-long/2addr v1, v3

    if-eqz v0, :cond_39

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v2, p0}, Landroid/app/AlarmManager;->setExact(IJLandroid/app/PendingIntent;)V

    :cond_39
    return-void
.end method


# virtual methods
.method public final a()V
    .registers 18

    move-object/from16 v1, p0

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    iget-object v4, v1, Landroidx/work/impl/utils/ForceStopRunnable;->a:Landroid/content/Context;

    const-wide/16 v5, -0x1

    iget-object v7, v1, Landroidx/work/impl/utils/ForceStopRunnable;->b:Ll2/j;

    const/4 v9, 0x0

    if-lt v0, v2, :cond_f8

    sget-object v0, Lo2/b;->e:Ljava/lang/String;

    const-string v0, "jobscheduler"

    invoke-virtual {v4, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/job/JobScheduler;

    invoke-static {v4, v0}, Lo2/b;->e(Landroid/content/Context;Landroid/app/job/JobScheduler;)Ljava/util/ArrayList;

    move-result-object v2

    iget-object v10, v7, Ll2/j;->c:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {v10}, Landroidx/work/impl/WorkDatabase;->k()Lt2/h;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v11, "SELECT DISTINCT work_spec_id FROM SystemIdInfo"

    invoke-static {v9, v11}, Lv1/i;->d(ILjava/lang/String;)Lv1/i;

    move-result-object v11

    iget-object v10, v10, Lt2/h;->a:Landroidx/work/impl/WorkDatabase_Impl;

    invoke-virtual {v10}, Lv1/g;->b()V

    invoke-virtual {v10, v11}, Lv1/g;->g(Lz1/c;)Landroid/database/Cursor;

    move-result-object v10

    :try_start_35
    new-instance v12, Ljava/util/ArrayList;

    invoke-interface {v10}, Landroid/database/Cursor;->getCount()I

    move-result v13

    invoke-direct {v12, v13}, Ljava/util/ArrayList;-><init>(I)V

    :goto_3e
    invoke-interface {v10}, Landroid/database/Cursor;->moveToNext()Z

    move-result v13

    if-eqz v13, :cond_4f

    invoke-interface {v10, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_4b
    .catchall {:try_start_35 .. :try_end_4b} :catchall_4c

    goto :goto_3e

    :catchall_4c
    move-exception v0

    goto/16 :goto_f1

    :cond_4f
    invoke-interface {v10}, Landroid/database/Cursor;->close()V

    invoke-virtual {v11}, Lv1/i;->l()V

    if-eqz v2, :cond_5c

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v10

    goto :goto_5d

    :cond_5c
    const/4 v10, 0x0

    :goto_5d
    new-instance v11, Ljava/util/HashSet;

    invoke-direct {v11, v10}, Ljava/util/HashSet;-><init>(I)V

    if-eqz v2, :cond_a0

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_a0

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v10

    const/4 v13, 0x0

    :goto_6f
    if-ge v13, v10, :cond_a0

    invoke-virtual {v2, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    add-int/lit8 v13, v13, 0x1

    check-cast v14, Landroid/app/job/JobInfo;

    const-string v15, "EXTRA_WORK_SPEC_ID"

    invoke-virtual {v14}, Landroid/app/job/JobInfo;->getExtras()Landroid/os/PersistableBundle;

    move-result-object v8

    if-eqz v8, :cond_8d

    :try_start_81
    invoke-virtual {v8, v15}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_8d

    invoke-virtual {v8, v15}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8
    :try_end_8b
    .catch Ljava/lang/NullPointerException; {:try_start_81 .. :try_end_8b} :catch_8c

    goto :goto_8e

    :catch_8c
    nop

    :cond_8d
    const/4 v8, 0x0

    :goto_8e
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v15

    if-nez v15, :cond_98

    invoke-virtual {v11, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_6f

    :cond_98
    invoke-virtual {v14}, Landroid/app/job/JobInfo;->getId()I

    move-result v8

    invoke-static {v0, v8}, Lo2/b;->b(Landroid/app/job/JobScheduler;I)V

    goto :goto_6f

    :cond_a0
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x0

    :cond_a5
    if-ge v2, v0, :cond_c2

    invoke-virtual {v12, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v2, v2, 0x1

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v11, v8}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_a5

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    sget-object v2, Lo2/b;->e:Ljava/lang/String;

    new-array v2, v9, [Ljava/lang/Throwable;

    invoke-virtual {v0, v2}, Lk2/k;->a([Ljava/lang/Throwable;)V

    const/4 v0, 0x1

    goto :goto_c3

    :cond_c2
    const/4 v0, 0x0

    :goto_c3
    if-eqz v0, :cond_f9

    iget-object v2, v7, Ll2/j;->c:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {v2}, Lv1/g;->c()V

    :try_start_ca
    invoke-virtual {v2}, Landroidx/work/impl/WorkDatabase;->n()Lt2/q;

    move-result-object v8

    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v10

    const/4 v11, 0x0

    :goto_d3
    if-ge v11, v10, :cond_e6

    invoke-virtual {v12, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    add-int/lit8 v11, v11, 0x1

    check-cast v13, Ljava/lang/String;

    move-object v14, v8

    check-cast v14, Lt2/z;

    invoke-virtual {v14, v5, v6, v13}, Lt2/z;->k(JLjava/lang/String;)I

    goto :goto_d3

    :catchall_e4
    move-exception v0

    goto :goto_ed

    :cond_e6
    invoke-virtual {v2}, Lv1/g;->h()V
    :try_end_e9
    .catchall {:try_start_ca .. :try_end_e9} :catchall_e4

    invoke-virtual {v2}, Lv1/g;->f()V

    goto :goto_f9

    :goto_ed
    invoke-virtual {v2}, Lv1/g;->f()V

    throw v0

    :goto_f1
    invoke-interface {v10}, Landroid/database/Cursor;->close()V

    invoke-virtual {v11}, Lv1/i;->l()V

    throw v0

    :cond_f8
    const/4 v0, 0x0

    :cond_f9
    :goto_f9
    iget-object v2, v7, Ll2/j;->c:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {v2}, Landroidx/work/impl/WorkDatabase;->n()Lt2/q;

    move-result-object v8

    invoke-virtual {v2}, Landroidx/work/impl/WorkDatabase;->m()Lt2/o;

    move-result-object v10

    invoke-virtual {v2}, Lv1/g;->c()V

    :try_start_106
    check-cast v8, Lt2/z;

    invoke-virtual {v8}, Lt2/z;->d()Ljava/util/ArrayList;

    move-result-object v11

    invoke-virtual {v11}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_136

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v13

    const/4 v14, 0x0

    :goto_117
    if-ge v14, v13, :cond_136

    invoke-virtual {v11, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    add-int/lit8 v14, v14, 0x1

    check-cast v15, Lt2/p;

    sget-object v3, Lk2/p;->a:Lk2/p;

    iget-object v9, v15, Lt2/p;->a:Ljava/lang/String;

    filled-new-array {v9}, [Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v3, v9}, Lt2/z;->o(Lk2/p;[Ljava/lang/String;)I

    iget-object v3, v15, Lt2/p;->a:Ljava/lang/String;

    invoke-virtual {v8, v5, v6, v3}, Lt2/z;->k(JLjava/lang/String;)I

    const/4 v9, 0x0

    goto :goto_117

    :catchall_133
    move-exception v0

    goto/16 :goto_243

    :cond_136
    iget-object v3, v10, Lt2/o;->a:Landroidx/work/impl/WorkDatabase_Impl;

    invoke-virtual {v3}, Lv1/g;->b()V

    iget-object v5, v10, Lt2/o;->d:Lt2/n;

    invoke-virtual {v5}, Lv1/k;->a()La2/e;

    move-result-object v6

    invoke-virtual {v3}, Lv1/g;->c()V
    :try_end_144
    .catchall {:try_start_106 .. :try_end_144} :catchall_133

    :try_start_144
    invoke-virtual {v6}, La2/e;->i()V

    invoke-virtual {v3}, Lv1/g;->h()V
    :try_end_14a
    .catchall {:try_start_144 .. :try_end_14a} :catchall_23b

    :try_start_14a
    invoke-virtual {v3}, Lv1/g;->f()V

    invoke-virtual {v5, v6}, Lv1/k;->c(La2/e;)V

    invoke-virtual {v2}, Lv1/g;->h()V
    :try_end_153
    .catchall {:try_start_14a .. :try_end_153} :catchall_133

    invoke-virtual {v2}, Lv1/g;->f()V

    if-eqz v12, :cond_15d

    if-eqz v0, :cond_15b

    goto :goto_15d

    :cond_15b
    const/4 v0, 0x0

    goto :goto_15e

    :cond_15d
    :goto_15d
    const/4 v0, 0x1

    :goto_15e
    iget-object v2, v7, Ll2/j;->g:Lu2/g;

    iget-object v2, v2, Lu2/g;->a:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {v2}, Landroidx/work/impl/WorkDatabase;->j()Lc4/a0;

    move-result-object v2

    const-string v3, "reschedule_needed"

    invoke-virtual {v2, v3}, Lc4/a0;->a(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v2

    if-eqz v2, :cond_19b

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    const-wide/16 v8, 0x1

    cmp-long v2, v5, v8

    if-nez v2, :cond_19b

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Throwable;

    invoke-virtual {v0, v2}, Lk2/k;->a([Ljava/lang/Throwable;)V

    invoke-virtual {v7}, Ll2/j;->f()V

    iget-object v0, v7, Ll2/j;->g:Lu2/g;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lt2/c;

    const-wide/16 v4, 0x0

    invoke-direct {v2, v3, v4, v5}, Lt2/c;-><init>(Ljava/lang/String;J)V

    iget-object v0, v0, Lu2/g;->a:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {v0}, Landroidx/work/impl/WorkDatabase;->j()Lc4/a0;

    move-result-object v0

    invoke-virtual {v0, v2}, Lc4/a0;->b(Lt2/c;)V

    return-void

    :cond_19b
    :try_start_19b
    invoke-static {}, Lp0/a;->a()Z

    move-result v2

    if-eqz v2, :cond_1a4

    const/high16 v2, 0x22000000

    goto :goto_1a6

    :cond_1a4
    const/high16 v2, 0x20000000

    :goto_1a6
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3}, Landroid/content/Intent;-><init>()V

    new-instance v5, Landroid/content/ComponentName;

    const-class v6, Landroidx/work/impl/utils/ForceStopRunnable$BroadcastReceiver;

    invoke-direct {v5, v4, v6}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v3, v5}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    const-string v5, "ACTION_FORCE_STOP_RESCHEDULE"

    invoke-virtual {v3, v5}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v5, -0x1

    invoke-static {v4, v5, v3, v2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1e

    if-lt v3, v5, :cond_201

    if-eqz v2, :cond_1cf

    invoke-virtual {v2}, Landroid/app/PendingIntent;->cancel()V

    goto :goto_1cf

    :catch_1cb
    move-exception v0

    goto :goto_21d

    :catch_1cd
    move-exception v0

    goto :goto_21d

    :cond_1cf
    :goto_1cf
    const-string v2, "activity"

    invoke-virtual {v4, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4, v4}, Landroid/app/ActivityManager;->getHistoricalProcessExitReasons(Ljava/lang/String;II)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_207

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_207

    const/4 v3, 0x0

    :goto_1e6
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_207

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lcom/applovin/impl/mediation/ads/d;->b(Ljava/lang/Object;)Landroid/app/ApplicationExitInfo;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/ApplicationExitInfo;->getReason()I

    move-result v4

    const/16 v5, 0xa

    if-ne v4, v5, :cond_1fe

    :goto_1fc
    const/4 v4, 0x0

    goto :goto_22e

    :cond_1fe
    add-int/lit8 v3, v3, 0x1

    goto :goto_1e6

    :cond_201
    if-nez v2, :cond_207

    invoke-static {v4}, Landroidx/work/impl/utils/ForceStopRunnable;->b(Landroid/content/Context;)V
    :try_end_206
    .catch Ljava/lang/SecurityException; {:try_start_19b .. :try_end_206} :catch_1cd
    .catch Ljava/lang/IllegalArgumentException; {:try_start_19b .. :try_end_206} :catch_1cb

    goto :goto_1fc

    :cond_207
    if-eqz v0, :cond_21c

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Throwable;

    invoke-virtual {v0, v2}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object v0, v7, Ll2/j;->b:Landroidx/work/a;

    iget-object v2, v7, Ll2/j;->c:Landroidx/work/impl/WorkDatabase;

    iget-object v3, v7, Ll2/j;->e:Ljava/util/List;

    invoke-static {v0, v2, v3}, Ll2/e;->a(Landroidx/work/a;Landroidx/work/impl/WorkDatabase;Ljava/util/List;)V

    :cond_21c
    return-void

    :goto_21d
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Throwable;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    sget-object v0, Landroidx/work/impl/utils/ForceStopRunnable;->d:Ljava/lang/String;

    const-string v5, "Ignoring exception"

    invoke-virtual {v2, v0, v5, v3}, Lk2/k;->f(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    :goto_22e
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    new-array v2, v4, [Ljava/lang/Throwable;

    invoke-virtual {v0, v2}, Lk2/k;->a([Ljava/lang/Throwable;)V

    invoke-virtual {v7}, Ll2/j;->f()V

    return-void

    :catchall_23b
    move-exception v0

    :try_start_23c
    invoke-virtual {v3}, Lv1/g;->f()V

    invoke-virtual {v5, v6}, Lv1/k;->c(La2/e;)V

    throw v0
    :try_end_243
    .catchall {:try_start_23c .. :try_end_243} :catchall_133

    :goto_243
    invoke-virtual {v2}, Lv1/g;->f()V

    throw v0
.end method

.method public final run()V
    .registers 10

    sget-object v0, Landroidx/work/impl/utils/ForceStopRunnable;->d:Ljava/lang/String;

    iget-object v1, p0, Landroidx/work/impl/utils/ForceStopRunnable;->b:Ll2/j;

    :try_start_4
    iget-object v2, v1, Ll2/j;->b:Landroidx/work/a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v3, 0x0

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3
    :try_end_e
    .catchall {:try_start_4 .. :try_end_e} :catchall_45

    iget-object v4, p0, Landroidx/work/impl/utils/ForceStopRunnable;->a:Landroid/content/Context;

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v3, :cond_1f

    :try_start_14
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v2

    new-array v3, v6, [Ljava/lang/Throwable;

    invoke-virtual {v2, v3}, Lk2/k;->a([Ljava/lang/Throwable;)V

    const/4 v2, 0x1

    goto :goto_2c

    :cond_1f
    invoke-static {v4, v2}, Lu2/h;->a(Landroid/content/Context;Landroidx/work/a;)Z

    move-result v2

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v3

    new-array v7, v6, [Ljava/lang/Throwable;

    invoke-virtual {v3, v7}, Lk2/k;->a([Ljava/lang/Throwable;)V
    :try_end_2c
    .catchall {:try_start_14 .. :try_end_2c} :catchall_45

    :goto_2c
    if-nez v2, :cond_32

    invoke-virtual {v1}, Ll2/j;->e()V

    return-void

    :catch_32
    :cond_32
    :goto_32
    :try_start_32
    invoke-static {v4}, Ll2/i;->a(Landroid/content/Context;)V

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v2

    new-array v3, v6, [Ljava/lang/Throwable;

    invoke-virtual {v2, v3}, Lk2/k;->a([Ljava/lang/Throwable;)V
    :try_end_3e
    .catchall {:try_start_32 .. :try_end_3e} :catchall_45

    :try_start_3e
    invoke-virtual {p0}, Landroidx/work/impl/utils/ForceStopRunnable;->a()V
    :try_end_41
    .catch Landroid/database/sqlite/SQLiteCantOpenDatabaseException; {:try_start_3e .. :try_end_41} :catch_51
    .catch Landroid/database/sqlite/SQLiteDatabaseCorruptException; {:try_start_3e .. :try_end_41} :catch_4f
    .catch Landroid/database/sqlite/SQLiteDatabaseLockedException; {:try_start_3e .. :try_end_41} :catch_4d
    .catch Landroid/database/sqlite/SQLiteTableLockedException; {:try_start_3e .. :try_end_41} :catch_4b
    .catch Landroid/database/sqlite/SQLiteConstraintException; {:try_start_3e .. :try_end_41} :catch_49
    .catch Landroid/database/sqlite/SQLiteAccessPermException; {:try_start_3e .. :try_end_41} :catch_47
    .catchall {:try_start_3e .. :try_end_41} :catchall_45

    invoke-virtual {v1}, Ll2/j;->e()V

    return-void

    :catchall_45
    move-exception v0

    goto :goto_88

    :catch_47
    move-exception v2

    goto :goto_52

    :catch_49
    move-exception v2

    goto :goto_52

    :catch_4b
    move-exception v2

    goto :goto_52

    :catch_4d
    move-exception v2

    goto :goto_52

    :catch_4f
    move-exception v2

    goto :goto_52

    :catch_51
    move-exception v2

    :goto_52
    :try_start_52
    iget v3, p0, Landroidx/work/impl/utils/ForceStopRunnable;->c:I

    add-int/2addr v3, v5

    iput v3, p0, Landroidx/work/impl/utils/ForceStopRunnable;->c:I

    const/4 v7, 0x3

    if-ge v3, v7, :cond_70

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v3

    new-array v7, v5, [Ljava/lang/Throwable;

    aput-object v2, v7, v6

    invoke-virtual {v3, v7}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget v2, p0, Landroidx/work/impl/utils/ForceStopRunnable;->c:I
    :try_end_67
    .catchall {:try_start_52 .. :try_end_67} :catchall_45

    int-to-long v2, v2

    const-wide/16 v7, 0x12c

    mul-long v2, v2, v7

    :try_start_6c
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_6f
    .catch Ljava/lang/InterruptedException; {:try_start_6c .. :try_end_6f} :catch_32
    .catchall {:try_start_6c .. :try_end_6f} :catchall_45

    goto :goto_32

    :cond_70
    :try_start_70
    const-string v3, "The file system on the device is in a bad state. WorkManager cannot access the app\'s internal data store."

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v4

    new-array v5, v5, [Ljava/lang/Throwable;

    aput-object v2, v5, v6

    invoke-virtual {v4, v0, v3, v5}, Lk2/k;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v3, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v2, v1, Ll2/j;->b:Landroidx/work/a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    throw v0
    :try_end_88
    .catchall {:try_start_70 .. :try_end_88} :catchall_45

    :goto_88
    invoke-virtual {v1}, Ll2/j;->e()V

    throw v0
.end method

###### Class androidx.work.impl.utils.ForceStopRunnable.BroadcastReceiver (androidx.work.impl.utils.ForceStopRunnable$BroadcastReceiver)
.class public Landroidx/work/impl/utils/ForceStopRunnable$BroadcastReceiver;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BroadcastReceiver"
.end annotation


# static fields
.field public static final a:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "ForceStopRunnable$Rcvr"

    invoke-static {v0}, Lk2/k;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroidx/work/impl/utils/ForceStopRunnable$BroadcastReceiver;->a:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    if-eqz p2, :cond_23

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    const-string v0, "ACTION_FORCE_STOP_RESCHEDULE"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_23

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object p2

    check-cast p2, Lk2/k$a;

    iget p2, p2, Lk2/k$a;->b:I

    const/4 v0, 0x2

    if-gt p2, v0, :cond_20

    sget-object p2, Landroidx/work/impl/utils/ForceStopRunnable$BroadcastReceiver;->a:Ljava/lang/String;

    const-string v0, "Rescheduling alarm that keeps track of force-stops."

    invoke-static {p2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_20
    invoke-static {p1}, Landroidx/work/impl/utils/ForceStopRunnable;->b(Landroid/content/Context;)V

    :cond_23
    return-void
.end method
