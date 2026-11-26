###### Class com.google.android.gms.internal.cast.h8 (com.google.android.gms.internal.cast.h8)
.class public final Lcom/google/android/gms/internal/cast/h8;
.super Lcom/google/android/gms/internal/cast/f8;


# virtual methods
.method public final a(Ljava/lang/Object;)I
    .registers 4

    check-cast p1, Lcom/google/android/gms/internal/cast/g8;

    iget v0, p1, Lcom/google/android/gms/internal/cast/g8;->c:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_a

    const/4 v0, 0x0

    iput v0, p1, Lcom/google/android/gms/internal/cast/g8;->c:I

    :cond_a
    return v0
.end method

.method public final b(Ljava/lang/Object;)I
    .registers 4

    check-cast p1, Lcom/google/android/gms/internal/cast/g8;

    iget v0, p1, Lcom/google/android/gms/internal/cast/g8;->c:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_a

    const/4 v0, 0x0

    iput v0, p1, Lcom/google/android/gms/internal/cast/g8;->c:I

    :cond_a
    return v0
.end method

.method public final synthetic c(Ljava/lang/Object;)Lcom/google/android/gms/internal/cast/g8;
    .registers 2

    check-cast p1, Lcom/google/android/gms/internal/cast/i6;

    iget-object p1, p1, Lcom/google/android/gms/internal/cast/i6;->zzc:Lcom/google/android/gms/internal/cast/g8;

    return-object p1
.end method

.method public final d(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    check-cast p2, Lcom/google/android/gms/internal/cast/g8;

    sget-object v0, Lcom/google/android/gms/internal/cast/g8;->d:Lcom/google/android/gms/internal/cast/g8;

    invoke-virtual {p2, v0}, Lcom/google/android/gms/internal/cast/g8;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    return-object p1

    :cond_b
    check-cast p1, Lcom/google/android/gms/internal/cast/g8;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p1, Lcom/google/android/gms/internal/cast/g8;->a:[I

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    iget-object v2, p2, Lcom/google/android/gms/internal/cast/g8;->a:[I

    invoke-static {v2, v1, v0, v1, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p1, p1, Lcom/google/android/gms/internal/cast/g8;->b:[Ljava/lang/Object;

    invoke-static {p1, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    iget-object p2, p2, Lcom/google/android/gms/internal/cast/g8;->b:[Ljava/lang/Object;

    invoke-static {p2, v1, p1, v1, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-instance p2, Lcom/google/android/gms/internal/cast/g8;

    invoke-direct {p2, v0, p1}, Lcom/google/android/gms/internal/cast/g8;-><init>([I[Ljava/lang/Object;)V

    return-object p2
.end method

.method public final e(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/gms/internal/cast/i6;

    iget-object p1, p1, Lcom/google/android/gms/internal/cast/i6;->zzc:Lcom/google/android/gms/internal/cast/g8;

    return-void
.end method

.method public final synthetic f(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    check-cast p2, Lcom/google/android/gms/internal/cast/g8;

    check-cast p1, Lcom/google/android/gms/internal/cast/i6;

    iput-object p2, p1, Lcom/google/android/gms/internal/cast/i6;->zzc:Lcom/google/android/gms/internal/cast/g8;

    return-void
.end method
