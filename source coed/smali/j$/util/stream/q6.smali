###### Class j$.util.stream.q6 (j$.util.stream.q6)
.class public final Lj$/util/stream/q6;
.super Lj$/util/stream/u6;

# interfaces
.implements Lj$/util/y0;


# instance fields
.field public final synthetic g:Lj$/util/stream/r6;


# direct methods
.method public constructor <init>(Lj$/util/stream/r6;IIII)V
    .registers 6

    iput-object p1, p0, Lj$/util/stream/q6;->g:Lj$/util/stream/r6;

    invoke-direct/range {p0 .. p5}, Lj$/util/stream/u6;-><init>(Lj$/util/stream/v6;IIII)V

    return-void
.end method


# virtual methods
.method public final a(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    check-cast p2, [I

    check-cast p3, Ljava/util/function/IntConsumer;

    aget p1, p2, p1

    invoke-interface {p3, p1}, Ljava/util/function/IntConsumer;->accept(I)V

    return-void
.end method

.method public final b(Ljava/lang/Object;II)Lj$/util/e1;
    .registers 6

    check-cast p1, [I

    add-int/2addr p3, p2

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    array-length v0, v0

    invoke-static {v0, p2, p3}, Lj$/util/t1;->a(III)V

    new-instance v0, Lj$/util/q1;

    const/16 v1, 0x410

    invoke-direct {v0, p1, p2, p3, v1}, Lj$/util/q1;-><init>([IIII)V

    return-object v0
.end method

.method public final c(IIII)Lj$/util/e1;
    .registers 11

    new-instance v0, Lj$/util/stream/q6;

    iget-object v1, p0, Lj$/util/stream/q6;->g:Lj$/util/stream/r6;

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lj$/util/stream/q6;-><init>(Lj$/util/stream/r6;IIII)V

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
