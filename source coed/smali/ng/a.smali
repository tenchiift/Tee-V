###### Class ng.a (ng.a)
.class public final synthetic Lng/a;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lpc/a;


# direct methods
.method public synthetic constructor <init>(Lpc/a;I)V
    .registers 3

    iput p2, p0, Lng/a;->a:I

    iput-object p1, p0, Lng/a;->b:Lpc/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 2

    iget v0, p0, Lng/a;->a:I

    packed-switch v0, :pswitch_data_22

    iget-object v0, p0, Lng/a;->b:Lpc/a;

    if-eqz v0, :cond_c

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_c
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_f
    iget-object v0, p0, Lng/a;->b:Lpc/a;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_17
    iget-object v0, p0, Lng/a;->b:Lpc/a;

    if-eqz v0, :cond_1e

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_1e
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_22
    .packed-switch 0x0
        :pswitch_17
        :pswitch_f
    .end packed-switch
.end method
