###### Class j$.util.Set (j$.util.Set)
.class public interface abstract Lj$/util/Set;
.super Ljava/lang/Object;

# interfaces
.implements Lj$/util/Collection;


# virtual methods
.method public abstract spliterator()Lj$/util/Spliterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lj$/util/Spliterator<",
            "TE;>;"
        }
    .end annotation
.end method

###### Class j$.util.Set.CC (j$.util.Set$-CC)
.class public final synthetic Lj$/util/Set$-CC;
.super Ljava/lang/Object;


# direct methods
.method public static $default$spliterator(Ljava/util/Set;)Lj$/util/Spliterator;
    .registers 3

    new-instance v0, Lj$/util/r1;

    invoke-static {p0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Collection;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p0}, Lj$/util/r1;-><init>(ILjava/util/Collection;)V

    return-object v0
.end method
