###### Class dc.m (dc.m)
.class public Ldc/m;
.super Ldc/l;


# direct methods
.method public static O(Ljava/lang/Iterable;)I
    .registers 2

    instance-of v0, p0, Ljava/util/Collection;

    if-eqz v0, :cond_b

    check-cast p0, Ljava/util/Collection;

    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result p0

    return p0

    :cond_b
    const/16 p0, 0xa

    return p0
.end method
