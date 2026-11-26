###### Class com.google.android.gms.internal.cast.y0 (com.google.android.gms.internal.cast.y0)
.class public final Lcom/google/android/gms/internal/cast/y0;
.super Lcom/google/android/gms/internal/cast/t0;


# instance fields
.field public final transient c:Lcom/google/android/gms/internal/cast/z0;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/cast/z0;)V
    .registers 2

    invoke-direct {p0}, Ljava/util/AbstractCollection;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/y0;->c:Lcom/google/android/gms/internal/cast/z0;

    return-void
.end method


# virtual methods
.method public final a([Ljava/lang/Object;)I
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/y0;->c:Lcom/google/android/gms/internal/cast/z0;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/cast/r0;->a([Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public final contains(Ljava/lang/Object;)Z
    .registers 2
    .param p1    # Ljava/lang/Object;
        .annotation runtime Ljavax/annotation/CheckForNull;
        .end annotation
    .end param

    const/4 p1, 0x0

    return p1
.end method

.method public final synthetic iterator()Ljava/util/Iterator;
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/y0;->c:Lcom/google/android/gms/internal/cast/z0;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/cast/r0;->z(I)Lcom/google/android/gms/internal/cast/p0;

    move-result-object v0

    return-object v0
.end method

.method public final size()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method
