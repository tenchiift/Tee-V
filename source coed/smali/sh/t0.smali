###### Class sh.t0 (sh.t0)
.class public final synthetic Lsh/t0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lsh/q1;


# direct methods
.method public synthetic constructor <init>(Lsh/q1;I)V
    .registers 3

    iput p2, p0, Lsh/t0;->a:I

    iput-object p1, p0, Lsh/t0;->b:Lsh/q1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    iget v0, p0, Lsh/t0;->a:I

    packed-switch v0, :pswitch_data_24

    iget-object v0, p0, Lsh/t0;->b:Lsh/q1;

    invoke-virtual {v0}, Lsh/q1;->y()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_d
    iget-object v0, p0, Lsh/t0;->b:Lsh/q1;

    invoke-virtual {v0}, Lsh/q1;->y()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_15
    new-instance v0, Lsh/s0;

    const/4 v1, 0x1

    iget-object v2, p0, Lsh/t0;->b:Lsh/q1;

    invoke-direct {v0, v2, v1}, Lsh/s0;-><init>(Lsh/q1;I)V

    invoke-virtual {v2, v0}, Lsh/q1;->D(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_24
    .packed-switch 0x0
        :pswitch_15
        :pswitch_d
    .end packed-switch
.end method
