###### Class c5.m1 (c5.m1)
.class public final Lc5/m1;
.super Ljava/lang/Object;


# static fields
.field public static final c:Lc5/m1;


# instance fields
.field public final a:J

.field public final b:J


# direct methods
.method static constructor <clinit>()V
    .registers 6

    new-instance v0, Lc5/m1;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2, v1, v2}, Lc5/m1;-><init>(JJ)V

    new-instance v3, Lc5/m1;

    const-wide v4, 0x7fffffffffffffffL

    invoke-direct {v3, v4, v5, v4, v5}, Lc5/m1;-><init>(JJ)V

    new-instance v3, Lc5/m1;

    invoke-direct {v3, v4, v5, v1, v2}, Lc5/m1;-><init>(JJ)V

    new-instance v3, Lc5/m1;

    invoke-direct {v3, v1, v2, v4, v5}, Lc5/m1;-><init>(JJ)V

    sput-object v0, Lc5/m1;->c:Lc5/m1;

    return-void
.end method

.method public constructor <init>(JJ)V
    .registers 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    const/4 v1, 0x1

    const-wide/16 v2, 0x0

    cmp-long v4, p1, v2

    if-ltz v4, :cond_d

    const/4 v4, 0x1

    goto :goto_e

    :cond_d
    const/4 v4, 0x0

    :goto_e
    invoke-static {v4}, Ld7/a;->b(Z)V

    cmp-long v4, p3, v2

    if-ltz v4, :cond_16

    const/4 v0, 0x1

    :cond_16
    invoke-static {v0}, Ld7/a;->b(Z)V

    iput-wide p1, p0, Lc5/m1;->a:J

    iput-wide p3, p0, Lc5/m1;->b:J

    return-void
.end method


# virtual methods
.method public final a(JJJ)J
    .registers 17

    iget-wide v0, p0, Lc5/m1;->b:J

    iget-wide v2, p0, Lc5/m1;->a:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-nez v6, :cond_f

    cmp-long v6, v0, v4

    if-nez v6, :cond_f

    return-wide p1

    :cond_f
    sget v6, Ld7/j0;->a:I

    sub-long v6, p1, v2

    xor-long/2addr v2, p1

    xor-long v8, p1, v6

    and-long/2addr v2, v8

    cmp-long v8, v2, v4

    if-gez v8, :cond_1d

    const-wide/high16 v6, -0x8000000000000000L

    :cond_1d
    add-long v2, p1, v0

    xor-long v8, p1, v2

    xor-long/2addr v0, v2

    and-long/2addr v0, v8

    cmp-long v8, v0, v4

    if-gez v8, :cond_2c

    const-wide v2, 0x7fffffffffffffffL

    :cond_2c
    const/4 v0, 0x0

    const/4 v1, 0x1

    cmp-long v4, v6, p3

    if-gtz v4, :cond_38

    cmp-long v4, p3, v2

    if-gtz v4, :cond_38

    const/4 v4, 0x1

    goto :goto_39

    :cond_38
    const/4 v4, 0x0

    :goto_39
    cmp-long v5, v6, p5

    if-gtz v5, :cond_42

    cmp-long v5, p5, v2

    if-gtz v5, :cond_42

    const/4 v0, 0x1

    :cond_42
    if-eqz v4, :cond_57

    if-eqz v0, :cond_57

    sub-long v0, p3, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    sub-long p1, p5, p1

    invoke-static {p1, p2}, Ljava/lang/Math;->abs(J)J

    move-result-wide p1

    cmp-long v2, v0, p1

    if-gtz v2, :cond_5c

    goto :goto_59

    :cond_57
    if-eqz v4, :cond_5a

    :goto_59
    return-wide p3

    :cond_5a
    if-eqz v0, :cond_5d

    :cond_5c
    return-wide p5

    :cond_5d
    return-wide v6
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_23

    const-class v2, Lc5/m1;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_10

    goto :goto_23

    :cond_10
    check-cast p1, Lc5/m1;

    iget-wide v2, p0, Lc5/m1;->a:J

    iget-wide v4, p1, Lc5/m1;->a:J

    cmp-long v6, v2, v4

    if-nez v6, :cond_23

    iget-wide v2, p0, Lc5/m1;->b:J

    iget-wide v4, p1, Lc5/m1;->b:J

    cmp-long p1, v2, v4

    if-nez p1, :cond_23

    return v0

    :cond_23
    :goto_23
    return v1
.end method

.method public final hashCode()I
    .registers 5

    iget-wide v0, p0, Lc5/m1;->a:J

    long-to-int v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-wide v2, p0, Lc5/m1;->b:J

    long-to-int v0, v2

    add-int/2addr v1, v0

    return v1
.end method
