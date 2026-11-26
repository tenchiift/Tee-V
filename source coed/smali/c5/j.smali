###### Class c5.j (c5.j)
.class public final Lc5/j;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lc7/m;

.field public final b:J

.field public final c:J

.field public final d:J

.field public final e:J

.field public final f:I

.field public final g:J

.field public h:I

.field public i:Z


# direct methods
.method public constructor <init>(Lc7/m;IIII)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "bufferForPlaybackMs"

    const/4 v1, 0x0

    const-string v2, "0"

    invoke-static {p4, v0, v1, v2}, Lc5/j;->a(ILjava/lang/String;ILjava/lang/String;)V

    const-string v3, "bufferForPlaybackAfterRebufferMs"

    invoke-static {p5, v3, v1, v2}, Lc5/j;->a(ILjava/lang/String;ILjava/lang/String;)V

    const-string v4, "minBufferMs"

    invoke-static {p2, v4, p4, v0}, Lc5/j;->a(ILjava/lang/String;ILjava/lang/String;)V

    invoke-static {p2, v4, p5, v3}, Lc5/j;->a(ILjava/lang/String;ILjava/lang/String;)V

    const-string v0, "maxBufferMs"

    invoke-static {p3, v0, p2, v4}, Lc5/j;->a(ILjava/lang/String;ILjava/lang/String;)V

    const-string v0, "backBufferDurationMs"

    invoke-static {v1, v0, v1, v2}, Lc5/j;->a(ILjava/lang/String;ILjava/lang/String;)V

    iput-object p1, p0, Lc5/j;->a:Lc7/m;

    int-to-long p1, p2

    invoke-static {p1, p2}, Lc5/f;->b(J)J

    move-result-wide p1

    iput-wide p1, p0, Lc5/j;->b:J

    int-to-long p1, p3

    invoke-static {p1, p2}, Lc5/f;->b(J)J

    move-result-wide p1

    iput-wide p1, p0, Lc5/j;->c:J

    int-to-long p1, p4

    invoke-static {p1, p2}, Lc5/f;->b(J)J

    move-result-wide p1

    iput-wide p1, p0, Lc5/j;->d:J

    int-to-long p1, p5

    invoke-static {p1, p2}, Lc5/f;->b(J)J

    move-result-wide p1

    iput-wide p1, p0, Lc5/j;->e:J

    const/4 p1, -0x1

    iput p1, p0, Lc5/j;->f:I

    const/high16 p1, 0xc80000

    iput p1, p0, Lc5/j;->h:I

    int-to-long p1, v1

    invoke-static {p1, p2}, Lc5/f;->b(J)J

    move-result-wide p1

    iput-wide p1, p0, Lc5/j;->g:J

    return-void
.end method

.method public static a(ILjava/lang/String;ILjava/lang/String;)V
    .registers 4

    if-lt p0, p2, :cond_4

    const/4 p0, 0x1

    goto :goto_5

    :cond_4
    const/4 p0, 0x0

    :goto_5
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " cannot be less than "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Ld7/a;->a(Ljava/lang/String;Z)V

    return-void
.end method


# virtual methods
.method public final b([Lc5/j1;[Lcom/google/android/exoplayer2/trackselection/b;)V
    .registers 9

    const/4 v0, -0x1

    iget v1, p0, Lc5/j;->f:I

    if-ne v1, v0, :cond_45

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_8
    array-length v3, p1

    const/high16 v4, 0xc80000

    if-ge v1, v3, :cond_41

    aget-object v3, p2, v1

    if-eqz v3, :cond_3e

    aget-object v3, p1, v1

    invoke-interface {v3}, Lc5/j1;->getTrackType()I

    move-result v3

    if-eqz v3, :cond_3b

    const/4 v5, 0x1

    if-eq v3, v5, :cond_3d

    const/4 v4, 0x2

    if-eq v3, v4, :cond_38

    const/4 v4, 0x3

    const/high16 v5, 0x20000

    if-eq v3, v4, :cond_35

    const/4 v4, 0x5

    if-eq v3, v4, :cond_35

    const/4 v4, 0x6

    if-eq v3, v4, :cond_35

    const/4 v4, 0x7

    if-ne v3, v4, :cond_2f

    const/4 v4, 0x0

    goto :goto_3d

    :cond_2f
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    :cond_35
    const/high16 v4, 0x20000

    goto :goto_3d

    :cond_38
    const/high16 v4, 0x7d00000

    goto :goto_3d

    :cond_3b
    const/high16 v4, 0x89a0000

    :cond_3d
    :goto_3d
    add-int/2addr v2, v4

    :cond_3e
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_41
    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    :cond_45
    iput v1, p0, Lc5/j;->h:I

    iget-object p1, p0, Lc5/j;->a:Lc7/m;

    invoke-virtual {p1, v1}, Lc7/m;->b(I)V

    return-void
.end method

.method public final c(Z)V
    .registers 4

    iget v0, p0, Lc5/j;->f:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_7

    const/high16 v0, 0xc80000

    :cond_7
    iput v0, p0, Lc5/j;->h:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lc5/j;->i:Z

    if-eqz p1, :cond_1f

    iget-object p1, p0, Lc5/j;->a:Lc7/m;

    monitor-enter p1

    :try_start_11
    iget-boolean v1, p1, Lc7/m;->a:Z

    if-eqz v1, :cond_1b

    invoke-virtual {p1, v0}, Lc7/m;->b(I)V
    :try_end_18
    .catchall {:try_start_11 .. :try_end_18} :catchall_19

    goto :goto_1b

    :catchall_19
    move-exception v0

    goto :goto_1d

    :cond_1b
    :goto_1b
    monitor-exit p1

    return-void

    :goto_1d
    :try_start_1d
    monitor-exit p1
    :try_end_1e
    .catchall {:try_start_1d .. :try_end_1e} :catchall_19

    throw v0

    :cond_1f
    return-void
.end method
