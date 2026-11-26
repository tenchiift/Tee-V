###### Class j$.util.stream.h6 (j$.util.stream.h6)
.class public final Lj$/util/stream/h6;
.super Lj$/util/stream/c5;


# instance fields
.field public final s:Z

.field public final t:Ljava/util/Comparator;


# direct methods
.method public constructor <init>(Lj$/util/stream/e5;)V
    .registers 4

    sget v0, Lj$/util/stream/z6;->q:I

    sget v1, Lj$/util/stream/z6;->o:I

    or-int/2addr v0, v1

    invoke-direct {p0, p1, v0}, Lj$/util/stream/a;-><init>(Lj$/util/stream/a;I)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lj$/util/stream/h6;->s:Z

    sget-object p1, Lj$/util/f;->INSTANCE:Lj$/util/f;

    iput-object p1, p0, Lj$/util/stream/h6;->t:Ljava/util/Comparator;

    return-void
.end method

.method public constructor <init>(Lj$/util/stream/e5;Ljava/util/Comparator;)V
    .registers 5

    sget v0, Lj$/util/stream/z6;->q:I

    sget v1, Lj$/util/stream/z6;->p:I

    or-int/2addr v0, v1

    invoke-direct {p0, p1, v0}, Lj$/util/stream/a;-><init>(Lj$/util/stream/a;I)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lj$/util/stream/h6;->s:Z

    invoke-static {p2}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Comparator;

    iput-object p1, p0, Lj$/util/stream/h6;->t:Ljava/util/Comparator;

    return-void
.end method


# virtual methods
.method public final N0(Lj$/util/stream/w3;Lj$/util/Spliterator;Ljava/util/function/IntFunction;)Lj$/util/stream/h2;
    .registers 6

    sget-object v0, Lj$/util/stream/z6;->SORTED:Lj$/util/stream/z6;

    move-object v1, p1

    check-cast v1, Lj$/util/stream/a;

    iget v1, v1, Lj$/util/stream/a;->m:I

    invoke-virtual {v0, v1}, Lj$/util/stream/z6;->l(I)Z

    move-result v0

    if-eqz v0, :cond_17

    iget-boolean v0, p0, Lj$/util/stream/h6;->s:Z

    if-eqz v0, :cond_17

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0, p3}, Lj$/util/stream/w3;->j0(Lj$/util/Spliterator;ZLjava/util/function/IntFunction;)Lj$/util/stream/h2;

    move-result-object p1

    return-object p1

    :cond_17
    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0, p3}, Lj$/util/stream/w3;->j0(Lj$/util/Spliterator;ZLjava/util/function/IntFunction;)Lj$/util/stream/h2;

    move-result-object p1

    invoke-interface {p1, p3}, Lj$/util/stream/h2;->m(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object p1

    iget-object p2, p0, Lj$/util/stream/h6;->t:Ljava/util/Comparator;

    invoke-static {p1, p2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    new-instance p2, Lj$/util/stream/k2;

    invoke-direct {p2, p1}, Lj$/util/stream/k2;-><init>([Ljava/lang/Object;)V

    return-object p2
.end method

.method public final Q0(ILj$/util/stream/m5;)Lj$/util/stream/m5;
    .registers 4

    invoke-static {p2}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lj$/util/stream/z6;->SORTED:Lj$/util/stream/z6;

    invoke-virtual {v0, p1}, Lj$/util/stream/z6;->l(I)Z

    move-result v0

    if-eqz v0, :cond_10

    iget-boolean v0, p0, Lj$/util/stream/h6;->s:Z

    if-eqz v0, :cond_10

    return-object p2

    :cond_10
    sget-object v0, Lj$/util/stream/z6;->SIZED:Lj$/util/stream/z6;

    invoke-virtual {v0, p1}, Lj$/util/stream/z6;->l(I)Z

    move-result p1

    if-eqz p1, :cond_20

    new-instance p1, Lj$/util/stream/m6;

    iget-object v0, p0, Lj$/util/stream/h6;->t:Ljava/util/Comparator;

    invoke-direct {p1, p2, v0}, Lj$/util/stream/a6;-><init>(Lj$/util/stream/m5;Ljava/util/Comparator;)V

    return-object p1

    :cond_20
    new-instance p1, Lj$/util/stream/i6;

    iget-object v0, p0, Lj$/util/stream/h6;->t:Ljava/util/Comparator;

    invoke-direct {p1, p2, v0}, Lj$/util/stream/a6;-><init>(Lj$/util/stream/m5;Ljava/util/Comparator;)V

    return-object p1
.end method
