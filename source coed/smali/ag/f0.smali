###### Class ag.f0 (ag.f0)
.class public final synthetic Lag/f0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lpc/a;


# direct methods
.method public synthetic constructor <init>(Lpc/a;I)V
    .registers 3

    iput p2, p0, Lag/f0;->a:I

    iput-object p1, p0, Lag/f0;->b:Lpc/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget v0, p0, Lag/f0;->a:I

    packed-switch v0, :pswitch_data_1e

    iget-object v0, p0, Lag/f0;->b:Lpc/a;

    :try_start_7
    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;
    :try_end_a
    .catch Ljava/lang/InterruptedException; {:try_start_7 .. :try_end_a} :catch_10
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_a} :catch_b

    goto :goto_10

    :catch_b
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :catch_10
    :goto_10
    return-void

    :pswitch_11
    iget-object v0, p0, Lag/f0;->b:Lpc/a;

    :try_start_13
    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;
    :try_end_16
    .catch Ljava/lang/InterruptedException; {:try_start_13 .. :try_end_16} :catch_1c
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_16} :catch_17

    goto :goto_1c

    :catch_17
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :catch_1c
    :goto_1c
    return-void

    nop

    :pswitch_data_1e
    .packed-switch 0x0
        :pswitch_11
    .end packed-switch
.end method
