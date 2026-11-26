###### Class com.google.android.gms.internal.cast.v6 (com.google.android.gms.internal.cast.v6)
.class public final Lcom/google/android/gms/internal/cast/v6;
.super Lcom/google/android/gms/internal/cast/w6;


# virtual methods
.method public final a(Ljava/lang/Object;J)V
    .registers 5

    sget-object v0, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v0, p1, p2, p3}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/internal/cast/o6;

    invoke-interface {p1}, Lcom/google/android/gms/internal/cast/o6;->a0()V

    return-void
.end method

.method public final b(JLjava/lang/Object;Ljava/lang/Object;)V
    .registers 9

    sget-object v0, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v0, p3, p1, p2}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/cast/o6;

    invoke-virtual {v0, p4, p1, p2}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/google/android/gms/internal/cast/o6;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v2

    if-lez v0, :cond_28

    if-lez v2, :cond_28

    invoke-interface {v1}, Lcom/google/android/gms/internal/cast/o6;->zzc()Z

    move-result v3

    if-nez v3, :cond_25

    add-int/2addr v2, v0

    invoke-interface {v1, v2}, Lcom/google/android/gms/internal/cast/o6;->c(I)Lcom/google/android/gms/internal/cast/o6;

    move-result-object v1

    :cond_25
    invoke-interface {v1, p4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_28
    if-gtz v0, :cond_2b

    goto :goto_2c

    :cond_2b
    move-object p4, v1

    :goto_2c
    invoke-static {p1, p2, p3, p4}, Lcom/google/android/gms/internal/cast/p8;->h(JLjava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method
