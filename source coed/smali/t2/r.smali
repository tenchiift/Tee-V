###### Class t2.r (t2.r)
.class public final Lt2/r;
.super Lv1/b;


# virtual methods
.method public final b()Ljava/lang/String;
    .registers 2

    const-string v0, "INSERT OR IGNORE INTO `WorkSpec` (`id`,`state`,`worker_class_name`,`input_merger_class_name`,`input`,`output`,`initial_delay`,`interval_duration`,`flex_duration`,`run_attempt_count`,`backoff_policy`,`backoff_delay_duration`,`period_start_time`,`minimum_retention_duration`,`schedule_requested_at`,`run_in_foreground`,`out_of_quota_policy`,`required_network_type`,`requires_charging`,`requires_device_idle`,`requires_battery_not_low`,`requires_storage_not_low`,`trigger_content_update_delay`,`trigger_max_content_delay`,`content_uri_triggers`) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)"

    return-object v0
.end method

.method public final d(La2/e;Ljava/lang/Object;)V
    .registers 19

    move-object/from16 v1, p1

    move-object/from16 v0, p2

    check-cast v0, Lt2/p;

    iget-object v2, v0, Lt2/p;->a:Ljava/lang/String;

    const/4 v3, 0x1

    if-nez v2, :cond_f

    invoke-virtual {v1, v3}, La2/d;->d(I)V

    goto :goto_12

    :cond_f
    invoke-virtual {v1, v3, v2}, La2/d;->h(ILjava/lang/String;)V

    :goto_12
    iget-object v2, v0, Lt2/p;->b:Lk2/p;

    invoke-static {v2}, Lt2/b0;->f(Lk2/p;)I

    move-result v2

    int-to-long v4, v2

    const/4 v2, 0x2

    invoke-virtual {v1, v2, v4, v5}, La2/d;->b(IJ)V

    iget-object v4, v0, Lt2/p;->c:Ljava/lang/String;

    const/4 v5, 0x3

    if-nez v4, :cond_26

    invoke-virtual {v1, v5}, La2/d;->d(I)V

    goto :goto_29

    :cond_26
    invoke-virtual {v1, v5, v4}, La2/d;->h(ILjava/lang/String;)V

    :goto_29
    iget-object v4, v0, Lt2/p;->d:Ljava/lang/String;

    const/4 v6, 0x4

    if-nez v4, :cond_32

    invoke-virtual {v1, v6}, La2/d;->d(I)V

    goto :goto_35

    :cond_32
    invoke-virtual {v1, v6, v4}, La2/d;->h(ILjava/lang/String;)V

    :goto_35
    iget-object v4, v0, Lt2/p;->e:Landroidx/work/b;

    invoke-static {v4}, Landroidx/work/b;->d(Landroidx/work/b;)[B

    move-result-object v4

    const/4 v7, 0x5

    if-nez v4, :cond_42

    invoke-virtual {v1, v7}, La2/d;->d(I)V

    goto :goto_45

    :cond_42
    invoke-virtual {v1, v7, v4}, La2/d;->a(I[B)V

    :goto_45
    iget-object v4, v0, Lt2/p;->f:Landroidx/work/b;

    invoke-static {v4}, Landroidx/work/b;->d(Landroidx/work/b;)[B

    move-result-object v4

    const/4 v8, 0x6

    if-nez v4, :cond_52

    invoke-virtual {v1, v8}, La2/d;->d(I)V

    goto :goto_55

    :cond_52
    invoke-virtual {v1, v8, v4}, La2/d;->a(I[B)V

    :goto_55
    const/4 v4, 0x7

    iget-wide v8, v0, Lt2/p;->g:J

    invoke-virtual {v1, v4, v8, v9}, La2/d;->b(IJ)V

    const/16 v4, 0x8

    iget-wide v8, v0, Lt2/p;->h:J

    invoke-virtual {v1, v4, v8, v9}, La2/d;->b(IJ)V

    const/16 v4, 0x9

    iget-wide v8, v0, Lt2/p;->i:J

    invoke-virtual {v1, v4, v8, v9}, La2/d;->b(IJ)V

    iget v4, v0, Lt2/p;->k:I

    int-to-long v8, v4

    const/16 v4, 0xa

    invoke-virtual {v1, v4, v8, v9}, La2/d;->b(IJ)V

    iget-object v4, v0, Lt2/p;->l:Lk2/a;

    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v8

    const-string v10, " to int"

    const-string v11, "Could not convert "

    if-eqz v8, :cond_96

    if-ne v8, v3, :cond_81

    const/4 v4, 0x1

    goto :goto_97

    :cond_81
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_96
    const/4 v4, 0x0

    :goto_97
    const/16 v8, 0xb

    int-to-long v12, v4

    invoke-virtual {v1, v8, v12, v13}, La2/d;->b(IJ)V

    const/16 v4, 0xc

    iget-wide v12, v0, Lt2/p;->m:J

    invoke-virtual {v1, v4, v12, v13}, La2/d;->b(IJ)V

    const/16 v4, 0xd

    iget-wide v12, v0, Lt2/p;->n:J

    invoke-virtual {v1, v4, v12, v13}, La2/d;->b(IJ)V

    const/16 v4, 0xe

    iget-wide v12, v0, Lt2/p;->o:J

    invoke-virtual {v1, v4, v12, v13}, La2/d;->b(IJ)V

    const/16 v4, 0xf

    iget-wide v12, v0, Lt2/p;->p:J

    invoke-virtual {v1, v4, v12, v13}, La2/d;->b(IJ)V

    iget-boolean v4, v0, Lt2/p;->q:Z

    const/16 v8, 0x10

    int-to-long v12, v4

    invoke-virtual {v1, v8, v12, v13}, La2/d;->b(IJ)V

    iget-object v4, v0, Lt2/p;->r:Lk2/o;

    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v8

    if-eqz v8, :cond_e2

    if-ne v8, v3, :cond_cd

    const/4 v4, 0x1

    goto :goto_e3

    :cond_cd
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_e2
    const/4 v4, 0x0

    :goto_e3
    const/16 v8, 0x11

    int-to-long v12, v4

    invoke-virtual {v1, v8, v12, v13}, La2/d;->b(IJ)V

    iget-object v0, v0, Lt2/p;->j:Lk2/c;

    const/16 v8, 0x17

    const/16 v12, 0x16

    const/16 v13, 0x15

    const/16 v14, 0x14

    const/16 v15, 0x13

    const/16 v7, 0x12

    if-eqz v0, :cond_1e1

    iget-object v9, v0, Lk2/c;->a:Lk2/l;

    invoke-virtual {v9}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    if-eqz v4, :cond_130

    if-eq v4, v3, :cond_131

    if-eq v4, v2, :cond_12e

    if-eq v4, v5, :cond_12c

    if-eq v4, v6, :cond_12a

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    if-lt v2, v3, :cond_115

    sget-object v2, Lk2/l;->f:Lk2/l;

    if-ne v9, v2, :cond_115

    const/4 v3, 0x5

    goto :goto_131

    :cond_115
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_12a
    const/4 v3, 0x4

    goto :goto_131

    :cond_12c
    const/4 v3, 0x3

    goto :goto_131

    :cond_12e
    const/4 v3, 0x2

    goto :goto_131

    :cond_130
    const/4 v3, 0x0

    :cond_131
    :goto_131
    int-to-long v2, v3

    invoke-virtual {v1, v7, v2, v3}, La2/d;->b(IJ)V

    iget-boolean v2, v0, Lk2/c;->b:Z

    int-to-long v2, v2

    invoke-virtual {v1, v15, v2, v3}, La2/d;->b(IJ)V

    iget-boolean v2, v0, Lk2/c;->c:Z

    int-to-long v2, v2

    invoke-virtual {v1, v14, v2, v3}, La2/d;->b(IJ)V

    iget-boolean v2, v0, Lk2/c;->d:Z

    int-to-long v2, v2

    invoke-virtual {v1, v13, v2, v3}, La2/d;->b(IJ)V

    iget-boolean v2, v0, Lk2/c;->e:Z

    int-to-long v2, v2

    invoke-virtual {v1, v12, v2, v3}, La2/d;->b(IJ)V

    iget-wide v2, v0, Lk2/c;->f:J

    invoke-virtual {v1, v8, v2, v3}, La2/d;->b(IJ)V

    iget-wide v2, v0, Lk2/c;->g:J

    const/16 v4, 0x18

    invoke-virtual {v1, v4, v2, v3}, La2/d;->b(IJ)V

    iget-object v0, v0, Lk2/c;->h:Lk2/d;

    iget-object v2, v0, Lk2/d;->a:Ljava/util/HashSet;

    iget-object v0, v0, Lk2/d;->a:Ljava/util/HashSet;

    invoke-virtual {v2}, Ljava/util/HashSet;->size()I

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_167

    goto :goto_1c0

    :cond_167
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    :try_start_16c
    new-instance v4, Ljava/io/ObjectOutputStream;

    invoke-direct {v4, v2}, Ljava/io/ObjectOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_171
    .catch Ljava/io/IOException; {:try_start_16c .. :try_end_171} :catch_1b2
    .catchall {:try_start_16c .. :try_end_171} :catchall_1af

    :try_start_171
    invoke-virtual {v0}, Ljava/util/HashSet;->size()I

    move-result v3

    invoke-virtual {v4, v3}, Ljava/io/ObjectOutputStream;->writeInt(I)V

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_17c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_19e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lk2/d$a;

    iget-object v5, v3, Lk2/d$a;->a:Landroid/net/Uri;

    invoke-virtual {v5}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/ObjectOutputStream;->writeUTF(Ljava/lang/String;)V

    iget-boolean v3, v3, Lk2/d$a;->b:Z

    invoke-virtual {v4, v3}, Ljava/io/ObjectOutputStream;->writeBoolean(Z)V
    :try_end_196
    .catch Ljava/io/IOException; {:try_start_171 .. :try_end_196} :catch_19b
    .catchall {:try_start_171 .. :try_end_196} :catchall_197

    goto :goto_17c

    :catchall_197
    move-exception v0

    move-object v1, v0

    move-object v3, v4

    goto :goto_1ce

    :catch_19b
    move-exception v0

    move-object v3, v4

    goto :goto_1b3

    :cond_19e
    :try_start_19e
    invoke-virtual {v4}, Ljava/io/ObjectOutputStream;->close()V
    :try_end_1a1
    .catch Ljava/io/IOException; {:try_start_19e .. :try_end_1a1} :catch_1a2

    goto :goto_1a6

    :catch_1a2
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1a6
    :goto_1a6
    :try_start_1a6
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_1a9
    .catch Ljava/io/IOException; {:try_start_1a6 .. :try_end_1a9} :catch_1aa

    goto :goto_1bc

    :catch_1aa
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_1bc

    :catchall_1af
    move-exception v0

    move-object v1, v0

    goto :goto_1ce

    :catch_1b2
    move-exception v0

    :goto_1b3
    :try_start_1b3
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_1b6
    .catchall {:try_start_1b3 .. :try_end_1b6} :catchall_1af

    if-eqz v3, :cond_1a6

    :try_start_1b8
    invoke-virtual {v3}, Ljava/io/ObjectOutputStream;->close()V
    :try_end_1bb
    .catch Ljava/io/IOException; {:try_start_1b8 .. :try_end_1bb} :catch_1a2

    goto :goto_1a6

    :goto_1bc
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    :goto_1c0
    if-nez v3, :cond_1c8

    const/16 v2, 0x19

    invoke-virtual {v1, v2}, La2/d;->d(I)V

    goto :goto_1cd

    :cond_1c8
    const/16 v2, 0x19

    invoke-virtual {v1, v2, v3}, La2/d;->a(I[B)V

    :goto_1cd
    return-void

    :goto_1ce
    if-eqz v3, :cond_1d8

    :try_start_1d0
    invoke-virtual {v3}, Ljava/io/ObjectOutputStream;->close()V
    :try_end_1d3
    .catch Ljava/io/IOException; {:try_start_1d0 .. :try_end_1d3} :catch_1d4

    goto :goto_1d8

    :catch_1d4
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1d8
    :goto_1d8
    :try_start_1d8
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_1db
    .catch Ljava/io/IOException; {:try_start_1d8 .. :try_end_1db} :catch_1dc

    goto :goto_1e0

    :catch_1dc
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1e0
    throw v1

    :cond_1e1
    invoke-virtual {v1, v7}, La2/d;->d(I)V

    invoke-virtual {v1, v15}, La2/d;->d(I)V

    invoke-virtual {v1, v14}, La2/d;->d(I)V

    invoke-virtual {v1, v13}, La2/d;->d(I)V

    invoke-virtual {v1, v12}, La2/d;->d(I)V

    invoke-virtual {v1, v8}, La2/d;->d(I)V

    const/16 v4, 0x18

    invoke-virtual {v1, v4}, La2/d;->d(I)V

    const/16 v2, 0x19

    invoke-virtual {v1, v2}, La2/d;->d(I)V

    return-void
.end method
