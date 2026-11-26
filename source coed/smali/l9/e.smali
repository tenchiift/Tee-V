###### Class l9.e (l9.e)
.class public final Ll9/e;
.super Lag/h0;


# virtual methods
.method public final q(Ll9/n;FF)V
    .registers 8

    mul-float p3, p3, p2

    const/high16 p2, 0x43340000    # 180.0f

    const/4 v0, 0x0

    const/high16 v1, 0x42b40000    # 90.0f

    invoke-virtual {p1, v0, p3, p2, v1}, Ll9/n;->d(FFFF)V

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    float-to-double p2, p3

    mul-double v1, v1, p2

    double-to-float v1, v1

    float-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    mul-double v2, v2, p2

    double-to-float p2, v2

    invoke-virtual {p1, v1, p2}, Ll9/n;->c(FF)V

    return-void
.end method
