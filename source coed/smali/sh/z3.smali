###### Class sh.z3 (sh.z3)
.class public final Lsh/z3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Lsh/p3;

.field public final synthetic c:Lkotlin/jvm/internal/a0;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Lkotlin/jvm/internal/a0;

.field public final synthetic f:Lpc/l;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Lsh/p3;Lkotlin/jvm/internal/a0;Ljava/lang/Object;Lkotlin/jvm/internal/a0;Lpc/l;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/z3;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lsh/z3;->b:Lsh/p3;

    iput-object p3, p0, Lsh/z3;->c:Lkotlin/jvm/internal/a0;

    iput-object p4, p0, Lsh/z3;->d:Ljava/lang/Object;

    iput-object p5, p0, Lsh/z3;->e:Lkotlin/jvm/internal/a0;

    iput-object p6, p0, Lsh/z3;->f:Lpc/l;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 9

    iget-object v0, p0, Lsh/z3;->e:Lkotlin/jvm/internal/a0;

    iget-object v1, p0, Lsh/z3;->d:Ljava/lang/Object;

    iget-object v2, p0, Lsh/z3;->b:Lsh/p3;

    const/4 v3, 0x0

    :try_start_7
    iget-object v4, p0, Lsh/z3;->a:Ljava/lang/ref/WeakReference;

    if-eqz v4, :cond_1c

    invoke-virtual {v4}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/Activity;

    if-eqz v4, :cond_7d

    invoke-virtual {v4}, Landroid/app/Activity;->isFinishing()Z

    move-result v4

    if-nez v4, :cond_7d

    goto :goto_1c

    :catch_1a
    move-exception v0

    goto :goto_7e

    :cond_1c
    :goto_1c
    iget-object v4, p0, Lsh/z3;->c:Lkotlin/jvm/internal/a0;

    iget-object v4, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v4, Lcc/j;

    iput-object v4, v2, Lsh/p3;->n:Lcc/j;

    iget-object v5, v2, Lsh/p3;->q:Lsh/k3;

    iget-object v6, v4, Lcc/j;->a:Ljava/lang/Object;

    check-cast v6, Lng/c;

    iget-object v4, v4, Lcc/j;->b:Ljava/lang/Object;

    check-cast v4, Lng/e;

    iget-object v7, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v7, Ljava/util/List;

    invoke-virtual {v5, v6, v4, v1, v7}, Lsh/k3;->h(Lng/c;Lng/e;Ljava/lang/Object;Ljava/util/List;)V
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_35} :catch_1a

    if-eqz v1, :cond_7d

    iget-object v4, p0, Lsh/z3;->f:Lpc/l;

    if-eqz v4, :cond_7d

    :try_start_3b
    iget-object v0, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7d

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object v0, v2, Lsh/p3;->a:Landroid/app/Activity;

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    if-eqz v0, :cond_5a

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    goto :goto_5b

    :cond_5a
    move-object v2, v3

    :goto_5b
    new-instance v0, Lsh/a4;

    invoke-direct {v0, v2, v4, v1}, Lsh/a4;-><init>(Ljava/lang/ref/WeakReference;Lpc/l;Ljava/lang/Object;)V

    const-wide/16 v1, 0x0

    cmp-long v4, v5, v1

    if-gtz v4, :cond_72

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_72
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_7d
    .catch Ljava/lang/Exception; {:try_start_3b .. :try_end_7d} :catch_1a

    :cond_7d
    return-void

    :goto_7e
    invoke-static {v0, v3}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
