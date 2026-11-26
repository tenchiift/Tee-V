###### Class ah.c1 (ah.c1)
.class public final synthetic Lah/c1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lah/d1$a;Ljh/j;)V
    .registers 3

    const/4 p2, 0x0

    iput p2, p0, Lah/c1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/c1;->b:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lah/c1;->a:I

    iput-object p1, p0, Lah/c1;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lth/h;Ljava/lang/Object;)V
    .registers 3

    const/16 p1, 0xe

    iput p1, p0, Lah/c1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lah/c1;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 20

    move-object/from16 v1, p0

    iget v0, v1, Lah/c1;->a:I

    const/4 v2, 0x1

    const-wide/16 v3, 0x0

    const/4 v5, -0x1

    const/4 v6, 0x0

    iget-object v7, v1, Lah/c1;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_226

    check-cast v7, Lz2/b;

    invoke-static {v7}, Lz2/b;->b(Lz2/b;)Lz2/e;

    move-result-object v0

    return-object v0

    :pswitch_15
    check-cast v7, Ly2/d$a;

    new-instance v0, Lcoil/memory/MemoryCache$a;

    iget-object v2, v7, Ly2/d$a;->a:Landroid/content/Context;

    invoke-direct {v0, v2}, Lcoil/memory/MemoryCache$a;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcoil/memory/MemoryCache$a;->a()Lcoil/memory/d;

    move-result-object v0

    return-object v0

    :pswitch_23
    check-cast v7, Lwh/k0;

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    new-instance v0, Lwh/k0$f;

    invoke-direct {v0, v7}, Lwh/k0$f;-><init>(Lwh/k0;)V

    cmp-long v2, v5, v3

    if-gtz v2, :cond_44

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_4f

    :cond_44
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v0, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_4f
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_52
    check-cast v7, Lvh/r0;

    invoke-virtual {v7}, Lvh/r0;->e()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_5a
    check-cast v7, Lng/e;

    iget-object v0, v7, Lng/e;->f:Lng/c;

    if-eqz v0, :cond_62

    iget-object v6, v0, Lng/c;->c:Ljava/lang/String;

    :cond_62
    invoke-static {v6}, Lth/h;->g(Ljava/lang/String;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_68
    check-cast v7, Lsh/m;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->i:Lah/v1;

    iget v6, v7, Lsh/m;->c:I

    iget-object v8, v7, Lsh/m;->b:Lng/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v6, v2, v8}, Lah/v1;->e(IZLng/c;)Lng/e;

    move-result-object v0

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    new-instance v2, Lsh/m$b;

    invoke-direct {v2, v0, v7}, Lsh/m$b;-><init>(Lng/e;Lsh/m;)V

    cmp-long v0, v5, v3

    if-gtz v0, :cond_9b

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_a6

    :cond_9b
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v2, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_a6
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_a9
    check-cast v7, Lqh/a;

    iget-object v0, v7, Lqh/a;->c:Lmg/s;

    sget-object v2, Log/a0;->a:Log/a0;

    const-wide v2, 0x791200000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Log/a0;->p(Ljava/lang/String;)Log/v;

    move-result-object v2

    invoke-virtual {v0, v2}, Lmg/s;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_c4
    check-cast v7, Lah/b0;

    const-string v0, "abc"

    invoke-virtual {v7, v0}, Lah/b0;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_ce
    check-cast v7, Ljh/j;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->h:Lah/d5;

    iget-object v3, v2, Lah/d5;->c:Ljava/lang/Object;

    check-cast v3, Ljava/util/Collection;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v8, Ljh/e0;

    iget v11, v7, Ljh/j;->f:I

    iget v12, v7, Ljh/j;->e:I

    iget-object v3, v7, Ljh/j;->c:Lfg/c;

    iget-object v9, v3, Lfg/c;->a:Ljava/lang/String;

    iget v13, v3, Lfg/c;->j:I

    iget v14, v3, Lfg/c;->k:I

    iget v15, v3, Lfg/c;->m:I

    iget-object v10, v3, Lfg/c;->l:Ljava/lang/String;

    iget-object v5, v7, Ljh/j;->j:Ljava/lang/String;

    iget-object v6, v7, Ljh/j;->m:Ljava/lang/String;

    iget-object v3, v3, Lfg/c;->p:Ljava/lang/String;

    move-object/from16 v18, v3

    move-object/from16 v16, v5

    move-object/from16 v17, v6

    invoke-direct/range {v8 .. v18}, Ljh/e0;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput-object v4, v2, Lah/d5;->c:Ljava/lang/Object;

    new-instance v2, Lah/c1;

    const/4 v3, 0x6

    invoke-direct {v2, v4, v3}, Lah/c1;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0, v2}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_112
    check-cast v7, Loh/n1;

    invoke-static {v7}, Loh/n1;->a(Loh/n1;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_11a
    check-cast v7, Lnh/f0;

    iget-object v0, v7, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f070543

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_12f
    check-cast v7, Lah/d5$a;

    iget-object v0, v7, Lah/d5$a;->a:Ljava/util/concurrent/ConcurrentLinkedQueue;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :goto_138
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_14b

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-nez v3, :cond_147

    goto :goto_14b

    :cond_147
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_138

    :cond_14b
    :goto_14b
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_152

    goto :goto_153

    :cond_152
    move-object v6, v2

    :goto_153
    return-object v6

    :pswitch_154
    check-cast v7, Ljava/util/ArrayList;

    :try_start_156
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    sget-object v3, Loe/g;->b:Loe/g$b;

    new-instance v4, Lorg/msgpack/core/buffer/OutputStreamBufferOutput;

    iget v5, v3, Loe/g$b;->c:I

    invoke-direct {v4, v0, v5}, Lorg/msgpack/core/buffer/OutputStreamBufferOutput;-><init>(Ljava/io/OutputStream;I)V

    new-instance v5, Loe/i;

    invoke-direct {v5, v4, v3}, Loe/i;-><init>(Lorg/msgpack/core/buffer/MessageBufferOutput;Loe/g$b;)V
    :try_end_169
    .catch Ljava/lang/Exception; {:try_start_156 .. :try_end_169} :catch_1c4

    :try_start_169
    new-instance v3, Lag/n;

    invoke-direct {v3, v5}, Lag/n;-><init>(Loe/i;)V

    const/16 v4, -0x3d

    invoke-virtual {v5, v4}, Loe/i;->v(B)V

    invoke-virtual {v3, v2}, Lag/n;->c(B)V

    new-instance v2, Lgh/h;

    const/4 v4, 0x4

    invoke-direct {v2, v3, v4}, Lgh/h;-><init>(Ljava/lang/Object;I)V

    iget-object v3, v3, Lag/n;->a:Loe/i;

    move-object v4, v7

    check-cast v4, Ljava/util/Collection;

    if-eqz v4, :cond_1a5

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_18a

    goto :goto_1a5

    :cond_18a
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Loe/i;->h(I)V

    check-cast v7, Ljava/lang/Iterable;

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_197
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1a8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v2, v4}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_197

    :cond_1a5
    :goto_1a5
    invoke-virtual {v3}, Loe/i;->q()V

    :cond_1a8
    sget-object v2, Lcc/r;->a:Lcc/r;
    :try_end_1aa
    .catchall {:try_start_169 .. :try_end_1aa} :catchall_1c8

    :try_start_1aa
    invoke-virtual {v5}, Loe/i;->close()V

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_1b1
    .catch Ljava/lang/Exception; {:try_start_1aa .. :try_end_1b1} :catch_1c4

    sget-object v2, Lcg/l;->v:Lcg/l;

    new-instance v3, Lcg/w;

    new-instance v4, Lcg/s;

    invoke-direct {v4, v0}, Lcg/s;-><init>([B)V

    const/4 v0, 0x7

    invoke-direct {v3, v6, v6, v4, v0}, Lcg/w;-><init>(Lfg/c;Ljava/util/Map;Lcg/r;I)V

    invoke-virtual {v2, v3}, Lcg/l;->a(Lcg/w;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_1d5

    :catch_1c4
    move-exception v0

    goto :goto_1d0

    :goto_1c6
    move-object v2, v0

    goto :goto_1ca

    :catchall_1c8
    move-exception v0

    goto :goto_1c6

    :goto_1ca
    :try_start_1ca
    throw v2
    :try_end_1cb
    .catchall {:try_start_1ca .. :try_end_1cb} :catchall_1cb

    :catchall_1cb
    move-exception v0

    :try_start_1cc
    invoke-static {v5, v2}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_1d0
    .catch Ljava/lang/Exception; {:try_start_1cc .. :try_end_1d0} :catch_1c4

    :goto_1d0
    invoke-static {v0, v6}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    :goto_1d5
    return-object v0

    :pswitch_1d6
    check-cast v7, Ljh/c;

    new-instance v0, Lmg/t$d;

    iget v2, v7, Ljh/c;->d:I

    invoke-direct {v0, v2}, Lmg/t$d;-><init>(I)V

    return-object v0

    :pswitch_1e0
    check-cast v7, Lstudio/scillarium/ottnavigator/i;

    iget-object v0, v7, Lstudio/scillarium/ottnavigator/i;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz v0, :cond_1e9

    move-object v6, v0

    :cond_1e9
    iget-object v0, v6, Lstudio/scillarium/ottnavigator/f$a;->b:Ljava/lang/String;

    return-object v0

    :pswitch_1ec
    check-cast v7, Lstudio/scillarium/ottnavigator/f;

    sget-boolean v0, Lvh/m1;->a:Z

    iget-object v0, v7, Lstudio/scillarium/ottnavigator/f;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    invoke-static {v0}, Lvh/m1;->v(Landroid/app/Activity;)Lcc/j;

    move-result-object v0

    iget-object v0, v0, Lcc/j;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    int-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    return-object v0

    :pswitch_204
    check-cast v7, Lstudio/scillarium/ottnavigator/b;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    new-instance v0, Lcoil/memory/MemoryCache$a;

    invoke-direct {v0, v7}, Lcoil/memory/MemoryCache$a;-><init>(Landroid/content/Context;)V

    const-wide/high16 v2, 0x3fd0000000000000L    # 0.25

    iput-wide v2, v0, Lcoil/memory/MemoryCache$a;->b:D

    invoke-virtual {v0}, Lcoil/memory/MemoryCache$a;->a()Lcoil/memory/d;

    move-result-object v0

    return-object v0

    :pswitch_216
    check-cast v7, Ljava/util/LinkedHashSet;

    invoke-static {v7}, Lah/a;->h(Ljava/util/Set;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_21e
    check-cast v7, Lah/d1$a;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_226
    .packed-switch 0x0
        :pswitch_21e
        :pswitch_216
        :pswitch_204
        :pswitch_1ec
        :pswitch_1e0
        :pswitch_1d6
        :pswitch_154
        :pswitch_12f
        :pswitch_11a
        :pswitch_112
        :pswitch_ce
        :pswitch_c4
        :pswitch_a9
        :pswitch_68
        :pswitch_5a
        :pswitch_52
        :pswitch_23
        :pswitch_15
    .end packed-switch
.end method
