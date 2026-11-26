###### Class n2.b (n2.b)
.class public final Ln2/b;
.super Ljava/lang/Object;

# interfaces
.implements Ll2/a;


# static fields
.field public static final d:Ljava/lang/String;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ljava/util/HashMap;

.field public final c:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "CommandHandler"

    invoke-static {v0}, Lk2/k;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ln2/b;->d:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln2/b;->a:Landroid/content/Context;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Ln2/b;->b:Ljava/util/HashMap;

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln2/b;->c:Ljava/lang/Object;

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;
    .registers 4

    new-instance v0, Landroid/content/Intent;

    const-class v1, Landroidx/work/impl/background/systemalarm/SystemAlarmService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p0, "ACTION_DELAY_MET"

    invoke-virtual {v0, p0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string p0, "KEY_WORKSPEC_ID"

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-object v0
.end method

.method public static b(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;
    .registers 4

    new-instance v0, Landroid/content/Intent;

    const-class v1, Landroidx/work/impl/background/systemalarm/SystemAlarmService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p0, "ACTION_SCHEDULE_WORK"

    invoke-virtual {v0, p0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string p0, "KEY_WORKSPEC_ID"

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-object v0
.end method


# virtual methods
.method public final c()Z
    .registers 3

    iget-object v0, p0, Ln2/b;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Ln2/b;->b:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->isEmpty()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    monitor-exit v0

    return v1

    :catchall_d
    move-exception v1

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw v1
.end method

.method public final d(Ljava/lang/String;Z)V
    .registers 5

    iget-object v0, p0, Ln2/b;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Ln2/b;->b:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ll2/a;

    if-eqz v1, :cond_13

    invoke-interface {v1, p1, p2}, Ll2/a;->d(Ljava/lang/String;Z)V

    goto :goto_13

    :catchall_11
    move-exception p1

    goto :goto_15

    :cond_13
    :goto_13
    monitor-exit v0

    return-void

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_11

    throw p1
.end method

.method public final e(ILandroid/content/Intent;Ln2/e;)V
    .registers 21

    move-object/from16 v1, p0

    move/from16 v0, p1

    move-object/from16 v2, p3

    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    const-string v4, "ACTION_CONSTRAINTS_CHANGED"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v4, :cond_104

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v3

    const-string v4, "Handling constraints changed %s"

    new-array v7, v5, [Ljava/lang/Object;

    aput-object p2, v7, v6

    invoke-static {v4, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    new-array v4, v6, [Ljava/lang/Throwable;

    invoke-virtual {v3, v4}, Lk2/k;->a([Ljava/lang/Throwable;)V

    new-instance v3, Ln2/c;

    iget-object v4, v1, Ln2/b;->a:Landroid/content/Context;

    invoke-direct {v3, v4, v0, v2}, Ln2/c;-><init>(Landroid/content/Context;ILn2/e;)V

    iget-object v0, v3, Ln2/c;->b:Lp2/d;

    iget-object v7, v2, Ln2/e;->e:Ll2/j;

    iget-object v7, v7, Ll2/j;->c:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {v7}, Landroidx/work/impl/WorkDatabase;->n()Lt2/q;

    move-result-object v7

    check-cast v7, Lt2/z;

    invoke-virtual {v7}, Lt2/z;->e()Ljava/util/ArrayList;

    move-result-object v7

    sget v8, Landroidx/work/impl/background/systemalarm/ConstraintProxy;->a:I

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    :cond_48
    if-ge v13, v8, :cond_6f

    invoke-virtual {v7, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    add-int/lit8 v13, v13, 0x1

    check-cast v14, Lt2/p;

    iget-object v14, v14, Lt2/p;->j:Lk2/c;

    iget-boolean v15, v14, Lk2/c;->d:Z

    or-int/2addr v9, v15

    iget-boolean v15, v14, Lk2/c;->b:Z

    or-int/2addr v10, v15

    iget-boolean v15, v14, Lk2/c;->e:Z

    or-int/2addr v11, v15

    iget-object v14, v14, Lk2/c;->a:Lk2/l;

    sget-object v15, Lk2/l;->a:Lk2/l;

    if-eq v14, v15, :cond_65

    const/4 v14, 0x1

    goto :goto_66

    :cond_65
    const/4 v14, 0x0

    :goto_66
    or-int/2addr v12, v14

    if-eqz v9, :cond_48

    if-eqz v10, :cond_48

    if-eqz v11, :cond_48

    if-eqz v12, :cond_48

    :cond_6f
    sget v5, Landroidx/work/impl/background/systemalarm/ConstraintProxyUpdateReceiver;->a:I

    new-instance v5, Landroid/content/Intent;

    const-string v8, "androidx.work.impl.background.systemalarm.UpdateProxies"

    invoke-direct {v5, v8}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    new-instance v8, Landroid/content/ComponentName;

    const-class v13, Landroidx/work/impl/background/systemalarm/ConstraintProxyUpdateReceiver;

    invoke-direct {v8, v4, v13}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v5, v8}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    const-string v8, "KEY_BATTERY_NOT_LOW_PROXY_ENABLED"

    invoke-virtual {v5, v8, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v8

    const-string v9, "KEY_BATTERY_CHARGING_PROXY_ENABLED"

    invoke-virtual {v8, v9, v10}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v8

    const-string v9, "KEY_STORAGE_NOT_LOW_PROXY_ENABLED"

    invoke-virtual {v8, v9, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v8

    const-string v9, "KEY_NETWORK_STATE_PROXY_ENABLED"

    invoke-virtual {v8, v9, v12}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    invoke-virtual {v4, v5}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    invoke-virtual {v0, v7}, Lp2/d;->c(Ljava/util/Collection;)V

    new-instance v5, Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v8

    invoke-direct {v5, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v10

    const/4 v11, 0x0

    :cond_b1
    :goto_b1
    if-ge v11, v10, :cond_d5

    invoke-virtual {v7, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    add-int/lit8 v11, v11, 0x1

    check-cast v12, Lt2/p;

    iget-object v13, v12, Lt2/p;->a:Ljava/lang/String;

    invoke-virtual {v12}, Lt2/p;->a()J

    move-result-wide v14

    cmp-long v16, v8, v14

    if-ltz v16, :cond_b1

    invoke-virtual {v12}, Lt2/p;->b()Z

    move-result v14

    if-eqz v14, :cond_d1

    invoke-virtual {v0, v13}, Lp2/d;->a(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_b1

    :cond_d1
    invoke-virtual {v5, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b1

    :cond_d5
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v8, 0x0

    :goto_da
    if-ge v8, v7, :cond_100

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v8, v8, 0x1

    check-cast v9, Lt2/p;

    iget-object v9, v9, Lt2/p;->a:Ljava/lang/String;

    invoke-static {v4, v9}, Ln2/b;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v9

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v10

    sget v11, Ln2/c;->c:I

    new-array v11, v6, [Ljava/lang/Throwable;

    invoke-virtual {v10, v11}, Lk2/k;->a([Ljava/lang/Throwable;)V

    new-instance v10, Ln2/e$b;

    iget v11, v3, Ln2/c;->a:I

    invoke-direct {v10, v11, v9, v2}, Ln2/e$b;-><init>(ILandroid/content/Intent;Ln2/e;)V

    invoke-virtual {v2, v10}, Ln2/e;->f(Ljava/lang/Runnable;)V

    goto :goto_da

    :cond_100
    invoke-virtual {v0}, Lp2/d;->d()V

    return-void

    :cond_104
    const-string v4, "ACTION_RESCHEDULE"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v7, 0x2

    if-eqz v4, :cond_12b

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v3

    const-string v4, "Handling reschedule %s, %s"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v7, v7, [Ljava/lang/Object;

    aput-object p2, v7, v6

    aput-object v0, v7, v5

    invoke-static {v4, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    new-array v0, v6, [Ljava/lang/Throwable;

    invoke-virtual {v3, v0}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object v0, v2, Ln2/e;->e:Ll2/j;

    invoke-virtual {v0}, Ll2/j;->f()V

    return-void

    :cond_12b
    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v4

    const-string v8, "KEY_WORKSPEC_ID"

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v8

    if-eqz v4, :cond_2db

    invoke-virtual {v4}, Landroid/os/BaseBundle;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_13f

    goto/16 :goto_2db

    :cond_13f
    aget-object v8, v8, v6

    invoke-virtual {v4, v8}, Landroid/os/BaseBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_149

    goto/16 :goto_2db

    :cond_149
    const-string v4, "ACTION_SCHEDULE_WORK"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_205

    iget-object v3, v1, Ln2/b;->a:Landroid/content/Context;

    const-string v4, "Skipping scheduling "

    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v5

    const-string v7, "KEY_WORKSPEC_ID"

    invoke-virtual {v5, v7}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v7

    sget-object v8, Ln2/b;->d:Ljava/lang/String;

    new-array v9, v6, [Ljava/lang/Throwable;

    invoke-virtual {v7, v9}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object v7, v2, Ln2/e;->e:Ll2/j;

    iget-object v9, v7, Ll2/j;->c:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {v9}, Lv1/g;->c()V

    :try_start_171
    invoke-virtual {v9}, Landroidx/work/impl/WorkDatabase;->n()Lt2/q;

    move-result-object v10

    check-cast v10, Lt2/z;

    invoke-virtual {v10, v5}, Lt2/z;->h(Ljava/lang/String;)Lt2/p;

    move-result-object v10

    if-nez v10, :cond_19d

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " because it\'s no longer in the DB"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-array v3, v6, [Ljava/lang/Throwable;

    invoke-virtual {v0, v8, v2, v3}, Lk2/k;->f(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V
    :try_end_197
    .catchall {:try_start_171 .. :try_end_197} :catchall_19b

    invoke-virtual {v9}, Lv1/g;->f()V

    return-void

    :catchall_19b
    move-exception v0

    goto :goto_201

    :cond_19d
    :try_start_19d
    iget-object v11, v10, Lt2/p;->b:Lk2/p;

    invoke-virtual {v11}, Lk2/p;->k()Z

    move-result v11

    if-eqz v11, :cond_1c3

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "because it is finished."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-array v3, v6, [Ljava/lang/Throwable;

    invoke-virtual {v0, v8, v2, v3}, Lk2/k;->f(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V
    :try_end_1bf
    .catchall {:try_start_19d .. :try_end_1bf} :catchall_19b

    invoke-virtual {v9}, Lv1/g;->f()V

    return-void

    :cond_1c3
    :try_start_1c3
    invoke-virtual {v10}, Lt2/p;->a()J

    move-result-wide v11

    invoke-virtual {v10}, Lt2/p;->b()Z

    move-result v4

    if-nez v4, :cond_1da

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    new-array v2, v6, [Ljava/lang/Throwable;

    invoke-virtual {v0, v2}, Lk2/k;->a([Ljava/lang/Throwable;)V

    invoke-static {v3, v7, v5, v11, v12}, Ln2/a;->b(Landroid/content/Context;Ll2/j;Ljava/lang/String;J)V

    goto :goto_1fa

    :cond_1da
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v4

    new-array v6, v6, [Ljava/lang/Throwable;

    invoke-virtual {v4, v6}, Lk2/k;->a([Ljava/lang/Throwable;)V

    invoke-static {v3, v7, v5, v11, v12}, Ln2/a;->b(Landroid/content/Context;Ll2/j;Ljava/lang/String;J)V

    new-instance v4, Landroid/content/Intent;

    const-class v5, Landroidx/work/impl/background/systemalarm/SystemAlarmService;

    invoke-direct {v4, v3, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "ACTION_CONSTRAINTS_CHANGED"

    invoke-virtual {v4, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    new-instance v3, Ln2/e$b;

    invoke-direct {v3, v0, v4, v2}, Ln2/e$b;-><init>(ILandroid/content/Intent;Ln2/e;)V

    invoke-virtual {v2, v3}, Ln2/e;->f(Ljava/lang/Runnable;)V

    :goto_1fa
    invoke-virtual {v9}, Lv1/g;->h()V
    :try_end_1fd
    .catchall {:try_start_1c3 .. :try_end_1fd} :catchall_19b

    invoke-virtual {v9}, Lv1/g;->f()V

    return-void

    :goto_201
    invoke-virtual {v9}, Lv1/g;->f()V

    throw v0

    :cond_205
    const-string v4, "ACTION_DELAY_MET"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_24a

    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v3

    iget-object v4, v1, Ln2/b;->c:Ljava/lang/Object;

    monitor-enter v4

    :try_start_214
    const-string v5, "KEY_WORKSPEC_ID"

    invoke-virtual {v3, v5}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v5

    new-array v7, v6, [Ljava/lang/Throwable;

    invoke-virtual {v5, v7}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object v5, v1, Ln2/b;->b:Ljava/util/HashMap;

    invoke-virtual {v5, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_23d

    new-instance v5, Ln2/d;

    iget-object v6, v1, Ln2/b;->a:Landroid/content/Context;

    invoke-direct {v5, v6, v0, v3, v2}, Ln2/d;-><init>(Landroid/content/Context;ILjava/lang/String;Ln2/e;)V

    iget-object v0, v1, Ln2/b;->b:Ljava/util/HashMap;

    invoke-virtual {v0, v3, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v5}, Ln2/d;->f()V

    goto :goto_246

    :catchall_23b
    move-exception v0

    goto :goto_248

    :cond_23d
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    new-array v2, v6, [Ljava/lang/Throwable;

    invoke-virtual {v0, v2}, Lk2/k;->a([Ljava/lang/Throwable;)V

    :goto_246
    monitor-exit v4

    return-void

    :goto_248
    monitor-exit v4
    :try_end_249
    .catchall {:try_start_214 .. :try_end_249} :catchall_23b

    throw v0

    :cond_24a
    const-string v4, "ACTION_STOP_WORK"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_291

    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    const-string v3, "KEY_WORKSPEC_ID"

    invoke-virtual {v0, v3}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v3

    new-array v4, v6, [Ljava/lang/Throwable;

    invoke-virtual {v3, v4}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object v3, v2, Ln2/e;->e:Ll2/j;

    invoke-virtual {v3, v0}, Ll2/j;->h(Ljava/lang/String;)V

    iget-object v3, v1, Ln2/b;->a:Landroid/content/Context;

    iget-object v4, v2, Ln2/e;->e:Ll2/j;

    sget v5, Ln2/a;->a:I

    iget-object v4, v4, Ll2/j;->c:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {v4}, Landroidx/work/impl/WorkDatabase;->k()Lt2/h;

    move-result-object v4

    invoke-virtual {v4, v0}, Lt2/h;->a(Ljava/lang/String;)Lt2/e;

    move-result-object v5

    if-eqz v5, :cond_28d

    iget v5, v5, Lt2/e;->b:I

    invoke-static {v3, v5, v0}, Ln2/a;->a(Landroid/content/Context;ILjava/lang/String;)V

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v3

    new-array v5, v6, [Ljava/lang/Throwable;

    invoke-virtual {v3, v5}, Lk2/k;->a([Ljava/lang/Throwable;)V

    invoke-virtual {v4, v0}, Lt2/h;->c(Ljava/lang/String;)V

    :cond_28d
    invoke-virtual {v2, v0, v6}, Ln2/e;->d(Ljava/lang/String;Z)V

    return-void

    :cond_291
    const-string v2, "ACTION_EXECUTION_COMPLETED"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2c5

    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "KEY_WORKSPEC_ID"

    invoke-virtual {v2, v3}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "KEY_NEEDS_RESCHEDULE"

    invoke-virtual {v2, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v4

    const-string v8, "Handling onExecutionCompleted %s, %s"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v7, v7, [Ljava/lang/Object;

    aput-object p2, v7, v6

    aput-object v0, v7, v5

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    new-array v0, v6, [Ljava/lang/Throwable;

    invoke-virtual {v4, v0}, Lk2/k;->a([Ljava/lang/Throwable;)V

    invoke-virtual {v1, v3, v2}, Ln2/b;->d(Ljava/lang/String;Z)V

    return-void

    :cond_2c5
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    sget-object v2, Ln2/b;->d:Ljava/lang/String;

    const-string v3, "Ignoring intent %s"

    new-array v4, v5, [Ljava/lang/Object;

    aput-object p2, v4, v6

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-array v4, v6, [Ljava/lang/Throwable;

    invoke-virtual {v0, v2, v3, v4}, Lk2/k;->f(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    return-void

    :cond_2db
    :goto_2db
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    sget-object v2, Ln2/b;->d:Ljava/lang/String;

    const-string v4, "Invalid request for "

    const-string v5, ", requires KEY_WORKSPEC_ID."

    invoke-static {v4, v3, v5}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-array v4, v6, [Ljava/lang/Throwable;

    invoke-virtual {v0, v2, v3, v4}, Lk2/k;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    return-void
.end method
