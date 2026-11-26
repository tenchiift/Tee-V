###### Class b7.b (b7.b)
.class public abstract Lb7/b;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/exoplayer2/trackselection/b;


# instance fields
.field public final a:Lcom/google/android/exoplayer2/source/TrackGroup;

.field public final b:I

.field public final c:[I

.field public final d:[Lcom/google/android/exoplayer2/Format;

.field public final e:[J

.field public f:I


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/source/TrackGroup;[I)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    array-length v0, p2

    const/4 v1, 0x0

    if-lez v0, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    invoke-static {v0}, Ld7/a;->d(Z)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Lb7/b;->a:Lcom/google/android/exoplayer2/source/TrackGroup;

    array-length v0, p2

    iput v0, p0, Lb7/b;->b:I

    new-array v0, v0, [Lcom/google/android/exoplayer2/Format;

    iput-object v0, p0, Lb7/b;->d:[Lcom/google/android/exoplayer2/Format;

    const/4 v0, 0x0

    :goto_1a
    array-length v2, p2

    if-ge v0, v2, :cond_2a

    iget-object v2, p0, Lb7/b;->d:[Lcom/google/android/exoplayer2/Format;

    aget v3, p2, v0

    iget-object v4, p1, Lcom/google/android/exoplayer2/source/TrackGroup;->b:[Lcom/google/android/exoplayer2/Format;

    aget-object v3, v4, v3

    aput-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1a

    :cond_2a
    iget-object p2, p0, Lb7/b;->d:[Lcom/google/android/exoplayer2/Format;

    new-instance v0, Lb7/a;

    const/4 v2, 0x0

    invoke-direct {v0, v2}, Lb7/a;-><init>(I)V

    invoke-static {p2, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    iget p2, p0, Lb7/b;->b:I

    new-array p2, p2, [I

    iput-object p2, p0, Lb7/b;->c:[I

    :goto_3b
    iget p2, p0, Lb7/b;->b:I

    if-ge v1, p2, :cond_4e

    iget-object p2, p0, Lb7/b;->c:[I

    iget-object v0, p0, Lb7/b;->d:[Lcom/google/android/exoplayer2/Format;

    aget-object v0, v0, v1

    invoke-virtual {p1, v0}, Lcom/google/android/exoplayer2/source/TrackGroup;->a(Lcom/google/android/exoplayer2/Format;)I

    move-result v0

    aput v0, p2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_3b

    :cond_4e
    new-array p1, p2, [J

    iput-object p1, p0, Lb7/b;->e:[J

    return-void
.end method


# virtual methods
.method public final b(I)Lcom/google/android/exoplayer2/Format;
    .registers 3

    iget-object v0, p0, Lb7/b;->d:[Lcom/google/android/exoplayer2/Format;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public final c(IJ)Z
    .registers 13

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p0, p1, v0, v1}, Lb7/b;->d(IJ)Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_a
    iget v5, p0, Lb7/b;->b:I

    const/4 v6, 0x1

    if-ge v4, v5, :cond_1f

    if-nez v2, :cond_1f

    if-eq v4, p1, :cond_1b

    invoke-virtual {p0, v4, v0, v1}, Lb7/b;->d(IJ)Z

    move-result v2

    if-nez v2, :cond_1b

    const/4 v2, 0x1

    goto :goto_1c

    :cond_1b
    const/4 v2, 0x0

    :goto_1c
    add-int/lit8 v4, v4, 0x1

    goto :goto_a

    :cond_1f
    if-nez v2, :cond_22

    return v3

    :cond_22
    iget-object v2, p0, Lb7/b;->e:[J

    aget-wide v3, v2, p1

    sget v5, Ld7/j0;->a:I

    add-long v7, v0, p2

    xor-long/2addr v0, v7

    xor-long/2addr p2, v7

    and-long/2addr p2, v0

    const-wide/16 v0, 0x0

    cmp-long v5, p2, v0

    if-gez v5, :cond_38

    const-wide v7, 0x7fffffffffffffffL

    :cond_38
    invoke-static {v3, v4, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    aput-wide p2, v2, p1

    return v6
.end method

.method public final d(IJ)Z
    .registers 7

    iget-object v0, p0, Lb7/b;->e:[J

    aget-wide v1, v0, p1

    cmp-long p1, v1, p2

    if-lez p1, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method

.method public disable()V
    .registers 1

    return-void
.end method

.method public final e(I)I
    .registers 3

    iget-object v0, p0, Lb7/b;->c:[I

    aget p1, v0, p1

    return p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_25

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_25

    :cond_12
    check-cast p1, Lb7/b;

    iget-object v2, p0, Lb7/b;->a:Lcom/google/android/exoplayer2/source/TrackGroup;

    iget-object v3, p1, Lb7/b;->a:Lcom/google/android/exoplayer2/source/TrackGroup;

    if-ne v2, v3, :cond_25

    iget-object v2, p0, Lb7/b;->c:[I

    iget-object p1, p1, Lb7/b;->c:[I

    invoke-static {v2, p1}, Ljava/util/Arrays;->equals([I[I)Z

    move-result p1

    if-eqz p1, :cond_25

    return v0

    :cond_25
    :goto_25
    return v1
.end method

.method public f(F)V
    .registers 2

    return-void
.end method

.method public final h(I)I
    .registers 4

    const/4 v0, 0x0

    :goto_1
    iget v1, p0, Lb7/b;->b:I

    if-ge v0, v1, :cond_f

    iget-object v1, p0, Lb7/b;->c:[I

    aget v1, v1, v0

    if-ne v1, p1, :cond_c

    return v0

    :cond_c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_f
    const/4 p1, -0x1

    return p1
.end method

.method public final hashCode()I
    .registers 3

    iget v0, p0, Lb7/b;->f:I

    if-nez v0, :cond_15

    iget-object v0, p0, Lb7/b;->a:Lcom/google/android/exoplayer2/source/TrackGroup;

    invoke-static {v0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lb7/b;->c:[I

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([I)I

    move-result v1

    add-int/2addr v1, v0

    iput v1, p0, Lb7/b;->f:I

    :cond_15
    iget v0, p0, Lb7/b;->f:I

    return v0
.end method

.method public final i()Lcom/google/android/exoplayer2/source/TrackGroup;
    .registers 2

    iget-object v0, p0, Lb7/b;->a:Lcom/google/android/exoplayer2/source/TrackGroup;

    return-object v0
.end method

.method public k()V
    .registers 1

    return-void
.end method

.method public l(JLjava/util/List;)I
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "+",
            "Li6/m;",
            ">;)I"
        }
    .end annotation

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p1

    return p1
.end method

.method public final length()I
    .registers 2

    iget-object v0, p0, Lb7/b;->c:[I

    array-length v0, v0

    return v0
.end method

.method public final m(Lcom/google/android/exoplayer2/Format;)I
    .registers 4

    const/4 v0, 0x0

    :goto_1
    iget v1, p0, Lb7/b;->b:I

    if-ge v0, v1, :cond_f

    iget-object v1, p0, Lb7/b;->d:[Lcom/google/android/exoplayer2/Format;

    aget-object v1, v1, v0

    if-ne v1, p1, :cond_c

    return v0

    :cond_c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_f
    const/4 p1, -0x1

    return p1
.end method

.method public final n()I
    .registers 3

    iget-object v0, p0, Lb7/b;->c:[I

    invoke-interface {p0}, Lcom/google/android/exoplayer2/trackselection/b;->a()I

    move-result v1

    aget v0, v0, v1

    return v0
.end method

.method public final o()Lcom/google/android/exoplayer2/Format;
    .registers 3

    iget-object v0, p0, Lb7/b;->d:[Lcom/google/android/exoplayer2/Format;

    invoke-interface {p0}, Lcom/google/android/exoplayer2/trackselection/b;->a()I

    move-result v1

    aget-object v0, v0, v1

    return-object v0
.end method
