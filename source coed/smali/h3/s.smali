###### Class h3.s (h3.s)
.class public final Lh3/s;
.super Ljava/lang/Object;

# interfaces
.implements Lh3/n;


# instance fields
.field public final a:Ly2/f;

.field public final b:Lh3/g;

.field public final c:Lj3/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj3/c<",
            "*>;"
        }
    .end annotation
.end field

.field public final d:Landroidx/lifecycle/k;

.field public final e:Lzc/j1;


# direct methods
.method public constructor <init>(Ly2/f;Lh3/g;Lj3/c;Landroidx/lifecycle/k;Lzc/j1;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh3/s;->a:Ly2/f;

    iput-object p2, p0, Lh3/s;->b:Lh3/g;

    iput-object p3, p0, Lh3/s;->c:Lj3/c;

    iput-object p4, p0, Lh3/s;->d:Landroidx/lifecycle/k;

    iput-object p5, p0, Lh3/s;->e:Lzc/j1;

    return-void
.end method


# virtual methods
.method public final synthetic a()V
    .registers 1

    return-void
.end method

.method public final synthetic b()V
    .registers 1

    return-void
.end method

.method public final c()V
    .registers 2

    iget-object v0, p0, Lh3/s;->c:Lj3/c;

    invoke-interface {v0}, Lj3/c;->f()Landroid/widget/ImageView;

    move-result-object v0

    invoke-static {v0}, Lm3/j;->c(Landroid/view/View;)Lh3/t;

    move-result-object v0

    invoke-virtual {v0}, Lh3/t;->a()V

    return-void
.end method

.method public final g()V
    .registers 6

    iget-object v0, p0, Lh3/s;->c:Lj3/c;

    invoke-interface {v0}, Lj3/c;->f()Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_d

    return-void

    :cond_d
    invoke-interface {v0}, Lj3/c;->f()Landroid/widget/ImageView;

    move-result-object v0

    invoke-static {v0}, Lm3/j;->c(Landroid/view/View;)Lh3/t;

    move-result-object v0

    iget-object v1, v0, Lh3/t;->d:Lh3/s;

    if-eqz v1, :cond_2f

    iget-object v2, v1, Lh3/s;->d:Landroidx/lifecycle/k;

    iget-object v3, v1, Lh3/s;->e:Lzc/j1;

    const/4 v4, 0x0

    invoke-interface {v3, v4}, Lzc/j1;->a(Ljava/util/concurrent/CancellationException;)V

    iget-object v3, v1, Lh3/s;->c:Lj3/c;

    instance-of v4, v3, Landroidx/lifecycle/q;

    if-eqz v4, :cond_2c

    check-cast v3, Landroidx/lifecycle/q;

    invoke-virtual {v2, v3}, Landroidx/lifecycle/k;->c(Landroidx/lifecycle/q;)V

    :cond_2c
    invoke-virtual {v2, v1}, Landroidx/lifecycle/k;->c(Landroidx/lifecycle/q;)V

    :cond_2f
    iput-object p0, v0, Lh3/t;->d:Lh3/s;

    new-instance v0, Ljava/util/concurrent/CancellationException;

    const-string v1, "\'ViewTarget.view\' must be attached to a window."

    invoke-direct {v0, v1}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    throw v0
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
    .registers 6

    iget-object v0, p0, Lh3/s;->d:Landroidx/lifecycle/k;

    invoke-virtual {v0, p0}, Landroidx/lifecycle/k;->a(Landroidx/lifecycle/q;)V

    iget-object v1, p0, Lh3/s;->c:Lj3/c;

    instance-of v2, v1, Landroidx/lifecycle/q;

    if-eqz v2, :cond_14

    move-object v2, v1

    check-cast v2, Landroidx/lifecycle/q;

    invoke-virtual {v0, v2}, Landroidx/lifecycle/k;->c(Landroidx/lifecycle/q;)V

    invoke-virtual {v0, v2}, Landroidx/lifecycle/k;->a(Landroidx/lifecycle/q;)V

    :cond_14
    invoke-interface {v1}, Lj3/c;->f()Landroid/widget/ImageView;

    move-result-object v0

    invoke-static {v0}, Lm3/j;->c(Landroid/view/View;)Lh3/t;

    move-result-object v0

    iget-object v1, v0, Lh3/t;->d:Lh3/s;

    if-eqz v1, :cond_36

    iget-object v2, v1, Lh3/s;->d:Landroidx/lifecycle/k;

    iget-object v3, v1, Lh3/s;->e:Lzc/j1;

    const/4 v4, 0x0

    invoke-interface {v3, v4}, Lzc/j1;->a(Ljava/util/concurrent/CancellationException;)V

    iget-object v3, v1, Lh3/s;->c:Lj3/c;

    instance-of v4, v3, Landroidx/lifecycle/q;

    if-eqz v4, :cond_33

    check-cast v3, Landroidx/lifecycle/q;

    invoke-virtual {v2, v3}, Landroidx/lifecycle/k;->c(Landroidx/lifecycle/q;)V

    :cond_33
    invoke-virtual {v2, v1}, Landroidx/lifecycle/k;->c(Landroidx/lifecycle/q;)V

    :cond_36
    iput-object p0, v0, Lh3/t;->d:Lh3/s;

    return-void
.end method
