###### Class h3.a (h3.a)
.class public final Lh3/a;
.super Ljava/lang/Object;

# interfaces
.implements Lh3/n;


# instance fields
.field public final a:Landroidx/lifecycle/k;

.field public final b:Lzc/j1;


# direct methods
.method public constructor <init>(Landroidx/lifecycle/k;Lzc/j1;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh3/a;->a:Landroidx/lifecycle/k;

    iput-object p2, p0, Lh3/a;->b:Lzc/j1;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 2

    iget-object v0, p0, Lh3/a;->a:Landroidx/lifecycle/k;

    invoke-virtual {v0, p0}, Landroidx/lifecycle/k;->c(Landroidx/lifecycle/q;)V

    return-void
.end method

.method public final synthetic b()V
    .registers 1

    return-void
.end method

.method public final c()V
    .registers 3

    iget-object v0, p0, Lh3/a;->b:Lzc/j1;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lzc/j1;->a(Ljava/util/concurrent/CancellationException;)V

    return-void
.end method

.method public final synthetic g()V
    .registers 1

    return-void
.end method

.method public final synthetic i()V
    .registers 1

    return-void
.end method

.method public final synthetic onStart()V
    .registers 1

    return-void
.end method

.method public final start()V
    .registers 2

    iget-object v0, p0, Lh3/a;->a:Landroidx/lifecycle/k;

    invoke-virtual {v0, p0}, Landroidx/lifecycle/k;->a(Landroidx/lifecycle/q;)V

    return-void
.end method
