###### Class j$.util.stream.n (j$.util.stream.n)
.class public final Lj$/util/stream/n;
.super Lj$/util/stream/i5;


# instance fields
.field public final synthetic b:I

.field public c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lj$/util/stream/a;Lj$/util/stream/m5;I)V
    .registers 4

    iput p3, p0, Lj$/util/stream/n;->b:I

    iput-object p1, p0, Lj$/util/stream/n;->c:Ljava/lang/Object;

    invoke-direct {p0, p2}, Lj$/util/stream/i5;-><init>(Lj$/util/stream/m5;)V

    return-void
.end method

.method public synthetic constructor <init>(Lj$/util/stream/m5;)V
    .registers 3

    const/4 v0, 0x0

    iput v0, p0, Lj$/util/stream/n;->b:I

    invoke-direct {p0, p1}, Lj$/util/stream/i5;-><init>(Lj$/util/stream/m5;)V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    iget v0, p0, Lj$/util/stream/n;->b:I

    packed-switch v0, :pswitch_data_8a

    iget-object v0, p0, Lj$/util/stream/n;->c:Ljava/lang/Object;

    check-cast v0, Lj$/util/stream/x;

    iget-object v0, v0, Lj$/util/stream/x;->t:Ljava/lang/Object;

    check-cast v0, Ljava/util/function/ToDoubleFunction;

    invoke-interface {v0, p1}, Ljava/util/function/ToDoubleFunction;->applyAsDouble(Ljava/lang/Object;)D

    move-result-wide v0

    iget-object p1, p0, Lj$/util/stream/i5;->a:Lj$/util/stream/m5;

    invoke-interface {p1, v0, v1}, Lj$/util/stream/m5;->accept(D)V

    return-void

    :pswitch_17
    iget-object v0, p0, Lj$/util/stream/n;->c:Ljava/lang/Object;

    check-cast v0, Lj$/util/stream/g1;

    iget-object v0, v0, Lj$/util/stream/g1;->t:Ljava/lang/Object;

    check-cast v0, Ljava/util/function/ToLongFunction;

    invoke-interface {v0, p1}, Ljava/util/function/ToLongFunction;->applyAsLong(Ljava/lang/Object;)J

    move-result-wide v0

    iget-object p1, p0, Lj$/util/stream/i5;->a:Lj$/util/stream/m5;

    invoke-interface {p1, v0, v1}, Lj$/util/stream/m5;->accept(J)V

    return-void

    :pswitch_29
    iget-object v0, p0, Lj$/util/stream/n;->c:Ljava/lang/Object;

    check-cast v0, Lj$/util/stream/v0;

    iget-object v0, v0, Lj$/util/stream/v0;->t:Ljava/lang/Object;

    check-cast v0, Ljava/util/function/ToIntFunction;

    invoke-interface {v0, p1}, Ljava/util/function/ToIntFunction;->applyAsInt(Ljava/lang/Object;)I

    move-result p1

    iget-object v0, p0, Lj$/util/stream/i5;->a:Lj$/util/stream/m5;

    invoke-interface {v0, p1}, Lj$/util/stream/m5;->accept(I)V

    return-void

    :pswitch_3b
    iget-object v0, p0, Lj$/util/stream/n;->c:Ljava/lang/Object;

    check-cast v0, Lj$/util/stream/s;

    iget-object v0, v0, Lj$/util/stream/s;->t:Ljava/lang/Object;

    check-cast v0, Ljava/util/function/Function;

    invoke-interface {v0, p1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iget-object v0, p0, Lj$/util/stream/i5;->a:Lj$/util/stream/m5;

    invoke-interface {v0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void

    :pswitch_4d
    iget-object v0, p0, Lj$/util/stream/n;->c:Ljava/lang/Object;

    check-cast v0, Lj$/util/stream/s;

    iget-object v0, v0, Lj$/util/stream/s;->t:Ljava/lang/Object;

    check-cast v0, Ljava/util/function/Predicate;

    invoke-interface {v0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_60

    iget-object v0, p0, Lj$/util/stream/i5;->a:Lj$/util/stream/m5;

    invoke-interface {v0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_60
    return-void

    :pswitch_61
    iget-object v0, p0, Lj$/util/stream/n;->c:Ljava/lang/Object;

    check-cast v0, Lj$/util/stream/s;

    iget-object v0, v0, Lj$/util/stream/s;->t:Ljava/lang/Object;

    check-cast v0, Ljava/util/function/Consumer;

    invoke-interface {v0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    iget-object v0, p0, Lj$/util/stream/i5;->a:Lj$/util/stream/m5;

    invoke-interface {v0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void

    :pswitch_72
    iget-object v0, p0, Lj$/util/stream/n;->c:Ljava/lang/Object;

    check-cast v0, Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_88

    iget-object v0, p0, Lj$/util/stream/n;->c:Ljava/lang/Object;

    check-cast v0, Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lj$/util/stream/i5;->a:Lj$/util/stream/m5;

    invoke-interface {v0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_88
    return-void

    nop

    :pswitch_data_8a
    .packed-switch 0x0
        :pswitch_72
        :pswitch_61
        :pswitch_4d
        :pswitch_3b
        :pswitch_29
        :pswitch_17
    .end packed-switch
.end method

.method public c(J)V
    .registers 5

    iget v0, p0, Lj$/util/stream/n;->b:I

    packed-switch v0, :pswitch_data_20

    :pswitch_5
    invoke-super {p0, p1, p2}, Lj$/util/stream/i5;->c(J)V

    return-void

    :pswitch_9
    iget-object p1, p0, Lj$/util/stream/i5;->a:Lj$/util/stream/m5;

    const-wide/16 v0, -0x1

    invoke-interface {p1, v0, v1}, Lj$/util/stream/m5;->c(J)V

    return-void

    :pswitch_11
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lj$/util/stream/n;->c:Ljava/lang/Object;

    iget-object p1, p0, Lj$/util/stream/i5;->a:Lj$/util/stream/m5;

    const-wide/16 v0, -0x1

    invoke-interface {p1, v0, v1}, Lj$/util/stream/m5;->c(J)V

    return-void

    :pswitch_data_20
    .packed-switch 0x0
        :pswitch_11
        :pswitch_5
        :pswitch_9
    .end packed-switch
.end method

.method public end()V
    .registers 2

    iget v0, p0, Lj$/util/stream/n;->b:I

    packed-switch v0, :pswitch_data_12

    invoke-super {p0}, Lj$/util/stream/i5;->end()V

    return-void

    :pswitch_9
    const/4 v0, 0x0

    iput-object v0, p0, Lj$/util/stream/n;->c:Ljava/lang/Object;

    iget-object v0, p0, Lj$/util/stream/i5;->a:Lj$/util/stream/m5;

    invoke-interface {v0}, Lj$/util/stream/m5;->end()V

    return-void

    :pswitch_data_12
    .packed-switch 0x0
        :pswitch_9
    .end packed-switch
.end method
