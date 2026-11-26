###### Class j$.util.stream.q7 (j$.util.stream.q7)
.class public final Lj$/util/stream/q7;
.super Lj$/util/stream/s7;

# interfaces
.implements Lj$/util/y0;


# virtual methods
.method public final a(Lj$/util/Spliterator;JJJJ)Lj$/util/Spliterator;
    .registers 20

    move-object v1, p1

    check-cast v1, Lj$/util/y0;

    new-instance v0, Lj$/util/stream/q7;

    move-wide v2, p2

    move-wide v4, p4

    move-wide/from16 v6, p6

    move-wide/from16 v8, p8

    invoke-direct/range {v0 .. v9}, Lj$/util/stream/u7;-><init>(Lj$/util/Spliterator;JJJJ)V

    return-object v0
.end method

.method public final b()Ljava/lang/Object;
    .registers 3

    new-instance v0, Lj$/util/stream/c2;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lj$/util/stream/c2;-><init>(I)V

    return-object v0
.end method

.method public final synthetic forEachRemaining(Ljava/util/function/Consumer;)V
    .registers 2

    invoke-static {p0, p1}, Lj$/util/e;->b(Lj$/util/y0;Ljava/util/function/Consumer;)V

    return-void
.end method

.method public final synthetic tryAdvance(Ljava/util/function/Consumer;)Z
    .registers 2

    invoke-static {p0, p1}, Lj$/util/e;->g(Lj$/util/y0;Ljava/util/function/Consumer;)Z

    move-result p1

    return p1
.end method
