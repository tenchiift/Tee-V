###### Class ah.y1 (ah.y1)
.class public final synthetic Lah/y1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 6

    iput p5, p0, Lah/y1;->a:I

    iput-object p1, p0, Lah/y1;->b:Ljava/lang/Object;

    iput-object p2, p0, Lah/y1;->c:Ljava/lang/Object;

    iput-object p3, p0, Lah/y1;->d:Ljava/lang/Object;

    iput-object p4, p0, Lah/y1;->e:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 23

    move-object/from16 v1, p0

    iget v0, v1, Lah/y1;->a:I

    const/4 v4, 0x4

    const/4 v7, 0x2

    packed-switch v0, :pswitch_data_176

    iget-object v0, v1, Lah/y1;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object v8, v1, Lah/y1;->c:Ljava/lang/Object;

    check-cast v8, Lvg/m0;

    iget-object v9, v1, Lah/y1;->d:Ljava/lang/Object;

    check-cast v9, Ljava/util/List;

    iget-object v10, v1, Lah/y1;->e:Ljava/lang/Object;

    check-cast v10, Ljava/util/ArrayList;

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_b2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lng/c;

    iget-object v12, v8, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v12}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v12

    move-object v13, v12

    check-cast v13, Lvg/g0;

    sget-object v12, Lxa/k;->a:[Ljava/lang/String;

    const-wide v14, 0x464100000000L

    invoke-static {v14, v15, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const/16 v19, 0x1

    const/16 v20, 0x0

    const-wide v5, 0x464600000000L

    invoke-static {v5, v6, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcc/j;

    invoke-direct {v6, v14, v5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v14, 0x464a00000000L

    invoke-static {v14, v15, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-wide v14, 0x465100000000L

    invoke-static {v14, v15, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    new-instance v15, Lcc/j;

    invoke-direct {v15, v5, v14}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v21, 0x3

    const-wide v2, 0x466200000000L

    invoke-static {v2, v3, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v11, Lng/c;->c:Ljava/lang/String;

    new-instance v11, Lcc/j;

    invoke-direct {v11, v2, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v2, 0x466800000000L

    invoke-static {v2, v3, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object v3, v6

    const-wide v5, 0x467c00000000L

    invoke-static {v5, v6, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcc/j;

    invoke-direct {v6, v2, v5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v2, v4, [Lcc/j;

    aput-object v3, v2, v20

    aput-object v15, v2, v19

    aput-object v11, v2, v7

    aput-object v6, v2, v21

    invoke-static {v2}, Ldc/b0;->f([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object v2

    new-instance v15, Lfh/f;

    const/4 v5, 0x5

    invoke-direct {v15, v8, v9, v10, v5}, Lfh/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const/16 v17, 0x0

    const/16 v18, 0x1c

    const/16 v16, 0x0

    move-object v14, v2

    invoke-static/range {v13 .. v18}, Lvg/g0;->o(Lvg/g0;Ljava/util/LinkedHashMap;Lpc/l;IZI)V

    goto/16 :goto_1f

    :cond_b2
    return-void

    :pswitch_b3
    const/16 v19, 0x1

    const/16 v20, 0x0

    const/16 v21, 0x3

    iget-object v0, v1, Lah/y1;->b:Ljava/lang/Object;

    check-cast v0, Lag/e0;

    iget-object v2, v1, Lah/y1;->c:Ljava/lang/Object;

    check-cast v2, Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    iget-object v3, v1, Lah/y1;->d:Ljava/lang/Object;

    check-cast v3, Lah/l5;

    iget-object v6, v1, Lah/y1;->e:Ljava/lang/Object;

    check-cast v6, Lah/a1;

    invoke-virtual {v0}, Lag/e0;->invoke()Ljava/lang/Object;

    sget-object v0, Lah/e2;->d:Lah/p2;

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_d6
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_eb

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lah/p2;

    :try_start_e2
    invoke-virtual {v0}, Lah/p2;->a()V
    :try_end_e5
    .catch Ljava/lang/Exception; {:try_start_e2 .. :try_end_e5} :catch_e6

    goto :goto_d6

    :catch_e6
    move-exception v0

    invoke-static {v0}, Log/b0;->b(Ljava/lang/Exception;)V

    goto :goto_d6

    :cond_eb
    sget-object v0, Lkg/f3;->p0:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->a()Z

    move-result v0

    if-eqz v0, :cond_130

    invoke-static {}, Lvh/p;->h()Z

    move-result v0

    if-nez v0, :cond_130

    sget v0, Ljg/a;->b:I

    or-int/lit8 v0, v0, 0x1

    sget v8, Ljg/a;->b:I

    if-eq v0, v8, :cond_10d

    sput v0, Ljg/a;->b:I

    sget-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Lbg/d;

    invoke-direct {v0, v7}, Lbg/d;-><init>(I)V

    invoke-static {v0}, Lah/d1;->b(Lpc/l;)V

    :cond_10d
    sget-object v0, Lag/g0;->c:Lcc/n;

    :cond_10f
    const-wide/16 v8, 0xc8

    :try_start_111
    invoke-static {v8, v9}, Ljava/lang/Thread;->sleep(J)V
    :try_end_114
    .catch Ljava/lang/InterruptedException; {:try_start_111 .. :try_end_114} :catch_115

    goto :goto_116

    :catch_115
    nop

    :goto_116
    invoke-static {}, Lvh/p;->h()Z

    move-result v0

    if-eqz v0, :cond_10f

    sget v0, Ljg/a;->b:I

    and-int/lit8 v0, v0, -0x2

    sget v8, Ljg/a;->b:I

    if-eq v0, v8, :cond_130

    sput v0, Ljg/a;->b:I

    sget-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Lbg/d;

    invoke-direct {v0, v7}, Lbg/d;-><init>(I)V

    invoke-static {v0}, Lah/d1;->b(Lpc/l;)V

    :cond_130
    new-instance v0, Lah/c2;

    const/4 v8, 0x0

    invoke-direct {v0, v3, v8}, Lah/c2;-><init>(Ljava/lang/Object;I)V

    const-wide/16 v9, 0xa

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v2, v0, v9, v10, v3}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    const/4 v5, 0x5

    new-array v0, v5, [Lah/p;

    sget-object v2, Lah/e2;->i:Lah/v1;

    aput-object v2, v0, v8

    sget-object v2, Lah/e2;->e:Lah/i0;

    aput-object v2, v0, v19

    sget-object v2, Lah/e2;->f:Lah/v0;

    aput-object v2, v0, v7

    sget-object v2, Lah/e2;->g:Lah/q5;

    aput-object v2, v0, v21

    sget-object v2, Lah/e2;->h:Lah/d5;

    aput-object v2, v0, v4

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_15c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_171

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lah/p;

    :try_start_168
    invoke-virtual {v0}, Lah/p;->a()V
    :try_end_16b
    .catch Ljava/lang/Exception; {:try_start_168 .. :try_end_16b} :catch_16c

    goto :goto_15c

    :catch_16c
    move-exception v0

    invoke-static {v0}, Log/b0;->b(Ljava/lang/Exception;)V

    goto :goto_15c

    :cond_171
    invoke-virtual {v6}, Lah/a1;->invoke()Ljava/lang/Object;

    return-void

    nop

    :pswitch_data_176
    .packed-switch 0x0
        :pswitch_b3
    .end packed-switch
.end method
