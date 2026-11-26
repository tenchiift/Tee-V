###### Class j$.util.stream.c1 (j$.util.stream.c1)
.class public final synthetic Lj$/util/stream/c1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/function/ObjLongConsumer;
.implements Ljava/util/function/BiConsumer;
.implements Ljava/util/function/LongBinaryOperator;
.implements Ljava/util/function/Consumer;
.implements Ljava/util/function/IntFunction;
.implements Ljava/util/function/LongFunction;
.implements Ljava/util/function/BinaryOperator;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lj$/util/stream/c1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final accept$j$$util$stream$Node$$ExternalSyntheticLambda0(Ljava/lang/Object;)V
    .registers 2

    return-void
.end method

.method private final accept$j$$util$stream$StreamSpliterators$SliceSpliterator$OfRef$$ExternalSyntheticLambda0(Ljava/lang/Object;)V
    .registers 2

    return-void
.end method

.method private final accept$j$$util$stream$StreamSpliterators$SliceSpliterator$OfRef$$ExternalSyntheticLambda1(Ljava/lang/Object;)V
    .registers 2

    return-void
.end method


# virtual methods
.method public accept(Ljava/lang/Object;)V
    .registers 2

    iget p1, p0, Lj$/util/stream/c1;->a:I

    return-void
.end method

