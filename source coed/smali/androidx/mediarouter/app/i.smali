###### Class androidx.mediarouter.app.i (androidx.mediarouter.app.i)
.class public Landroidx/mediarouter/app/i;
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

    iput-boolean v0, p0, Landroidx/mediarouter/app/i;->l0:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lj1/a;->b0:Z

    iget-object v1, p0, Lj1/a;->g0:Landroid/app/Dialog;

    if-eqz v1, :cond_10

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setCancelable(Z)V

    :cond_10
    return-void
.end method


# virtual methods
.method public final G()V
    .registers 3

    invoke-super {p0}, Lj1/a;->G()V

    iget-object v0, p0, Landroidx/mediarouter/app/i;->m0:Landroidx/appcompat/app/w;

    if-eqz v0, :cond_11

    iget-boolean v1, p0, Landroidx/mediarouter/app/i;->l0:Z

    if-nez v1, :cond_11

    check-cast v0, Landroidx/mediarouter/app/f;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/mediarouter/app/f;->h(Z)V

    :cond_11
    return-void
.end method

.method public final Q()Landroid/app/Dialog;
    .registers 3

    iget-boolean v0, p0, Landroidx/mediarouter/app/i;->l0:Z

    if-eqz v0, :cond_15

    invoke-virtual {p0}, Landroidx/fragment/app/c;->j()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroidx/mediarouter/app/n;

    invoke-direct {v1, v0}, Landroidx/mediarouter/app/n;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Landroidx/mediarouter/app/i;->m0:Landroidx/appcompat/app/w;

    iget-object v0, p0, Landroidx/mediarouter/app/i;->n0:Landroidx/mediarouter/media/v;

    invoke-virtual {v1, v0}, Landroidx/mediarouter/app/n;->h(Landroidx/mediarouter/media/v;)V

    goto :goto_20

    :cond_15
    invoke-virtual {p0}, Landroidx/fragment/app/c;->j()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroidx/mediarouter/app/f;

    invoke-direct {v1, v0}, Landroidx/mediarouter/app/f;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Landroidx/mediarouter/app/i;->m0:Landroidx/appcompat/app/w;

    :goto_20
    iget-object v0, p0, Landroidx/mediarouter/app/i;->m0:Landroidx/appcompat/app/w;

    return-object v0
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 3

    const/4 p1, 0x1

    iput-boolean p1, p0, Landroidx/fragment/app/c;->E:Z

    iget-object p1, p0, Landroidx/mediarouter/app/i;->m0:Landroidx/appcompat/app/w;

    if-eqz p1, :cond_16

    iget-boolean v0, p0, Landroidx/mediarouter/app/i;->l0:Z

    if-eqz v0, :cond_11

    check-cast p1, Landroidx/mediarouter/app/n;

    invoke-virtual {p1}, Landroidx/mediarouter/app/n;->i()V

    return-void

    :cond_11
    check-cast p1, Landroidx/mediarouter/app/f;

    invoke-virtual {p1}, Landroidx/mediarouter/app/f;->p()V

    :cond_16
    return-void
.end method
