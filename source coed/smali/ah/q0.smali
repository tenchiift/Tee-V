###### Class ah.q0 (ah.q0)
.class public final synthetic Lah/q0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lah/q0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 20

    move-object/from16 v0, p0

    iget v1, v0, Lah/q0;->a:I

    const/4 v3, 0x4

    const/4 v4, 0x6

    const/4 v6, 0x0

    const/4 v7, 0x0

    sget-object v8, Lxa/k;->a:[Ljava/lang/String;

    packed-switch v1, :pswitch_data_5a0

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_10
    const-wide v1, 0xf1400000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0xf1c00000000L

    invoke-static {v2, v3, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0xf2300000000L

    invoke-static {v3, v4, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_30
    const-wide v1, 0xec700000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_3a
    invoke-static {}, Lvh/b0;->b()Ljava/util/List;

    move-result-object v1

    return-object v1

    :pswitch_3f
    sget-object v1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->b()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const-string v2, "uimode"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Landroid/app/UiModeManager;

    if-eqz v2, :cond_52

    move-object v6, v1

    check-cast v6, Landroid/app/UiModeManager;

    :cond_52
    if-eqz v6, :cond_5c

    invoke-virtual {v6}, Landroid/app/UiModeManager;->getCurrentModeType()I

    move-result v1

    if-ne v1, v3, :cond_5c

    const/4 v5, 0x1

    goto :goto_5d

    :cond_5c
    const/4 v5, 0x0

    :goto_5d
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_62
    const-wide v1, 0x293d00000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_6c
    new-instance v1, Lag/y;

    invoke-direct {v1}, Lag/y;-><init>()V

    return-object v1

    :pswitch_72
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130476

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_80
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13040b

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_8e
    invoke-static {}, Lvg/m0$d;->a()Ljava/util/List;

    move-result-object v1

    return-object v1

    :pswitch_93
    const-wide v1, 0x5b0a00000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1, v6}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v1

    const-wide v2, 0x5b1f00000000L

    invoke-static {v2, v3, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v1, v1, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v1

    return-object v1

    :pswitch_b3
    new-instance v1, Log/l$h;

    const-wide v9, 0x22bd00000000L

    invoke-static {v9, v10, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-wide v9, 0x22c500000000L

    invoke-static {v9, v10, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Log/l$d;

    invoke-direct {v10}, Log/l$c;-><init>()V

    invoke-direct {v1, v6, v9, v10}, Log/l$h;-><init>(Ljava/lang/String;Ljava/lang/String;Log/l$c;)V

    new-instance v6, Log/l$h;

    const-wide v9, 0x22df00000000L

    invoke-static {v9, v10, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-wide v10, 0x22e300000000L

    invoke-static {v10, v11, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Log/l$f;

    invoke-direct {v11}, Log/l$c;-><init>()V

    invoke-direct {v6, v9, v10, v11}, Log/l$h;-><init>(Ljava/lang/String;Ljava/lang/String;Log/l$c;)V

    new-instance v9, Log/l$h;

    const-wide v10, 0x22f400000000L

    invoke-static {v10, v11, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-wide v11, 0x22fb00000000L

    invoke-static {v11, v12, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    new-instance v12, Log/l$d;

    invoke-direct {v12}, Log/l$c;-><init>()V

    invoke-direct {v9, v10, v11, v12}, Log/l$h;-><init>(Ljava/lang/String;Ljava/lang/String;Log/l$c;)V

    new-instance v10, Log/l$h;

    const-wide v11, 0x231600000000L

    invoke-static {v11, v12, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-wide v12, 0x231b00000000L

    invoke-static {v12, v13, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    new-instance v13, Log/l$g;

    invoke-direct {v13}, Log/l$c;-><init>()V

    invoke-direct {v10, v11, v12, v13}, Log/l$h;-><init>(Ljava/lang/String;Ljava/lang/String;Log/l$c;)V

    new-instance v11, Log/l$h;

    const-wide v12, 0x233200000000L

    invoke-static {v12, v13, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-wide v13, 0x233700000000L

    invoke-static {v13, v14, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    new-instance v14, Log/l$e;

    invoke-direct {v14}, Log/l$c;-><init>()V

    invoke-direct {v11, v12, v13, v14}, Log/l$h;-><init>(Ljava/lang/String;Ljava/lang/String;Log/l$c;)V

    new-instance v12, Log/l$h;

    const-wide v13, 0x234a00000000L

    invoke-static {v13, v14, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-wide v14, 0x234f00000000L

    invoke-static {v14, v15, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    new-instance v15, Log/l$c;

    invoke-direct {v15}, Log/l$c;-><init>()V

    invoke-direct {v12, v13, v14, v15}, Log/l$h;-><init>(Ljava/lang/String;Ljava/lang/String;Log/l$c;)V

    new-instance v13, Log/l$h;

    const-wide v14, 0x236800000000L

    invoke-static {v14, v15, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const/4 v15, 0x4

    const/16 v16, 0x6

    const-wide v3, 0x237000000000L

    invoke-static {v3, v4, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Log/l$a;

    invoke-direct {v4}, Log/l$c;-><init>()V

    invoke-direct {v13, v14, v3, v4}, Log/l$h;-><init>(Ljava/lang/String;Ljava/lang/String;Log/l$c;)V

    new-instance v3, Log/l$h;

    move-object v14, v6

    const/4 v4, 0x1

    const-wide v5, 0x237100000000L

    invoke-static {v5, v6, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object v6, v3

    const/16 v17, 0x2

    const-wide v2, 0x237600000000L

    invoke-static {v2, v3, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Log/l$b;

    invoke-direct {v3}, Log/l$c;-><init>()V

    invoke-direct {v6, v5, v2, v3}, Log/l$h;-><init>(Ljava/lang/String;Ljava/lang/String;Log/l$c;)V

    const/16 v2, 0x8

    new-array v2, v2, [Log/l$h;

    aput-object v1, v2, v7

    aput-object v14, v2, v4

    aput-object v9, v2, v17

    const/4 v1, 0x3

    aput-object v10, v2, v1

    aput-object v11, v2, v15

    const/4 v1, 0x5

    aput-object v12, v2, v1

    aput-object v13, v2, v16

    const/4 v1, 0x7

    aput-object v6, v2, v1

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    return-object v1

    :pswitch_1b7
    const-wide v1, 0x609600000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_1c1
    sget-boolean v1, Lkg/v0$a;->l:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_1c8
    sget-object v1, Lstudio/scillarium/ottnavigator/c$b;->e:Lstudio/scillarium/ottnavigator/c$b;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/c$b;->a:Lpc/a;

    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    return-object v1

    :pswitch_1d1
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13012e

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x914200000000L

    invoke-static {v2, v3, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object v1

    :pswitch_1e7
    const-wide v1, 0x8aef00000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_1f1
    const-wide v1, 0x8b2800000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_1fb
    const-wide v1, 0xafc500000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f1401b6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Lcc/j;

    invoke-direct {v3, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v3

    :pswitch_211
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130335

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_21f
    new-instance v1, Lgg/a;

    const/16 v2, 0xf

    invoke-direct {v1, v2}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_227
    new-instance v1, Lfh/j;

    invoke-direct {v1}, Lfh/j;-><init>()V

    return-object v1

    :pswitch_22d
    const/4 v4, 0x1

    sget-boolean v1, Lhg/b;->c:Z

    if-nez v1, :cond_233

    goto :goto_25d

    :cond_233
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v1, v2, :cond_25d

    sget-object v1, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    const-wide v2, 0x24700000000L

    sget-object v5, Lxa/h;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    array-length v2, v1

    if-nez v2, :cond_249

    goto :goto_24b

    :cond_249
    aget-object v6, v1, v7

    :goto_24b
    const-wide v1, 0x25600000000L

    invoke-static {v1, v2, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_25b

    goto :goto_25d

    :cond_25b
    const/4 v5, 0x1

    goto :goto_25e

    :cond_25d
    :goto_25d
    const/4 v5, 0x0

    :goto_25e
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_263
    new-instance v1, Lbh/d;

    invoke-direct {v1}, Lbh/a;-><init>()V

    return-object v1

    :pswitch_269
    new-instance v1, Lhh/y;

    invoke-direct {v1}, Lhh/y;-><init>()V

    return-object v1

    :pswitch_26f
    const/4 v4, 0x1

    const/16 v16, 0x6

    const/16 v17, 0x2

    sget-object v1, Lag/g0;->c:Lcc/n;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->d:Lah/p2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/p2;->f()[I

    move-result-object v1

    sget-object v2, Lkg/g3;->R0:Lkg/g3;

    invoke-virtual {v2, v4}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lkg/g3;->T0:Lkg/g3;

    invoke-virtual {v3, v4}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2d1

    const/4 v5, 0x2

    new-array v5, v5, [C

    fill-array-data v5, :array_5d6

    const/4 v8, 0x6

    invoke-static {v3, v5, v8}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2ac
    :goto_2ac
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2d3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_2bf

    goto :goto_2c7

    :cond_2bf
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    :goto_2c7
    invoke-static {v8}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_2ac

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2ac

    :cond_2d1
    sget-object v5, Ldc/u;->a:Ldc/u;

    :cond_2d3
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    sget-object v8, Lah/e2;->a:Lah/e2;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lah/e2;->e:Lah/i0;

    const/16 v9, 0x33

    invoke-static {v8, v6, v7, v9}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v8

    check-cast v8, Ljava/lang/Iterable;

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_2f0
    :goto_2f0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_338

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Lng/e;

    array-length v12, v1

    if-nez v12, :cond_301

    goto :goto_30b

    :cond_301
    iget v12, v11, Lng/e;->m:I

    invoke-static {v12, v1}, Ldc/k;->s(I[I)Z

    move-result v12

    if-nez v12, :cond_30b

    :goto_309
    const/4 v11, 0x0

    goto :goto_332

    :cond_30b
    :goto_30b
    iget-object v12, v11, Lng/e;->f:Lng/c;

    if-eqz v12, :cond_31e

    invoke-virtual {v12}, Lng/c;->p()Lah/r;

    move-result-object v12

    if-eqz v12, :cond_31e

    iget-object v12, v12, Lah/r;->c:Ljava/lang/Boolean;

    sget-object v13, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v12, v13}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    goto :goto_31f

    :cond_31e
    const/4 v12, 0x0

    :goto_31f
    if-eqz v12, :cond_322

    goto :goto_309

    :cond_322
    invoke-virtual {v11}, Lng/e;->q()Lah/m1;

    move-result-object v11

    iget-object v11, v11, Lah/m1;->s:Ljava/lang/Boolean;

    sget-object v12, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v11, v12}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_331

    goto :goto_309

    :cond_331
    const/4 v11, 0x1

    :goto_332
    if-eqz v11, :cond_2f0

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2f0

    :cond_338
    invoke-static {v9, v6}, Lvh/c0;->f(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_342
    :goto_342
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_40c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lng/e;

    const-string v9, "tvg"

    invoke-static {v2, v9}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_35e

    iget-object v9, v8, Lng/e;->h:Ljava/lang/String;

    if-nez v9, :cond_3f5

    iget-object v9, v8, Lng/e;->d:Ljava/lang/String;

    goto/16 :goto_3f5

    :cond_35e
    iget-object v9, v8, Lng/e;->c:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_367

    goto :goto_36f

    :cond_367
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    :goto_36f
    const/16 v10, 0x20

    invoke-static {v9, v10}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v10

    if-eqz v10, :cond_3df

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_37b
    :goto_37b
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    const-string v12, " "

    if-eqz v11, :cond_3a8

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v9, v12, v7}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v12

    if-eqz v12, :cond_37b

    invoke-static {v9, v11}, Lxc/n;->k0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_37b

    :cond_3a8
    sget-object v10, Lgh/l;->l:Lcc/n;

    invoke-virtual {v10}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_3b4
    :goto_3b4
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_3df

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v9, v13, v7}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v13

    if-eqz v13, :cond_3b4

    invoke-static {v9, v11}, Lxc/n;->k0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_3b4

    :cond_3df
    const-string v10, "name_cat"

    invoke-static {v2, v10}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3f5

    iget-object v10, v8, Lng/e;->f:Lng/c;

    if-eqz v10, :cond_3ee

    iget-object v10, v10, Lng/c;->c:Ljava/lang/String;

    goto :goto_3ef

    :cond_3ee
    move-object v10, v6

    :goto_3ef
    const-string v11, "_"

    invoke-static {v10, v11, v9}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    :cond_3f5
    :goto_3f5
    if-eqz v9, :cond_342

    invoke-virtual {v3, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    if-nez v10, :cond_405

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_405
    check-cast v10, Ljava/util/ArrayList;

    invoke-virtual {v10, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_342

    :cond_40c
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    new-instance v8, Ljava/util/LinkedHashMap;

    invoke-direct {v8}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v3}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_423
    :goto_423
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_44d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v10

    const/4 v4, 0x1

    if-le v10, v4, :cond_43e

    const/4 v10, 0x1

    goto :goto_43f

    :cond_43e
    const/4 v10, 0x0

    :goto_43f
    if-eqz v10, :cond_423

    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v8, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_423

    :cond_44d
    const/4 v4, 0x1

    invoke-virtual {v8}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_456
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_56e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/ArrayList;

    move-object v10, v5

    check-cast v10, Ljava/util/Collection;

    invoke-interface {v10}, Ljava/util/Collection;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_513

    new-instance v10, Ljava/util/LinkedHashSet;

    invoke-direct {v10}, Ljava/util/LinkedHashSet;-><init>()V

    move-object v11, v5

    check-cast v11, Ljava/lang/Iterable;

    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_483
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_50b

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v14

    const/4 v15, 0x0

    :goto_499
    if-ge v15, v14, :cond_4f1

    invoke-virtual {v8, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v15, v15, 0x1

    move-object v6, v4

    check-cast v6, Lng/e;

    iget-object v7, v6, Lng/e;->c:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v18

    if-nez v18, :cond_4af

    const/16 v18, 0x1

    goto :goto_4b1

    :cond_4af
    const/16 v18, 0x0

    :goto_4b1
    if-eqz v18, :cond_4b5

    :goto_4b3
    const/4 v0, 0x0

    goto :goto_4be

    :cond_4b5
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    goto :goto_4b3

    :goto_4be
    invoke-static {v7, v12, v0}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v7

    if-nez v7, :cond_4e5

    iget-object v0, v6, Lng/e;->c:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_4ce

    const/4 v6, 0x1

    goto :goto_4cf

    :cond_4ce
    const/4 v6, 0x0

    :goto_4cf
    if-eqz v6, :cond_4d3

    :goto_4d1
    const/4 v6, 0x0

    goto :goto_4dc

    :cond_4d3
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    goto :goto_4d1

    :goto_4dc
    invoke-static {v0, v12, v6}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_4e3

    goto :goto_4e5

    :cond_4e3
    const/4 v0, 0x0

    goto :goto_4e6

    :cond_4e5
    :goto_4e5
    const/4 v0, 0x1

    :goto_4e6
    if-eqz v0, :cond_4eb

    invoke-virtual {v13, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4eb
    move-object/from16 v0, p0

    const/4 v4, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    goto :goto_499

    :cond_4f1
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v4, 0x0

    :goto_4f6
    if-ge v4, v0, :cond_504

    invoke-virtual {v13, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v4, v4, 0x1

    check-cast v6, Lng/e;

    invoke-virtual {v10, v6}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    goto :goto_4f6

    :cond_504
    move-object/from16 v0, p0

    const/4 v4, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    goto/16 :goto_483

    :cond_50b
    invoke-virtual {v10, v8}, Ljava/util/AbstractCollection;->addAll(Ljava/util/Collection;)Z

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8, v10}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    :cond_513
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v4, 0x0

    :cond_518
    if-ge v4, v0, :cond_532

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v4, v4, 0x1

    move-object v7, v6

    check-cast v7, Lng/e;

    invoke-virtual {v7}, Lng/e;->q()Lah/m1;

    move-result-object v7

    iget-object v7, v7, Lah/m1;->p:Ljava/lang/Boolean;

    sget-object v10, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v7, v10}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_518

    goto :goto_533

    :cond_532
    const/4 v6, 0x0

    :goto_533
    check-cast v6, Lng/e;

    if-eqz v6, :cond_53f

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    const/4 v0, 0x0

    invoke-virtual {v8, v0, v6}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto :goto_540

    :cond_53f
    const/4 v0, 0x0

    :goto_540
    new-instance v4, Lah/r0$a;

    invoke-static {v8}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lng/e;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    iput-object v6, v4, Lah/r0$a;->a:Lng/e;

    iput-object v8, v4, Lah/r0$a;->b:Ljava/util/ArrayList;

    invoke-virtual {v2, v9, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v6, 0x0

    :goto_557
    if-ge v6, v4, :cond_565

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, Lng/e;

    invoke-virtual {v1, v7, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_557

    :cond_565
    sget-object v4, Lag/g0;->c:Lcc/n;

    move-object/from16 v0, p0

    const/4 v4, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    goto/16 :goto_456

    :cond_56e
    new-instance v0, Lah/r0$b;

    invoke-direct {v0, v1, v2}, Lah/r0$b;-><init>(Ljava/util/HashMap;Ljava/util/HashMap;)V

    sput-object v0, Lah/r0;->a:Lah/r0$b;

    invoke-virtual {v1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_57d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_59b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lng/e;

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->i:Lah/v1;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Lah/v1;->o(Lng/e;)I

    move-result v2

    int-to-double v2, v2

    iput-wide v2, v1, Lng/e;->j:D

    goto :goto_57d

    :cond_59b
    sget-object v0, Lag/g0;->c:Lcc/n;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_5a0
    .packed-switch 0x0
        :pswitch_26f
        :pswitch_269
        :pswitch_263
        :pswitch_22d
        :pswitch_227
        :pswitch_21f
        :pswitch_211
        :pswitch_1fb
        :pswitch_1f1
        :pswitch_1e7
        :pswitch_1d1
        :pswitch_1c8
        :pswitch_1c1
        :pswitch_1b7
        :pswitch_b3
        :pswitch_93
        :pswitch_8e
        :pswitch_80
        :pswitch_72
        :pswitch_6c
        :pswitch_62
        :pswitch_3f
        :pswitch_3a
        :pswitch_30
        :pswitch_10
    .end packed-switch

    :array_5d6
    .array-data 2
        0x2cs
        0x3bs
    .end array-data
.end method
