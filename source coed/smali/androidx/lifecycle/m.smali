###### Class androidx.lifecycle.m (androidx.lifecycle.m)
.class public final Landroidx/lifecycle/m;
.super Lic/i;

# interfaces
.implements Lpc/p;


# annotations
.annotation runtime Lic/e;
    c = "androidx.lifecycle.LifecycleCoroutineScopeImpl$register$1"
    f = "Lifecycle.kt"
    l = {}
    m = "invokeSuspend"
.end annotation


# instance fields
.field public synthetic a:Ljava/lang/Object;

.field public final synthetic b:Landroidx/lifecycle/n;


# direct methods
.method public constructor <init>(Landroidx/lifecycle/n;Lgc/d;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/lifecycle/n;",
            "Lgc/d<",
            "-",
            "Landroidx/lifecycle/m;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Landroidx/lifecycle/m;->b:Landroidx/lifecycle/n;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lic/i;-><init>(ILgc/d;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lgc/d;)Lgc/d;
    .registers 5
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

    new-instance v0, Landroidx/lifecycle/m;

    iget-object v1, p0, Landroidx/lifecycle/m;->b:Landroidx/lifecycle/n;

    invoke-direct {v0, v1, p2}, Landroidx/lifecycle/m;-><init>(Landroidx/lifecycle/n;Lgc/d;)V

    iput-object p1, v0, Landroidx/lifecycle/m;->a:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lzc/c0;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, Landroidx/lifecycle/m;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, Landroidx/lifecycle/m;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, Landroidx/lifecycle/m;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object p1, p0, Landroidx/lifecycle/m;->a:Ljava/lang/Object;

    check-cast p1, Lzc/c0;

    iget-object v0, p0, Landroidx/lifecycle/m;->b:Landroidx/lifecycle/n;

    iget-object v1, v0, Landroidx/lifecycle/n;->a:Landroidx/lifecycle/k;

    invoke-virtual {v1}, Landroidx/lifecycle/k;->b()Landroidx/lifecycle/k$b;

    move-result-object v2

    sget-object v3, Landroidx/lifecycle/k$b;->b:Landroidx/lifecycle/k$b;

    invoke-virtual {v2, v3}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v2

    if-ltz v2, :cond_1b

    invoke-virtual {v1, v0}, Landroidx/lifecycle/k;->a(Landroidx/lifecycle/q;)V

    goto :goto_2d

    :cond_1b
    invoke-interface {p1}, Lzc/c0;->getCoroutineContext()Lgc/f;

    move-result-object p1

    sget-object v0, Lzc/j1$a;->a:Lzc/j1$a;

    invoke-interface {p1, v0}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object p1

    check-cast p1, Lzc/j1;

    if-eqz p1, :cond_2d

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lzc/j1;->a(Ljava/util/concurrent/CancellationException;)V

    :cond_2d
    :goto_2d
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
