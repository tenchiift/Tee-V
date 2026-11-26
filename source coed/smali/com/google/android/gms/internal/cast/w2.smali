###### Class com.google.android.gms.internal.cast.w2 (com.google.android.gms.internal.cast.w2)
.class public final Lcom/google/android/gms/internal/cast/w2;
.super Lcom/google/android/gms/internal/cast/g6;

# interfaces
.implements Lcom/google/android/gms/internal/cast/j7;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-static {}, Lcom/google/android/gms/internal/cast/x2;->l()Lcom/google/android/gms/internal/cast/x2;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/cast/g6;-><init>(Lcom/google/android/gms/internal/cast/i6;)V

    return-void
.end method


# virtual methods
.method public final g(Lcom/google/android/gms/internal/cast/p2;)V
    .registers 3

    iget-boolean v0, p0, Lcom/google/android/gms/internal/cast/g6;->c:Z

    if-eqz v0, :cond_a

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/g6;->f()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/gms/internal/cast/g6;->c:Z

    :cond_a
    iget-object v0, p0, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    check-cast v0, Lcom/google/android/gms/internal/cast/x2;

    invoke-static {v0, p1}, Lcom/google/android/gms/internal/cast/x2;->p(Lcom/google/android/gms/internal/cast/x2;Lcom/google/android/gms/internal/cast/p2;)V

    return-void
.end method
