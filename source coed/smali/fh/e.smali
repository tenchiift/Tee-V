###### Class fh.e (fh.e)
.class public final synthetic Lfh/e;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lfh/e;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 29

    move-object/from16 v0, p0

    iget v1, v0, Lfh/e;->a:I

    const/4 v2, 0x1

    const/16 v3, 0x18

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    packed-switch v1, :pswitch_data_1ea

    const-wide v1, 0xf7a00000000L

    invoke-static {v1, v2, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_16
    const-wide v1, 0x100900000000L

    invoke-static {v1, v2, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_20
    const-wide v1, 0x298b00000000L

    invoke-static {v1, v2, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_2a
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130534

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

    :pswitch_4b
    sget-object v1, Log/v;->p:Log/v$a;

    invoke-virtual {v1}, Log/v$a;->c()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v2, Lqh/a$d;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    invoke-static {v1, v2}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    return-object v1

    :pswitch_67
    new-instance v1, Ljava/net/CookieManager;

    const/4 v2, 0x0

    sget-object v3, Ljava/net/CookiePolicy;->ACCEPT_ALL:Ljava/net/CookiePolicy;

    invoke-direct {v1, v2, v3}, Ljava/net/CookieManager;-><init>(Ljava/net/CookieStore;Ljava/net/CookiePolicy;)V

    return-object v1

    :pswitch_70
    new-instance v1, Log/v;

    const-wide v5, 0x5e6600000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x5e7200000000L

    invoke-static {v6, v7, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v8, Lkg/c2;

    invoke-direct {v8, v3}, Lkg/c2;-><init>(I)V

    const/4 v15, 0x0

    const v16, 0x1ffcc

    const/4 v7, 0x0

    const/16 v9, 0x10

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object v4, v1

    invoke-direct/range {v4 .. v16}, Log/v;-><init>(Ljava/lang/String;Ljava/lang/String;ILpc/l;I[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lag/d;Lpc/a;I)V

    invoke-static {v4}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    return-object v1

    :pswitch_9e
    new-instance v1, Lkg/z0;

    new-instance v5, Lkg/c2;

    const/16 v4, 0x17

    invoke-direct {v5, v4}, Lkg/c2;-><init>(I)V

    new-instance v8, Lkg/i2;

    const/16 v4, 0x19

    invoke-direct {v8, v4}, Lkg/i2;-><init>(I)V

    sget-object v12, Log/h;->l:Lcg/z;

    new-instance v13, Lkg/z1;

    invoke-direct {v13, v3}, Lkg/z1;-><init>(I)V

    new-instance v3, Lkg/e2;

    invoke-direct {v3, v4}, Lkg/e2;-><init>(I)V

    const/16 v25, 0x0

    const v26, 0x7feced

    const/16 v6, 0x19

    const/4 v4, 0x0

    const/16 v7, 0x19

    const/4 v6, 0x0

    const/16 v9, 0x19

    const/4 v7, 0x0

    const/16 v10, 0x19

    const/4 v9, 0x0

    const/16 v11, 0x19

    const/4 v10, 0x0

    const/16 v14, 0x19

    const/4 v11, 0x0

    const/16 v15, 0x19

    const/4 v14, 0x0

    const/16 v16, 0x19

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v16, v3

    move-object v3, v1

    const/16 v1, 0x19

    invoke-direct/range {v3 .. v26}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    new-instance v4, Lkg/z0;

    new-instance v6, Lkg/a2;

    invoke-direct {v6, v1}, Lkg/a2;-><init>(I)V

    new-instance v9, Lkg/o1;

    const/16 v1, 0x1c

    invoke-direct {v9, v1}, Lkg/o1;-><init>(I)V

    new-instance v5, Lkg/q1;

    const/16 v7, 0x1d

    invoke-direct {v5, v7}, Lkg/q1;-><init>(I)V

    new-instance v7, Lkg/r1;

    invoke-direct {v7, v1}, Lkg/r1;-><init>(I)V

    const/16 v26, 0x0

    const v27, 0x7f6fed

    move-object/from16 v17, v5

    const/4 v5, 0x0

    move-object/from16 v20, v7

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v16, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    invoke-direct/range {v4 .. v27}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    const/4 v1, 0x2

    new-array v1, v1, [Lkg/z0;

    aput-object v3, v1, v5

    aput-object v4, v1, v2

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    return-object v1

    :pswitch_12c
    const-wide v1, 0x691900000000L

    invoke-static {v1, v2, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_136
    sget-object v1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v1

    if-eqz v1, :cond_148

    const-wide v1, 0x906800000000L

    invoke-static {v1, v2, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_151

    :cond_148
    const-wide v1, 0x906e00000000L

    invoke-static {v1, v2, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_151
    return-object v1

    :pswitch_152
    sget-object v1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v1

    if-eqz v1, :cond_164

    const-wide v1, 0x8ff700000000L

    invoke-static {v1, v2, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_16d

    :cond_164
    const-wide v1, 0x8ffd00000000L

    invoke-static {v1, v2, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_16d
    return-object v1

    :pswitch_16e
    const-wide v1, 0x8b3300000000L

    invoke-static {v1, v2, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_178
    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    invoke-static {}, Led/j;->b()Ljava/util/LinkedHashMap;

    move-result-object v2

    invoke-static {v1, v2}, Lkg/g3$a;->b(Lkg/g3$a;Ljava/util/Map;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_184
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v1

    :pswitch_187
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130339

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_195
    sget-object v1, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    sget-object v1, Lkg/g3;->W0:Lkg/g3;

    invoke-virtual {v1, v2}, Lkg/g3;->l(Z)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_1a2
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v2, Lfh/g$c;->s:Ljc/a;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1ad
    :goto_1ad
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1e8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lfh/g$c;

    iget-object v4, v3, Lfh/g$c;->a:Ljava/lang/String;

    if-eqz v4, :cond_1d0

    invoke-virtual {v1, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_1cb

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1cb
    check-cast v5, Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1d0
    iget-object v4, v3, Lfh/g$c;->b:Ljava/lang/String;

    if-eqz v4, :cond_1ad

    invoke-virtual {v1, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_1e2

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1e2
    check-cast v5, Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1ad

    :cond_1e8
    return-object v1

    nop

    :pswitch_data_1ea
    .packed-switch 0x0
        :pswitch_1a2
        :pswitch_195
        :pswitch_187
        :pswitch_184
        :pswitch_178
        :pswitch_16e
        :pswitch_152
        :pswitch_136
        :pswitch_12c
        :pswitch_9e
        :pswitch_70
        :pswitch_67
        :pswitch_4b
        :pswitch_2a
        :pswitch_20
        :pswitch_16
    .end packed-switch
.end method
