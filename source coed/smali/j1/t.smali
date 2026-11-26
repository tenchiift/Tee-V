###### Class j1.t (j1.t)
.class public final Lj1/t;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/lifecycle/h;
.implements Ly1/e;
.implements Landroidx/lifecycle/x0;


# instance fields
.field public final a:Landroidx/fragment/app/c;

.field public final b:Landroidx/lifecycle/w0;

.field public final c:Lcom/applovin/impl/adview/r;

.field public d:Landroidx/lifecycle/t;

.field public e:Ly1/d;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/c;Landroidx/lifecycle/w0;Lcom/applovin/impl/adview/r;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lj1/t;->d:Landroidx/lifecycle/t;

    iput-object v0, p0, Lj1/t;->e:Ly1/d;

    iput-object p1, p0, Lj1/t;->a:Landroidx/fragment/app/c;

    iput-object p2, p0, Lj1/t;->b:Landroidx/lifecycle/w0;

    iput-object p3, p0, Lj1/t;->c:Lcom/applovin/impl/adview/r;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/lifecycle/k$a;)V
    .registers 3

    iget-object v0, p0, Lj1/t;->d:Landroidx/lifecycle/t;

    invoke-virtual {v0, p1}, Landroidx/lifecycle/t;->f(Landroidx/lifecycle/k$a;)V

    return-void
.end method

.method public final b()V
    .registers 2

    iget-object v0, p0, Lj1/t;->d:Landroidx/lifecycle/t;

    if-nez v0, :cond_1a

    new-instance v0, Landroidx/lifecycle/t;

    invoke-direct {v0, p0}, Landroidx/lifecycle/t;-><init>(Landroidx/lifecycle/r;)V

    iput-object v0, p0, Lj1/t;->d:Landroidx/lifecycle/t;

    new-instance v0, Ly1/d;

    invoke-direct {v0, p0}, Ly1/d;-><init>(Ly1/e;)V

    iput-object v0, p0, Lj1/t;->e:Ly1/d;

    invoke-virtual {v0}, Ly1/d;->a()V

    iget-object v0, p0, Lj1/t;->c:Lcom/applovin/impl/adview/r;

    invoke-virtual {v0}, Lcom/applovin/impl/adview/r;->run()V

    :cond_1a
    return-void
.end method

.method public final getDefaultViewModelCreationExtras()Lm1/a;
    .registers 5

    iget-object v0, p0, Lj1/t;->a:Landroidx/fragment/app/c;

    invoke-virtual {v0}, Landroidx/fragment/app/c;->L()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    :goto_a
    instance-of v2, v1, Landroid/content/ContextWrapper;

    if-eqz v2, :cond_1c

    instance-of v2, v1, Landroid/app/Application;

    if-eqz v2, :cond_15

    check-cast v1, Landroid/app/Application;

    goto :goto_1d

    :cond_15
    check-cast v1, Landroid/content/ContextWrapper;

    invoke-virtual {v1}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    goto :goto_a

    :cond_1c
    const/4 v1, 0x0

    :goto_1d
    new-instance v2, Lm1/b;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lm1/b;-><init>(I)V

    if-eqz v1, :cond_2a

    sget-object v3, Landroidx/lifecycle/q0;->a:Landroidx/lifecycle/q0;

    invoke-virtual {v2, v3, v1}, Lm1/b;->a(Lm1/a$b;Ljava/lang/Object;)V

    :cond_2a
    sget-object v1, Landroidx/lifecycle/i0;->a:Landroidx/lifecycle/i0$b;

    invoke-virtual {v2, v1, v0}, Lm1/b;->a(Lm1/a$b;Ljava/lang/Object;)V

    sget-object v1, Landroidx/lifecycle/i0;->b:Landroidx/lifecycle/i0$c;

    invoke-virtual {v2, v1, p0}, Lm1/b;->a(Lm1/a$b;Ljava/lang/Object;)V

    iget-object v0, v0, Landroidx/fragment/app/c;->f:Landroid/os/Bundle;

    if-eqz v0, :cond_3d

    sget-object v1, Landroidx/lifecycle/i0;->c:Landroidx/lifecycle/i0$a;

    invoke-virtual {v2, v1, v0}, Lm1/b;->a(Lm1/a$b;Ljava/lang/Object;)V

    :cond_3d
    return-object v2
.end method

.method public final getLifecycle()Landroidx/lifecycle/k;
    .registers 2

    invoke-virtual {p0}, Lj1/t;->b()V

    iget-object v0, p0, Lj1/t;->d:Landroidx/lifecycle/t;

    return-object v0
.end method

.method public final getSavedStateRegistry()Ly1/c;
    .registers 2

    invoke-virtual {p0}, Lj1/t;->b()V

    iget-object v0, p0, Lj1/t;->e:Ly1/d;

    iget-object v0, v0, Ly1/d;->b:Ly1/c;

    return-object v0
.end method

.method public final getViewModelStore()Landroidx/lifecycle/w0;
    .registers 2

    invoke-virtual {p0}, Lj1/t;->b()V

    iget-object v0, p0, Lj1/t;->b:Landroidx/lifecycle/w0;

    return-object v0
.end method
