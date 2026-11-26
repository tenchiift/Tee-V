###### Class t2.z (t2.z)
.class public final Lt2/z;
.super Ljava/lang/Object;

# interfaces
.implements Lt2/q;


# instance fields
.field public final a:Landroidx/work/impl/WorkDatabase_Impl;

.field public final b:Lt2/r;

.field public final c:Lt2/s;

.field public final d:Lt2/t;

.field public final e:Lt2/u;

.field public final f:Lt2/v;

.field public final g:Lt2/w;

.field public final h:Lt2/x;

.field public final i:Lt2/y;


# direct methods
.method public constructor <init>(Landroidx/work/impl/WorkDatabase_Impl;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt2/z;->a:Landroidx/work/impl/WorkDatabase_Impl;

    new-instance v0, Lt2/r;

    invoke-direct {v0, p1}, Lv1/k;-><init>(Lv1/g;)V

    iput-object v0, p0, Lt2/z;->b:Lt2/r;

    new-instance v0, Lt2/s;

    invoke-direct {v0, p1}, Lv1/k;-><init>(Lv1/g;)V

    iput-object v0, p0, Lt2/z;->c:Lt2/s;

    new-instance v0, Lt2/t;

    invoke-direct {v0, p1}, Lv1/k;-><init>(Lv1/g;)V

    iput-object v0, p0, Lt2/z;->d:Lt2/t;

    new-instance v0, Lt2/u;

    invoke-direct {v0, p1}, Lv1/k;-><init>(Lv1/g;)V

    iput-object v0, p0, Lt2/z;->e:Lt2/u;

    new-instance v0, Lt2/v;

    invoke-direct {v0, p1}, Lv1/k;-><init>(Lv1/g;)V

    iput-object v0, p0, Lt2/z;->f:Lt2/v;

    new-instance v0, Lt2/w;

    invoke-direct {v0, p1}, Lv1/k;-><init>(Lv1/g;)V

    iput-object v0, p0, Lt2/z;->g:Lt2/w;

    new-instance v0, Lt2/x;

    invoke-direct {v0, p1}, Lv1/k;-><init>(Lv1/g;)V

    iput-object v0, p0, Lt2/z;->h:Lt2/x;

    new-instance v0, Lt2/y;

    invoke-direct {v0, p1}, Lv1/k;-><init>(Lv1/g;)V

    iput-object v0, p0, Lt2/z;->i:Lt2/y;

    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)V
    .registers 6

    iget-object v0, p0, Lt2/z;->a:Landroidx/work/impl/WorkDatabase_Impl;

    invoke-virtual {v0}, Lv1/g;->b()V

    iget-object v1, p0, Lt2/z;->c:Lt2/s;

    invoke-virtual {v1}, Lv1/k;->a()La2/e;

    move-result-object v2

    const/4 v3, 0x1

    if-nez p1, :cond_12

    invoke-virtual {v2, v3}, La2/d;->d(I)V

    goto :goto_15

    :cond_12
    invoke-virtual {v2, v3, p1}, La2/d;->h(ILjava/lang/String;)V

    :goto_15
    invoke-virtual {v0}, Lv1/g;->c()V

    :try_start_18
    invoke-virtual {v2}, La2/e;->i()V

    invoke-virtual {v0}, Lv1/g;->h()V
    :try_end_1e
    .catchall {:try_start_18 .. :try_end_1e} :catchall_25

    invoke-virtual {v0}, Lv1/g;->f()V

    invoke-virtual {v1, v2}, Lv1/k;->c(La2/e;)V

    return-void

    :catchall_25
    move-exception p1

    invoke-virtual {v0}, Lv1/g;->f()V

    invoke-virtual {v1, v2}, Lv1/k;->c(La2/e;)V

    throw p1
.end method

