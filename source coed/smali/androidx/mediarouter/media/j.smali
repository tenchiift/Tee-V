###### Class androidx.mediarouter.media.j (androidx.mediarouter.media.j)
.class public final synthetic Landroidx/mediarouter/media/j;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/function/BinaryOperator;


# virtual methods
.method public synthetic andThen(Ljava/util/function/Function;)Ljava/util/function/BiFunction;
    .registers 2

    invoke-static {p0, p1}, Lj$/util/function/BiFunction$-CC;->$default$andThen(Ljava/util/function/BiFunction;Ljava/util/function/Function;)Ljava/util/function/BiFunction;

    move-result-object p1

    return-object p1
.end method

.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Landroidx/mediarouter/media/n;

    check-cast p2, Landroidx/mediarouter/media/n;

    sget-boolean p2, Landroidx/mediarouter/media/MediaRoute2ProviderServiceAdapter;->f:Z

    return-object p1
.end method
