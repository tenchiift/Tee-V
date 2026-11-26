###### Class u2.d (u2.d)
.class public final Lu2/d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field public static final c:Ljava/lang/String;


# instance fields
.field public final a:Ll2/f;

.field public final b:Ll2/b;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "EnqueueRunnable"

    invoke-static {v0}, Lk2/k;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lu2/d;->c:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ll2/f;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lu2/d;->a:Ll2/f;

    new-instance p1, Ll2/b;

    invoke-direct {p1}, Ll2/b;-><init>()V

    iput-object p1, p0, Lu2/d;->b:Ll2/b;

    return-void
.end method

.method public static a(Ll2/f;)Z
    .registers 27

    move-object/from16 v0, p0

    invoke-static {v0}, Ll2/f;->s(Ll2/f;)Ljava/util/HashSet;

    move-result-object v1

    iget-object v2, v0, Ll2/f;->a:Ll2/j;

    iget-object v3, v0, Ll2/f;->c:Ljava/util/List;

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/util/HashSet;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    iget-object v5, v0, Ll2/f;->b:Lk2/f;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iget-object v8, v2, Ll2/j;->c:Landroidx/work/impl/WorkDatabase;

    if-eqz v1, :cond_22

    array-length v10, v1

    if-lez v10, :cond_22

    const/4 v10, 0x1

    goto :goto_23

    :cond_22
    const/4 v10, 0x0

    :goto_23
    sget-object v11, Lk2/p;->c:Lk2/p;

    sget-object v12, Lk2/p;->f:Lk2/p;

    sget-object v13, Lk2/p;->d:Lk2/p;

    if-eqz v10, :cond_73

    array-length v14, v1

    const/4 v15, 0x0

    const/16 v16, 0x1

    const/16 v17, 0x0

    const/16 v18, 0x0

    :goto_33
    if-ge v15, v14, :cond_79

    aget-object v9, v1, v15

    invoke-virtual {v8}, Landroidx/work/impl/WorkDatabase;->n()Lt2/q;

    move-result-object v19

    move-object/from16 v4, v19

    check-cast v4, Lt2/z;

    invoke-virtual {v4, v9}, Lt2/z;->h(Ljava/lang/String;)Lt2/p;

    move-result-object v4

    if-nez v4, :cond_5d

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v1

    const-string v2, "Prerequisite "

    const-string v3, " doesn\'t exist; not enqueuing"

    invoke-static {v2, v9, v3}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Throwable;

    sget-object v3, Lu2/d;->c:Ljava/lang/String;

    invoke-virtual {v1, v3, v2, v4}, Lk2/k;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    :cond_59
    :goto_59
    const/4 v1, 0x1

    const/4 v4, 0x0

    goto/16 :goto_2f4

    :cond_5d
    iget-object v4, v4, Lt2/p;->b:Lk2/p;

    if-ne v4, v11, :cond_63

    const/4 v9, 0x1

    goto :goto_64

    :cond_63
    const/4 v9, 0x0

    :goto_64
    and-int v16, v16, v9

    if-ne v4, v13, :cond_6b

    const/16 v18, 0x1

    goto :goto_6f

    :cond_6b
    if-ne v4, v12, :cond_6f

    const/16 v17, 0x1

    :cond_6f
    :goto_6f
    add-int/lit8 v15, v15, 0x1

    const/4 v4, 0x0

    goto :goto_33

    :cond_73
    const/16 v16, 0x1

    const/16 v17, 0x0

    const/16 v18, 0x0

    :cond_79
    const/4 v4, 0x0

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    sget-object v9, Lk2/p;->a:Lk2/p;

    if-nez v4, :cond_1b3

    if-nez v10, :cond_1b3

    invoke-virtual {v8}, Landroidx/work/impl/WorkDatabase;->n()Lt2/q;

    move-result-object v14

    check-cast v14, Lt2/z;

    invoke-virtual {v14}, Lt2/z;->i()Ljava/util/ArrayList;

    move-result-object v14

    invoke-virtual {v14}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_1b3

    sget-object v15, Lk2/f;->b:Lk2/f;

    move-object/from16 v19, v3

    sget-object v3, Lk2/f;->c:Lk2/f;

    if-eq v5, v15, :cond_ec

    if-ne v5, v3, :cond_9f

    goto :goto_ec

    :cond_9f
    sget-object v3, Lk2/f;->a:Lk2/f;

    if-ne v5, v3, :cond_bb

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v5, 0x0

    :cond_a8
    if-ge v5, v3, :cond_bb

    invoke-virtual {v14, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v5, v5, 0x1

    check-cast v11, Lt2/p$a;

    iget-object v11, v11, Lt2/p$a;->b:Lk2/p;

    if-eq v11, v9, :cond_59

    sget-object v15, Lk2/p;->b:Lk2/p;

    if-ne v11, v15, :cond_a8

    goto :goto_59

    :cond_bb
    new-instance v3, Lu2/b;

    invoke-direct {v3, v2}, Lu2/b;-><init>(Ll2/j;)V

    invoke-virtual {v3}, Lu2/c;->run()V

    invoke-virtual {v8}, Landroidx/work/impl/WorkDatabase;->n()Lt2/q;

    move-result-object v3

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v11, 0x0

    :goto_cc
    if-ge v11, v5, :cond_e4

    invoke-virtual {v14, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    add-int/lit8 v11, v11, 0x1

    check-cast v15, Lt2/p$a;

    iget-object v15, v15, Lt2/p$a;->a:Ljava/lang/String;

    move-object/from16 v20, v3

    move-object/from16 v3, v20

    check-cast v3, Lt2/z;

    invoke-virtual {v3, v15}, Lt2/z;->a(Ljava/lang/String;)V

    move-object/from16 v3, v20

    goto :goto_cc

    :cond_e4
    move/from16 v20, v4

    move-object/from16 v21, v8

    const/4 v0, 0x0

    const/4 v3, 0x1

    goto/16 :goto_1bb

    :cond_ec
    :goto_ec
    invoke-virtual {v8}, Landroidx/work/impl/WorkDatabase;->i()Lo7/k;

    move-result-object v10

    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    move/from16 v20, v4

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v4

    move-object/from16 v21, v8

    const/4 v8, 0x0

    :goto_fe
    if-ge v8, v4, :cond_175

    invoke-virtual {v14, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v22

    add-int/lit8 v8, v8, 0x1

    move/from16 v23, v4

    move-object/from16 v4, v22

    check-cast v4, Lt2/p$a;

    move/from16 v22, v8

    iget-object v8, v4, Lt2/p$a;->a:Ljava/lang/String;

    move-object/from16 v24, v14

    iget-object v14, v10, Lo7/k;->a:Ljava/lang/Object;

    check-cast v14, Landroidx/work/impl/WorkDatabase_Impl;

    move-object/from16 v25, v10

    const-string v10, "SELECT COUNT(*)>0 FROM dependency WHERE prerequisite_id=?"

    const/4 v0, 0x1

    invoke-static {v0, v10}, Lv1/i;->d(ILjava/lang/String;)Lv1/i;

    move-result-object v10

    if-nez v8, :cond_125

    invoke-virtual {v10, v0}, Lv1/i;->i(I)V

    goto :goto_128

    :cond_125
    invoke-virtual {v10, v0, v8}, Lv1/i;->k(ILjava/lang/String;)V

    :goto_128
    invoke-virtual {v14}, Lv1/g;->b()V

    invoke-virtual {v14, v10}, Lv1/g;->g(Lz1/c;)Landroid/database/Cursor;

    move-result-object v8

    :try_start_12f
    invoke-interface {v8}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_140

    const/4 v0, 0x0

    invoke-interface {v8, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v14
    :try_end_13a
    .catchall {:try_start_12f .. :try_end_13a} :catchall_13e

    if-eqz v14, :cond_141

    const/4 v14, 0x1

    goto :goto_142

    :catchall_13e
    move-exception v0

    goto :goto_16e

    :cond_140
    const/4 v0, 0x0

    :cond_141
    const/4 v14, 0x0

    :goto_142
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    invoke-virtual {v10}, Lv1/i;->l()V

    if-nez v14, :cond_163

    iget-object v8, v4, Lt2/p$a;->b:Lk2/p;

    if-ne v8, v11, :cond_150

    const/4 v10, 0x1

    goto :goto_151

    :cond_150
    const/4 v10, 0x0

    :goto_151
    and-int v10, v16, v10

    if-ne v8, v13, :cond_158

    const/16 v18, 0x1

    goto :goto_15c

    :cond_158
    if-ne v8, v12, :cond_15c

    const/16 v17, 0x1

    :cond_15c
    :goto_15c
    iget-object v4, v4, Lt2/p$a;->a:Ljava/lang/String;

    invoke-virtual {v15, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move/from16 v16, v10

    :cond_163
    move-object/from16 v0, p0

    move/from16 v8, v22

    move/from16 v4, v23

    move-object/from16 v14, v24

    move-object/from16 v10, v25

    goto :goto_fe

    :goto_16e
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    invoke-virtual {v10}, Lv1/i;->l()V

    throw v0

    :cond_175
    const/4 v0, 0x0

    if-ne v5, v3, :cond_1a1

    if-nez v17, :cond_17c

    if-eqz v18, :cond_1a1

    :cond_17c
    invoke-virtual/range {v21 .. v21}, Landroidx/work/impl/WorkDatabase;->n()Lt2/q;

    move-result-object v3

    check-cast v3, Lt2/z;

    invoke-virtual {v3}, Lt2/z;->i()Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v8, 0x0

    :goto_18b
    if-ge v8, v5, :cond_19b

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v8, v8, 0x1

    check-cast v10, Lt2/p$a;

    iget-object v10, v10, Lt2/p$a;->a:Ljava/lang/String;

    invoke-virtual {v3, v10}, Lt2/z;->a(Ljava/lang/String;)V

    goto :goto_18b

    :cond_19b
    sget-object v15, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    const/4 v3, 0x0

    const/16 v17, 0x0

    goto :goto_1a3

    :cond_1a1
    move/from16 v3, v18

    :goto_1a3
    invoke-interface {v15, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    array-length v4, v1

    if-lez v4, :cond_1ae

    const/4 v10, 0x1

    goto :goto_1af

    :cond_1ae
    const/4 v10, 0x0

    :goto_1af
    move/from16 v18, v3

    :goto_1b1
    const/4 v3, 0x0

    goto :goto_1bb

    :cond_1b3
    move-object/from16 v19, v3

    move/from16 v20, v4

    move-object/from16 v21, v8

    const/4 v0, 0x0

    goto :goto_1b1

    :goto_1bb
    invoke-interface/range {v19 .. v19}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1bf
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2f0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lk2/r;

    iget-object v8, v5, Lk2/r;->b:Lt2/p;

    iget-object v11, v5, Lk2/r;->a:Ljava/util/UUID;

    if-eqz v10, :cond_1e2

    if-nez v16, :cond_1e2

    if-eqz v18, :cond_1d8

    iput-object v13, v8, Lt2/p;->b:Lk2/p;

    goto :goto_1ef

    :cond_1d8
    if-eqz v17, :cond_1dd

    iput-object v12, v8, Lt2/p;->b:Lk2/p;

    goto :goto_1ef

    :cond_1dd
    sget-object v14, Lk2/p;->e:Lk2/p;

    iput-object v14, v8, Lt2/p;->b:Lk2/p;

    goto :goto_1ef

    :cond_1e2
    invoke-virtual {v8}, Lt2/p;->c()Z

    move-result v14

    if-nez v14, :cond_1eb

    iput-wide v6, v8, Lt2/p;->n:J

    goto :goto_1ef

    :cond_1eb
    const-wide/16 v14, 0x0

    iput-wide v14, v8, Lt2/p;->n:J

    :goto_1ef
    sget v14, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v15, 0x17

    if-lt v14, v15, :cond_1fd

    const/16 v15, 0x19

    if-gt v14, v15, :cond_1fd

    invoke-static {v8}, Lu2/d;->b(Lt2/p;)V

    goto :goto_22a

    :cond_1fd
    const/16 v15, 0x16

    if-gt v14, v15, :cond_22a

    const-string v14, "androidx.work.impl.background.gcm.GcmScheduler"

    :try_start_203
    invoke-static {v14}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v14

    iget-object v15, v2, Ll2/j;->e:Ljava/util/List;

    invoke-interface {v15}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_20d
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_22a

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    check-cast v19, Ll2/d;

    invoke-virtual/range {v19 .. v19}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0
    :try_end_221
    .catch Ljava/lang/ClassNotFoundException; {:try_start_203 .. :try_end_221} :catch_229

    if-eqz v0, :cond_227

    invoke-static {v8}, Lu2/d;->b(Lt2/p;)V

    goto :goto_22a

    :cond_227
    const/4 v0, 0x0

    goto :goto_20d

    :catch_229
    nop

    :cond_22a
    :goto_22a
    iget-object v0, v8, Lt2/p;->b:Lk2/p;

    if-ne v0, v9, :cond_22f

    const/4 v3, 0x1

    :cond_22f
    invoke-virtual/range {v21 .. v21}, Landroidx/work/impl/WorkDatabase;->n()Lt2/q;

    move-result-object v0

    check-cast v0, Lt2/z;

    iget-object v14, v0, Lt2/z;->a:Landroidx/work/impl/WorkDatabase_Impl;

    invoke-virtual {v14}, Lv1/g;->b()V

    invoke-virtual {v14}, Lv1/g;->c()V

    :try_start_23d
    iget-object v0, v0, Lt2/z;->b:Lt2/r;

    invoke-virtual {v0, v8}, Lv1/b;->e(Ljava/lang/Object;)V

    invoke-virtual {v14}, Lv1/g;->h()V
    :try_end_245
    .catchall {:try_start_23d .. :try_end_245} :catchall_2eb

    invoke-virtual {v14}, Lv1/g;->f()V

    if-eqz v10, :cond_280

    array-length v0, v1

    const/4 v8, 0x0

    :goto_24c
    if-ge v8, v0, :cond_280

    aget-object v14, v1, v8

    new-instance v15, Lt2/a;

    move/from16 v19, v0

    invoke-virtual {v11}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v15, v0, v14}, Lt2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual/range {v21 .. v21}, Landroidx/work/impl/WorkDatabase;->i()Lo7/k;

    move-result-object v0

    iget-object v14, v0, Lo7/k;->a:Ljava/lang/Object;

    check-cast v14, Landroidx/work/impl/WorkDatabase_Impl;

    invoke-virtual {v14}, Lv1/g;->b()V

    invoke-virtual {v14}, Lv1/g;->c()V

    :try_start_269
    iget-object v0, v0, Lo7/k;->b:Ljava/lang/Object;

    check-cast v0, Lt2/b;

    invoke-virtual {v0, v15}, Lv1/b;->e(Ljava/lang/Object;)V

    invoke-virtual {v14}, Lv1/g;->h()V
    :try_end_273
    .catchall {:try_start_269 .. :try_end_273} :catchall_27b

    invoke-virtual {v14}, Lv1/g;->f()V

    add-int/lit8 v8, v8, 0x1

    move/from16 v0, v19

    goto :goto_24c

    :catchall_27b
    move-exception v0

    invoke-virtual {v14}, Lv1/g;->f()V

    throw v0

    :cond_280
    iget-object v0, v5, Lk2/r;->c:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_286
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2bc

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual/range {v21 .. v21}, Landroidx/work/impl/WorkDatabase;->o()Lo7/k;

    move-result-object v8

    new-instance v14, Lt2/a0;

    invoke-virtual {v11}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-direct {v14, v5, v15}, Lt2/a0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v5, v8, Lo7/k;->a:Ljava/lang/Object;

    check-cast v5, Landroidx/work/impl/WorkDatabase_Impl;

    invoke-virtual {v5}, Lv1/g;->b()V

    invoke-virtual {v5}, Lv1/g;->c()V

    :try_start_2a9
    iget-object v8, v8, Lo7/k;->b:Ljava/lang/Object;

    check-cast v8, Lt2/b;

    invoke-virtual {v8, v14}, Lv1/b;->e(Ljava/lang/Object;)V

    invoke-virtual {v5}, Lv1/g;->h()V
    :try_end_2b3
    .catchall {:try_start_2a9 .. :try_end_2b3} :catchall_2b7

    invoke-virtual {v5}, Lv1/g;->f()V

    goto :goto_286

    :catchall_2b7
    move-exception v0

    invoke-virtual {v5}, Lv1/g;->f()V

    throw v0

    :cond_2bc
    if-nez v20, :cond_2e8

    invoke-virtual/range {v21 .. v21}, Landroidx/work/impl/WorkDatabase;->l()Lk7/u0;

    move-result-object v0

    new-instance v5, Lt2/i;

    invoke-virtual {v11}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v5, v8}, Lt2/i;-><init>(Ljava/lang/String;)V

    iget-object v8, v0, Lk7/u0;->a:Ljava/lang/Object;

    check-cast v8, Landroidx/work/impl/WorkDatabase_Impl;

    invoke-virtual {v8}, Lv1/g;->b()V

    invoke-virtual {v8}, Lv1/g;->c()V

    :try_start_2d5
    iget-object v0, v0, Lk7/u0;->b:Ljava/lang/Object;

    check-cast v0, Lt2/j;

    invoke-virtual {v0, v5}, Lv1/b;->e(Ljava/lang/Object;)V

    invoke-virtual {v8}, Lv1/g;->h()V
    :try_end_2df
    .catchall {:try_start_2d5 .. :try_end_2df} :catchall_2e3

    invoke-virtual {v8}, Lv1/g;->f()V

    goto :goto_2e8

    :catchall_2e3
    move-exception v0

    invoke-virtual {v8}, Lv1/g;->f()V

    throw v0

    :cond_2e8
    :goto_2e8
    const/4 v0, 0x0

    goto/16 :goto_1bf

    :catchall_2eb
    move-exception v0

    invoke-virtual {v14}, Lv1/g;->f()V

    throw v0

    :cond_2f0
    const/4 v1, 0x1

    move-object/from16 v0, p0

    move v4, v3

    :goto_2f4
    iput-boolean v1, v0, Ll2/f;->f:Z

    return v4
.end method

.method public static b(Lt2/p;)V
    .registers 6

    iget-object v0, p0, Lt2/p;->j:Lk2/c;

    iget-object v1, p0, Lt2/p;->c:Ljava/lang/String;

    const-class v2, Landroidx/work/impl/workers/ConstraintTrackingWorker;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3d

    iget-boolean v3, v0, Lk2/c;->d:Z

    if-nez v3, :cond_18

    iget-boolean v0, v0, Lk2/c;->e:Z

    if-eqz v0, :cond_3d

    :cond_18
    new-instance v0, Landroidx/work/b$a;

    invoke-direct {v0}, Landroidx/work/b$a;-><init>()V

    iget-object v3, p0, Lt2/p;->e:Landroidx/work/b;

    iget-object v3, v3, Landroidx/work/b;->a:Ljava/util/HashMap;

    invoke-virtual {v0, v3}, Landroidx/work/b$a;->a(Ljava/util/Map;)V

    const-string v3, "androidx.work.impl.workers.ConstraintTrackingWorker.ARGUMENT_CLASS_NAME"

    iget-object v4, v0, Landroidx/work/b$a;->a:Ljava/util/HashMap;

    invoke-virtual {v4, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lt2/p;->c:Ljava/lang/String;

    new-instance v1, Landroidx/work/b;

    iget-object v0, v0, Landroidx/work/b$a;->a:Ljava/util/HashMap;

    invoke-direct {v1, v0}, Landroidx/work/b;-><init>(Ljava/util/HashMap;)V

    invoke-static {v1}, Landroidx/work/b;->d(Landroidx/work/b;)[B

    iput-object v1, p0, Lt2/p;->e:Landroidx/work/b;

    :cond_3d
    return-void
.end method


# virtual methods
.method public final run()V
    .registers 9

    iget-object v0, p0, Lu2/d;->b:Ll2/b;

    iget-object v1, p0, Lu2/d;->a:Ll2/f;

    iget-object v2, v1, Ll2/f;->a:Ll2/j;

    const-string v3, "WorkContinuation has cycles ("

    :try_start_8
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    iget-object v5, v1, Ll2/f;->d:Ljava/util/ArrayList;

    invoke-interface {v4, v5}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    invoke-static {v1}, Ll2/f;->s(Ll2/f;)Ljava/util/HashSet;

    move-result-object v5

    invoke-virtual {v4}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_1a
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2e

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1a

    const/4 v4, 0x1

    goto :goto_34

    :cond_2e
    iget-object v5, v1, Ll2/f;->d:Ljava/util/ArrayList;

    invoke-interface {v4, v5}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    const/4 v4, 0x0

    :goto_34
    if-nez v4, :cond_66

    iget-object v3, v2, Ll2/j;->c:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {v3}, Lv1/g;->c()V
    :try_end_3b
    .catchall {:try_start_8 .. :try_end_3b} :catchall_59

    :try_start_3b
    invoke-static {v1}, Lu2/d;->a(Ll2/f;)Z

    move-result v1

    invoke-virtual {v3}, Lv1/g;->h()V
    :try_end_42
    .catchall {:try_start_3b .. :try_end_42} :catchall_61

    :try_start_42
    invoke-virtual {v3}, Lv1/g;->f()V

    if-eqz v1, :cond_5b

    iget-object v1, v2, Ll2/j;->a:Landroid/content/Context;

    const-class v3, Landroidx/work/impl/background/systemalarm/RescheduleReceiver;

    const/4 v4, 0x1

    invoke-static {v1, v3, v4}, Lu2/f;->a(Landroid/content/Context;Ljava/lang/Class;Z)V

    iget-object v1, v2, Ll2/j;->b:Landroidx/work/a;

    iget-object v3, v2, Ll2/j;->c:Landroidx/work/impl/WorkDatabase;

    iget-object v2, v2, Ll2/j;->e:Ljava/util/List;

    invoke-static {v1, v3, v2}, Ll2/e;->a(Landroidx/work/a;Landroidx/work/impl/WorkDatabase;Ljava/util/List;)V

    goto :goto_5b

    :catchall_59
    move-exception v1

    goto :goto_7d

    :cond_5b
    :goto_5b
    sget-object v1, Lk2/n;->a:Lk2/n$a$c;

    invoke-virtual {v0, v1}, Ll2/b;->a(Lk2/n$a;)V

    return-void

    :catchall_61
    move-exception v1

    invoke-virtual {v3}, Lv1/g;->f()V

    throw v1

    :cond_66
    new-instance v2, Ljava/lang/IllegalStateException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_7d
    .catchall {:try_start_42 .. :try_end_7d} :catchall_59

    :goto_7d
    new-instance v2, Lk2/n$a$a;

    invoke-direct {v2, v1}, Lk2/n$a$a;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {v0, v2}, Ll2/b;->a(Lk2/n$a;)V

    return-void
.end method
