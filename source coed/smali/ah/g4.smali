###### Class ah.g4 (ah.g4)
.class public final synthetic Lah/g4;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lah/g4;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 29

    move-object/from16 v0, p0

    iget v1, v0, Lah/g4;->a:I

    const/16 v2, 0xe

    const/4 v5, 0x7

    const/4 v6, 0x4

    sget-object v7, Lxa/k;->a:[Ljava/lang/String;

    const/4 v8, 0x0

    const/4 v9, 0x1

    packed-switch v1, :pswitch_data_3ac

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/String;

    const/16 v2, 0x2c

    invoke-static {v2, v1, v1}, Lxc/n;->e0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, ""

    invoke-static {v2, v1, v4}, Lxc/n;->j0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_2e

    sget-object v1, Lvh/y0;->a:Lvh/y0;

    invoke-virtual {v1, v3}, Lvh/y0;->f(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_2e

    goto :goto_2f

    :cond_2e
    move-object v3, v1

    :goto_2f
    return-object v3

    :pswitch_30
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v2, Lkg/g1;

    invoke-direct {v2, v1, v8}, Lkg/g1;-><init>(Lkg/k;I)V

    sget-object v3, Lah/x3;->a:Lcc/n;

    invoke-static {v9}, Lah/x3;->c(I)Z

    move-result v3

    if-eqz v3, :cond_4c

    iget-object v1, v1, Lkg/k;->a:Landroid/app/Activity;

    new-instance v3, Lah/i4;

    invoke-direct {v3, v2, v6}, Lah/i4;-><init>(Ljava/lang/Object;I)V

    invoke-static {v9, v1, v3}, Lah/x3;->e(ILandroid/app/Activity;Lpc/a;)V

    goto :goto_4f

    :cond_4c
    invoke-virtual {v2}, Lkg/g1;->invoke()Ljava/lang/Object;

    :goto_4f
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_52
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130493

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_64
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const/16 v1, 0x39f

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_6f
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    invoke-direct {v1, v6}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_79
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const/16 v1, 0x953

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_84
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lkg/g3;->k4:Lkg/g3;

    invoke-virtual {v1, v9}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_95

    goto :goto_a0

    :cond_95
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const-string v1, ": http://host:port, socks5://user:pass@host:port"

    const v2, 0x7f13019c

    invoke-static {v2, v1}, Lcom/applovin/impl/mediation/ads/d;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_a0
    return-object v1

    :pswitch_a1
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const/16 v1, 0x1f4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lah/e2;->a:Lah/e2;

    new-instance v3, Lah/s;

    invoke-direct {v3, v8}, Lah/s;-><init>(I)V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v3}, Lah/e2;->e(Ljava/lang/Number;Lpc/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_bb
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-boolean v2, Lvh/m1;->a:Z

    iget-object v2, v1, Lkg/k;->a:Landroid/app/Activity;

    iget-object v1, v1, Lkg/k;->j:Lpc/a;

    new-instance v3, Lsh/x;

    invoke-direct {v3, v2}, Lsh/x;-><init>(Landroid/app/Activity;)V

    new-instance v4, Llh/u;

    invoke-direct {v4, v2, v3, v1, v5}, Llh/u;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v4}, Lag/g0;->d(Lpc/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_d5
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130517

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_e7
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-string v1, "OpenSubtitles"

    return-object v1

    :pswitch_ee
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-wide v1, 0x8a2c00000000L

    invoke-static {v1, v2, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v1, 0x8a2f00000000L

    invoke-static {v1, v2, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_104
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-wide v2, 0x87d500000000L

    invoke-static {v2, v3, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v2, Lkg/g3;->y0:Lkg/g3;

    invoke-virtual {v2, v9}, Lkg/g3;->t(Z)J

    move-result-wide v3

    long-to-int v4, v3

    if-gez v4, :cond_11b

    const/4 v3, 0x1

    goto :goto_11c

    :cond_11b
    const/4 v3, 0x0

    :goto_11c
    iput-boolean v3, v1, Lkg/k;->d:Z

    invoke-virtual {v2, v9}, Lkg/g3;->t(Z)J

    move-result-wide v2

    long-to-int v3, v2

    if-lez v3, :cond_126

    const/4 v8, 0x1

    :cond_126
    iput-boolean v8, v1, Lkg/k;->e:Z

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_12b
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-wide v2, 0x884700000000L

    invoke-static {v2, v3, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-boolean v1, v1, Lkg/k;->i:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_13e
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    iget-boolean v1, v1, Lkg/k;->h:Z

    xor-int/2addr v1, v9

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_14a
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v7, 0xa

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/16 v11, 0x14

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/16 v12, 0x1e

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/16 v13, 0x28

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const/16 v14, 0x32

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const/16 v15, 0x3c

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    const/16 v16, 0x46

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    const/16 v17, 0x50

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    const/16 v18, 0x5a

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    const/16 v19, 0x64

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    const/16 v20, 0x6e

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    const/16 v21, 0x78

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    const/16 v22, 0x82

    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    const/16 v23, 0x8c

    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    const/16 v24, 0x96

    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    const/16 v25, 0x3

    const/16 v3, 0x10

    const/16 v26, 0x2

    new-array v4, v3, [Ljava/lang/Integer;

    aput-object v1, v4, v8

    aput-object v10, v4, v9

    aput-object v11, v4, v26

    aput-object v12, v4, v25

    aput-object v13, v4, v6

    const/4 v1, 0x5

    aput-object v14, v4, v1

    const/4 v1, 0x6

    aput-object v15, v4, v1

    aput-object v16, v4, v5

    const/16 v1, 0x8

    aput-object v17, v4, v1

    const/16 v1, 0x9

    aput-object v18, v4, v1

    aput-object v19, v4, v7

    const/16 v1, 0xb

    aput-object v20, v4, v1

    const/16 v1, 0xc

    aput-object v21, v4, v1

    const/16 v1, 0xd

    aput-object v22, v4, v1

    aput-object v23, v4, v2

    const/16 v1, 0xf

    aput-object v24, v4, v1

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-static {v2}, Ldc/a0;->c(I)I

    move-result v2

    if-ge v2, v3, :cond_1f3

    goto :goto_1f4

    :cond_1f3
    move v3, v2

    :goto_1f4
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2, v3}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1fd
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_226

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "%"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1fd

    :cond_226
    return-object v2

    :pswitch_227
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-string v1, "Service code"

    return-object v1

    :pswitch_22e
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1300d0

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_240
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    iget-boolean v2, v1, Lkg/k;->h:Z

    if-nez v2, :cond_255

    iget-boolean v1, v1, Lkg/k;->g:Z

    if-nez v1, :cond_255

    sget-object v1, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->h()Z

    move-result v1

    if-eqz v1, :cond_255

    const/4 v8, 0x1

    :cond_255
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_25a
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1300bc

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_26c
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-wide v1, 0xb76900000000L

    invoke-static {v1, v2, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v1, 0xd8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_27f
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1300c2

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_291
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13016b

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_2a3
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v2, Lnh/e;->a:Ljava/util/List;

    iget-object v1, v1, Lkg/k;->a:Landroid/app/Activity;

    invoke-static {v1}, Lnh/e;->a(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_2b1
    const/16 v25, 0x3

    const/16 v26, 0x2

    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v2, Lnh/e;->a:Ljava/util/List;

    iget-object v1, v1, Lkg/k;->a:Landroid/app/Activity;

    invoke-static {v1}, Lnh/e;->b(Landroid/app/Activity;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const-string v2, "no"

    if-ne v1, v9, :cond_2db

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v3, 0x7f1303a7

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    goto :goto_334

    :cond_2db
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v3, 0x7f13039e

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcc/j;

    invoke-direct {v3, v2, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v1, "   25=25,50,\u2026"

    const v2, 0x7f130535

    invoke-static {v2, v1}, Lcom/applovin/impl/mediation/ads/d;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v4, Lcc/j;

    const-string v5, "2x"

    invoke-direct {v4, v5, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f130028

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v5, ", "

    invoke-static {v1, v5, v2}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcc/j;

    const-string v5, "res"

    invoke-direct {v2, v5, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, Lcc/j;

    const-string v5, "1x"

    const-string v7, "1\u00d7   25=25"

    invoke-direct {v1, v5, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v5, v6, [Lcc/j;

    aput-object v3, v5, v8

    aput-object v4, v5, v9

    aput-object v2, v5, v26

    aput-object v1, v5, v25

    invoke-static {v5}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v1

    :goto_334
    return-object v1

    :pswitch_335
    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/String;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const-wide v2, 0x193500000000L

    invoke-static {v2, v3, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v2, v1, v2}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_34a
    move-object/from16 v1, p1

    check-cast v1, Lfh/c$a;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1302cc

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_35c
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    const/16 v2, 0x69

    invoke-direct {v1, v2}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_368
    move-object/from16 v1, p1

    check-cast v1, Lah/q5$a;

    iget-boolean v1, v1, Lah/q5$a;->b:Z

    xor-int/2addr v1, v9

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_374
    move-object/from16 v1, p1

    check-cast v1, Ljh/j;

    iget-object v3, v1, Ljh/j;->c:Lfg/c;

    iget v3, v3, Lfg/c;->r:I

    if-lez v3, :cond_394

    sget-object v4, Lag/g0;->c:Lcc/n;

    int-to-long v3, v3

    const-wide/16 v5, 0x3e8

    mul-long v3, v3, v5

    invoke-static {v2, v3, v4}, Landroidx/appcompat/app/q;->b(IJ)J

    move-result-wide v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v4, v6

    cmp-long v6, v2, v4

    if-gez v6, :cond_3a5

    :cond_394
    iget-object v1, v1, Ljh/j;->b:Lng/j;

    sget-object v2, Lng/j;->g:Lng/j;

    if-ne v1, v2, :cond_39b

    goto :goto_3a6

    :cond_39b
    sget-object v2, Lng/j;->d:Lng/j;

    if-ne v1, v2, :cond_3a0

    goto :goto_3a6

    :cond_3a0
    iget-boolean v1, v1, Lng/j;->a:Z

    if-eqz v1, :cond_3a5

    goto :goto_3a6

    :cond_3a5
    const/4 v8, 0x1

    :goto_3a6
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    nop

    :pswitch_data_3ac
    .packed-switch 0x0
        :pswitch_374
        :pswitch_368
        :pswitch_35c
        :pswitch_34a
        :pswitch_335
        :pswitch_2b1
        :pswitch_2a3
        :pswitch_291
        :pswitch_27f
        :pswitch_26c
        :pswitch_25a
        :pswitch_240
        :pswitch_22e
        :pswitch_227
        :pswitch_14a
        :pswitch_13e
        :pswitch_12b
        :pswitch_104
        :pswitch_ee
        :pswitch_e7
        :pswitch_d5
        :pswitch_bb
        :pswitch_a1
        :pswitch_84
        :pswitch_79
        :pswitch_6f
        :pswitch_64
        :pswitch_52
        :pswitch_30
    .end packed-switch
.end method
