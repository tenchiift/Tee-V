###### Class m7.e (m7.e)
.class public final Lm7/e;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lm7/b;


# direct methods
.method public constructor <init>(Lm7/b;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lm7/e;->a:Lm7/b;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, Lm7/e;->a:Lm7/b;

    invoke-virtual {p1}, Lm7/b;->p()Lk7/d;

    move-result-object p1

    if-eqz p1, :cond_25

    invoke-virtual {p1}, Lk7/d;->j()Z

    move-result v0

    if-eqz v0, :cond_25

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {p1}, Lk7/d;->A()Z

    move-result v0

    if-nez v0, :cond_1d

    invoke-static {}, Lk7/d;->u()Lk7/a0;

    return-void

    :cond_1d
    new-instance v0, Lk7/m;

    invoke-direct {v0, p1}, Lk7/m;-><init>(Lk7/d;)V

    invoke-static {v0}, Lk7/d;->B(Lk7/d0;)V

    :cond_25
    return-void
.end method
