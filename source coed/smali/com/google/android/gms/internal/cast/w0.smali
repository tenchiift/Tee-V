###### Class com.google.android.gms.internal.cast.w0 (com.google.android.gms.internal.cast.w0)
.class public final Lcom/google/android/gms/internal/cast/w0;
.super Lcom/google/android/gms/internal/cast/t0;


# instance fields
.field public final transient c:[Ljava/lang/Object;


# direct methods
.method public constructor <init>([Ljava/lang/Object;)V
    .registers 2

    invoke-direct {p0}, Ljava/util/AbstractCollection;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/w0;->c:[Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a([Ljava/lang/Object;)I
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/t0;->b:Lcom/google/android/gms/internal/cast/r0;

    if-nez v0, :cond_b

    new-instance v0, Lcom/google/android/gms/internal/cast/v0;

    invoke-direct {v0, p0}, Lcom/google/android/gms/internal/cast/v0;-><init>(Lcom/google/android/gms/internal/cast/w0;)V

    iput-object v0, p0, Lcom/google/android/gms/internal/cast/t0;->b:Lcom/google/android/gms/internal/cast/r0;

    :cond_b
    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/cast/r0;->a([Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public final contains(Ljava/lang/Object;)Z
    .registers 4
    .param p1    # Ljava/lang/Object;
        .annotation runtime Ljavax/annotation/CheckForNull;
        .end annotation
    .end param

    instance-of v0, p1, Ljava/util/Map$Entry;

    const/4 v1, 0x0

    if-eqz v0, :cond_19

    check-cast p1, Ljava/util/Map$Entry;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_19

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_19

    const/4 p1, 0x1

    return p1

    :cond_19
    return v1
.end method

.method public final iterator()Ljava/util/Iterator;
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/t0;->b:Lcom/google/android/gms/internal/cast/r0;

    if-nez v0, :cond_b

    new-instance v0, Lcom/google/android/gms/internal/cast/v0;

    invoke-direct {v0, p0}, Lcom/google/android/gms/internal/cast/v0;-><init>(Lcom/google/android/gms/internal/cast/w0;)V

    iput-object v0, p0, Lcom/google/android/gms/internal/cast/t0;->b:Lcom/google/android/gms/internal/cast/r0;

    :cond_b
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
