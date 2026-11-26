###### Class j$.util.stream.v1 (j$.util.stream.v1)
.class public final Lj$/util/stream/v1;
.super Lj$/util/stream/b;


# instance fields
.field public final j:Lj$/util/concurrent/t;


# direct methods
.method public constructor <init>(Lj$/util/concurrent/t;Lj$/util/stream/a;Lj$/util/Spliterator;)V
    .registers 4

    invoke-direct {p0, p2, p3}, Lj$/util/stream/b;-><init>(Lj$/util/stream/w3;Lj$/util/Spliterator;)V

    iput-object p1, p0, Lj$/util/stream/v1;->j:Lj$/util/concurrent/t;

    return-void
.end method

.method public constructor <init>(Lj$/util/stream/v1;Lj$/util/Spliterator;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lj$/util/stream/b;-><init>(Lj$/util/stream/b;Lj$/util/Spliterator;)V

    iget-object p1, p1, Lj$/util/stream/v1;->j:Lj$/util/concurrent/t;

    iput-object p1, p0, Lj$/util/stream/v1;->j:Lj$/util/concurrent/t;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .registers 5

    iget-object v0, p0, Lj$/util/stream/d;->a:Lj$/util/stream/w3;

    iget-object v1, p0, Lj$/util/stream/v1;->j:Lj$/util/concurrent/t;

    iget-object v1, v1, Lj$/util/concurrent/t;->c:Ljava/lang/Object;

    check-cast v1, Ljava/util/function/Supplier;

    invoke-interface {v1}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lj$/util/stream/t1;

    iget-object v2, p0, Lj$/util/stream/d;->b:Lj$/util/Spliterator;

    invoke-virtual {v0, v2, v1}, Lj$/util/stream/w3;->F0(Lj$/util/Spliterator;Lj$/util/stream/m5;)Lj$/util/stream/m5;

    iget-boolean v0, v1, Lj$/util/stream/t1;->b:Z

    iget-object v1, p0, Lj$/util/stream/v1;->j:Lj$/util/concurrent/t;

    iget-object v1, v1, Lj$/util/concurrent/t;->b:Ljava/lang/Object;

    check-cast v1, Lj$/util/stream/u1;

    iget-boolean v1, v1, Lj$/util/stream/u1;->b:Z

    const/4 v2, 0x0

    if-ne v0, v1, :cond_33

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iget-object v1, p0, Lj$/util/stream/b;->h:Ljava/util/concurrent/atomic/AtomicReference;

    :cond_26
    invoke-virtual {v1, v2, v0}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2d

    goto :goto_33

    :cond_2d
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_26

    :cond_33
    :goto_33
    return-object v2
.end method

.method public final c(Lj$/util/Spliterator;)Lj$/util/stream/d;
    .registers 3

    new-instance v0, Lj$/util/stream/v1;

    invoke-direct {v0, p0, p1}, Lj$/util/stream/v1;-><init>(Lj$/util/stream/v1;Lj$/util/Spliterator;)V

    return-object v0
.end method

.method public final h()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/v1;->j:Lj$/util/concurrent/t;

    iget-object v0, v0, Lj$/util/concurrent/t;->b:Ljava/lang/Object;

    check-cast v0, Lj$/util/stream/u1;

    iget-boolean v0, v0, Lj$/util/stream/u1;->b:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
