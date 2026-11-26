###### Class j$.util.stream.x3 (j$.util.stream.x3)
.class public final Lj$/util/stream/x3;
.super Lj$/util/stream/w3;


# instance fields
.field public final synthetic h:Ljava/util/function/LongBinaryOperator;

.field public final synthetic i:J


# direct methods
.method public constructor <init>(Lj$/util/stream/a7;Ljava/util/function/LongBinaryOperator;J)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lj$/util/stream/x3;->h:Ljava/util/function/LongBinaryOperator;

    iput-wide p3, p0, Lj$/util/stream/x3;->i:J

    return-void
.end method


# virtual methods
.method public final E0()Lj$/util/stream/r4;
    .registers 5

    new-instance v0, Lj$/util/stream/p4;

    iget-wide v1, p0, Lj$/util/stream/x3;->i:J

    iget-object v3, p0, Lj$/util/stream/x3;->h:Ljava/util/function/LongBinaryOperator;

    invoke-direct {v0, v1, v2, v3}, Lj$/util/stream/p4;-><init>(JLjava/util/function/LongBinaryOperator;)V

    return-object v0
.end method
