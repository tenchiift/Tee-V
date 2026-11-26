###### Class j$.util.stream.v8 (j$.util.stream.v8)
.class public final Lj$/util/stream/v8;
.super Lj$/util/stream/z8;

# interfaces
.implements Ljava/util/function/DoubleConsumer;
.implements Lj$/util/v0;


# instance fields
.field public e:D

.field public final synthetic f:I


# direct methods
.method public synthetic constructor <init>(Lj$/util/Spliterator;I)V
    .registers 3

    iput p2, p0, Lj$/util/stream/v8;->f:I

    invoke-direct {p0, p1}, Lj$/util/stream/z8;-><init>(Lj$/util/Spliterator;)V

    return-void
.end method

.method public synthetic constructor <init>(Lj$/util/Spliterator;Lj$/util/stream/z8;I)V
    .registers 4

    iput p3, p0, Lj$/util/stream/v8;->f:I

    invoke-direct {p0, p1, p2}, Lj$/util/stream/z8;-><init>(Lj$/util/Spliterator;Lj$/util/stream/z8;)V

    return-void
.end method


# virtual methods
.method public final accept(D)V
    .registers 4

    iget v0, p0, Lj$/util/stream/z8;->d:I

    add-int/lit8 v0, v0, 0x1

    and-int/lit8 v0, v0, 0x3f

    iput v0, p0, Lj$/util/stream/z8;->d:I

    iput-wide p1, p0, Lj$/util/stream/v8;->e:D

    return-void
.end method

.method public final synthetic andThen(Ljava/util/function/DoubleConsumer;)Ljava/util/function/DoubleConsumer;
    .registers 2

    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->d(Ljava/util/function/DoubleConsumer;Ljava/util/function/DoubleConsumer;)Lj$/util/function/b;

    move-result-object p1

    return-object p1
.end method

.method public final b(Lj$/util/Spliterator;)Lj$/util/Spliterator;
    .registers 4

    iget v0, p0, Lj$/util/stream/v8;->f:I

    packed-switch v0, :pswitch_data_18

    check-cast p1, Lj$/util/v0;

    new-instance v0, Lj$/util/stream/v8;

    const/4 v1, 0x1

    invoke-direct {v0, p1, p0, v1}, Lj$/util/stream/v8;-><init>(Lj$/util/Spliterator;Lj$/util/stream/z8;I)V

    return-object v0

    :pswitch_e
    check-cast p1, Lj$/util/v0;

    new-instance v0, Lj$/util/stream/v8;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p0, v1}, Lj$/util/stream/v8;-><init>(Lj$/util/Spliterator;Lj$/util/stream/z8;I)V

    return-object v0

    nop

    :pswitch_data_18
    .packed-switch 0x0
        :pswitch_e
    .end packed-switch
.end method

