###### Class uc.h (uc.h)
.class public final Luc/h;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Iterator;
.implements Lqc/a;


# instance fields
.field public final a:J

.field public final b:J

.field public c:Z

.field public d:J


# direct methods
.method public constructor <init>(JJJ)V
    .registers 12

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p5, p0, Luc/h;->a:J

    iput-wide p3, p0, Luc/h;->b:J

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    cmp-long v4, p5, v0

    cmp-long p5, p1, p3

    if-lez v4, :cond_15

    if-gtz p5, :cond_18

    :goto_13
    const/4 v2, 0x1

    goto :goto_18

    :cond_15
    if-ltz p5, :cond_18

    goto :goto_13

    :cond_18
    :goto_18
    iput-boolean v2, p0, Luc/h;->c:Z

    if-eqz v2, :cond_1d

    goto :goto_1e

    :cond_1d
    move-wide p1, p3

    :goto_1e
    iput-wide p1, p0, Luc/h;->d:J

    return-void
.end method


# virtual methods
.method public final hasNext()Z
    .registers 2

    iget-boolean v0, p0, Luc/h;->c:Z

    return v0
.end method

.method public final bridge synthetic next()Ljava/lang/Object;
    .registers 3

    invoke-virtual {p0}, Luc/h;->nextLong()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public final nextLong()J
    .registers 6

    iget-wide v0, p0, Luc/h;->d:J

    iget-wide v2, p0, Luc/h;->b:J

    cmp-long v4, v0, v2

    if-nez v4, :cond_16

    iget-boolean v2, p0, Luc/h;->c:Z

    if-eqz v2, :cond_10

    const/4 v2, 0x0

    iput-boolean v2, p0, Luc/h;->c:Z

    return-wide v0

    :cond_10
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :cond_16
    iget-wide v2, p0, Luc/h;->a:J

    add-long/2addr v2, v0

    iput-wide v2, p0, Luc/h;->d:J

    return-wide v0
.end method

.method public final remove()V
    .registers 3

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Operation is not supported for read-only collection"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
