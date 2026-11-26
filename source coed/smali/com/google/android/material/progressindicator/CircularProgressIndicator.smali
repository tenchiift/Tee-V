###### Class com.google.android.material.progressindicator.CircularProgressIndicator (com.google.android.material.progressindicator.CircularProgressIndicator)
.class public Lcom/google/android/material/progressindicator/CircularProgressIndicator;
.super Lcom/google/android/material/progressindicator/BaseProgressIndicator;


# virtual methods
.method public getIndeterminateAnimationType()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getIndicatorDirection()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getIndicatorInset()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getIndicatorSize()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public setIndeterminateAnimationType(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setIndicatorDirection(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setIndicatorInset(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setIndicatorSize(I)V
    .registers 3

    invoke-virtual {p0}, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getTrackThickness()I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    const/4 p1, 0x0

    throw p1
.end method

.method public setTrackThickness(I)V
    .registers 2

    invoke-super {p0, p1}, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->setTrackThickness(I)V

    const/4 p1, 0x0

    throw p1
.end method
