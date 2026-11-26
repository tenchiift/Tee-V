###### Class j$.util.stream.q8 (j$.util.stream.q8)
.class public final Lj$/util/stream/q8;
.super Lj$/util/stream/f5;

# interfaces
.implements Lj$/util/stream/s8;


# direct methods
.method public constructor <init>(Lj$/util/stream/e6;Lj$/util/stream/m5;Z)V
    .registers 4

    invoke-direct {p0, p2}, Lj$/util/stream/f5;-><init>(Lj$/util/stream/m5;)V

    return-void
.end method


# virtual methods
.method public final accept(D)V
    .registers 4

    const/4 v0, 0x0

    invoke-interface {v0, p1, p2}, Ljava/util/function/DoublePredicate;->test(D)Z

    throw v0
.end method

.method public final h()J
    .registers 3

    const-wide/16 v0, 0x0

    return-wide v0
.end method
