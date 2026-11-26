###### Class fg.b (fg.b)
.class public final Lfg/b;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Lcc/j<",
            "Ljava/lang/Long;",
            "Ljava/util/List<",
            "Lfg/c;",
            ">;>;>;"
        }
    .end annotation
.end field

.field public final b:Lcc/n;

.field public final c:Ld7/j;

.field public final d:Lag/l;

.field public volatile e:Z


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/b;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/util/LruCache;

    const/16 v1, 0xc8

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    iput-object v0, p0, Lfg/b;->a:Landroid/util/LruCache;

    new-instance v0, Lah/m0;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lah/m0;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v1, p0, Lfg/b;->b:Lcc/n;

    new-instance v0, Ld7/j;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lfg/b;->c:Ld7/j;

    new-instance v0, Lag/l;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Lag/l;-><init>(I)V

    iput-object v0, p0, Lfg/b;->d:Lag/l;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lfg/b;->e:Z

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    instance-of v0, p1, Lag/b0;

    if-eqz v0, :cond_37

    check-cast p1, Lag/b0;

    goto :goto_38

    :cond_37
    const/4 p1, 0x0

    :goto_38
    if-eqz p1, :cond_43

    new-instance v0, Lah/o;

    const/4 v1, 0x6

    invoke-direct {v0, p0, v1}, Lah/o;-><init>(Ljava/lang/Object;I)V

    invoke-interface {p1, v0}, Lag/b0;->a(Ljava/lang/Runnable;)V

    :cond_43
    return-void
.end method

