###### Class studio.scillarium.ottnavigator.g (studio.scillarium.ottnavigator.g)
.class public final Lstudio/scillarium/ottnavigator/g;
.super Lpg/e$b;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/f;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/f;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/g;->a:Lstudio/scillarium/ottnavigator/f;

    return-void
.end method


# virtual methods
.method public final S(IZ)V
    .registers 10
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SwitchIntDef"
        }
    .end annotation

    const/4 p2, 0x3

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/g;->a:Lstudio/scillarium/ottnavigator/f;

    const/4 v1, 0x0

    if-eq p1, p2, :cond_3e

    const/4 p2, 0x4

    if-eq p1, p2, :cond_a

    return-void

    :cond_a
    iget-object p1, v0, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz p1, :cond_f

    move-object v1, p1

    :cond_f
    iget-object p1, v1, Lstudio/scillarium/ottnavigator/f$a;->f:Ljh/j;

    const/4 p2, 0x0

    if-eqz p1, :cond_2c

    sget-object v1, Lag/g0;->c:Lcc/n;

    iget-wide v1, v0, Lstudio/scillarium/ottnavigator/f;->t:J

    const-wide/16 v3, 0x2710

    add-long/2addr v1, v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v5, Lag/g0;->a:J

    add-long/2addr v3, v5

    cmp-long v5, v1, v3

    if-gez v5, :cond_27

    goto :goto_2c

    :cond_27
    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1, p2}, Lstudio/scillarium/ottnavigator/f;->k(Ljh/j;ZZ)V

    return-void

    :cond_2c
    :goto_2c
    new-instance v1, Lsh/x;

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/f;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    invoke-direct {v1, v2}, Lsh/x;-><init>(Landroid/app/Activity;)V

    sget-object v2, Lah/e2;->a:Lah/e2;

    new-instance v3, Ljg/q1;

    invoke-direct {v3, p1, v1, v0, p2}, Ljg/q1;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v2, v3}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    return-void

    :cond_3e
    iget-object p1, v0, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz p1, :cond_43

    goto :goto_44

    :cond_43
    move-object p1, v1

    :goto_44
    iget-object p2, v0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    const-wide/16 v2, 0x0

    if-eqz p2, :cond_4f

    invoke-virtual {p2}, Lc5/n1;->getDuration()J

    move-result-wide v4

    goto :goto_50

    :cond_4f
    move-wide v4, v2

    :goto_50
    iput-wide v4, p1, Lstudio/scillarium/ottnavigator/f$a;->e:J

    iget-object p1, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz p1, :cond_57

    goto :goto_58

    :cond_57
    move-object p1, v1

    :goto_58
    iget-object p1, p1, Lstudio/scillarium/ottnavigator/f$d;->f:Lcom/ramotion/fluidslider/FluidSlider;

    iget-object p2, v0, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz p2, :cond_5f

    move-object v1, p2

    :cond_5f
    iget-wide v4, v1, Lstudio/scillarium/ottnavigator/f$a;->e:J

    invoke-static {v4, v5}, Lvh/j1;->h(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/ramotion/fluidslider/FluidSlider;->setEndText(Ljava/lang/String;)V

    sget-object p1, Lag/g0;->c:Lcc/n;

    const/4 p1, -0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p1

    new-instance v1, Lstudio/scillarium/ottnavigator/g$e;

    invoke-direct {v1, v0}, Lstudio/scillarium/ottnavigator/g$e;-><init>(Lstudio/scillarium/ottnavigator/f;)V

    cmp-long v0, p1, v2

    if-gtz v0, :cond_88

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_88
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final a(Ljava/lang/Exception;Ljava/lang/Throwable;)V
    .registers 7

    sget-object p2, Lag/g0;->c:Lcc/n;

    iget-object p2, p0, Lstudio/scillarium/ottnavigator/g;->a:Lstudio/scillarium/ottnavigator/f;

    iget-object v0, p2, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    if-eqz v0, :cond_c

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lc5/n1;->D(Z)V

    :cond_c
    const/16 v0, 0x1f4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    iget-object v2, p2, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    const/4 v3, 0x0

    if-eqz v2, :cond_1c

    goto :goto_1d

    :cond_1c
    move-object v2, v3

    :goto_1d
    iget-object v2, v2, Lstudio/scillarium/ottnavigator/f$d;->a:Landroid/widget/FrameLayout;

    if-eqz v2, :cond_26

    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    :cond_26
    new-instance v2, Lstudio/scillarium/ottnavigator/g$a;

    invoke-direct {v2, v3, p1, p2}, Lstudio/scillarium/ottnavigator/g$a;-><init>(Ljava/lang/ref/WeakReference;Ljava/lang/Exception;Lstudio/scillarium/ottnavigator/f;)V

    const-wide/16 p1, 0x0

    cmp-long v3, v0, p1

    if-gtz v3, :cond_3d

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_3d
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

###### Class studio.scillarium.ottnavigator.g.a (studio.scillarium.ottnavigator.g$a)
.class public final Lstudio/scillarium/ottnavigator/g$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Ljava/lang/Exception;

.field public final synthetic c:Lstudio/scillarium/ottnavigator/f;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Ljava/lang/Exception;Lstudio/scillarium/ottnavigator/f;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/g$a;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/g$a;->b:Ljava/lang/Exception;

    iput-object p3, p0, Lstudio/scillarium/ottnavigator/g$a;->c:Lstudio/scillarium/ottnavigator/f;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 18

    move-object/from16 v1, p0

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/g$a;->b:Ljava/lang/Exception;

    iget-object v2, v1, Lstudio/scillarium/ottnavigator/g$a;->c:Lstudio/scillarium/ottnavigator/f;

    const/4 v3, 0x0

    :try_start_7
    iget-object v4, v1, Lstudio/scillarium/ottnavigator/g$a;->a:Ljava/lang/ref/WeakReference;

    if-eqz v4, :cond_20

    invoke-virtual {v4}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    if-nez v4, :cond_15

    goto/16 :goto_199

    :cond_15
    invoke-virtual {v4}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v4

    if-nez v4, :cond_20

    goto/16 :goto_199

    :catch_1d
    move-exception v0

    goto/16 :goto_19a

    :cond_20
    instance-of v4, v0, Lc5/c1;

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v4, :cond_3a

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_3a

    const-string v7, "EXTM3U"

    invoke-static {v4, v7, v6}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-ne v4, v5, :cond_3a

    sget-object v4, Lag/g0;->c:Lcc/n;

    const-string v4, "ts"

    :goto_38
    const/4 v7, 0x0

    goto :goto_70

    :cond_3a
    instance-of v4, v0, Lg6/f0;

    if-eqz v4, :cond_6d

    sget-object v4, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_47

    goto :goto_6d

    :cond_47
    sget-object v7, Lxa/k;->a:[Ljava/lang/String;

    const-wide v8, 0xd1600000000L

    invoke-static {v8, v9, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, v8, v5}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v8

    if-eqz v8, :cond_59

    goto :goto_68

    :cond_59
    const-wide v8, 0xd2100000000L

    invoke-static {v8, v9, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7, v6}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_6d

    :goto_68
    sget-object v4, Lag/g0;->c:Lcc/n;

    const-string v4, "hls"

    goto :goto_38

    :cond_6d
    :goto_6d
    const-string v4, "?"

    const/4 v7, 0x1

    :goto_70
    new-instance v8, Lstudio/scillarium/ottnavigator/g$b;

    invoke-direct {v8, v2, v4}, Lstudio/scillarium/ottnavigator/g$b;-><init>(Lstudio/scillarium/ottnavigator/f;Ljava/lang/String;)V

    const/4 v4, 0x2

    if-nez v7, :cond_bb

    iget-object v9, v2, Lstudio/scillarium/ottnavigator/f;->y:Lcc/j;

    if-eqz v9, :cond_81

    iget-object v9, v9, Lcc/j;->a:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    goto :goto_82

    :cond_81
    move-object v9, v3

    :goto_82
    iget-object v10, v2, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz v10, :cond_87

    goto :goto_88

    :cond_87
    move-object v10, v3

    :goto_88
    iget-object v10, v10, Lstudio/scillarium/ottnavigator/f$a;->b:Ljava/lang/String;

    invoke-static {v9, v10}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_bb

    iget-object v9, v2, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz v9, :cond_95

    goto :goto_96

    :cond_95
    move-object v9, v3

    :goto_96
    iget-object v9, v9, Lstudio/scillarium/ottnavigator/f$a;->b:Ljava/lang/String;

    iget-object v10, v2, Lstudio/scillarium/ottnavigator/f;->y:Lcc/j;

    if-eqz v10, :cond_a5

    iget-object v10, v10, Lcc/j;->b:Ljava/lang/Object;

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    goto :goto_a6

    :cond_a5
    const/4 v10, 0x0

    :goto_a6
    add-int/2addr v10, v5

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v11, Lcc/j;

    invoke-direct {v11, v9, v10}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v11, v2, Lstudio/scillarium/ottnavigator/f;->y:Lcc/j;

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v9

    if-ne v9, v4, :cond_bb

    goto :goto_bc

    :cond_bb
    move v5, v7

    :goto_bc
    const-wide/16 v9, 0x0

    if-eqz v5, :cond_14a

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v6, 0x7f13019b

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ldc/l;->J([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v11

    instance-of v5, v0, Lx5/d;

    if-eqz v5, :cond_fc

    move-object v5, v0

    check-cast v5, Lx5/d;

    iget-object v5, v5, Lx5/d;->a:Lx5/e;

    if-eqz v5, :cond_fc

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    check-cast v0, Lx5/d;

    iget-object v0, v0, Lx5/d;->a:Lx5/e;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v5, v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-static {v0, v11}, Ldc/p;->P(Ljava/lang/Iterable;Ljava/util/Collection;)V

    goto :goto_107

    :cond_fc
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_107
    sget-boolean v0, Lvh/m1;->a:Z

    iget-object v0, v2, Lstudio/scillarium/ottnavigator/f;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    const-string v12, "\n"

    const/4 v15, 0x0

    const/16 v16, 0x3e

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v11 .. v16}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v3}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v4

    const-wide/16 v6, 0x3e8

    long-to-double v6, v6

    mul-double v4, v4, v6

    double-to-long v4, v4

    new-instance v0, Lstudio/scillarium/ottnavigator/g$c;

    invoke-direct {v0, v8}, Lstudio/scillarium/ottnavigator/g$c;-><init>(Lstudio/scillarium/ottnavigator/g$b;)V

    cmp-long v2, v4, v9

    if-gtz v2, :cond_13e

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_13e
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v0, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_14a
    invoke-virtual {v8}, Lstudio/scillarium/ottnavigator/g$b;->invoke()Ljava/lang/Object;

    iget-object v0, v2, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz v0, :cond_152

    goto :goto_153

    :cond_152
    move-object v0, v3

    :goto_153
    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f$a;->f:Ljh/j;

    if-eqz v0, :cond_199

    invoke-static {v0, v3, v4}, Lah/k5;->e(Ljh/j;Lfg/c;I)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_161

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v6

    :cond_161
    const/16 v0, 0x1e

    if-le v6, v0, :cond_199

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v4, v7

    iput-wide v4, v2, Lstudio/scillarium/ottnavigator/f;->t:J

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    new-instance v0, Lstudio/scillarium/ottnavigator/g$d;

    invoke-direct {v0, v2, v6}, Lstudio/scillarium/ottnavigator/g$d;-><init>(Lstudio/scillarium/ottnavigator/f;I)V

    cmp-long v2, v4, v9

    if-gtz v2, :cond_18e

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_18e
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v0, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_199
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_199} :catch_1d

    :cond_199
    :goto_199
    return-void

    :goto_19a
    invoke-static {v0, v3}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class studio.scillarium.ottnavigator.g.b (studio.scillarium.ottnavigator.g$b)
.class public final Lstudio/scillarium/ottnavigator/g$b;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/f;

.field public final synthetic b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/f;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/g$b;->a:Lstudio/scillarium/ottnavigator/f;

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/g$b;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 13

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/g$b;->a:Lstudio/scillarium/ottnavigator/f;

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    if-eqz v1, :cond_36

    sget-object v2, Lpg/p;->a:Lcc/n;

    iget-object v3, v0, Lstudio/scillarium/ottnavigator/f;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    const/4 v4, 0x0

    if-eqz v2, :cond_11

    move-object v5, v2

    goto :goto_12

    :cond_11
    move-object v5, v4

    :goto_12
    iget-object v5, v5, Lstudio/scillarium/ottnavigator/f$a;->b:Ljava/lang/String;

    if-eqz v2, :cond_18

    move-object v6, v2

    goto :goto_19

    :cond_18
    move-object v6, v4

    :goto_19
    iget-object v7, v6, Lstudio/scillarium/ottnavigator/f$a;->c:Ljava/lang/String;

    if-eqz v2, :cond_1f

    move-object v6, v2

    goto :goto_20

    :cond_1f
    move-object v6, v4

    :goto_20
    iget-object v8, v6, Lstudio/scillarium/ottnavigator/f$a;->d:Ljava/lang/String;

    if-eqz v2, :cond_25

    goto :goto_26

    :cond_25
    move-object v2, v4

    :goto_26
    iget-object v9, v2, Lstudio/scillarium/ottnavigator/f$a;->f:Ljh/j;

    const/4 v10, 0x0

    const/16 v11, 0x88

    move-object v4, v5

    iget-object v5, p0, Lstudio/scillarium/ottnavigator/g$b;->b:Ljava/lang/String;

    const/4 v6, 0x0

    invoke-static/range {v3 .. v11}, Lpg/p;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lng/e;Ljava/lang/String;Ljava/lang/String;Ljh/j;Log/i0;I)Lg6/a;

    move-result-object v2

    invoke-virtual {v1, v2}, Lc5/n1;->a0(Lg6/q;)V

    :cond_36
    iget-object v1, v0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    if-eqz v1, :cond_3d

    invoke-virtual {v1}, Lc5/n1;->j()V

    :cond_3d
    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    if-eqz v0, :cond_45

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lc5/n1;->m(Z)V

    :cond_45
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class studio.scillarium.ottnavigator.g.c (studio.scillarium.ottnavigator.g$c)
.class public final Lstudio/scillarium/ottnavigator/g$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/g$b;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/g$b;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/g$c;->a:Lstudio/scillarium/ottnavigator/g$b;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/g$c;->a:Lstudio/scillarium/ottnavigator/g$b;

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/g$b;->invoke()Ljava/lang/Object;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class studio.scillarium.ottnavigator.g.d (studio.scillarium.ottnavigator.g$d)
.class public final Lstudio/scillarium/ottnavigator/g$d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/f;

