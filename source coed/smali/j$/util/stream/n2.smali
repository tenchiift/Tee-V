###### Class j$.util.stream.n2 (j$.util.stream.n2)
.class public Lj$/util/stream/n2;
.super Lj$/util/stream/d;


# instance fields
.field public final h:Lj$/util/stream/w3;

.field public final i:Ljava/util/function/LongFunction;

.field public final j:Ljava/util/function/BinaryOperator;


# direct methods
.method public constructor <init>(Lj$/util/stream/n2;Lj$/util/Spliterator;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lj$/util/stream/d;-><init>(Lj$/util/stream/d;Lj$/util/Spliterator;)V

    iget-object p2, p1, Lj$/util/stream/n2;->h:Lj$/util/stream/w3;

    iput-object p2, p0, Lj$/util/stream/n2;->h:Lj$/util/stream/w3;

    iget-object p2, p1, Lj$/util/stream/n2;->i:Ljava/util/function/LongFunction;

    iput-object p2, p0, Lj$/util/stream/n2;->i:Ljava/util/function/LongFunction;

    iget-object p1, p1, Lj$/util/stream/n2;->j:Ljava/util/function/BinaryOperator;

    iput-object p1, p0, Lj$/util/stream/n2;->j:Ljava/util/function/BinaryOperator;

    return-void
.end method

.method public constructor <init>(Lj$/util/stream/w3;Lj$/util/Spliterator;Ljava/util/function/LongFunction;Ljava/util/function/BinaryOperator;)V
    .registers 5

    invoke-direct {p0, p1, p2}, Lj$/util/stream/d;-><init>(Lj$/util/stream/w3;Lj$/util/Spliterator;)V

    iput-object p1, p0, Lj$/util/stream/n2;->h:Lj$/util/stream/w3;

    iput-object p3, p0, Lj$/util/stream/n2;->i:Ljava/util/function/LongFunction;

    iput-object p4, p0, Lj$/util/stream/n2;->j:Ljava/util/function/BinaryOperator;

    return-void
.end method


# virtual methods
.method public bridge synthetic a()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lj$/util/stream/n2;->f()Lj$/util/stream/h2;

    move-result-object v0

    return-object v0
.end method

.method public c(Lj$/util/Spliterator;)Lj$/util/stream/d;
    .registers 3

    new-instance v0, Lj$/util/stream/n2;

    invoke-direct {v0, p0, p1}, Lj$/util/stream/n2;-><init>(Lj$/util/stream/n2;Lj$/util/Spliterator;)V

    return-object v0
.end method

.method public final f()Lj$/util/stream/h2;
    .registers 4

    iget-object v0, p0, Lj$/util/stream/n2;->i:Ljava/util/function/LongFunction;

    iget-object v1, p0, Lj$/util/stream/n2;->h:Lj$/util/stream/w3;

    iget-object v2, p0, Lj$/util/stream/d;->b:Lj$/util/Spliterator;

    invoke-virtual {v1, v2}, Lj$/util/stream/w3;->k0(Lj$/util/Spliterator;)J

    move-result-wide v1

    invoke-interface {v0, v1, v2}, Ljava/util/function/LongFunction;->apply(J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lj$/util/stream/z1;

    iget-object v1, p0, Lj$/util/stream/n2;->h:Lj$/util/stream/w3;

    iget-object v2, p0, Lj$/util/stream/d;->b:Lj$/util/Spliterator;

    invoke-virtual {v1, v2, v0}, Lj$/util/stream/w3;->F0(Lj$/util/Spliterator;Lj$/util/stream/m5;)Lj$/util/stream/m5;

    invoke-interface {v0}, Lj$/util/stream/z1;->build()Lj$/util/stream/h2;

    move-result-object v0

    return-object v0
.end method

.method public final onCompletion(Ljava/util/concurrent/CountedCompleter;)V
    .registers 5

    iget-object v0, p0, Lj$/util/stream/d;->d:Lj$/util/stream/d;

    if-nez v0, :cond_5

    goto :goto_1d

    :cond_5
    iget-object v1, p0, Lj$/util/stream/n2;->j:Ljava/util/function/BinaryOperator;

    check-cast v0, Lj$/util/stream/n2;

    iget-object v0, v0, Lj$/util/stream/d;->f:Ljava/lang/Object;

    check-cast v0, Lj$/util/stream/h2;

    iget-object v2, p0, Lj$/util/stream/d;->e:Lj$/util/stream/d;

    check-cast v2, Lj$/util/stream/n2;

    iget-object v2, v2, Lj$/util/stream/d;->f:Ljava/lang/Object;

    check-cast v2, Lj$/util/stream/h2;

    invoke-interface {v1, v0, v2}, Ljava/util/function/BinaryOperator;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lj$/util/stream/h2;

    iput-object v0, p0, Lj$/util/stream/d;->f:Ljava/lang/Object;

    :goto_1d
    invoke-super {p0, p1}, Lj$/util/stream/d;->onCompletion(Ljava/util/concurrent/CountedCompleter;)V

    return-void
.end method