.method public static b(Lfg/b;Ljava/lang/String;Ljava/lang/String;J)Ljava/util/List;
    .registers 15

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Ldc/u;->a:Ldc/u;

    const-string v1, "/"

    invoke-static {p1, v1, p2}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-boolean v3, p0, Lfg/b;->e:Z

    const/4 v4, 0x0

    if-eqz v3, :cond_33

    iget-object v3, p0, Lfg/b;->a:Landroid/util/LruCache;

    invoke-virtual {v3, v2}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcc/j;

    if-eqz v3, :cond_33

    iget-object v5, v3, Lcc/j;->a:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    const-wide/32 v7, 0x1b7740

    add-long/2addr v5, v7

    cmp-long v7, v5, p3

    if-lez v7, :cond_2b

    goto :goto_2c

    :cond_2b
    move-object v3, v4

    :goto_2c
    if-eqz v3, :cond_33

    iget-object p0, v3, Lcc/j;->b:Ljava/lang/Object;

    check-cast p0, Ljava/util/List;

    return-object p0

    :cond_33
    iget-boolean v3, p0, Lfg/b;->e:Z

    if-eqz v3, :cond_f8

    iget-object v3, p0, Lfg/b;->c:Ld7/j;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Ld7/j;->b:Lag/w;

    if-eqz v3, :cond_41

    goto :goto_42

    :cond_41
    move-object v3, v4

    :goto_42
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "epgb/"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Lcg/k;->c(Ljava/lang/String;)[B

    move-result-object v1

    if-nez v1, :cond_61

    goto/16 :goto_f8

    :cond_61
    array-length v3, v1

    const v5, 0x15f900

    const-string v6, " (day "

    if-le v3, v5, :cond_82

    new-instance v3, Ljava/lang/IllegalStateException;

    array-length v1, v1

    const-string v5, "EPG data for "

    const-string v7, ") is too large "

    invoke-static {v5, p1, v6, p2, v7}, La0/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ", cancel it"

    invoke-static {p1, v1, p2}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v3, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {v3, v4}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    goto/16 :goto_f8

    :cond_82
    array-length v3, v1

    const/16 v5, 0xa

    if-ge v3, v5, :cond_89

    goto/16 :goto_f8

    :cond_89
    :try_start_89
    invoke-static {v1}, Loe/g;->c([B)Loe/m;

    move-result-object v1
    :try_end_8d
    .catch Ljava/lang/Exception; {:try_start_89 .. :try_end_8d} :catch_c5

    :try_start_8d
    invoke-virtual {v1}, Loe/m;->d()Loe/b;

    move-result-object v3

    sget-object v5, Loe/b;->h:Loe/b;

    if-ne v3, v5, :cond_9d

    invoke-virtual {v1}, Loe/m;->u()Z

    invoke-virtual {v1}, Loe/m;->v()B

    move-result v3
    :try_end_9c
    .catch Loe/d; {:try_start_8d .. :try_end_9c} :catch_bd
    .catchall {:try_start_8d .. :try_end_9c} :catchall_bb

    goto :goto_9e

    :cond_9d
    const/4 v3, -0x1

    :goto_9e
    :try_start_9e
    invoke-virtual {v1}, Loe/m;->r()I

    move-result v5

    if-lez v5, :cond_b9

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7, v5}, Ljava/util/ArrayList;-><init>(I)V
    :try_end_a9
    .catchall {:try_start_9e .. :try_end_a9} :catchall_bb

    const/4 v8, 0x0

    :goto_aa
    if-ge v8, v5, :cond_c0

    :try_start_ac
    invoke-static {v1, v3}, Lfg/d;->c(Loe/m;B)Lfg/c;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_b3
    .catch Ljava/lang/Exception; {:try_start_ac .. :try_end_b3} :catch_b6
    .catchall {:try_start_ac .. :try_end_b3} :catchall_bb

    add-int/lit8 v8, v8, 0x1

    goto :goto_aa

    :catch_b6
    :try_start_b6
    sget-object v3, Lag/g0;->c:Lcc/n;

    goto :goto_c0

    :cond_b9
    :goto_b9
    move-object v7, v0

    goto :goto_c0

    :catchall_bb
    move-exception v3

    goto :goto_c7

    :catch_bd
    sget-object v3, Lag/g0;->c:Lcc/n;
    :try_end_bf
    .catchall {:try_start_b6 .. :try_end_bf} :catchall_bb

    goto :goto_b9

    :cond_c0
    :goto_c0
    :try_start_c0
    invoke-virtual {v1}, Loe/m;->close()V
    :try_end_c3
    .catch Ljava/lang/Exception; {:try_start_c0 .. :try_end_c3} :catch_c5

    move-object v0, v7

    goto :goto_d0

    :catch_c5
    move-exception v1

    goto :goto_cd

    :goto_c7
    :try_start_c7
    throw v3
    :try_end_c8
    .catchall {:try_start_c7 .. :try_end_c8} :catchall_c8

    :catchall_c8
    move-exception v5

    :try_start_c9
    invoke-static {v1, v3}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v5
    :try_end_cd
    .catch Ljava/lang/Exception; {:try_start_c9 .. :try_end_cd} :catch_c5

    :goto_cd
    invoke-static {v1, v4}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_d0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/16 v3, 0x5a0

    if-le v1, v3, :cond_f8

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    const-string v7, "EPG for "

    const-string v8, ") has too many records "

    invoke-static {v7, p1, v6, p2, v8}, La0/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ", truncating to 1440"

    invoke-static {p1, v5, p2}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {v1, v4}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0, v3}, Ldc/s;->s0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0

    :cond_f8
    :goto_f8
    iget-object p0, p0, Lfg/b;->a:Landroid/util/LruCache;

    new-instance p1, Lcc/j;

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-direct {p1, p2, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0, v2, p1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public static d(Lfg/b;Ljava/lang/String;Ljava/util/List;ZI)V
    .registers 33

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    and-int/lit8 v3, p4, 0x8

    if-eqz v3, :cond_c

    const/4 v3, 0x0

    goto :goto_d

    :cond_c
    const/4 v3, 0x1

    :goto_d
    iget-object v6, v0, Lfg/b;->a:Landroid/util/LruCache;

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_17

    goto/16 :goto_3da

    :cond_17
    move-object/from16 v7, p2

    check-cast v7, Ljava/lang/Iterable;

    new-instance v8, Lah/k3;

    const/4 v9, 0x2

    invoke-direct {v8, v9}, Lah/k3;-><init>(I)V

    invoke-static {v7, v8}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v7

    new-instance v8, Ljava/util/HashSet;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v9

    div-int/lit8 v9, v9, 0x64

    const/16 v10, 0x14

    invoke-static {v9, v10}, Ljava/lang/Math;->max(II)I

    move-result v9

    invoke-direct {v8, v9}, Ljava/util/HashSet;-><init>(I)V

    move-object v9, v7

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->size()I

    move-result v9

    const-wide/16 v10, 0x0

    move-wide v12, v10

    const/4 v14, 0x0

    :goto_41
    if-ge v14, v9, :cond_71

    invoke-interface {v7, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lfg/c;

    const/16 p4, 0x1

    iget-wide v4, v15, Lfg/c;->g:J

    cmp-long v17, v4, v10

    if-lez v17, :cond_67

    move/from16 v17, v3

    move-wide/from16 v18, v4

    iget-wide v3, v15, Lfg/c;->h:J

    cmp-long v5, v3, v12

    if-lez v5, :cond_69

    cmp-long v5, v18, v12

    if-ltz v5, :cond_69

    cmp-long v5, v3, v18

    if-lez v5, :cond_69

    move-wide v12, v3

    move-wide/from16 v10, v18

    goto :goto_6c

    :cond_67
    move/from16 v17, v3

    :cond_69
    invoke-virtual {v8, v15}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :goto_6c
    add-int/lit8 v14, v14, 0x1

    move/from16 v3, v17

    goto :goto_41

    :cond_71
    move/from16 v17, v3

    const/16 p4, 0x1

    invoke-virtual {v8}, Ljava/util/HashSet;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_aa

    sget-object v3, Lag/g0;->c:Lcc/n;

    move-object v3, v7

    check-cast v3, Ljava/lang/Iterable;

    new-instance v4, Ljava/util/ArrayList;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v8}, Ljava/util/HashSet;->size()I

    move-result v7

    sub-int/2addr v5, v7

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_92
    :goto_92
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_a9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v7, v5

    check-cast v7, Lfg/c;

    invoke-virtual {v8, v7}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_92

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_92

    :cond_a9
    move-object v7, v4

    :cond_aa
    invoke-virtual {v8}, Ljava/util/HashSet;->size()I

    move-result v3

    move-object v4, v7

    check-cast v4, Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    if-lt v3, v5, :cond_ba

    sget-object v0, Lag/g0;->c:Lcc/n;

    return-void

    :cond_ba
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    sget-wide v11, Lag/g0;->a:J

    add-long/2addr v9, v11

    invoke-static {v4}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lfg/c;

    iget-wide v11, v3, Lfg/c;->g:J

    invoke-static {v4}, Ldc/s;->i0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lfg/c;

    iget-wide v3, v3, Lfg/c;->g:J

    invoke-virtual {v0, v11, v12, v3, v4}, Lfg/b;->a(JJ)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_dc
    if-ge v5, v4, :cond_3da

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v5, v5, 0x1

    check-cast v11, Lcc/j;

    iget-object v12, v11, Lcc/j;->a:Ljava/lang/Object;

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->longValue()J

    move-result-wide v12

    iget-object v11, v11, Lcc/j;->b:Ljava/lang/Object;

    check-cast v11, Ljava/lang/String;

    const-wide/32 v14, 0x5265c00

    div-long/2addr v12, v14

    move-object/from16 v18, v7

    check-cast v18, Ljava/lang/Iterable;

    move-wide/from16 v19, v14

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    invoke-interface/range {v18 .. v18}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_105
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_12a

    move-object/from16 p2, v3

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move/from16 v18, v4

    move-object v4, v3

    check-cast v4, Lfg/c;

    move/from16 v21, v5

    iget-wide v4, v4, Lfg/c;->g:J

    div-long v4, v4, v19

    cmp-long v22, v4, v12

    if-nez v22, :cond_123

    invoke-virtual {v14, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_123
    move-object/from16 v3, p2

    move/from16 v4, v18

    move/from16 v5, v21

    goto :goto_105

    :cond_12a
    move-object/from16 p2, v3

    move/from16 v18, v4

    move/from16 v21, v5

    invoke-virtual {v14}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3c4

    iget-object v3, v0, Lfg/b;->d:Lag/l;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lag/l;->a(Ljava/lang/Object;)Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_153
    invoke-static {v0, v1, v11, v9, v10}, Lfg/b;->b(Lfg/b;Ljava/lang/String;Ljava/lang/String;J)Ljava/util/List;

    move-result-object v4

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_171

    if-eqz v17, :cond_17b

    :cond_171
    move-object/from16 v19, v3

    move-object/from16 p4, v7

    move-object/from16 v16, v8

    move-wide/from16 v24, v9

    goto/16 :goto_337

    :cond_17b
    if-eqz v2, :cond_287

    const-string v12, "merge_pri"

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v13

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v15

    if-ne v13, v15, :cond_1f9

    new-instance v13, Luc/f;

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v15
    :try_end_18f
    .catchall {:try_start_153 .. :try_end_18f} :catchall_282

    add-int/lit8 v15, v15, -0x1

    move-object/from16 v19, v3

    move-object/from16 p4, v7

    const/4 v3, 0x1

    const/4 v7, 0x0

    :try_start_197
    invoke-direct {v13, v7, v15, v3}, Luc/d;-><init>(III)V

    instance-of v15, v13, Ljava/util/Collection;

    if-eqz v15, :cond_1ad

    move-object v15, v13

    check-cast v15, Ljava/util/Collection;

    invoke-interface {v15}, Ljava/util/Collection;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_1ad

    :cond_1a7
    move-object/from16 v16, v8

    goto :goto_1f4

    :catchall_1aa
    move-exception v0

    goto/16 :goto_3c0

    :cond_1ad
    invoke-virtual {v13}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_1b1
    move-object v15, v13

    check-cast v15, Luc/e;

    iget-boolean v15, v15, Luc/e;->c:Z

    if-eqz v15, :cond_1a7

    move-object v15, v13

    check-cast v15, Luc/e;

    invoke-virtual {v15}, Luc/e;->nextInt()I

    move-result v15

    invoke-virtual {v14, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v3, v16

    check-cast v3, Lfg/c;

    move-object/from16 v16, v8

    iget-wide v7, v3, Lfg/c;->g:J

    invoke-interface {v4, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lfg/c;

    move-wide/from16 v23, v7

    iget-wide v7, v3, Lfg/c;->g:J

    cmp-long v3, v23, v7

    if-nez v3, :cond_1ff

    invoke-virtual {v14, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lfg/c;

    iget-wide v7, v3, Lfg/c;->h:J

    invoke-interface {v4, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lfg/c;

    move-wide/from16 v23, v7

    iget-wide v7, v3, Lfg/c;->h:J

    cmp-long v3, v23, v7

    if-nez v3, :cond_1ff

    move-object/from16 v8, v16

    const/4 v3, 0x1

    const/4 v7, 0x0

    goto :goto_1b1

    :goto_1f4
    move-wide/from16 v24, v9

    const/4 v9, 0x0

    goto/16 :goto_33b

    :cond_1f9
    move-object/from16 v19, v3

    move-object/from16 p4, v7

    move-object/from16 v16, v8

    :cond_1ff
    new-instance v3, Ljava/util/ArrayList;

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v7

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v8

    add-int/2addr v7, v8

    invoke-direct {v3, v7}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v8, 0x0

    const/4 v13, 0x0

    :goto_213
    if-ge v13, v7, :cond_26b

    invoke-virtual {v14, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    add-int/lit8 v13, v13, 0x1

    check-cast v15, Lfg/c;

    move/from16 v23, v7

    :goto_21f
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v7

    if-ge v8, v7, :cond_244

    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lfg/c;

    move-wide/from16 v24, v9

    iget-wide v9, v7, Lfg/c;->h:J

    move-wide/from16 v26, v9

    iget-wide v9, v15, Lfg/c;->g:J

    cmp-long v7, v26, v9

    if-gtz v7, :cond_246

    add-int/lit8 v7, v8, 0x1

    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v8, v7

    move-wide/from16 v9, v24

    goto :goto_21f

    :cond_244
    move-wide/from16 v24, v9

    :cond_246
    invoke-virtual {v3, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_249
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v7

    if-ge v8, v7, :cond_262

    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lfg/c;

    iget-wide v9, v7, Lfg/c;->g:J

    move/from16 v26, v8

    iget-wide v7, v15, Lfg/c;->h:J

    cmp-long v27, v9, v7

    if-gez v27, :cond_264

    add-int/lit8 v8, v26, 0x1

    goto :goto_249

    :cond_262
    move/from16 v26, v8

    :cond_264
    move/from16 v7, v23

    move-wide/from16 v9, v24

    move/from16 v8, v26

    goto :goto_213

    :cond_26b
    move-wide/from16 v24, v9

    :goto_26d
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v7

    if-ge v8, v7, :cond_27e

    add-int/lit8 v7, v8, 0x1

    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v8, v7

    goto :goto_26d

    :cond_27e
    move-object v14, v3

    :goto_27f
    const/4 v9, 0x1

    goto/16 :goto_33b

    :catchall_282
    move-exception v0

    move-object/from16 v19, v3

    goto/16 :goto_3c0

    :cond_287
    move-object/from16 v19, v3

    move-object/from16 p4, v7

    move-object/from16 v16, v8

    move-wide/from16 v24, v9

    const-string v12, "merge_low"

    new-instance v3, Ljava/util/ArrayList;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v7

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v8

    add-int/2addr v7, v8

    invoke-direct {v3, v7}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_2a5
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_321

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lfg/c;

    :goto_2b1
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v13

    if-ge v8, v13, :cond_2d5

    invoke-virtual {v14, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lfg/c;

    move-object v15, v12

    iget-wide v12, v13, Lfg/c;->h:J

    move-wide/from16 v26, v12

    iget-wide v12, v10, Lfg/c;->g:J

    cmp-long v23, v26, v12

    if-gtz v23, :cond_2d6

    add-int/lit8 v9, v8, 0x1

    invoke-virtual {v14, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v8, v9

    move-object v12, v15

    const/4 v9, 0x1

    goto :goto_2b1

    :cond_2d5
    move-object v15, v12

    :cond_2d6
    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_2d9
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v12

    if-ge v8, v12, :cond_31f

    invoke-virtual {v14, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lfg/c;

    iget-wide v12, v12, Lfg/c;->g:J

    move-wide/from16 v26, v12

    iget-wide v12, v10, Lfg/c;->h:J

    cmp-long v23, v26, v12

    if-gez v23, :cond_31f

    invoke-virtual {v14, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lfg/c;

    iget-wide v12, v12, Lfg/c;->g:J

    move-wide/from16 v26, v12

    iget-wide v12, v10, Lfg/c;->g:J

    cmp-long v23, v26, v12

    if-nez v23, :cond_31c

    invoke-virtual {v14, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lfg/c;

    iget-wide v12, v12, Lfg/c;->h:J

    move-wide/from16 v26, v12

    iget-wide v12, v10, Lfg/c;->h:J

    cmp-long v23, v26, v12

    if-nez v23, :cond_31c

    invoke-virtual {v14, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lfg/c;

    invoke-virtual {v10, v12}, Lfg/c;->m(Lfg/c;)Z

    move-result v12

    if-eqz v12, :cond_31c

    const/4 v9, 0x1

    :cond_31c
    add-int/lit8 v8, v8, 0x1

    goto :goto_2d9

    :cond_31f
    move-object v12, v15

    goto :goto_2a5

    :cond_321
    move-object v15, v12

    :goto_322
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v8, v7, :cond_334

    add-int/lit8 v7, v8, 0x1

    invoke-virtual {v14, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v8, v7

    const/4 v9, 0x1

    goto :goto_322

    :cond_334
    move-object v14, v3

    move-object v12, v15

    goto :goto_33b

    :goto_337
    const-string v12, "new"

    goto/16 :goto_27f

    :goto_33b
    if-eqz v9, :cond_3ba

    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v3

    const/16 v7, 0x5a0

    if-le v3, v7, :cond_3a0

    new-instance v3, Ljava/lang/IllegalStateException;

    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v7

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual/range {v16 .. v16}, Ljava/util/HashSet;->size()I

    move-result v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Too large epg records "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " (day "

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ") for "

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", trusted="

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v7, " mode="

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " current="

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " [batch filtered "

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "]"

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_3a0
    iget-object v3, v0, Lfg/b;->c:Ld7/j;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v11, v14}, Ld7/j;->k(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V

    invoke-virtual {v6, v5}, Landroid/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_3ba

    new-instance v3, Lcc/j;

    invoke-static/range {v24 .. v25}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-direct {v3, v4, v14}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v6, v5, v3}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3ba
    sget-object v3, Lcc/r;->a:Lcc/r;
    :try_end_3bc
    .catchall {:try_start_197 .. :try_end_3bc} :catchall_1aa

    invoke-virtual/range {v19 .. v19}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto :goto_3ca

    :goto_3c0
    invoke-virtual/range {v19 .. v19}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0

    :cond_3c4
    move-object/from16 p4, v7

    move-object/from16 v16, v8

    move-wide/from16 v24, v9

    :goto_3ca
    move-object/from16 v3, p2

    move-object/from16 v7, p4

    move-object/from16 v8, v16

    move/from16 v4, v18

    move/from16 v5, v21

    move-wide/from16 v9, v24

    const/16 p4, 0x1

    goto/16 :goto_dc

    :cond_3da
    :goto_3da
    return-void
.end method


# virtual methods
.method public final a(JJ)Ljava/util/ArrayList;
    .registers 8

    new-instance v0, Luc/i;

    const-wide/32 v1, 0xdbba00

    add-long/2addr p3, v1

    invoke-direct {v0, p1, p2, p3, p4}, Luc/i;-><init>(JJ)V

    invoke-static {v0, v1, v2}, Luc/j;->v(Luc/i;J)Luc/g;

    move-result-object p1

    new-instance p2, Ljava/util/ArrayList;

    invoke-static {p1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result p3

    invoke-direct {p2, p3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p1}, Luc/g;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1a
    move-object p3, p1

    check-cast p3, Luc/h;

    iget-boolean p3, p3, Luc/h;->c:Z

    if-eqz p3, :cond_4d

    move-object p3, p1

    check-cast p3, Luc/h;

    invoke-virtual {p3}, Luc/h;->nextLong()J

    move-result-wide p3

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget-object v1, p0, Lfg/b;->b:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lag/x;

    iget-object v1, v1, Lag/x;->b:Lag/x$a;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/text/SimpleDateFormat;

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-virtual {v1, p3}, Ljava/text/Format;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    new-instance p4, Lcc/j;

    invoke-direct {p4, v0, p3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p2, p4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1a

    :cond_4d
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p4

    const/4 v0, 0x0

    :cond_5c
    :goto_5c
    if-ge v0, p4, :cond_75

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    move-object v2, v1

    check-cast v2, Lcc/j;

    iget-object v2, v2, Lcc/j;->b:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5c

    invoke-virtual {p3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5c

    :cond_75
    return-object p3
.end method

.method public final c(JJLjava/lang/String;)Ljava/util/List;
    .registers 10

    :try_start_0
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    invoke-virtual {p0, p1, p2, p3, p4}, Lfg/b;->a(JJ)Ljava/util/ArrayList;

    move-result-object p1

    new-instance p2, Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p3

    mul-int/lit8 p3, p3, 0x14

    invoke-direct {p2, p3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p3

    const/4 p4, 0x0

    :goto_1d
    if-ge p4, p3, :cond_37

    invoke-virtual {p1, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 p4, p4, 0x1

    check-cast v2, Lcc/j;

    iget-object v2, v2, Lcc/j;->b:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-static {p0, p5, v2, v0, v1}, Lfg/b;->b(Lfg/b;Ljava/lang/String;Ljava/lang/String;J)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_34} :catch_35

    goto :goto_1d

    :catch_35
    move-exception p1

    goto :goto_38

    :cond_37
    return-object p2

    :goto_38
    const/4 p2, 0x0

    invoke-static {p1, p2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    sget-object p1, Ldc/u;->a:Ldc/u;

    return-object p1
.end method
