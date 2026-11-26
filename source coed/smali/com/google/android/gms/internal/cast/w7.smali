###### Class com.google.android.gms.internal.cast.w7 (com.google.android.gms.internal.cast.w7)
.class public final Lcom/google/android/gms/internal/cast/w7;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Iterator;


# virtual methods
.method public final hasNext()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final next()Ljava/lang/Object;
    .registers 2

    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public final remove()V
    .registers 2

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
