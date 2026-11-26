###### Class q7.j (q7.j)
.class public Lq7/j;
.super Lj1/a;


# instance fields
.field public l0:Landroid/app/Dialog;

.field public m0:Landroid/content/DialogInterface$OnCancelListener;

.field public n0:Landroid/app/AlertDialog;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lj1/a;-><init>()V

    return-void
.end method


# virtual methods
.method public final Q()Landroid/app/Dialog;
    .registers 3

    iget-object v0, p0, Lq7/j;->l0:Landroid/app/Dialog;

    if-nez v0, :cond_1f

    const/4 v0, 0x0

    iput-boolean v0, p0, Lj1/a;->c0:Z

    iget-object v0, p0, Lq7/j;->n0:Landroid/app/AlertDialog;

    if-nez v0, :cond_1d

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/c;->j()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lt7/g;->f(Ljava/lang/Object;)V

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lq7/j;->n0:Landroid/app/AlertDialog;

    :cond_1d
    iget-object v0, p0, Lq7/j;->n0:Landroid/app/AlertDialog;

    :cond_1f
    return-object v0
.end method

.method public final onCancel(Landroid/content/DialogInterface;)V
    .registers 3

    iget-object v0, p0, Lq7/j;->m0:Landroid/content/DialogInterface$OnCancelListener;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1}, Landroid/content/DialogInterface$OnCancelListener;->onCancel(Landroid/content/DialogInterface;)V

    :cond_7
    return-void
.end method
