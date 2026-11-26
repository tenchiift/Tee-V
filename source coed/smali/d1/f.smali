###### Class d1.f (d1.f)
.class public final Ld1/f;
.super Ljava/lang/Object;


# instance fields
.field public a:D

.field public b:D

.field public c:Z

.field public d:D

.field public e:D

.field public f:D

.field public g:D

.field public h:D

.field public i:D

.field public final j:Ld1/d$g;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide v0, 0x4097700000000000L    # 1500.0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    iput-wide v0, p0, Ld1/f;->a:D

    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    iput-wide v0, p0, Ld1/f;->b:D

    const/4 v0, 0x0

    iput-boolean v0, p0, Ld1/f;->c:Z

    const-wide v0, 0x7fefffffffffffffL    # Double.MAX_VALUE

    iput-wide v0, p0, Ld1/f;->i:D

    new-instance v0, Ld1/d$g;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Ld1/f;->j:Ld1/d$g;

    return-void
.end method

.method public constructor <init>(F)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide v0, 0x4097700000000000L    # 1500.0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    iput-wide v0, p0, Ld1/f;->a:D

    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    iput-wide v0, p0, Ld1/f;->b:D

    const/4 v0, 0x0

    iput-boolean v0, p0, Ld1/f;->c:Z

    new-instance v0, Ld1/d$g;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Ld1/f;->j:Ld1/d$g;

    float-to-double v0, p1

    iput-wide v0, p0, Ld1/f;->i:D

    return-void
.end method


