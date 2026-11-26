###### Class ah.p2 (ah.p2)
.class public final Lah/p2;
.super Lah/p;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lah/p;-><init>()V

    return-void
.end method

.method public static e(Lng/e;)I
    .registers 7

    invoke-virtual {p0}, Lng/e;->q()Lah/m1;

    move-result-object v0

    iget-object v0, v0, Lah/m1;->q:Ljava/lang/Integer;

    const/4 v1, 0x3

    if-eqz v0, :cond_60

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v2

    sget-object v3, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->g()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    new-instance v4, Ljava/util/ArrayList;

    invoke-static {v3}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_29
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_45

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcc/j;

    iget-object v5, v5, Lcc/j;->a:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_29

    :cond_45
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_50

    goto :goto_51

    :cond_50
    const/4 v0, 0x0

    :goto_51
    if-eqz v0, :cond_60

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-ne v0, v1, :cond_5f

    invoke-static {}, Lhg/b;->b()Z

    move-result v2

    if-eqz v2, :cond_60

    :cond_5f
    return v0

    :cond_60
    const-string v0, "cdc"

    invoke-virtual {p0, v0}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_ad

    const-string v2, ","

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x6

    invoke-static {p0, v2, v0, v3}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_7a
    :goto_7a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_ad

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    sget-object v3, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->g()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcc/j;

    if-nez v2, :cond_98

    goto :goto_7a

    :cond_98
    iget-object v2, v2, Lcc/j;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v3

    if-ne v3, v1, :cond_a8

    invoke-static {}, Lhg/b;->b()Z

    move-result v3

    if-eqz v3, :cond_7a

    :cond_a8
    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0

    :cond_ad
    return v0
.end method

