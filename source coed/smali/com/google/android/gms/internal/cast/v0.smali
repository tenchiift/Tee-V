###### Class com.google.android.gms.internal.cast.v0 (com.google.android.gms.internal.cast.v0)
.class public final Lcom/google/android/gms/internal/cast/v0;
.super Lcom/google/android/gms/internal/cast/r0;


# instance fields
.field public final synthetic c:Lcom/google/android/gms/internal/cast/w0;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/cast/w0;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/v0;->c:Lcom/google/android/gms/internal/cast/w0;

    invoke-direct {p0}, Ljava/util/AbstractCollection;-><init>()V

    return-void
.end method


# virtual methods
.method public final synthetic get(I)Ljava/lang/Object;
    .registers 4

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/google/android/gms/internal/cast/r1;->b(II)V

    add-int/2addr p1, p1

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/v0;->c:Lcom/google/android/gms/internal/cast/w0;

    iget-object v0, v0, Lcom/google/android/gms/internal/cast/w0;->c:[Ljava/lang/Object;

    aget-object v1, v0, p1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 p1, p1, 0x1

    aget-object p1, v0, p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/util/AbstractMap$SimpleImmutableEntry;

    invoke-direct {v0, v1, p1}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method public final size()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method
