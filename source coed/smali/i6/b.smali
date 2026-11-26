###### Class i6.b (i6.b)
.class public abstract Li6/b;
.super Ljava/lang/Object;

# interfaces
.implements Li6/n;


# instance fields
.field public final b:J

.field public final c:J

.field public d:J


# direct methods
.method public constructor <init>(JJ)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Li6/b;->b:J

    iput-wide p3, p0, Li6/b;->c:J

    const-wide/16 p3, 0x1

    sub-long/2addr p1, p3

    iput-wide p1, p0, Li6/b;->d:J

    return-void
.end method


# virtual methods
.method public final c()V
    .registers 6

    iget-wide v0, p0, Li6/b;->d:J

    iget-wide v2, p0, Li6/b;->b:J

    cmp-long v4, v0, v2

    if-ltz v4, :cond_f

    iget-wide v2, p0, Li6/b;->c:J

    cmp-long v4, v0, v2

    if-gtz v4, :cond_f

    return-void

    :cond_f
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public final next()Z
    .registers 7

    iget-wide v0, p0, Li6/b;->d:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Li6/b;->d:J

    iget-wide v2, p0, Li6/b;->c:J

    const/4 v4, 0x1

    cmp-long v5, v0, v2

    if-lez v5, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    xor-int/2addr v0, v4

    return v0
.end method