.field public final synthetic b:I


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/f;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/g$d;->a:Lstudio/scillarium/ottnavigator/f;

    iput p2, p0, Lstudio/scillarium/ottnavigator/g$d;->b:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    :try_start_0
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/g$d;->a:Lstudio/scillarium/ottnavigator/f;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    if-eqz v0, :cond_15

    iget v1, p0, Lstudio/scillarium/ottnavigator/g$d;->b:I

    add-int/lit8 v1, v1, -0x1

    int-to-long v1, v1

    const-wide/16 v3, 0x3e8

    mul-long v1, v1, v3

    invoke-virtual {v0, v1, v2}, Lc5/e;->s(J)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_12} :catch_13

    return-void

    :catch_13
    move-exception v0

    goto :goto_16

    :cond_15
    return-void

    :goto_16
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class studio.scillarium.ottnavigator.g.e (studio.scillarium.ottnavigator.g$e)
.class public final Lstudio/scillarium/ottnavigator/g$e;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/f;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/f;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/g$e;->a:Lstudio/scillarium/ottnavigator/f;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/g$e;->a:Lstudio/scillarium/ottnavigator/f;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lstudio/scillarium/ottnavigator/f;->g(Z)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_6} :catch_7

    return-void

    :catch_7
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class studio.scillarium.ottnavigator.g.f (studio.scillarium.ottnavigator.g$f)
.class public final Lstudio/scillarium/ottnavigator/g$f;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/f;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/f;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/g$f;->a:Lstudio/scillarium/ottnavigator/f;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/g$f;->a:Lstudio/scillarium/ottnavigator/f;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class studio.scillarium.ottnavigator.g.C0352g (studio.scillarium.ottnavigator.g$g)
.class public final Lstudio/scillarium/ottnavigator/g$g;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Ljh/j;

