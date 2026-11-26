###### Class j$.util.stream.f8 (j$.util.stream.f8)
.class public final Lj$/util/stream/f8;
.super Ljava/lang/Object;

# interfaces
.implements Lj$/util/y0;


# instance fields
.field public a:I

.field public final b:I

.field public c:I


# direct methods
.method public constructor <init>(III)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lj$/util/stream/f8;->a:I

    iput p2, p0, Lj$/util/stream/f8;->b:I

    iput p3, p0, Lj$/util/stream/f8;->c:I

    return-void
.end method


# virtual methods
.method public final characteristics()I
    .registers 2

    const/16 v0, 0x4555

    return v0
.end method

.method public final estimateSize()J
    .registers 5

    iget v0, p0, Lj$/util/stream/f8;->b:I

    int-to-long v0, v0

    iget v2, p0, Lj$/util/stream/f8;->a:I

    int-to-long v2, v2

    sub-long/2addr v0, v2

    iget v2, p0, Lj$/util/stream/f8;->c:I

    int-to-long v2, v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public final bridge synthetic forEachRemaining(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Ljava/util/function/IntConsumer;

    invoke-virtual {p0, p1}, Lj$/util/stream/f8;->forEachRemaining(Ljava/util/function/IntConsumer;)V

    return-void
.end method

.method public final synthetic forEachRemaining(Ljava/util/function/Consumer;)V
    .registers 2

    invoke-static {p0, p1}, Lj$/util/e;->b(Lj$/util/y0;Ljava/util/function/Consumer;)V

    return-void
.end method

.method public final forEachRemaining(Ljava/util/function/IntConsumer;)V
    .registers 6

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget v0, p0, Lj$/util/stream/f8;->a:I

    iget v1, p0, Lj$/util/stream/f8;->c:I

    iget v2, p0, Lj$/util/stream/f8;->b:I

    iput v2, p0, Lj$/util/stream/f8;->a:I

    const/4 v3, 0x0

    iput v3, p0, Lj$/util/stream/f8;->c:I

    :goto_e
    if-ge v0, v2, :cond_17

    add-int/lit8 v3, v0, 0x1

    invoke-interface {p1, v0}, Ljava/util/function/IntConsumer;->accept(I)V

    move v0, v3

    goto :goto_e

    :cond_17
    if-lez v1, :cond_1c

    invoke-interface {p1, v0}, Ljava/util/function/IntConsumer;->accept(I)V

    :cond_1c
    return-void
.end method

.method public final getComparator()Ljava/util/Comparator;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final synthetic getExactSizeIfKnown()J
    .registers 3

    invoke-static {p0}, Lj$/util/e;->d(Lj$/util/Spliterator;)J

    move-result-wide v0

    return-wide v0
.end method

.method public final synthetic hasCharacteristics(I)Z
    .registers 2

    invoke-static {p0, p1}, Lj$/util/e;->e(Lj$/util/Spliterator;I)Z

    move-result p1

    return p1
.end method

.method public final bridge synthetic tryAdvance(Ljava/lang/Object;)Z
    .registers 2

    check-cast p1, Ljava/util/function/IntConsumer;

    invoke-virtual {p0, p1}, Lj$/util/stream/f8;->tryAdvance(Ljava/util/function/IntConsumer;)Z

    move-result p1

    return p1
.end method

.method public final synthetic tryAdvance(Ljava/util/function/Consumer;)Z
    .registers 2

    invoke-static {p0, p1}, Lj$/util/e;->g(Lj$/util/y0;Ljava/util/function/Consumer;)Z

    move-result p1

    return p1
.end method

.method public final tryAdvance(Ljava/util/function/IntConsumer;)Z
    .registers 6

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget v0, p0, Lj$/util/stream/f8;->a:I

    iget v1, p0, Lj$/util/stream/f8;->b:I

    const/4 v2, 0x1

    if-ge v0, v1, :cond_12

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lj$/util/stream/f8;->a:I

    invoke-interface {p1, v0}, Ljava/util/function/IntConsumer;->accept(I)V

    return v2

    :cond_12
    iget v1, p0, Lj$/util/stream/f8;->c:I

    const/4 v3, 0x0

    if-lez v1, :cond_1d

    iput v3, p0, Lj$/util/stream/f8;->c:I

    invoke-interface {p1, v0}, Ljava/util/function/IntConsumer;->accept(I)V

    return v2

    :cond_1d
    return v3
.end method

.method public final bridge synthetic trySplit()Lj$/util/Spliterator;
    .registers 2

    invoke-virtual {p0}, Lj$/util/stream/f8;->trySplit()Lj$/util/y0;

    move-result-object v0

    return-object v0
.end method

.method public final bridge synthetic trySplit()Lj$/util/e1;
    .registers 2

    invoke-virtual {p0}, Lj$/util/stream/f8;->trySplit()Lj$/util/y0;

    move-result-object v0

    return-object v0
.end method

.method public final trySplit()Lj$/util/y0;
    .registers 8

    invoke-virtual {p0}, Lj$/util/stream/f8;->estimateSize()J

    move-result-wide v0

    const-wide/16 v2, 0x1

    cmp-long v4, v0, v2

    if-gtz v4, :cond_c

    const/4 v0, 0x0

    return-object v0

    :cond_c
    new-instance v2, Lj$/util/stream/f8;

    iget v3, p0, Lj$/util/stream/f8;->a:I

    const-wide/32 v4, 0x1000000

    cmp-long v6, v0, v4

    if-gez v6, :cond_19

    const/4 v4, 0x2

    goto :goto_1b

    :cond_19
    const/16 v4, 0x8

    :goto_1b
    int-to-long v4, v4

    div-long/2addr v0, v4

    long-to-int v1, v0

    add-int/2addr v1, v3

    iput v1, p0, Lj$/util/stream/f8;->a:I

    const/4 v0, 0x0

    invoke-direct {v2, v3, v1, v0}, Lj$/util/stream/f8;-><init>(III)V

    return-object v2
.end method
