###### Class ah.z4 (ah.z4)
.class public final synthetic Lah/z4;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Lah/z4;->a:I

    iput-object p2, p0, Lah/z4;->b:Ljava/lang/Object;

    iput-object p3, p0, Lah/z4;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 29

    move-object/from16 v1, p0

    iget v0, v1, Lah/z4;->a:I

    const-wide/16 v3, 0x0

    const/4 v5, -0x1

    const/4 v6, 0x0

    const/4 v7, 0x1

    iget-object v8, v1, Lah/z4;->c:Ljava/lang/Object;

    iget-object v9, v1, Lah/z4;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_31a

    check-cast v9, Ljava/lang/String;

    check-cast v8, Lah/a1;

    invoke-static {v9}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v9}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_2c

    :cond_21
    new-instance v0, Lah/t2;

    const/4 v2, 0x7

    invoke-direct {v0, v2, v9, v8}, Lah/t2;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0}, Lwh/a;->c(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    :goto_2c
    return-object v0

    :pswitch_2d
    check-cast v9, Ljava/util/List;

    check-cast v8, Lsh/o2;

    sget-object v0, Lvh/e1;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    sget-object v2, Lag/g0;->c:Lcc/n;

    const/16 v2, 0x1f4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    new-instance v4, Lvh/c1;

    invoke-direct {v4, v0, v8, v9}, Lvh/c1;-><init>(ILsh/o2;Ljava/util/List;)V

    invoke-static {v2, v3, v4}, Lag/g0;->c(JLpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_4e
    check-cast v9, Lvh/r0;

    check-cast v8, Ljava/util/List;

    invoke-virtual {v9, v8}, Lvh/r0;->f(Ljava/util/List;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_58
    move-object v7, v9

    check-cast v7, Lsh/x;

    move-object v10, v8

    check-cast v10, Lkg/k;

    invoke-static {}, Lvh/s;->a()Ljava/util/List;

    move-result-object v0

    new-instance v11, Ljava/util/LinkedList;

    check-cast v0, Ljava/util/Collection;

    invoke-direct {v11, v0}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    new-instance v13, Ljava/util/LinkedHashSet;

    invoke-direct {v13}, Ljava/util/LinkedHashSet;-><init>()V

    :goto_73
    invoke-virtual {v11}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    if-nez v0, :cond_b6

    invoke-virtual {v7}, Lsh/x;->b()V

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object v0, v10, Lkg/k;->a:Landroid/app/Activity;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    if-eqz v0, :cond_92

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    goto :goto_93

    :cond_92
    const/4 v2, 0x0

    :goto_93
    new-instance v0, Lvh/t$c;

    invoke-direct {v0, v2, v12, v10}, Lvh/t$c;-><init>(Ljava/lang/ref/WeakReference;Ljava/util/ArrayList;Lkg/k;)V

    cmp-long v2, v5, v3

    if-gtz v2, :cond_a8

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_b3

    :cond_a8
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v0, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_b3
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :cond_b6
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v13, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_145

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v13, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :try_start_c7
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v8

    if-nez v8, :cond_d2

    move-wide/from16 v17, v3

    const/16 v16, -0x1

    goto :goto_110

    :cond_d2
    array-length v9, v8

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_d5
    if-ge v14, v9, :cond_101

    aget-object v16, v8, v14
    :try_end_d9
    .catch Ljava/lang/Exception; {:try_start_c7 .. :try_end_d9} :catch_13b

    move-wide/from16 v17, v3

    :try_start_db
    sget-object v3, Lvg/z;->c:Ljava/util/List;

    invoke-static/range {v16 .. v16}, Lnc/d;->x(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4
    :try_end_e1
    .catch Ljava/lang/Exception; {:try_start_db .. :try_end_e1} :catch_ff

    const/16 v16, -0x1

    :try_start_e3
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v2, "."

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f9

    add-int/lit8 v15, v15, 0x1

    :cond_f9
    add-int/lit8 v14, v14, 0x1

    move-wide/from16 v3, v17

    const/4 v5, -0x1

    goto :goto_d5

    :catch_ff
    move-exception v0

    goto :goto_13e

    :cond_101
    move-wide/from16 v17, v3

    const/16 v16, -0x1

    const/16 v2, 0xa

    if-lt v15, v2, :cond_110

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_110

    :catch_10d
    move-exception v0

    :goto_10e
    const/4 v2, 0x0

    goto :goto_141

    :cond_110
    :goto_110
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_118

    new-array v0, v6, [Ljava/io/File;

    :cond_118
    array-length v2, v0

    const/4 v3, 0x0

    :goto_11a
    if-ge v3, v2, :cond_149

    aget-object v4, v0, v3

    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_132

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const/16 v8, 0x2e

    invoke-static {v5, v8}, Lxc/n;->Z(Ljava/lang/CharSequence;C)Z

    move-result v5

    if-nez v5, :cond_132

    move-object v5, v4

    goto :goto_133

    :cond_132
    const/4 v5, 0x0

    :goto_133
    if-eqz v5, :cond_138

    invoke-virtual {v11, v4}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z
    :try_end_138
    .catch Ljava/lang/Exception; {:try_start_e3 .. :try_end_138} :catch_10d

    :cond_138
    add-int/lit8 v3, v3, 0x1

    goto :goto_11a

    :catch_13b
    move-exception v0

    move-wide/from16 v17, v3

    :goto_13e
    const/16 v16, -0x1

    goto :goto_10e

    :goto_141
    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_149

    :cond_145
    move-wide/from16 v17, v3

    const/16 v16, -0x1

    :cond_149
    :goto_149
    move-wide/from16 v3, v17

    const/4 v5, -0x1

    goto/16 :goto_73

    :pswitch_14e
    check-cast v9, Lqh/a;

    check-cast v8, Ljava/util/ArrayList;

    new-instance v10, Lsh/h;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v2, 0x7f13044c

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v2, 0x791c00000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v2, Lah/u1;

    const/16 v3, 0xb

    invoke-direct {v2, v9, v3}, Lah/u1;-><init>(Ljava/lang/Object;I)V

    const/4 v3, 0x4

    invoke-direct {v10, v0, v2, v3}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_17a
    if-ge v6, v0, :cond_1af

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v6, v6, 0x1

    check-cast v2, Log/v;

    invoke-virtual {v2}, Log/v;->b()Ljava/lang/String;

    move-result-object v11

    new-instance v3, Log/h0;

    const/4 v4, 0x6

    invoke-direct {v3, v4, v9, v2}, Log/h0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v27, 0xfffe

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v26, v3

    invoke-static/range {v10 .. v27}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_17a

    :cond_1af
    iget-object v0, v9, Lqh/a;->a:Landroid/app/Activity;

    invoke-virtual {v10, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1b7
    move-wide/from16 v17, v3

    const/16 v16, -0x1

    check-cast v9, Log/a0$a;

    check-cast v8, Loh/h3;

    sget-object v0, Log/a0;->a:Log/a0;

    sget-object v2, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->f()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-virtual {v0, v9, v2}, Log/a0;->n(Log/a0$a;Landroid/content/SharedPreferences;)Z

    move-result v0

    if-eqz v0, :cond_1dc

    iget-boolean v0, v9, Log/a0$a;->k:Z

    if-eqz v0, :cond_1dc

    new-instance v0, Log/r;

    invoke-direct {v0, v9, v7}, Log/r;-><init>(Log/a0$a;I)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    :cond_1dc
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    new-instance v0, Loh/h3$g;

    invoke-direct {v0, v8}, Loh/h3$g;-><init>(Loh/h3;)V

    cmp-long v4, v2, v17

    if-gtz v4, :cond_1fb

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_206

    :cond_1fb
    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Handler;

    invoke-virtual {v4, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_206
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_209
    move-wide/from16 v17, v3

    const/16 v16, -0x1

    check-cast v9, Lmg/o;

    check-cast v8, Landroid/app/Activity;

    iget-boolean v0, v9, Lmg/o;->a:Z

    if-eqz v0, :cond_249

    iget-boolean v2, v9, Lmg/o;->b:Z

    if-nez v2, :cond_249

    iget-boolean v2, v9, Lmg/o;->c:Z

    if-nez v2, :cond_249

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    new-instance v4, Lmg/k;

    invoke-direct {v4, v8}, Lmg/k;-><init>(Landroid/app/Activity;)V

    cmp-long v5, v2, v17

    if-gtz v5, :cond_23c

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_247

    :cond_23c
    sget-object v5, Lag/g0;->c:Lcc/n;

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/Handler;

    invoke-virtual {v5, v4, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_247
    const/4 v3, 0x0

    goto :goto_260

    :cond_249
    sget-boolean v2, Lvh/m1;->a:Z

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const v2, 0x7f1301df

    const/4 v3, 0x0

    invoke-static {v2, v8, v3}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    sget-object v2, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v2, Lkg/m2;

    const/16 v4, 0x16

    invoke-direct {v2, v4}, Lkg/m2;-><init>(I)V

    invoke-static {v2}, Lah/d1;->b(Lpc/l;)V

    :goto_260
    if-eqz v0, :cond_2c4

    sget-boolean v0, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-nez v0, :cond_2c4

    sget-object v0, Log/a0;->c:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_26e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_28e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Log/a0$a;

    iget-object v5, v4, Log/a0$a;->h:Ljava/lang/String;

    const-string v6, "?"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_28f

    iget-object v4, v4, Log/a0$a;->f:Ljava/lang/String;

    invoke-static {v4, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_26e

    goto :goto_28f

    :cond_28e
    move-object v2, v3

    :cond_28f
    :goto_28f
    check-cast v2, Log/a0$a;

    if-eqz v2, :cond_2c4

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    long-to-double v5, v5

    mul-double v3, v3, v5

    double-to-long v3, v3

    new-instance v0, Lmg/l;

    invoke-direct {v0, v8, v2}, Lmg/l;-><init>(Landroid/app/Activity;Log/a0$a;)V

    cmp-long v2, v3, v17

    if-gtz v2, :cond_2b9

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_2c4

    :cond_2b9
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v0, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2c4
    :goto_2c4
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_2c7
    check-cast v9, Lag/m;

    check-cast v8, Lkotlin/jvm/internal/y;

    iget-object v0, v9, Lag/m;->a:Loe/m;

    invoke-virtual {v0}, Loe/m;->x()I

    move-result v13

    iget-object v0, v9, Lag/m;->a:Loe/m;

    invoke-virtual {v0}, Loe/m;->x()I

    move-result v14

    invoke-virtual {v9}, Lag/m;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Loe/m;->F()S

    move-result v15

    invoke-virtual {v0}, Loe/m;->F()S

    move-result v16

    iget v3, v8, Lkotlin/jvm/internal/y;->a:I

    if-lt v3, v7, :cond_2ee

    invoke-virtual {v0}, Loe/m;->F()S

    move-result v6

    move/from16 v17, v6

    goto :goto_2f0

    :cond_2ee
    const/16 v17, 0x0

    :goto_2f0
    invoke-virtual {v9}, Lag/m;->c()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9}, Lag/m;->c()Ljava/lang/String;

    move-result-object v18

    invoke-virtual {v9}, Lag/m;->c()Ljava/lang/String;

    move-result-object v19

    invoke-virtual {v9}, Lag/m;->c()Ljava/lang/String;

    move-result-object v20

    new-instance v10, Ljh/e0;

    if-nez v2, :cond_306

    const-string v2, ""

    :cond_306
    move-object v11, v2

    invoke-direct/range {v10 .. v20}, Ljh/e0;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v10

    :pswitch_30b
    check-cast v9, Lpc/l;

    check-cast v8, Ljh/j;

    invoke-interface {v9, v8}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    return-object v0

    nop

    :pswitch_data_31a
    .packed-switch 0x0
        :pswitch_30b
        :pswitch_2c7
        :pswitch_209
        :pswitch_1b7
        :pswitch_14e
        :pswitch_58
        :pswitch_4e
        :pswitch_2d
    .end packed-switch
.end method

###### Class vh.c1 (vh.c1)
.class public final synthetic Lvh/c1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lsh/o2;

.field public final synthetic c:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(ILsh/o2;Ljava/util/List;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lvh/c1;->a:I

    iput-object p2, p0, Lvh/c1;->b:Lsh/o2;

    iput-object p3, p0, Lvh/c1;->c:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 13

    new-instance v4, Lag/y;

    invoke-direct {v4}, Lag/y;-><init>()V

    sget-object v0, Lkg/f3;->x:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->a()Z

    move-result v5

    sget-object v6, Lah/k;->a:Lah/k;

    new-instance v8, Log/t;

    const/4 v0, 0x6

    invoke-direct {v8, v0}, Log/t;-><init>(I)V

    sget-object v0, Lkg/f3;->w:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->a()Z

    move-result v0

    if-eqz v0, :cond_2a

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v0

    if-eqz v0, :cond_2a

    const/4 v0, 0x1

    const/4 v9, 0x1

    goto :goto_2c

    :cond_2a
    const/4 v0, 0x0

    const/4 v9, 0x0

    :goto_2c
    new-instance v0, Lvh/d1;

    iget v1, p0, Lvh/c1;->a:I

    iget-object v2, p0, Lvh/c1;->c:Ljava/util/List;

    iget-object v3, p0, Lvh/c1;->b:Lsh/o2;

    invoke-direct/range {v0 .. v5}, Lvh/d1;-><init>(ILjava/util/List;Lsh/o2;Lag/y;Z)V

    const/4 v11, 0x5

    const/4 v7, 0x0

    move-object v10, v0

    invoke-static/range {v6 .. v11}, Lah/k;->d(Lah/k;Ljava/util/List;Lpc/l;ZLpc/l;I)V

    invoke-virtual {v4}, Lag/y;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6a

    sget-object v0, Lvh/e1;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-ne v1, v0, :cond_6a

    invoke-virtual {v4}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4f
    move-object v1, v0

    check-cast v1, Lag/y$a;

    invoke-virtual {v1}, Lag/y$a;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6a

    invoke-virtual {v1}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lng/h;

    invoke-virtual {v3, v1}, Lsh/o2;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_4f

    :cond_6a
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class vh.d1 (vh.d1)
.class public final synthetic Lvh/d1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/util/List;

.field public final synthetic c:Lsh/o2;

.field public final synthetic d:Lag/y;

.field public final synthetic e:Z


# direct methods
.method public synthetic constructor <init>(ILjava/util/List;Lsh/o2;Lag/y;Z)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lvh/d1;->a:I

    iput-object p2, p0, Lvh/d1;->b:Ljava/util/List;

    iput-object p3, p0, Lvh/d1;->c:Lsh/o2;

    iput-object p4, p0, Lvh/d1;->d:Lag/y;

    iput-boolean p5, p0, Lvh/d1;->e:Z

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    check-cast p1, Lfg/c;

    sget-object v0, Lvh/e1;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    iget v1, p0, Lvh/d1;->a:I

    const/4 v2, 0x2

    if-eq v1, v0, :cond_e

    goto :goto_57

    :cond_e
    iget-object v0, p1, Lfg/c;->a:Ljava/lang/String;

    iget-object v1, p0, Lvh/d1;->b:Ljava/util/List;

    invoke-static {v0, v1}, Lvh/e1;->a(Ljava/lang/String;Ljava/util/List;)I

    move-result v0

    iget-object v3, p1, Lfg/c;->l:Ljava/lang/String;

    invoke-static {v3, v1}, Lvh/e1;->a(Ljava/lang/String;Ljava/util/List;)I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/4 v3, 0x1

    if-eq v0, v3, :cond_44

    iget-object v4, p0, Lvh/d1;->d:Lag/y;

    if-eq v0, v2, :cond_3b

    iget-boolean v0, p0, Lvh/d1;->e:Z

    if-eqz v0, :cond_39

    invoke-static {v1, p1}, Lvh/e1;->c(Ljava/util/List;Lfg/c;)Z

    move-result v0

    if-eqz v0, :cond_39

    new-instance v0, Lng/h;

    invoke-direct {v0, p1}, Lng/h;-><init>(Lfg/c;)V

    invoke-virtual {v4, v0}, Lag/y;->add(Ljava/lang/Object;)Z

    :cond_39
    :goto_39
    const/4 v2, 0x1

    goto :goto_57

    :cond_3b
    new-instance v0, Lng/h;

    invoke-direct {v0, p1}, Lng/h;-><init>(Lfg/c;)V

    invoke-virtual {v4, v0}, Lag/y;->add(Ljava/lang/Object;)Z

    goto :goto_39

    :cond_44
    new-instance v0, Lng/h;

    invoke-direct {v0, p1}, Lng/h;-><init>(Lfg/c;)V

    iget-object p1, p0, Lvh/d1;->c:Lsh/o2;

    invoke-virtual {p1, v0}, Lsh/o2;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_39

    :goto_57
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method
