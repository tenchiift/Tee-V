###### Class dc.p (dc.p)
.class public Ldc/p;
.super Ldc/o;


# direct methods
.method public static P(Ljava/lang/Iterable;Ljava/util/Collection;)V
    .registers 3

    instance-of v0, p0, Ljava/util/Collection;

    if-eqz v0, :cond_a

    check-cast p0, Ljava/util/Collection;

    invoke-interface {p1, p0}, Ljava/util/Collection;->addAll(Ljava/util/Collection;)Z

    return-void

    :cond_a
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_e

    :cond_1c
    return-void
.end method

.method public static Q(Ljava/util/HashSet;Lwc/f;)V
    .registers 3

    new-instance v0, Lwc/f$a;

    invoke-direct {v0, p1}, Lwc/f$a;-><init>(Lwc/f;)V

    :goto_5
    invoke-virtual {v0}, Lwc/f$a;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_13

    invoke-virtual {v0}, Lwc/f$a;->next()Ljava/lang/Object;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_13
    return-void
.end method

.method public static R(Ljava/util/List;)V
    .registers 3

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_a

    invoke-static {p0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    :cond_a
    return-void
.end method

.method public static S(Ljava/util/List;Ljava/util/Comparator;)V
    .registers 4

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_a

    invoke-static {p0, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_a
    return-void
.end method
