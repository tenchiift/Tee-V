###### Class ig.b (ig.b)
.class public final synthetic Lig/b;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lpc/a;


# direct methods
.method public synthetic constructor <init>(Lpc/a;I)V
    .registers 3

    iput p2, p0, Lig/b;->a:I

    iput-object p1, p0, Lig/b;->b:Lpc/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 7

    iget v0, p0, Lig/b;->a:I

    packed-switch v0, :pswitch_data_46

    iget-object v0, p0, Lig/b;->b:Lpc/a;

    sget-object v1, Lwh/a;->a:Lwh/t0;

    if-nez v1, :cond_e

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_13

    :cond_e
    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    :goto_13
    return-object v0

    :pswitch_14
    iget-object v0, p0, Lig/b;->b:Lpc/a;

    sget-object v1, Lag/g0;->c:Lcc/n;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Lig/c;

    invoke-direct {v3, v0}, Lig/c;-><init>(Lpc/a;)V

    const-wide/16 v4, 0x0

    cmp-long v0, v1, v4

    if-gtz v0, :cond_38

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_43

    :cond_38
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_43
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_46
    .packed-switch 0x0
        :pswitch_14
    .end packed-switch
.end method
