###### Class com.google.android.gms.internal.cast.z0 (com.google.android.gms.internal.cast.z0)
.class public final Lcom/google/android/gms/internal/cast/z0;
.super Lcom/google/android/gms/internal/cast/r0;


# instance fields
.field public final transient c:[Ljava/lang/Object;

.field public final transient d:I


# direct methods
.method public constructor <init>(I[Ljava/lang/Object;)V
    .registers 3

    invoke-direct {p0}, Ljava/util/AbstractCollection;-><init>()V

    iput-object p2, p0, Lcom/google/android/gms/internal/cast/z0;->c:[Ljava/lang/Object;

    iput p1, p0, Lcom/google/android/gms/internal/cast/z0;->d:I

    return-void
.end method


# virtual methods
.method public final get(I)Ljava/lang/Object;
    .registers 3

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/google/android/gms/internal/cast/r1;->b(II)V

    add-int/2addr p1, p1

    iget v0, p0, Lcom/google/android/gms/internal/cast/z0;->d:I

    add-int/2addr p1, v0

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/z0;->c:[Ljava/lang/Object;

    aget-object p1, v0, p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p1
.end method

.method public final size()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method