.method public final b()Ljava/util/ArrayList;
    .registers 35

    const/4 v0, 0x1

    const-string v1, "SELECT `required_network_type`, `requires_charging`, `requires_device_idle`, `requires_battery_not_low`, `requires_storage_not_low`, `trigger_content_update_delay`, `trigger_max_content_delay`, `content_uri_triggers`, `WorkSpec`.`id` AS `id`, `WorkSpec`.`state` AS `state`, `WorkSpec`.`worker_class_name` AS `worker_class_name`, `WorkSpec`.`input_merger_class_name` AS `input_merger_class_name`, `WorkSpec`.`input` AS `input`, `WorkSpec`.`output` AS `output`, `WorkSpec`.`initial_delay` AS `initial_delay`, `WorkSpec`.`interval_duration` AS `interval_duration`, `WorkSpec`.`flex_duration` AS `flex_duration`, `WorkSpec`.`run_attempt_count` AS `run_attempt_count`, `WorkSpec`.`backoff_policy` AS `backoff_policy`, `WorkSpec`.`backoff_delay_duration` AS `backoff_delay_duration`, `WorkSpec`.`period_start_time` AS `period_start_time`, `WorkSpec`.`minimum_retention_duration` AS `minimum_retention_duration`, `WorkSpec`.`schedule_requested_at` AS `schedule_requested_at`, `WorkSpec`.`run_in_foreground` AS `run_in_foreground`, `WorkSpec`.`out_of_quota_policy` AS `out_of_quota_policy` FROM workspec WHERE state=0 ORDER BY period_start_time LIMIT ?"

    invoke-static {v0, v1}, Lv1/i;->d(ILjava/lang/String;)Lv1/i;

    move-result-object v1

    const/16 v2, 0xc8

    int-to-long v2, v2

    invoke-virtual {v1, v0, v2, v3}, Lv1/i;->h(IJ)V

    move-object/from16 v2, p0

    iget-object v3, v2, Lt2/z;->a:Landroidx/work/impl/WorkDatabase_Impl;

    invoke-virtual {v3}, Lv1/g;->b()V

    invoke-virtual {v3, v1}, Lv1/g;->g(Lz1/c;)Landroid/database/Cursor;

    move-result-object v3

    :try_start_18
    const-string v4, "required_network_type"

    invoke-static {v3, v4}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    const-string v5, "requires_charging"

    invoke-static {v3, v5}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    const-string v6, "requires_device_idle"

    invoke-static {v3, v6}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    const-string v7, "requires_battery_not_low"

    invoke-static {v3, v7}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    const-string v8, "requires_storage_not_low"

    invoke-static {v3, v8}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    const-string v9, "trigger_content_update_delay"

    invoke-static {v3, v9}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    const-string v10, "trigger_max_content_delay"

    invoke-static {v3, v10}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    const-string v11, "content_uri_triggers"

    invoke-static {v3, v11}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v11

    const-string v12, "id"

    invoke-static {v3, v12}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v12

    const-string v13, "state"

    invoke-static {v3, v13}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v13

    const-string v14, "worker_class_name"

    invoke-static {v3, v14}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v14

    const-string v15, "input_merger_class_name"

    invoke-static {v3, v15}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v15

    const-string v0, "input"

    invoke-static {v3, v0}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0
    :try_end_66
    .catchall {:try_start_18 .. :try_end_66} :catchall_206

    move-object/from16 v16, v1

    :try_start_68
    const-string v1, "output"

    invoke-static {v3, v1}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    const-string v2, "initial_delay"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v17, v2

    const-string v2, "interval_duration"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v18, v2

    const-string v2, "flex_duration"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v19, v2

    const-string v2, "run_attempt_count"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v20, v2

    const-string v2, "backoff_policy"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v21, v2

    const-string v2, "backoff_delay_duration"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v22, v2

    const-string v2, "period_start_time"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v23, v2

    const-string v2, "minimum_retention_duration"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v24, v2

    const-string v2, "schedule_requested_at"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v25, v2

    const-string v2, "run_in_foreground"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v26, v2

    const-string v2, "out_of_quota_policy"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v27, v2

    new-instance v2, Ljava/util/ArrayList;

    move/from16 v28, v1

    invoke-interface {v3}, Landroid/database/Cursor;->getCount()I

    move-result v1

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    :goto_d1
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_1ff

    invoke-interface {v3, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    move/from16 v29, v12

    invoke-interface {v3, v14}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    move/from16 v30, v14

    new-instance v14, Lk2/c;

    invoke-direct {v14}, Lk2/c;-><init>()V

    invoke-interface {v3, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v31

    move/from16 v32, v4

    invoke-static/range {v31 .. v31}, Lt2/b0;->c(I)Lk2/l;

    move-result-object v4

    iput-object v4, v14, Lk2/c;->a:Lk2/l;

    invoke-interface {v3, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    const/16 v31, 0x0

    if-eqz v4, :cond_fe

    const/4 v4, 0x1

    goto :goto_ff

    :cond_fe
    const/4 v4, 0x0

    :goto_ff
    iput-boolean v4, v14, Lk2/c;->b:Z

    invoke-interface {v3, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    if-eqz v4, :cond_109

    const/4 v4, 0x1

    goto :goto_10a

    :cond_109
    const/4 v4, 0x0

    :goto_10a
    iput-boolean v4, v14, Lk2/c;->c:Z

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    if-eqz v4, :cond_114

    const/4 v4, 0x1

    goto :goto_115

    :cond_114
    const/4 v4, 0x0

    :goto_115
    iput-boolean v4, v14, Lk2/c;->d:Z

    invoke-interface {v3, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    if-eqz v4, :cond_11f

    const/4 v4, 0x1

    goto :goto_120

    :cond_11f
    const/4 v4, 0x0

    :goto_120
    iput-boolean v4, v14, Lk2/c;->e:Z

    move/from16 v33, v5

    invoke-interface {v3, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    iput-wide v4, v14, Lk2/c;->f:J

    invoke-interface {v3, v10}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    iput-wide v4, v14, Lk2/c;->g:J

    invoke-interface {v3, v11}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v4

    invoke-static {v4}, Lt2/b0;->a([B)Lk2/d;

    move-result-object v4

    iput-object v4, v14, Lk2/c;->h:Lk2/d;

    new-instance v4, Lt2/p;

    invoke-direct {v4, v1, v12}, Lt2/p;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-static {v1}, Lt2/b0;->e(I)Lk2/p;

    move-result-object v1

    iput-object v1, v4, Lt2/p;->b:Lk2/p;

    invoke-interface {v3, v15}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v4, Lt2/p;->d:Ljava/lang/String;

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v1

    invoke-static {v1}, Landroidx/work/b;->a([B)Landroidx/work/b;

    move-result-object v1

    iput-object v1, v4, Lt2/p;->e:Landroidx/work/b;

    move/from16 v1, v28

    invoke-interface {v3, v1}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v5

    invoke-static {v5}, Landroidx/work/b;->a([B)Landroidx/work/b;

    move-result-object v5

    iput-object v5, v4, Lt2/p;->f:Landroidx/work/b;

    move v12, v0

    move/from16 v28, v1

    move/from16 v5, v17

    invoke-interface {v3, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    iput-wide v0, v4, Lt2/p;->g:J

    move/from16 v17, v5

    move v1, v6

    move/from16 v0, v18

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    iput-wide v5, v4, Lt2/p;->h:J

    move/from16 v18, v0

    move v6, v1

    move/from16 v5, v19

    invoke-interface {v3, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    iput-wide v0, v4, Lt2/p;->i:J

    move/from16 v0, v20

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    iput v1, v4, Lt2/p;->k:I

    move/from16 v1, v21

    invoke-interface {v3, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v19

    move/from16 v20, v0

    invoke-static/range {v19 .. v19}, Lt2/b0;->b(I)Lk2/a;

    move-result-object v0

    iput-object v0, v4, Lt2/p;->l:Lk2/a;

    move/from16 v19, v5

    move/from16 v21, v6

    move/from16 v0, v22

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    iput-wide v5, v4, Lt2/p;->m:J

    move/from16 v22, v0

    move v6, v1

    move/from16 v5, v23

    invoke-interface {v3, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    iput-wide v0, v4, Lt2/p;->n:J

    move/from16 v23, v5

    move v1, v6

    move/from16 v0, v24

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    iput-wide v5, v4, Lt2/p;->o:J

    move/from16 v24, v0

    move v6, v1

    move/from16 v5, v25

    invoke-interface {v3, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    iput-wide v0, v4, Lt2/p;->p:J

    move/from16 v0, v26

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    if-eqz v1, :cond_1d3

    const/4 v1, 0x1

    goto :goto_1d4

    :cond_1d3
    const/4 v1, 0x0

    :goto_1d4
    iput-boolean v1, v4, Lt2/p;->q:Z

    move/from16 v1, v27

    invoke-interface {v3, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v25

    move/from16 v26, v0

    invoke-static/range {v25 .. v25}, Lt2/b0;->d(I)Lk2/o;

    move-result-object v0

    iput-object v0, v4, Lt2/p;->r:Lk2/o;

    iput-object v14, v4, Lt2/p;->j:Lk2/c;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1e9
    .catchall {:try_start_68 .. :try_end_1e9} :catchall_1fd

    move/from16 v0, v21

    move/from16 v21, v6

    move v6, v0

    move/from16 v27, v1

    move/from16 v25, v5

    move v0, v12

    move/from16 v12, v29

    move/from16 v14, v30

    move/from16 v4, v32

    move/from16 v5, v33

    goto/16 :goto_d1

    :catchall_1fd
    move-exception v0

    goto :goto_209

    :cond_1ff
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {v16 .. v16}, Lv1/i;->l()V

    return-object v2

    :catchall_206
    move-exception v0

    move-object/from16 v16, v1

    :goto_209
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {v16 .. v16}, Lv1/i;->l()V

    throw v0
.end method

.method public final c(I)Ljava/util/ArrayList;
    .registers 35

    const/4 v0, 0x1

    const-string v1, "SELECT `required_network_type`, `requires_charging`, `requires_device_idle`, `requires_battery_not_low`, `requires_storage_not_low`, `trigger_content_update_delay`, `trigger_max_content_delay`, `content_uri_triggers`, `WorkSpec`.`id` AS `id`, `WorkSpec`.`state` AS `state`, `WorkSpec`.`worker_class_name` AS `worker_class_name`, `WorkSpec`.`input_merger_class_name` AS `input_merger_class_name`, `WorkSpec`.`input` AS `input`, `WorkSpec`.`output` AS `output`, `WorkSpec`.`initial_delay` AS `initial_delay`, `WorkSpec`.`interval_duration` AS `interval_duration`, `WorkSpec`.`flex_duration` AS `flex_duration`, `WorkSpec`.`run_attempt_count` AS `run_attempt_count`, `WorkSpec`.`backoff_policy` AS `backoff_policy`, `WorkSpec`.`backoff_delay_duration` AS `backoff_delay_duration`, `WorkSpec`.`period_start_time` AS `period_start_time`, `WorkSpec`.`minimum_retention_duration` AS `minimum_retention_duration`, `WorkSpec`.`schedule_requested_at` AS `schedule_requested_at`, `WorkSpec`.`run_in_foreground` AS `run_in_foreground`, `WorkSpec`.`out_of_quota_policy` AS `out_of_quota_policy` FROM workspec WHERE state=0 AND schedule_requested_at=-1 ORDER BY period_start_time LIMIT (SELECT MAX(?-COUNT(*), 0) FROM workspec WHERE schedule_requested_at<>-1 AND state NOT IN (2, 3, 5))"

    invoke-static {v0, v1}, Lv1/i;->d(ILjava/lang/String;)Lv1/i;

    move-result-object v1

    move/from16 v2, p1

    int-to-long v2, v2

    invoke-virtual {v1, v0, v2, v3}, Lv1/i;->h(IJ)V

    move-object/from16 v2, p0

    iget-object v3, v2, Lt2/z;->a:Landroidx/work/impl/WorkDatabase_Impl;

    invoke-virtual {v3}, Lv1/g;->b()V

    invoke-virtual {v3, v1}, Lv1/g;->g(Lz1/c;)Landroid/database/Cursor;

    move-result-object v3

    :try_start_18
    const-string v4, "required_network_type"

    invoke-static {v3, v4}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    const-string v5, "requires_charging"

    invoke-static {v3, v5}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    const-string v6, "requires_device_idle"

    invoke-static {v3, v6}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    const-string v7, "requires_battery_not_low"

    invoke-static {v3, v7}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    const-string v8, "requires_storage_not_low"

    invoke-static {v3, v8}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    const-string v9, "trigger_content_update_delay"

    invoke-static {v3, v9}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    const-string v10, "trigger_max_content_delay"

    invoke-static {v3, v10}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    const-string v11, "content_uri_triggers"

    invoke-static {v3, v11}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v11

    const-string v12, "id"

    invoke-static {v3, v12}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v12

    const-string v13, "state"

    invoke-static {v3, v13}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v13

    const-string v14, "worker_class_name"

    invoke-static {v3, v14}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v14

    const-string v15, "input_merger_class_name"

    invoke-static {v3, v15}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v15

    const-string v0, "input"

    invoke-static {v3, v0}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0
    :try_end_66
    .catchall {:try_start_18 .. :try_end_66} :catchall_209

    move-object/from16 v16, v1

    :try_start_68
    const-string v1, "output"

    invoke-static {v3, v1}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    const-string v2, "initial_delay"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 p1, v2

    const-string v2, "interval_duration"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v17, v2

    const-string v2, "flex_duration"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v18, v2

    const-string v2, "run_attempt_count"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v19, v2

    const-string v2, "backoff_policy"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v20, v2

    const-string v2, "backoff_delay_duration"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v21, v2

    const-string v2, "period_start_time"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v22, v2

    const-string v2, "minimum_retention_duration"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v23, v2

    const-string v2, "schedule_requested_at"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v24, v2

    const-string v2, "run_in_foreground"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v25, v2

    const-string v2, "out_of_quota_policy"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v26, v2

    new-instance v2, Ljava/util/ArrayList;

    move/from16 v27, v1

    invoke-interface {v3}, Landroid/database/Cursor;->getCount()I

    move-result v1

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    :goto_d1
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_202

    invoke-interface {v3, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    move/from16 v28, v12

    invoke-interface {v3, v14}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    move/from16 v29, v14

    new-instance v14, Lk2/c;

    invoke-direct {v14}, Lk2/c;-><init>()V

    invoke-interface {v3, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v30

    move/from16 v31, v4

    invoke-static/range {v30 .. v30}, Lt2/b0;->c(I)Lk2/l;

    move-result-object v4

    iput-object v4, v14, Lk2/c;->a:Lk2/l;

    invoke-interface {v3, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    const/16 v30, 0x0

    if-eqz v4, :cond_fe

    const/4 v4, 0x1

    goto :goto_ff

    :cond_fe
    const/4 v4, 0x0

    :goto_ff
    iput-boolean v4, v14, Lk2/c;->b:Z

    invoke-interface {v3, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    if-eqz v4, :cond_109

    const/4 v4, 0x1

    goto :goto_10a

    :cond_109
    const/4 v4, 0x0

    :goto_10a
    iput-boolean v4, v14, Lk2/c;->c:Z

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    if-eqz v4, :cond_114

    const/4 v4, 0x1

    goto :goto_115

    :cond_114
    const/4 v4, 0x0

    :goto_115
    iput-boolean v4, v14, Lk2/c;->d:Z

    invoke-interface {v3, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    if-eqz v4, :cond_11f

    const/4 v4, 0x1

    goto :goto_120

    :cond_11f
    const/4 v4, 0x0

    :goto_120
    iput-boolean v4, v14, Lk2/c;->e:Z

    move/from16 v32, v5

    invoke-interface {v3, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    iput-wide v4, v14, Lk2/c;->f:J

    invoke-interface {v3, v10}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    iput-wide v4, v14, Lk2/c;->g:J

    invoke-interface {v3, v11}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v4

    invoke-static {v4}, Lt2/b0;->a([B)Lk2/d;

    move-result-object v4

    iput-object v4, v14, Lk2/c;->h:Lk2/d;

    new-instance v4, Lt2/p;

    invoke-direct {v4, v1, v12}, Lt2/p;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-static {v1}, Lt2/b0;->e(I)Lk2/p;

    move-result-object v1

    iput-object v1, v4, Lt2/p;->b:Lk2/p;

    invoke-interface {v3, v15}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v4, Lt2/p;->d:Ljava/lang/String;

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v1

    invoke-static {v1}, Landroidx/work/b;->a([B)Landroidx/work/b;

    move-result-object v1

    iput-object v1, v4, Lt2/p;->e:Landroidx/work/b;

    move/from16 v1, v27

    invoke-interface {v3, v1}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v5

    invoke-static {v5}, Landroidx/work/b;->a([B)Landroidx/work/b;

    move-result-object v5

    iput-object v5, v4, Lt2/p;->f:Landroidx/work/b;

    move/from16 v5, p1

    move/from16 p1, v0

    move/from16 v27, v1

    invoke-interface {v3, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    iput-wide v0, v4, Lt2/p;->g:J

    move v12, v5

    move v1, v6

    move/from16 v0, v17

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    iput-wide v5, v4, Lt2/p;->h:J

    move/from16 v17, v0

    move v6, v1

    move/from16 v5, v18

    invoke-interface {v3, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    iput-wide v0, v4, Lt2/p;->i:J

    move/from16 v0, v19

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    iput v1, v4, Lt2/p;->k:I

    move/from16 v1, v20

    invoke-interface {v3, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v18

    move/from16 v19, v0

    invoke-static/range {v18 .. v18}, Lt2/b0;->b(I)Lk2/a;

    move-result-object v0

    iput-object v0, v4, Lt2/p;->l:Lk2/a;

    move/from16 v18, v5

    move/from16 v20, v6

    move/from16 v0, v21

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    iput-wide v5, v4, Lt2/p;->m:J

    move/from16 v21, v0

    move v6, v1

    move/from16 v5, v22

    invoke-interface {v3, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    iput-wide v0, v4, Lt2/p;->n:J

    move/from16 v22, v5

    move v1, v6

    move/from16 v0, v23

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    iput-wide v5, v4, Lt2/p;->o:J

    move/from16 v23, v0

    move v6, v1

    move/from16 v5, v24

    invoke-interface {v3, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    iput-wide v0, v4, Lt2/p;->p:J

    move/from16 v0, v25

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    if-eqz v1, :cond_1d3

    const/4 v1, 0x1

    goto :goto_1d4

    :cond_1d3
    const/4 v1, 0x0

    :goto_1d4
    iput-boolean v1, v4, Lt2/p;->q:Z

    move/from16 v1, v26

    invoke-interface {v3, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v24

    move/from16 v25, v0

    invoke-static/range {v24 .. v24}, Lt2/b0;->d(I)Lk2/o;

    move-result-object v0

    iput-object v0, v4, Lt2/p;->r:Lk2/o;

    iput-object v14, v4, Lt2/p;->j:Lk2/c;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1e9
    .catchall {:try_start_68 .. :try_end_1e9} :catchall_200

    move/from16 v0, v20

    move/from16 v20, v6

    move v6, v0

    move/from16 v0, p1

    move/from16 v26, v1

    move/from16 v24, v5

    move/from16 p1, v12

    move/from16 v12, v28

    move/from16 v14, v29

    move/from16 v4, v31

    move/from16 v5, v32

    goto/16 :goto_d1

    :catchall_200
    move-exception v0

    goto :goto_20c

    :cond_202
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {v16 .. v16}, Lv1/i;->l()V

    return-object v2

    :catchall_209
    move-exception v0

    move-object/from16 v16, v1

    :goto_20c
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {v16 .. v16}, Lv1/i;->l()V

    throw v0
.end method

.method public final d()Ljava/util/ArrayList;
    .registers 35

    const/4 v0, 0x0

    const-string v1, "SELECT `required_network_type`, `requires_charging`, `requires_device_idle`, `requires_battery_not_low`, `requires_storage_not_low`, `trigger_content_update_delay`, `trigger_max_content_delay`, `content_uri_triggers`, `WorkSpec`.`id` AS `id`, `WorkSpec`.`state` AS `state`, `WorkSpec`.`worker_class_name` AS `worker_class_name`, `WorkSpec`.`input_merger_class_name` AS `input_merger_class_name`, `WorkSpec`.`input` AS `input`, `WorkSpec`.`output` AS `output`, `WorkSpec`.`initial_delay` AS `initial_delay`, `WorkSpec`.`interval_duration` AS `interval_duration`, `WorkSpec`.`flex_duration` AS `flex_duration`, `WorkSpec`.`run_attempt_count` AS `run_attempt_count`, `WorkSpec`.`backoff_policy` AS `backoff_policy`, `WorkSpec`.`backoff_delay_duration` AS `backoff_delay_duration`, `WorkSpec`.`period_start_time` AS `period_start_time`, `WorkSpec`.`minimum_retention_duration` AS `minimum_retention_duration`, `WorkSpec`.`schedule_requested_at` AS `schedule_requested_at`, `WorkSpec`.`run_in_foreground` AS `run_in_foreground`, `WorkSpec`.`out_of_quota_policy` AS `out_of_quota_policy` FROM workspec WHERE state=1"

    invoke-static {v0, v1}, Lv1/i;->d(ILjava/lang/String;)Lv1/i;

    move-result-object v1

    move-object/from16 v2, p0

    iget-object v3, v2, Lt2/z;->a:Landroidx/work/impl/WorkDatabase_Impl;

    invoke-virtual {v3}, Lv1/g;->b()V

    invoke-virtual {v3, v1}, Lv1/g;->g(Lz1/c;)Landroid/database/Cursor;

    move-result-object v3

    :try_start_12
    const-string v4, "required_network_type"

    invoke-static {v3, v4}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    const-string v5, "requires_charging"

    invoke-static {v3, v5}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    const-string v6, "requires_device_idle"

    invoke-static {v3, v6}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    const-string v7, "requires_battery_not_low"

    invoke-static {v3, v7}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    const-string v8, "requires_storage_not_low"

    invoke-static {v3, v8}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    const-string v9, "trigger_content_update_delay"

    invoke-static {v3, v9}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    const-string v10, "trigger_max_content_delay"

    invoke-static {v3, v10}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    const-string v11, "content_uri_triggers"

    invoke-static {v3, v11}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v11

    const-string v12, "id"

    invoke-static {v3, v12}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v12

    const-string v13, "state"

    invoke-static {v3, v13}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v13

    const-string v14, "worker_class_name"

    invoke-static {v3, v14}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v14

    const-string v15, "input_merger_class_name"

    invoke-static {v3, v15}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v15

    const-string v0, "input"

    invoke-static {v3, v0}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0
    :try_end_60
    .catchall {:try_start_12 .. :try_end_60} :catchall_200

    move-object/from16 v16, v1

    :try_start_62
    const-string v1, "output"

    invoke-static {v3, v1}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    const-string v2, "initial_delay"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v17, v2

    const-string v2, "interval_duration"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v18, v2

    const-string v2, "flex_duration"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v19, v2

    const-string v2, "run_attempt_count"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v20, v2

    const-string v2, "backoff_policy"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v21, v2

    const-string v2, "backoff_delay_duration"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v22, v2

    const-string v2, "period_start_time"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v23, v2

    const-string v2, "minimum_retention_duration"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v24, v2

    const-string v2, "schedule_requested_at"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v25, v2

    const-string v2, "run_in_foreground"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v26, v2

    const-string v2, "out_of_quota_policy"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v27, v2

    new-instance v2, Ljava/util/ArrayList;

    move/from16 v28, v1

    invoke-interface {v3}, Landroid/database/Cursor;->getCount()I

    move-result v1

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    :goto_cb
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_1f9

    invoke-interface {v3, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    move/from16 v29, v12

    invoke-interface {v3, v14}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    move/from16 v30, v14

    new-instance v14, Lk2/c;

    invoke-direct {v14}, Lk2/c;-><init>()V

    invoke-interface {v3, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v31

    move/from16 v32, v4

    invoke-static/range {v31 .. v31}, Lt2/b0;->c(I)Lk2/l;

    move-result-object v4

    iput-object v4, v14, Lk2/c;->a:Lk2/l;

    invoke-interface {v3, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    const/16 v31, 0x1

    if-eqz v4, :cond_f8

    const/4 v4, 0x1

    goto :goto_f9

    :cond_f8
    const/4 v4, 0x0

    :goto_f9
    iput-boolean v4, v14, Lk2/c;->b:Z

    invoke-interface {v3, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    if-eqz v4, :cond_103

    const/4 v4, 0x1

    goto :goto_104

    :cond_103
    const/4 v4, 0x0

    :goto_104
    iput-boolean v4, v14, Lk2/c;->c:Z

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    if-eqz v4, :cond_10e

    const/4 v4, 0x1

    goto :goto_10f

    :cond_10e
    const/4 v4, 0x0

    :goto_10f
    iput-boolean v4, v14, Lk2/c;->d:Z

    invoke-interface {v3, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    if-eqz v4, :cond_119

    const/4 v4, 0x1

    goto :goto_11a

    :cond_119
    const/4 v4, 0x0

    :goto_11a
    iput-boolean v4, v14, Lk2/c;->e:Z

    move/from16 v33, v5

    invoke-interface {v3, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    iput-wide v4, v14, Lk2/c;->f:J

    invoke-interface {v3, v10}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    iput-wide v4, v14, Lk2/c;->g:J

    invoke-interface {v3, v11}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v4

    invoke-static {v4}, Lt2/b0;->a([B)Lk2/d;

    move-result-object v4

    iput-object v4, v14, Lk2/c;->h:Lk2/d;

    new-instance v4, Lt2/p;

    invoke-direct {v4, v1, v12}, Lt2/p;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-static {v1}, Lt2/b0;->e(I)Lk2/p;

    move-result-object v1

    iput-object v1, v4, Lt2/p;->b:Lk2/p;

    invoke-interface {v3, v15}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v4, Lt2/p;->d:Ljava/lang/String;

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v1

    invoke-static {v1}, Landroidx/work/b;->a([B)Landroidx/work/b;

    move-result-object v1

    iput-object v1, v4, Lt2/p;->e:Landroidx/work/b;

    move/from16 v1, v28

    invoke-interface {v3, v1}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v5

    invoke-static {v5}, Landroidx/work/b;->a([B)Landroidx/work/b;

    move-result-object v5

    iput-object v5, v4, Lt2/p;->f:Landroidx/work/b;

    move v12, v0

    move/from16 v28, v1

    move/from16 v5, v17

    invoke-interface {v3, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    iput-wide v0, v4, Lt2/p;->g:J

    move/from16 v17, v5

    move v1, v6

    move/from16 v0, v18

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    iput-wide v5, v4, Lt2/p;->h:J

    move/from16 v18, v0

    move v6, v1

    move/from16 v5, v19

    invoke-interface {v3, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    iput-wide v0, v4, Lt2/p;->i:J

    move/from16 v0, v20

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    iput v1, v4, Lt2/p;->k:I

    move/from16 v1, v21

    invoke-interface {v3, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v19

    move/from16 v20, v0

    invoke-static/range {v19 .. v19}, Lt2/b0;->b(I)Lk2/a;

    move-result-object v0

    iput-object v0, v4, Lt2/p;->l:Lk2/a;

    move/from16 v19, v5

    move/from16 v21, v6

    move/from16 v0, v22

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    iput-wide v5, v4, Lt2/p;->m:J

    move/from16 v22, v0

    move v6, v1

    move/from16 v5, v23

    invoke-interface {v3, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    iput-wide v0, v4, Lt2/p;->n:J

    move/from16 v23, v5

    move v1, v6

    move/from16 v0, v24

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    iput-wide v5, v4, Lt2/p;->o:J

    move/from16 v24, v0

    move v6, v1

    move/from16 v5, v25

    invoke-interface {v3, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    iput-wide v0, v4, Lt2/p;->p:J

    move/from16 v0, v26

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    if-eqz v1, :cond_1cd

    const/4 v1, 0x1

    goto :goto_1ce

    :cond_1cd
    const/4 v1, 0x0

    :goto_1ce
    iput-boolean v1, v4, Lt2/p;->q:Z

    move/from16 v1, v27

    invoke-interface {v3, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v25

    move/from16 v26, v0

    invoke-static/range {v25 .. v25}, Lt2/b0;->d(I)Lk2/o;

    move-result-object v0

    iput-object v0, v4, Lt2/p;->r:Lk2/o;

    iput-object v14, v4, Lt2/p;->j:Lk2/c;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1e3
    .catchall {:try_start_62 .. :try_end_1e3} :catchall_1f7

    move/from16 v0, v21

    move/from16 v21, v6

    move v6, v0

    move/from16 v27, v1

    move/from16 v25, v5

    move v0, v12

    move/from16 v12, v29

    move/from16 v14, v30

    move/from16 v4, v32

    move/from16 v5, v33

    goto/16 :goto_cb

    :catchall_1f7
    move-exception v0

    goto :goto_203

    :cond_1f9
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {v16 .. v16}, Lv1/i;->l()V

    return-object v2

    :catchall_200
    move-exception v0

    move-object/from16 v16, v1

    :goto_203
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {v16 .. v16}, Lv1/i;->l()V

    throw v0
.end method

.method public final e()Ljava/util/ArrayList;
    .registers 35

    const/4 v0, 0x0

    const-string v1, "SELECT `required_network_type`, `requires_charging`, `requires_device_idle`, `requires_battery_not_low`, `requires_storage_not_low`, `trigger_content_update_delay`, `trigger_max_content_delay`, `content_uri_triggers`, `WorkSpec`.`id` AS `id`, `WorkSpec`.`state` AS `state`, `WorkSpec`.`worker_class_name` AS `worker_class_name`, `WorkSpec`.`input_merger_class_name` AS `input_merger_class_name`, `WorkSpec`.`input` AS `input`, `WorkSpec`.`output` AS `output`, `WorkSpec`.`initial_delay` AS `initial_delay`, `WorkSpec`.`interval_duration` AS `interval_duration`, `WorkSpec`.`flex_duration` AS `flex_duration`, `WorkSpec`.`run_attempt_count` AS `run_attempt_count`, `WorkSpec`.`backoff_policy` AS `backoff_policy`, `WorkSpec`.`backoff_delay_duration` AS `backoff_delay_duration`, `WorkSpec`.`period_start_time` AS `period_start_time`, `WorkSpec`.`minimum_retention_duration` AS `minimum_retention_duration`, `WorkSpec`.`schedule_requested_at` AS `schedule_requested_at`, `WorkSpec`.`run_in_foreground` AS `run_in_foreground`, `WorkSpec`.`out_of_quota_policy` AS `out_of_quota_policy` FROM workspec WHERE state=0 AND schedule_requested_at<>-1"

    invoke-static {v0, v1}, Lv1/i;->d(ILjava/lang/String;)Lv1/i;

    move-result-object v1

    move-object/from16 v2, p0

    iget-object v3, v2, Lt2/z;->a:Landroidx/work/impl/WorkDatabase_Impl;

    invoke-virtual {v3}, Lv1/g;->b()V

    invoke-virtual {v3, v1}, Lv1/g;->g(Lz1/c;)Landroid/database/Cursor;

    move-result-object v3

    :try_start_12
    const-string v4, "required_network_type"

    invoke-static {v3, v4}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    const-string v5, "requires_charging"

    invoke-static {v3, v5}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    const-string v6, "requires_device_idle"

    invoke-static {v3, v6}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    const-string v7, "requires_battery_not_low"

    invoke-static {v3, v7}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    const-string v8, "requires_storage_not_low"

    invoke-static {v3, v8}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    const-string v9, "trigger_content_update_delay"

    invoke-static {v3, v9}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    const-string v10, "trigger_max_content_delay"

    invoke-static {v3, v10}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    const-string v11, "content_uri_triggers"

    invoke-static {v3, v11}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v11

    const-string v12, "id"

    invoke-static {v3, v12}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v12

    const-string v13, "state"

    invoke-static {v3, v13}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v13

    const-string v14, "worker_class_name"

    invoke-static {v3, v14}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v14

    const-string v15, "input_merger_class_name"

    invoke-static {v3, v15}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v15

    const-string v0, "input"

    invoke-static {v3, v0}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0
    :try_end_60
    .catchall {:try_start_12 .. :try_end_60} :catchall_200

    move-object/from16 v16, v1

    :try_start_62
    const-string v1, "output"

    invoke-static {v3, v1}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    const-string v2, "initial_delay"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v17, v2

    const-string v2, "interval_duration"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v18, v2

    const-string v2, "flex_duration"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v19, v2

    const-string v2, "run_attempt_count"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v20, v2

    const-string v2, "backoff_policy"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v21, v2

    const-string v2, "backoff_delay_duration"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v22, v2

    const-string v2, "period_start_time"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v23, v2

    const-string v2, "minimum_retention_duration"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v24, v2

    const-string v2, "schedule_requested_at"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v25, v2

    const-string v2, "run_in_foreground"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v26, v2

    const-string v2, "out_of_quota_policy"

    invoke-static {v3, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    move/from16 v27, v2

    new-instance v2, Ljava/util/ArrayList;

    move/from16 v28, v1

    invoke-interface {v3}, Landroid/database/Cursor;->getCount()I

    move-result v1

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    :goto_cb
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_1f9

    invoke-interface {v3, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    move/from16 v29, v12

    invoke-interface {v3, v14}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    move/from16 v30, v14

    new-instance v14, Lk2/c;

    invoke-direct {v14}, Lk2/c;-><init>()V

    invoke-interface {v3, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v31

    move/from16 v32, v4

    invoke-static/range {v31 .. v31}, Lt2/b0;->c(I)Lk2/l;

    move-result-object v4

    iput-object v4, v14, Lk2/c;->a:Lk2/l;

    invoke-interface {v3, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    const/16 v31, 0x1

    if-eqz v4, :cond_f8

    const/4 v4, 0x1

    goto :goto_f9

    :cond_f8
    const/4 v4, 0x0

    :goto_f9
    iput-boolean v4, v14, Lk2/c;->b:Z

    invoke-interface {v3, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    if-eqz v4, :cond_103

    const/4 v4, 0x1

    goto :goto_104

    :cond_103
    const/4 v4, 0x0

    :goto_104
    iput-boolean v4, v14, Lk2/c;->c:Z

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    if-eqz v4, :cond_10e

    const/4 v4, 0x1

    goto :goto_10f

    :cond_10e
    const/4 v4, 0x0

    :goto_10f
    iput-boolean v4, v14, Lk2/c;->d:Z

    invoke-interface {v3, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    if-eqz v4, :cond_119

    const/4 v4, 0x1

    goto :goto_11a

    :cond_119
    const/4 v4, 0x0

    :goto_11a
    iput-boolean v4, v14, Lk2/c;->e:Z

    move/from16 v33, v5

    invoke-interface {v3, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    iput-wide v4, v14, Lk2/c;->f:J

    invoke-interface {v3, v10}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    iput-wide v4, v14, Lk2/c;->g:J

    invoke-interface {v3, v11}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v4

    invoke-static {v4}, Lt2/b0;->a([B)Lk2/d;

    move-result-object v4

    iput-object v4, v14, Lk2/c;->h:Lk2/d;

    new-instance v4, Lt2/p;

    invoke-direct {v4, v1, v12}, Lt2/p;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-static {v1}, Lt2/b0;->e(I)Lk2/p;

    move-result-object v1

    iput-object v1, v4, Lt2/p;->b:Lk2/p;

    invoke-interface {v3, v15}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v4, Lt2/p;->d:Ljava/lang/String;

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v1

    invoke-static {v1}, Landroidx/work/b;->a([B)Landroidx/work/b;

    move-result-object v1

    iput-object v1, v4, Lt2/p;->e:Landroidx/work/b;

    move/from16 v1, v28

    invoke-interface {v3, v1}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v5

    invoke-static {v5}, Landroidx/work/b;->a([B)Landroidx/work/b;

    move-result-object v5

    iput-object v5, v4, Lt2/p;->f:Landroidx/work/b;

    move v12, v0

    move/from16 v28, v1

    move/from16 v5, v17

    invoke-interface {v3, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    iput-wide v0, v4, Lt2/p;->g:J

    move/from16 v17, v5

    move v1, v6

    move/from16 v0, v18

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    iput-wide v5, v4, Lt2/p;->h:J

    move/from16 v18, v0

    move v6, v1

    move/from16 v5, v19

    invoke-interface {v3, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    iput-wide v0, v4, Lt2/p;->i:J

    move/from16 v0, v20

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    iput v1, v4, Lt2/p;->k:I

    move/from16 v1, v21

    invoke-interface {v3, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v19

    move/from16 v20, v0

    invoke-static/range {v19 .. v19}, Lt2/b0;->b(I)Lk2/a;

    move-result-object v0

    iput-object v0, v4, Lt2/p;->l:Lk2/a;

    move/from16 v19, v5

    move/from16 v21, v6

    move/from16 v0, v22

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    iput-wide v5, v4, Lt2/p;->m:J

    move/from16 v22, v0

    move v6, v1

    move/from16 v5, v23

    invoke-interface {v3, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    iput-wide v0, v4, Lt2/p;->n:J

    move/from16 v23, v5

    move v1, v6

    move/from16 v0, v24

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    iput-wide v5, v4, Lt2/p;->o:J

    move/from16 v24, v0

    move v6, v1

    move/from16 v5, v25

    invoke-interface {v3, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    iput-wide v0, v4, Lt2/p;->p:J

    move/from16 v0, v26

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    if-eqz v1, :cond_1cd

    const/4 v1, 0x1

    goto :goto_1ce

    :cond_1cd
    const/4 v1, 0x0

    :goto_1ce
    iput-boolean v1, v4, Lt2/p;->q:Z

    move/from16 v1, v27

    invoke-interface {v3, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v25

    move/from16 v26, v0

    invoke-static/range {v25 .. v25}, Lt2/b0;->d(I)Lk2/o;

    move-result-object v0

    iput-object v0, v4, Lt2/p;->r:Lk2/o;

    iput-object v14, v4, Lt2/p;->j:Lk2/c;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1e3
    .catchall {:try_start_62 .. :try_end_1e3} :catchall_1f7

    move/from16 v0, v21

    move/from16 v21, v6

    move v6, v0

    move/from16 v27, v1

    move/from16 v25, v5

    move v0, v12

    move/from16 v12, v29

    move/from16 v14, v30

    move/from16 v4, v32

    move/from16 v5, v33

    goto/16 :goto_cb

    :catchall_1f7
    move-exception v0

    goto :goto_203

    :cond_1f9
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {v16 .. v16}, Lv1/i;->l()V

    return-object v2

    :catchall_200
    move-exception v0

    move-object/from16 v16, v1

    :goto_203
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {v16 .. v16}, Lv1/i;->l()V

    throw v0
.end method

.method public final f(Ljava/lang/String;)Lk2/p;
    .registers 4

    const/4 v0, 0x1

    const-string v1, "SELECT state FROM workspec WHERE id=?"

    invoke-static {v0, v1}, Lv1/i;->d(ILjava/lang/String;)Lv1/i;

    move-result-object v1

    if-nez p1, :cond_d

    invoke-virtual {v1, v0}, Lv1/i;->i(I)V

    goto :goto_10

    :cond_d
    invoke-virtual {v1, v0, p1}, Lv1/i;->k(ILjava/lang/String;)V

    :goto_10
    iget-object p1, p0, Lt2/z;->a:Landroidx/work/impl/WorkDatabase_Impl;

    invoke-virtual {p1}, Lv1/g;->b()V

    invoke-virtual {p1, v1}, Lv1/g;->g(Lz1/c;)Landroid/database/Cursor;

    move-result-object p1

    :try_start_19
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_2b

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    invoke-static {v0}, Lt2/b0;->e(I)Lk2/p;

    move-result-object v0
    :try_end_28
    .catchall {:try_start_19 .. :try_end_28} :catchall_29

    goto :goto_2c

    :catchall_29
    move-exception v0

    goto :goto_33

    :cond_2b
    const/4 v0, 0x0

    :goto_2c
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lv1/i;->l()V

    return-object v0

    :goto_33
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lv1/i;->l()V

    throw v0
.end method

.method public final g()Ljava/util/ArrayList;
    .registers 5

    const/4 v0, 0x1

    const-string v1, "SELECT id FROM workspec WHERE state NOT IN (2, 3, 5) AND id IN (SELECT work_spec_id FROM workname WHERE name=?)"

    invoke-static {v0, v1}, Lv1/i;->d(ILjava/lang/String;)Lv1/i;

    move-result-object v1

    invoke-virtual {v1, v0}, Lv1/i;->i(I)V

    iget-object v0, p0, Lt2/z;->a:Landroidx/work/impl/WorkDatabase_Impl;

    invoke-virtual {v0}, Lv1/g;->b()V

    invoke-virtual {v0, v1}, Lv1/g;->g(Lz1/c;)Landroid/database/Cursor;

    move-result-object v0

    :try_start_13
    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    :goto_1c
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_2d

    const/4 v3, 0x0

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2a
    .catchall {:try_start_13 .. :try_end_2a} :catchall_2b

    goto :goto_1c

    :catchall_2b
    move-exception v2

    goto :goto_34

    :cond_2d
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lv1/i;->l()V

    return-object v2

    :goto_34
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lv1/i;->l()V

    throw v2
.end method

.method public final h(Ljava/lang/String;)Lt2/p;
    .registers 29

    move-object/from16 v0, p1

    const/4 v1, 0x1

    const-string v2, "SELECT `required_network_type`, `requires_charging`, `requires_device_idle`, `requires_battery_not_low`, `requires_storage_not_low`, `trigger_content_update_delay`, `trigger_max_content_delay`, `content_uri_triggers`, `WorkSpec`.`id` AS `id`, `WorkSpec`.`state` AS `state`, `WorkSpec`.`worker_class_name` AS `worker_class_name`, `WorkSpec`.`input_merger_class_name` AS `input_merger_class_name`, `WorkSpec`.`input` AS `input`, `WorkSpec`.`output` AS `output`, `WorkSpec`.`initial_delay` AS `initial_delay`, `WorkSpec`.`interval_duration` AS `interval_duration`, `WorkSpec`.`flex_duration` AS `flex_duration`, `WorkSpec`.`run_attempt_count` AS `run_attempt_count`, `WorkSpec`.`backoff_policy` AS `backoff_policy`, `WorkSpec`.`backoff_delay_duration` AS `backoff_delay_duration`, `WorkSpec`.`period_start_time` AS `period_start_time`, `WorkSpec`.`minimum_retention_duration` AS `minimum_retention_duration`, `WorkSpec`.`schedule_requested_at` AS `schedule_requested_at`, `WorkSpec`.`run_in_foreground` AS `run_in_foreground`, `WorkSpec`.`out_of_quota_policy` AS `out_of_quota_policy` FROM workspec WHERE id=?"

    invoke-static {v1, v2}, Lv1/i;->d(ILjava/lang/String;)Lv1/i;

    move-result-object v2

    if-nez v0, :cond_11

    invoke-virtual {v2, v1}, Lv1/i;->i(I)V

    :goto_e
    move-object/from16 v3, p0

    goto :goto_15

    :cond_11
    invoke-virtual {v2, v1, v0}, Lv1/i;->k(ILjava/lang/String;)V

    goto :goto_e

    :goto_15
    iget-object v0, v3, Lt2/z;->a:Landroidx/work/impl/WorkDatabase_Impl;

    invoke-virtual {v0}, Lv1/g;->b()V

    invoke-virtual {v0, v2}, Lv1/g;->g(Lz1/c;)Landroid/database/Cursor;

    move-result-object v4

    :try_start_1e
    const-string v0, "required_network_type"

    invoke-static {v4, v0}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    const-string v5, "requires_charging"

    invoke-static {v4, v5}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    const-string v6, "requires_device_idle"

    invoke-static {v4, v6}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    const-string v7, "requires_battery_not_low"

    invoke-static {v4, v7}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    const-string v8, "requires_storage_not_low"

    invoke-static {v4, v8}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    const-string v9, "trigger_content_update_delay"

    invoke-static {v4, v9}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    const-string v10, "trigger_max_content_delay"

    invoke-static {v4, v10}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    const-string v11, "content_uri_triggers"

    invoke-static {v4, v11}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v11

    const-string v12, "id"

    invoke-static {v4, v12}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v12

    const-string v13, "state"

    invoke-static {v4, v13}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v13

    const-string v14, "worker_class_name"

    invoke-static {v4, v14}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v14

    const-string v15, "input_merger_class_name"

    invoke-static {v4, v15}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v15

    const-string v1, "input"

    invoke-static {v4, v1}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1
    :try_end_6c
    .catchall {:try_start_1e .. :try_end_6c} :catchall_1c7

    move-object/from16 v16, v2

    :try_start_6e
    const-string v2, "output"

    invoke-static {v4, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    const-string v3, "initial_delay"

    invoke-static {v4, v3}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    move/from16 p1, v3

    const-string v3, "interval_duration"

    invoke-static {v4, v3}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    move/from16 v17, v3

    const-string v3, "flex_duration"

    invoke-static {v4, v3}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    move/from16 v18, v3

    const-string v3, "run_attempt_count"

    invoke-static {v4, v3}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    move/from16 v19, v3

    const-string v3, "backoff_policy"

    invoke-static {v4, v3}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    move/from16 v20, v3

    const-string v3, "backoff_delay_duration"

    invoke-static {v4, v3}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    move/from16 v21, v3

    const-string v3, "period_start_time"

    invoke-static {v4, v3}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    move/from16 v22, v3

    const-string v3, "minimum_retention_duration"

    invoke-static {v4, v3}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    move/from16 v23, v3

    const-string v3, "schedule_requested_at"

    invoke-static {v4, v3}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    move/from16 v24, v3

    const-string v3, "run_in_foreground"

    invoke-static {v4, v3}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    move/from16 v25, v3

    const-string v3, "out_of_quota_policy"

    invoke-static {v4, v3}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v26

    if-eqz v26, :cond_1bf

    invoke-interface {v4, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-interface {v4, v14}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    move/from16 v26, v3

    new-instance v3, Lk2/c;

    invoke-direct {v3}, Lk2/c;-><init>()V

    invoke-interface {v4, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    invoke-static {v0}, Lt2/b0;->c(I)Lk2/l;

    move-result-object v0

    iput-object v0, v3, Lk2/c;->a:Lk2/l;

    invoke-interface {v4, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    const/4 v5, 0x0

    if-eqz v0, :cond_f2

    const/4 v0, 0x1

    goto :goto_f3

    :cond_f2
    const/4 v0, 0x0

    :goto_f3
    iput-boolean v0, v3, Lk2/c;->b:Z

    invoke-interface {v4, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    if-eqz v0, :cond_fd

    const/4 v0, 0x1

    goto :goto_fe

    :cond_fd
    const/4 v0, 0x0

    :goto_fe
    iput-boolean v0, v3, Lk2/c;->c:Z

    invoke-interface {v4, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    if-eqz v0, :cond_108

    const/4 v0, 0x1

    goto :goto_109

    :cond_108
    const/4 v0, 0x0

    :goto_109
    iput-boolean v0, v3, Lk2/c;->d:Z

    invoke-interface {v4, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    if-eqz v0, :cond_113

    const/4 v0, 0x1

    goto :goto_114

    :cond_113
    const/4 v0, 0x0

    :goto_114
    iput-boolean v0, v3, Lk2/c;->e:Z

    invoke-interface {v4, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    iput-wide v6, v3, Lk2/c;->f:J

    invoke-interface {v4, v10}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    iput-wide v6, v3, Lk2/c;->g:J

    invoke-interface {v4, v11}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v0

    invoke-static {v0}, Lt2/b0;->a([B)Lk2/d;

    move-result-object v0

    iput-object v0, v3, Lk2/c;->h:Lk2/d;

    new-instance v0, Lt2/p;

    invoke-direct {v0, v12, v14}, Lt2/p;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    invoke-static {v6}, Lt2/b0;->e(I)Lk2/p;

    move-result-object v6

    iput-object v6, v0, Lt2/p;->b:Lk2/p;

    invoke-interface {v4, v15}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v0, Lt2/p;->d:Ljava/lang/String;

    invoke-interface {v4, v1}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v1

    invoke-static {v1}, Landroidx/work/b;->a([B)Landroidx/work/b;

    move-result-object v1

    iput-object v1, v0, Lt2/p;->e:Landroidx/work/b;

    invoke-interface {v4, v2}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v1

    invoke-static {v1}, Landroidx/work/b;->a([B)Landroidx/work/b;

    move-result-object v1

    iput-object v1, v0, Lt2/p;->f:Landroidx/work/b;

    move/from16 v1, p1

    invoke-interface {v4, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    iput-wide v1, v0, Lt2/p;->g:J

    move/from16 v1, v17

    invoke-interface {v4, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    iput-wide v1, v0, Lt2/p;->h:J

    move/from16 v1, v18

    invoke-interface {v4, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    iput-wide v1, v0, Lt2/p;->i:J

    move/from16 v1, v19

    invoke-interface {v4, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    iput v1, v0, Lt2/p;->k:I

    move/from16 v1, v20

    invoke-interface {v4, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-static {v1}, Lt2/b0;->b(I)Lk2/a;

    move-result-object v1

    iput-object v1, v0, Lt2/p;->l:Lk2/a;

    move/from16 v1, v21

    invoke-interface {v4, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    iput-wide v1, v0, Lt2/p;->m:J

    move/from16 v1, v22

    invoke-interface {v4, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    iput-wide v1, v0, Lt2/p;->n:J

    move/from16 v1, v23

    invoke-interface {v4, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    iput-wide v1, v0, Lt2/p;->o:J

    move/from16 v1, v24

    invoke-interface {v4, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    iput-wide v1, v0, Lt2/p;->p:J

    move/from16 v1, v25

    invoke-interface {v4, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    if-eqz v1, :cond_1ab

    const/4 v1, 0x1

    goto :goto_1ac

    :cond_1ab
    const/4 v1, 0x0

    :goto_1ac
    iput-boolean v1, v0, Lt2/p;->q:Z

    move/from16 v1, v26

    invoke-interface {v4, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-static {v1}, Lt2/b0;->d(I)Lk2/o;

    move-result-object v1

    iput-object v1, v0, Lt2/p;->r:Lk2/o;

    iput-object v3, v0, Lt2/p;->j:Lk2/c;
    :try_end_1bc
    .catchall {:try_start_6e .. :try_end_1bc} :catchall_1bd

    goto :goto_1c0

    :catchall_1bd
    move-exception v0

    goto :goto_1ca

    :cond_1bf
    const/4 v0, 0x0

    :goto_1c0
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {v16 .. v16}, Lv1/i;->l()V

    return-object v0

    :catchall_1c7
    move-exception v0

    move-object/from16 v16, v2

    :goto_1ca
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {v16 .. v16}, Lv1/i;->l()V

    throw v0
.end method

.method public final i()Ljava/util/ArrayList;
    .registers 8

    const/4 v0, 0x1

    const-string v1, "SELECT id, state FROM workspec WHERE id IN (SELECT work_spec_id FROM workname WHERE name=?)"

    invoke-static {v0, v1}, Lv1/i;->d(ILjava/lang/String;)Lv1/i;

    move-result-object v1

    invoke-virtual {v1, v0}, Lv1/i;->i(I)V

    iget-object v0, p0, Lt2/z;->a:Landroidx/work/impl/WorkDatabase_Impl;

    invoke-virtual {v0}, Lv1/g;->b()V

    invoke-virtual {v0, v1}, Lv1/g;->g(Lz1/c;)Landroid/database/Cursor;

    move-result-object v0

    :try_start_13
    const-string v2, "id"

    invoke-static {v0, v2}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    const-string v3, "state"

    invoke-static {v0, v3}, Ljd/a;->d(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    new-instance v4, Ljava/util/ArrayList;

    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    :goto_28
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5

    if-eqz v5, :cond_49

    new-instance v5, Lt2/p$a;

    invoke-direct {v5}, Lt2/p$a;-><init>()V

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lt2/p$a;->a:Ljava/lang/String;

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    invoke-static {v6}, Lt2/b0;->e(I)Lk2/p;

    move-result-object v6

    iput-object v6, v5, Lt2/p$a;->b:Lk2/p;

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_46
    .catchall {:try_start_13 .. :try_end_46} :catchall_47

    goto :goto_28

    :catchall_47
    move-exception v2

    goto :goto_50

    :cond_49
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lv1/i;->l()V

    return-object v4

    :goto_50
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lv1/i;->l()V

    throw v2
.end method

.method public final j(Ljava/lang/String;)I
    .registers 6

    iget-object v0, p0, Lt2/z;->a:Landroidx/work/impl/WorkDatabase_Impl;

    invoke-virtual {v0}, Lv1/g;->b()V

    iget-object v1, p0, Lt2/z;->f:Lt2/v;

    invoke-virtual {v1}, Lv1/k;->a()La2/e;

    move-result-object v2

    const/4 v3, 0x1

    if-nez p1, :cond_12

    invoke-virtual {v2, v3}, La2/d;->d(I)V

    goto :goto_15

    :cond_12
    invoke-virtual {v2, v3, p1}, La2/d;->h(ILjava/lang/String;)V

    :goto_15
    invoke-virtual {v0}, Lv1/g;->c()V

    :try_start_18
    iget-object p1, v2, La2/e;->b:Landroid/database/sqlite/SQLiteStatement;

    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteStatement;->executeUpdateDelete()I

    move-result p1

    invoke-virtual {v0}, Lv1/g;->h()V
    :try_end_21
    .catchall {:try_start_18 .. :try_end_21} :catchall_28

    invoke-virtual {v0}, Lv1/g;->f()V

    invoke-virtual {v1, v2}, Lv1/k;->c(La2/e;)V

    return p1

    :catchall_28
    move-exception p1

    invoke-virtual {v0}, Lv1/g;->f()V

    invoke-virtual {v1, v2}, Lv1/k;->c(La2/e;)V

    throw p1
.end method

.method public final k(JLjava/lang/String;)I
    .registers 8

    iget-object v0, p0, Lt2/z;->a:Landroidx/work/impl/WorkDatabase_Impl;

    invoke-virtual {v0}, Lv1/g;->b()V

    iget-object v1, p0, Lt2/z;->h:Lt2/x;

    invoke-virtual {v1}, Lv1/k;->a()La2/e;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3, p1, p2}, La2/d;->b(IJ)V

    const/4 p1, 0x2

    if-nez p3, :cond_16

    invoke-virtual {v2, p1}, La2/d;->d(I)V

    goto :goto_19

    :cond_16
    invoke-virtual {v2, p1, p3}, La2/d;->h(ILjava/lang/String;)V

    :goto_19
    invoke-virtual {v0}, Lv1/g;->c()V

    :try_start_1c
    iget-object p1, v2, La2/e;->b:Landroid/database/sqlite/SQLiteStatement;

    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteStatement;->executeUpdateDelete()I

    move-result p1

    invoke-virtual {v0}, Lv1/g;->h()V
    :try_end_25
    .catchall {:try_start_1c .. :try_end_25} :catchall_2c

    invoke-virtual {v0}, Lv1/g;->f()V

    invoke-virtual {v1, v2}, Lv1/k;->c(La2/e;)V

    return p1

    :catchall_2c
    move-exception p1

    invoke-virtual {v0}, Lv1/g;->f()V

    invoke-virtual {v1, v2}, Lv1/k;->c(La2/e;)V

    throw p1
.end method

.method public final l(Ljava/lang/String;)I
    .registers 6

    iget-object v0, p0, Lt2/z;->a:Landroidx/work/impl/WorkDatabase_Impl;

    invoke-virtual {v0}, Lv1/g;->b()V

    iget-object v1, p0, Lt2/z;->g:Lt2/w;

    invoke-virtual {v1}, Lv1/k;->a()La2/e;

    move-result-object v2

    const/4 v3, 0x1

    if-nez p1, :cond_12

    invoke-virtual {v2, v3}, La2/d;->d(I)V

    goto :goto_15

    :cond_12
    invoke-virtual {v2, v3, p1}, La2/d;->h(ILjava/lang/String;)V

    :goto_15
    invoke-virtual {v0}, Lv1/g;->c()V

    :try_start_18
    iget-object p1, v2, La2/e;->b:Landroid/database/sqlite/SQLiteStatement;

    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteStatement;->executeUpdateDelete()I

    move-result p1

    invoke-virtual {v0}, Lv1/g;->h()V
    :try_end_21
    .catchall {:try_start_18 .. :try_end_21} :catchall_28

    invoke-virtual {v0}, Lv1/g;->f()V

    invoke-virtual {v1, v2}, Lv1/k;->c(La2/e;)V

    return p1

    :catchall_28
    move-exception p1

    invoke-virtual {v0}, Lv1/g;->f()V

    invoke-virtual {v1, v2}, Lv1/k;->c(La2/e;)V

    throw p1
.end method

.method public final m(Ljava/lang/String;Landroidx/work/b;)V
    .registers 7

    iget-object v0, p0, Lt2/z;->a:Landroidx/work/impl/WorkDatabase_Impl;

    invoke-virtual {v0}, Lv1/g;->b()V

    iget-object v1, p0, Lt2/z;->d:Lt2/t;

    invoke-virtual {v1}, Lv1/k;->a()La2/e;

    move-result-object v2

    invoke-static {p2}, Landroidx/work/b;->d(Landroidx/work/b;)[B

    move-result-object p2

    const/4 v3, 0x1

    if-nez p2, :cond_16

    invoke-virtual {v2, v3}, La2/d;->d(I)V

    goto :goto_19

    :cond_16
    invoke-virtual {v2, v3, p2}, La2/d;->a(I[B)V

    :goto_19
    const/4 p2, 0x2

    if-nez p1, :cond_20

    invoke-virtual {v2, p2}, La2/d;->d(I)V

    goto :goto_23

    :cond_20
    invoke-virtual {v2, p2, p1}, La2/d;->h(ILjava/lang/String;)V

    :goto_23
    invoke-virtual {v0}, Lv1/g;->c()V

    :try_start_26
    invoke-virtual {v2}, La2/e;->i()V

    invoke-virtual {v0}, Lv1/g;->h()V
    :try_end_2c
    .catchall {:try_start_26 .. :try_end_2c} :catchall_33

    invoke-virtual {v0}, Lv1/g;->f()V

    invoke-virtual {v1, v2}, Lv1/k;->c(La2/e;)V

    return-void

    :catchall_33
    move-exception p1

    invoke-virtual {v0}, Lv1/g;->f()V

    invoke-virtual {v1, v2}, Lv1/k;->c(La2/e;)V

    throw p1
.end method

.method public final n(JLjava/lang/String;)V
    .registers 8

    iget-object v0, p0, Lt2/z;->a:Landroidx/work/impl/WorkDatabase_Impl;

    invoke-virtual {v0}, Lv1/g;->b()V

    iget-object v1, p0, Lt2/z;->e:Lt2/u;

    invoke-virtual {v1}, Lv1/k;->a()La2/e;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3, p1, p2}, La2/d;->b(IJ)V

    const/4 p1, 0x2

    if-nez p3, :cond_16

    invoke-virtual {v2, p1}, La2/d;->d(I)V

    goto :goto_19

    :cond_16
    invoke-virtual {v2, p1, p3}, La2/d;->h(ILjava/lang/String;)V

    :goto_19
    invoke-virtual {v0}, Lv1/g;->c()V

    :try_start_1c
    invoke-virtual {v2}, La2/e;->i()V

    invoke-virtual {v0}, Lv1/g;->h()V
    :try_end_22
    .catchall {:try_start_1c .. :try_end_22} :catchall_29

    invoke-virtual {v0}, Lv1/g;->f()V

    invoke-virtual {v1, v2}, Lv1/k;->c(La2/e;)V

    return-void

    :catchall_29
    move-exception p1

    invoke-virtual {v0}, Lv1/g;->f()V

    invoke-virtual {v1, v2}, Lv1/k;->c(La2/e;)V

    throw p1
.end method

.method public final varargs o(Lk2/p;[Ljava/lang/String;)I
    .registers 9

    iget-object v0, p0, Lt2/z;->a:Landroidx/work/impl/WorkDatabase_Impl;

    invoke-virtual {v0}, Lv1/g;->b()V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "UPDATE workspec SET state=? WHERE id IN ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v2, p2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_f
    if-ge v4, v2, :cond_22

    const-string v5, "?"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v2, -0x1

    if-ge v4, v5, :cond_1f

    const-string v5, ","

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1f
    add-int/lit8 v4, v4, 0x1

    goto :goto_f

    :cond_22
    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lv1/g;->a()V

    invoke-virtual {v0}, Lv1/g;->b()V

    iget-object v2, v0, Lv1/g;->c:Lz1/b;

    invoke-interface {v2}, Lz1/b;->I()Lz1/a;

    move-result-object v2

    check-cast v2, La2/a;

    iget-object v2, v2, La2/a;->a:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v2, v1}, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;

    move-result-object v1

    invoke-static {p1}, Lt2/b0;->f(Lk2/p;)I

    move-result p1

    int-to-long v4, p1

    const/4 p1, 0x1

    invoke-virtual {v1, p1, v4, v5}, Landroid/database/sqlite/SQLiteProgram;->bindLong(IJ)V

    array-length p1, p2

    const/4 v2, 0x2

    :goto_4a
    if-ge v3, p1, :cond_5c

    aget-object v4, p2, v3

    if-nez v4, :cond_54

    invoke-virtual {v1, v2}, Landroid/database/sqlite/SQLiteProgram;->bindNull(I)V

    goto :goto_57

    :cond_54
    invoke-virtual {v1, v2, v4}, Landroid/database/sqlite/SQLiteProgram;->bindString(ILjava/lang/String;)V

    :goto_57
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_4a

    :cond_5c
    invoke-virtual {v0}, Lv1/g;->c()V

    :try_start_5f
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteStatement;->executeUpdateDelete()I

    move-result p1

    invoke-virtual {v0}, Lv1/g;->h()V
    :try_end_66
    .catchall {:try_start_5f .. :try_end_66} :catchall_6a

    invoke-virtual {v0}, Lv1/g;->f()V

    return p1

    :catchall_6a
    move-exception p1

    invoke-virtual {v0}, Lv1/g;->f()V

    throw p1
.end method
