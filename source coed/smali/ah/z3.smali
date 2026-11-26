###### Class ah.z3 (ah.z3)
.class public final synthetic Lah/z3;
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

    iput p1, p0, Lah/z3;->a:I

    iput-object p2, p0, Lah/z3;->b:Ljava/lang/Object;

    iput-object p3, p0, Lah/z3;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 21

    move-object/from16 v0, p0

    iget v1, v0, Lah/z3;->a:I

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    const/4 v3, 0x3

    const/4 v4, 0x2

    const-wide/16 v5, 0x0

    const/4 v7, -0x1

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    iget-object v11, v0, Lah/z3;->c:Ljava/lang/Object;

    iget-object v12, v0, Lah/z3;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_34a

    check-cast v12, Lpc/l;

    check-cast v11, Lng/c;

    iget-object v1, v11, Lng/c;->b:Ljava/lang/String;

    invoke-interface {v12, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_21
    check-cast v12, Lvh/r0;

    new-instance v1, Lsh/a3;

    const-wide v3, 0xaa800000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xe

    invoke-direct {v1, v2, v10, v9, v3}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object v2, v12, Lvh/r0;->a:Landroid/app/Activity;

    new-instance v3, Lgh/k;

    const/16 v4, 0xd

    invoke-direct {v3, v12, v4}, Lgh/k;-><init>(Ljava/lang/Object;I)V

    new-instance v4, Lah/m3;

    const/16 v5, 0xa

    invoke-direct {v4, v5, v12, v11}, Lah/m3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2, v3, v4}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_49
    check-cast v12, Lvh/r0;

    check-cast v11, Lsh/x;

    iget-object v1, v12, Lvh/r0;->b:Log/a0$a;

    iget-object v3, v1, Log/a0$a;->m:Lag/z;

    const-wide v13, 0x9a200000000L

    invoke-static {v13, v14, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_6e

    new-array v1, v8, [C

    const/16 v3, 0x2c

    aput-char v3, v1, v10

    const/4 v3, 0x6

    invoke-static {v2, v1, v3}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v1

    goto :goto_b0

    :cond_6e
    iget-object v1, v1, Log/a0$a;->j:Log/m;

    if-eqz v1, :cond_73

    goto :goto_74

    :cond_73
    move-object v1, v9

    :goto_74
    invoke-virtual {v1}, Log/m;->F()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_83
    :goto_83
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_9d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lng/e;

    iget-object v3, v3, Lng/e;->f:Lng/c;

    if-eqz v3, :cond_96

    iget-object v3, v3, Lng/c;->b:Ljava/lang/String;

    goto :goto_97

    :cond_96
    move-object v3, v9

    :goto_97
    if-eqz v3, :cond_83

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_83

    :cond_9d
    invoke-static {v2}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v1

    invoke-static {v1}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v2, Lvh/r0$j;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    invoke-static {v1, v2}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    :goto_b0
    invoke-virtual {v11}, Lsh/x;->b()V

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    new-instance v4, Lvh/r0$i;

    invoke-direct {v4, v1, v12}, Lvh/r0$i;-><init>(Ljava/util/List;Lvh/r0;)V

    cmp-long v1, v2, v5

    if-gtz v1, :cond_d2

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_dd

    :cond_d2
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v4, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_dd
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_e0
    check-cast v12, Landroid/util/JsonReader;

    check-cast v11, Lvg/h0;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sget-object v2, Lag/k;->a:Lcc/n;

    new-instance v2, Lhh/i;

    invoke-direct {v2, v4, v12, v1}, Lhh/i;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v12, v2}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    invoke-virtual {v11, v1}, Lvg/h0;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_f9
    check-cast v12, Lsh/p3;

    sget-object v1, Lag/g0;->c:Lcc/n;

    iget-object v1, v12, Lsh/p3;->b:Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    if-eqz v1, :cond_10e

    new-instance v9, Ljava/lang/ref/WeakReference;

    invoke-direct {v9, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    :cond_10e
    new-instance v1, Lsh/p3$n;

    invoke-direct {v1, v9, v12, v11}, Lsh/p3$n;-><init>(Ljava/lang/ref/WeakReference;Lsh/p3;Ljava/lang/Object;)V

    cmp-long v4, v2, v5

    if-gtz v4, :cond_123

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_12e

    :cond_123
    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Handler;

    invoke-virtual {v4, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_12e
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_131
    check-cast v12, Loh/p;

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v12, v11}, Loh/p;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_13b
    check-cast v12, Loh/d4;

    check-cast v11, Ljh/j;

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Loh/g4;

    invoke-direct {v3, v12, v11}, Loh/g4;-><init>(Loh/d4;Ljh/j;)V

    cmp-long v4, v1, v5

    if-gtz v4, :cond_15e

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_169

    :cond_15e
    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Handler;

    invoke-virtual {v4, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_169
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_16c
    check-cast v12, Ljava/lang/String;

    check-cast v11, Landroid/app/Activity;

    sget-object v1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->f:Lstudio/scillarium/ottnavigator/ui/LauncherButtons$a;

    new-array v2, v3, [Lcg/z;

    sget-object v3, Lkg/f3;->l:Lcg/z;

    aput-object v3, v2, v10

    sget-object v3, Lkg/f3;->m:Lcg/z;

    aput-object v3, v2, v8

    sget-object v3, Lkg/f3;->n:Lcg/z;

    aput-object v3, v2, v4

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v11, v12, v2}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$a;->c(Landroid/app/Activity;Ljava/lang/String;Ljava/util/List;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_18d
    check-cast v12, Loh/n1;

    check-cast v11, Lcc/n;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    const/4 v2, 0x5

    invoke-static {v1, v2}, Lah/i0;->j(Lah/i0;I)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1a8
    :goto_1a8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1fe

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lng/c;

    invoke-virtual {v11}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [I

    array-length v5, v5

    if-nez v5, :cond_1bf

    goto :goto_1fa

    :cond_1bf
    sget-object v5, Lah/e2;->a:Lah/e2;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lah/e2;->e:Lah/i0;

    const/16 v6, 0x32

    invoke-static {v5, v4, v10, v6}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    instance-of v5, v4, Ljava/util/Collection;

    if-eqz v5, :cond_1dc

    move-object v5, v4

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1dc

    goto :goto_1a8

    :cond_1dc
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1e0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1a8

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lng/e;

    invoke-virtual {v11}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [I

    iget v5, v5, Lng/e;->m:I

    invoke-static {v5, v6}, Ldc/k;->s(I[I)Z

    move-result v5

    if-eqz v5, :cond_1e0

    :goto_1fa
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1a8

    :cond_1fe
    new-instance v1, Ljava/util/ArrayList;

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_20c
    if-ge v4, v3, :cond_21e

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Lng/c;

    invoke-virtual {v5}, Lng/c;->p()Lah/r;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_20c

    :cond_21e
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    :cond_222
    :goto_222
    if-ge v10, v2, :cond_247

    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v10, v10, 0x1

    check-cast v3, Lah/r;

    iget-object v4, v3, Lah/r;->c:Ljava/lang/Boolean;

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v4, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_222

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v4, v3, Lah/r;->c:Ljava/lang/Boolean;

    sget-object v3, Lcc/r;->a:Lcc/r;

    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->i:Lah/v1;

    invoke-virtual {v3}, Lah/v1;->m()V

    goto :goto_222

    :cond_247
    new-instance v13, Loh/n1;

    iget-object v14, v12, Loh/n1;->a:Landroid/app/Activity;

    iget-object v1, v12, Loh/n1;->d:Lpc/a;

    const/16 v18, 0x0

    const/16 v19, 0x20

    const/4 v15, 0x0

    const/16 v16, 0x0

    move-object/from16 v17, v1

    invoke-direct/range {v13 .. v19}, Loh/n1;-><init>(Landroid/app/Activity;Lng/c;Ljava/lang/Object;Lpc/a;Ljh/r;I)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_25c
    check-cast v12, Loh/b0;

    check-cast v11, Landroid/app/Activity;

    invoke-virtual {v12, v11}, Loh/b0;->q(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_266
    check-cast v12, Lng/c;

    check-cast v11, Landroid/app/Activity;

    sget-object v1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->f:Lstudio/scillarium/ottnavigator/ui/LauncherButtons$a;

    iget-object v2, v12, Lng/c;->c:Ljava/lang/String;

    new-array v3, v3, [Lcg/z;

    sget-object v5, Lkg/f3;->f:Lcg/z;

    aput-object v5, v3, v10

    sget-object v5, Lkg/f3;->g:Lcg/z;

    aput-object v5, v3, v8

    sget-object v5, Lkg/f3;->h:Lcg/z;

    aput-object v5, v3, v4

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v11, v2, v3}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$a;->c(Landroid/app/Activity;Ljava/lang/String;Ljava/util/List;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_289
    move-object v8, v12

    check-cast v8, Log/i0;

    move-object v12, v11

    check-cast v12, Lstudio/scillarium/ottnavigator/PlayerActivity$c;

    iget-object v1, v8, Log/i0;->a:Lnh/u;

    iget-wide v10, v1, Lnh/u;->f:J

    invoke-virtual {v1, v10, v11}, Lnh/u;->d(J)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_2c3

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v7, Log/m0;

    invoke-direct/range {v7 .. v12}, Log/m0;-><init>(Log/i0;Ljava/lang/String;JLstudio/scillarium/ottnavigator/PlayerActivity$c;)V

    cmp-long v3, v1, v5

    if-gtz v3, :cond_2b8

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_2c3

    :cond_2b8
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v7, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2c3
    :goto_2c3
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_2c6
    check-cast v12, Lnh/a0$a;

    check-cast v11, Lnh/y;

    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    sget-object v2, Lkg/g3;->M1:Lkg/g3;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1, v2, v3}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    invoke-static {v12, v11}, Lnh/a0;->a(Lnh/a0$a;Lpc/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_2d9
    check-cast v12, Lmg/t$a;

    check-cast v11, Ljava/util/List;

    sget-object v1, Lmg/t;->a:Ljava/util/Set;

    iget-object v1, v12, Lmg/t$a;->a:Ljava/lang/String;

    new-instance v2, Lah/m3;

    const/4 v3, 0x4

    invoke-direct {v2, v3, v12, v11}, Lah/m3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1, v10, v2}, Lmg/t;->b(Ljava/lang/String;ZLpc/l;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_2ed
    check-cast v12, Lstudio/scillarium/ottnavigator/StudioActivity;

    check-cast v11, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    sget v1, Lstudio/scillarium/ottnavigator/StudioActivity;->u:I

    invoke-virtual {v11}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->getChannel()Lng/e;

    move-result-object v1

    const/16 v2, 0xc

    invoke-static {v12, v11, v1, v9, v2}, Lstudio/scillarium/ottnavigator/StudioActivity;->A(Lstudio/scillarium/ottnavigator/StudioActivity;Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;Lng/e;Lfg/c;I)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_2ff
    check-cast v12, Lah/a4;

    check-cast v11, [I

    iget-object v1, v12, Lah/a4;->a:Ljava/util/List;

    check-cast v1, Ljava/util/Collection;

    sget-object v2, Lsc/d;->a:Lsc/d$a;

    invoke-static {v1, v2}, Ldc/s;->n0(Ljava/util/Collection;Lsc/d;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcc/j;

    iget-object v1, v1, Lcc/j;->b:Ljava/lang/Object;

    check-cast v1, Lpc/a;

    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lbh/a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    array-length v1, v11

    if-lt v1, v3, :cond_321

    aget v10, v11, v4

    :cond_321
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/b;->e()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref"

    invoke-static {v1, v2}, La4/b;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    int-to-double v1, v1

    int-to-double v3, v10

    mul-double v3, v3, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    double-to-int v3, v3

    double-to-int v1, v1

    if-eq v3, v1, :cond_347

    if-eqz v10, :cond_347

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/e2;->g()V

    :cond_347
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_data_34a
    .packed-switch 0x0
        :pswitch_2ff
        :pswitch_2ed
        :pswitch_2d9
        :pswitch_2c6
        :pswitch_289
        :pswitch_266
        :pswitch_25c
        :pswitch_18d
        :pswitch_16c
        :pswitch_13b
        :pswitch_131
        :pswitch_f9
        :pswitch_e0
        :pswitch_49
        :pswitch_21
    .end packed-switch
.end method