.method public final bridge synthetic forEachRemaining(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Ljava/util/function/DoubleConsumer;

    invoke-virtual {p0, p1}, Lj$/util/stream/v8;->forEachRemaining(Ljava/util/function/DoubleConsumer;)V

    return-void
.end method

.method public final synthetic forEachRemaining(Ljava/util/function/Consumer;)V
    .registers 2

    invoke-static {p0, p1}, Lj$/util/e;->a(Lj$/util/v0;Ljava/util/function/Consumer;)V

    return-void
.end method

.method public final forEachRemaining(Ljava/util/function/DoubleConsumer;)V
    .registers 3

    :cond_0
    invoke-interface {p0, p1}, Lj$/util/v0;->tryAdvance(Ljava/util/function/DoubleConsumer;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void
.end method

.method public bridge synthetic tryAdvance(Ljava/lang/Object;)Z
    .registers 3

    iget v0, p0, Lj$/util/stream/v8;->f:I

    packed-switch v0, :pswitch_data_14

    check-cast p1, Ljava/util/function/DoubleConsumer;

    invoke-virtual {p0, p1}, Lj$/util/stream/v8;->tryAdvance(Ljava/util/function/DoubleConsumer;)Z

    move-result p1

    return p1

    :pswitch_c
    check-cast p1, Ljava/util/function/DoubleConsumer;

    invoke-virtual {p0, p1}, Lj$/util/stream/v8;->tryAdvance(Ljava/util/function/DoubleConsumer;)Z

    const/4 p1, 0x0

    return p1

    nop

    :pswitch_data_14
    .packed-switch 0x1
        :pswitch_c
    .end packed-switch
.end method

.method public final synthetic tryAdvance(Ljava/util/function/Consumer;)Z
    .registers 2

    invoke-static {p0, p1}, Lj$/util/e;->f(Lj$/util/v0;Ljava/util/function/Consumer;)Z

    move-result p1

    return p1
.end method

.method public final tryAdvance(Ljava/util/function/DoubleConsumer;)Z
    .registers 5

    iget v0, p0, Lj$/util/stream/v8;->f:I

    packed-switch v0, :pswitch_data_54

    iget-boolean p1, p0, Lj$/util/stream/z8;->c:Z

    if-eqz p1, :cond_21

    invoke-virtual {p0}, Lj$/util/stream/z8;->a()Z

    move-result p1

    if-eqz p1, :cond_21

    iget-object p1, p0, Lj$/util/stream/z8;->a:Lj$/util/Spliterator;

    check-cast p1, Lj$/util/v0;

    invoke-interface {p1, p0}, Lj$/util/v0;->tryAdvance(Ljava/util/function/DoubleConsumer;)Z

    move-result p1

    if-nez p1, :cond_1a

    goto :goto_21

    :cond_1a
    iget-wide v0, p0, Lj$/util/stream/v8;->e:D

    const/4 p1, 0x0

    invoke-interface {p1, v0, v1}, Ljava/util/function/DoublePredicate;->test(D)Z

    throw p1

    :cond_21
    :goto_21
    const/4 p1, 0x0

    iput-boolean p1, p0, Lj$/util/stream/z8;->c:Z

    return p1

    :pswitch_25
    iget-boolean v0, p0, Lj$/util/stream/z8;->c:Z

    iget-object v1, p0, Lj$/util/stream/z8;->a:Lj$/util/Spliterator;

    if-eqz v0, :cond_4c

    const/4 v0, 0x0

    iput-boolean v0, p0, Lj$/util/stream/z8;->c:Z

    check-cast v1, Lj$/util/v0;

    invoke-interface {v1, p0}, Lj$/util/v0;->tryAdvance(Ljava/util/function/DoubleConsumer;)Z

    move-result v0

    if-eqz v0, :cond_44

    invoke-virtual {p0}, Lj$/util/stream/z8;->a()Z

    move-result v1

    if-nez v1, :cond_3d

    goto :goto_44

    :cond_3d
    iget-wide v0, p0, Lj$/util/stream/v8;->e:D

    const/4 p1, 0x0

    invoke-interface {p1, v0, v1}, Ljava/util/function/DoublePredicate;->test(D)Z

    throw p1

    :cond_44
    :goto_44
    if-eqz v0, :cond_52

    iget-wide v1, p0, Lj$/util/stream/v8;->e:D

    invoke-interface {p1, v1, v2}, Ljava/util/function/DoubleConsumer;->accept(D)V

    goto :goto_52

    :cond_4c
    check-cast v1, Lj$/util/v0;

    invoke-interface {v1, p1}, Lj$/util/v0;->tryAdvance(Ljava/util/function/DoubleConsumer;)Z

    move-result v0

    :cond_52
    :goto_52
    return v0

    nop

    :pswitch_data_54
    .packed-switch 0x0
        :pswitch_25
    .end packed-switch
.end method

.method public bridge synthetic trySplit()Lj$/util/Spliterator;
    .registers 2

    iget v0, p0, Lj$/util/stream/v8;->f:I

    packed-switch v0, :pswitch_data_10

    invoke-super {p0}, Lj$/util/stream/z8;->trySplit()Lj$/util/Spliterator;

    move-result-object v0

    return-object v0

    :pswitch_a
    invoke-virtual {p0}, Lj$/util/stream/v8;->trySplit()Lj$/util/v0;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_10
    .packed-switch 0x1
        :pswitch_a
    .end packed-switch
.end method

.method public bridge synthetic trySplit()Lj$/util/e1;
    .registers 2

    iget v0, p0, Lj$/util/stream/v8;->f:I

    packed-switch v0, :pswitch_data_10

    invoke-super {p0}, Lj$/util/stream/z8;->trySplit()Lj$/util/e1;

    move-result-object v0

    return-object v0

    :pswitch_a
    invoke-virtual {p0}, Lj$/util/stream/v8;->trySplit()Lj$/util/v0;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_10
    .packed-switch 0x1
        :pswitch_a
    .end packed-switch
.end method

.method public trySplit()Lj$/util/v0;
    .registers 2

    iget v0, p0, Lj$/util/stream/v8;->f:I

    packed-switch v0, :pswitch_data_1c

    invoke-super {p0}, Lj$/util/stream/z8;->trySplit()Lj$/util/v0;

    move-result-object v0

    return-object v0

    :pswitch_a
    iget-object v0, p0, Lj$/util/stream/z8;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x0

    goto :goto_1a

    :cond_14
    invoke-super {p0}, Lj$/util/stream/z8;->trySplit()Lj$/util/Spliterator;

    move-result-object v0

    check-cast v0, Lj$/util/v0;

    :goto_1a
    return-object v0

    nop

    :pswitch_data_1c
    .packed-switch 0x1
        :pswitch_a
    .end packed-switch
.end method
