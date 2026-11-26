###### Class jg.l0 (jg.l0)
.class public final Ljg/l0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Lstudio/scillarium/ottnavigator/PlayerActivity;

.field public final synthetic c:Z


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Lstudio/scillarium/ottnavigator/PlayerActivity;Z)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/l0;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Ljg/l0;->b:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iput-boolean p3, p0, Ljg/l0;->c:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Ljg/l0;->a:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_d

    goto :goto_13

    :cond_d
    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_16

    :goto_13
    return-void

    :catch_14
    move-exception v0

    goto :goto_1e

    :cond_16
    iget-object v0, p0, Ljg/l0;->b:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-boolean v1, p0, Ljg/l0;->c:Z

    invoke-static {v0, v1}, Lstudio/scillarium/ottnavigator/PlayerActivity;->q(Lstudio/scillarium/ottnavigator/PlayerActivity;Z)V
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1d} :catch_14

    return-void

    :goto_1e
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
