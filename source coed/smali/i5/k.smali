###### Class i5.k (i5.k)
.class public final Li5/k;
.super Ljava/lang/Object;

# interfaces
.implements Lb7/f;


# instance fields
.field public final a:Lcom/google/android/exoplayer2/source/TrackGroup;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/source/TrackGroup;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li5/k;->a:Lcom/google/android/exoplayer2/source/TrackGroup;

    return-void
.end method


# virtual methods
.method public final b(I)Lcom/google/android/exoplayer2/Format;
    .registers 3

    const/4 v0, 0x0

    if-nez p1, :cond_5

    const/4 p1, 0x1

    goto :goto_6

    :cond_5
    const/4 p1, 0x0

    :goto_6
    invoke-static {p1}, Ld7/a;->b(Z)V

    iget-object p1, p0, Li5/k;->a:Lcom/google/android/exoplayer2/source/TrackGroup;

    iget-object p1, p1, Lcom/google/android/exoplayer2/source/TrackGroup;->b:[Lcom/google/android/exoplayer2/Format;

    aget-object p1, p1, v0

    return-object p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_19

    const-class v2, Li5/k;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_10

    goto :goto_19

    :cond_10
    check-cast p1, Li5/k;

    iget-object v2, p0, Li5/k;->a:Lcom/google/android/exoplayer2/source/TrackGroup;

    iget-object p1, p1, Li5/k;->a:Lcom/google/android/exoplayer2/source/TrackGroup;

    if-ne v2, p1, :cond_19

    return v0

    :cond_19
    :goto_19
    return v1
.end method

.method public final hashCode()I
    .registers 2

    iget-object v0, p0, Li5/k;->a:Lcom/google/android/exoplayer2/source/TrackGroup;

    invoke-static {v0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public final i()Lcom/google/android/exoplayer2/source/TrackGroup;
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public final length()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final m(Lcom/google/android/exoplayer2/Format;)I
    .registers 4

    iget-object v0, p0, Li5/k;->a:Lcom/google/android/exoplayer2/source/TrackGroup;

    iget-object v0, v0, Lcom/google/android/exoplayer2/source/TrackGroup;->b:[Lcom/google/android/exoplayer2/Format;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    if-ne p1, v0, :cond_a

    return v1

    :cond_a
    const/4 p1, -0x1

    return p1
.end method
