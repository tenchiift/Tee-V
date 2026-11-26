###### Class androidx.fragment.app.FragmentActivity (androidx.fragment.app.FragmentActivity)
.class public Landroidx/fragment/app/FragmentActivity;
.super Landroidx/activity/ComponentActivity;

# interfaces
.implements Lh0/a$c;
.implements Lh0/a$d;


# static fields
.field public static final synthetic f:I


# instance fields
.field public final a:Lj1/g;

.field public final b:Landroidx/lifecycle/t;

.field public c:Z

.field public d:Z

.field public e:Z


# direct methods
.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Landroidx/activity/ComponentActivity;-><init>()V

    new-instance v0, Landroidx/fragment/app/FragmentActivity$a;

    invoke-direct {v0, p0}, Landroidx/fragment/app/FragmentActivity$a;-><init>(Landroidx/fragment/app/FragmentActivity;)V

    new-instance v1, Lj1/g;

    invoke-direct {v1, v0}, Lj1/g;-><init>(Landroidx/fragment/app/FragmentActivity$a;)V

    iput-object v1, p0, Landroidx/fragment/app/FragmentActivity;->a:Lj1/g;

    new-instance v0, Landroidx/lifecycle/t;

    invoke-direct {v0, p0}, Landroidx/lifecycle/t;-><init>(Landroidx/lifecycle/r;)V

    iput-object v0, p0, Landroidx/fragment/app/FragmentActivity;->b:Landroidx/lifecycle/t;

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/FragmentActivity;->e:Z

    invoke-virtual {p0}, Landroidx/activity/ComponentActivity;->getSavedStateRegistry()Ly1/c;

    move-result-object v0

    new-instance v1, Lj1/c;

    invoke-direct {v1, p0}, Lj1/c;-><init>(Landroidx/fragment/app/FragmentActivity;)V

    const-string v2, "android:support:lifecycle"

    invoke-virtual {v0, v2, v1}, Ly1/c;->c(Ljava/lang/String;Ly1/c$b;)V

    new-instance v0, Lj1/d;

    invoke-direct {v0, p0}, Lj1/d;-><init>(Landroidx/fragment/app/FragmentActivity;)V

    invoke-virtual {p0, v0}, Landroidx/activity/ComponentActivity;->addOnConfigurationChangedListener(Ls0/b;)V

    new-instance v0, Lj1/e;

    invoke-direct {v0, p0}, Lj1/e;-><init>(Landroidx/fragment/app/FragmentActivity;)V

    invoke-virtual {p0, v0}, Landroidx/activity/ComponentActivity;->addOnNewIntentListener(Ls0/b;)V

    new-instance v0, Lj1/f;

    invoke-direct {v0, p0}, Lj1/f;-><init>(Landroidx/fragment/app/FragmentActivity;)V

    invoke-virtual {p0, v0}, Landroidx/activity/ComponentActivity;->addOnContextAvailableListener(Lf/b;)V

    return-void
.end method

