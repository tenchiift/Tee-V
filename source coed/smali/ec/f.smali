###### Class ec.f (ec.f)
.class public final Lec/f;
.super Ldc/e;


# instance fields
.field public final a:Lec/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lec/c<",
            "*TV;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lec/c;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lec/c<",
            "*TV;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/util/AbstractCollection;-><init>()V

    iput-object p1, p0, Lec/f;->a:Lec/c;

    return-void
.end method


# virtual methods
.method public final add(Ljava/lang/Object;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)Z"
        }
    .end annotation

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public final addAll(Ljava/util/Collection;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+TV;>;)Z"
        }
    .end annotation

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public final clear()V
    .registers 2

    iget-object v0, p0, Lec/f;->a:Lec/c;

    invoke-virtual {v0}, Lec/c;->clear()V

    return-void
.end method

.method public final contains(Ljava/lang/Object;)Z
    .registers 3

    iget-object v0, p0, Lec/f;->a:Lec/c;

    invoke-virtual {v0, p1}, Lec/c;->containsValue(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final isEmpty()Z
    .registers 2

    iget-object v0, p0, Lec/f;->a:Lec/c;

    invoke-virtual {v0}, Lec/c;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public final iterator()Ljava/util/Iterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TV;>;"
        }
    .end annotation

    iget-object v0, p0, Lec/f;->a:Lec/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lec/c$f;

    invoke-direct {v1, v0}, Lec/c$d;-><init>(Lec/c;)V

    return-object v1
.end method

.method public final remove(Ljava/lang/Object;)Z
    .registers 5

    iget-object v0, p0, Lec/f;->a:Lec/c;

    invoke-virtual {v0}, Lec/c;->p()V

    iget v1, v0, Lec/c;->f:I

    :cond_7
    const/4 v2, -0x1

    add-int/2addr v1, v2

    if-ltz v1, :cond_1c

    iget-object v2, v0, Lec/c;->c:[I

    aget v2, v2, v1

    if-ltz v2, :cond_7

    iget-object v2, v0, Lec/c;->b:[Ljava/lang/Object;

    aget-object v2, v2, v1

    invoke-static {v2, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    move v2, v1

    :cond_1c
    if-gez v2, :cond_20

    const/4 p1, 0x0

    return p1

    :cond_20
    invoke-virtual {v0, v2}, Lec/c;->w(I)V

    const/4 p1, 0x1

    return p1
.end method

.method public final removeAll(Ljava/util/Collection;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    iget-object v0, p0, Lec/f;->a:Lec/c;

    invoke-virtual {v0}, Lec/c;->p()V

    invoke-super {p0, p1}, Ljava/util/AbstractCollection;->removeAll(Ljava/util/Collection;)Z

    move-result p1

    return p1
.end method

.method public final retainAll(Ljava/util/Collection;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    iget-object v0, p0, Lec/f;->a:Lec/c;

    invoke-virtual {v0}, Lec/c;->p()V

    invoke-super {p0, p1}, Ljava/util/AbstractCollection;->retainAll(Ljava/util/Collection;)Z

    move-result p1

    return p1
.end method
