###### Class jg.m0 (jg.m0)
.class public final Ljg/m0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Lstudio/scillarium/ottnavigator/PlayerActivity;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Lstudio/scillarium/ottnavigator/PlayerActivity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/m0;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Ljg/m0;->b:Lstudio/scillarium/ottnavigator/PlayerActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    iget-object v0, p0, Ljg/m0;->b:Lstudio/scillarium/ottnavigator/PlayerActivity;

    :try_start_2
    iget-object v1, p0, Ljg/m0;->a:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_18

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-nez v1, :cond_f

    goto :goto_2f

    :cond_f
    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_18

    goto :goto_2f

    :catch_16
    move-exception v0

    goto :goto_30

    :cond_18
    const/4 v1, 0x1

    invoke-static {v0, v1}, Lstudio/scillarium/ottnavigator/PlayerActivity;->q(Lstudio/scillarium/ottnavigator/PlayerActivity;Z)V

    sget-object v2, Lkg/g3;->W1:Lkg/g3;

    invoke-virtual {v2, v1}, Lkg/g3;->l(Z)Z

    move-result v1

    if-nez v1, :cond_2f

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v3, Lag/g0;->a:J

    add-long/2addr v1, v3

    iput-wide v1, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->n:J
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2f} :catch_16

    :cond_2f
    :goto_2f
    return-void

    :goto_30
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
