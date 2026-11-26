###### Class j$.util.stream.q0 (j$.util.stream.q0)
.class public final Lj$/util/stream/q0;
.super Lj$/util/stream/r0;


# instance fields
.field public final b:Ljava/util/function/Consumer;


# direct methods
.method public constructor <init>(Ljava/util/function/Consumer;Z)V
    .registers 3

    invoke-direct {p0, p2}, Lj$/util/stream/r0;-><init>(Z)V

    iput-object p1, p0, Lj$/util/stream/q0;->b:Ljava/util/function/Consumer;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lj$/util/stream/q0;->b:Ljava/util/function/Consumer;

    invoke-interface {v0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method public final f(Lj$/util/stream/a;Lj$/util/Spliterator;)Ljava/lang/Object;
    .registers 3

    invoke-virtual {p1, p2, p0}, Lj$/util/stream/a;->F0(Lj$/util/Spliterator;Lj$/util/stream/m5;)Lj$/util/stream/m5;

    const/4 p1, 0x0

    return-object p1
.end method

.method public final bridge synthetic get()Ljava/lang/Object;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final bridge synthetic i(Lj$/util/stream/w3;Lj$/util/Spliterator;)Ljava/lang/Object;
    .registers 3

    invoke-virtual {p0, p1, p2}, Lj$/util/stream/r0;->a(Lj$/util/stream/w3;Lj$/util/Spliterator;)V

    const/4 p1, 0x0

    return-object p1
.end method
