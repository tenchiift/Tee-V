###### Class androidx.mediarouter.app.b (androidx.mediarouter.app.b)
.class public Landroidx/mediarouter/app/b;
.super Lj1/a;


# instance fields
.field public final l0:Z

.field public m0:Landroidx/appcompat/app/w;

.field public n0:Landroidx/mediarouter/media/v;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Lj1/a;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/mediarouter/app/b;->l0:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lj1/a;->b0:Z

    iget-object v1, p0, Lj1/a;->g0:Landroid/app/Dialog;

    if-eqz v1, :cond_10

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setCancelable(Z)V

    :cond_10
    return-void
.end method


# virtual methods
.method public final Q()Landroid/app/Dialog;
    .registers 3

    iget-boolean v0, p0, Landroidx/mediarouter/app/b;->l0:Z

    if-eqz v0, :cond_18

    invoke-virtual {p0}, Landroidx/fragment/app/c;->j()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroidx/mediarouter/app/l;

    invoke-direct {v1, v0}, Landroidx/mediarouter/app/l;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Landroidx/mediarouter/app/b;->m0:Landroidx/appcompat/app/w;

    invoke-virtual {p0}, Landroidx/mediarouter/app/b;->R()V

    iget-object v0, p0, Landroidx/mediarouter/app/b;->n0:Landroidx/mediarouter/media/v;

    invoke-virtual {v1, v0}, Landroidx/mediarouter/app/l;->f(Landroidx/mediarouter/media/v;)V

    goto :goto_2b

    :cond_18
    invoke-virtual {p0}, Landroidx/fragment/app/c;->j()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroidx/mediarouter/app/a;

    invoke-direct {v1, v0}, Landroidx/mediarouter/app/a;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Landroidx/mediarouter/app/b;->m0:Landroidx/appcompat/app/w;

    invoke-virtual {p0}, Landroidx/mediarouter/app/b;->R()V

    iget-object v0, p0, Landroidx/mediarouter/app/b;->n0:Landroidx/mediarouter/media/v;

    invoke-virtual {v1, v0}, Landroidx/mediarouter/app/a;->f(Landroidx/mediarouter/media/v;)V

    :goto_2b
    iget-object v0, p0, Landroidx/mediarouter/app/b;->m0:Landroidx/appcompat/app/w;

    return-object v0
.end method

.method public final R()V
    .registers 3

    iget-object v0, p0, Landroidx/mediarouter/app/b;->n0:Landroidx/mediarouter/media/v;

    if-nez v0, :cond_1c

    iget-object v0, p0, Landroidx/fragment/app/c;->f:Landroid/os/Bundle;

    if-eqz v0, :cond_14

    const-string v1, "selector"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    invoke-static {v0}, Landroidx/mediarouter/media/v;->b(Landroid/os/Bundle;)Landroidx/mediarouter/media/v;

    move-result-object v0

    iput-object v0, p0, Landroidx/mediarouter/app/b;->n0:Landroidx/mediarouter/media/v;

    :cond_14
    iget-object v0, p0, Landroidx/mediarouter/app/b;->n0:Landroidx/mediarouter/media/v;

    if-nez v0, :cond_1c

    sget-object v0, Landroidx/mediarouter/media/v;->c:Landroidx/mediarouter/media/v;

    iput-object v0, p0, Landroidx/mediarouter/app/b;->n0:Landroidx/mediarouter/media/v;

    :cond_1c
    return-void
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 7

    const/4 p1, 0x1

    iput-boolean p1, p0, Landroidx/fragment/app/c;->E:Z

    iget-object p1, p0, Landroidx/mediarouter/app/b;->m0:Landroidx/appcompat/app/w;

    if-nez p1, :cond_8

    return-void

    :cond_8
    iget-boolean v0, p0, Landroidx/mediarouter/app/b;->l0:Z

    const/4 v1, -0x2

    if-eqz v0, :cond_38

    check-cast p1, Landroidx/mediarouter/app/l;

    iget-object v0, p1, Landroidx/mediarouter/app/l;->h:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f050006

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    const/4 v4, -0x1

    if-nez v2, :cond_21

    const/4 v2, -0x1

    goto :goto_25

    :cond_21
    invoke-static {v0}, Landroidx/mediarouter/app/k;->a(Landroid/content/Context;)I

    move-result v2

    :goto_25
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-nez v0, :cond_30

    const/4 v1, -0x1

    :cond_30
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v2, v1}, Landroid/view/Window;->setLayout(II)V

    return-void

    :cond_38
    check-cast p1, Landroidx/mediarouter/app/a;

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {p1}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroidx/mediarouter/app/k;->a(Landroid/content/Context;)I

    move-result p1

    invoke-virtual {v0, p1, v1}, Landroid/view/Window;->setLayout(II)V

    return-void
.end method
