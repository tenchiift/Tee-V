###### Class j$.util.stream.p1 (j$.util.stream.p1)
.class public final Lj$/util/stream/p1;
.super Lj$/util/stream/t1;


# instance fields
.field public final synthetic c:Lj$/util/stream/u1;

.field public final synthetic d:Ljava/util/function/Predicate;


# direct methods
.method public constructor <init>(Lj$/util/stream/u1;Ljava/util/function/Predicate;)V
    .registers 3

    iput-object p1, p0, Lj$/util/stream/p1;->c:Lj$/util/stream/u1;

    iput-object p2, p0, Lj$/util/stream/p1;->d:Ljava/util/function/Predicate;

    invoke-direct {p0, p1}, Lj$/util/stream/t1;-><init>(Lj$/util/stream/u1;)V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    iget-boolean v0, p0, Lj$/util/stream/t1;->a:Z

    if-nez v0, :cond_17

    iget-object v0, p0, Lj$/util/stream/p1;->d:Ljava/util/function/Predicate;

    invoke-interface {v0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p1

    iget-object v0, p0, Lj$/util/stream/p1;->c:Lj$/util/stream/u1;

    iget-boolean v1, v0, Lj$/util/stream/u1;->a:Z

    if-ne p1, v1, :cond_17

    const/4 p1, 0x1

    iput-boolean p1, p0, Lj$/util/stream/t1;->a:Z

    iget-boolean p1, v0, Lj$/util/stream/u1;->b:Z

    iput-boolean p1, p0, Lj$/util/stream/t1;->b:Z

    :cond_17
    return-void
.end method
