###### Class k7.i0 (k7.i0)
.class public final Lk7/i0;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic a:Lk7/e;


# direct methods
.method public constructor <init>(Lk7/e;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk7/i0;->a:Lk7/e;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    iget-object p1, p0, Lk7/i0;->a:Lk7/e;

    iget-object p2, p1, Lk7/e;->p0:Landroid/app/AlertDialog;

    if-eqz p2, :cond_c

    invoke-virtual {p2}, Landroid/app/Dialog;->cancel()V

    const/4 p2, 0x0

    iput-object p2, p1, Lk7/e;->p0:Landroid/app/AlertDialog;

    :cond_c
    return-void
.end method
