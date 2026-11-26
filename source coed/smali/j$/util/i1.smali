###### Class j$.util.i1 (j$.util.i1)
.class public final Lj$/util/i1;
.super Ljava/lang/Object;

# interfaces
.implements Lj$/util/q0;
.implements Ljava/util/function/LongConsumer;
.implements Lj$/util/z;


# instance fields
.field public a:Z

.field public b:J

.field public final synthetic c:Lj$/util/b1;


# direct methods
.method public constructor <init>(Lj$/util/b1;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj$/util/i1;->c:Lj$/util/b1;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lj$/util/i1;->a:Z

    return-void
.end method


# virtual methods
.method public final accept(J)V
    .registers 4

    const/4 v0, 0x1

    iput-boolean v0, p0, Lj$/util/i1;->a:Z

    iput-wide p1, p0, Lj$/util/i1;->b:J

    return-void
.end method

.method public final synthetic andThen(Ljava/util/function/LongConsumer;)Ljava/util/function/LongConsumer;
    .registers 2

    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->e(Ljava/util/function/LongConsumer;Ljava/util/function/LongConsumer;)Lj$/util/function/e;

    move-result-object p1

    return-object p1
.end method

.method public final bridge synthetic forEachRemaining(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Ljava/util/function/LongConsumer;

    invoke-virtual {p0, p1}, Lj$/util/i1;->forEachRemaining(Ljava/util/function/LongConsumer;)V

    return-void
.end method

.method public final forEachRemaining(Ljava/util/function/Consumer;)V
    .registers 4

    instance-of v0, p1, Ljava/util/function/LongConsumer;

    if-eqz v0, :cond_a

    check-cast p1, Ljava/util/function/LongConsumer;

    invoke-virtual {p0, p1}, Lj$/util/i1;->forEachRemaining(Ljava/util/function/LongConsumer;)V

    return-void

    :cond_a
    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    sget-boolean v0, Lj$/util/v1;->a:Z

    if-nez v0, :cond_1e

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lj$/util/n0;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lj$/util/n0;-><init>(Ljava/util/function/Consumer;I)V

    invoke-virtual {p0, v0}, Lj$/util/i1;->forEachRemaining(Ljava/util/function/LongConsumer;)V

    return-void

    :cond_1e
    const-class p1, Lj$/util/i1;

    const-string v0, "{0} calling PrimitiveIterator.OfLong.forEachRemainingLong(action::accept)"

    invoke-static {p1, v0}, Lj$/util/v1;->a(Ljava/lang/Class;Ljava/lang/String;)V

    const/4 p1, 0x0

    throw p1
.end method

.method public final forEachRemaining(Ljava/util/function/LongConsumer;)V
    .registers 4

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_3
    invoke-virtual {p0}, Lj$/util/i1;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-virtual {p0}, Lj$/util/i1;->nextLong()J

    move-result-wide v0

    invoke-interface {p1, v0, v1}, Ljava/util/function/LongConsumer;->accept(J)V

    goto :goto_3

    :cond_11
    return-void
.end method

.method public final hasNext()Z
    .registers 2

    iget-boolean v0, p0, Lj$/util/i1;->a:Z

    if-nez v0, :cond_9

    iget-object v0, p0, Lj$/util/i1;->c:Lj$/util/b1;

    invoke-interface {v0, p0}, Lj$/util/b1;->tryAdvance(Ljava/util/function/LongConsumer;)Z

    :cond_9
    iget-boolean v0, p0, Lj$/util/i1;->a:Z

    return v0
.end method

.method public final next()Ljava/lang/Long;
    .registers 3

    sget-boolean v0, Lj$/util/v1;->a:Z

    if-nez v0, :cond_d

    invoke-virtual {p0}, Lj$/util/i1;->nextLong()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0

    :cond_d
    const-class v0, Lj$/util/i1;

    const-string v1, "{0} calling PrimitiveIterator.OfLong.nextLong()"

    invoke-static {v0, v1}, Lj$/util/v1;->a(Ljava/lang/Class;Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0
.end method

.method public final bridge synthetic next()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lj$/util/i1;->next()Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public final nextLong()J
    .registers 3

    iget-boolean v0, p0, Lj$/util/i1;->a:Z

    if-nez v0, :cond_11

    invoke-virtual {p0}, Lj$/util/i1;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_11

    :cond_b
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :cond_11
    :goto_11
    const/4 v0, 0x0

    iput-boolean v0, p0, Lj$/util/i1;->a:Z

    iget-wide v0, p0, Lj$/util/i1;->b:J

    return-wide v0
.end method
