###### Class com.google.android.gms.internal.cast.z6 (com.google.android.gms.internal.cast.z6)
.class public final Lcom/google/android/gms/internal/cast/z6;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/internal/cast/h7;


# instance fields
.field public final a:[Lcom/google/android/gms/internal/cast/h7;


# direct methods
.method public varargs constructor <init>([Lcom/google/android/gms/internal/cast/h7;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/z6;->a:[Lcom/google/android/gms/internal/cast/h7;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Class;)Lcom/google/android/gms/internal/cast/g7;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Lcom/google/android/gms/internal/cast/g7;"
        }
    .end annotation

    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x2

    if-ge v0, v1, :cond_16

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/z6;->a:[Lcom/google/android/gms/internal/cast/h7;

    aget-object v1, v1, v0

    invoke-interface {v1, p1}, Lcom/google/android/gms/internal/cast/h7;->b(Ljava/lang/Class;)Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-interface {v1, p1}, Lcom/google/android/gms/internal/cast/h7;->a(Ljava/lang/Class;)Lcom/google/android/gms/internal/cast/g7;

    move-result-object p1

    return-object p1

    :cond_13
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_16
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const-string v2, "No factory is available for message type: "

    if-eqz v1, :cond_29

    invoke-virtual {v2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_2e

    :cond_29
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v2}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    :goto_2e
    invoke-direct {v0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final b(Ljava/lang/Class;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    const/4 v2, 0x2

    if-ge v1, v2, :cond_14

    iget-object v2, p0, Lcom/google/android/gms/internal/cast/z6;->a:[Lcom/google/android/gms/internal/cast/h7;

    aget-object v2, v2, v1

    invoke-interface {v2, p1}, Lcom/google/android/gms/internal/cast/h7;->b(Ljava/lang/Class;)Z

    move-result v2

    if-eqz v2, :cond_11

    const/4 p1, 0x1

    return p1

    :cond_11
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_14
    return v0
.end method
