###### Class com.google.android.material.carousel.a (com.google.android.material.carousel.a)
.class public final Lcom/google/android/material/carousel/a;
.super Ljava/lang/Object;


# direct methods
.method public static a(FFI)F
    .registers 4

    add-int/lit8 p2, p2, -0x1

    const/4 v0, 0x0

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    int-to-float p2, p2

    mul-float p2, p2, p1

    add-float/2addr p2, p0

    return p2
.end method

.method public static b(FFI)F
    .registers 3

    if-lez p2, :cond_7

    const/high16 p2, 0x40000000    # 2.0f

    div-float/2addr p1, p2

    add-float/2addr p1, p0

    return p1

    :cond_7
    return p0
.end method

.method public static c(FFFI)F
    .registers 4

    if-lez p3, :cond_7

    const/high16 p0, 0x40000000    # 2.0f

    div-float/2addr p2, p0

    add-float/2addr p2, p1

    return p2

    :cond_7
    return p0
.end method
