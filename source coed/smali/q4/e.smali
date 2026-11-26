###### Class q4.e (q4.e)
.class public final Lq4/e;
.super Ljava/lang/Object;

# interfaces
.implements Li4/f;


# instance fields
.field public final a:Le4/o;

.field public final b:J

.field public final c:Li4/e;

.field public final d:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Li4/c;",
            ">;"
        }
    .end annotation
.end field

.field public final e:Z

.field public final f:I

.field public final g:I

.field public h:[Lcom/google/android/exoplayer/MediaFormat;

.field public i:La5/h;

.field public volatile j:Z

.field public k:Z

.field public l:Z


# direct methods
.method public constructor <init>(Le4/o;JLi4/e;ZII)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq4/e;->a:Le4/o;

    iput-wide p2, p0, Lq4/e;->b:J

    iput-object p4, p0, Lq4/e;->c:Li4/e;

    iput-boolean p5, p0, Lq4/e;->e:Z

    iput p6, p0, Lq4/e;->f:I

    iput p7, p0, Lq4/e;->g:I

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lq4/e;->d:Landroid/util/SparseArray;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 4

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lq4/e;->d:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v0, v2, :cond_15

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Li4/c;

    invoke-virtual {v1}, Li4/c;->b()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_15
    return-void
.end method

.method public final b()J
    .registers 6

    const-wide/high16 v0, -0x8000000000000000L

    const/4 v2, 0x0

    :goto_3
    iget-object v3, p0, Lq4/e;->d:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_1c

    iget-object v3, p0, Lq4/e;->d:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Li4/c;

    iget-wide v3, v3, Li4/c;->f:J

    invoke-static {v0, v1, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_1c
    return-wide v0
.end method

.method public final c(I)Z
    .registers 3

    invoke-virtual {p0}, Lq4/e;->g()Z

    move-result v0

    invoke-static {v0}, La1/h;->f(Z)V

    iget-object v0, p0, Lq4/e;->d:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Li4/c;

    invoke-virtual {p1}, Li4/c;->a()Z

    move-result p1

    return p1
.end method

.method public final d(Li4/l;)V
    .registers 2

    return-void
.end method

.method public final e()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lq4/e;->j:Z

    return-void
.end method

.method public final f(Lh4/a;)V
    .registers 2

    return-void
.end method

.method public final g()Z
    .registers 6

    iget-boolean v0, p0, Lq4/e;->k:Z

    if-nez v0, :cond_62

    iget-boolean v0, p0, Lq4/e;->j:Z

    if-eqz v0, :cond_62

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_a
    iget-object v2, p0, Lq4/e;->d:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_22

    iget-object v2, p0, Lq4/e;->d:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Li4/c;

    iget-object v2, v2, Li4/c;->g:Lcom/google/android/exoplayer/MediaFormat;

    if-eqz v2, :cond_21

    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_21
    return v0

    :cond_22
    const/4 v1, 0x1

    iput-boolean v1, p0, Lq4/e;->k:Z

    iget-object v1, p0, Lq4/e;->d:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    new-array v1, v1, [Lcom/google/android/exoplayer/MediaFormat;

    iput-object v1, p0, Lq4/e;->h:[Lcom/google/android/exoplayer/MediaFormat;

    :goto_2f
    iget-object v1, p0, Lq4/e;->h:[Lcom/google/android/exoplayer/MediaFormat;

    array-length v1, v1

    if-ge v0, v1, :cond_62

    iget-object v1, p0, Lq4/e;->d:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Li4/c;

    iget-object v1, v1, Li4/c;->g:Lcom/google/android/exoplayer/MediaFormat;

    iget-object v2, v1, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    invoke-static {v2}, Lb5/i;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "video"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5b

    iget v2, p0, Lq4/e;->f:I

    const/4 v3, -0x1

    if-ne v2, v3, :cond_55

    iget v4, p0, Lq4/e;->g:I

    if-eq v4, v3, :cond_5b

    :cond_55
    iget v3, p0, Lq4/e;->g:I

    invoke-virtual {v1, v2, v3}, Lcom/google/android/exoplayer/MediaFormat;->e(II)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v1

    :cond_5b
    iget-object v2, p0, Lq4/e;->h:[Lcom/google/android/exoplayer/MediaFormat;

    aput-object v1, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2f

    :cond_62
    iget-boolean v0, p0, Lq4/e;->k:Z

    return v0
.end method

.method public final k(I)Li4/m;
    .registers 5

    iget-object v0, p0, Lq4/e;->d:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Li4/c;

    if-eqz v1, :cond_b

    return-object v1

    :cond_b
    new-instance v1, Li4/c;

    iget-object v2, p0, Lq4/e;->i:La5/h;

    invoke-direct {v1, v2}, Li4/c;-><init>(La5/h;)V

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-object v1
.end method
