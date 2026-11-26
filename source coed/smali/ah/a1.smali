###### Class ah.a1 (ah.a1)
.class public final synthetic Lah/a1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lah/d1$a;Lng/e;)V
    .registers 3

    const/4 p2, 0x0

    iput p2, p0, Lah/a1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/a1;->b:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lah/a1;->a:I

    iput-object p1, p0, Lah/a1;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 20

    move-object/from16 v0, p0

    iget v1, v0, Lah/a1;->a:I

    const/4 v2, 0x3

    const/4 v3, 0x6

    const/4 v4, 0x0

    const/4 v5, 0x1

    packed-switch v1, :pswitch_data_3f6

    iget-object v1, v0, Lah/a1;->b:Ljava/lang/Object;

    check-cast v1, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    iget-object v1, v1, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->P0:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v5

    :goto_16
    const/4 v3, -0x1

    if-ge v3, v2, :cond_25

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lza/n;

    invoke-interface {v3}, Lza/n;->a()V

    add-int/lit8 v2, v2, -0x1

    goto :goto_16

    :cond_25
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_28
    iget-object v1, v0, Lah/a1;->b:Ljava/lang/Object;

    check-cast v1, Lwh/b;

    invoke-static {}, Lwh/p0;->b()V

    invoke-virtual {v1}, Lwh/b;->invoke()Ljava/lang/Object;

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_35
    iget-object v1, v0, Lah/a1;->b:Ljava/lang/Object;

    check-cast v1, Lwh/k0;

    invoke-virtual {v1, v4, v4, v4, v5}, Lwh/k0;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_3f
    iget-object v1, v0, Lah/a1;->b:Ljava/lang/Object;

    check-cast v1, Lwh/e;

    invoke-virtual {v1}, Lwh/e;->b()V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_49
    iget-object v1, v0, Lah/a1;->b:Ljava/lang/Object;

    check-cast v1, Lvh/r0;

    invoke-virtual {v1}, Lvh/r0;->e()V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_53
    iget-object v1, v0, Lah/a1;->b:Ljava/lang/Object;

    check-cast v1, Ljh/j;

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->h:Lah/d5;

    invoke-virtual {v2, v1}, Lah/d5;->e(Ljh/j;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_64
    iget-object v1, v0, Lah/a1;->b:Ljava/lang/Object;

    check-cast v1, Landroid/view/View;

    const v2, 0x7f0a05a1

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    return-object v1

    :pswitch_70
    iget-object v1, v0, Lah/a1;->b:Ljava/lang/Object;

    check-cast v1, Loh/p1$c;

    iget-object v1, v1, Loh/p1$c;->i:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_7c
    iget-object v1, v0, Lah/a1;->b:Ljava/lang/Object;

    check-cast v1, Log/a0$a;

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    const-wide v5, 0x5bf300000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5, v4}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v3

    iget-object v5, v1, Log/a0$a;->f:Ljava/lang/String;

    if-nez v5, :cond_94

    goto :goto_b1

    :cond_94
    invoke-static {v3, v5}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v1, v1, Log/a0$a;->g:Ljava/lang/String;

    if-nez v1, :cond_9c

    goto :goto_b1

    :cond_9c
    invoke-static {v3, v1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v4, 0x5c0000000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v1, v3, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v4

    :goto_b1
    return-object v4

    :pswitch_b2
    iget-object v1, v0, Lah/a1;->b:Ljava/lang/Object;

    check-cast v1, Lnh/d0;

    iget-object v2, v1, Lnh/d0;->a:Lnh/u;

    iget-object v2, v2, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v2, v2, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    if-eqz v2, :cond_bf

    goto :goto_c0

    :cond_bf
    move-object v2, v4

    :goto_c0
    invoke-virtual {v2, v4}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->a(Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;)V

    iget-object v1, v1, Lnh/d0;->a:Lnh/u;

    sget-object v2, Lkg/e3;->O:Lkg/e3;

    invoke-virtual {v1, v2}, Lnh/u;->j(Lkg/e3;)Z

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_cd
    iget-object v1, v0, Lah/a1;->b:Ljava/lang/Object;

    check-cast v1, Lmg/h;

    iget-object v2, v1, Lmg/h;->a:Landroid/app/Activity;

    new-instance v3, Lmg/n;

    const/4 v8, 0x0

    const/16 v9, 0x3b

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    invoke-direct/range {v3 .. v9}, Lmg/n;-><init>(ZZZZZI)V

    invoke-virtual {v1, v2, v3}, Lmg/h;->b(Landroid/app/Activity;Lmg/n;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_e5
    iget-object v1, v0, Lah/a1;->b:Ljava/lang/Object;

    check-cast v1, Lag/m;

    invoke-virtual {v1}, Lag/m;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lag/m;->c()Ljava/lang/String;

    move-result-object v3

    iget-object v4, v1, Lag/m;->a:Loe/m;

    invoke-virtual {v4}, Loe/m;->x()I

    move-result v4

    invoke-virtual {v1}, Lag/m;->b()Ljava/util/ArrayList;

    move-result-object v1

    if-nez v1, :cond_ff

    sget-object v1, Ldc/u;->a:Ldc/u;

    :cond_ff
    new-instance v5, Ljh/d0$a;

    if-nez v2, :cond_105

    const-string v2, ""

    :cond_105
    invoke-direct {v5, v4, v2, v1, v3}, Ljh/d0$a;-><init>(ILjava/lang/String;Ljava/util/List;Ljava/lang/String;)V

    return-object v5

    :pswitch_109
    iget-object v1, v0, Lah/a1;->b:Ljava/lang/Object;

    check-cast v1, Lstudio/scillarium/ottnavigator/i;

    iget-object v2, v1, Lstudio/scillarium/ottnavigator/i;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/i;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz v1, :cond_116

    goto :goto_117

    :cond_116
    move-object v1, v4

    :goto_117
    iget-object v1, v1, Lstudio/scillarium/ottnavigator/f$d;->i:Landroid/widget/FrameLayout;

    invoke-static {v2, v1, v4}, Llh/q;->d(Landroid/app/Activity;Landroid/widget/FrameLayout;Lpc/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_11f
    iget-object v1, v0, Lah/a1;->b:Ljava/lang/Object;

    check-cast v1, Lstudio/scillarium/ottnavigator/f;

    invoke-virtual {v1, v2}, Lstudio/scillarium/ottnavigator/f;->i(I)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_129
    iget-object v1, v0, Lah/a1;->b:Ljava/lang/Object;

    check-cast v1, Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget v2, Lstudio/scillarium/ottnavigator/PlayerActivity;->O:I

    const v2, 0x7f0a06d4

    invoke-virtual {v1, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    return-object v1

    :pswitch_139
    iget-object v1, v0, Lah/a1;->b:Ljava/lang/Object;

    check-cast v1, Lstudio/scillarium/ottnavigator/b;

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const/16 v6, 0xa

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v8, 0x2

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    sget-object v10, Lxa/k;->a:[Ljava/lang/String;

    sget-object v11, Log/a0;->c:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    const/4 v12, 0x1

    :goto_153
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_1b2

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Log/a0$a;

    if-eqz v12, :cond_189

    sget-object v12, Lxh/b;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    move-object/from16 v16, v7

    const/16 v15, 0xa

    const-wide v6, 0xbb7000000000L

    invoke-static {v6, v7, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    const/16 v17, 0xa

    const-wide v14, 0xbb7a00000000L

    invoke-static {v14, v15, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    iget-object v14, v13, Log/a0$a;->l:Log/v;

    iget-object v14, v14, Log/v;->a:Ljava/lang/String;

    invoke-static {v12, v14}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v12

    invoke-static {v6, v12}, Lxh/b;->a(Ljava/lang/String;Ljava/util/Map;)V

    const/4 v12, 0x0

    goto :goto_18e

    :cond_189
    move-object/from16 v16, v7

    const/4 v7, 0x0

    const/16 v17, 0xa

    :goto_18e
    const-wide v14, 0xbb8100000000L

    invoke-static {v14, v15, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-wide v14, 0xbb9700000000L

    invoke-static {v14, v15, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iget-object v13, v13, Log/a0$a;->l:Log/v;

    iget-object v13, v13, Log/v;->a:Ljava/lang/String;

    new-array v15, v8, [Ljava/lang/Object;

    aput-object v14, v15, v7

    aput-object v13, v15, v5

    invoke-static {v6, v15}, Log/b0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    move-object/from16 v7, v16

    const/16 v6, 0xa

    goto :goto_153

    :cond_1b2
    move-object/from16 v16, v7

    const/4 v7, 0x0

    const/16 v17, 0xa

    sget-object v6, Lah/e2;->a:Lah/e2;

    new-instance v11, Lah/f0;

    const/4 v12, 0x4

    invoke-direct {v11, v1, v12}, Lah/f0;-><init>(Ljava/lang/Object;I)V

    invoke-static {v6, v11}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    sget-object v11, Lvh/p;->a:Lcc/n;

    invoke-static {}, Landroid/os/Debug;->isDebuggerConnected()Z

    move-result v11

    if-eqz v11, :cond_1cb

    goto :goto_1d8

    :cond_1cb
    sget-object v11, Lvh/p;->m:Lcc/n;

    invoke-virtual {v11}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/content/pm/ApplicationInfo;

    iget v11, v11, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/2addr v11, v8

    if-eqz v11, :cond_1dc

    :goto_1d8
    invoke-static {}, Lvh/p;->a()V

    goto :goto_203

    :cond_1dc
    sget-object v11, Lvh/h1;->a:Lvh/h1;

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/b;->g()[I

    move-result-object v12

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v12}, Lvh/h1;->a(Landroid/content/Context;[I)Z

    move-result v11

    if-nez v11, :cond_203

    const/high16 v11, 0x200000

    sget v12, Ljg/a;->b:I

    or-int/2addr v11, v12

    sget v12, Ljg/a;->b:I

    if-eq v11, v12, :cond_200

    sput v11, Ljg/a;->b:I

    sget-object v11, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v11, Lbg/d;

    invoke-direct {v11, v8}, Lbg/d;-><init>(I)V

    invoke-static {v11}, Lah/d1;->b(Lpc/l;)V

    :cond_200
    invoke-static {v6}, Lah/e2;->i(Lah/e2;)V

    :cond_203
    :goto_203
    sget-object v6, Lag/g0;->c:Lcc/n;

    const/16 v6, 0x9c4

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Number;->longValue()J

    move-result-wide v11

    new-instance v6, Lah/u3;

    invoke-direct {v6, v1, v2}, Lah/u3;-><init>(Ljava/lang/Object;I)V

    invoke-static {v11, v12, v6}, Lag/g0;->c(JLpc/a;)V

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/b;->d()Ljava/util/List;

    move-result-object v2

    invoke-static {}, Lvh/k;->c()I

    move-result v6

    rem-int/lit8 v6, v6, 0xa

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_24a

    const-wide v11, 0x198200000000L

    invoke-static {v11, v12}, Lxa/k;->a(J)Ljava/lang/String;

    sget v2, Ljg/a;->b:I

    or-int/lit16 v2, v2, 0x1000

    sget v6, Ljg/a;->b:I

    if-eq v2, v6, :cond_247

    sput v2, Ljg/a;->b:I

    sget-object v2, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v2, Lbg/d;

    invoke-direct {v2, v8}, Lbg/d;-><init>(I)V

    invoke-static {v2}, Lah/d1;->b(Lpc/l;)V

    :cond_247
    invoke-static {}, Lah/e2;->g()V

    :cond_24a
    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v6, Lstudio/scillarium/ottnavigator/AppStd;

    invoke-virtual {v6, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_27b

    const-wide v11, 0x198600000000L

    invoke-static {v11, v12}, Lxa/k;->a(J)Ljava/lang/String;

    sget v2, Ljg/a;->b:I

    or-int/lit16 v2, v2, 0x2000

    sget v6, Ljg/a;->b:I

    if-eq v2, v6, :cond_278

    sput v2, Ljg/a;->b:I

    sget-object v2, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v2, Lbg/d;

    invoke-direct {v2, v8}, Lbg/d;-><init>(I)V

    invoke-static {v2}, Lah/d1;->b(Lpc/l;)V

    :cond_278
    invoke-static {}, Lah/e2;->g()V

    :cond_27b
    const/4 v2, 0x5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v11

    const-wide/16 v13, 0x3e8

    long-to-double v13, v13

    mul-double v11, v11, v13

    double-to-long v11, v11

    new-instance v6, Lah/c5;

    invoke-direct {v6, v1, v5}, Lah/c5;-><init>(Ljava/lang/Object;I)V

    invoke-static {v11, v12, v6}, Lag/g0;->c(JLpc/a;)V

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v11

    mul-double v11, v11, v13

    double-to-long v11, v11

    const/16 v6, 0x78

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v17

    mul-double v2, v17, v13

    double-to-long v2, v2

    invoke-static {v11, v12, v2, v3}, Lag/h0;->m(JJ)J

    move-result-wide v2

    new-instance v11, Lgh/j;

    invoke-direct {v11, v1}, Lgh/j;-><init>(Lstudio/scillarium/ottnavigator/b;)V

    invoke-static {v2, v3, v11}, Lag/g0;->c(JLpc/a;)V

    sget-object v2, Log/a0;->a:Log/a0;

    invoke-static {v1}, Ls1/a;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-wide v11, 0x198a00000000L

    invoke-static {v11, v12, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    sget-object v11, Log/a0;->b:Ljava/lang/Object;

    check-cast v11, Ljava/lang/Iterable;

    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_2cd
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_2f0

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Log/a0$a;

    invoke-virtual {v12}, Log/a0$a;->b()Z

    move-result v17

    if-eqz v17, :cond_2ee

    iget-object v4, v12, Log/a0$a;->j:Log/m;

    if-eqz v4, :cond_2e4

    goto :goto_2e5

    :cond_2e4
    const/4 v4, 0x0

    :goto_2e5
    invoke-virtual {v4}, Log/m;->t()Z

    move-result v4

    if-nez v4, :cond_2ee

    invoke-virtual {v3, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2ee
    const/4 v4, 0x0

    goto :goto_2cd

    :cond_2f0
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v11, 0x0

    :goto_2f5
    if-ge v11, v4, :cond_305

    invoke-virtual {v3, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    add-int/lit8 v11, v11, 0x1

    check-cast v12, Log/a0$a;

    sget-object v6, Log/a0;->a:Log/a0;

    invoke-virtual {v6, v12, v2}, Log/a0;->n(Log/a0$a;Landroid/content/SharedPreferences;)Z

    goto :goto_2f5

    :cond_305
    sget-object v2, Log/d0;->a:Lcc/n;

    sget-object v2, Lag/g0;->c:Lcc/n;

    new-instance v2, Lag/d;

    const/16 v3, 0xf

    invoke-direct {v2, v3}, Lag/d;-><init>(I)V

    invoke-static {v2}, Lag/g0;->d(Lpc/a;)V

    new-instance v2, Lyg/a;

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/b;->i()Lag/c;

    move-result-object v3

    invoke-direct {v2, v3}, Lyg/a;-><init>(Lag/c;)V

    invoke-virtual {v2, v1}, Lyg/b;->b(Landroid/content/Context;)V

    new-instance v2, Lyg/d;

    const-string v3, "android.intent.action.SCREEN_OFF"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lyg/b;-><init>([Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Lyg/b;->b(Landroid/content/Context;)V

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->d:Lah/p2;

    const-wide v11, 0x19ab00000000L

    invoke-static {v11, v12, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/b;->k()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v4, v6}, Lcg/k;->l(Ljava/lang/String;Ljava/lang/String;)V

    sget-boolean v3, Lkg/v0$a;->l:Z

    if-eqz v3, :cond_370

    sget-object v3, Lfh/n;->a:Lcc/n;

    sget-object v3, Lcg/z;->m:Lag/z;

    new-array v3, v5, [Lcg/z;

    sget-object v4, Lfh/n;->b:Lcg/z;

    aput-object v4, v3, v7

    invoke-static {v3}, Lcg/z$a;->b([Lcg/z;)V

    sget-object v3, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->e()Z

    move-result v3

    if-nez v3, :cond_361

    goto :goto_370

    :cond_361
    invoke-virtual {v9}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    mul-double v3, v3, v13

    double-to-long v3, v3

    new-instance v6, Lah/s3;

    invoke-direct {v6, v8}, Lah/s3;-><init>(I)V

    invoke-static {v3, v4, v6}, Lag/g0;->c(JLpc/a;)V

    :cond_370
    :goto_370
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v3

    invoke-static/range {v16 .. v16}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v6

    invoke-static {v3, v4, v6, v7}, Lag/h0;->m(JJ)J

    move-result-wide v3

    new-instance v6, Lch/f;

    invoke-direct {v6, v1, v5}, Lch/f;-><init>(Ljava/lang/Object;I)V

    invoke-static {v3, v4, v6}, Lag/g0;->c(JLpc/a;)V

    sget-object v3, Lcg/z;->m:Lag/z;

    invoke-virtual {v9}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    mul-double v3, v3, v13

    double-to-long v3, v3

    new-instance v6, Ldh/g;

    invoke-direct {v6, v1, v5}, Ldh/g;-><init>(Ljava/lang/Object;I)V

    invoke-static {v3, v4, v6}, Lag/g0;->c(JLpc/a;)V

    const/16 v1, 0x21

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v3

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v5

    const/16 v1, 0xe

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v7

    long-to-double v7, v7

    mul-double v5, v5, v7

    double-to-long v5, v5

    add-long/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    new-instance v3, Lah/m0;

    const/4 v6, 0x6

    invoke-direct {v3, v6}, Lah/m0;-><init>(I)V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v3}, Lah/e2;->e(Ljava/lang/Number;Lpc/a;)V

    sget-object v1, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v1, Lah/z2;

    const/4 v15, 0x5

    invoke-direct {v1, v15}, Lah/z2;-><init>(I)V

    invoke-static {v1}, Lah/d1;->b(Lpc/l;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_3d4
    iget-object v1, v0, Lah/a1;->b:Ljava/lang/Object;

    check-cast v1, Lg3/a;

    iget-object v1, v1, Lg3/a;->f:Lokhttp3/Headers;

    const-string v2, "Content-Type"

    invoke-virtual {v1, v2}, Lokhttp3/Headers;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3e9

    sget-object v2, Lokhttp3/MediaType;->Companion:Lokhttp3/MediaType$Companion;

    invoke-virtual {v2, v1}, Lokhttp3/MediaType$Companion;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v4

    goto :goto_3ea

    :cond_3e9
    const/4 v4, 0x0

    :goto_3ea
    return-object v4

    :pswitch_3eb
    iget-object v1, v0, Lah/a1;->b:Ljava/lang/Object;

    check-cast v1, Lah/d1$a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    nop

    :pswitch_data_3f6
    .packed-switch 0x0
        :pswitch_3eb
        :pswitch_3d4
        :pswitch_139
        :pswitch_129
        :pswitch_11f
        :pswitch_109
        :pswitch_e5
        :pswitch_cd
        :pswitch_b2
        :pswitch_7c
        :pswitch_70
        :pswitch_64
        :pswitch_53
        :pswitch_49
        :pswitch_3f
        :pswitch_35
        :pswitch_28
    .end packed-switch
.end method
