###### Class j$.util.p0 (j$.util.p0)
.class public final synthetic Lj$/util/p0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/PrimitiveIterator$OfLong;


# instance fields
.field public final synthetic a:Lj$/util/q0;


# direct methods
.method public synthetic constructor <init>(Lj$/util/q0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj$/util/p0;->a:Lj$/util/q0;

    return-void
.end method


# virtual methods
.method public final synthetic equals(Ljava/lang/Object;)Z
    .registers 4

    iget-object v0, p0, Lj$/util/p0;->a:Lj$/util/q0;

    instance-of v1, p1, Lj$/util/p0;

    if-eqz v1, :cond_a

    check-cast p1, Lj$/util/p0;

    iget-object p1, p1, Lj$/util/p0;->a:Lj$/util/q0;

    :cond_a
    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final synthetic forEachRemaining(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lj$/util/p0;->a:Lj$/util/q0;

    invoke-interface {v0, p1}, Lj$/util/r0;->forEachRemaining(Ljava/lang/Object;)V

    return-void
.end method

.method public final synthetic forEachRemaining(Ljava/util/function/Consumer;)V
    .registers 3

    iget-object v0, p0, Lj$/util/p0;->a:Lj$/util/q0;

    invoke-interface {v0, p1}, Lj$/util/q0;->forEachRemaining(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public final synthetic forEachRemaining(Ljava/util/function/LongConsumer;)V
    .registers 3

    iget-object v0, p0, Lj$/util/p0;->a:Lj$/util/q0;

    invoke-interface {v0, p1}, Lj$/util/q0;->forEachRemaining(Ljava/util/function/LongConsumer;)V

    return-void
.end method

.method public final synthetic hasNext()Z
    .registers 2

    iget-object v0, p0, Lj$/util/p0;->a:Lj$/util/q0;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    return v0
.end method

.method public final synthetic hashCode()I
    .registers 2

    iget-object v0, p0, Lj$/util/p0;->a:Lj$/util/q0;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public final synthetic next()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lj$/util/p0;->a:Lj$/util/q0;

    invoke-interface {v0}, Lj$/util/q0;->next()Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic next()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lj$/util/p0;->a:Lj$/util/q0;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic nextLong()J
    .registers 3

    iget-object v0, p0, Lj$/util/p0;->a:Lj$/util/q0;

    invoke-interface {v0}, Lj$/util/q0;->nextLong()J

    move-result-wide v0

    return-wide v0
.end method

.method public final synthetic remove()V
    .registers 2

    iget-object v0, p0, Lj$/util/p0;->a:Lj$/util/q0;

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    return-void
.end method
