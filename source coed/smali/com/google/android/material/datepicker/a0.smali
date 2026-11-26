###### Class com.google.android.material.datepicker.a0 (com.google.android.material.datepicker.a0)
.class public final Lcom/google/android/material/datepicker/a0;
.super Landroidx/recyclerview/widget/o;


# virtual methods
.method public final j(Landroid/util/DisplayMetrics;)F
    .registers 3

    iget p1, p1, Landroid/util/DisplayMetrics;->densityDpi:I

    int-to-float p1, p1

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr v0, p1

    return v0
.end method
