###### Class com.google.android.gms.internal.cast.k8 (com.google.android.gms.internal.cast.k8)
.class public final Lcom/google/android/gms/internal/cast/k8;
.super Ljava/util/AbstractList;

# interfaces
.implements Ljava/util/RandomAccess;
.implements Lcom/google/android/gms/internal/cast/t6;


# instance fields
.field public final a:Lcom/google/android/gms/internal/cast/s6;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/cast/s6;)V
    .registers 2

    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/k8;->a:Lcom/google/android/gms/internal/cast/s6;

    return-void
.end method


# virtual methods
.method public final bridge synthetic get(I)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/k8;->a:Lcom/google/android/gms/internal/cast/s6;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/cast/s6;->b(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final iterator()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/google/android/gms/internal/cast/j8;

    invoke-direct {v0, p0}, Lcom/google/android/gms/internal/cast/j8;-><init>(Lcom/google/android/gms/internal/cast/k8;)V

    return-object v0
.end method

.method public final listIterator(I)Ljava/util/ListIterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ListIterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/google/android/gms/internal/cast/i8;

    invoke-direct {v0, p0, p1}, Lcom/google/android/gms/internal/cast/i8;-><init>(Lcom/google/android/gms/internal/cast/k8;I)V

    return-object v0
.end method

.method public final p()Lcom/google/android/gms/internal/cast/t6;
    .registers 1

    return-object p0
.end method

.method public final q()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/k8;->a:Lcom/google/android/gms/internal/cast/s6;

    iget-object v0, v0, Lcom/google/android/gms/internal/cast/s6;->b:Ljava/util/ArrayList;

    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final r(I)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/k8;->a:Lcom/google/android/gms/internal/cast/s6;

    iget-object v0, v0, Lcom/google/android/gms/internal/cast/s6;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final size()I
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/k8;->a:Lcom/google/android/gms/internal/cast/s6;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/s6;->size()I

    move-result v0

    return v0
.end method
