###### Class studio.scillarium.ottnavigator.e (studio.scillarium.ottnavigator.e)
.class public final Lstudio/scillarium/ottnavigator/e;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lng/h;

.field public final synthetic b:Log/i0;


# direct methods
.method public constructor <init>(Lng/h;Log/i0;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/e;->a:Lng/h;

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/e;->b:Log/i0;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 7

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/e;->a:Lng/h;

    invoke-virtual {v0}, Lng/h;->A()Lfg/c;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-static {v3, v1, v2}, Lah/k5;->e(Ljh/j;Lfg/c;I)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_13

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_14

    :cond_13
    const/4 v1, 0x0

    :goto_14
    const/16 v2, 0x1e

    if-le v1, v2, :cond_4d

    invoke-virtual {v0}, Lng/h;->q()I

    move-result v0

    if-ge v1, v0, :cond_4d

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    new-instance v0, Ljg/j0;

    iget-object v4, p0, Lstudio/scillarium/ottnavigator/e;->b:Log/i0;

    invoke-direct {v0, v1, v4}, Ljg/j0;-><init>(ILog/i0;)V

    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    if-gtz v1, :cond_42

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_4d

    :cond_42
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_4d
    :goto_4d
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
