###### Class l9.j (l9.j)
.class public final Ll9/j;
.super Lag/h0;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final q(Ll9/n;FF)V
    .registers 13

    mul-float p3, p3, p2

    const/high16 p2, 0x43340000    # 180.0f

    const/high16 v0, 0x42b40000    # 90.0f

    const/4 v1, 0x0

    invoke-virtual {p1, v1, p3, p2, v0}, Ll9/n;->d(FFFF)V

    const/high16 p2, 0x40000000    # 2.0f

    mul-float p3, p3, p2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p2, Ll9/n$c;

    const/4 v0, 0x0

    invoke-direct {p2, v0, v1, p3, p3}, Ll9/n$c;-><init>(FFFF)V

    const/high16 v2, 0x43340000    # 180.0f

    iput v2, p2, Ll9/n$c;->f:F

    const/high16 v3, 0x42b40000    # 90.0f

    iput v3, p2, Ll9/n$c;->g:F

    iget-object v4, p1, Ll9/n;->g:Ljava/util/ArrayList;

    invoke-virtual {v4, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v4, Ll9/n$a;

    invoke-direct {v4, p2}, Ll9/n$a;-><init>(Ll9/n$c;)V

    add-float p2, v2, v3

    const/4 v5, 0x0

    cmpg-float v3, v3, v5

    if-gez v3, :cond_32

    const/4 v3, 0x1

    goto :goto_33

    :cond_32
    const/4 v3, 0x0

    :goto_33
    const/high16 v5, 0x43b40000    # 360.0f

    const/high16 v6, 0x43340000    # 180.0f

    if-eqz v3, :cond_3b

    add-float/2addr v2, v6

    rem-float/2addr v2, v5

    :cond_3b
    if-eqz v3, :cond_40

    add-float/2addr v6, p2

    rem-float/2addr v6, v5

    goto :goto_41

    :cond_40
    move v6, p2

    :goto_41
    invoke-virtual {p1, v2}, Ll9/n;->a(F)V

    iget-object v2, p1, Ll9/n;->h:Ljava/util/ArrayList;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput v6, p1, Ll9/n;->e:F

    add-float v2, v0, p3

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float v2, v2, v3

    sub-float v0, p3, v0

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v0, v4

    float-to-double v5, p2

    invoke-static {v5, v6}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    double-to-float p2, v7

    mul-float v0, v0, p2

    add-float/2addr v0, v2

    iput v0, p1, Ll9/n;->c:F

    add-float p2, v1, p3

    mul-float p2, p2, v3

    sub-float/2addr p3, v1

    div-float/2addr p3, v4

    invoke-static {v5, v6}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    mul-float p3, p3, v0

    add-float/2addr p3, p2

    iput p3, p1, Ll9/n;->d:F

    return-void
.end method
