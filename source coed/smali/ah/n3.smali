###### Class ah.n3 (ah.n3)
.class public final synthetic Lah/n3;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 6

    iput p5, p0, Lah/n3;->a:I

    iput-object p1, p0, Lah/n3;->b:Ljava/lang/Object;

    iput-object p2, p0, Lah/n3;->c:Ljava/lang/Object;

    iput-object p3, p0, Lah/n3;->d:Ljava/lang/Object;

    iput-object p4, p0, Lah/n3;->e:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 20

    move-object/from16 v0, p0

    iget v1, v0, Lah/n3;->a:I

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    const/4 v3, -0x1

    const-wide/16 v4, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x3

    const/4 v8, 0x0

    iget-object v9, v0, Lah/n3;->e:Ljava/lang/Object;

    iget-object v10, v0, Lah/n3;->d:Ljava/lang/Object;

    iget-object v11, v0, Lah/n3;->c:Ljava/lang/Object;

    iget-object v12, v0, Lah/n3;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_2a8

    check-cast v12, Lvg/a1;

    check-cast v11, Lah/d5$a;

    check-cast v10, Landroid/util/JsonReader;

    check-cast v9, Ljava/util/ArrayList;

    new-instance v1, Lvg/a1$f;

    invoke-direct {v1}, Lvg/a1$f;-><init>()V

    :try_start_24
    sget-object v2, Lag/k;->a:Lcc/n;

    new-instance v2, Lah/u2;

    invoke-direct {v2, v7, v1, v10}, Lah/u2;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v10, v2}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_2e} :catch_30

    move-object v8, v1

    goto :goto_6b

    :catch_30
    nop

    sget-object v2, Lag/g0;->c:Lcc/n;

    iget-object v2, v11, Lah/d5$a;->a:Ljava/util/concurrent/ConcurrentLinkedQueue;

    iget-object v3, v12, Lvg/a1;->a:Lvg/e1;

    iget-object v3, v3, Log/m;->a:Log/a0$a;

    if-eqz v3, :cond_3c

    goto :goto_3d

    :cond_3c
    move-object v3, v8

    :goto_3d
    iget-object v3, v3, Log/a0$a;->d:Ljava/lang/String;

    iget-object v4, v1, Lvg/a1$f;->a:Ljava/lang/String;

    if-nez v4, :cond_49

    iget v1, v1, Lvg/a1$f;->b:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    :cond_49
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": invalid item ("

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, "): "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    invoke-virtual {v10}, Landroid/util/JsonReader;->skipValue()V

    :goto_6b
    if-eqz v8, :cond_70

    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_70
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_73
    check-cast v12, Lsh/p3;

    move-object v14, v11

    check-cast v14, Lng/e;

    check-cast v10, Lsh/p3$j;

    check-cast v9, Lsh/p3$d;

    iget-object v1, v12, Lsh/p3;->h:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    if-eqz v2, :cond_a4

    iget-boolean v2, v14, Lng/e;->k:Z

    if-eqz v2, :cond_a4

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    const-wide/32 v6, 0x36ee80

    long-to-double v6, v6

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    mul-double v1, v1, v6

    double-to-long v1, v1

    move-wide/from16 v16, v1

    goto :goto_a6

    :cond_a4
    move-wide/from16 v16, v4

    :goto_a6
    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v13, Lah/e2;->e:Lah/i0;

    const/4 v15, 0x0

    const/16 v18, 0x2

    invoke-static/range {v13 .. v18}, Lah/i0;->u(Lah/i0;Lng/e;ZJI)Lng/h;

    move-result-object v1

    iget-object v2, v1, Lng/h;->k:Lfg/c;

    if-nez v2, :cond_c5

    invoke-static {v4, v5, v14}, Lah/j2;->c(JLng/e;)Z

    move-result v2

    if-eqz v2, :cond_c5

    const/4 v15, 0x0

    const/16 v18, 0x2

    invoke-static/range {v13 .. v18}, Lah/i0;->u(Lah/i0;Lng/e;ZJI)Lng/h;

    move-result-object v1

    :cond_c5
    sget-object v2, Lsh/p3;->v:Landroid/util/LruCache;

    iget-object v6, v14, Lng/e;->a:Ljava/lang/String;

    sget-object v7, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v15

    sget-wide v17, Lag/g0;->a:J

    add-long v15, v15, v17

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    new-instance v11, Lcc/j;

    invoke-direct {v11, v7, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v6, v11}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v12, Lsh/p3;->b:Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    if-eqz v1, :cond_f0

    new-instance v8, Ljava/lang/ref/WeakReference;

    invoke-direct {v8, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    :cond_f0
    new-instance v1, Lsh/u3;

    invoke-direct {v1, v8, v10, v14, v9}, Lsh/u3;-><init>(Ljava/lang/ref/WeakReference;Lsh/p3$j;Lng/e;Lsh/p3$d;)V

    cmp-long v6, v2, v4

    if-gtz v6, :cond_105

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_110

    :cond_105
    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Handler;

    invoke-virtual {v4, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_110
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_113
    check-cast v12, Lng/c;

    check-cast v11, Landroid/app/Activity;

    check-cast v10, Lpc/a;

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v12}, Lng/c;->p()Lah/r;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v3, 0x724d00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iput-object v9, v1, Lah/r;->f:Ljava/lang/Integer;

    sget-object v1, Lcc/r;->a:Lcc/r;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->i:Lah/v1;

    invoke-virtual {v1}, Lah/v1;->m()V

    const/16 v1, 0x8

    invoke-static {v12, v11, v10, v1}, Loh/u;->c(Lng/c;Landroid/app/Activity;Lpc/a;I)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_140
    check-cast v12, Landroid/app/Activity;

    check-cast v11, Llh/f;

    check-cast v10, Lcc/n;

    check-cast v9, Lpc/a;

    new-instance v1, Llh/t;

    invoke-virtual {v10}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f130145

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    const-wide v4, 0x72af00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v2, Lkg/t1;

    const/16 v4, 0x1b

    invoke-direct {v2, v4}, Lkg/t1;-><init>(I)V

    invoke-direct {v1, v12, v3, v11, v2}, Llh/t;-><init>(Landroid/app/Activity;Ljava/util/List;Lpc/a;Lpc/l;)V

    invoke-virtual {v10}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_17f
    :goto_17f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_19e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lng/e;

    invoke-virtual {v5}, Lng/e;->q()Lah/m1;

    move-result-object v5

    iget-object v5, v5, Lah/m1;->s:Ljava/lang/Boolean;

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v5, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_17f

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_17f

    :cond_19e
    new-instance v2, Lcom/unity3d/services/core/configuration/a;

    invoke-direct {v2, v9, v7}, Lcom/unity3d/services/core/configuration/a;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v1, v3, v2}, Llh/t;->b(Ljava/util/Collection;Lpc/p;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_1a9
    check-cast v12, Lkg/z0;

    check-cast v11, Lkg/k;

    check-cast v10, Lkg/z0;

    check-cast v9, Lkg/z0;

    iget-object v1, v12, Lkg/z0;->p:Lpc/l;

    iget-object v2, v12, Lkg/z0;->i:Lcg/z;

    if-eqz v1, :cond_1c3

    new-instance v2, Lcg/d;

    invoke-direct {v2, v11, v10, v9, v7}, Lcg/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iput-object v2, v11, Lkg/k;->j:Lpc/a;

    invoke-interface {v1, v11}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_248

    :cond_1c3
    new-instance v1, Lsh/a3;

    iget-object v3, v12, Lkg/z0;->b:Lpc/l;

    const/4 v4, 0x0

    if-eqz v3, :cond_1fa

    invoke-interface {v3, v11}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_1fa

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_1f8

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-static {v7}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v9

    if-eqz v9, :cond_1f0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    invoke-static {v7, v9}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    goto :goto_1f4

    :cond_1f0
    invoke-static {v7}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v7

    :goto_1f4
    invoke-static {v5, v7, v3, v6}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    :cond_1f8
    if-nez v3, :cond_22f

    :cond_1fa
    iget-object v3, v2, Lcg/z;->k:Lpc/a;

    if-eqz v3, :cond_22d

    invoke-interface {v3}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_22d

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_22f

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v7

    if-eqz v7, :cond_224

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    invoke-static {v4, v7}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    goto :goto_228

    :cond_224
    invoke-static {v4}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v4

    :goto_228
    invoke-static {v5, v4, v3, v6}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    goto :goto_22f

    :cond_22d
    const-string v3, ""

    :cond_22f
    :goto_22f
    iget-boolean v4, v2, Lcg/z;->f:Z

    const/16 v5, 0xc

    invoke-direct {v1, v3, v4, v8, v5}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    invoke-virtual {v2}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    invoke-static {v1, v2, v3}, Lsh/a3;->p(Lsh/a3;Ljava/lang/CharSequence;I)V

    iget-object v2, v11, Lkg/k;->a:Landroid/app/Activity;

    new-instance v3, Lbg/e;

    invoke-direct {v3, v12, v11, v10, v6}, Lbg/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v1, v2, v8, v3}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    :goto_248
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_24b
    check-cast v12, Log/a0$a;

    check-cast v11, Ljava/lang/String;

    check-cast v10, Lah/p3;

    check-cast v9, Lch/n;

    iget-object v1, v12, Log/a0$a;->j:Log/m;

    if-eqz v1, :cond_258

    goto :goto_259

    :cond_258
    move-object v1, v8

    :goto_259
    invoke-virtual {v1, v11}, Log/m;->E(Ljava/lang/String;)Z

    move-result v1

    if-ne v1, v6, :cond_28a

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Lah/o3;

    invoke-direct {v3, v9, v12}, Lah/o3;-><init>(Lch/n;Log/a0$a;)V

    cmp-long v6, v1, v4

    if-gtz v6, :cond_27e

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_2a4

    :cond_27e
    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Handler;

    invoke-virtual {v4, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_2a4

    :cond_28a
    sget-object v1, Log/a0;->a:Log/a0;

    sget-object v2, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->f()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-virtual {v1, v12, v2}, Log/a0;->n(Log/a0$a;Landroid/content/SharedPreferences;)Z

    sget-boolean v1, Lvh/m1;->a:Z

    iget-object v1, v10, Lah/p3;->a:Landroid/app/Activity;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const v2, 0x7f130195

    invoke-static {v2, v1, v8}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    :goto_2a4
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    nop

    :pswitch_data_2a8
    .packed-switch 0x0
        :pswitch_24b
        :pswitch_1a9
        :pswitch_140
        :pswitch_113
        :pswitch_73
    .end packed-switch
.end method
