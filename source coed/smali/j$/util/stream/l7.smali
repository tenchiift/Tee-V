###### Class j$.util.stream.l7 (j$.util.stream.l7)
.class public final synthetic Lj$/util/stream/l7;
.super Ljava/lang/Object;

# interfaces
.implements Lj$/util/stream/k5;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/util/function/IntConsumer;


# direct methods
.method public synthetic constructor <init>(Ljava/util/function/IntConsumer;I)V
    .registers 3

    iput p2, p0, Lj$/util/stream/l7;->a:I

    iput-object p1, p0, Lj$/util/stream/l7;->b:Ljava/util/function/IntConsumer;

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
.method public final synthetic accept(D)V
    .registers 3

    iget p1, p0, Lj$/util/stream/l7;->a:I

    packed-switch p1, :pswitch_data_10

    invoke-static {}, Lj$/util/stream/w3;->C()V

    const/4 p1, 0x0

    throw p1

    :pswitch_a
    invoke-static {}, Lj$/util/stream/w3;->C()V

    const/4 p1, 0x0

    throw p1

    nop

    :pswitch_data_10
    .packed-switch 0x0
        :pswitch_a
    .end packed-switch
.end method

.method public final accept(I)V
    .registers 3

    iget v0, p0, Lj$/util/stream/l7;->a:I

    packed-switch v0, :pswitch_data_14

    iget-object v0, p0, Lj$/util/stream/l7;->b:Ljava/util/function/IntConsumer;

    check-cast v0, Lj$/util/stream/r6;

    invoke-virtual {v0, p1}, Lj$/util/stream/r6;->accept(I)V

    return-void

    :pswitch_d
    iget-object v0, p0, Lj$/util/stream/l7;->b:Ljava/util/function/IntConsumer;

    invoke-interface {v0, p1}, Ljava/util/function/IntConsumer;->accept(I)V

    return-void

    nop

    :pswitch_data_14
    .packed-switch 0x0
        :pswitch_d
    .end packed-switch
.end method

.method public final synthetic accept(J)V
    .registers 3

    iget p1, p0, Lj$/util/stream/l7;->a:I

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

    iget v0, p0, Lj$/util/stream/l7;->a:I

    packed-switch v0, :pswitch_data_e

    invoke-static {p0, p1}, Lj$/util/stream/w3;->G(Lj$/util/stream/k5;Ljava/lang/Object;)V

    return-void

    :pswitch_9
    invoke-static {p0, p1}, Lj$/util/stream/w3;->G(Lj$/util/stream/k5;Ljava/lang/Object;)V

    return-void

    nop

    :pswitch_data_e
    .packed-switch 0x0
        :pswitch_9
    .end packed-switch
.end method

.method public final synthetic andThen(Ljava/util/function/Consumer;)Ljava/util/function/Consumer;
    .registers 3

    iget v0, p0, Lj$/util/stream/l7;->a:I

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

.method public final synthetic andThen(Ljava/util/function/IntConsumer;)Ljava/util/function/IntConsumer;
    .registers 3

    iget v0, p0, Lj$/util/stream/l7;->a:I

    packed-switch v0, :pswitch_data_10

    invoke-static {p0, p1}, Lj$/util/function/IntConsumer$-CC;->$default$andThen(Ljava/util/function/IntConsumer;Ljava/util/function/IntConsumer;)Ljava/util/function/IntConsumer;

    move-result-object p1

    return-object p1

    :pswitch_a
    invoke-static {p0, p1}, Lj$/util/function/IntConsumer$-CC;->$default$andThen(Ljava/util/function/IntConsumer;Ljava/util/function/IntConsumer;)Ljava/util/function/IntConsumer;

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

    iget p1, p0, Lj$/util/stream/l7;->a:I

    return-void
.end method

.method public final synthetic d(Ljava/lang/Integer;)V
    .registers 3

    iget v0, p0, Lj$/util/stream/l7;->a:I

    packed-switch v0, :pswitch_data_e

    invoke-static {p0, p1}, Lj$/util/stream/w3;->F(Lj$/util/stream/k5;Ljava/lang/Integer;)V

    return-void

    :pswitch_9
    invoke-static {p0, p1}, Lj$/util/stream/w3;->F(Lj$/util/stream/k5;Ljava/lang/Integer;)V

    return-void

    nop

    :pswitch_data_e
    .packed-switch 0x0
        :pswitch_9
    .end packed-switch
.end method

.method public final synthetic e()Z
    .registers 2

    iget v0, p0, Lj$/util/stream/l7;->a:I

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

    iget v0, p0, Lj$/util/stream/l7;->a:I

    return-void
.end method
