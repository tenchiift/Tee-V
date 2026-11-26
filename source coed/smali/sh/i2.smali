###### Class sh.i2 (sh.i2)
.class public final Lsh/i2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Lsh/h2;

.field public final synthetic c:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Lsh/h2;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/i2;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lsh/i2;->b:Lsh/h2;

    iput-object p3, p0, Lsh/i2;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lsh/i2;->a:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_17

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-nez v1, :cond_e

    goto :goto_14

    :cond_e
    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_17

    :goto_14
    return-void

    :catch_15
    move-exception v1

    goto :goto_30

    :cond_17
    iget-object v1, p0, Lsh/i2;->b:Lsh/h2;

    iget-object v1, v1, Lsh/h2;->g:Lsh/h2$a;

    if-nez v1, :cond_28

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    const-wide v2, 0x7c9c00000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v1, v0

    :cond_28
    iget-object v1, v1, Lsh/h2$a;->h:Landroid/widget/TextView;

    iget-object v2, p0, Lsh/i2;->c:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_2f} :catch_15

    return-void

    :goto_30
    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
