###### Class j$.util.stream.q (j$.util.stream.q)
.class public final synthetic Lj$/util/stream/q;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/function/DoubleBinaryOperator;
.implements Ljava/util/function/Supplier;
.implements Ljava/util/function/ObjDoubleConsumer;
.implements Ljava/util/function/Predicate;
.implements Ljava/util/function/IntFunction;
.implements Ljava/util/function/ToIntFunction;
.implements Ljava/util/function/IntBinaryOperator;
.implements Ljava/util/function/ObjIntConsumer;
.implements Ljava/util/function/BiConsumer;
.implements Ljava/util/function/ObjLongConsumer;
.implements Ljava/util/function/LongBinaryOperator;
.implements Ljava/util/function/ToLongFunction;
.implements Ljava/util/function/LongFunction;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lj$/util/stream/q;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/lang/Object;D)V
    .registers 7

    check-cast p1, [D

    invoke-static {p1, p2, p3}, Lj$/util/stream/Collectors;->a([DD)V

    const/4 v0, 0x2

    aget-wide v1, p1, v0

    add-double/2addr v1, p2

    aput-wide v1, p1, v0

    return-void
.end method

.method public accept(Ljava/lang/Object;I)V
    .registers 8

    iget v0, p0, Lj$/util/stream/q;->a:I

    packed-switch v0, :pswitch_data_1e

    check-cast p1, [J

    const/4 v0, 0x0

    aget-wide v1, p1, v0

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    aput-wide v1, p1, v0

    const/4 v0, 0x1

    aget-wide v1, p1, v0

    int-to-long v3, p2

    add-long/2addr v1, v3

    aput-wide v1, p1, v0

    return-void

    :pswitch_17
    check-cast p1, Lj$/util/y;

    invoke-virtual {p1, p2}, Lj$/util/y;->accept(I)V

    return-void

    nop

    :pswitch_data_1e
    .packed-switch 0x10
        :pswitch_17
    .end packed-switch
.end method

.method public accept(Ljava/lang/Object;J)V
    .registers 4

    check-cast p1, Lj$/util/a0;

    invoke-virtual {p1, p2, p3}, Lj$/util/a0;->accept(J)V

    return-void
.end method

.method public accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 8

    iget v0, p0, Lj$/util/stream/q;->a:I

    sparse-switch v0, :sswitch_data_2a

    check-cast p1, Lj$/util/a0;

    check-cast p2, Lj$/util/a0;

    invoke-virtual {p1, p2}, Lj$/util/a0;->a(Lj$/util/a0;)V

    return-void

    :sswitch_d
    check-cast p1, [J

    check-cast p2, [J

    const/4 v0, 0x0

    aget-wide v1, p1, v0

    aget-wide v3, p2, v0

    add-long/2addr v1, v3

    aput-wide v1, p1, v0

    const/4 v0, 0x1

    aget-wide v1, p1, v0

    aget-wide v3, p2, v0

    add-long/2addr v1, v3

    aput-wide v1, p1, v0

    return-void

    :sswitch_22
    check-cast p1, Lj$/util/y;

    check-cast p2, Lj$/util/y;

    invoke-virtual {p1, p2}, Lj$/util/y;->a(Lj$/util/y;)V

    return-void

    :sswitch_data_2a
    .sparse-switch
        0x11 -> :sswitch_22
        0x16 -> :sswitch_d
    .end sparse-switch
.end method

.method public synthetic and(Ljava/util/function/Predicate;)Ljava/util/function/Predicate;
    .registers 3

    iget v0, p0, Lj$/util/stream/q;->a:I

    packed-switch v0, :pswitch_data_1a

    :pswitch_5
    invoke-static {p0, p1}, Lj$/util/function/Predicate$-CC;->$default$and(Ljava/util/function/Predicate;Ljava/util/function/Predicate;)Ljava/util/function/Predicate;

    move-result-object p1

    return-object p1

    :pswitch_a
    invoke-static {p0, p1}, Lj$/util/function/Predicate$-CC;->$default$and(Ljava/util/function/Predicate;Ljava/util/function/Predicate;)Ljava/util/function/Predicate;

    move-result-object p1

    return-object p1

    :pswitch_f
    invoke-static {p0, p1}, Lj$/util/function/Predicate$-CC;->$default$and(Ljava/util/function/Predicate;Ljava/util/function/Predicate;)Ljava/util/function/Predicate;

    move-result-object p1

    return-object p1

    :pswitch_14
    invoke-static {p0, p1}, Lj$/util/function/Predicate$-CC;->$default$and(Ljava/util/function/Predicate;Ljava/util/function/Predicate;)Ljava/util/function/Predicate;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_1a
    .packed-switch 0x3
        :pswitch_14
        :pswitch_5
        :pswitch_f
        :pswitch_5
        :pswitch_a
    .end packed-switch
.end method

.method public synthetic andThen(Ljava/util/function/BiConsumer;)Ljava/util/function/BiConsumer;
    .registers 3

    iget v0, p0, Lj$/util/stream/q;->a:I

    sparse-switch v0, :sswitch_data_14

    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->b(Ljava/util/function/BiConsumer;Ljava/util/function/BiConsumer;)Lj$/util/concurrent/t;

    move-result-object p1

    return-object p1

    :sswitch_a
    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->b(Ljava/util/function/BiConsumer;Ljava/util/function/BiConsumer;)Lj$/util/concurrent/t;

    move-result-object p1

    return-object p1

    :sswitch_f
    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->b(Ljava/util/function/BiConsumer;Ljava/util/function/BiConsumer;)Lj$/util/concurrent/t;

    move-result-object p1

    return-object p1

    :sswitch_data_14
    .sparse-switch
        0x11 -> :sswitch_f
        0x16 -> :sswitch_a
    .end sparse-switch
.end method

.method public apply(I)Ljava/lang/Object;
    .registers 3

    iget v0, p0, Lj$/util/stream/q;->a:I

    packed-switch v0, :pswitch_data_14

    :pswitch_5
    new-array p1, p1, [Ljava/lang/Long;

    return-object p1

    :pswitch_8
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_d
    new-array p1, p1, [Ljava/lang/Integer;

    return-object p1

    :pswitch_10
    new-array p1, p1, [Ljava/lang/Object;

    return-object p1

    nop

    :pswitch_data_14
    .packed-switch 0xb
        :pswitch_10
        :pswitch_d
        :pswitch_5
        :pswitch_8
    .end packed-switch
.end method

.method public apply(J)Ljava/lang/Object;
    .registers 3

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public applyAsDouble(DD)D
    .registers 5

    invoke-static {p1, p2, p3, p4}, Ljava/lang/Math;->max(DD)D

    move-result-wide p1

    return-wide p1
.end method

.method public applyAsInt(II)I
    .registers 4

    iget v0, p0, Lj$/util/stream/q;->a:I

    sparse-switch v0, :sswitch_data_12

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1

    :sswitch_a
    add-int/2addr p1, p2

    return p1

    :sswitch_c
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1

    nop

    :sswitch_data_12
    .sparse-switch
        0xf -> :sswitch_c
        0x12 -> :sswitch_a
    .end sparse-switch
.end method

.method public applyAsInt(Ljava/lang/Object;)I
    .registers 2

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public applyAsLong(JJ)J
    .registers 5

    invoke-static {p1, p2, p3, p4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    return-wide p1
.end method

.method public applyAsLong(Ljava/lang/Object;)J
    .registers 4

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public get()Ljava/lang/Object;
    .registers 2

    iget v0, p0, Lj$/util/stream/q;->a:I

    sparse-switch v0, :sswitch_data_2a

    const/4 v0, 0x2

    new-array v0, v0, [J

    return-object v0

    :sswitch_9
    const/4 v0, 0x2

    new-array v0, v0, [J

    return-object v0

    :sswitch_d
    new-instance v0, Lj$/util/stream/j0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    return-object v0

    :sswitch_13
    new-instance v0, Lj$/util/stream/i0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    return-object v0

    :sswitch_19
    new-instance v0, Lj$/util/stream/h0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    return-object v0

    :sswitch_1f
    new-instance v0, Lj$/util/stream/g0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    return-object v0

    :sswitch_25
    const/4 v0, 0x3

    new-array v0, v0, [D

    return-object v0

    nop

    :sswitch_data_2a
    .sparse-switch
        0x1 -> :sswitch_25
        0x4 -> :sswitch_1f
        0x6 -> :sswitch_19
        0x8 -> :sswitch_13
        0xa -> :sswitch_d
        0x14 -> :sswitch_9
    .end sparse-switch
.end method

.method public synthetic negate()Ljava/util/function/Predicate;
    .registers 2

    iget v0, p0, Lj$/util/stream/q;->a:I

    packed-switch v0, :pswitch_data_1a

    :pswitch_5
    invoke-static {p0}, Lj$/util/function/Predicate$-CC;->$default$negate(Ljava/util/function/Predicate;)Ljava/util/function/Predicate;

    move-result-object v0

    return-object v0

    :pswitch_a
    invoke-static {p0}, Lj$/util/function/Predicate$-CC;->$default$negate(Ljava/util/function/Predicate;)Ljava/util/function/Predicate;

    move-result-object v0

    return-object v0

    :pswitch_f
    invoke-static {p0}, Lj$/util/function/Predicate$-CC;->$default$negate(Ljava/util/function/Predicate;)Ljava/util/function/Predicate;

    move-result-object v0

    return-object v0

    :pswitch_14
    invoke-static {p0}, Lj$/util/function/Predicate$-CC;->$default$negate(Ljava/util/function/Predicate;)Ljava/util/function/Predicate;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_1a
    .packed-switch 0x3
        :pswitch_14
        :pswitch_5
        :pswitch_f
        :pswitch_5
        :pswitch_a
    .end packed-switch
.end method

.method public synthetic or(Ljava/util/function/Predicate;)Ljava/util/function/Predicate;
    .registers 3

    iget v0, p0, Lj$/util/stream/q;->a:I

    packed-switch v0, :pswitch_data_1a

    :pswitch_5
    invoke-static {p0, p1}, Lj$/util/function/Predicate$-CC;->$default$or(Ljava/util/function/Predicate;Ljava/util/function/Predicate;)Ljava/util/function/Predicate;

    move-result-object p1

    return-object p1

    :pswitch_a
    invoke-static {p0, p1}, Lj$/util/function/Predicate$-CC;->$default$or(Ljava/util/function/Predicate;Ljava/util/function/Predicate;)Ljava/util/function/Predicate;

    move-result-object p1

    return-object p1

    :pswitch_f
    invoke-static {p0, p1}, Lj$/util/function/Predicate$-CC;->$default$or(Ljava/util/function/Predicate;Ljava/util/function/Predicate;)Ljava/util/function/Predicate;

    move-result-object p1

    return-object p1

    :pswitch_14
    invoke-static {p0, p1}, Lj$/util/function/Predicate$-CC;->$default$or(Ljava/util/function/Predicate;Ljava/util/function/Predicate;)Ljava/util/function/Predicate;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_1a
    .packed-switch 0x3
        :pswitch_14
        :pswitch_5
        :pswitch_f
        :pswitch_5
        :pswitch_a
    .end packed-switch
.end method

.method public test(Ljava/lang/Object;)Z
    .registers 3

    iget v0, p0, Lj$/util/stream/q;->a:I

    packed-switch v0, :pswitch_data_1e

    :pswitch_5
    check-cast p1, Lj$/util/b0;

    iget-object p1, p1, Lj$/util/b0;->a:Ljava/lang/Object;

    if-eqz p1, :cond_d

    const/4 p1, 0x1

    goto :goto_e

    :cond_d
    const/4 p1, 0x0

    :goto_e
    return p1

    :pswitch_f
    check-cast p1, Lj$/util/e0;

    iget-boolean p1, p1, Lj$/util/e0;->a:Z

    return p1

    :pswitch_14
    check-cast p1, Lj$/util/d0;

    iget-boolean p1, p1, Lj$/util/d0;->a:Z

    return p1

    :pswitch_19
    check-cast p1, Lj$/util/c0;

    iget-boolean p1, p1, Lj$/util/c0;->a:Z

    return p1

    :pswitch_data_1e
    .packed-switch 0x3
        :pswitch_19
        :pswitch_5
        :pswitch_14
        :pswitch_5
        :pswitch_f
    .end packed-switch
.end method
