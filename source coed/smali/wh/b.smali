###### Class wh.b (wh.b)
.class public final synthetic Lwh/b;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lwh/e;


# direct methods
.method public synthetic constructor <init>(Lwh/e;I)V
    .registers 3

    iput p2, p0, Lwh/b;->a:I

    iput-object p1, p0, Lwh/b;->b:Lwh/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 7

    iget v0, p0, Lwh/b;->a:I

    iget-object v1, p0, Lwh/b;->b:Lwh/e;

    packed-switch v0, :pswitch_data_3e

    invoke-virtual {v1}, Lwh/e;->b()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_d
    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    new-instance v0, Lwh/e$g;

    invoke-direct {v0, v1}, Lwh/e$g;-><init>(Lwh/e;)V

    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    if-gtz v1, :cond_2f

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_3a

    :cond_2f
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_3a
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_3e
    .packed-switch 0x0
        :pswitch_d
    .end packed-switch
.end method
