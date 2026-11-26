###### Class com.google.android.gms.internal.cast.y6 (com.google.android.gms.internal.cast.y6)
.class public final Lcom/google/android/gms/internal/cast/y6;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/internal/cast/h7;


# virtual methods
.method public final a(Ljava/lang/Class;)Lcom/google/android/gms/internal/cast/g7;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Lcom/google/android/gms/internal/cast/g7;"
        }
    .end annotation

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "This should never be called."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final b(Ljava/lang/Class;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)Z"
        }
    .end annotation

    const/4 p1, 0x0

    return p1
.end method
