###### Class l5.d (l5.d)
.class public Ll5/d;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/u;


# instance fields
.field public final a:J

.field public final b:J

.field public final c:I

.field public final d:J

.field public final e:I

.field public final f:J


# direct methods
.method public constructor <init>(JJII)V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Ll5/d;->a:J

    iput-wide p3, p0, Ll5/d;->b:J

    const/4 v0, -0x1

    if-ne p6, v0, :cond_b

    const/4 p6, 0x1

    :cond_b
    iput p6, p0, Ll5/d;->c:I

    iput p5, p0, Ll5/d;->e:I

    const-wide/16 v0, -0x1

    cmp-long p6, p1, v0

    if-nez p6, :cond_1f

    iput-wide v0, p0, Ll5/d;->d:J

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide p1, p0, Ll5/d;->f:J

    return-void

    :cond_1f
    sub-long/2addr p1, p3

    iput-wide p1, p0, Ll5/d;->d:J

    const-wide/16 p3, 0x0

    invoke-static {p3, p4, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    const-wide/32 p3, 0x7a1200

    mul-long p1, p1, p3

    int-to-long p3, p5

    div-long/2addr p1, p3

    iput-wide p1, p0, Ll5/d;->f:J

    return-void
.end method


# virtual methods
.method public final c()Z
    .registers 6

    iget-wide v0, p0, Ll5/d;->d:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public final d()J
    .registers 3

    iget-wide v0, p0, Ll5/d;->f:J

    return-wide v0
.end method

.method public final g(J)Ll5/u$a;
    .registers 24

    move-object/from16 v0, p0

    const-wide/16 v1, -0x1

    const-wide/16 v3, 0x0

    iget-wide v5, v0, Ll5/d;->b:J

    iget-wide v7, v0, Ll5/d;->d:J

    cmp-long v9, v7, v1

    if-nez v9, :cond_19

    new-instance v1, Ll5/u$a;

    new-instance v2, Ll5/v;

    invoke-direct {v2, v3, v4, v5, v6}, Ll5/v;-><init>(JJ)V

    invoke-direct {v1, v2, v2}, Ll5/u$a;-><init>(Ll5/v;Ll5/v;)V

    return-object v1

    :cond_19
    iget v1, v0, Ll5/d;->e:I

    int-to-long v9, v1

    mul-long v9, v9, p1

    const-wide/32 v11, 0x7a1200

    div-long/2addr v9, v11

    iget v2, v0, Ll5/d;->c:I

    int-to-long v13, v2

    div-long/2addr v9, v13

    mul-long v15, v9, v13

    const-wide/16 v17, 0x0

    sub-long v19, v7, v13

    invoke-static/range {v15 .. v20}, Ld7/j0;->l(JJJ)J

    move-result-wide v7

    add-long/2addr v7, v5

    sub-long v9, v7, v5

    invoke-static {v3, v4, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    mul-long v9, v9, v11

    move-wide v15, v11

    int-to-long v11, v1

    div-long/2addr v9, v11

    new-instance v2, Ll5/v;

    invoke-direct {v2, v9, v10, v7, v8}, Ll5/v;-><init>(JJ)V

    cmp-long v11, v9, p1

    if-gez v11, :cond_62

    add-long/2addr v7, v13

    iget-wide v9, v0, Ll5/d;->a:J

    cmp-long v11, v7, v9

    if-ltz v11, :cond_4d

    goto :goto_62

    :cond_4d
    sub-long v5, v7, v5

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    mul-long v3, v3, v15

    int-to-long v5, v1

    div-long/2addr v3, v5

    new-instance v1, Ll5/v;

    invoke-direct {v1, v3, v4, v7, v8}, Ll5/v;-><init>(JJ)V

    new-instance v3, Ll5/u$a;

    invoke-direct {v3, v2, v1}, Ll5/u$a;-><init>(Ll5/v;Ll5/v;)V

    return-object v3

    :cond_62
    :goto_62
    new-instance v1, Ll5/u$a;

    invoke-direct {v1, v2, v2}, Ll5/u$a;-><init>(Ll5/v;Ll5/v;)V

    return-object v1
.end method
