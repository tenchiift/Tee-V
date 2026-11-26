###### Class j$.util.stream.m2 (j$.util.stream.m2)
.class public final Lj$/util/stream/m2;
.super Lj$/util/stream/n2;


# instance fields
.field public final synthetic k:I


# direct methods
.method public synthetic constructor <init>(Lj$/util/stream/w3;Lj$/util/Spliterator;Ljava/util/function/LongFunction;Ljava/util/function/BinaryOperator;I)V
    .registers 6

    iput p5, p0, Lj$/util/stream/m2;->k:I

    invoke-direct {p0, p1, p2, p3, p4}, Lj$/util/stream/n2;-><init>(Lj$/util/stream/w3;Lj$/util/Spliterator;Ljava/util/function/LongFunction;Ljava/util/function/BinaryOperator;)V

    return-void
.end method


# virtual methods
.method public final bridge synthetic a()Ljava/lang/Object;
    .registers 2

    iget v0, p0, Lj$/util/stream/m2;->k:I

    packed-switch v0, :pswitch_data_1a

    invoke-virtual {p0}, Lj$/util/stream/n2;->f()Lj$/util/stream/h2;

    move-result-object v0

    return-object v0

    :pswitch_a
    invoke-virtual {p0}, Lj$/util/stream/n2;->f()Lj$/util/stream/h2;

    move-result-object v0

    return-object v0

    :pswitch_f
    invoke-virtual {p0}, Lj$/util/stream/n2;->f()Lj$/util/stream/h2;

    move-result-object v0

    return-object v0

    :pswitch_14
    invoke-virtual {p0}, Lj$/util/stream/n2;->f()Lj$/util/stream/h2;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_1a
    .packed-switch 0x0
        :pswitch_14
        :pswitch_f
        :pswitch_a
    .end packed-switch
.end method

.method public final c(Lj$/util/Spliterator;)Lj$/util/stream/d;
    .registers 3

    iget v0, p0, Lj$/util/stream/m2;->k:I

    packed-switch v0, :pswitch_data_1e

    new-instance v0, Lj$/util/stream/n2;

    invoke-direct {v0, p0, p1}, Lj$/util/stream/n2;-><init>(Lj$/util/stream/n2;Lj$/util/Spliterator;)V

    return-object v0

    :pswitch_b
    new-instance v0, Lj$/util/stream/n2;

    invoke-direct {v0, p0, p1}, Lj$/util/stream/n2;-><init>(Lj$/util/stream/n2;Lj$/util/Spliterator;)V

    return-object v0

    :pswitch_11
    new-instance v0, Lj$/util/stream/n2;

    invoke-direct {v0, p0, p1}, Lj$/util/stream/n2;-><init>(Lj$/util/stream/n2;Lj$/util/Spliterator;)V

    return-object v0

    :pswitch_17
    new-instance v0, Lj$/util/stream/n2;

    invoke-direct {v0, p0, p1}, Lj$/util/stream/n2;-><init>(Lj$/util/stream/n2;Lj$/util/Spliterator;)V

    return-object v0

    nop

    :pswitch_data_1e
    .packed-switch 0x0
        :pswitch_17
        :pswitch_11
        :pswitch_b
    .end packed-switch
.end method
