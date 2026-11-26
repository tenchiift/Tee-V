###### Class j$.util.stream.h4 (j$.util.stream.h4)
.class public final Lj$/util/stream/h4;
.super Ljava/lang/Object;

# interfaces
.implements Lj$/util/stream/r4;


# instance fields
.field public a:Z

.field public b:Ljava/lang/Object;

.field public final synthetic c:Ljava/util/function/BinaryOperator;


# direct methods
.method public constructor <init>(Ljava/util/function/BinaryOperator;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj$/util/stream/h4;->c:Ljava/util/function/BinaryOperator;

    return-void
.end method


# virtual methods
.method public final synthetic accept(D)V
    .registers 3

    invoke-static {}, Lj$/util/stream/w3;->C()V

    const/4 p1, 0x0

    throw p1
.end method

.method public final synthetic accept(I)V
    .registers 2

    invoke-static {}, Lj$/util/stream/w3;->J()V

    const/4 p1, 0x0

    throw p1
.end method

.method public final synthetic accept(J)V
    .registers 3

    invoke-static {}, Lj$/util/stream/w3;->K()V

    const/4 p1, 0x0

    throw p1
.end method

.method public final accept(Ljava/lang/Object;)V
    .registers 4

    iget-boolean v0, p0, Lj$/util/stream/h4;->a:Z

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    iput-boolean v0, p0, Lj$/util/stream/h4;->a:Z

    iput-object p1, p0, Lj$/util/stream/h4;->b:Ljava/lang/Object;

    return-void

    :cond_a
    iget-object v0, p0, Lj$/util/stream/h4;->c:Ljava/util/function/BinaryOperator;

    iget-object v1, p0, Lj$/util/stream/h4;->b:Ljava/lang/Object;

    invoke-interface {v0, v1, p1}, Ljava/util/function/BinaryOperator;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lj$/util/stream/h4;->b:Ljava/lang/Object;

    return-void
.end method

.method public final synthetic andThen(Ljava/util/function/Consumer;)Ljava/util/function/Consumer;
    .registers 2

    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->c(Ljava/util/function/Consumer;Ljava/util/function/Consumer;)Lj$/util/concurrent/t;

    move-result-object p1

    return-object p1
.end method

.method public final c(J)V
    .registers 3

    const/4 p1, 0x1

    iput-boolean p1, p0, Lj$/util/stream/h4;->a:Z

    const/4 p1, 0x0

    iput-object p1, p0, Lj$/util/stream/h4;->b:Ljava/lang/Object;

    return-void
.end method

.method public final synthetic e()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final synthetic end()V
    .registers 1

    return-void
.end method

.method public final get()Ljava/lang/Object;
    .registers 3

    iget-boolean v0, p0, Lj$/util/stream/h4;->a:Z

    if-eqz v0, :cond_7

    sget-object v0, Lj$/util/b0;->b:Lj$/util/b0;

    return-object v0

    :cond_7
    iget-object v0, p0, Lj$/util/stream/h4;->b:Ljava/lang/Object;

    new-instance v1, Lj$/util/b0;

    invoke-direct {v1, v0}, Lj$/util/b0;-><init>(Ljava/lang/Object;)V

    return-object v1
.end method

.method public final j(Lj$/util/stream/r4;)V
    .registers 3

    check-cast p1, Lj$/util/stream/h4;

    iget-boolean v0, p1, Lj$/util/stream/h4;->a:Z

    if-nez v0, :cond_b

    iget-object p1, p1, Lj$/util/stream/h4;->b:Ljava/lang/Object;

    invoke-virtual {p0, p1}, Lj$/util/stream/h4;->accept(Ljava/lang/Object;)V

    :cond_b
    return-void
.end method