.field public final synthetic b:Lstudio/scillarium/ottnavigator/f;


# direct methods
.method public constructor <init>(Ljh/j;Lstudio/scillarium/ottnavigator/f;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/g$g;->a:Ljh/j;

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/g$g;->b:Lstudio/scillarium/ottnavigator/f;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    sget-object v0, Lag/g0;->c:Lcc/n;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->h:Lah/d5;

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/g$g;->a:Ljh/j;

    invoke-virtual {v0, v1}, Lah/d5;->J(Ljh/j;)V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/g$g;->b:Lstudio/scillarium/ottnavigator/f;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2, v2}, Lstudio/scillarium/ottnavigator/f;->k(Ljh/j;ZZ)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class studio.scillarium.ottnavigator.g.h (studio.scillarium.ottnavigator.g$h)
.class public final Lstudio/scillarium/ottnavigator/g$h;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lsh/x;

.field public final synthetic b:Ljh/j;

.field public final synthetic c:Lstudio/scillarium/ottnavigator/f;


# direct methods
.method public constructor <init>(Lsh/x;Ljh/j;Lstudio/scillarium/ottnavigator/f;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/g$h;->a:Lsh/x;

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/g$h;->b:Ljh/j;

    iput-object p3, p0, Lstudio/scillarium/ottnavigator/g$h;->c:Lstudio/scillarium/ottnavigator/f;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 12

    const/4 v1, 0x0

    :try_start_1
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/g$h;->a:Lsh/x;

    invoke-virtual {v0}, Lsh/x;->b()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_6} :catch_54

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/g$h;->c:Lstudio/scillarium/ottnavigator/f;

    iget-object v2, p0, Lstudio/scillarium/ottnavigator/g$h;->b:Ljh/j;

    if-eqz v2, :cond_56

    :try_start_c
    iget-object v3, v0, Lstudio/scillarium/ottnavigator/f;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f130050

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v2, Ljh/j;->c:Lfg/c;

    invoke-virtual {v5}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0xa

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v6

    const-wide/16 v8, 0x3e8

    long-to-double v8, v8

    mul-double v6, v6, v8

    double-to-long v6, v6

    new-instance v8, Lag/a0;

    invoke-direct {v8, v6, v7}, Lag/a0;-><init>(J)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v6

    if-eqz v6, :cond_42

    move-object v6, v8

    goto :goto_43

    :cond_42
    move-object v6, v1

    :goto_43
    new-instance v8, Lstudio/scillarium/ottnavigator/g$f;

    invoke-direct {v8, v0}, Lstudio/scillarium/ottnavigator/g$f;-><init>(Lstudio/scillarium/ottnavigator/f;)V

    new-instance v9, Lstudio/scillarium/ottnavigator/g$g;

    invoke-direct {v9, v2, v0}, Lstudio/scillarium/ottnavigator/g$g;-><init>(Ljh/j;Lstudio/scillarium/ottnavigator/f;)V

    const/16 v10, 0x10

    const/4 v7, 0x0

    invoke-static/range {v3 .. v10}, Lsh/h$a;->a(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lag/a0;Lag/a0;Lpc/a;Lpc/a;I)V

    return-void

    :catch_54
    move-exception v0

    goto :goto_5c

    :cond_56
    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V
    :try_end_5b
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_5b} :catch_54

    return-void

    :goto_5c
    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
