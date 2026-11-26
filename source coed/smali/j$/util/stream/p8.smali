###### Class j$.util.stream.p8 (j$.util.stream.p8)
.class public final Lj$/util/stream/p8;
.super Lj$/util/stream/f5;


# instance fields
.field public final b:Z


# direct methods
.method public constructor <init>(Lj$/util/stream/e6;Lj$/util/stream/m5;)V
    .registers 3

    invoke-direct {p0, p2}, Lj$/util/stream/f5;-><init>(Lj$/util/stream/m5;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lj$/util/stream/p8;->b:Z

    return-void
.end method


# virtual methods
.method public final accept(D)V
    .registers 4

    iget-boolean v0, p0, Lj$/util/stream/p8;->b:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x0

    invoke-interface {v0, p1, p2}, Ljava/util/function/DoublePredicate;->test(D)Z

    throw v0
.end method

.method public final c(J)V
    .registers 5

    iget-object p1, p0, Lj$/util/stream/f5;->a:Lj$/util/stream/m5;

    const-wide/16 v0, -0x1

    invoke-interface {p1, v0, v1}, Lj$/util/stream/m5;->c(J)V

    return-void
.end method

.method public final e()Z
    .registers 2

    iget-boolean v0, p0, Lj$/util/stream/p8;->b:Z

    if-eqz v0, :cond_f

    iget-object v0, p0, Lj$/util/stream/f5;->a:Lj$/util/stream/m5;

    invoke-interface {v0}, Lj$/util/stream/m5;->e()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    return v0

    :cond_f
    :goto_f
    const/4 v0, 0x1

    return v0
.end method
