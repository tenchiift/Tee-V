###### Class k4.e (k4.e)
.class public final Lk4/e;
.super Ljava/lang/Object;

# interfaces
.implements Lk4/c$a;


# instance fields
.field public final b:J

.field public final c:J

.field public final d:J

.field public final e:[J

.field public final f:J

.field public final g:I


# direct methods
.method public constructor <init>(JJJ[JJI)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lk4/e;->b:J

    iput-wide p3, p0, Lk4/e;->c:J

    iput-wide p5, p0, Lk4/e;->d:J

    iput-object p7, p0, Lk4/e;->e:[J

    iput-wide p8, p0, Lk4/e;->f:J

    iput p10, p0, Lk4/e;->g:I

    return-void
.end method


# virtual methods
.method public final a(J)J
    .registers 22

    move-object/from16 v0, p0

    invoke-virtual {v0}, Lk4/e;->c()Z

    move-result v1

    if-eqz v1, :cond_e

    iget-wide v4, v0, Lk4/e;->b:J

    cmp-long v1, p1, v4

    if-gez v1, :cond_11

    :cond_e
    const-wide/16 v17, 0x0

    goto :goto_5e

    :cond_11
    sub-long v4, p1, v4

    long-to-double v4, v4

    const-wide/high16 v6, 0x4070000000000000L    # 256.0

    mul-double v4, v4, v6

    iget-wide v6, v0, Lk4/e;->f:J

    long-to-double v6, v6

    div-double/2addr v4, v6

    double-to-long v6, v4

    const/4 v1, 0x0

    iget-object v8, v0, Lk4/e;->e:[J

    invoke-static {v8, v6, v7, v1}, Lb5/r;->c([JJZ)I

    move-result v1

    add-int/lit8 v6, v1, 0x1

    int-to-long v9, v6

    iget-wide v11, v0, Lk4/e;->c:J

    mul-long v9, v9, v11

    const-wide/16 v13, 0x64

    div-long/2addr v9, v13

    if-nez v6, :cond_35

    const-wide/16 v2, 0x0

    :goto_32
    const-wide/16 v17, 0x0

    goto :goto_39

    :cond_35
    aget-wide v15, v8, v1

    move-wide v2, v15

    goto :goto_32

    :goto_39
    const/16 v7, 0x63

    if-ne v6, v7, :cond_40

    const-wide/16 v6, 0x100

    goto :goto_42

    :cond_40
    aget-wide v6, v8, v6

    :goto_42
    add-int/lit8 v1, v1, 0x2

    move-wide/from16 p1, v13

    int-to-long v13, v1

    mul-long v11, v11, v13

    div-long v11, v11, p1

    cmp-long v1, v6, v2

    if-nez v1, :cond_52

    move-wide/from16 v2, v17

    goto :goto_5c

    :cond_52
    sub-long/2addr v11, v9

    long-to-double v11, v11

    long-to-double v13, v2

    sub-double/2addr v4, v13

    mul-double v4, v4, v11

    sub-long/2addr v6, v2

    long-to-double v1, v6

    div-double/2addr v4, v1

    double-to-long v2, v4

    :goto_5c
    add-long/2addr v9, v2

    return-wide v9

    :goto_5e
    return-wide v17
.end method

.method public final c()Z
    .registers 2

    iget-object v0, p0, Lk4/e;->e:[J

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public final d()J
    .registers 3

    iget-wide v0, p0, Lk4/e;->c:J

    return-wide v0
.end method

.method public final h(J)J
    .registers 14

    invoke-virtual {p0}, Lk4/e;->c()Z

    move-result v0

    iget-wide v1, p0, Lk4/e;->b:J

    if-nez v0, :cond_9

    return-wide v1

    :cond_9
    long-to-float p1, p1

    const/high16 p2, 0x42c80000    # 100.0f

    mul-float p1, p1, p2

    iget-wide v3, p0, Lk4/e;->c:J

    long-to-float v0, v3

    div-float/2addr p1, v0

    const/4 v0, 0x0

    cmpg-float v3, p1, v0

    if-gtz v3, :cond_18

    goto :goto_39

    :cond_18
    const/high16 v3, 0x43800000    # 256.0f

    cmpl-float p2, p1, p2

    if-ltz p2, :cond_21

    const/high16 v0, 0x43800000    # 256.0f

    goto :goto_39

    :cond_21
    float-to-int p2, p1

    iget-object v4, p0, Lk4/e;->e:[J

    if-nez p2, :cond_27

    goto :goto_2c

    :cond_27
    add-int/lit8 v0, p2, -0x1

    aget-wide v5, v4, v0

    long-to-float v0, v5

    :goto_2c
    const/16 v5, 0x63

    if-ge p2, v5, :cond_33

    aget-wide v3, v4, p2

    long-to-float v3, v3

    :cond_33
    sub-float/2addr v3, v0

    int-to-float p2, p2

    invoke-static {p1, p2, v3, v0}, Landroidx/appcompat/view/menu/r;->d(FFFF)F

    move-result v0

    :goto_39
    const-wide/high16 p1, 0x3f70000000000000L    # 0.00390625

    float-to-double v3, v0

    mul-double v3, v3, p1

    iget-wide p1, p0, Lk4/e;->f:J

    long-to-double v5, p1

    mul-double v3, v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    add-long/2addr v3, v1

    const-wide/16 v5, -0x1

    const-wide/16 v7, 0x1

    iget-wide v9, p0, Lk4/e;->d:J

    cmp-long v0, v9, v5

    if-eqz v0, :cond_54

    sub-long/2addr v9, v7

    goto :goto_5b

    :cond_54
    iget v0, p0, Lk4/e;->g:I

    int-to-long v5, v0

    sub-long/2addr v1, v5

    add-long/2addr v1, p1

    sub-long v9, v1, v7

    :goto_5b
    invoke-static {v3, v4, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    return-wide p1
.end method
