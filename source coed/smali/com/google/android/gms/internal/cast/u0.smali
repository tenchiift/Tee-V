###### Class com.google.android.gms.internal.cast.u0 (com.google.android.gms.internal.cast.u0)
.class public final Lcom/google/android/gms/internal/cast/u0;
.super Lcom/google/android/gms/internal/cast/r0;


# static fields
.field public static final e:Lcom/google/android/gms/internal/cast/u0;


# instance fields
.field public final transient c:[Ljava/lang/Object;

.field public final transient d:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcom/google/android/gms/internal/cast/u0;

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-direct {v0, v1, v2}, Lcom/google/android/gms/internal/cast/u0;-><init>(I[Ljava/lang/Object;)V

    sput-object v0, Lcom/google/android/gms/internal/cast/u0;->e:Lcom/google/android/gms/internal/cast/u0;

    return-void
.end method

.method public constructor <init>(I[Ljava/lang/Object;)V
    .registers 3

    invoke-direct {p0}, Ljava/util/AbstractCollection;-><init>()V

    iput-object p2, p0, Lcom/google/android/gms/internal/cast/u0;->c:[Ljava/lang/Object;

    iput p1, p0, Lcom/google/android/gms/internal/cast/u0;->d:I

    return-void
.end method


# virtual methods
.method public final a([Ljava/lang/Object;)I
    .registers 5

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/u0;->c:[Ljava/lang/Object;

    const/4 v1, 0x0

    iget v2, p0, Lcom/google/android/gms/internal/cast/u0;->d:I

    invoke-static {v0, v1, p1, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return v2
.end method

.method public final get(I)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TE;"
        }
    .end annotation

    iget v0, p0, Lcom/google/android/gms/internal/cast/u0;->d:I

    invoke-static {p1, v0}, Lcom/google/android/gms/internal/cast/r1;->b(II)V

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/u0;->c:[Ljava/lang/Object;

    aget-object p1, v0, p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p1
.end method

.method public final size()I
    .registers 2

    iget v0, p0, Lcom/google/android/gms/internal/cast/u0;->d:I

    return v0
.end method

.method public final u()I
    .registers 2

    iget v0, p0, Lcom/google/android/gms/internal/cast/u0;->d:I

    return v0
.end method

.method public final v()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final x()[Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/u0;->c:[Ljava/lang/Object;

    return-object v0
.end method
