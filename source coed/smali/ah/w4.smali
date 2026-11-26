###### Class ah.w4 (ah.w4)
.class public final synthetic Lah/w4;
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

    iput p1, p0, Lah/w4;->a:I

    iput-object p2, p0, Lah/w4;->b:Ljava/lang/Object;

    iput-object p3, p0, Lah/w4;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 29

    move-object/from16 v0, p0

    iget v1, v0, Lah/w4;->a:I

    const/4 v2, -0x1

    const/4 v3, 0x2

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    iget-object v8, v0, Lah/w4;->c:Ljava/lang/Object;

    iget-object v9, v0, Lah/w4;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_2bc

    check-cast v9, Landroid/util/JsonReader;

    check-cast v8, Ljava/lang/String;

    new-instance v1, Lkotlin/jvm/internal/a0;

    invoke-direct {v1}, Lkotlin/jvm/internal/a0;-><init>()V

    const-wide v2, 0x13100000000L

    sget-object v4, Lxa/j;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    new-instance v2, Lkotlin/jvm/internal/z;

    invoke-direct {v2}, Lkotlin/jvm/internal/z;-><init>()V

    sget-object v3, Lag/k;->a:Lcc/n;

    new-instance v3, Lvg/h0;

    invoke-direct {v3, v1, v9, v2, v8}, Lvg/h0;-><init>(Lkotlin/jvm/internal/a0;Landroid/util/JsonReader;Lkotlin/jvm/internal/z;Ljava/lang/String;)V

    invoke-static {v9, v3}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    new-instance v3, Lwh/t0$a;

    iget-object v1, v1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-wide v4, v2, Lkotlin/jvm/internal/z;->a:J

    invoke-direct {v3, v1, v4, v5}, Lwh/t0$a;-><init>(Ljava/lang/String;J)V

    return-object v3

    :pswitch_42
    check-cast v9, Ljava/lang/String;

    check-cast v8, Lwh/k;

    new-instance v1, Lah/v;

    const/16 v2, 0x8

    invoke-direct {v1, v2, v9, v8}, Lah/v;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1}, Lwh/a;->c(Lpc/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_53
    check-cast v9, Ljava/lang/String;

    check-cast v8, Lvh/r0;

    new-instance v10, Lsh/h;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13048b

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x96c00000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v2, Lah/c1;

    const/16 v3, 0xf

    invoke-direct {v2, v8, v3}, Lah/c1;-><init>(Ljava/lang/Object;I)V

    const/4 v3, 0x4

    invoke-direct {v10, v1, v2, v3}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->g()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_8c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_f9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcc/j;

    iget-object v2, v2, Lcc/j;->b:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    if-nez v2, :cond_b9

    const-wide v5, 0x97b00000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_b7
    move-object v11, v2

    goto :goto_cc

    :cond_b9
    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v5, 0x97c00000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_b7

    :goto_cc
    invoke-virtual {v9, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v21

    new-instance v2, Ljg/q1;

    const/4 v5, 0x5

    invoke-direct {v2, v3, v9, v8, v5}, Ljg/q1;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v27, 0xfbfe

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v26, v2

    invoke-static/range {v10 .. v27}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_8c

    :cond_f9
    iget-object v1, v8, Lvh/r0;->a:Landroid/app/Activity;

    invoke-virtual {v10, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_101
    check-cast v9, Lnh/u;

    move-object v10, v8

    check-cast v10, Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, v9, Lnh/u;->d:Lng/h;

    if-eqz v1, :cond_10f

    invoke-virtual {v1}, Lng/h;->v()J

    move-result-wide v1

    goto :goto_118

    :cond_10f
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v11, Lag/g0;->a:J

    add-long/2addr v1, v11

    :goto_118
    sget-object v6, Lah/e2;->a:Lah/e2;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lah/e2;->f:Lah/v0;

    iget-object v8, v9, Lnh/u;->b:Lng/e;

    iget-object v11, v9, Lnh/u;->d:Lng/h;

    if-eqz v11, :cond_129

    invoke-virtual {v11}, Lng/h;->p()J

    move-result-wide v4

    :cond_129
    int-to-long v11, v3

    div-long/2addr v4, v11

    sub-long v4, v1, v4

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v8, v4, v5, v7}, Lah/v0;->g(Lng/e;JZ)Lfg/c;

    move-result-object v3

    if-nez v3, :cond_140

    sget-object v3, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    iget-object v3, v9, Lnh/u;->b:Lng/e;

    invoke-static {v1, v2, v3}, Lvh/h0;->a(JLng/e;)Lng/h;

    move-result-object v1

    :goto_13e
    move-object v12, v1

    goto :goto_146

    :cond_140
    new-instance v1, Lng/h;

    invoke-direct {v1, v3}, Lng/h;-><init>(Lfg/c;)V

    goto :goto_13e

    :goto_146
    invoke-virtual {v12}, Lng/h;->u()J

    move-result-wide v1

    invoke-virtual {v12}, Lng/h;->v()J

    move-result-wide v3

    sget-object v5, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v13, Lag/g0;->a:J

    add-long/2addr v5, v13

    cmp-long v8, v1, v5

    if-gtz v8, :cond_170

    cmp-long v1, v5, v3

    if-gtz v1, :cond_170

    iget-object v13, v9, Lnh/u;->b:Lng/e;

    iget-object v14, v9, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    const/16 v18, 0x0

    const/16 v19, 0x60

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v15, 0x1

    const-wide/16 v16, 0x0

    invoke-static/range {v10 .. v19}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    goto :goto_17f

    :cond_170
    iget-object v13, v9, Lnh/u;->b:Lng/e;

    iget-object v14, v9, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    const/16 v18, 0x0

    const/16 v19, 0x60

    const/4 v11, 0x1

    const/4 v15, 0x1

    const-wide/16 v16, 0x0

    invoke-static/range {v10 .. v19}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    :goto_17f
    invoke-virtual {v10, v7}, Lstudio/scillarium/ottnavigator/PlayerActivity;->w(Z)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_185
    check-cast v9, Lsh/h2;

    check-cast v8, Landroid/app/Activity;

    invoke-virtual {v9, v8}, Lsh/h2;->r(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_18f
    check-cast v9, Lsh/q1;

    check-cast v8, Lpg/m;

    iget-object v1, v9, Lsh/q1;->e:Lnh/u;

    iget-object v3, v1, Lnh/u;->b:Lng/e;

    invoke-virtual {v3}, Lng/e;->q()Lah/m1;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v4, v8, Lpg/m;->w:Ljava/lang/Boolean;

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v4, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1a9

    goto :goto_1aa

    :cond_1a9
    const/4 v2, 0x1

    :goto_1aa
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    if-eqz v2, :cond_1b1

    move-object v6, v4

    :cond_1b1
    const-string v2, "tun"

    invoke-virtual {v3, v6, v2}, Lah/m1;->d(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v2, Lcc/r;->a:Lcc/r;

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->i:Lah/v1;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lag/g0;->c:Lcc/n;

    iget-object v2, v2, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v2}, Lah/v1$a;->a()V

    new-instance v2, Lch/m;

    const/4 v3, 0x6

    invoke-direct {v2, v9, v3}, Lch/m;-><init>(Ljava/lang/Object;I)V

    invoke-static {v7, v1, v2}, Log/i0$a;->c(ILnh/u;Lpc/l;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_1d5
    check-cast v9, Loh/d4;

    check-cast v8, Lsh/x;

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    iget-object v3, v9, Loh/d4;->l0:Ljh/j;

    if-nez v3, :cond_1e3

    goto :goto_1e4

    :cond_1e3
    move-object v6, v3

    :goto_1e4
    iget-object v3, v6, Ljh/j;->d:Lag/y;

    invoke-virtual {v3}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1ea
    move-object v6, v3

    check-cast v6, Lag/y$a;

    invoke-virtual {v6}, Lag/y$a;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_226

    invoke-virtual {v6}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljh/j;

    iget-object v6, v6, Ljh/j;->c:Lfg/c;

    invoke-virtual {v6}, Lfg/c;->g()Ljava/util/List;

    move-result-object v6

    if-eqz v6, :cond_1ea

    check-cast v6, Ljava/lang/Iterable;

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_207
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_1ea

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    if-nez v11, :cond_21a

    goto :goto_222

    :cond_21a
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    :goto_222
    invoke-interface {v1, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_207

    :cond_226
    invoke-virtual {v8}, Lsh/x;->b()V

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v3

    if-le v3, v7, :cond_259

    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    new-instance v6, Loh/h4;

    invoke-direct {v6, v9, v1}, Loh/h4;-><init>(Loh/d4;Ljava/util/LinkedHashSet;)V

    cmp-long v1, v2, v4

    if-gtz v1, :cond_24e

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_259

    :cond_24e
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v6, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_259
    :goto_259
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_25c
    check-cast v9, Lpc/l;

    check-cast v8, Lng/e;

    invoke-interface {v9, v8}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_266
    check-cast v9, Landroid/app/Activity;

    check-cast v8, Lng/e;

    new-instance v1, Lah/l5;

    const/16 v2, 0xb

    invoke-direct {v1, v8, v2}, Lah/l5;-><init>(Ljava/lang/Object;I)V

    sget-object v2, Lkg/g3;->Y:Lkg/g3;

    invoke-virtual {v2, v7}, Lkg/g3;->l(Z)Z

    move-result v2

    if-eqz v2, :cond_2a6

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v2

    if-eqz v2, :cond_2a6

    sget-object v2, Lah/x3;->a:Lcc/n;

    invoke-static {v3}, Lah/x3;->c(I)Z

    move-result v2

    if-eqz v2, :cond_2a6

    sget-boolean v2, Lvh/m1;->a:Z

    const v2, 0x7f130185

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v9, v2, v6}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    new-instance v2, Lng/a;

    invoke-direct {v2, v1, v7}, Lng/a;-><init>(Lpc/a;I)V

    invoke-static {v9, v3, v7, v2}, Lah/x3;->d(Landroid/app/Activity;IZLpc/a;)V

    goto :goto_2a9

    :cond_2a6
    invoke-virtual {v1}, Lah/l5;->invoke()Ljava/lang/Object;

    :goto_2a9
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_2ac
    check-cast v9, Lah/d5;

    check-cast v8, Log/a0$a;

    new-instance v1, Lah/k4;

    const/4 v2, 0x0

    invoke-direct {v1, v8, v2}, Lah/k4;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v9, v1}, Lah/d5;->H(Lpc/l;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_data_2bc
    .packed-switch 0x0
        :pswitch_2ac
        :pswitch_266
        :pswitch_25c
        :pswitch_1d5
        :pswitch_18f
        :pswitch_185
        :pswitch_101
        :pswitch_53
        :pswitch_42
    .end packed-switch
.end method
