###### Class j1.a (j1.a)
.class public Lj1/a;
.super Landroidx/fragment/app/c;

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public V:Landroid/os/Handler;

.field public final W:Lj1/a$a;

.field public final X:Lj1/a$b;

.field public final Y:Lj1/a$c;

.field public Z:I

.field public a0:I

.field public b0:Z

.field public c0:Z

.field public d0:I

.field public e0:Z

.field public final f0:Lj1/a$d;

.field public g0:Landroid/app/Dialog;

.field public h0:Z

.field public i0:Z

.field public j0:Z

.field public k0:Z


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Landroidx/fragment/app/c;-><init>()V

    new-instance v0, Lj1/a$a;

    invoke-direct {v0, p0}, Lj1/a$a;-><init>(Lj1/a;)V

    iput-object v0, p0, Lj1/a;->W:Lj1/a$a;

    new-instance v0, Lj1/a$b;

    invoke-direct {v0, p0}, Lj1/a$b;-><init>(Lj1/a;)V

    iput-object v0, p0, Lj1/a;->X:Lj1/a$b;

    new-instance v0, Lj1/a$c;

    invoke-direct {v0, p0}, Lj1/a$c;-><init>(Lj1/a;)V

    iput-object v0, p0, Lj1/a;->Y:Lj1/a$c;

    const/4 v0, 0x0

    iput v0, p0, Lj1/a;->Z:I

    iput v0, p0, Lj1/a;->a0:I

    const/4 v1, 0x1

    iput-boolean v1, p0, Lj1/a;->b0:Z

    iput-boolean v1, p0, Lj1/a;->c0:Z

    const/4 v1, -0x1

    iput v1, p0, Lj1/a;->d0:I

    new-instance v1, Lj1/a$d;

    invoke-direct {v1, p0}, Lj1/a$d;-><init>(Lj1/a;)V

    iput-object v1, p0, Lj1/a;->f0:Lj1/a$d;

    iput-boolean v0, p0, Lj1/a;->k0:Z

    return-void
.end method


# virtual methods
.method public final A()V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/c;->E:Z

    iget-boolean v1, p0, Lj1/a;->j0:Z

    if-nez v1, :cond_d

    iget-boolean v1, p0, Lj1/a;->i0:Z

    if-nez v1, :cond_d

    iput-boolean v0, p0, Lj1/a;->i0:Z

    :cond_d
    iget-object v0, p0, Landroidx/fragment/app/c;->Q:Landroidx/lifecycle/x;

    iget-object v1, p0, Lj1/a;->f0:Lj1/a$d;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/w;->h(Landroidx/lifecycle/y;)V

    return-void
.end method

