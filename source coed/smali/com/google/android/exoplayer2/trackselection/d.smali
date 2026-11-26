###### Class com.google.android.exoplayer2.trackselection.d (com.google.android.exoplayer2.trackselection.d)
.class public final Lcom/google/android/exoplayer2/trackselection/d;
.super Ljava/lang/Object;


# direct methods
.method public static a(Lcom/google/android/exoplayer2/trackselection/b;)Lc7/w$a;
    .registers 8

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-interface {p0}, Lb7/f;->length()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_b
    if-ge v4, v2, :cond_18

    invoke-interface {p0, v4, v0, v1}, Lcom/google/android/exoplayer2/trackselection/b;->d(IJ)Z

    move-result v6

    if-eqz v6, :cond_15

    add-int/lit8 v5, v5, 0x1

    :cond_15
    add-int/lit8 v4, v4, 0x1

    goto :goto_b

    :cond_18
    new-instance p0, Lc7/w$a;

    const/4 v0, 0x1

    invoke-direct {p0, v0, v3, v2, v5}, Lc7/w$a;-><init>(IIII)V

    return-object p0
.end method
