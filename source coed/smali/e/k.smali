###### Class e.k (e.k)
.class public Le/k;
.super Landroid/app/Dialog;

# interfaces
.implements Landroidx/lifecycle/r;
.implements Le/x;
.implements Ly1/e;


# instance fields
.field public a:Landroidx/lifecycle/t;

.field public final b:Ly1/d;

.field public final c:Le/u;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 4

    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    new-instance p1, Ly1/d;

    invoke-direct {p1, p0}, Ly1/d;-><init>(Ly1/e;)V

    iput-object p1, p0, Le/k;->b:Ly1/d;

    new-instance p1, Le/u;

    new-instance p2, Lah/a5;

    const/4 v0, 0x7

    invoke-direct {p2, p0, v0}, Lah/a5;-><init>(Ljava/lang/Object;I)V

    invoke-direct {p1, p2}, Le/u;-><init>(Ljava/lang/Runnable;)V

    iput-object p1, p0, Le/k;->c:Le/u;

    return-void
.end method

.method public static a(Le/k;)V
    .registers 1

    invoke-super {p0}, Landroid/app/Dialog;->onBackPressed()V

    return-void
.end method


# virtual methods
.method public addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .registers 3

    invoke-virtual {p0}, Le/k;->b()V

    invoke-super {p0, p1, p2}, Landroid/app/Dialog;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public final b()V
    .registers 3

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0a1323

    invoke-virtual {v0, v1, p0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0a1324

    invoke-virtual {v0, v1, p0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0a1325

    invoke-virtual {v0, v1, p0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    return-void
.end method

.method public final getLifecycle()Landroidx/lifecycle/k;
    .registers 2

    iget-object v0, p0, Le/k;->a:Landroidx/lifecycle/t;

    if-nez v0, :cond_b

    new-instance v0, Landroidx/lifecycle/t;

    invoke-direct {v0, p0}, Landroidx/lifecycle/t;-><init>(Landroidx/lifecycle/r;)V

    iput-object v0, p0, Le/k;->a:Landroidx/lifecycle/t;

    :cond_b
    return-object v0
.end method

.method public final getOnBackPressedDispatcher()Le/u;
    .registers 2

    iget-object v0, p0, Le/k;->c:Le/u;

    return-object v0
.end method

.method public final getSavedStateRegistry()Ly1/c;
    .registers 2

    iget-object v0, p0, Le/k;->b:Ly1/d;

    iget-object v0, v0, Ly1/d;->b:Ly1/c;

    return-object v0
.end method

.method public final onBackPressed()V
    .registers 2

    iget-object v0, p0, Le/k;->c:Le/u;

    invoke-virtual {v0}, Le/u;->c()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 4

    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_16

    invoke-virtual {p0}, Landroid/app/Dialog;->getOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object v0

    iget-object v1, p0, Le/k;->c:Le/u;

    iput-object v0, v1, Le/u;->e:Landroid/window/OnBackInvokedDispatcher;

    iget-boolean v0, v1, Le/u;->g:Z

    invoke-virtual {v1, v0}, Le/u;->d(Z)V

    :cond_16
    iget-object v0, p0, Le/k;->b:Ly1/d;

    invoke-virtual {v0, p1}, Ly1/d;->b(Landroid/os/Bundle;)V

    iget-object p1, p0, Le/k;->a:Landroidx/lifecycle/t;

    if-nez p1, :cond_26

    new-instance p1, Landroidx/lifecycle/t;

    invoke-direct {p1, p0}, Landroidx/lifecycle/t;-><init>(Landroidx/lifecycle/r;)V

    iput-object p1, p0, Le/k;->a:Landroidx/lifecycle/t;

    :cond_26
    sget-object v0, Landroidx/lifecycle/k$a;->ON_CREATE:Landroidx/lifecycle/k$a;

    invoke-virtual {p1, v0}, Landroidx/lifecycle/t;->f(Landroidx/lifecycle/k$a;)V

    return-void
.end method

.method public final onSaveInstanceState()Landroid/os/Bundle;
    .registers 3

    invoke-super {p0}, Landroid/app/Dialog;->onSaveInstanceState()Landroid/os/Bundle;

    move-result-object v0

    iget-object v1, p0, Le/k;->b:Ly1/d;

    invoke-virtual {v1, v0}, Ly1/d;->c(Landroid/os/Bundle;)V

    return-object v0
.end method

.method public final onStart()V
    .registers 3

    invoke-super {p0}, Landroid/app/Dialog;->onStart()V

    iget-object v0, p0, Le/k;->a:Landroidx/lifecycle/t;

    if-nez v0, :cond_e

    new-instance v0, Landroidx/lifecycle/t;

    invoke-direct {v0, p0}, Landroidx/lifecycle/t;-><init>(Landroidx/lifecycle/r;)V

    iput-object v0, p0, Le/k;->a:Landroidx/lifecycle/t;

    :cond_e
    sget-object v1, Landroidx/lifecycle/k$a;->ON_RESUME:Landroidx/lifecycle/k$a;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/t;->f(Landroidx/lifecycle/k$a;)V

    return-void
.end method

.method public onStop()V
    .registers 3

    iget-object v0, p0, Le/k;->a:Landroidx/lifecycle/t;

    if-nez v0, :cond_b

    new-instance v0, Landroidx/lifecycle/t;

    invoke-direct {v0, p0}, Landroidx/lifecycle/t;-><init>(Landroidx/lifecycle/r;)V

    iput-object v0, p0, Le/k;->a:Landroidx/lifecycle/t;

    :cond_b
    sget-object v1, Landroidx/lifecycle/k$a;->ON_DESTROY:Landroidx/lifecycle/k$a;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/t;->f(Landroidx/lifecycle/k$a;)V

    const/4 v0, 0x0

    iput-object v0, p0, Le/k;->a:Landroidx/lifecycle/t;

    invoke-super {p0}, Landroid/app/Dialog;->onStop()V

    return-void
.end method

.method public setContentView(I)V
    .registers 2

    invoke-virtual {p0}, Le/k;->b()V

    invoke-super {p0, p1}, Landroid/app/Dialog;->setContentView(I)V

    return-void
.end method

.method public setContentView(Landroid/view/View;)V
    .registers 2

    invoke-virtual {p0}, Le/k;->b()V

    invoke-super {p0, p1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method public setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .registers 3

    invoke-virtual {p0}, Le/k;->b()V

    invoke-super {p0, p1, p2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
