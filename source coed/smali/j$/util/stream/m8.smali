###### Class j$.util.stream.m8 (j$.util.stream.m8)
.class public final Lj$/util/stream/m8;
.super Lj$/util/stream/g5;

# interfaces
.implements Lj$/util/stream/s8;


# direct methods
.method public constructor <init>(Lj$/util/stream/f6;Lj$/util/stream/m5;Z)V
    .registers 4

    invoke-direct {p0, p2}, Lj$/util/stream/g5;-><init>(Lj$/util/stream/m5;)V

    return-void
.end method


# virtual methods
.method public final accept(I)V
    .registers 3

    const/4 v0, 0x0

    invoke-interface {v0, p1}, Ljava/util/function/IntPredicate;->test(I)Z

    throw v0
.end method

.method public final h()J
    .registers 3

    const-wide/16 v0, 0x0

    return-wide v0
.end method
