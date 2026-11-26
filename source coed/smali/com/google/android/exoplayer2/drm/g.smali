###### Class com.google.android.exoplayer2.drm.g (com.google.android.exoplayer2.drm.g)
.class public final Lcom/google/android/exoplayer2/drm/g;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/exoplayer2/drm/c;


# instance fields
.field public final a:Lcom/google/android/exoplayer2/drm/c$a;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/drm/c$a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/drm/g;->a:Lcom/google/android/exoplayer2/drm/c$a;

    return-void
.end method


# virtual methods
.method public final a(Lcom/google/android/exoplayer2/drm/d$a;)V
    .registers 2

    return-void
.end method

.method public final b(Lcom/google/android/exoplayer2/drm/d$a;)V
    .registers 2

    return-void
.end method

.method public final c()Ljava/util/UUID;
    .registers 2

    sget-object v0, Lc5/f;->a:Ljava/util/UUID;

    return-object v0
.end method

.method public final d()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final e()Lh5/i;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getError()Lcom/google/android/exoplayer2/drm/c$a;
    .registers 2

    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/g;->a:Lcom/google/android/exoplayer2/drm/c$a;

    return-object v0
.end method

.method public final getState()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method
