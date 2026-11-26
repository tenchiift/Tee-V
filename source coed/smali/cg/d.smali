###### Class cg.d (cg.d)
.class public final synthetic Lcg/d;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/util/JsonReader;Ljava/lang/String;Ljh/a0;)V
    .registers 5

    const/4 v0, 0x2

    iput v0, p0, Lcg/d;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcg/d;->c:Ljava/lang/Object;

    iput-object p2, p0, Lcg/d;->b:Ljava/lang/Object;

    iput-object p3, p0, Lcg/d;->d:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Lcg/d;->a:I

    iput-object p1, p0, Lcg/d;->b:Ljava/lang/Object;

    iput-object p2, p0, Lcg/d;->c:Ljava/lang/Object;

    iput-object p3, p0, Lcg/d;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 27

    move-object/from16 v1, p0

    iget v0, v1, Lcg/d;->a:I

    const/16 v5, 0x3e8

    const/4 v6, 0x3

    const-string v7, "/"

    const/4 v11, 0x2

    const/4 v13, 0x0

    iget-object v14, v1, Lcg/d;->d:Ljava/lang/Object;

    iget-object v15, v1, Lcg/d;->c:Ljava/lang/Object;

    const/16 v16, 0x0

    iget-object v4, v1, Lcg/d;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_5d4

    check-cast v4, Lsh/b2;

    check-cast v15, Landroid/app/Activity;

    check-cast v14, Loh/h3;

    sget-object v0, Lch/p;->a:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-wide/16 v17, 0x0

    const/4 v8, 0x6

    invoke-static {v8, v0, v13}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v0

    const-wide v8, 0x84b200000000L

    const/16 v19, -0x1

    sget-object v10, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v8, v9, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v8, 0x84ba00000000L

    invoke-static {v8, v9, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v8, 0x84c600000000L

    invoke-static {v8, v9, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    sget-object v9, Lvh/b0;->a:Lcc/n;

    invoke-static {}, Lvh/k;->f()Ljava/lang/String;

    move-result-object v9

    const-wide v2, 0x84cd00000000L

    invoke-static {v2, v3, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v9}, Lvh/b0;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v8, v2}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_6e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3, v8}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_6e

    :cond_8a
    iget-object v0, v0, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lag/g0;->c:Lcc/n;

    sget-object v2, Lbg/f;->a:Lbg/f;

    const-wide v8, 0x84a300000000L

    invoke-static {v8, v9, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v6}, Lbg/f;->e(Lbg/f;I)Ljava/lang/String;

    move-result-object v2

    new-instance v6, Lcc/j;

    invoke-direct {v6, v3, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v2, 0x84ae00000000L

    invoke-static {v2, v3, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lvh/k;->c()I

    move-result v3

    sget-object v8, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v8

    invoke-virtual {v8}, Lstudio/scillarium/ottnavigator/b;->j()Ljava/lang/String;

    move-result-object v8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v22

    sget-wide v24, Lag/g0;->a:J

    add-long v22, v22, v24

    const/4 v9, 0x1

    int-to-long v12, v5

    div-long v12, v22, v12

    long-to-int v5, v12

    const v12, 0x64ce67f2

    sub-int/2addr v5, v12

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v12

    invoke-virtual {v12}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Lcc/j;

    invoke-direct {v5, v2, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v2, v11, [Lcc/j;

    aput-object v6, v2, v16

    aput-object v5, v2, v9

    invoke-static {v2}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v2

    const/16 v3, 0x3c

    const/4 v5, 0x0

    invoke-static {v0, v2, v5, v3}, Lbg/f;->a(Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_10c

    :cond_109
    :goto_109
    const/4 v13, 0x0

    goto/16 :goto_29b

    :cond_10c
    sget-object v2, Lag/k;->a:Lcc/n;

    invoke-static {v0}, Lag/k;->j(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    const-wide v2, 0x84db00000000L

    invoke-static {v2, v3, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_122

    goto :goto_123

    :cond_122
    const/4 v0, 0x0

    :goto_123
    if-eqz v0, :cond_109

    const-wide v2, 0x84e000000000L

    invoke-static {v2, v3, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lag/k;->j(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    const-wide v2, 0x84e500000000L

    invoke-static {v2, v3, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_1e0

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v3

    const v5, -0x71179b74

    if-eq v3, v5, :cond_1c0

    const/16 v5, 0xeeb

    if-eq v3, v5, :cond_1a0

    const v5, 0x1a54f

    if-eq v3, v5, :cond_180

    const v5, 0x700681d2

    if-eq v3, v5, :cond_162

    goto/16 :goto_1e0

    :cond_162
    const-wide v5, 0x84f200000000L    # 7.2220004749712E-310

    invoke-static {v5, v6, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_173

    goto/16 :goto_1e0

    :cond_173
    sget-object v2, Log/a0;->a:Log/a0;

    const/16 v2, 0x1a

    invoke-static {v2}, Llg/a;->a(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Log/a0;->p(Ljava/lang/String;)Log/v;

    move-result-object v2

    goto :goto_1e1

    :cond_180
    const-wide v5, 0x84fe00000000L

    invoke-static {v5, v6, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_190

    goto :goto_1e0

    :cond_190
    sget-object v2, Log/a0;->a:Log/a0;

    const-wide v2, 0x850f00000000L

    invoke-static {v2, v3, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Log/a0;->p(Ljava/lang/String;)Log/v;

    move-result-object v2

    goto :goto_1e1

    :cond_1a0
    const-wide v5, 0x84fb00000000L

    invoke-static {v5, v6, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1b0

    goto :goto_1e0

    :cond_1b0
    sget-object v2, Log/a0;->a:Log/a0;

    const-wide v2, 0x850200000000L

    invoke-static {v2, v3, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Log/a0;->p(Ljava/lang/String;)Log/v;

    move-result-object v2

    goto :goto_1e1

    :cond_1c0
    const-wide v5, 0x84ea00000000L

    invoke-static {v5, v6, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1d0

    goto :goto_1e0

    :cond_1d0
    sget-object v2, Log/a0;->a:Log/a0;

    const-wide v2, 0x850600000000L

    invoke-static {v2, v3, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Log/a0;->p(Ljava/lang/String;)Log/v;

    move-result-object v2

    goto :goto_1e1

    :cond_1e0
    :goto_1e0
    const/4 v2, 0x0

    :goto_1e1
    if-nez v2, :cond_1fe

    sget-boolean v0, Lvh/m1;->a:Z

    const v0, 0x7f130195

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v2, 0x851c00000000L

    invoke-static {v2, v3, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v5, 0x0

    invoke-static {v5, v0, v5}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    goto/16 :goto_109

    :cond_1fe
    new-instance v3, Log/a0$a;

    iget-object v5, v2, Log/v;->a:Ljava/lang/String;

    invoke-virtual {v2}, Log/v;->b()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v3, v5, v6, v2}, Log/a0$a;-><init>(Ljava/lang/String;Ljava/lang/String;Log/v;)V

    const-wide v5, 0x852b00000000L

    invoke-static {v5, v6, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iput-object v2, v3, Log/a0$a;->e:Ljava/lang/String;

    const-wide v5, 0x852f00000000L

    invoke-static {v5, v6, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iput-object v2, v3, Log/a0$a;->f:Ljava/lang/String;

    const-wide v5, 0x853500000000L

    invoke-static {v5, v6, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iput-object v2, v3, Log/a0$a;->g:Ljava/lang/String;

    const-wide v5, 0x853a00000000L

    invoke-static {v5, v6, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iput-object v2, v3, Log/a0$a;->h:Ljava/lang/String;

    const-wide v5, 0x853e00000000L

    invoke-static {v5, v6, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const/16 v5, 0xa

    const/4 v6, 0x0

    invoke-static {v3, v6, v2, v5}, Lvh/y0;->d(Log/a0$a;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Log/a0$a;->d:Ljava/lang/String;

    const-wide v5, 0x854300000000L

    invoke-static {v5, v6, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-wide v5, 0x854a00000000L

    invoke-static {v5, v6, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_298

    const-wide v5, 0x854c00000000L

    invoke-static {v5, v6, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v5, 0x855100000000L

    invoke-static {v5, v6, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v5, v3, Log/a0$a;->m:Lag/z;

    invoke-virtual {v5, v0, v2}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_298
    iput-boolean v9, v3, Log/a0$a;->k:Z

    move-object v13, v3

    :goto_29b
    if-eqz v13, :cond_2f5

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    new-instance v0, Loh/i3;

    invoke-direct {v0, v4}, Loh/i3;-><init>(Lsh/b2;)V

    cmp-long v4, v2, v17

    if-gtz v4, :cond_2bb

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_2b9
    const/4 v9, 0x1

    goto :goto_2c7

    :cond_2bb
    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Handler;

    invoke-virtual {v4, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_2b9

    :goto_2c7
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    long-to-double v4, v4

    mul-double v2, v2, v4

    double-to-long v2, v2

    new-instance v0, Loh/j3;

    invoke-direct {v0, v13, v15, v14}, Loh/j3;-><init>(Log/a0$a;Landroid/app/Activity;Loh/h3;)V

    cmp-long v4, v2, v17

    if-gtz v4, :cond_2ea

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_2f5

    :cond_2ea
    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Handler;

    invoke-virtual {v4, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2f5
    :goto_2f5
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_2f8
    check-cast v4, Lng/e;

    check-cast v15, Lng/e;

    check-cast v14, Lpc/a;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    invoke-virtual {v0, v4}, Lah/i0;->s(Lng/e;)V

    invoke-static {v11, v15}, Lah/r0;->e(ILng/e;)V

    if-eqz v14, :cond_310

    invoke-interface {v14}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_310
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_313
    check-cast v4, Lng/c;

    check-cast v15, Landroid/app/Activity;

    check-cast v14, Lpc/a;

    const/4 v5, 0x0

    invoke-static {v4, v15, v14, v5}, Loh/u;->b(Lng/c;Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_320
    const-wide/16 v17, 0x0

    const/16 v19, -0x1

    check-cast v4, Ljava/lang/String;

    check-cast v15, Ljh/j;

    check-cast v14, Li5/h;

    if-nez v4, :cond_33b

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->h:Lah/d5;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v15}, Lah/d5;->w(Ljh/j;)Ljava/lang/String;

    move-result-object v0

    goto :goto_33c

    :cond_33b
    move-object v0, v4

    :goto_33c
    if-nez v4, :cond_341

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_36d

    :cond_341
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    new-instance v4, Log/j$d;

    invoke-direct {v4, v14, v15, v0}, Log/j$d;-><init>(Li5/h;Ljh/j;Ljava/lang/String;)V

    cmp-long v0, v2, v17

    if-gtz v0, :cond_360

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_36b

    :cond_360
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v4, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_36b
    sget-object v0, Lcc/r;->a:Lcc/r;

    :goto_36d
    return-object v0

    :pswitch_36e
    check-cast v4, Lkg/k;

    check-cast v15, Lkg/z0;

    check-cast v14, Lkg/z0;

    const/16 v0, 0x8

    const/4 v5, 0x0

    invoke-static {v4, v15, v14, v5, v0}, Lkg/v0;->f(Lkg/k;Lkg/z0;Lkg/z0;Lsh/h;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_37d
    check-cast v15, Landroid/util/JsonReader;

    check-cast v4, Ljava/lang/String;

    check-cast v14, Ljh/a0;

    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v14, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {v15, v4, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_394
    const/16 v19, -0x1

    check-cast v4, Log/a0$a;

    check-cast v15, Ljava/util/List;

    check-cast v14, Lgh/l;

    iget v0, v4, Log/a0$a;->a:I

    sget-object v2, Lcg/k;->a:Landroid/content/Context;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "fs/knch/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcg/k;->c(Ljava/lang/String;)[B

    move-result-object v0

    if-nez v0, :cond_3bc

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    :goto_3b9
    move-object v2, v0

    goto/16 :goto_463

    :cond_3bc
    :try_start_3bc
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    new-instance v8, Ljava/io/ByteArrayInputStream;

    invoke-direct {v8, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V
    :try_end_3c6
    .catch Ljava/lang/Exception; {:try_start_3bc .. :try_end_3c6} :catch_442

    :try_start_3c6
    invoke-static {v8}, Loe/g;->b(Ljava/io/InputStream;)Loe/m;

    move-result-object v10
    :try_end_3ca
    .catchall {:try_start_3c6 .. :try_end_3ca} :catchall_451

    :try_start_3ca
    invoke-virtual {v10}, Loe/m;->v()B

    invoke-virtual {v10}, Loe/m;->d()Loe/b;

    move-result-object v0

    sget-object v12, Loe/b;->f:Loe/b;

    if-ne v0, v12, :cond_3da

    invoke-virtual {v10}, Loe/m;->D()V

    const/4 v12, 0x0

    goto :goto_434

    :cond_3da
    invoke-virtual {v10}, Loe/m;->A()I

    move-result v0

    new-instance v12, Ljava/util/LinkedHashMap;

    invoke-direct {v12, v0}, Ljava/util/LinkedHashMap;-><init>(I)V

    const/4 v13, 0x0

    :goto_3e4
    if-ge v13, v0, :cond_434

    invoke-virtual {v10}, Loe/m;->d()Loe/b;

    move-result-object v17

    if-nez v17, :cond_3ef

    const/4 v9, -0x1

    :goto_3ed
    const/4 v5, 0x1

    goto :goto_3fa

    :cond_3ef
    sget-object v18, Lag/m$a;->a:[I

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Enum;->ordinal()I

    move-result v17

    aget v17, v18, v17

    move/from16 v9, v17

    goto :goto_3ed

    :goto_3fa
    if-eq v9, v5, :cond_41b

    move v5, v9

    if-eq v5, v11, :cond_409

    if-eq v5, v6, :cond_409

    const/4 v6, 0x4

    if-eq v5, v6, :cond_409

    invoke-virtual {v10}, Loe/m;->G()Ljava/lang/String;

    move-result-object v5

    goto :goto_41f

    :cond_409
    invoke-virtual {v10}, Loe/m;->s()I

    move-result v5

    new-array v5, v5, [B

    invoke-virtual {v10, v5}, Loe/m;->p([B)V

    new-instance v6, Ljava/lang/String;

    sget-object v9, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-direct {v6, v5, v9}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    move-object v5, v6

    goto :goto_41f

    :cond_41b
    invoke-virtual {v10}, Loe/m;->D()V

    const/4 v5, 0x0

    :goto_41f
    if-nez v5, :cond_423

    const-string v5, ""

    :cond_423
    invoke-virtual {v10}, Loe/m;->x()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v12, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v13, v13, 0x1

    const/16 v5, 0x3e8

    const/4 v6, 0x3

    goto :goto_3e4

    :cond_434
    :goto_434
    if-eqz v12, :cond_43b

    invoke-virtual {v2, v12}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_43b
    .catchall {:try_start_3ca .. :try_end_43b} :catchall_447

    :cond_43b
    :try_start_43b
    invoke-virtual {v10}, Loe/m;->close()V
    :try_end_43e
    .catchall {:try_start_43b .. :try_end_43e} :catchall_451

    :try_start_43e
    invoke-virtual {v8}, Ljava/io/ByteArrayInputStream;->close()V
    :try_end_441
    .catch Ljava/lang/Exception; {:try_start_43e .. :try_end_441} :catch_442

    goto :goto_463

    :catch_442
    move-exception v0

    const/4 v5, 0x0

    goto :goto_459

    :goto_445
    move-object v2, v0

    goto :goto_449

    :catchall_447
    move-exception v0

    goto :goto_445

    :goto_449
    :try_start_449
    throw v2
    :try_end_44a
    .catchall {:try_start_449 .. :try_end_44a} :catchall_44a

    :catchall_44a
    move-exception v0

    :try_start_44b
    invoke-static {v10, v2}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_44f
    .catchall {:try_start_44b .. :try_end_44f} :catchall_451

    :goto_44f
    move-object v2, v0

    goto :goto_453

    :catchall_451
    move-exception v0

    goto :goto_44f

    :goto_453
    :try_start_453
    throw v2
    :try_end_454
    .catchall {:try_start_453 .. :try_end_454} :catchall_454

    :catchall_454
    move-exception v0

    :try_start_455
    invoke-static {v8, v2}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_459
    .catch Ljava/lang/Exception; {:try_start_455 .. :try_end_459} :catch_442

    :goto_459
    invoke-static {v0, v5}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    goto/16 :goto_3b9

    :goto_463
    invoke-virtual {v2}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_492

    invoke-interface {v15}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_46d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_527

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lng/e;

    iget-object v5, v5, Lng/e;->c:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_482

    goto :goto_48a

    :cond_482
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    :goto_48a
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v2, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_46d

    :cond_492
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v8, Lag/g0;->a:J

    add-long/2addr v5, v8

    const/16 v8, 0x3e8

    int-to-long v8, v8

    div-long/2addr v5, v8

    long-to-int v6, v5

    iget-wide v8, v14, Lgh/l;->d:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    sget-wide v12, Lag/g0;->a:J

    add-long/2addr v10, v12

    const/4 v0, 0x7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v12

    sub-long/2addr v10, v12

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    const-wide/16 v20, 0x3e8

    div-long v8, v8, v20

    long-to-int v5, v8

    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->k()Z

    move-result v8

    invoke-interface {v15}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_4c9
    :goto_4c9
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_527

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lng/e;

    :try_start_4d6
    iget-object v0, v11, Lng/e;->c:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_4df

    goto :goto_4e7

    :cond_4df
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    :goto_4e7
    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-nez v9, :cond_4f7

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v2, v0, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4f7

    :catch_4f5
    move-exception v0

    goto :goto_50d

    :cond_4f7
    :goto_4f7
    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {v11}, Lng/e;->r()Z

    move-result v9

    if-eqz v9, :cond_505

    if-eqz v8, :cond_4c9

    :cond_505
    if-le v0, v5, :cond_4c9

    const/4 v9, 0x1

    iput-boolean v9, v11, Lng/e;->n:Z
    :try_end_50a
    .catch Ljava/lang/Exception; {:try_start_4d6 .. :try_end_50a} :catch_4f5

    const/16 v16, 0x1

    goto :goto_4c9

    :goto_50d
    sget-object v12, Lag/g0;->c:Lcc/n;

    iget-object v12, v4, Log/a0$a;->c:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v0, v11}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_4c9

    :cond_527
    iget v0, v4, Log/a0$a;->a:I

    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4, v2}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    :try_start_52e
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    sget-object v5, Loe/g;->b:Loe/g$b;

    new-instance v6, Lorg/msgpack/core/buffer/OutputStreamBufferOutput;

    iget v7, v5, Loe/g$b;->c:I

    invoke-direct {v6, v2, v7}, Lorg/msgpack/core/buffer/OutputStreamBufferOutput;-><init>(Ljava/io/OutputStream;I)V

    new-instance v7, Loe/i;

    invoke-direct {v7, v6, v5}, Loe/i;-><init>(Lorg/msgpack/core/buffer/MessageBufferOutput;Loe/g$b;)V
    :try_end_541
    .catch Ljava/lang/Exception; {:try_start_52e .. :try_end_541} :catch_59f

    const/4 v9, 0x1

    :try_start_542
    invoke-virtual {v7, v9}, Loe/i;->k(B)V

    invoke-virtual {v4}, Ljava/util/HashMap;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_54f

    invoke-virtual {v7}, Loe/i;->q()V

    goto :goto_583

    :cond_54f
    invoke-virtual {v4}, Ljava/util/HashMap;->size()I

    move-result v5

    invoke-virtual {v7, v5}, Loe/i;->p(I)V

    invoke-virtual {v4}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_55e
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_583

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v7, v6}, Loe/i;->u(Ljava/lang/String;)V

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v7, v5}, Loe/i;->m(I)V

    sget-object v5, Lcc/r;->a:Lcc/r;

    goto :goto_55e

    :cond_583
    :goto_583
    sget-object v4, Lcc/r;->a:Lcc/r;
    :try_end_585
    .catchall {:try_start_542 .. :try_end_585} :catchall_5a4

    :try_start_585
    invoke-virtual {v7}, Loe/i;->close()V

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2
    :try_end_58c
    .catch Ljava/lang/Exception; {:try_start_585 .. :try_end_58c} :catch_59f

    sget-object v4, Lcg/k;->a:Landroid/content/Context;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v5, 0x0

    invoke-static {v0, v2, v5}, Lcg/k;->j(Ljava/lang/String;[BLjava/lang/Long;)V

    goto :goto_5af

    :catch_59f
    move-exception v0

    const/4 v5, 0x0

    goto :goto_5ac

    :goto_5a2
    move-object v2, v0

    goto :goto_5a6

    :catchall_5a4
    move-exception v0

    goto :goto_5a2

    :goto_5a6
    :try_start_5a6
    throw v2
    :try_end_5a7
    .catchall {:try_start_5a6 .. :try_end_5a7} :catchall_5a7

    :catchall_5a7
    move-exception v0

    :try_start_5a8
    invoke-static {v7, v2}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_5ac
    .catch Ljava/lang/Exception; {:try_start_5a8 .. :try_end_5ac} :catch_59f

    :goto_5ac
    invoke-static {v0, v5}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_5af
    if-eqz v16, :cond_5bc

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    const/4 v9, 0x1

    invoke-virtual {v0, v9}, Lah/i0;->v(Z)V

    :cond_5bc
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_5bf
    check-cast v4, Ljava/lang/String;

    check-cast v15, [B

    check-cast v14, Ljava/lang/Long;

    invoke-static {}, Lcg/k;->a()Leg/d;

    move-result-object v0

    if-eqz v0, :cond_5ce

    invoke-virtual {v0, v4, v15, v14}, Leg/d;->j(Ljava/lang/String;[BLjava/lang/Long;)V

    :cond_5ce
    invoke-static {v4, v15}, Lcg/k;->m(Ljava/lang/String;[B)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_5d4
    .packed-switch 0x0
        :pswitch_5bf
        :pswitch_394
        :pswitch_37d
        :pswitch_36e
        :pswitch_320
        :pswitch_313
        :pswitch_2f8
    .end packed-switch
.end method