.method public static h(Landroidx/fragment/app/FragmentManager;)Z
    .registers 8

    iget-object p0, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    invoke-virtual {p0}, Lj1/s;->f()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_b
    :goto_b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_66

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/c;

    if-nez v1, :cond_1a

    goto :goto_b

    :cond_1a
    iget-object v2, v1, Landroidx/fragment/app/c;->u:Lj1/h;

    if-nez v2, :cond_20

    const/4 v2, 0x0

    goto :goto_24

    :cond_20
    invoke-virtual {v2}, Lj1/h;->t()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    :goto_24
    if-eqz v2, :cond_2f

    invoke-virtual {v1}, Landroidx/fragment/app/c;->i()Landroidx/fragment/app/FragmentManager;

    move-result-object v2

    invoke-static {v2}, Landroidx/fragment/app/FragmentActivity;->h(Landroidx/fragment/app/FragmentManager;)Z

    move-result v2

    or-int/2addr v0, v2

    :cond_2f
    iget-object v2, v1, Landroidx/fragment/app/c;->P:Lj1/t;

    const-string v3, "setCurrentState"

    sget-object v4, Landroidx/lifecycle/k$b;->c:Landroidx/lifecycle/k$b;

    const/4 v5, 0x1

    sget-object v6, Landroidx/lifecycle/k$b;->d:Landroidx/lifecycle/k$b;

    if-eqz v2, :cond_52

    invoke-virtual {v2}, Lj1/t;->b()V

    iget-object v2, v2, Lj1/t;->d:Landroidx/lifecycle/t;

    iget-object v2, v2, Landroidx/lifecycle/t;->d:Landroidx/lifecycle/k$b;

    invoke-virtual {v2, v6}, Landroidx/lifecycle/k$b;->a(Landroidx/lifecycle/k$b;)Z

    move-result v2

    if-eqz v2, :cond_52

    iget-object v0, v1, Landroidx/fragment/app/c;->P:Lj1/t;

    iget-object v0, v0, Lj1/t;->d:Landroidx/lifecycle/t;

    invoke-virtual {v0, v3}, Landroidx/lifecycle/t;->e(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Landroidx/lifecycle/t;->g(Landroidx/lifecycle/k$b;)V

    const/4 v0, 0x1

    :cond_52
    iget-object v2, v1, Landroidx/fragment/app/c;->O:Landroidx/lifecycle/t;

    iget-object v2, v2, Landroidx/lifecycle/t;->d:Landroidx/lifecycle/k$b;

    invoke-virtual {v2, v6}, Landroidx/lifecycle/k$b;->a(Landroidx/lifecycle/k$b;)Z

    move-result v2

    if-eqz v2, :cond_b

    iget-object v0, v1, Landroidx/fragment/app/c;->O:Landroidx/lifecycle/t;

    invoke-virtual {v0, v3}, Landroidx/lifecycle/t;->e(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Landroidx/lifecycle/t;->g(Landroidx/lifecycle/k$b;)V

    const/4 v0, 0x1

    goto :goto_b

    :cond_66
    return v0
.end method


# virtual methods
.method public final dump(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 8

    invoke-super {p0, p1, p2, p3, p4}, Landroid/app/Activity;->dump(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    invoke-virtual {p0, p4}, Landroidx/core/app/ComponentActivity;->shouldDumpInternalState([Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    :cond_a
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, "Local FragmentActivity "

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, " State:"

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "mCreated="

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v1, p0, Landroidx/fragment/app/FragmentActivity;->c:Z

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Z)V

    const-string v1, " mResumed="

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v1, p0, Landroidx/fragment/app/FragmentActivity;->d:Z

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Z)V

    const-string v1, " mStopped="

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v1, p0, Landroidx/fragment/app/FragmentActivity;->e:Z

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Z)V

    invoke-virtual {p0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v1

    if-eqz v1, :cond_66

    new-instance v1, Ln1/a;

    invoke-interface {p0}, Landroidx/lifecycle/x0;->getViewModelStore()Landroidx/lifecycle/w0;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Ln1/a;-><init>(Landroidx/lifecycle/r;Landroidx/lifecycle/w0;)V

    invoke-virtual {v1, v0, p3}, Ln1/a;->s(Ljava/lang/String;Ljava/io/PrintWriter;)V

    :cond_66
    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity;->a:Lj1/g;

    iget-object v0, v0, Lj1/g;->a:Landroidx/fragment/app/FragmentActivity$a;

    iget-object v0, v0, Lj1/h;->d:Lj1/p;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroidx/fragment/app/FragmentManager;->w(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public final g()Lj1/p;
    .registers 2

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity;->a:Lj1/g;

    iget-object v0, v0, Lj1/g;->a:Landroidx/fragment/app/FragmentActivity$a;

    iget-object v0, v0, Lj1/h;->d:Lj1/p;

    return-object v0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .registers 5

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity;->a:Lj1/g;

    invoke-virtual {v0}, Lj1/g;->a()V

    invoke-super {p0, p1, p2, p3}, Landroidx/activity/ComponentActivity;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 4

    invoke-super {p0, p1}, Landroidx/activity/ComponentActivity;->onCreate(Landroid/os/Bundle;)V

    iget-object p1, p0, Landroidx/fragment/app/FragmentActivity;->b:Landroidx/lifecycle/t;

    sget-object v0, Landroidx/lifecycle/k$a;->ON_CREATE:Landroidx/lifecycle/k$a;

    invoke-virtual {p1, v0}, Landroidx/lifecycle/t;->f(Landroidx/lifecycle/k$a;)V

    iget-object p1, p0, Landroidx/fragment/app/FragmentActivity;->a:Lj1/g;

    iget-object p1, p1, Lj1/g;->a:Landroidx/fragment/app/FragmentActivity$a;

    iget-object p1, p1, Lj1/h;->d:Lj1/p;

    const/4 v0, 0x0

    iput-boolean v0, p1, Landroidx/fragment/app/FragmentManager;->G:Z

    iput-boolean v0, p1, Landroidx/fragment/app/FragmentManager;->H:Z

    iget-object v1, p1, Landroidx/fragment/app/FragmentManager;->N:Lj1/q;

    iput-boolean v0, v1, Lj1/q;->i:Z

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentManager;->u(I)V

    return-void
.end method

.method public final onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .registers 6

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity;->a:Lj1/g;

    iget-object v0, v0, Lj1/g;->a:Landroidx/fragment/app/FragmentActivity$a;

    iget-object v0, v0, Lj1/h;->d:Lj1/p;

    iget-object v0, v0, Landroidx/fragment/app/FragmentManager;->f:Lj1/i;

    invoke-virtual {v0, p1, p2, p3, p4}, Lj1/i;->onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_13

    invoke-super {p0, p1, p2, p3, p4}, Landroid/app/Activity;->onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_13
    return-object v0
.end method

.method public final onCreateView(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .registers 6

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity;->a:Lj1/g;

    iget-object v0, v0, Lj1/g;->a:Landroidx/fragment/app/FragmentActivity$a;

    iget-object v0, v0, Lj1/h;->d:Lj1/p;

    iget-object v0, v0, Landroidx/fragment/app/FragmentManager;->f:Lj1/i;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1, p2, p3}, Lj1/i;->onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_14

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onCreateView(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_14
    return-object v0
.end method

.method public onDestroy()V
    .registers 3

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity;->a:Lj1/g;

    iget-object v0, v0, Lj1/g;->a:Landroidx/fragment/app/FragmentActivity$a;

    iget-object v0, v0, Lj1/h;->d:Lj1/p;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->l()V

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity;->b:Landroidx/lifecycle/t;

    sget-object v1, Landroidx/lifecycle/k$a;->ON_DESTROY:Landroidx/lifecycle/k$a;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/t;->f(Landroidx/lifecycle/k$a;)V

    return-void
.end method

.method public onMenuItemSelected(ILandroid/view/MenuItem;)Z
    .registers 3

    invoke-super {p0, p1, p2}, Landroidx/activity/ComponentActivity;->onMenuItemSelected(ILandroid/view/MenuItem;)Z

    move-result p2

    if-eqz p2, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    const/4 p2, 0x6

    if-ne p1, p2, :cond_16

    iget-object p1, p0, Landroidx/fragment/app/FragmentActivity;->a:Lj1/g;

    iget-object p1, p1, Lj1/g;->a:Landroidx/fragment/app/FragmentActivity$a;

    iget-object p1, p1, Lj1/h;->d:Lj1/p;

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentManager;->j()Z

    move-result p1

    return p1

    :cond_16
    const/4 p1, 0x0

    return p1
.end method

.method public onPause()V
    .registers 3

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/fragment/app/FragmentActivity;->d:Z

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity;->a:Lj1/g;

    iget-object v0, v0, Lj1/g;->a:Landroidx/fragment/app/FragmentActivity$a;

    iget-object v0, v0, Lj1/h;->d:Lj1/p;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentManager;->u(I)V

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity;->b:Landroidx/lifecycle/t;

    sget-object v1, Landroidx/lifecycle/k$a;->ON_PAUSE:Landroidx/lifecycle/k$a;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/t;->f(Landroidx/lifecycle/k$a;)V

    return-void
.end method

.method public onPostResume()V
    .registers 4

    invoke-super {p0}, Landroid/app/Activity;->onPostResume()V

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity;->b:Landroidx/lifecycle/t;

    sget-object v1, Landroidx/lifecycle/k$a;->ON_RESUME:Landroidx/lifecycle/k$a;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/t;->f(Landroidx/lifecycle/k$a;)V

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity;->a:Lj1/g;

    iget-object v0, v0, Lj1/g;->a:Landroidx/fragment/app/FragmentActivity$a;

    iget-object v0, v0, Lj1/h;->d:Lj1/p;

    const/4 v1, 0x0

    iput-boolean v1, v0, Landroidx/fragment/app/FragmentManager;->G:Z

    iput-boolean v1, v0, Landroidx/fragment/app/FragmentManager;->H:Z

    iget-object v2, v0, Landroidx/fragment/app/FragmentManager;->N:Lj1/q;

    iput-boolean v1, v2, Lj1/q;->i:Z

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentManager;->u(I)V

    return-void
.end method

.method public final onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .registers 5

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity;->a:Lj1/g;

    invoke-virtual {v0}, Lj1/g;->a()V

    invoke-super {p0, p1, p2, p3}, Landroidx/activity/ComponentActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    return-void
.end method

.method public onResume()V
    .registers 3

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity;->a:Lj1/g;

    invoke-virtual {v0}, Lj1/g;->a()V

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    const/4 v1, 0x1

    iput-boolean v1, p0, Landroidx/fragment/app/FragmentActivity;->d:Z

    iget-object v0, v0, Lj1/g;->a:Landroidx/fragment/app/FragmentActivity$a;

    iget-object v0, v0, Lj1/h;->d:Lj1/p;

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentManager;->A(Z)Z

    return-void
.end method

.method public onStart()V
    .registers 6

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity;->a:Lj1/g;

    invoke-virtual {v0}, Lj1/g;->a()V

    iget-object v0, v0, Lj1/g;->a:Landroidx/fragment/app/FragmentActivity$a;

    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    const/4 v1, 0x0

    iput-boolean v1, p0, Landroidx/fragment/app/FragmentActivity;->e:Z

    iget-boolean v2, p0, Landroidx/fragment/app/FragmentActivity;->c:Z

    const/4 v3, 0x1

    if-nez v2, :cond_22

    iput-boolean v3, p0, Landroidx/fragment/app/FragmentActivity;->c:Z

    iget-object v2, v0, Lj1/h;->d:Lj1/p;

    iput-boolean v1, v2, Landroidx/fragment/app/FragmentManager;->G:Z

    iput-boolean v1, v2, Landroidx/fragment/app/FragmentManager;->H:Z

    iget-object v4, v2, Landroidx/fragment/app/FragmentManager;->N:Lj1/q;

    iput-boolean v1, v4, Lj1/q;->i:Z

    const/4 v4, 0x4

    invoke-virtual {v2, v4}, Landroidx/fragment/app/FragmentManager;->u(I)V

    :cond_22
    iget-object v2, v0, Lj1/h;->d:Lj1/p;

    invoke-virtual {v2, v3}, Landroidx/fragment/app/FragmentManager;->A(Z)Z

    iget-object v2, p0, Landroidx/fragment/app/FragmentActivity;->b:Landroidx/lifecycle/t;

    sget-object v3, Landroidx/lifecycle/k$a;->ON_START:Landroidx/lifecycle/k$a;

    invoke-virtual {v2, v3}, Landroidx/lifecycle/t;->f(Landroidx/lifecycle/k$a;)V

    iget-object v0, v0, Lj1/h;->d:Lj1/p;

    iput-boolean v1, v0, Landroidx/fragment/app/FragmentManager;->G:Z

    iput-boolean v1, v0, Landroidx/fragment/app/FragmentManager;->H:Z

    iget-object v2, v0, Landroidx/fragment/app/FragmentManager;->N:Lj1/q;

    iput-boolean v1, v2, Lj1/q;->i:Z

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentManager;->u(I)V

    return-void
.end method

.method public final onStateNotSaved()V
    .registers 2

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity;->a:Lj1/g;

    invoke-virtual {v0}, Lj1/g;->a()V

    return-void
.end method

.method public onStop()V
    .registers 4

    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/FragmentActivity;->e:Z

    :cond_6
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->g()Lj1/p;

    move-result-object v1

    invoke-static {v1}, Landroidx/fragment/app/FragmentActivity;->h(Landroidx/fragment/app/FragmentManager;)Z

    move-result v1

    if-nez v1, :cond_6

    iget-object v1, p0, Landroidx/fragment/app/FragmentActivity;->a:Lj1/g;

    iget-object v1, v1, Lj1/g;->a:Landroidx/fragment/app/FragmentActivity$a;

    iget-object v1, v1, Lj1/h;->d:Lj1/p;

    iput-boolean v0, v1, Landroidx/fragment/app/FragmentManager;->H:Z

    iget-object v2, v1, Landroidx/fragment/app/FragmentManager;->N:Lj1/q;

    iput-boolean v0, v2, Lj1/q;->i:Z

    const/4 v0, 0x4

    invoke-virtual {v1, v0}, Landroidx/fragment/app/FragmentManager;->u(I)V

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity;->b:Landroidx/lifecycle/t;

    sget-object v1, Landroidx/lifecycle/k$a;->ON_STOP:Landroidx/lifecycle/k$a;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/t;->f(Landroidx/lifecycle/k$a;)V

    return-void
.end method

###### Class androidx.fragment.app.FragmentActivity.a (androidx.fragment.app.FragmentActivity$a)
.class public final Landroidx/fragment/app/FragmentActivity$a;
.super Lj1/h;

# interfaces
.implements Lj0/b;
.implements Lj0/c;
.implements Lh0/r;
.implements Lh0/s;
.implements Landroidx/lifecycle/x0;
.implements Le/x;
.implements Lg/h;
.implements Ly1/e;
.implements Lj1/r;
.implements Lt0/i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lj1/h<",
        "Landroidx/fragment/app/FragmentActivity;",
        ">;",
        "Lj0/b;",
        "Lj0/c;",
        "Lh0/r;",
        "Lh0/s;",
        "Landroidx/lifecycle/x0;",
        "Le/x;",
        "Lg/h;",
        "Ly1/e;",
        "Lj1/r;",
        "Lt0/i;"
    }
.end annotation


# instance fields
.field public final synthetic e:Landroidx/fragment/app/FragmentActivity;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/FragmentActivity;)V
    .registers 2

    iput-object p1, p0, Landroidx/fragment/app/FragmentActivity$a;->e:Landroidx/fragment/app/FragmentActivity;

    invoke-direct {p0, p1}, Lj1/h;-><init>(Landroidx/fragment/app/FragmentActivity;)V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 1

    return-void
.end method

.method public final addMenuProvider(Lt0/n;)V
    .registers 3

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity$a;->e:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v0, p1}, Landroidx/activity/ComponentActivity;->addMenuProvider(Lt0/n;)V

    return-void
.end method

.method public final addOnConfigurationChangedListener(Ls0/b;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ls0/b<",
            "Landroid/content/res/Configuration;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity$a;->e:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v0, p1}, Landroidx/activity/ComponentActivity;->addOnConfigurationChangedListener(Ls0/b;)V

    return-void
.end method

.method public final addOnMultiWindowModeChangedListener(Ls0/b;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ls0/b<",
            "Lh0/i;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity$a;->e:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v0, p1}, Landroidx/activity/ComponentActivity;->addOnMultiWindowModeChangedListener(Ls0/b;)V

    return-void
.end method

.method public final addOnPictureInPictureModeChangedListener(Ls0/b;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ls0/b<",
            "Lh0/u;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity$a;->e:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v0, p1}, Landroidx/activity/ComponentActivity;->addOnPictureInPictureModeChangedListener(Ls0/b;)V

    return-void
.end method

.method public final addOnTrimMemoryListener(Ls0/b;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ls0/b<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity$a;->e:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v0, p1}, Landroidx/activity/ComponentActivity;->addOnTrimMemoryListener(Ls0/b;)V

    return-void
.end method

.method public final getActivityResultRegistry()Lg/d;
    .registers 2

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity$a;->e:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v0}, Landroidx/activity/ComponentActivity;->getActivityResultRegistry()Lg/d;

    move-result-object v0

    return-object v0
.end method

.method public final getLifecycle()Landroidx/lifecycle/k;
    .registers 2

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity$a;->e:Landroidx/fragment/app/FragmentActivity;

    iget-object v0, v0, Landroidx/fragment/app/FragmentActivity;->b:Landroidx/lifecycle/t;

    return-object v0
.end method

.method public final getOnBackPressedDispatcher()Le/u;
    .registers 2

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity$a;->e:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v0}, Landroidx/activity/ComponentActivity;->getOnBackPressedDispatcher()Le/u;

    move-result-object v0

    return-object v0
.end method

.method public final getSavedStateRegistry()Ly1/c;
    .registers 2

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity$a;->e:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v0}, Landroidx/activity/ComponentActivity;->getSavedStateRegistry()Ly1/c;

    move-result-object v0

    return-object v0
.end method

.method public final getViewModelStore()Landroidx/lifecycle/w0;
    .registers 2

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity$a;->e:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v0}, Landroidx/activity/ComponentActivity;->getViewModelStore()Landroidx/lifecycle/w0;

    move-result-object v0

    return-object v0
.end method

.method public final n(I)Landroid/view/View;
    .registers 3

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity$a;->e:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public final q()Z
    .registers 2

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity$a;->e:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Landroid/view/Window;->peekDecorView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    return v0

    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method public final removeMenuProvider(Lt0/n;)V
    .registers 3

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity$a;->e:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v0, p1}, Landroidx/activity/ComponentActivity;->removeMenuProvider(Lt0/n;)V

    return-void
.end method

.method public final removeOnConfigurationChangedListener(Ls0/b;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ls0/b<",
            "Landroid/content/res/Configuration;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity$a;->e:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v0, p1}, Landroidx/activity/ComponentActivity;->removeOnConfigurationChangedListener(Ls0/b;)V

    return-void
.end method

.method public final removeOnMultiWindowModeChangedListener(Ls0/b;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ls0/b<",
            "Lh0/i;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity$a;->e:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v0, p1}, Landroidx/activity/ComponentActivity;->removeOnMultiWindowModeChangedListener(Ls0/b;)V

    return-void
.end method

.method public final removeOnPictureInPictureModeChangedListener(Ls0/b;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ls0/b<",
            "Lh0/u;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity$a;->e:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v0, p1}, Landroidx/activity/ComponentActivity;->removeOnPictureInPictureModeChangedListener(Ls0/b;)V

    return-void
.end method

.method public final removeOnTrimMemoryListener(Ls0/b;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ls0/b<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity$a;->e:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v0, p1}, Landroidx/activity/ComponentActivity;->removeOnTrimMemoryListener(Ls0/b;)V

    return-void
.end method

.method public final s(Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    const/4 v0, 0x0

    iget-object v1, p0, Landroidx/fragment/app/FragmentActivity$a;->e:Landroidx/fragment/app/FragmentActivity;

    const-string v2, "  "

    invoke-virtual {v1, v2, v0, p1, p2}, Landroidx/fragment/app/FragmentActivity;->dump(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public final t()Landroidx/fragment/app/FragmentActivity;
    .registers 2

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity$a;->e:Landroidx/fragment/app/FragmentActivity;

    return-object v0
.end method

.method public final u()Landroid/view/LayoutInflater;
    .registers 3

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity$a;->e:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/LayoutInflater;->cloneInContext(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    return-object v0
.end method

.method public final v()V
    .registers 2

    iget-object v0, p0, Landroidx/fragment/app/FragmentActivity$a;->e:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v0}, Landroidx/activity/ComponentActivity;->invalidateMenu()V

    return-void
.end method

###### Class j1.c (j1.c)
.class public final synthetic Lj1/c;
.super Ljava/lang/Object;

# interfaces
.implements Ly1/c$b;


# instance fields
.field public final synthetic a:Landroidx/fragment/app/FragmentActivity;


# direct methods
.method public synthetic constructor <init>(Landroidx/fragment/app/FragmentActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj1/c;->a:Landroidx/fragment/app/FragmentActivity;

    return-void
.end method


# virtual methods
.method public final a()Landroid/os/Bundle;
    .registers 3

    sget v0, Landroidx/fragment/app/FragmentActivity;->f:I

    :cond_2
    iget-object v0, p0, Lj1/c;->a:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->g()Lj1/p;

    move-result-object v1

    invoke-static {v1}, Landroidx/fragment/app/FragmentActivity;->h(Landroidx/fragment/app/FragmentManager;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v0, v0, Landroidx/fragment/app/FragmentActivity;->b:Landroidx/lifecycle/t;

    sget-object v1, Landroidx/lifecycle/k$a;->ON_STOP:Landroidx/lifecycle/k$a;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/t;->f(Landroidx/lifecycle/k$a;)V

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    return-object v0
.end method

###### Class j1.d (j1.d)
.class public final synthetic Lj1/d;
.super Ljava/lang/Object;

# interfaces
.implements Ls0/b;


# instance fields
.field public final synthetic a:Landroidx/fragment/app/FragmentActivity;


# direct methods
.method public synthetic constructor <init>(Landroidx/fragment/app/FragmentActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj1/d;->a:Landroidx/fragment/app/FragmentActivity;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Landroid/content/res/Configuration;

    iget-object p1, p0, Lj1/d;->a:Landroidx/fragment/app/FragmentActivity;

    iget-object p1, p1, Landroidx/fragment/app/FragmentActivity;->a:Lj1/g;

    invoke-virtual {p1}, Lj1/g;->a()V

    return-void
.end method

###### Class j1.e (j1.e)
.class public final synthetic Lj1/e;
.super Ljava/lang/Object;

# interfaces
.implements Ls0/b;


# instance fields
.field public final synthetic a:Landroidx/fragment/app/FragmentActivity;


# direct methods
.method public synthetic constructor <init>(Landroidx/fragment/app/FragmentActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj1/e;->a:Landroidx/fragment/app/FragmentActivity;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Landroid/content/Intent;

    iget-object p1, p0, Lj1/e;->a:Landroidx/fragment/app/FragmentActivity;

    iget-object p1, p1, Landroidx/fragment/app/FragmentActivity;->a:Lj1/g;

    invoke-virtual {p1}, Lj1/g;->a()V

    return-void
.end method

###### Class j1.f (j1.f)
.class public final synthetic Lj1/f;
.super Ljava/lang/Object;

# interfaces
.implements Lf/b;


# instance fields
.field public final synthetic a:Landroidx/fragment/app/FragmentActivity;


# direct methods
.method public synthetic constructor <init>(Landroidx/fragment/app/FragmentActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj1/f;->a:Landroidx/fragment/app/FragmentActivity;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/activity/ComponentActivity;)V
    .registers 4

    iget-object p1, p0, Lj1/f;->a:Landroidx/fragment/app/FragmentActivity;

    iget-object p1, p1, Landroidx/fragment/app/FragmentActivity;->a:Lj1/g;

    iget-object p1, p1, Lj1/g;->a:Landroidx/fragment/app/FragmentActivity$a;

    iget-object v0, p1, Lj1/h;->d:Lj1/p;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p1, v1}, Landroidx/fragment/app/FragmentManager;->b(Lj1/h;Lk7/c;Landroidx/fragment/app/c;)V

    return-void
.end method
