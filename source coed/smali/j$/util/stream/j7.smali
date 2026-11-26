###### Class j$.util.stream.j7 (j$.util.stream.j7)
.class public final synthetic Lj$/util/stream/j7;
.super Ljava/lang/Object;

# interfaces
.implements Lj$/util/stream/j5;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/util/function/DoubleConsumer;


# direct methods
.method public synthetic constructor <init>(Ljava/util/function/DoubleConsumer;I)V
    .registers 3

    iput p2, p0, Lj$/util/stream/j7;->a:I

    iput-object p1, p0, Lj$/util/stream/j7;->b:Ljava/util/function/DoubleConsumer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final synthetic a(J)V
    .registers 3

    return-void
.end method

.method private final synthetic b(J)V
    .registers 3

    return-void
.end method

.method private final synthetic f()V
    .registers 1

    return-void
.end method

.method private final synthetic g()V
    .registers 1

    return-void
.end method


# virtual methods
.method public final accept(D)V
    .registers 4

    iget v0, p0, Lj$/util/stream/j7;->a:I

    packed-switch v0, :pswitch_data_14

    iget-object v0, p0, Lj$/util/stream/j7;->b:Ljava/util/function/DoubleConsumer;

    check-cast v0, Lj$/util/stream/p6;

    invoke-virtual {v0, p1, p2}, Lj$/util/stream/p6;->accept(D)V

    return-void

    :pswitch_d
    iget-object v0, p0, Lj$/util/stream/j7;->b:Ljava/util/function/DoubleConsumer;

    invoke-interface {v0, p1, p2}, Ljava/util/function/DoubleConsumer;->accept(D)V

    return-void

    nop

    :pswitch_data_14
    .packed-switch 0x0
        :pswitch_d
    .end packed-switch
.end method

.method public final synthetic accept(I)V
    .registers 2

    iget p1, p0, Lj$/util/stream/j7;->a:I

    packed-switch p1, :pswitch_data_10

    invoke-static {}, Lj$/util/stream/w3;->J()V

    const/4 p1, 0x0

    throw p1

    :pswitch_a
    invoke-static {}, Lj$/util/stream/w3;->J()V

    const/4 p1, 0x0

    throw p1

    nop

    :pswitch_data_10
    .packed-switch 0x0
        :pswitch_a
    .end packed-switch
.end method

.method public final synthetic accept(J)V
    .registers 3

    iget p1, p0, Lj$/util/stream/j7;->a:I

    packed-switch p1, :pswitch_data_10

    invoke-static {}, Lj$/util/stream/w3;->K()V

    const/4 p1, 0x0

    throw p1

    :pswitch_a
    invoke-static {}, Lj$/util/stream/w3;->K()V

    const/4 p1, 0x0

    throw p1

    nop

    :pswitch_data_10
    .packed-switch 0x0
        :pswitch_a
    .end packed-switch
.end method

.method public final bridge synthetic accept(Ljava/lang/Object;)V
    .registers 3

    iget v0, p0, Lj$/util/stream/j7;->a:I

    packed-switch v0, :pswitch_data_e

    invoke-static {p0, p1}, Lj$/util/stream/w3;->E(Lj$/util/stream/j5;Ljava/lang/Object;)V

    return-void

    :pswitch_9
    invoke-static {p0, p1}, Lj$/util/stream/w3;->E(Lj$/util/stream/j5;Ljava/lang/Object;)V

    return-void

    nop

    :pswitch_data_e
    .packed-switch 0x0
        :pswitch_9
    .end packed-switch
.end method

.method public final synthetic andThen(Ljava/util/function/Consumer;)Ljava/util/function/Consumer;
    .registers 3

    iget v0, p0, Lj$/util/stream/j7;->a:I

    packed-switch v0, :pswitch_data_10

    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->c(Ljava/util/function/Consumer;Ljava/util/function/Consumer;)Lj$/util/concurrent/t;

    move-result-object p1

    return-object p1

    :pswitch_a
    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->c(Ljava/util/function/Consumer;Ljava/util/function/Consumer;)Lj$/util/concurrent/t;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_10
    .packed-switch 0x0
        :pswitch_a
    .end packed-switch
.end method

.method public final synthetic andThen(Ljava/util/function/DoubleConsumer;)Ljava/util/function/DoubleConsumer;
    .registers 3

    iget v0, p0, Lj$/util/stream/j7;->a:I

    packed-switch v0, :pswitch_data_10

    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->d(Ljava/util/function/DoubleConsumer;Ljava/util/function/DoubleConsumer;)Lj$/util/function/b;

    move-result-object p1

    return-object p1

    :pswitch_a
    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->d(Ljava/util/function/DoubleConsumer;Ljava/util/function/DoubleConsumer;)Lj$/util/function/b;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_10
    .packed-switch 0x0
        :pswitch_a
    .end packed-switch
.end method

.method public final synthetic c(J)V
    .registers 3

    iget p1, p0, Lj$/util/stream/j7;->a:I

    return-void
.end method

.method public final synthetic e()Z
    .registers 2

    iget v0, p0, Lj$/util/stream/j7;->a:I

    packed-switch v0, :pswitch_data_a

    const/4 v0, 0x0

    return v0

    :pswitch_7
    const/4 v0, 0x0

    return v0

    nop

    :pswitch_data_a
    .packed-switch 0x0
        :pswitch_7
    .end packed-switch
.end method

.method public final synthetic end()V
    .registers 2

    iget v0, p0, Lj$/util/stream/j7;->a:I

    return-void
.end method

.method public final synthetic n(Ljava/lang/Double;)V
    .registers 3

    iget v0, p0, Lj$/util/stream/j7;->a:I

    packed-switch v0, :pswitch_data_e

    invoke-static {p0, p1}, Lj$/util/stream/w3;->D(Lj$/util/stream/j5;Ljava/lang/Double;)V

    return-void

    :pswitch_9
    invoke-static {p0, p1}, Lj$/util/stream/w3;->D(Lj$/util/stream/j5;Ljava/lang/Double;)V

    return-void

    nop

    :pswitch_data_e
    .packed-switch 0x0
        :pswitch_9
    .end packed-switch
.end method
