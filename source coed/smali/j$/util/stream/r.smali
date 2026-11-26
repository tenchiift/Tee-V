###### Class j$.util.stream.r (j$.util.stream.r)
.class public final Lj$/util/stream/r;
.super Lj$/util/stream/f5;


# instance fields
.field public final synthetic b:I

.field public final synthetic c:Lj$/util/stream/a;


# direct methods
.method public synthetic constructor <init>(Lj$/util/stream/a;Lj$/util/stream/m5;I)V
    .registers 4

    iput p3, p0, Lj$/util/stream/r;->b:I

    iput-object p1, p0, Lj$/util/stream/r;->c:Lj$/util/stream/a;

    invoke-direct {p0, p2}, Lj$/util/stream/f5;-><init>(Lj$/util/stream/m5;)V

    return-void
.end method


# virtual methods
.method public final accept(D)V
    .registers 4

    iget v0, p0, Lj$/util/stream/r;->b:I

    packed-switch v0, :pswitch_data_58

    iget-object v0, p0, Lj$/util/stream/r;->c:Lj$/util/stream/a;

    check-cast v0, Lj$/util/stream/x;

    iget-object v0, v0, Lj$/util/stream/x;->t:Ljava/lang/Object;

    check-cast v0, Ljava/util/function/DoubleConsumer;

    invoke-interface {v0, p1, p2}, Ljava/util/function/DoubleConsumer;->accept(D)V

    iget-object v0, p0, Lj$/util/stream/f5;->a:Lj$/util/stream/m5;

    invoke-interface {v0, p1, p2}, Lj$/util/stream/m5;->accept(D)V

    return-void

    :pswitch_16
    iget-object v0, p0, Lj$/util/stream/r;->c:Lj$/util/stream/a;

    check-cast v0, Lj$/util/stream/t;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    invoke-interface {v0, p1, p2}, Ljava/util/function/DoublePredicate;->test(D)Z

    throw v0

    :pswitch_22
    iget-object v0, p0, Lj$/util/stream/r;->c:Lj$/util/stream/a;

    check-cast v0, Lj$/util/stream/v;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    invoke-interface {v0, p1, p2}, Ljava/util/function/DoubleToLongFunction;->applyAsLong(D)J

    throw v0

    :pswitch_2e
    iget-object v0, p0, Lj$/util/stream/r;->c:Lj$/util/stream/a;

    check-cast v0, Lj$/util/stream/u;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    invoke-interface {v0, p1, p2}, Ljava/util/function/DoubleToIntFunction;->applyAsInt(D)I

    throw v0

    :pswitch_3a
    iget-object v0, p0, Lj$/util/stream/r;->c:Lj$/util/stream/a;

    check-cast v0, Lj$/util/stream/t;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    invoke-interface {v0, p1, p2}, Ljava/util/function/DoubleUnaryOperator;->applyAsDouble(D)D

    throw v0

    :pswitch_46
    iget-object v0, p0, Lj$/util/stream/r;->c:Lj$/util/stream/a;

    check-cast v0, Lj$/util/stream/s;

    iget-object v0, v0, Lj$/util/stream/s;->t:Ljava/lang/Object;

    check-cast v0, Ljava/util/function/DoubleFunction;

    invoke-interface {v0, p1, p2}, Ljava/util/function/DoubleFunction;->apply(D)Ljava/lang/Object;

    move-result-object p1

    iget-object p2, p0, Lj$/util/stream/f5;->a:Lj$/util/stream/m5;

    invoke-interface {p2, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void

    :pswitch_data_58
    .packed-switch 0x0
        :pswitch_46
        :pswitch_3a
        :pswitch_2e
        :pswitch_22
        :pswitch_16
    .end packed-switch
.end method

.method public c(J)V
    .registers 5

    iget v0, p0, Lj$/util/stream/r;->b:I

    packed-switch v0, :pswitch_data_12

    invoke-super {p0, p1, p2}, Lj$/util/stream/f5;->c(J)V

    return-void

    :pswitch_9
    iget-object p1, p0, Lj$/util/stream/f5;->a:Lj$/util/stream/m5;

    const-wide/16 v0, -0x1

    invoke-interface {p1, v0, v1}, Lj$/util/stream/m5;->c(J)V

    return-void

    nop

    :pswitch_data_12
    .packed-switch 0x4
        :pswitch_9
    .end packed-switch
.end method
