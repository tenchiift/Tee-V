###### Class uc.g (uc.g)
.class public Luc/g;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Iterable;
.implements Lqc/a;


# instance fields
.field public final a:J

.field public final b:J

.field public final c:J


# direct methods
.method public constructor <init>(JJJ)V
    .registers 14

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    cmp-long v2, p5, v0

    if-eqz v2, :cond_66

    const-wide/high16 v3, -0x8000000000000000L

    cmp-long v5, p5, v3

    if-eqz v5, :cond_5e

    iput-wide p1, p0, Luc/g;->a:J

    if-lez v2, :cond_31

    cmp-long v2, p1, p3

    if-ltz v2, :cond_18

    goto :goto_51

    :cond_18
    rem-long v2, p3, p5

    cmp-long v4, v2, v0

    if-ltz v4, :cond_1f

    goto :goto_20

    :cond_1f
    add-long/2addr v2, p5

    :goto_20
    rem-long/2addr p1, p5

    cmp-long v4, p1, v0

    if-ltz v4, :cond_26

    goto :goto_27

    :cond_26
    add-long/2addr p1, p5

    :goto_27
    sub-long/2addr v2, p1

    rem-long/2addr v2, p5

    cmp-long p1, v2, v0

    if-ltz p1, :cond_2e

    goto :goto_2f

    :cond_2e
    add-long/2addr v2, p5

    :goto_2f
    sub-long/2addr p3, v2

    goto :goto_51

    :cond_31
    if-gez v2, :cond_56

    cmp-long v2, p1, p3

    if-gtz v2, :cond_38

    goto :goto_51

    :cond_38
    neg-long v2, p5

    rem-long/2addr p1, v2

    cmp-long v4, p1, v0

    if-ltz v4, :cond_3f

    goto :goto_40

    :cond_3f
    add-long/2addr p1, v2

    :goto_40
    rem-long v4, p3, v2

    cmp-long v6, v4, v0

    if-ltz v6, :cond_47

    goto :goto_48

    :cond_47
    add-long/2addr v4, v2

    :goto_48
    sub-long/2addr p1, v4

    rem-long/2addr p1, v2

    cmp-long v4, p1, v0

    if-ltz v4, :cond_4f

    goto :goto_50

    :cond_4f
    add-long/2addr p1, v2

    :goto_50
    add-long/2addr p3, p1

    :goto_51
    iput-wide p3, p0, Luc/g;->b:J

    iput-wide p5, p0, Luc/g;->c:J

    return-void

    :cond_56
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Step is zero."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Step must be greater than Long.MIN_VALUE to avoid overflow on negation."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_66
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Step must be non-zero."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 7

    instance-of v0, p1, Luc/g;

    if-eqz v0, :cond_2f

    invoke-virtual {p0}, Luc/g;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_13

    move-object v0, p1

    check-cast v0, Luc/g;

    invoke-virtual {v0}, Luc/g;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2d

    :cond_13
    check-cast p1, Luc/g;

    iget-wide v0, p1, Luc/g;->a:J

    iget-wide v2, p0, Luc/g;->a:J

    cmp-long v4, v2, v0

    if-nez v4, :cond_2f

    iget-wide v0, p0, Luc/g;->b:J

    iget-wide v2, p1, Luc/g;->b:J

    cmp-long v4, v0, v2

    if-nez v4, :cond_2f

    iget-wide v0, p0, Luc/g;->c:J

    iget-wide v2, p1, Luc/g;->c:J

    cmp-long p1, v0, v2

    if-nez p1, :cond_2f

    :cond_2d
    const/4 p1, 0x1

    return p1

    :cond_2f
    const/4 p1, 0x0

    return p1
.end method

.method public hashCode()I
    .registers 10

    invoke-virtual {p0}, Luc/g;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, -0x1

    return v0

    :cond_8
    const/16 v0, 0x1f

    int-to-long v0, v0

    iget-wide v2, p0, Luc/g;->a:J

    const/16 v4, 0x20

    ushr-long v5, v2, v4

    xor-long/2addr v2, v5

    mul-long v2, v2, v0

    iget-wide v5, p0, Luc/g;->b:J

    ushr-long v7, v5, v4

    xor-long/2addr v5, v7

    add-long/2addr v2, v5

    mul-long v2, v2, v0

    iget-wide v0, p0, Luc/g;->c:J

    ushr-long v4, v0, v4

    xor-long/2addr v0, v4

    add-long/2addr v2, v0

    long-to-int v0, v2

    return v0
.end method

.method public isEmpty()Z
    .registers 12

    iget-wide v0, p0, Luc/g;->c:J

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    iget-wide v6, p0, Luc/g;->b:J

    iget-wide v8, p0, Luc/g;->a:J

    cmp-long v10, v0, v2

    cmp-long v0, v8, v6

    if-lez v10, :cond_14

    if-lez v0, :cond_13

    return v5

    :cond_13
    return v4

    :cond_14
    if-gez v0, :cond_17

    return v5

    :cond_17
    return v4
.end method

.method public final iterator()Ljava/util/Iterator;
    .registers 8

    new-instance v0, Luc/h;

    iget-wide v3, p0, Luc/g;->b:J

    iget-wide v5, p0, Luc/g;->c:J

    iget-wide v1, p0, Luc/g;->a:J

    invoke-direct/range {v0 .. v6}, Luc/h;-><init>(JJJ)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 11

    const-wide/16 v0, 0x0

    const-string v2, " step "

    iget-wide v3, p0, Luc/g;->b:J

    iget-wide v5, p0, Luc/g;->a:J

    iget-wide v7, p0, Luc/g;->c:J

    cmp-long v9, v7, v0

    new-instance v0, Ljava/lang/StringBuilder;

    if-lez v9, :cond_29

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ".."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    :goto_24
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_29
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " downTo "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    neg-long v1, v7

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    goto :goto_24
.end method
