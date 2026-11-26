###### Class oh.d1 (oh.d1)
.class public final synthetic Loh/d1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Loh/d1;->a:I

    iput-object p1, p0, Loh/d1;->b:Ljava/lang/Object;

    iput-object p2, p0, Loh/d1;->c:Ljava/lang/Object;

    iput-object p3, p0, Loh/d1;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 29

    move-object/from16 v0, p0

    iget v1, v0, Loh/d1;->a:I

    const/4 v2, 0x6

    const/4 v3, 0x1

    sget-object v4, Lxa/j;->a:[Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v6, 0x0

    iget-object v7, v0, Loh/d1;->d:Ljava/lang/Object;

    iget-object v8, v0, Loh/d1;->c:Ljava/lang/Object;

    iget-object v9, v0, Loh/d1;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_24c

    check-cast v9, Lwh/k0;

    check-cast v8, Ljava/lang/String;

    check-cast v7, Ljava/lang/String;

    sget-object v1, Lag/g0;->c:Lcc/n;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Lwh/k0$d;

    invoke-direct {v3, v9, v8, v7}, Lwh/k0$d;-><init>(Lwh/k0;Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 v4, 0x0

    cmp-long v6, v1, v4

    if-gtz v6, :cond_3b

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_46

    :cond_3b
    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Handler;

    invoke-virtual {v4, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_46
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_49
    check-cast v9, Lwh/e;

    check-cast v7, Lwh/t0;

    iget-object v1, v9, Lwh/e;->a:Landroid/app/Activity;

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v10, 0x7f1304b6

    invoke-virtual {v5, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-wide v10, 0x82400000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-string v4, "\u2601 "

    invoke-virtual {v4, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v10, Lsh/h;

    invoke-direct {v10, v4, v6, v2}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iput-boolean v3, v10, Lsh/h;->b:Z

    new-instance v2, Lwh/o;

    invoke-direct {v2, v9}, Lwh/o;-><init>(Lwh/e;)V

    iput-object v2, v10, Lsh/h;->m:Lpc/a;

    check-cast v8, Ljava/lang/Iterable;

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_7e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_f6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Log/a0$a;

    iget-object v11, v3, Log/a0$a;->d:Ljava/lang/String;

    iget-boolean v4, v3, Log/a0$a;->k:Z

    if-eqz v4, :cond_93

    const/16 v4, 0x14

    goto :goto_95

    :cond_93
    const/16 v4, 0x57

    :goto_95
    new-instance v5, Lgg/a;

    invoke-direct {v5, v4}, Lgg/a;-><init>(I)V

    iget-object v4, v7, Lwh/t0;->g:Ljava/util/List;

    check-cast v4, Ljava/lang/Iterable;

    instance-of v8, v4, Ljava/util/Collection;

    if-eqz v8, :cond_ac

    move-object v8, v4

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_ac

    goto :goto_d0

    :cond_ac
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_b0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_d0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lwh/t0$b;

    iget-object v8, v8, Lwh/t0$b;->a:Ljava/lang/String;

    iget-object v12, v3, Log/a0$a;->d:Ljava/lang/String;

    invoke-static {v8, v12}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_b0

    new-instance v4, Lgg/a;

    const/16 v8, 0x43

    invoke-direct {v4, v8}, Lgg/a;-><init>(I)V

    move-object/from16 v18, v4

    goto :goto_d2

    :cond_d0
    :goto_d0
    move-object/from16 v18, v6

    :goto_d2
    new-instance v4, Lwh/t;

    invoke-direct {v4, v3, v9}, Lwh/t;-><init>(Log/a0$a;Lwh/e;)V

    const v27, 0xff5e

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v26, v4

    move-object/from16 v16, v5

    invoke-static/range {v10 .. v27}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_7e

    :cond_f6
    invoke-virtual {v10, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_fc
    check-cast v9, Lwh/e;

    check-cast v8, Ljava/lang/String;

    check-cast v7, Ljava/lang/String;

    new-instance v1, Lsh/a3;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v10, 0x7f1303e5

    invoke-virtual {v3, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v10, 0x89700000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {v1, v3, v5, v6, v2}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object v2, v9, Lwh/e;->a:Landroid/app/Activity;

    new-instance v3, Lah/d0;

    const/16 v4, 0x10

    invoke-direct {v3, v9, v4}, Lah/d0;-><init>(Ljava/lang/Object;I)V

    new-instance v4, Lah/e1;

    const/4 v5, 0x3

    invoke-direct {v4, v9, v8, v7, v5}, Lah/e1;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v1, v2, v3, v4}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_131
    check-cast v9, Ljava/lang/String;

    check-cast v8, Ljava/lang/String;

    check-cast v7, Lah/b0;

    new-instance v1, Lzf/a;

    const-wide v10, 0x24b00000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v10, 0x25300000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-wide v10, 0x25700000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Lcc/j;

    invoke-direct {v11, v10, v9}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v9, 0x25d00000000L

    invoke-static {v9, v10, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v9, Lcc/j;

    invoke-direct {v9, v4, v8}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v4, 0x2

    new-array v4, v4, [Lcc/j;

    aput-object v11, v4, v5

    aput-object v9, v4, v3

    invoke-static {v4}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v4

    invoke-direct {v1, v2, v6, v4, v3}, Lzf/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    new-instance v2, Lch/m;

    const/16 v3, 0xb

    invoke-direct {v2, v7, v3}, Lch/m;-><init>(Ljava/lang/Object;I)V

    invoke-static {v2, v1}, Lwh/a;->a(Lpc/l;Lzf/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_182
    check-cast v9, Landroid/app/Activity;

    check-cast v8, Lpc/a;

    check-cast v7, Lpc/l;

    new-instance v1, Lsh/a3;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f130147

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xe

    invoke-direct {v1, v2, v5, v6, v3}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    new-instance v2, Lah/v2;

    invoke-direct {v2, v8, v3}, Lah/v2;-><init>(Ljava/lang/Object;I)V

    new-instance v3, Lvh/k1;

    invoke-direct {v3, v7}, Lvh/k1;-><init>(Lpc/l;)V

    invoke-virtual {v1, v9, v2, v3}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_1ac
    check-cast v8, Lvh/r0;

    iget-object v1, v8, Lvh/r0;->b:Log/a0$a;

    check-cast v7, Ljava/util/Map$Entry;

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2, v9}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    if-eqz v3, :cond_1d5

    iget-object v1, v1, Log/a0$a;->m:Lag/z;

    const-wide v2, 0xa5700000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v6}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_1f4

    :cond_1d5
    iget-object v1, v1, Log/a0$a;->m:Lag/z;

    const-wide v9, 0xa5c00000000L

    invoke-static {v9, v10, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Lorg/json/JSONObject;

    const-wide v9, 0xa6100000000L

    invoke-static {v9, v10, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {v5, v2}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_1f4
    invoke-static {v6}, Lvh/r0;->d(Lpc/a;)V

    invoke-virtual {v8}, Lvh/r0;->c()V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_1fd
    check-cast v9, Landroid/util/JsonReader;

    check-cast v8, Ljava/util/ArrayList;

    check-cast v7, Ljava/lang/String;

    new-instance v1, Lvg/u0$d;

    invoke-direct {v1}, Lvg/u0$d;-><init>()V

    invoke-virtual {v8, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object v2, Lag/k;->a:Lcc/n;

    new-instance v2, Lah/h4;

    invoke-direct {v2, v1, v9, v7}, Lah/h4;-><init>(Lvg/u0$d;Landroid/util/JsonReader;Ljava/lang/String;)V

    invoke-static {v9, v2}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_218
    check-cast v9, Landroid/app/Activity;

    check-cast v8, Log/v;

    check-cast v7, Loh/h3;

    sget-object v1, Lstudio/scillarium/ottnavigator/EditProviderActivity;->m:Ljava/lang/ref/WeakReference;

    invoke-static {v9, v8, v6, v7}, Lstudio/scillarium/ottnavigator/EditProviderActivity$a;->a(Landroid/app/Activity;Log/v;Log/a0$a;Loh/h3;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_226
    check-cast v9, Loh/i1;

    check-cast v8, Lhh/v$b;

    check-cast v7, Lhh/v$a;

    iget-object v1, v9, Loh/i1;->c:Lhh/v;

    iget-object v1, v1, Lhh/v;->a:Lng/e;

    invoke-virtual {v1}, Lng/e;->q()Lah/m1;

    move-result-object v1

    new-instance v2, Lhh/u;

    invoke-direct {v2, v5, v7, v8}, Lhh/u;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Lah/m1;->a(Lpc/l;)V

    sget-boolean v1, Lvh/m1;->a:Z

    iget-object v1, v9, Loh/i1;->a:Landroid/app/Activity;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const v2, 0x7f130305

    invoke-static {v2, v1, v6}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    nop

    :pswitch_data_24c
    .packed-switch 0x0
        :pswitch_226
        :pswitch_218
        :pswitch_1fd
        :pswitch_1ac
        :pswitch_182
        :pswitch_131
        :pswitch_fc
        :pswitch_49
    .end packed-switch
.end method