.method public final B(Landroid/os/Bundle;)Landroid/view/LayoutInflater;
    .registers 8

    invoke-super {p0, p1}, Landroidx/fragment/app/c;->B(Landroid/os/Bundle;)Landroid/view/LayoutInflater;

    move-result-object p1

    iget-boolean v0, p0, Lj1/a;->c0:Z

    const/4 v1, 0x2

    if-eqz v0, :cond_87

    iget-boolean v2, p0, Lj1/a;->e0:Z

    if-eqz v2, :cond_f

    goto/16 :goto_87

    :cond_f
    if-nez v0, :cond_12

    goto :goto_71

    :cond_12
    iget-boolean v0, p0, Lj1/a;->k0:Z

    if-nez v0, :cond_71

    const/4 v0, 0x0

    const/4 v2, 0x1

    :try_start_18
    iput-boolean v2, p0, Lj1/a;->e0:Z

    invoke-virtual {p0}, Lj1/a;->Q()Landroid/app/Dialog;

    move-result-object v3

    iput-object v3, p0, Lj1/a;->g0:Landroid/app/Dialog;

    iget-boolean v4, p0, Lj1/a;->c0:Z

    if-eqz v4, :cond_68

    iget v4, p0, Lj1/a;->Z:I

    if-eq v4, v2, :cond_39

    if-eq v4, v1, :cond_39

    const/4 v5, 0x3

    if-eq v4, v5, :cond_2e

    goto :goto_3c

    :cond_2e
    invoke-virtual {v3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v4

    if-eqz v4, :cond_39

    const/16 v5, 0x18

    invoke-virtual {v4, v5}, Landroid/view/Window;->addFlags(I)V

    :cond_39
    invoke-virtual {v3, v2}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    :goto_3c
    invoke-virtual {p0}, Landroidx/fragment/app/c;->j()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Landroidx/mediarouter/media/x;->e(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_50

    iget-object v4, p0, Lj1/a;->g0:Landroid/app/Dialog;

    check-cast v3, Landroid/app/Activity;

    invoke-virtual {v4, v3}, Landroid/app/Dialog;->setOwnerActivity(Landroid/app/Activity;)V

    goto :goto_50

    :catchall_4e
    move-exception p1

    goto :goto_6e

    :cond_50
    :goto_50
    iget-object v3, p0, Lj1/a;->g0:Landroid/app/Dialog;

    iget-boolean v4, p0, Lj1/a;->b0:Z

    invoke-virtual {v3, v4}, Landroid/app/Dialog;->setCancelable(Z)V

    iget-object v3, p0, Lj1/a;->g0:Landroid/app/Dialog;

    iget-object v4, p0, Lj1/a;->X:Lj1/a$b;

    invoke-virtual {v3, v4}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    iget-object v3, p0, Lj1/a;->g0:Landroid/app/Dialog;

    iget-object v4, p0, Lj1/a;->Y:Lj1/a$c;

    invoke-virtual {v3, v4}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iput-boolean v2, p0, Lj1/a;->k0:Z

    goto :goto_6b

    :cond_68
    const/4 v2, 0x0

    iput-object v2, p0, Lj1/a;->g0:Landroid/app/Dialog;
    :try_end_6b
    .catchall {:try_start_18 .. :try_end_6b} :catchall_4e

    :goto_6b
    iput-boolean v0, p0, Lj1/a;->e0:Z

    goto :goto_71

    :goto_6e
    iput-boolean v0, p0, Lj1/a;->e0:Z

    throw p1

    :cond_71
    :goto_71
    invoke-static {v1}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v0

    if-eqz v0, :cond_7a

    invoke-virtual {p0}, Landroidx/fragment/app/c;->toString()Ljava/lang/String;

    :cond_7a
    iget-object v0, p0, Lj1/a;->g0:Landroid/app/Dialog;

    if-eqz v0, :cond_90

    invoke-virtual {v0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/LayoutInflater;->cloneInContext(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    return-object p1

    :cond_87
    :goto_87
    invoke-static {v1}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v0

    if-eqz v0, :cond_90

    invoke-virtual {p0}, Landroidx/fragment/app/c;->toString()Ljava/lang/String;

    :cond_90
    return-object p1
.end method

.method public E(Landroid/os/Bundle;)V
    .registers 5

    iget-object v0, p0, Lj1/a;->g0:Landroid/app/Dialog;

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Landroid/app/Dialog;->onSaveInstanceState()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "android:dialogShowing"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v1, "android:savedDialogState"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_13
    iget v0, p0, Lj1/a;->Z:I

    if-eqz v0, :cond_1c

    const-string v1, "android:style"

    invoke-virtual {p1, v1, v0}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    :cond_1c
    iget v0, p0, Lj1/a;->a0:I

    if-eqz v0, :cond_25

    const-string v1, "android:theme"

    invoke-virtual {p1, v1, v0}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    :cond_25
    iget-boolean v0, p0, Lj1/a;->b0:Z

    if-nez v0, :cond_2e

    const-string v1, "android:cancelable"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    :cond_2e
    iget-boolean v0, p0, Lj1/a;->c0:Z

    if-nez v0, :cond_37

    const-string v1, "android:showsDialog"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    :cond_37
    iget v0, p0, Lj1/a;->d0:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_41

    const-string v1, "android:backStackId"

    invoke-virtual {p1, v1, v0}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    :cond_41
    return-void
.end method

.method public F()V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/c;->E:Z

    iget-object v0, p0, Lj1/a;->g0:Landroid/app/Dialog;

    if-eqz v0, :cond_29

    const/4 v1, 0x0

    iput-boolean v1, p0, Lj1/a;->h0:Z

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    iget-object v0, p0, Lj1/a;->g0:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0a1323

    invoke-virtual {v0, v1, p0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    const v1, 0x7f0a1326

    invoke-virtual {v0, v1, p0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    const v1, 0x7f0a1325

    invoke-virtual {v0, v1, p0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    :cond_29
    return-void
.end method

.method public G()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/c;->E:Z

    iget-object v0, p0, Lj1/a;->g0:Landroid/app/Dialog;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Landroid/app/Dialog;->hide()V

    :cond_a
    return-void
.end method

.method public final I(Landroid/os/Bundle;)V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/c;->E:Z

    iget-object v0, p0, Lj1/a;->g0:Landroid/app/Dialog;

    if-eqz v0, :cond_16

    if-eqz p1, :cond_16

    const-string v0, "android:savedDialogState"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_16

    iget-object v0, p0, Lj1/a;->g0:Landroid/app/Dialog;

    invoke-virtual {v0, p1}, Landroid/app/Dialog;->onRestoreInstanceState(Landroid/os/Bundle;)V

    :cond_16
    return-void
.end method

.method public final J(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)V
    .registers 4

    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/c;->J(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)V

    iget-object p1, p0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    if-nez p1, :cond_1a

    iget-object p1, p0, Lj1/a;->g0:Landroid/app/Dialog;

    if-eqz p1, :cond_1a

    if-eqz p3, :cond_1a

    const-string p1, "android:savedDialogState"

    invoke-virtual {p3, p1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_1a

    iget-object p2, p0, Lj1/a;->g0:Landroid/app/Dialog;

    invoke-virtual {p2, p1}, Landroid/app/Dialog;->onRestoreInstanceState(Landroid/os/Bundle;)V

    :cond_1a
    return-void
.end method

.method public final P(ZZ)V
    .registers 7

    iget-boolean v0, p0, Lj1/a;->i0:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lj1/a;->i0:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Lj1/a;->j0:Z

    iget-object v2, p0, Lj1/a;->g0:Landroid/app/Dialog;

    if-eqz v2, :cond_33

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iget-object v2, p0, Lj1/a;->g0:Landroid/app/Dialog;

    invoke-virtual {v2}, Landroid/app/Dialog;->dismiss()V

    if-nez p2, :cond_33

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p2

    iget-object v2, p0, Lj1/a;->V:Landroid/os/Handler;

    invoke-virtual {v2}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v2

    if-ne p2, v2, :cond_2c

    iget-object p2, p0, Lj1/a;->g0:Landroid/app/Dialog;

    invoke-virtual {p0, p2}, Lj1/a;->onDismiss(Landroid/content/DialogInterface;)V

    goto :goto_33

    :cond_2c
    iget-object p2, p0, Lj1/a;->V:Landroid/os/Handler;

    iget-object v2, p0, Lj1/a;->W:Lj1/a$a;

    invoke-virtual {p2, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_33
    :goto_33
    iput-boolean v0, p0, Lj1/a;->h0:Z

    iget p2, p0, Lj1/a;->d0:I

    if-ltz p2, :cond_59

    invoke-virtual {p0}, Landroidx/fragment/app/c;->l()Landroidx/fragment/app/FragmentManager;

    move-result-object p2

    iget v0, p0, Lj1/a;->d0:I

    if-ltz v0, :cond_4d

    new-instance v1, Landroidx/fragment/app/FragmentManager$m;

    invoke-direct {v1, p2, v0}, Landroidx/fragment/app/FragmentManager$m;-><init>(Landroidx/fragment/app/FragmentManager;I)V

    invoke-virtual {p2, v1, p1}, Landroidx/fragment/app/FragmentManager;->y(Landroidx/fragment/app/FragmentManager$l;Z)V

    const/4 p1, -0x1

    iput p1, p0, Lj1/a;->d0:I

    return-void

    :cond_4d
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Bad id: "

    invoke-static {v0, p2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_59
    invoke-virtual {p0}, Landroidx/fragment/app/c;->l()Landroidx/fragment/app/FragmentManager;

    move-result-object p2

    new-instance v2, Landroidx/fragment/app/a;

    invoke-direct {v2, p2}, Landroidx/fragment/app/a;-><init>(Landroidx/fragment/app/FragmentManager;)V

    iput-boolean v0, v2, Landroidx/fragment/app/g;->o:Z

    invoke-virtual {v2, p0}, Landroidx/fragment/app/a;->h(Landroidx/fragment/app/c;)Landroidx/fragment/app/a;

    if-eqz p1, :cond_6d

    invoke-virtual {v2, v0}, Landroidx/fragment/app/a;->f(Z)I

    return-void

    :cond_6d
    invoke-virtual {v2, v1}, Landroidx/fragment/app/a;->f(Z)I

    return-void
.end method

.method public Q()Landroid/app/Dialog;
    .registers 4

    const/4 v0, 0x3

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {p0}, Landroidx/fragment/app/c;->toString()Ljava/lang/String;

    :cond_a
    new-instance v0, Le/k;

    invoke-virtual {p0}, Landroidx/fragment/app/c;->L()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lj1/a;->a0:I

    invoke-direct {v0, v1, v2}, Le/k;-><init>(Landroid/content/Context;I)V

    return-object v0
.end method

.method public final e()Lk7/c;
    .registers 3

    new-instance v0, Landroidx/fragment/app/c$c;

    invoke-direct {v0, p0}, Landroidx/fragment/app/c$c;-><init>(Landroidx/fragment/app/c;)V

    new-instance v1, Lj1/a$e;

    invoke-direct {v1, p0, v0}, Lj1/a$e;-><init>(Lj1/a;Landroidx/fragment/app/c$c;)V

    return-object v1
.end method

.method public onCancel(Landroid/content/DialogInterface;)V
    .registers 2

    return-void
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
    .registers 2

    iget-boolean p1, p0, Lj1/a;->h0:Z

    if-nez p1, :cond_12

    const/4 p1, 0x3

    invoke-static {p1}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result p1

    if-eqz p1, :cond_e

    invoke-virtual {p0}, Landroidx/fragment/app/c;->toString()Ljava/lang/String;

    :cond_e
    const/4 p1, 0x1

    invoke-virtual {p0, p1, p1}, Lj1/a;->P(ZZ)V

    :cond_12
    return-void
.end method

.method public final t()V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/c;->E:Z

    return-void
.end method

.method public final v(Landroid/content/Context;)V
    .registers 6

    invoke-super {p0, p1}, Landroidx/fragment/app/c;->v(Landroid/content/Context;)V

    iget-object p1, p0, Landroidx/fragment/app/c;->Q:Landroidx/lifecycle/x;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "observeForever"

    invoke-static {v0}, Landroidx/lifecycle/w;->a(Ljava/lang/String;)V

    new-instance v0, Landroidx/lifecycle/w$b;

    iget-object v1, p0, Lj1/a;->f0:Lj1/a$d;

    invoke-direct {v0, p1, v1}, Landroidx/lifecycle/w$d;-><init>(Landroidx/lifecycle/w;Landroidx/lifecycle/y;)V

    iget-object p1, p1, Landroidx/lifecycle/w;->b:Lp/b;

    invoke-virtual {p1, v1}, Lp/b;->a(Ljava/lang/Object;)Lp/b$c;

    move-result-object v2

    const/4 v3, 0x1

    if-eqz v2, :cond_20

    iget-object p1, v2, Lp/b$c;->b:Ljava/lang/Object;

    goto :goto_3a

    :cond_20
    new-instance v2, Lp/b$c;

    invoke-direct {v2, v1, v0}, Lp/b$c;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iget v1, p1, Lp/b;->d:I

    add-int/2addr v1, v3

    iput v1, p1, Lp/b;->d:I

    iget-object v1, p1, Lp/b;->b:Lp/b$c;

    if-nez v1, :cond_33

    iput-object v2, p1, Lp/b;->a:Lp/b$c;

    iput-object v2, p1, Lp/b;->b:Lp/b$c;

    goto :goto_39

    :cond_33
    iput-object v2, v1, Lp/b$c;->c:Lp/b$c;

    iput-object v1, v2, Lp/b$c;->d:Lp/b$c;

    iput-object v2, p1, Lp/b;->b:Lp/b$c;

    :goto_39
    const/4 p1, 0x0

    :goto_3a
    check-cast p1, Landroidx/lifecycle/w$d;

    instance-of v1, p1, Landroidx/lifecycle/w$c;

    if-nez v1, :cond_4e

    if-eqz p1, :cond_43

    goto :goto_46

    :cond_43
    invoke-virtual {v0, v3}, Landroidx/lifecycle/w$d;->d(Z)V

    :goto_46
    iget-boolean p1, p0, Lj1/a;->j0:Z

    if-nez p1, :cond_4d

    const/4 p1, 0x0

    iput-boolean p1, p0, Lj1/a;->i0:Z

    :cond_4d
    return-void

    :cond_4e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Cannot add the same observer with different lifecycles"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public w(Landroid/os/Bundle;)V
    .registers 5

    invoke-super {p0, p1}, Landroidx/fragment/app/c;->w(Landroid/os/Bundle;)V

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lj1/a;->V:Landroid/os/Handler;

    iget v0, p0, Landroidx/fragment/app/c;->y:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    iput-boolean v0, p0, Lj1/a;->c0:Z

    if-eqz p1, :cond_42

    const-string v0, "android:style"

    invoke-virtual {p1, v0, v2}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lj1/a;->Z:I

    const-string v0, "android:theme"

    invoke-virtual {p1, v0, v2}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lj1/a;->a0:I

    const-string v0, "android:cancelable"

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lj1/a;->b0:Z

    const-string v0, "android:showsDialog"

    iget-boolean v1, p0, Lj1/a;->c0:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lj1/a;->c0:Z

    const-string v0, "android:backStackId"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lj1/a;->d0:I

    :cond_42
    return-void
.end method

.method public z()V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/c;->E:Z

    iget-object v1, p0, Lj1/a;->g0:Landroid/app/Dialog;

    if-eqz v1, :cond_20

    iput-boolean v0, p0, Lj1/a;->h0:Z

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iget-object v1, p0, Lj1/a;->g0:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V

    iget-boolean v1, p0, Lj1/a;->i0:Z

    if-nez v1, :cond_1b

    iget-object v1, p0, Lj1/a;->g0:Landroid/app/Dialog;

    invoke-virtual {p0, v1}, Lj1/a;->onDismiss(Landroid/content/DialogInterface;)V

    :cond_1b
    iput-object v0, p0, Lj1/a;->g0:Landroid/app/Dialog;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lj1/a;->k0:Z

    :cond_20
    return-void
.end method

###### Class j1.a.RunnableC0253a (j1.a$a)
.class public final Lj1/a$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lj1/a;


# direct methods
.method public constructor <init>(Lj1/a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj1/a$a;->a:Lj1/a;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lj1/a$a;->a:Lj1/a;

    iget-object v1, v0, Lj1/a;->Y:Lj1/a$c;

    iget-object v0, v0, Lj1/a;->g0:Landroid/app/Dialog;

    invoke-virtual {v1, v0}, Lj1/a$c;->onDismiss(Landroid/content/DialogInterface;)V

    return-void
.end method

###### Class j1.a.b (j1.a$b)
.class public final Lj1/a$b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lj1/a;


# direct methods
.method public constructor <init>(Lj1/a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj1/a$b;->a:Lj1/a;

    return-void
.end method


# virtual methods
.method public final onCancel(Landroid/content/DialogInterface;)V
    .registers 3

    iget-object p1, p0, Lj1/a$b;->a:Lj1/a;

    iget-object v0, p1, Lj1/a;->g0:Landroid/app/Dialog;

    if-eqz v0, :cond_9

    invoke-virtual {p1, v0}, Lj1/a;->onCancel(Landroid/content/DialogInterface;)V

    :cond_9
    return-void
.end method

###### Class j1.a.c (j1.a$c)
.class public final Lj1/a$c;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lj1/a;


# direct methods
.method public constructor <init>(Lj1/a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj1/a$c;->a:Lj1/a;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .registers 3

    iget-object p1, p0, Lj1/a$c;->a:Lj1/a;

    iget-object v0, p1, Lj1/a;->g0:Landroid/app/Dialog;

    if-eqz v0, :cond_9

    invoke-virtual {p1, v0}, Lj1/a;->onDismiss(Landroid/content/DialogInterface;)V

    :cond_9
    return-void
.end method

###### Class j1.a.d (j1.a$d)
.class public final Lj1/a$d;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/lifecycle/y;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroidx/lifecycle/y<",
        "Landroidx/lifecycle/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lj1/a;


# direct methods
.method public constructor <init>(Lj1/a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj1/a$d;->a:Lj1/a;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)V
    .registers 4

    check-cast p1, Landroidx/lifecycle/r;

    if-eqz p1, :cond_32

    iget-object p1, p0, Lj1/a$d;->a:Lj1/a;

    iget-boolean v0, p1, Lj1/a;->c0:Z

    if-eqz v0, :cond_32

    invoke-virtual {p1}, Landroidx/fragment/app/c;->M()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-nez v1, :cond_2a

    iget-object v1, p1, Lj1/a;->g0:Landroid/app/Dialog;

    if-eqz v1, :cond_32

    const/4 v1, 0x3

    invoke-static {v1}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v1

    if-eqz v1, :cond_24

    iget-object v1, p1, Lj1/a;->g0:Landroid/app/Dialog;

    invoke-static {v1}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_24
    iget-object p1, p1, Lj1/a;->g0:Landroid/app/Dialog;

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    return-void

    :cond_2a
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "DialogFragment can not be attached to a container view"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_32
    return-void
.end method

###### Class j1.a.e (j1.a$e)
.class public final Lj1/a$e;
.super Lk7/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/fragment/app/c$c;

.field public final synthetic b:Lj1/a;


# direct methods
.method public constructor <init>(Lj1/a;Landroidx/fragment/app/c$c;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj1/a$e;->b:Lj1/a;

    iput-object p2, p0, Lj1/a$e;->a:Landroidx/fragment/app/c$c;

    return-void
.end method


# virtual methods
.method public final n(I)Landroid/view/View;
    .registers 4

    iget-object v0, p0, Lj1/a$e;->a:Landroidx/fragment/app/c$c;

    invoke-virtual {v0}, Landroidx/fragment/app/c$c;->q()Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-virtual {v0, p1}, Landroidx/fragment/app/c$c;->n(I)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_d
    iget-object v0, p0, Lj1/a$e;->b:Lj1/a;

    iget-object v0, v0, Lj1/a;->g0:Landroid/app/Dialog;

    if-eqz v0, :cond_18

    invoke-virtual {v0, p1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_18
    const/4 p1, 0x0

    return-object p1
.end method

.method public final q()Z
    .registers 2

    iget-object v0, p0, Lj1/a$e;->a:Landroidx/fragment/app/c$c;

    invoke-virtual {v0}, Landroidx/fragment/app/c$c;->q()Z

    move-result v0

    if-nez v0, :cond_11

    iget-object v0, p0, Lj1/a$e;->b:Lj1/a;

    iget-boolean v0, v0, Lj1/a;->k0:Z

    if-eqz v0, :cond_f

    goto :goto_11

    :cond_f
    const/4 v0, 0x0

    return v0

    :cond_11
    :goto_11
    const/4 v0, 0x1

    return v0
.end method