.method public static f()[I
    .registers 12

    sget-object v0, Log/a0;->c:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_c

    new-array v0, v2, [I

    return-object v0

    :cond_c
    sget-object v1, Lkg/f3;->e:Lcg/z;

    invoke-virtual {v1}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_cf

    invoke-static {v1}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1c

    goto/16 :goto_cf

    :cond_1c
    const-string v3, "0"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_26

    goto/16 :goto_cf

    :cond_26
    const/4 v3, 0x1

    new-array v4, v3, [C

    const/16 v5, 0x2c

    aput-char v5, v4, v2

    const/4 v6, 0x6

    invoke-static {v1, v4, v6}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    new-instance v7, Ljava/util/ArrayList;

    invoke-static {v4}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_41
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_59

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-static {v2, v8}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_41

    :cond_59
    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_60

    goto :goto_cc

    :cond_60
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v8, 0x0

    :cond_65
    :goto_65
    if-ge v8, v4, :cond_cc

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v8, v8, 0x1

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    move-object v10, v0

    check-cast v10, Ljava/lang/Iterable;

    instance-of v11, v10, Ljava/util/Collection;

    if-eqz v11, :cond_84

    move-object v11, v10

    check-cast v11, Ljava/util/Collection;

    invoke-interface {v11}, Ljava/util/Collection;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_84

    goto :goto_65

    :cond_84
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_88
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_65

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Log/a0$a;

    iget v11, v11, Log/a0$a;->a:I

    if-ne v11, v9, :cond_88

    new-array v0, v3, [C

    aput-char v5, v0, v2

    invoke-static {v1, v0, v6}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/ArrayList;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_af
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_c7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v2, v3}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_af

    :cond_c7
    invoke-static {v1}, Ldc/s;->w0(Ljava/util/ArrayList;)[I

    move-result-object v0

    return-object v0

    :cond_cc
    :goto_cc
    new-array v0, v2, [I

    return-object v0

    :cond_cf
    :goto_cf
    new-array v0, v2, [I

    return-object v0
.end method

.method public static g()I
    .registers 2

    const-string v0, "121"

    invoke-static {v0}, Lah/p2;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x64

    if-nez v0, :cond_b

    return v1

    :cond_b
    invoke-static {v1, v0}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static h(Lah/p2;Ljava/lang/String;)J
    .registers 4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lah/p2;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-wide/16 v0, 0x0

    if-nez p0, :cond_c

    return-wide v0

    :cond_c
    :try_start_c
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p0
    :try_end_10
    .catch Ljava/lang/NumberFormatException; {:try_start_c .. :try_end_10} :catch_11

    return-wide p0

    :catch_11
    return-wide v0
.end method

.method public static i(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    sget-object v0, Llg/a;->a:Lag/x;

    sget-object v0, Lnl;->a:Lnl;

    invoke-virtual {v0, p0}, Lnl;->p(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcg/k;->g(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_f

    const/4 p0, 0x0

    :cond_f
    return-object p0
.end method

.method public static synthetic j(Lah/p2;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lah/p2;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static k(Z)V
    .registers 5

    sget-object v0, Lkg/g3;->Z3:Lkg/g3;

    invoke-virtual {v0, p0}, Lkg/g3;->l(Z)Z

    move-result v0

    sput-boolean v0, Lvh/j1;->a:Z

    sget-object v0, Lah/e2;->a:Lah/e2;

    sget-object v1, Lkg/g3;->s0:Lkg/g3;

    invoke-virtual {v1, p0}, Lkg/g3;->l(Z)Z

    move-result v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sput-boolean v1, Lah/e2;->b:Z

    sget-object v0, Lag/g0;->c:Lcc/n;

    sget-object v0, Lkg/g3;->a4:Lkg/g3;

    invoke-virtual {v0, p0}, Lkg/g3;->t(Z)J

    move-result-wide v0

    long-to-int v1, v0

    int-to-long v0, v1

    const-wide/32 v2, 0xea60

    mul-long v0, v0, v2

    sput-wide v0, Lag/g0;->a:J

    sget-object v0, Lkg/g3;->b4:Lkg/g3;

    invoke-virtual {v0, p0}, Lkg/g3;->t(Z)J

    move-result-wide v0

    long-to-int v1, v0

    int-to-long v0, v1

    mul-long v0, v0, v2

    sput-wide v0, Lag/g0;->b:J

    sget-object v0, Lkg/g3;->h1:Lkg/g3;

    invoke-virtual {v0, p0}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lah/u;->a:Ljava/lang/String;

    sget-object v0, Lkg/g3;->r1:Lkg/g3;

    invoke-virtual {v0, p0}, Lkg/g3;->l(Z)Z

    move-result v0

    sput-boolean v0, Lvh/c0;->a:Z

    sget-object v0, Lkg/g3;->K:Lkg/g3;

    invoke-virtual {v0, p0}, Lkg/g3;->l(Z)Z

    move-result v0

    sput-boolean v0, Lvh/c0;->b:Z

    sget-object v0, Lkg/g3;->l4:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5f

    new-instance v1, Lah/m2;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Lah/m2;-><init>(Ljava/lang/Object;I)V

    sput-object v1, Lbg/f;->g:Lpc/a;

    :cond_5f
    sget-object v0, Lkg/g3;->a3:Lkg/g3;

    invoke-virtual {v0, p0}, Lkg/g3;->l(Z)Z

    move-result p0

    sput-boolean p0, Lvh/c0;->c:Z

    return-void
.end method

.method public static l()V
    .registers 6

    sget-object v0, Lkg/g3;->k4:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_e

    goto :goto_4c

    :cond_e
    :try_start_e
    sget-object v1, Lbg/f;->a:Lbg/f;

    invoke-static {v0}, Lbg/f;->k(Ljava/lang/String;)Lcc/o;

    move-result-object v0

    iget-object v1, v0, Lcc/o;->a:Ljava/lang/Object;

    check-cast v1, Ljava/net/Proxy$Type;

    iget-object v2, v0, Lcc/o;->b:Ljava/lang/Object;

    check-cast v2, Ljava/net/InetSocketAddress;

    iget-object v0, v0, Lcc/o;->c:Ljava/lang/Object;

    check-cast v0, Lcc/j;

    new-instance v3, Ljava/net/Proxy;

    invoke-direct {v3, v1, v2}, Ljava/net/Proxy;-><init>(Ljava/net/Proxy$Type;Ljava/net/SocketAddress;)V

    sput-object v3, Lbg/f;->i:Ljava/net/Proxy;

    sput-object v3, Lhg/b;->d:Ljava/net/Proxy;

    sput-object v0, Lhg/b;->e:Lcc/j;

    sget-object v2, Lbg/f;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v4, Lah/n2;

    const/4 v5, 0x0

    invoke-direct {v4, v5, v3, v0}, Lah/n2;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    new-instance v2, Lah/p2$b;

    invoke-direct {v2, v3}, Lah/p2$b;-><init>(Ljava/net/Proxy;)V

    invoke-static {v2}, Ljava/net/ProxySelector;->setDefault(Ljava/net/ProxySelector;)V

    sget-object v2, Ljava/net/Proxy$Type;->SOCKS:Ljava/net/Proxy$Type;

    if-ne v1, v2, :cond_4c

    if-eqz v0, :cond_4c

    new-instance v1, Lah/p2$c;

    invoke-direct {v1, v0}, Lah/p2$c;-><init>(Lcc/j;)V

    invoke-static {v1}, Ljava/net/Authenticator;->setDefault(Ljava/net/Authenticator;)V
    :try_end_4c
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_4c} :catch_4d

    :cond_4c
    :goto_4c
    return-void

    :catch_4d
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public static m(Z)V
    .registers 7

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, 0x7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    if-eqz p0, :cond_15

    goto :goto_17

    :cond_15
    const-wide/16 v0, 0x0

    :goto_17
    add-long/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "110"

    invoke-static {v0, p0}, Lcg/k;->l(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static n(Lng/e;Ljava/lang/Integer;)V
    .registers 4

    if-eqz p1, :cond_e

    sget-object v0, Lkg/g3;->k0:Lkg/g3;

    invoke-virtual {v0}, Lkg/g3;->p()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v0, :cond_f

    :cond_e
    const/4 p1, 0x0

    :cond_f
    invoke-virtual {p0}, Lng/e;->q()Lah/m1;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Lah/m1;->q:Ljava/lang/Integer;

    sget-object p0, Lcc/r;->a:Lcc/r;

    sget-object p0, Lah/e2;->a:Lah/e2;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p0, Lah/e2;->i:Lah/v1;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lag/g0;->c:Lcc/n;

    iget-object p0, p0, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {p0}, Lah/v1$a;->a()V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 10

    const/4 v0, 0x0

    :try_start_1
    invoke-static {v0}, Lah/p2;->k(Z)V

    invoke-static {}, Lah/p2;->l()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_7} :catch_8

    goto :goto_c

    :catch_8
    move-exception v1

    invoke-static {v1}, Log/b0;->b(Ljava/lang/Exception;)V

    :goto_c
    sget-object v1, Lag/g0;->c:Lcc/n;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Lah/p2$a;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    const-wide/16 v4, 0x0

    cmp-long v6, v1, v4

    if-gtz v6, :cond_2e

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_39

    :cond_2e
    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Handler;

    invoke-virtual {v4, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_39
    sget v1, Ljg/a;->b:I

    or-int/lit8 v1, v1, 0x8

    sget v2, Ljg/a;->b:I

    if-eq v1, v2, :cond_4e

    sput v1, Ljg/a;->b:I

    sget-object v1, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v1, Lbg/d;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Lbg/d;-><init>(I)V

    invoke-static {v1}, Lah/d1;->b(Lpc/l;)V

    :cond_4e
    sget-object v1, Lstudio/scillarium/ottnavigator/a;->d:Landroidx/lifecycle/x;

    const-string v2, "131"

    invoke-static {v2}, Lah/p2;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_88

    const-string v3, ","

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x6

    invoke-static {v2, v3, v0, v4}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_72
    :goto_72
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_72

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_72

    :cond_88
    sget-object v3, Ldc/u;->a:Ldc/u;

    :cond_8a
    invoke-virtual {v1, v3}, Landroidx/lifecycle/x;->j(Ljava/lang/Object;)V

    sget-object v1, Lvh/h1;->a:Lvh/h1;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget v1, Lvh/h1;->b:I

    if-ltz v1, :cond_cf

    new-instance v1, Lah/a4;

    invoke-direct {v1}, Lah/a4;-><init>()V

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2}, Lstudio/scillarium/ottnavigator/b;->g()[I

    move-result-object v2

    sget-object v3, Lag/g0;->c:Lcc/n;

    const/4 v3, 0x7

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    long-to-double v5, v5

    mul-double v3, v3, v5

    double-to-long v3, v3

    const/16 v7, 0xf

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v7

    mul-double v7, v7, v5

    double-to-long v5, v7

    invoke-static {v3, v4, v5, v6}, Lag/h0;->m(JJ)J

    move-result-wide v3

    new-instance v5, Lah/z3;

    invoke-direct {v5, v0, v1, v2}, Lah/z3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v3, v4, v5}, Lag/g0;->c(JLpc/a;)V

    :cond_cf
    return-void
.end method

.method public final c()V
    .registers 1

    return-void
.end method

###### Class ah.p2.a (ah.p2$a)
.class public final Lah/p2$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/b;->a:Ldh/j;

    if-eqz v0, :cond_f

    iget-object v0, v0, Ldh/j;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_f} :catch_10

    :cond_f
    return-void

    :catch_10
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class ah.p2.b (ah.p2$b)
.class public final Lah/p2$b;
.super Ljava/net/ProxySelector;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/net/Proxy;


# direct methods
.method public constructor <init>(Ljava/net/Proxy;)V
    .registers 2

    iput-object p1, p0, Lah/p2$b;->a:Ljava/net/Proxy;

    invoke-direct {p0}, Ljava/net/ProxySelector;-><init>()V

    return-void
.end method


# virtual methods
.method public final connectFailed(Ljava/net/URI;Ljava/net/SocketAddress;Ljava/io/IOException;)V
    .registers 4

    return-void
.end method

.method public final select(Ljava/net/URI;)Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/net/URI;",
            ")",
            "Ljava/util/List<",
            "Ljava/net/Proxy;",
            ">;"
        }
    .end annotation

    iget-object p1, p0, Lah/p2$b;->a:Ljava/net/Proxy;

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

###### Class ah.p2.c (ah.p2$c)
.class public final Lah/p2$c;
.super Ljava/net/Authenticator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcc/j;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcc/j<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcc/j;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcc/j<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lah/p2$c;->a:Lcc/j;

    invoke-direct {p0}, Ljava/net/Authenticator;-><init>()V

    return-void
.end method


# virtual methods
.method public final getPasswordAuthentication()Ljava/net/PasswordAuthentication;
    .registers 4

    new-instance v0, Ljava/net/PasswordAuthentication;

    iget-object v1, p0, Lah/p2$c;->a:Lcc/j;

    iget-object v2, v1, Lcc/j;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v1, v1, Lcc/j;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v1

    invoke-direct {v0, v2, v1}, Ljava/net/PasswordAuthentication;-><init>(Ljava/lang/String;[C)V

    return-object v0
.end method
