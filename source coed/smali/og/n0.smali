###### Class og.n0 (og.n0)
.class public final Log/n0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Log/i0;

.field public final synthetic c:J


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Log/i0;J)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Log/n0;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Log/n0;->b:Log/i0;

    iput-wide p3, p0, Log/n0;->c:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    :try_start_0
    iget-object v0, p0, Log/n0;->a:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_15

    goto :goto_16

    :catch_13
    move-exception v0

    goto :goto_24

    :cond_15
    return-void

    :cond_16
    :goto_16
    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object v0, p0, Log/n0;->b:Log/i0;

    iget-object v0, v0, Log/i0;->a:Lnh/u;

    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-wide v1, p0, Log/n0;->c:J

    invoke-virtual {v0, v1, v2}, Lstudio/scillarium/ottnavigator/PlayerActivity;->G(J)V
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_23} :catch_13

    return-void

    :goto_24
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
