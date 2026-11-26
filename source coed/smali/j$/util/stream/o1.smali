###### Class j$.util.stream.o1 (j$.util.stream.o1)
.class public final synthetic Lj$/util/stream/o1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lj$/util/stream/u1;


# direct methods
.method public synthetic constructor <init>(Lj$/util/stream/u1;I)V
    .registers 3

    iput p2, p0, Lj$/util/stream/o1;->a:I

    iput-object p1, p0, Lj$/util/stream/o1;->b:Lj$/util/stream/u1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 3

    iget v0, p0, Lj$/util/stream/o1;->a:I

    packed-switch v0, :pswitch_data_1e

    new-instance v0, Lj$/util/stream/s1;

    iget-object v1, p0, Lj$/util/stream/o1;->b:Lj$/util/stream/u1;

    invoke-direct {v0, v1}, Lj$/util/stream/t1;-><init>(Lj$/util/stream/u1;)V

    return-object v0

    :pswitch_d
    new-instance v0, Lj$/util/stream/q1;

    iget-object v1, p0, Lj$/util/stream/o1;->b:Lj$/util/stream/u1;

    invoke-direct {v0, v1}, Lj$/util/stream/t1;-><init>(Lj$/util/stream/u1;)V

    return-object v0

    :pswitch_15
    new-instance v0, Lj$/util/stream/r1;

    iget-object v1, p0, Lj$/util/stream/o1;->b:Lj$/util/stream/u1;

    invoke-direct {v0, v1}, Lj$/util/stream/t1;-><init>(Lj$/util/stream/u1;)V

    return-object v0

    nop

    :pswitch_data_1e
    .packed-switch 0x0
        :pswitch_15
        :pswitch_d
    .end packed-switch
.end method
