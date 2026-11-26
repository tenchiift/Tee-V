###### Class og.m0 (og.m0)
.class public final Log/m0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Log/i0;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:J

.field public final synthetic d:Lstudio/scillarium/ottnavigator/PlayerActivity$c;


# direct methods
.method public constructor <init>(Log/i0;Ljava/lang/String;JLstudio/scillarium/ottnavigator/PlayerActivity$c;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Log/m0;->a:Log/i0;

    iput-object p2, p0, Log/m0;->b:Ljava/lang/String;

    iput-wide p3, p0, Log/m0;->c:J

    iput-object p5, p0, Log/m0;->d:Lstudio/scillarium/ottnavigator/PlayerActivity$c;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    iget-object v0, p0, Log/m0;->a:Log/i0;

    :try_start_2
    iget-object v1, p0, Log/m0;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Log/i0;->y(Ljava/lang/String;)Z
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_7} :catch_40

    const-wide/16 v1, 0x3e8

    iget-wide v3, p0, Log/m0;->c:J

    cmp-long v5, v3, v1

    if-lez v5, :cond_4d

    :try_start_f
    invoke-virtual {v0}, Log/i0;->j()Z

    move-result v1

    if-nez v1, :cond_4d

    sget-object v1, Lag/g0;->c:Lcc/n;

    iget-object v1, v0, Log/i0;->a:Lnh/u;

    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    new-instance v1, Log/n0;

    invoke-direct {v1, v2, v0, v3, v4}, Log/n0;-><init>(Ljava/lang/ref/WeakReference;Log/i0;J)V

    const-wide/16 v2, 0x0

    cmp-long v0, v5, v2

    if-gtz v0, :cond_42

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_4d

    :catch_40
    move-exception v0

    goto :goto_53

    :cond_42
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_4d
    :goto_4d
    iget-object v0, p0, Log/m0;->d:Lstudio/scillarium/ottnavigator/PlayerActivity$c;

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/PlayerActivity$c;->invoke()Ljava/lang/Object;
    :try_end_52
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_52} :catch_40

    return-void

    :goto_53
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
