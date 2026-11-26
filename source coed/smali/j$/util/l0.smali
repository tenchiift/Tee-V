###### Class j$.util.l0 (j$.util.l0)
.class public final synthetic Lj$/util/l0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/PrimitiveIterator$OfInt;


# instance fields
.field public final synthetic a:Lj$/util/m0;


# direct methods
.method public synthetic constructor <init>(Lj$/util/m0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj$/util/l0;->a:Lj$/util/m0;

    return-void
.end method


# virtual methods
.method public final synthetic equals(Ljava/lang/Object;)Z
    .registers 4

    iget-object v0, p0, Lj$/util/l0;->a:Lj$/util/m0;

    instance-of v1, p1, Lj$/util/l0;

    if-eqz v1, :cond_a

    check-cast p1, Lj$/util/l0;

    iget-object p1, p1, Lj$/util/l0;->a:Lj$/util/m0;

    :cond_a
    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final synthetic forEachRemaining(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lj$/util/l0;->a:Lj$/util/m0;

    invoke-interface {v0, p1}, Lj$/util/r0;->forEachRemaining(Ljava/lang/Object;)V

    return-void
.end method

.method public final synthetic forEachRemaining(Ljava/util/function/Consumer;)V
    .registers 3

    iget-object v0, p0, Lj$/util/l0;->a:Lj$/util/m0;

    invoke-interface {v0, p1}, Lj$/util/m0;->forEachRemaining(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public final synthetic forEachRemaining(Ljava/util/function/IntConsumer;)V
    .registers 3

    iget-object v0, p0, Lj$/util/l0;->a:Lj$/util/m0;

    invoke-interface {v0, p1}, Lj$/util/m0;->forEachRemaining(Ljava/util/function/IntConsumer;)V

    return-void
.end method

.method public final synthetic hasNext()Z
    .registers 2

    iget-object v0, p0, Lj$/util/l0;->a:Lj$/util/m0;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    return v0
.end method

.method public final synthetic hashCode()I
    .registers 2

    iget-object v0, p0, Lj$/util/l0;->a:Lj$/util/m0;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public final synthetic next()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lj$/util/l0;->a:Lj$/util/m0;

    invoke-interface {v0}, Lj$/util/m0;->next()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic next()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lj$/util/l0;->a:Lj$/util/m0;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic nextInt()I
    .registers 2

    iget-object v0, p0, Lj$/util/l0;->a:Lj$/util/m0;

    invoke-interface {v0}, Lj$/util/m0;->nextInt()I

    move-result v0

    return v0
.end method

.method public final synthetic remove()V
    .registers 2

    iget-object v0, p0, Lj$/util/l0;->a:Lj$/util/m0;

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    return-void
.end method
