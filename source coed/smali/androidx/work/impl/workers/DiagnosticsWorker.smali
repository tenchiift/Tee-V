###### Class androidx.work.impl.workers.DiagnosticsWorker (androidx.work.impl.workers.DiagnosticsWorker)
.class public Landroidx/work/impl/workers/DiagnosticsWorker;
.super Landroidx/work/Worker;


# static fields
.field public static final b:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "DiagnosticsWrkr"

    invoke-static {v0}, Lk2/k;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroidx/work/impl/workers/DiagnosticsWorker;->b:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroidx/work/WorkerParameters;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroidx/work/Worker;-><init>(Landroid/content/Context;Landroidx/work/WorkerParameters;)V

    return-void
.end method

.method public static c(Lk7/u0;Lo7/k;Lt2/h;Ljava/util/ArrayList;)Ljava/lang/String;
    .registers 16

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v1, v2, :cond_e

    const-string v1, "Job Id"

    goto :goto_10

    :cond_e
    const-string v1, "Alarm Id"

    :goto_10
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\n Id \t Class Name\t "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\t State\t Unique Name\t Tags\t"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_2c
    if-ge v3, v1, :cond_c2

    invoke-virtual {p3, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lt2/p;

    iget-object v5, v4, Lt2/p;->a:Ljava/lang/String;

    invoke-virtual {p2, v5}, Lt2/h;->a(Ljava/lang/String;)Lt2/e;

    move-result-object v5

    if-eqz v5, :cond_45

    iget v5, v5, Lt2/e;->b:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    goto :goto_46

    :cond_45
    const/4 v5, 0x0

    :goto_46
    iget-object v6, v4, Lt2/p;->a:Ljava/lang/String;

    iget-object v7, p0, Lk7/u0;->a:Ljava/lang/Object;

    check-cast v7, Landroidx/work/impl/WorkDatabase_Impl;

    const-string v8, "SELECT name FROM workname WHERE work_spec_id=?"

    const/4 v9, 0x1

    invoke-static {v9, v8}, Lv1/i;->d(ILjava/lang/String;)Lv1/i;

    move-result-object v8

    if-nez v6, :cond_59

    invoke-virtual {v8, v9}, Lv1/i;->i(I)V

    goto :goto_5c

    :cond_59
    invoke-virtual {v8, v9, v6}, Lv1/i;->k(ILjava/lang/String;)V

    :goto_5c
    invoke-virtual {v7}, Lv1/g;->b()V

    invoke-virtual {v7, v8}, Lv1/g;->g(Lz1/c;)Landroid/database/Cursor;

    move-result-object v6

    :try_start_63
    new-instance v7, Ljava/util/ArrayList;

    invoke-interface {v6}, Landroid/database/Cursor;->getCount()I

    move-result v9

    invoke-direct {v7, v9}, Ljava/util/ArrayList;-><init>(I)V

    :goto_6c
    invoke-interface {v6}, Landroid/database/Cursor;->moveToNext()Z

    move-result v9

    if-eqz v9, :cond_7c

    invoke-interface {v6, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_79
    .catchall {:try_start_63 .. :try_end_79} :catchall_7a

    goto :goto_6c

    :catchall_7a
    move-exception p0

    goto :goto_bb

    :cond_7c
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    invoke-virtual {v8}, Lv1/i;->l()V

    iget-object v6, v4, Lt2/p;->a:Ljava/lang/String;

    invoke-virtual {p1, v6}, Lo7/k;->c(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v6

    const-string v8, ","

    invoke-static {v8, v7}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v6}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v6

    iget-object v8, v4, Lt2/p;->a:Ljava/lang/String;

    iget-object v9, v4, Lt2/p;->c:Ljava/lang/String;

    iget-object v4, v4, Lt2/p;->b:Lk2/p;

    invoke-virtual {v4}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v4

    const-string v10, "\n"

    const-string v11, "\t "

    invoke-static {v10, v8, v11, v9, v11}, La0/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\t"

    invoke-static {v8, v7, v11, v6, v4}, Landroidx/transition/j;->g(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_2c

    :goto_bb
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    invoke-virtual {v8}, Lv1/i;->l()V

    throw p0

    :cond_c2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final a()Landroidx/work/ListenableWorker$a;
    .registers 39

    invoke-virtual/range {p0 .. p0}, Landroidx/work/ListenableWorker;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ll2/j;->c(Landroid/content/Context;)Ll2/j;

    move-result-object v0

    iget-object v0, v0, Ll2/j;->c:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {v0}, Landroidx/work/impl/WorkDatabase;->n()Lt2/q;

    move-result-object v1

    invoke-virtual {v0}, Landroidx/work/impl/WorkDatabase;->l()Lk7/u0;

    move-result-object v2

    invoke-virtual {v0}, Landroidx/work/impl/WorkDatabase;->o()Lo7/k;

    move-result-object v3

    invoke-virtual {v0}, Landroidx/work/impl/WorkDatabase;->k()Lt2/h;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-object v6, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v7, 0x1

    invoke-virtual {v6, v7, v8}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v6

    sub-long/2addr v4, v6

    check-cast v1, Lt2/z;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v6, 0x1

    const-string v7, "SELECT `required_network_type`, `requires_charging`, `requires_device_idle`, `requires_battery_not_low`, `requires_storage_not_low`, `trigger_content_update_delay`, `trigger_max_content_delay`, `content_uri_triggers`, `WorkSpec`.`id` AS `id`, `WorkSpec`.`state` AS `state`, `WorkSpec`.`worker_class_name` AS `worker_class_name`, `WorkSpec`.`input_merger_class_name` AS `input_merger_class_name`, `WorkSpec`.`input` AS `input`, `WorkSpec`.`output` AS `output`, `WorkSpec`.`initial_delay` AS `initial_delay`, `WorkSpec`.`interval_duration` AS `interval_duration`, `WorkSpec`.`flex_duration` AS `flex_duration`, `WorkSpec`.`run_attempt_count` AS `run_attempt_count`, `WorkSpec`.`backoff_policy` AS `backoff_policy`, `WorkSpec`.`backoff_delay_duration` AS `backoff_delay_duration`, `WorkSpec`.`period_start_time` AS `period_start_time`, `WorkSpec`.`minimum_retention_duration` AS `minimum_retention_duration`, `WorkSpec`.`schedule_requested_at` AS `schedule_requested_at`, `WorkSpec`.`run_in_foreground` AS `run_in_foreground`, `WorkSpec`.`out_of_quota_policy` AS `out_of_quota_policy` FROM workspec WHERE period_start_time >= ? AND state IN (2, 3, 5) ORDER BY period_start_time DESC"

    invoke-static {v6, v7}, Lv1/i;->d(ILjava/lang/String;)Lv1/i;

    move-result-object v7

    invoke-virtual {v7, v6, v4, v5}, Lv1/i;->h(IJ)V

    iget-object v4, v1, Lt2/z;->a:Landroidx/work/impl/WorkDatabase_Impl;

    invoke-virtual {v4}, Lv1/g;->b()V

    invoke-virtual {v4, v7}, Lv1/g;->g(Lz1/c;)Landroid/database/Cursor;

    move-result-object v4

    :try_start_3f
    const-string v5, "required_network_type"

    invoke-static {v4, v5}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    const-string v8, "requires_charging"

    invoke-static {v4, v8}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    const-string v9, "requires_device_idle"

    invoke-static {v4, v9}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    const-string v10, "requires_battery_not_low"

    invoke-static {v4, v10}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    const-string v11, "requires_storage_not_low"

    invoke-static {v4, v11}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v11

    const-string v12, "trigger_content_update_delay"

    invoke-static {v4, v12}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v12

    const-string v13, "trigger_max_content_delay"

    invoke-static {v4, v13}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v13

    const-string v14, "content_uri_triggers"

    invoke-static {v4, v14}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v14

    const-string v15, "id"

    invoke-static {v4, v15}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v15

    const-string v6, "state"

    invoke-static {v4, v6}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    move-object/from16 v16, v1

    const-string v1, "worker_class_name"

    invoke-static {v4, v1}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1
    :try_end_83
    .catchall {:try_start_3f .. :try_end_83} :catchall_2c7

    move-object/from16 v17, v7

    :try_start_85
    const-string v7, "input_merger_class_name"

    invoke-static {v4, v7}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    move-object/from16 v18, v0

    const-string v0, "input"

    invoke-static {v4, v0}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    move-object/from16 v19, v2

    const-string v2, "output"

    invoke-static {v4, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move-object/from16 v20, v3

    const-string v3, "initial_delay"

    invoke-static {v4, v3}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    move/from16 v21, v3

    const-string v3, "interval_duration"

    invoke-static {v4, v3}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    move/from16 v22, v3

    const-string v3, "flex_duration"

    invoke-static {v4, v3}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    move/from16 v23, v3

    const-string v3, "run_attempt_count"

    invoke-static {v4, v3}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    move/from16 v24, v3

    const-string v3, "backoff_policy"

    invoke-static {v4, v3}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    move/from16 v25, v3

    const-string v3, "backoff_delay_duration"

    invoke-static {v4, v3}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    move/from16 v26, v3

    const-string v3, "period_start_time"

    invoke-static {v4, v3}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    move/from16 v27, v3

    const-string v3, "minimum_retention_duration"

    invoke-static {v4, v3}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    move/from16 v28, v3

    const-string v3, "schedule_requested_at"

    invoke-static {v4, v3}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    move/from16 v29, v3

    const-string v3, "run_in_foreground"

    invoke-static {v4, v3}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    move/from16 v30, v3

    const-string v3, "out_of_quota_policy"

    invoke-static {v4, v3}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    move/from16 v31, v3

    new-instance v3, Ljava/util/ArrayList;

    move/from16 v32, v2

    invoke-interface {v4}, Landroid/database/Cursor;->getCount()I

    move-result v2

    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(I)V

    :goto_100
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    move/from16 v33, v2

    if-eqz v33, :cond_248

    invoke-interface {v4, v15}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move/from16 v34, v15

    invoke-interface {v4, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v15

    move/from16 v35, v1

    new-instance v1, Lk2/c;

    invoke-direct {v1}, Lk2/c;-><init>()V

    invoke-interface {v4, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v36

    move/from16 v37, v5

    invoke-static/range {v36 .. v36}, Lt2/b0;->c(I)Lk2/l;

    move-result-object v5

    iput-object v5, v1, Lk2/c;->a:Lk2/l;

    invoke-interface {v4, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    if-eqz v5, :cond_12d

    const/4 v5, 0x1

    goto :goto_12e

    :cond_12d
    const/4 v5, 0x0

    :goto_12e
    iput-boolean v5, v1, Lk2/c;->b:Z

    invoke-interface {v4, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    if-eqz v5, :cond_138

    const/4 v5, 0x1

    goto :goto_139

    :cond_138
    const/4 v5, 0x0

    :goto_139
    iput-boolean v5, v1, Lk2/c;->c:Z

    invoke-interface {v4, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    if-eqz v5, :cond_143

    const/4 v5, 0x1

    goto :goto_144

    :cond_143
    const/4 v5, 0x0

    :goto_144
    iput-boolean v5, v1, Lk2/c;->d:Z

    invoke-interface {v4, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    if-eqz v5, :cond_14e

    const/4 v5, 0x1

    goto :goto_14f

    :cond_14e
    const/4 v5, 0x0

    :goto_14f
    iput-boolean v5, v1, Lk2/c;->e:Z

    move v5, v8

    move/from16 v36, v9

    invoke-interface {v4, v12}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    iput-wide v8, v1, Lk2/c;->f:J

    invoke-interface {v4, v13}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    iput-wide v8, v1, Lk2/c;->g:J

    invoke-interface {v4, v14}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v8

    invoke-static {v8}, Lt2/b0;->a([B)Lk2/d;

    move-result-object v8

    iput-object v8, v1, Lk2/c;->h:Lk2/d;

    new-instance v8, Lt2/p;

    invoke-direct {v8, v2, v15}, Lt2/p;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-static {v2}, Lt2/b0;->e(I)Lk2/p;

    move-result-object v2

    iput-object v2, v8, Lt2/p;->b:Lk2/p;

    invoke-interface {v4, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v8, Lt2/p;->d:Ljava/lang/String;

    invoke-interface {v4, v0}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v2

    invoke-static {v2}, Landroidx/work/b;->a([B)Landroidx/work/b;

    move-result-object v2

    iput-object v2, v8, Lt2/p;->e:Landroidx/work/b;

    move/from16 v2, v32

    invoke-interface {v4, v2}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v9

    invoke-static {v9}, Landroidx/work/b;->a([B)Landroidx/work/b;

    move-result-object v9

    iput-object v9, v8, Lt2/p;->f:Landroidx/work/b;

    move v15, v6

    move/from16 v9, v21

    move/from16 v21, v5

    invoke-interface {v4, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    iput-wide v5, v8, Lt2/p;->g:J

    move/from16 v5, v22

    move/from16 v22, v7

    invoke-interface {v4, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    iput-wide v6, v8, Lt2/p;->h:J

    move v7, v10

    move/from16 v6, v23

    move/from16 v23, v9

    invoke-interface {v4, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v9

    iput-wide v9, v8, Lt2/p;->i:J

    move/from16 v9, v24

    invoke-interface {v4, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v10

    iput v10, v8, Lt2/p;->k:I

    move/from16 v10, v25

    invoke-interface {v4, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v24

    move/from16 v25, v0

    invoke-static/range {v24 .. v24}, Lt2/b0;->b(I)Lk2/a;

    move-result-object v0

    iput-object v0, v8, Lt2/p;->l:Lk2/a;

    move/from16 v24, v5

    move/from16 v0, v26

    move/from16 v26, v6

    invoke-interface {v4, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    iput-wide v5, v8, Lt2/p;->m:J

    move/from16 v5, v27

    move/from16 v27, v7

    invoke-interface {v4, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    iput-wide v6, v8, Lt2/p;->n:J

    move v7, v9

    move/from16 v6, v28

    move/from16 v28, v10

    invoke-interface {v4, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v9

    iput-wide v9, v8, Lt2/p;->o:J

    move v10, v5

    move/from16 v9, v29

    move/from16 v29, v6

    invoke-interface {v4, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    iput-wide v5, v8, Lt2/p;->p:J

    move/from16 v5, v30

    invoke-interface {v4, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    if-eqz v6, :cond_201

    const/4 v6, 0x1

    goto :goto_202

    :cond_201
    const/4 v6, 0x0

    :goto_202
    iput-boolean v6, v8, Lt2/p;->q:Z

    move/from16 v6, v31

    invoke-interface {v4, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v30

    move/from16 v31, v0

    invoke-static/range {v30 .. v30}, Lt2/b0;->d(I)Lk2/o;

    move-result-object v0

    iput-object v0, v8, Lt2/p;->r:Lk2/o;

    iput-object v1, v8, Lt2/p;->j:Lk2/c;

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_217
    .catchall {:try_start_85 .. :try_end_217} :catchall_245

    move/from16 v0, v24

    move/from16 v24, v7

    move/from16 v7, v22

    move/from16 v22, v0

    move/from16 v0, v27

    move/from16 v27, v10

    move v10, v0

    move/from16 v32, v2

    move/from16 v30, v5

    move/from16 v8, v21

    move/from16 v21, v23

    move/from16 v0, v25

    move/from16 v23, v26

    move/from16 v25, v28

    move/from16 v28, v29

    move/from16 v26, v31

    move/from16 v1, v35

    move/from16 v5, v37

    move/from16 v31, v6

    move/from16 v29, v9

    move v6, v15

    move/from16 v15, v34

    move/from16 v9, v36

    goto/16 :goto_100

    :catchall_245
    move-exception v0

    goto/16 :goto_2ca

    :cond_248
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {v17 .. v17}, Lv1/i;->l()V

    invoke-virtual/range {v16 .. v16}, Lt2/z;->d()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual/range {v16 .. v16}, Lt2/z;->b()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    sget-object v4, Landroidx/work/impl/workers/DiagnosticsWorker;->b:Ljava/lang/String;

    if-nez v2, :cond_27e

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v2

    const-string v5, "Recently completed work:\n\n"

    const/4 v6, 0x0

    new-array v7, v6, [Ljava/lang/Throwable;

    invoke-virtual {v2, v4, v5, v7}, Lk2/k;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v2

    move-object/from16 v8, v18

    move-object/from16 v5, v19

    move-object/from16 v7, v20

    invoke-static {v5, v7, v8, v3}, Landroidx/work/impl/workers/DiagnosticsWorker;->c(Lk7/u0;Lo7/k;Lt2/h;Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object v3

    new-array v9, v6, [Ljava/lang/Throwable;

    invoke-virtual {v2, v4, v3, v9}, Lk2/k;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    goto :goto_285

    :cond_27e
    move-object/from16 v8, v18

    move-object/from16 v5, v19

    move-object/from16 v7, v20

    const/4 v6, 0x0

    :goto_285
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2a3

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v2

    const-string v3, "Running work:\n\n"

    new-array v9, v6, [Ljava/lang/Throwable;

    invoke-virtual {v2, v4, v3, v9}, Lk2/k;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v2

    invoke-static {v5, v7, v8, v0}, Landroidx/work/impl/workers/DiagnosticsWorker;->c(Lk7/u0;Lo7/k;Lt2/h;Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object v0

    new-array v3, v6, [Ljava/lang/Throwable;

    invoke-virtual {v2, v4, v0, v3}, Lk2/k;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    :cond_2a3
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2c1

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    const-string v2, "Enqueued work:\n\n"

    new-array v3, v6, [Ljava/lang/Throwable;

    invoke-virtual {v0, v4, v2, v3}, Lk2/k;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    invoke-static {v5, v7, v8, v1}, Landroidx/work/impl/workers/DiagnosticsWorker;->c(Lk7/u0;Lo7/k;Lt2/h;Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object v1

    new-array v2, v6, [Ljava/lang/Throwable;

    invoke-virtual {v0, v4, v1, v2}, Lk2/k;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    :cond_2c1
    new-instance v0, Landroidx/work/ListenableWorker$a$c;

    invoke-direct {v0}, Landroidx/work/ListenableWorker$a$c;-><init>()V

    return-object v0

    :catchall_2c7
    move-exception v0

    move-object/from16 v17, v7

    :goto_2ca
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {v17 .. v17}, Lv1/i;->l()V

    throw v0
.end method
