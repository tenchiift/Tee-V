###### Class j$.util.stream.h3 (j$.util.stream.h3)
.class public final Lj$/util/stream/h3;
.super Lj$/util/stream/i3;

# interfaces
.implements Lj$/util/b1;


# virtual methods
.method public final synthetic forEachRemaining(Ljava/util/function/Consumer;)V
    .registers 2

    invoke-static {p0, p1}, Lj$/util/e;->c(Lj$/util/b1;Ljava/util/function/Consumer;)V

    return-void
.end method

.method public final synthetic tryAdvance(Ljava/util/function/Consumer;)Z
    .registers 2

    invoke-static {p0, p1}, Lj$/util/e;->h(Lj$/util/b1;Ljava/util/function/Consumer;)Z

    move-result p1

    return p1
.end method