# virtual methods
.method public final a(F)V
    .registers 4

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-ltz v0, :cond_c

    float-to-double v0, p1

    iput-wide v0, p0, Ld1/f;->b:D

    const/4 p1, 0x0

    iput-boolean p1, p0, Ld1/f;->c:Z

    return-void

    :cond_c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Damping ratio must be non-negative"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final b(F)V
    .registers 4

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-lez v0, :cond_10

    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    iput-wide v0, p0, Ld1/f;->a:D

    const/4 p1, 0x0

    iput-boolean p1, p0, Ld1/f;->c:Z

    return-void

    :cond_10
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Spring stiffness constant must be positive."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final c(DDJ)Ld1/d$g;
    .registers 23

    move-object/from16 v0, p0

    iget-boolean v1, v0, Ld1/f;->c:Z

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    if-eqz v1, :cond_b

    :goto_8
    move-wide/from16 v4, p5

    goto :goto_5d

    :cond_b
    iget-wide v4, v0, Ld1/f;->i:D

    const-wide v6, 0x7fefffffffffffffL    # Double.MAX_VALUE

    cmpl-double v1, v4, v6

    if-eqz v1, :cond_14c

    iget-wide v4, v0, Ld1/f;->b:D

    cmpl-double v1, v4, v2

    if-lez v1, :cond_41

    neg-double v6, v4

    iget-wide v8, v0, Ld1/f;->a:D

    mul-double v6, v6, v8

    mul-double v4, v4, v4

    sub-double/2addr v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    mul-double v4, v4, v8

    add-double/2addr v4, v6

    iput-wide v4, v0, Ld1/f;->f:D

    iget-wide v4, v0, Ld1/f;->b:D

    neg-double v6, v4

    iget-wide v8, v0, Ld1/f;->a:D

    mul-double v6, v6, v8

    mul-double v4, v4, v4

    sub-double/2addr v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    mul-double v4, v4, v8

    sub-double/2addr v6, v4

    iput-wide v6, v0, Ld1/f;->g:D

    goto :goto_59

    :cond_41
    const-wide/16 v6, 0x0

    cmpl-double v1, v4, v6

    if-ltz v1, :cond_59

    cmpg-double v1, v4, v2

    if-gez v1, :cond_59

    iget-wide v6, v0, Ld1/f;->a:D

    mul-double v4, v4, v4

    sub-double v4, v2, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    mul-double v4, v4, v6

    iput-wide v4, v0, Ld1/f;->h:D

    :cond_59
    :goto_59
    const/4 v1, 0x1

    iput-boolean v1, v0, Ld1/f;->c:Z

    goto :goto_8

    :goto_5d
    long-to-double v4, v4

    const-wide v6, 0x408f400000000000L    # 1000.0

    div-double/2addr v4, v6

    iget-wide v6, v0, Ld1/f;->i:D

    sub-double v6, p1, v6

    iget-wide v8, v0, Ld1/f;->b:D

    const-wide v10, 0x4005bf0a8b145769L    # Math.E

    cmpl-double v1, v8, v2

    if-lez v1, :cond_ad

    iget-wide v1, v0, Ld1/f;->g:D

    mul-double v8, v1, v6

    sub-double v8, v8, p3

    iget-wide v12, v0, Ld1/f;->f:D

    sub-double v12, v1, v12

    div-double/2addr v8, v12

    sub-double/2addr v6, v8

    mul-double v1, v1, v4

    invoke-static {v10, v11, v1, v2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    mul-double v1, v1, v6

    iget-wide v12, v0, Ld1/f;->f:D

    mul-double v12, v12, v4

    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v12

    mul-double v12, v12, v8

    add-double/2addr v12, v1

    iget-wide v1, v0, Ld1/f;->g:D

    mul-double v6, v6, v1

    mul-double v1, v1, v4

    invoke-static {v10, v11, v1, v2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    mul-double v1, v1, v6

    iget-wide v6, v0, Ld1/f;->f:D

    mul-double v8, v8, v6

    mul-double v6, v6, v4

    invoke-static {v10, v11, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    mul-double v3, v3, v8

    add-double/2addr v3, v1

    goto/16 :goto_140

    :cond_ad
    if-nez v1, :cond_dc

    iget-wide v1, v0, Ld1/f;->a:D

    mul-double v8, v1, v6

    add-double v8, v8, p3

    mul-double v12, v8, v4

    add-double/2addr v12, v6

    neg-double v1, v1

    mul-double v1, v1, v4

    invoke-static {v10, v11, v1, v2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    mul-double v1, v1, v12

    iget-wide v6, v0, Ld1/f;->a:D

    neg-double v6, v6

    mul-double v6, v6, v4

    invoke-static {v10, v11, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    mul-double v6, v6, v12

    iget-wide v12, v0, Ld1/f;->a:D

    neg-double v12, v12

    mul-double v6, v6, v12

    mul-double v12, v12, v4

    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    mul-double v3, v3, v8

    add-double/2addr v3, v6

    move-wide v12, v1

    goto :goto_140

    :cond_dc
    iget-wide v12, v0, Ld1/f;->h:D

    div-double/2addr v2, v12

    iget-wide v12, v0, Ld1/f;->a:D

    mul-double v14, v8, v12

    mul-double v14, v14, v6

    add-double v14, v14, p3

    mul-double v14, v14, v2

    neg-double v1, v8

    mul-double v1, v1, v12

    mul-double v1, v1, v4

    invoke-static {v10, v11, v1, v2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    iget-wide v8, v0, Ld1/f;->h:D

    mul-double v8, v8, v4

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    mul-double v8, v8, v6

    iget-wide v12, v0, Ld1/f;->h:D

    mul-double v12, v12, v4

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    mul-double v12, v12, v14

    add-double/2addr v12, v8

    mul-double v12, v12, v1

    iget-wide v1, v0, Ld1/f;->a:D

    neg-double v8, v1

    mul-double v8, v8, v12

    iget-wide v10, v0, Ld1/f;->b:D

    mul-double v8, v8, v10

    neg-double v10, v10

    mul-double v10, v10, v1

    mul-double v10, v10, v4

    const-wide v1, 0x4005bf0a8b145769L    # Math.E

    invoke-static {v1, v2, v10, v11}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    iget-wide v10, v0, Ld1/f;->h:D

    move-wide/from16 p1, v1

    neg-double v1, v10

    mul-double v1, v1, v6

    mul-double v10, v10, v4

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    mul-double v6, v6, v1

    iget-wide v1, v0, Ld1/f;->h:D

    mul-double v14, v14, v1

    mul-double v1, v1, v4

    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    mul-double v1, v1, v14

    add-double/2addr v1, v6

    mul-double v1, v1, p1

    add-double v3, v1, v8

    :goto_140
    iget-wide v1, v0, Ld1/f;->i:D

    add-double/2addr v12, v1

    double-to-float v1, v12

    iget-object v2, v0, Ld1/f;->j:Ld1/d$g;

    iput v1, v2, Ld1/d$g;->a:F

    double-to-float v1, v3

    iput v1, v2, Ld1/d$g;->b:F

    return-object v2

    :cond_14c
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Error: Final position of the spring must be set before the animation starts"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
