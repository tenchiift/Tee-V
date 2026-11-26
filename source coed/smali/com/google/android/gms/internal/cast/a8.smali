###### Class com.google.android.gms.internal.cast.a8 (com.google.android.gms.internal.cast.a8)
.class public final Lcom/google/android/gms/internal/cast/a8;
.super Ljava/util/AbstractSet;


# instance fields
.field public final synthetic a:Lcom/google/android/gms/internal/cast/b8;


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/gms/internal/cast/b8;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/a8;->a:Lcom/google/android/gms/internal/cast/b8;

    invoke-direct {p0}, Ljava/util/AbstractSet;-><init>()V

    return-void
.end method


# virtual methods
.method public final bridge synthetic add(Ljava/lang/Object;)Z
    .registers 4

    check-cast p1, Ljava/util/Map$Entry;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/cast/a8;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_19

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Comparable;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/a8;->a:Lcom/google/android/gms/internal/cast/b8;

    invoke-virtual {v1, v0, p1}, Lcom/google/android/gms/internal/cast/b8;->b(Ljava/lang/Comparable;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    return p1

    :cond_19
    const/4 p1, 0x0

    return p1
.end method

.method public final clear()V
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/a8;->a:Lcom/google/android/gms/internal/cast/b8;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/b8;->clear()V

    return-void
.end method

.method public final contains(Ljava/lang/Object;)Z
    .registers 5

    check-cast p1, Ljava/util/Map$Entry;

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/a8;->a:Lcom/google/android/gms/internal/cast/b8;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/cast/b8;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x1

    if-eq v0, p1, :cond_1e

    const/4 v2, 0x0

    if-eqz v0, :cond_1d

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1d

    return v1

    :cond_1d
    return v2

    :cond_1e
    return v1
.end method

.method public final iterator()Ljava/util/Iterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/util/Map$Entry;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/google/android/gms/internal/cast/z7;

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/a8;->a:Lcom/google/android/gms/internal/cast/b8;

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/cast/z7;-><init>(Lcom/google/android/gms/internal/cast/b8;)V

    return-object v0
.end method

.method public final remove(Ljava/lang/Object;)Z
    .registers 3

    check-cast p1, Ljava/util/Map$Entry;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/cast/a8;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/a8;->a:Lcom/google/android/gms/internal/cast/b8;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/cast/b8;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    return p1

    :cond_13
    const/4 p1, 0x0

    return p1
.end method

.method public final size()I
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/a8;->a:Lcom/google/android/gms/internal/cast/b8;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/b8;->size()I

    move-result v0

    return v0
.end method
