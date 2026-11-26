###### Class androidx.lifecycle.n (androidx.lifecycle.n)
.class public final Landroidx/lifecycle/n;
.super Landroidx/lifecycle/l;

# interfaces
.implements Landroidx/lifecycle/p;


# instance fields
.field public final a:Landroidx/lifecycle/k;

.field public final b:Lgc/f;


# direct methods
.method public constructor <init>(Landroidx/lifecycle/k;Lgc/f;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/lifecycle/n;->a:Landroidx/lifecycle/k;

    iput-object p2, p0, Landroidx/lifecycle/n;->b:Lgc/f;

    invoke-virtual {p1}, Landroidx/lifecycle/k;->b()Landroidx/lifecycle/k$b;

    move-result-object p1

    sget-object v0, Landroidx/lifecycle/k$b;->a:Landroidx/lifecycle/k$b;

    if-ne p1, v0, :cond_1d

    sget-object p1, Lzc/j1$a;->a:Lzc/j1$a;

    invoke-interface {p2, p1}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object p1

    check-cast p1, Lzc/j1;

    if-eqz p1, :cond_1d

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Lzc/j1;->a(Ljava/util/concurrent/CancellationException;)V

    :cond_1d
    return-void
.end method


# virtual methods
.method public final getCoroutineContext()Lgc/f;
    .registers 2

    iget-object v0, p0, Landroidx/lifecycle/n;->b:Lgc/f;

    return-object v0
.end method

.method public final onStateChanged(Landroidx/lifecycle/r;Landroidx/lifecycle/k$a;)V
    .registers 4

    iget-object p1, p0, Landroidx/lifecycle/n;->a:Landroidx/lifecycle/k;

    invoke-virtual {p1}, Landroidx/lifecycle/k;->b()Landroidx/lifecycle/k$b;

    move-result-object p2

    sget-object v0, Landroidx/lifecycle/k$b;->a:Landroidx/lifecycle/k$b;

    invoke-virtual {p2, v0}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result p2

    if-gtz p2, :cond_21

    invoke-virtual {p1, p0}, Landroidx/lifecycle/k;->c(Landroidx/lifecycle/q;)V

    sget-object p1, Lzc/j1$a;->a:Lzc/j1$a;

    iget-object p2, p0, Landroidx/lifecycle/n;->b:Lgc/f;

    invoke-interface {p2, p1}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object p1

    check-cast p1, Lzc/j1;

    if-eqz p1, :cond_21

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Lzc/j1;->a(Ljava/util/concurrent/CancellationException;)V

    :cond_21
    return-void
.end method
