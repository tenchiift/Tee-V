###### Class oh.g (oh.g)
.class public final synthetic Loh/g;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lng/c;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;

.field public final synthetic f:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Llh/f;Lng/c;Lcc/n;Lpc/a;)V
    .registers 7

    const/4 v0, 0x0

    iput v0, p0, Loh/g;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/g;->c:Ljava/lang/Object;

    iput-object p2, p0, Loh/g;->d:Ljava/lang/Object;

    iput-object p3, p0, Loh/g;->b:Lng/c;

    iput-object p4, p0, Loh/g;->e:Ljava/lang/Object;

    iput-object p5, p0, Loh/g;->f:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lsh/p3;Lng/e;Lsh/p3$j;Lsh/p3$d;Lng/c;)V
    .registers 7

    const/4 v0, 0x1

    iput v0, p0, Loh/g;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/g;->c:Ljava/lang/Object;

    iput-object p2, p0, Loh/g;->d:Ljava/lang/Object;

    iput-object p3, p0, Loh/g;->e:Ljava/lang/Object;

    iput-object p4, p0, Loh/g;->f:Ljava/lang/Object;

    iput-object p5, p0, Loh/g;->b:Lng/c;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 15

    iget v0, p0, Loh/g;->a:I

    iget-object v1, p0, Loh/g;->f:Ljava/lang/Object;

    iget-object v2, p0, Loh/g;->e:Ljava/lang/Object;

    iget-object v3, p0, Loh/g;->d:Ljava/lang/Object;

    iget-object v4, p0, Loh/g;->c:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_da

    check-cast v4, Lsh/p3;

    move-object v6, v3

    check-cast v6, Lng/e;

    check-cast v2, Lsh/p3$j;

    check-cast v1, Lsh/p3$d;

    iget-object v0, v4, Lsh/p3;->h:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    const-wide/16 v12, 0x0

    if-eqz v3, :cond_3f

    iget-boolean v3, v6, Lng/e;->k:Z

    if-eqz v3, :cond_3f

    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    const-wide/32 v7, 0x36ee80

    long-to-double v7, v7

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v9

    mul-double v9, v9, v7

    double-to-long v7, v9

    move-wide v8, v7

    goto :goto_40

    :cond_3f
    move-wide v8, v12

    :goto_40
    new-instance v0, Lkotlin/jvm/internal/a0;

    invoke-direct {v0}, Lkotlin/jvm/internal/a0;-><init>()V

    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lah/e2;->e:Lah/i0;

    const/4 v7, 0x0

    const/4 v10, 0x2

    invoke-static/range {v5 .. v10}, Lah/i0;->u(Lah/i0;Lng/e;ZJI)Lng/h;

    move-result-object v3

    iput-object v3, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    iget-object v3, v3, Lng/h;->k:Lfg/c;

    if-nez v3, :cond_66

    invoke-static {v12, v13, v6}, Lah/j2;->c(JLng/e;)Z

    move-result v3

    if-eqz v3, :cond_66

    const/4 v7, 0x0

    const/4 v10, 0x2

    invoke-static/range {v5 .. v10}, Lah/i0;->u(Lah/i0;Lng/e;ZJI)Lng/h;

    move-result-object v3

    iput-object v3, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    :cond_66
    sget-object v3, Lsh/p3;->v:Landroid/util/LruCache;

    iget-object v5, v6, Lng/e;->a:Ljava/lang/String;

    sget-object v7, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sget-wide v9, Lag/g0;->a:J

    add-long/2addr v7, v9

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    iget-object v8, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    new-instance v9, Lcc/j;

    invoke-direct {v9, v7, v8}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v3, v5, v9}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v3, v4, Lsh/p3;->b:Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;

    const/4 v4, -0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    if-eqz v3, :cond_95

    new-instance v7, Ljava/lang/ref/WeakReference;

    invoke-direct {v7, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    :goto_93
    move-wide v3, v4

    goto :goto_97

    :cond_95
    const/4 v7, 0x0

    goto :goto_93

    :goto_97
    new-instance v5, Lsh/v3;

    iget-object v11, p0, Loh/g;->b:Lng/c;

    move-object v10, v0

    move-object v9, v1

    move-object v8, v6

    move-object v6, v7

    move-object v7, v2

    invoke-direct/range {v5 .. v11}, Lsh/v3;-><init>(Ljava/lang/ref/WeakReference;Lsh/p3$j;Lng/e;Lsh/p3$d;Lkotlin/jvm/internal/a0;Lng/c;)V

    cmp-long v0, v3, v12

    if-gtz v0, :cond_b3

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_be

    :cond_b3
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v5, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_be
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_c1
    check-cast v4, Landroid/app/Activity;

    check-cast v3, Llh/f;

    move-object v5, v2

    check-cast v5, Lcc/n;

    move-object v6, v1

    check-cast v6, Lpc/a;

    new-instance v1, Ljh/i;

    const/4 v7, 0x1

    iget-object v2, p0, Loh/g;->b:Lng/c;

    invoke-direct/range {v1 .. v7}, Ljh/i;-><init>(Ljava/lang/Comparable;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v4, v3, v1}, Lvh/m1;->i(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_da
    .packed-switch 0x0
        :pswitch_c1
    .end packed-switch
.end method
