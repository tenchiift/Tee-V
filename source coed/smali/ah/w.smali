###### Class ah.w (ah.w)
.class public final synthetic Lah/w;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lah/w;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 24

    move-object/from16 v0, p0

    iget v1, v0, Lah/w;->a:I

    sget-object v2, Ldc/v;->a:Ldc/v;

    const/4 v3, 0x0

    const/4 v4, 0x7

    const/4 v7, 0x5

    const/4 v8, 0x2

    const/4 v9, 0x3

    const/4 v10, 0x1

    const/4 v11, 0x4

    sget-object v12, Lxa/k;->a:[Ljava/lang/String;

    packed-switch v1, :pswitch_data_30a

    const-wide v1, 0xf8500000000L

    invoke-static {v1, v2, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_1c
    const-wide v1, 0x101200000000L

    invoke-static {v1, v2, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_26
    const-wide v1, 0x52500000000L

    invoke-static {v1, v2, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_30
    const-wide v1, 0x28a100000000L

    invoke-static {v1, v2, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_3a
    sget-boolean v1, Lvh/m1;->a:Z

    invoke-static {v11}, Lvh/m1;->m(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_45
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1303f3

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f1303ad

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, " ("

    const-string v4, ")"

    invoke-static {v1, v3, v2, v4}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_66
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130335

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_74
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    sget-object v2, Lorg/videolan/libvlc/util/Extensions;->VIDEO:Ljava/util/HashSet;

    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_88
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const/16 v5, 0x2e

    invoke-static {v5, v4, v4}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_88

    :cond_9e
    invoke-virtual {v1, v3}, Ljava/util/AbstractCollection;->addAll(Ljava/util/Collection;)Z

    return-object v1

    :pswitch_a2
    sget-boolean v1, Lvh/m1;->a:Z

    const/16 v1, 0xc8

    invoke-static {v1}, Lvh/m1;->m(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_af
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_b2
    const-wide v1, 0x5ad600000000L

    invoke-static {v1, v2, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_bc
    invoke-static {}, Lng/j;->values()[Lng/j;

    move-result-object v1

    return-object v1

    :pswitch_c1
    const/16 v1, 0x42c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_c8
    sget-object v1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v1

    if-eqz v1, :cond_da

    const-wide v1, 0x907300000000L

    invoke-static {v1, v2, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_f3

    :cond_da
    invoke-static {}, Lvh/p;->j()Z

    move-result v1

    if-eqz v1, :cond_ea

    const-wide v1, 0x907a00000000L

    invoke-static {v1, v2, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_f3

    :cond_ea
    const-wide v1, 0x907f00000000L

    invoke-static {v1, v2, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_f3
    return-object v1

    :pswitch_f4
    const-wide v1, 0x90d500000000L

    invoke-static {v1, v2, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcc/j;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const v13, 0x7f13010c

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-direct {v2, v3, v13}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v3, Lcc/j;

    invoke-direct {v3, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v1, 0x90d800000000L

    invoke-static {v1, v2, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcc/j;

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const v14, 0x7f13010d

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-direct {v2, v13, v14}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v13, Lcc/j;

    invoke-direct {v13, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v1, 0x90db00000000L

    invoke-static {v1, v2, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcc/j;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const v15, 0x7f13010a

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-direct {v2, v14, v15}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v14, Lcc/j;

    invoke-direct {v14, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v1, 0x90de00000000L

    invoke-static {v1, v2, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcc/j;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    const v16, 0x7f13010b

    const/16 v17, 0x0

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-direct {v2, v15, v5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v5, Lcc/j;

    invoke-direct {v5, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v1, 0x90e100000000L

    invoke-static {v1, v2, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcc/j;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    const v16, 0x7f130427

    const/16 v18, 0x6

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-direct {v2, v15, v6}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v6, Lcc/j;

    invoke-direct {v6, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v1, 0x90e400000000L

    invoke-static {v1, v2, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcc/j;

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    const v16, 0x7f130423

    const/16 v19, 0x5

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-direct {v2, v15, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v7, Lcc/j;

    invoke-direct {v7, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v1, 0x90e700000000L

    invoke-static {v1, v2, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcc/j;

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const v15, 0x7f130180

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-direct {v2, v12, v15}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v12, Lcc/j;

    invoke-direct {v12, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v1, v4, [Lcc/j;

    aput-object v3, v1, v17

    aput-object v13, v1, v10

    aput-object v14, v1, v8

    aput-object v5, v1, v9

    aput-object v6, v1, v11

    aput-object v7, v1, v19

    aput-object v12, v1, v18

    invoke-static {v1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_1e1
    const-wide v1, 0x8b3500000000L

    invoke-static {v1, v2, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_1eb
    const-wide v1, 0x8a4600000000L

    invoke-static {v1, v2, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_1f5
    const/16 v17, 0x0

    const/16 v18, 0x6

    const/16 v19, 0x5

    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    invoke-static {}, Led/j;->b()Ljava/util/LinkedHashMap;

    move-result-object v2

    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3, v2}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    sget-object v2, Lkg/g3;->k2:Lkg/g3;

    sget-object v5, Lkg/e3;->i:Lkg/e3;

    iget-object v5, v5, Lkg/e3;->a:Ljava/lang/String;

    new-instance v6, Lcc/j;

    invoke-direct {v6, v2, v5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v2, Lkg/g3;->e2:Lkg/g3;

    sget-object v5, Lkg/e3;->S:Lkg/e3;

    iget-object v5, v5, Lkg/e3;->a:Ljava/lang/String;

    new-instance v7, Lcc/j;

    invoke-direct {v7, v2, v5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v2, Lkg/g3;->t2:Lkg/g3;

    sget-object v5, Lkg/e3;->P:Lkg/e3;

    iget-object v5, v5, Lkg/e3;->a:Ljava/lang/String;

    new-instance v12, Lcc/j;

    invoke-direct {v12, v2, v5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v2, Lkg/g3;->B2:Lkg/g3;

    sget-object v5, Lkg/e3;->O:Lkg/e3;

    iget-object v5, v5, Lkg/e3;->a:Ljava/lang/String;

    new-instance v13, Lcc/j;

    invoke-direct {v13, v2, v5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v2, Lkg/g3;->c2:Lkg/g3;

    sget-object v5, Lkg/e3;->N:Lkg/e3;

    iget-object v5, v5, Lkg/e3;->a:Ljava/lang/String;

    new-instance v14, Lcc/j;

    invoke-direct {v14, v2, v5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v2, Lkg/g3;->l2:Lkg/g3;

    sget-object v5, Lkg/e3;->M:Lkg/e3;

    iget-object v5, v5, Lkg/e3;->a:Ljava/lang/String;

    new-instance v15, Lcc/j;

    invoke-direct {v15, v2, v5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v2, Lkg/g3;->g2:Lkg/g3;

    sget-object v5, Lkg/e3;->d0:Lkg/e3;

    iget-object v5, v5, Lkg/e3;->a:Ljava/lang/String;

    const/16 v16, 0x7

    new-instance v4, Lcc/j;

    invoke-direct {v4, v2, v5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v2, Lkg/g3;->v2:Lkg/g3;

    sget-object v5, Lkg/e3;->v:Lkg/e3;

    iget-object v5, v5, Lkg/e3;->a:Ljava/lang/String;

    const/16 v20, 0x2

    new-instance v8, Lcc/j;

    invoke-direct {v8, v2, v5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v2, Lkg/g3;->C2:Lkg/g3;

    sget-object v5, Lkg/e3;->j:Lkg/e3;

    iget-object v5, v5, Lkg/e3;->a:Ljava/lang/String;

    const/16 v21, 0x3

    new-instance v9, Lcc/j;

    invoke-direct {v9, v2, v5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v2, Lkg/g3;->d2:Lkg/g3;

    sget-object v5, Lkg/e3;->k:Lkg/e3;

    iget-object v5, v5, Lkg/e3;->a:Ljava/lang/String;

    const/16 v22, 0x4

    new-instance v11, Lcc/j;

    invoke-direct {v11, v2, v5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0xa

    new-array v2, v2, [Lcc/j;

    aput-object v6, v2, v17

    aput-object v7, v2, v10

    aput-object v12, v2, v20

    aput-object v13, v2, v21

    aput-object v14, v2, v22

    aput-object v15, v2, v19

    aput-object v4, v2, v18

    aput-object v8, v2, v16

    const/16 v4, 0x8

    aput-object v9, v2, v4

    const/16 v4, 0x9

    aput-object v11, v2, v4

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2a2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2b6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcc/j;

    iget-object v5, v4, Lcc/j;->a:Ljava/lang/Object;

    iget-object v4, v4, Lcc/j;->b:Ljava/lang/Object;

    invoke-interface {v3, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2a2

    :cond_2b6
    invoke-static {v1, v3}, Lkg/g3$a;->b(Lkg/g3$a;Ljava/util/Map;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_2bc
    sget-object v1, Lkg/g3;->l4:Lkg/g3;

    invoke-virtual {v1, v10}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_2c7
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130412

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_2d5
    const/16 v1, 0x2d9

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_2dc
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    new-instance v1, Lch/o;

    invoke-direct {v1}, Lch/o;-><init>()V

    const-wide v4, 0x83a100000000L

    invoke-static {v4, v5, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4, v2, v3}, Lch/o;->c(Ljava/lang/String;Ljava/util/Map;Lpc/l;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_2f2
    invoke-static {}, Lfh/a;->values()[Lfh/a;

    move-result-object v1

    return-object v1

    :pswitch_2f7
    sget-object v1, Lcg/l;->e:Lcg/l;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v3}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v1

    if-eqz v1, :cond_308

    iget-object v1, v1, Lcg/w;->c:Ljava/util/Map;

    if-nez v1, :cond_307

    goto :goto_308

    :cond_307
    move-object v2, v1

    :cond_308
    :goto_308
    return-object v2

    nop

    :pswitch_data_30a
    .packed-switch 0x0
        :pswitch_2f7
        :pswitch_2f2
        :pswitch_2dc
        :pswitch_2d5
        :pswitch_2c7
        :pswitch_2bc
        :pswitch_1f5
        :pswitch_1eb
        :pswitch_1e1
        :pswitch_f4
        :pswitch_c8
        :pswitch_c1
        :pswitch_bc
        :pswitch_b2
        :pswitch_af
        :pswitch_a2
        :pswitch_74
        :pswitch_66
        :pswitch_45
        :pswitch_3a
        :pswitch_30
        :pswitch_26
        :pswitch_1c
    .end packed-switch
.end method
