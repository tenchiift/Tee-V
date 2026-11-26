###### Class ah.v3 (ah.v3)
.class public final synthetic Lah/v3;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lpc/a;


# direct methods
.method public synthetic constructor <init>(Lpc/a;I)V
    .registers 3

    iput p2, p0, Lah/v3;->a:I

    iput-object p1, p0, Lah/v3;->b:Lpc/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 2

    iget v0, p0, Lah/v3;->a:I

    packed-switch v0, :pswitch_data_18

    iget-object v0, p0, Lah/v3;->b:Lpc/a;

    if-eqz v0, :cond_c

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_c
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_f
    iget-object v0, p0, Lah/v3;->b:Lpc/a;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_18
    .packed-switch 0x0
        :pswitch_f
    .end packed-switch
.end method
