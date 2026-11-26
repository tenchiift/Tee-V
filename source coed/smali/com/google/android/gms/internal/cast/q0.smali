###### Class com.google.android.gms.internal.cast.q0 (com.google.android.gms.internal.cast.q0)
.class public final Lcom/google/android/gms/internal/cast/q0;
.super Lcom/google/android/gms/internal/cast/r0;


# instance fields
.field public final transient c:I

.field public final transient d:I

.field public final synthetic e:Lcom/google/android/gms/internal/cast/r0;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/cast/r0;II)V
    .registers 4

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/q0;->e:Lcom/google/android/gms/internal/cast/r0;

    invoke-direct {p0}, Ljava/util/AbstractCollection;-><init>()V

    iput p2, p0, Lcom/google/android/gms/internal/cast/q0;->c:I

    iput p3, p0, Lcom/google/android/gms/internal/cast/q0;->d:I

    return-void
.end method


# virtual methods
.method public final get(I)Ljava/lang/Object;
    .registers 3

    iget v0, p0, Lcom/google/android/gms/internal/cast/q0;->d:I

    invoke-static {p1, v0}, Lcom/google/android/gms/internal/cast/r1;->b(II)V

    iget v0, p0, Lcom/google/android/gms/internal/cast/q0;->c:I

    add-int/2addr p1, v0

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/q0;->e:Lcom/google/android/gms/internal/cast/r0;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final size()I
    .registers 2

    iget v0, p0, Lcom/google/android/gms/internal/cast/q0;->d:I

    return v0
.end method

.method public final bridge synthetic subList(II)Ljava/util/List;
    .registers 3

    invoke-virtual {p0, p1, p2}, Lcom/google/android/gms/internal/cast/q0;->y(II)Lcom/google/android/gms/internal/cast/r0;

    move-result-object p1

    return-object p1
.end method

.method public final u()I
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/q0;->e:Lcom/google/android/gms/internal/cast/r0;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/o0;->v()I

    move-result v0

    iget v1, p0, Lcom/google/android/gms/internal/cast/q0;->c:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/google/android/gms/internal/cast/q0;->d:I

    add-int/2addr v0, v1

    return v0
.end method

.method public final v()I
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/q0;->e:Lcom/google/android/gms/internal/cast/r0;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/o0;->v()I

    move-result v0

    iget v1, p0, Lcom/google/android/gms/internal/cast/q0;->c:I

    add-int/2addr v0, v1

    return v0
.end method

.method public final x()[Ljava/lang/Object;
    .registers 2
    .annotation runtime Ljavax/annotation/CheckForNull;
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/q0;->e:Lcom/google/android/gms/internal/cast/r0;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/o0;->x()[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final y(II)Lcom/google/android/gms/internal/cast/r0;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Lcom/google/android/gms/internal/cast/r0;"
        }
    .end annotation

    iget v0, p0, Lcom/google/android/gms/internal/cast/q0;->d:I

    invoke-static {p1, p2, v0}, Lcom/google/android/gms/internal/cast/r1;->c(III)V

    iget v0, p0, Lcom/google/android/gms/internal/cast/q0;->c:I

    add-int/2addr p1, v0

    add-int/2addr p2, v0

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/q0;->e:Lcom/google/android/gms/internal/cast/r0;

    invoke-virtual {v0, p1, p2}, Lcom/google/android/gms/internal/cast/r0;->y(II)Lcom/google/android/gms/internal/cast/r0;

    move-result-object p1

    return-object p1
.end method
