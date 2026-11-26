###### Class com.google.android.exoplayer2.drm.k (com.google.android.exoplayer2.drm.k)
.class public final Lcom/google/android/exoplayer2/drm/k;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/exoplayer2/drm/l;


# instance fields
.field public final a:[B


# direct methods
.method public constructor <init>([B)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/drm/k;->a:[B

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/UUID;Lcom/google/android/exoplayer2/drm/h$b;)[B
    .registers 3

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public final b(Ljava/util/UUID;Lcom/google/android/exoplayer2/drm/h$a;)[B
    .registers 3

    iget-object p1, p0, Lcom/google/android/exoplayer2/drm/k;->a:[B

    return-object p1
.end method
