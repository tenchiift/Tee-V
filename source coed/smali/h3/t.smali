###### Class h3.t (h3.t)
.class public final Lh3/t;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# instance fields
.field public final a:Landroid/view/View;

.field public b:Lh3/r;

.field public c:Lzc/z1;

.field public d:Lh3/s;

.field public e:Z


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh3/t;->a:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final declared-synchronized a()V
    .registers 6

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lh3/t;->c:Lzc/z1;

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    invoke-virtual {v0, v1}, Lzc/p1;->a(Ljava/util/concurrent/CancellationException;)V

    goto :goto_c

    :catchall_a
    move-exception v0

    goto :goto_26

    :cond_c
    :goto_c
    sget-object v0, Lzc/b1;->a:Lzc/b1;

    sget-object v2, Lzc/r0;->a:Lgd/c;

    sget-object v2, Led/r;->a:Lad/g;

    invoke-virtual {v2}, Lad/g;->T()Lad/g;

    move-result-object v2

    new-instance v3, Lh3/t$a;

    invoke-direct {v3, p0, v1}, Lh3/t$a;-><init>(Lh3/t;Lgc/d;)V

    const/4 v4, 0x2

    invoke-static {v0, v2, v3, v4}, Lzc/f;->b(Lzc/c0;Lgc/f;Lpc/p;I)Lzc/z1;

    move-result-object v0

    iput-object v0, p0, Lh3/t;->c:Lzc/z1;

    iput-object v1, p0, Lh3/t;->b:Lh3/r;
    :try_end_24
    .catchall {:try_start_1 .. :try_end_24} :catchall_a

    monitor-exit p0

    return-void

    :goto_26
    :try_start_26
    monitor-exit p0
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_a

    throw v0
.end method

.method public final declared-synchronized b(Lzc/k0;)Lh3/r;
    .registers 5

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lh3/t;->b:Lh3/r;

    if-eqz v0, :cond_20

    sget-object v1, Lm3/j;->a:[Landroid/graphics/Bitmap$Config;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20

    iget-boolean v1, p0, Lh3/t;->e:Z

    if-eqz v1, :cond_20

    const/4 p1, 0x0

    iput-boolean p1, p0, Lh3/t;->e:Z
    :try_end_1c
    .catchall {:try_start_1 .. :try_end_1c} :catchall_1e

    monitor-exit p0

    return-object v0

    :catchall_1e
    move-exception p1

    goto :goto_35

    :cond_20
    :try_start_20
    iget-object v0, p0, Lh3/t;->c:Lzc/z1;

    const/4 v1, 0x0

    if-eqz v0, :cond_28

    invoke-virtual {v0, v1}, Lzc/p1;->a(Ljava/util/concurrent/CancellationException;)V

    :cond_28
    iput-object v1, p0, Lh3/t;->c:Lzc/z1;

    new-instance v0, Lh3/r;

    iget-object v1, p0, Lh3/t;->a:Landroid/view/View;

    invoke-direct {v0, v1, p1}, Lh3/r;-><init>(Landroid/view/View;Lzc/k0;)V

    iput-object v0, p0, Lh3/t;->b:Lh3/r;
    :try_end_33
    .catchall {:try_start_20 .. :try_end_33} :catchall_1e

    monitor-exit p0

    return-object v0

    :goto_35
    :try_start_35
    monitor-exit p0
    :try_end_36
    .catchall {:try_start_35 .. :try_end_36} :catchall_1e

    throw p1
.end method

.method public final onViewAttachedToWindow(Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, Lh3/t;->d:Lh3/s;

    if-nez p1, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lh3/t;->e:Z

    iget-object v0, p1, Lh3/s;->a:Ly2/f;

    iget-object p1, p1, Lh3/s;->b:Lh3/g;

    invoke-virtual {v0, p1}, Ly2/f;->a(Lh3/g;)Lh3/d;

    return-void
.end method

.method public final onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 5

    iget-object p1, p0, Lh3/t;->d:Lh3/s;

    if-eqz p1, :cond_1a

    iget-object v0, p1, Lh3/s;->d:Landroidx/lifecycle/k;

    iget-object v1, p1, Lh3/s;->e:Lzc/j1;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Lzc/j1;->a(Ljava/util/concurrent/CancellationException;)V

    iget-object v1, p1, Lh3/s;->c:Lj3/c;

    instance-of v2, v1, Landroidx/lifecycle/q;

    if-eqz v2, :cond_17

    check-cast v1, Landroidx/lifecycle/q;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/k;->c(Landroidx/lifecycle/q;)V

    :cond_17
    invoke-virtual {v0, p1}, Landroidx/lifecycle/k;->c(Landroidx/lifecycle/q;)V

    :cond_1a
    return-void
.end method

###### Class h3.t.a (h3.t$a)
.class public final Lh3/t$a;
.super Lic/i;

# interfaces
.implements Lpc/p;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lic/i;",
        "Lpc/p<",
        "Lzc/c0;",
        "Lgc/d<",
        "-",
        "Lcc/r;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lic/e;
    c = "coil.request.ViewTargetRequestManager$dispose$1"
    f = "ViewTargetRequestManager.kt"
    l = {}
    m = "invokeSuspend"
.end annotation


# instance fields
.field public final synthetic a:Lh3/t;


# direct methods
.method public constructor <init>(Lh3/t;Lgc/d;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lh3/t;",
            "Lgc/d<",
            "-",
            "Lh3/t$a;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lh3/t$a;->a:Lh3/t;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lic/i;-><init>(ILgc/d;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lgc/d;)Lgc/d;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lgc/d<",
            "*>;)",
            "Lgc/d<",
            "Lcc/r;",
            ">;"
        }
    .end annotation

    new-instance p1, Lh3/t$a;

    iget-object v0, p0, Lh3/t$a;->a:Lh3/t;

    invoke-direct {p1, v0, p2}, Lh3/t$a;-><init>(Lh3/t;Lgc/d;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lzc/c0;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, Lh3/t$a;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, Lh3/t$a;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, Lh3/t$a;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object p1, p0, Lh3/t$a;->a:Lh3/t;

    iget-object v0, p1, Lh3/t;->d:Lh3/s;

    const/4 v1, 0x0

    if-eqz v0, :cond_1f

    iget-object v2, v0, Lh3/s;->d:Landroidx/lifecycle/k;

    iget-object v3, v0, Lh3/s;->e:Lzc/j1;

    invoke-interface {v3, v1}, Lzc/j1;->a(Ljava/util/concurrent/CancellationException;)V

    iget-object v3, v0, Lh3/s;->c:Lj3/c;

    instance-of v4, v3, Landroidx/lifecycle/q;

    if-eqz v4, :cond_1c

    check-cast v3, Landroidx/lifecycle/q;

    invoke-virtual {v2, v3}, Landroidx/lifecycle/k;->c(Landroidx/lifecycle/q;)V

    :cond_1c
    invoke-virtual {v2, v0}, Landroidx/lifecycle/k;->c(Landroidx/lifecycle/q;)V

    :cond_1f
    iput-object v1, p1, Lh3/t;->d:Lh3/s;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
