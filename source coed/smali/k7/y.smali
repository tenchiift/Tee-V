###### Class k7.y (k7.y)
.class public final Lk7/y;
.super Ljava/lang/Object;


# instance fields
.field public a:Li7/x0;

.field public final b:Ljava/util/concurrent/atomic/AtomicLong;

.field public final synthetic c:Lk7/d;


# direct methods
.method public constructor <init>(Lk7/d;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk7/y;->c:Lk7/d;

    new-instance p1, Ljava/util/concurrent/atomic/AtomicLong;

    sget-object v0, Lo7/a;->b:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextLong()J

    move-result-wide v0

    const-wide/32 v2, 0xffff

    and-long/2addr v0, v2

    const-wide/16 v2, 0x2710

    mul-long v0, v0, v2

    invoke-direct {p1, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object p1, p0, Lk7/y;->b:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method