.method public accept(Ljava/lang/Object;J)V
    .registers 9

    check-cast p1, [J

    const/4 v0, 0x0

    aget-wide v1, p1, v0

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    aput-wide v1, p1, v0

    const/4 v0, 0x1

    aget-wide v1, p1, v0

    add-long/2addr v1, p2

    aput-wide v1, p1, v0

    return-void
.end method

.method public accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 8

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
.end method

.method public synthetic andThen(Ljava/util/function/BiConsumer;)Ljava/util/function/BiConsumer;
    .registers 2

    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->b(Ljava/util/function/BiConsumer;Ljava/util/function/BiConsumer;)Lj$/util/concurrent/t;

    move-result-object p1

    return-object p1
.end method

.method public synthetic andThen(Ljava/util/function/Function;)Ljava/util/function/BiFunction;
    .registers 3

    iget v0, p0, Lj$/util/stream/c1;->a:I

    packed-switch v0, :pswitch_data_1a

    :pswitch_5
    invoke-static {p0, p1}, Lj$/util/function/BiFunction$-CC;->$default$andThen(Ljava/util/function/BiFunction;Ljava/util/function/Function;)Ljava/util/function/BiFunction;

    move-result-object p1

    return-object p1

    :pswitch_a
    invoke-static {p0, p1}, Lj$/util/function/BiFunction$-CC;->$default$andThen(Ljava/util/function/BiFunction;Ljava/util/function/Function;)Ljava/util/function/BiFunction;

    move-result-object p1

    return-object p1

    :pswitch_f
    invoke-static {p0, p1}, Lj$/util/function/BiFunction$-CC;->$default$andThen(Ljava/util/function/BiFunction;Ljava/util/function/Function;)Ljava/util/function/BiFunction;

    move-result-object p1

    return-object p1

    :pswitch_14
    invoke-static {p0, p1}, Lj$/util/function/BiFunction$-CC;->$default$andThen(Ljava/util/function/BiFunction;Ljava/util/function/Function;)Ljava/util/function/BiFunction;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_1a
    .packed-switch 0x7
        :pswitch_14
        :pswitch_5
        :pswitch_f
        :pswitch_5
        :pswitch_a
    .end packed-switch
.end method

.method public synthetic andThen(Ljava/util/function/Consumer;)Ljava/util/function/Consumer;
    .registers 3

    iget v0, p0, Lj$/util/stream/c1;->a:I

    sparse-switch v0, :sswitch_data_14

    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->c(Ljava/util/function/Consumer;Ljava/util/function/Consumer;)Lj$/util/concurrent/t;

    move-result-object p1

    return-object p1

    :sswitch_a
    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->c(Ljava/util/function/Consumer;Ljava/util/function/Consumer;)Lj$/util/concurrent/t;

    move-result-object p1

    return-object p1

    :sswitch_f
    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->c(Ljava/util/function/Consumer;Ljava/util/function/Consumer;)Lj$/util/concurrent/t;

    move-result-object p1

    return-object p1

    :sswitch_data_14
    .sparse-switch
        0x4 -> :sswitch_f
        0x11 -> :sswitch_a
    .end sparse-switch
.end method

.method public apply(I)Ljava/lang/Object;
    .registers 3

    iget v0, p0, Lj$/util/stream/c1;->a:I

    packed-switch v0, :pswitch_data_26

    :pswitch_5
    new-array p1, p1, [Ljava/lang/Double;

    return-object p1

    :pswitch_8
    new-array p1, p1, [Ljava/lang/Double;

    return-object p1

    :pswitch_b
    new-array p1, p1, [Ljava/lang/Long;

    return-object p1

    :pswitch_e
    new-array p1, p1, [Ljava/lang/Long;

    return-object p1

    :pswitch_11
    new-array p1, p1, [Ljava/lang/Integer;

    return-object p1

    :pswitch_14
    new-array p1, p1, [Ljava/lang/Integer;

    return-object p1

    :pswitch_17
    new-array p1, p1, [Ljava/lang/Double;

    return-object p1

    :pswitch_1a
    new-array p1, p1, [Ljava/lang/Long;

    return-object p1

    :pswitch_1d
    new-array p1, p1, [Ljava/lang/Integer;

    return-object p1

    :pswitch_20
    new-array p1, p1, [Ljava/lang/Object;

    return-object p1

    :pswitch_23
    new-array p1, p1, [Ljava/lang/Object;

    return-object p1

    :pswitch_data_26
    .packed-switch 0x5
        :pswitch_23
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
        :pswitch_17
        :pswitch_5
        :pswitch_5
        :pswitch_14
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
    .end packed-switch
.end method

.method public apply(J)Ljava/lang/Object;
    .registers 4

    iget v0, p0, Lj$/util/stream/c1;->a:I

    packed-switch v0, :pswitch_data_14

    :pswitch_5
    invoke-static {p1, p2}, Lj$/util/stream/w3;->u0(J)Lj$/util/stream/y1;

    move-result-object p1

    return-object p1

    :pswitch_a
    invoke-static {p1, p2}, Lj$/util/stream/w3;->s0(J)Lj$/util/stream/x1;

    move-result-object p1

    return-object p1

    :pswitch_f
    invoke-static {p1, p2}, Lj$/util/stream/w3;->h0(J)Lj$/util/stream/w1;

    move-result-object p1

    return-object p1

    :pswitch_data_14
    .packed-switch 0x6
        :pswitch_f
        :pswitch_5
        :pswitch_a
    .end packed-switch
.end method

.method public apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iget v0, p0, Lj$/util/stream/c1;->a:I

    packed-switch v0, :pswitch_data_2e

    :pswitch_5
    new-instance v0, Lj$/util/stream/s2;

    check-cast p1, Lj$/util/stream/h2;

    check-cast p2, Lj$/util/stream/h2;

    invoke-direct {v0, p1, p2}, Lj$/util/stream/j2;-><init>(Lj$/util/stream/h2;Lj$/util/stream/h2;)V

    return-object v0

    :pswitch_f
    new-instance v0, Lj$/util/stream/q2;

    check-cast p1, Lj$/util/stream/f2;

    check-cast p2, Lj$/util/stream/f2;

    invoke-direct {v0, p1, p2}, Lj$/util/stream/j2;-><init>(Lj$/util/stream/h2;Lj$/util/stream/h2;)V

    return-object v0

    :pswitch_19
    new-instance v0, Lj$/util/stream/p2;

    check-cast p1, Lj$/util/stream/d2;

    check-cast p2, Lj$/util/stream/d2;

    invoke-direct {v0, p1, p2}, Lj$/util/stream/j2;-><init>(Lj$/util/stream/h2;Lj$/util/stream/h2;)V

    return-object v0

    :pswitch_23
    new-instance v0, Lj$/util/stream/o2;

    check-cast p1, Lj$/util/stream/b2;

    check-cast p2, Lj$/util/stream/b2;

    invoke-direct {v0, p1, p2}, Lj$/util/stream/j2;-><init>(Lj$/util/stream/h2;Lj$/util/stream/h2;)V

    return-object v0

    nop

    :pswitch_data_2e
    .packed-switch 0x7
        :pswitch_23
        :pswitch_5
        :pswitch_19
        :pswitch_5
        :pswitch_f
    .end packed-switch
.end method

.method public applyAsLong(JJ)J
    .registers 6

    iget v0, p0, Lj$/util/stream/c1;->a:I

    packed-switch v0, :pswitch_data_c

    add-long/2addr p1, p3

    return-wide p1

    :pswitch_7
    invoke-static {p1, p2, p3, p4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    return-wide p1

    :pswitch_data_c
    .packed-switch 0x2
        :pswitch_7
    .end packed-switch
.end method
