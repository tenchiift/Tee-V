###### Class j$.util.stream.f0 (j$.util.stream.f0)
.class public final Lj$/util/stream/f0;
.super Ljava/lang/Object;

# interfaces
.implements Lj$/util/stream/g8;


# instance fields
.field public final a:I

.field public final b:Ljava/lang/Object;

.field public final c:Ljava/util/function/Predicate;

.field public final d:Ljava/util/function/Supplier;


# direct methods
.method public constructor <init>(ZLj$/util/stream/a7;Ljava/lang/Object;Ljava/util/function/Predicate;Ljava/util/function/Supplier;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget p2, Lj$/util/stream/z6;->u:I

    if-eqz p1, :cond_9

    const/4 p1, 0x0

    goto :goto_b

    :cond_9
    sget p1, Lj$/util/stream/z6;->r:I

    :goto_b
    or-int/2addr p1, p2

    iput p1, p0, Lj$/util/stream/f0;->a:I

    iput-object p3, p0, Lj$/util/stream/f0;->b:Ljava/lang/Object;

    iput-object p4, p0, Lj$/util/stream/f0;->c:Ljava/util/function/Predicate;

    iput-object p5, p0, Lj$/util/stream/f0;->d:Ljava/util/function/Supplier;

    return-void
.end method


# virtual methods
.method public final f(Lj$/util/stream/a;Lj$/util/Spliterator;)Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lj$/util/stream/f0;->d:Ljava/util/function/Supplier;

    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lj$/util/stream/h8;

    invoke-virtual {p1, p2, v0}, Lj$/util/stream/a;->F0(Lj$/util/Spliterator;Lj$/util/stream/m5;)Lj$/util/stream/m5;

    check-cast v0, Lj$/util/stream/h8;

    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_14

    return-object p1

    :cond_14
    iget-object p1, p0, Lj$/util/stream/f0;->b:Ljava/lang/Object;

    return-object p1
.end method

.method public final i(Lj$/util/stream/w3;Lj$/util/Spliterator;)Ljava/lang/Object;
    .registers 5

    sget-object v0, Lj$/util/stream/z6;->ORDERED:Lj$/util/stream/z6;

    check-cast p1, Lj$/util/stream/a;

    iget v1, p1, Lj$/util/stream/a;->m:I

    invoke-virtual {v0, v1}, Lj$/util/stream/z6;->l(I)Z

    move-result v0

    new-instance v1, Lj$/util/stream/l0;

    invoke-direct {v1, p0, v0, p1, p2}, Lj$/util/stream/l0;-><init>(Lj$/util/stream/f0;ZLj$/util/stream/a;Lj$/util/Spliterator;)V

    invoke-virtual {v1}, Ljava/util/concurrent/CountedCompleter;->invoke()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final v()I
    .registers 2

    iget v0, p0, Lj$/util/stream/f0;->a:I

    return v0
.end method
