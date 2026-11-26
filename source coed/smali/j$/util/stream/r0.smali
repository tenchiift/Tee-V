###### Class j$.util.stream.r0 (j$.util.stream.r0)
.class public abstract Lj$/util/stream/r0;
.super Ljava/lang/Object;

# interfaces
.implements Lj$/util/stream/g8;
.implements Lj$/util/stream/h8;


# instance fields
.field public final a:Z


# direct methods
.method public constructor <init>(Z)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lj$/util/stream/r0;->a:Z

    return-void
.end method


# virtual methods
.method public final a(Lj$/util/stream/w3;Lj$/util/Spliterator;)V
    .registers 5

    iget-boolean v0, p0, Lj$/util/stream/r0;->a:Z

    if-eqz v0, :cond_d

    new-instance v0, Lj$/util/stream/s0;

    invoke-direct {v0, p1, p2, p0}, Lj$/util/stream/s0;-><init>(Lj$/util/stream/w3;Lj$/util/Spliterator;Lj$/util/stream/r0;)V

    invoke-virtual {v0}, Ljava/util/concurrent/CountedCompleter;->invoke()Ljava/lang/Object;

    goto :goto_19

    :cond_d
    new-instance v0, Lj$/util/stream/t0;

    invoke-virtual {p1, p0}, Lj$/util/stream/w3;->G0(Lj$/util/stream/m5;)Lj$/util/stream/m5;

    move-result-object v1

    invoke-direct {v0, p1, p2, v1}, Lj$/util/stream/t0;-><init>(Lj$/util/stream/w3;Lj$/util/Spliterator;Lj$/util/stream/m5;)V

    invoke-virtual {v0}, Ljava/util/concurrent/CountedCompleter;->invoke()Ljava/lang/Object;

    :goto_19
    return-void
.end method

.method public synthetic accept(D)V
    .registers 3

    invoke-static {}, Lj$/util/stream/w3;->C()V

    const/4 p1, 0x0

    throw p1
.end method

.method public synthetic accept(I)V
    .registers 2

    invoke-static {}, Lj$/util/stream/w3;->J()V

    const/4 p1, 0x0

    throw p1
.end method

.method public synthetic accept(J)V
    .registers 3

    invoke-static {}, Lj$/util/stream/w3;->K()V

    const/4 p1, 0x0

    throw p1
.end method

.method public final synthetic andThen(Ljava/util/function/Consumer;)Ljava/util/function/Consumer;
    .registers 2

    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->c(Ljava/util/function/Consumer;Ljava/util/function/Consumer;)Lj$/util/concurrent/t;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic c(J)V
    .registers 3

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

.method public final v()I
    .registers 2

    iget-boolean v0, p0, Lj$/util/stream/r0;->a:Z

    if-eqz v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    sget v0, Lj$/util/stream/z6;->r:I

    return v0
.end method
