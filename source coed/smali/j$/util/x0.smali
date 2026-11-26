###### Class j$.util.x0 (j$.util.x0)
.class public final synthetic Lj$/util/x0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Spliterator$OfInt;


# instance fields
.field public final synthetic a:Lj$/util/y0;


# direct methods
.method public synthetic constructor <init>(Lj$/util/y0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj$/util/x0;->a:Lj$/util/y0;

    return-void
.end method

.method public static synthetic a(Lj$/util/y0;)Ljava/util/Spliterator$OfInt;
    .registers 2

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    instance-of v0, p0, Lj$/util/w0;

    if-eqz v0, :cond_d

    check-cast p0, Lj$/util/w0;

    iget-object p0, p0, Lj$/util/w0;->a:Ljava/util/Spliterator$OfInt;

    return-object p0

    :cond_d
    new-instance v0, Lj$/util/x0;

    invoke-direct {v0, p0}, Lj$/util/x0;-><init>(Lj$/util/y0;)V

    return-object v0
.end method


# virtual methods
.method public final synthetic characteristics()I
    .registers 2

    iget-object v0, p0, Lj$/util/x0;->a:Lj$/util/y0;

    invoke-interface {v0}, Lj$/util/Spliterator;->characteristics()I

    move-result v0

    return v0
.end method

.method public final synthetic equals(Ljava/lang/Object;)Z
    .registers 4

    iget-object v0, p0, Lj$/util/x0;->a:Lj$/util/y0;

    instance-of v1, p1, Lj$/util/x0;

    if-eqz v1, :cond_a

    check-cast p1, Lj$/util/x0;

    iget-object p1, p1, Lj$/util/x0;->a:Lj$/util/y0;

    :cond_a
    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final synthetic estimateSize()J
    .registers 3

    iget-object v0, p0, Lj$/util/x0;->a:Lj$/util/y0;

    invoke-interface {v0}, Lj$/util/Spliterator;->estimateSize()J

    move-result-wide v0

    return-wide v0
.end method

.method public final synthetic forEachRemaining(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lj$/util/x0;->a:Lj$/util/y0;

    invoke-interface {v0, p1}, Lj$/util/e1;->forEachRemaining(Ljava/lang/Object;)V

    return-void
.end method

.method public final synthetic forEachRemaining(Ljava/util/function/Consumer;)V
    .registers 3

    iget-object v0, p0, Lj$/util/x0;->a:Lj$/util/y0;

    invoke-interface {v0, p1}, Lj$/util/Spliterator;->forEachRemaining(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public final synthetic forEachRemaining(Ljava/util/function/IntConsumer;)V
    .registers 3

    iget-object v0, p0, Lj$/util/x0;->a:Lj$/util/y0;

    invoke-interface {v0, p1}, Lj$/util/y0;->forEachRemaining(Ljava/util/function/IntConsumer;)V

    return-void
.end method

.method public final synthetic getComparator()Ljava/util/Comparator;
    .registers 2

    iget-object v0, p0, Lj$/util/x0;->a:Lj$/util/y0;

    invoke-interface {v0}, Lj$/util/Spliterator;->getComparator()Ljava/util/Comparator;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic getExactSizeIfKnown()J
    .registers 3

    iget-object v0, p0, Lj$/util/x0;->a:Lj$/util/y0;

    invoke-interface {v0}, Lj$/util/Spliterator;->getExactSizeIfKnown()J

    move-result-wide v0

    return-wide v0
.end method

.method public final synthetic hasCharacteristics(I)Z
    .registers 3

    iget-object v0, p0, Lj$/util/x0;->a:Lj$/util/y0;

    invoke-interface {v0, p1}, Lj$/util/Spliterator;->hasCharacteristics(I)Z

    move-result p1

    return p1
.end method

.method public final synthetic hashCode()I
    .registers 2

    iget-object v0, p0, Lj$/util/x0;->a:Lj$/util/y0;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public final synthetic tryAdvance(Ljava/lang/Object;)Z
    .registers 3

    iget-object v0, p0, Lj$/util/x0;->a:Lj$/util/y0;

    invoke-interface {v0, p1}, Lj$/util/e1;->tryAdvance(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final synthetic tryAdvance(Ljava/util/function/Consumer;)Z
    .registers 3

    iget-object v0, p0, Lj$/util/x0;->a:Lj$/util/y0;

    invoke-interface {v0, p1}, Lj$/util/Spliterator;->tryAdvance(Ljava/util/function/Consumer;)Z

    move-result p1

    return p1
.end method

.method public final synthetic tryAdvance(Ljava/util/function/IntConsumer;)Z
    .registers 3

    iget-object v0, p0, Lj$/util/x0;->a:Lj$/util/y0;

    invoke-interface {v0, p1}, Lj$/util/y0;->tryAdvance(Ljava/util/function/IntConsumer;)Z

    move-result p1

    return p1
.end method

.method public final synthetic trySplit()Ljava/util/Spliterator$OfInt;
    .registers 2

    iget-object v0, p0, Lj$/util/x0;->a:Lj$/util/y0;

    invoke-interface {v0}, Lj$/util/y0;->trySplit()Lj$/util/y0;

    move-result-object v0

    invoke-static {v0}, Lj$/util/x0;->a(Lj$/util/y0;)Ljava/util/Spliterator$OfInt;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic trySplit()Ljava/util/Spliterator$OfPrimitive;
    .registers 2

    iget-object v0, p0, Lj$/util/x0;->a:Lj$/util/y0;

    invoke-interface {v0}, Lj$/util/e1;->trySplit()Lj$/util/e1;

    move-result-object v0

    invoke-static {v0}, Lj$/util/d1;->a(Lj$/util/e1;)Ljava/util/Spliterator$OfPrimitive;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic trySplit()Ljava/util/Spliterator;
    .registers 2

    iget-object v0, p0, Lj$/util/x0;->a:Lj$/util/y0;

    invoke-interface {v0}, Lj$/util/Spliterator;->trySplit()Lj$/util/Spliterator;

    move-result-object v0

    invoke-static {v0}, Lj$/util/Spliterator$Wrapper;->convert(Lj$/util/Spliterator;)Ljava/util/Spliterator;

    move-result-object v0

    return-object v0
.end method
