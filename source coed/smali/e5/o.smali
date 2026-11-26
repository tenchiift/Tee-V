###### Class e5.o (e5.o)
.class public final Le5/o;
.super Ljava/lang/Object;


# instance fields
.field public A:J

.field public B:J

.field public C:J

.field public D:Z

.field public E:J

.field public F:J

.field public final a:Le5/t$f;

.field public final b:[J

.field public c:Landroid/media/AudioTrack;

.field public d:I

.field public e:I

.field public f:Le5/n;

.field public g:I

.field public h:Z

.field public i:J

.field public j:F

.field public k:Z

.field public l:J

.field public m:J

.field public n:Ljava/lang/reflect/Method;

.field public o:J

.field public p:Z

.field public q:Z

.field public r:J

.field public s:J

.field public t:J

.field public u:J

.field public v:I

.field public w:I

.field public x:J

.field public y:J

.field public z:J


# direct methods
.method public constructor <init>(Le5/t$f;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le5/o;->a:Le5/t$f;

    sget p1, Ld7/j0;->a:I

    const/16 v0, 0x12

    if-lt p1, v0, :cond_16

    :try_start_b
    const-class p1, Landroid/media/AudioTrack;

    const-string v0, "getLatency"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Le5/o;->n:Ljava/lang/reflect/Method;
    :try_end_16
    .catch Ljava/lang/NoSuchMethodException; {:try_start_b .. :try_end_16} :catch_16

    :catch_16
    :cond_16
    const/16 p1, 0xa

    new-array p1, p1, [J

    iput-object p1, p0, Le5/o;->b:[J

    return-void
.end method


# virtual methods
.method public final a()J
    .registers 12

    iget-object v0, p0, Le5/o;->c:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-wide v1, p0, Le5/o;->x:J

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v5, v1, v3

    if-eqz v5, :cond_2e

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    mul-long v0, v0, v2

    iget-wide v2, p0, Le5/o;->x:J

    sub-long/2addr v0, v2

    iget v2, p0, Le5/o;->g:I

    int-to-long v2, v2

    mul-long v0, v0, v2

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    iget-wide v2, p0, Le5/o;->A:J

    iget-wide v4, p0, Le5/o;->z:J

    add-long/2addr v4, v0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    return-wide v0

    :cond_2e
    invoke-virtual {v0}, Landroid/media/AudioTrack;->getPlayState()I

    move-result v1

    const/4 v2, 0x1

    const-wide/16 v5, 0x0

    if-ne v1, v2, :cond_38

    return-wide v5

    :cond_38
    invoke-virtual {v0}, Landroid/media/AudioTrack;->getPlaybackHeadPosition()I

    move-result v0

    int-to-long v7, v0

    const-wide v9, 0xffffffffL

    and-long/2addr v7, v9

    iget-boolean v0, p0, Le5/o;->h:Z

    if-eqz v0, :cond_55

    const/4 v0, 0x2

    if-ne v1, v0, :cond_52

    cmp-long v0, v7, v5

    if-nez v0, :cond_52

    iget-wide v9, p0, Le5/o;->s:J

    iput-wide v9, p0, Le5/o;->u:J

    :cond_52
    iget-wide v9, p0, Le5/o;->u:J

    add-long/2addr v7, v9

    :cond_55
    sget v0, Ld7/j0;->a:I

    const/16 v2, 0x1d

    if-gt v0, v2, :cond_79

    cmp-long v0, v7, v5

    if-nez v0, :cond_77

    iget-wide v9, p0, Le5/o;->s:J

    cmp-long v0, v9, v5

    if-lez v0, :cond_77

    const/4 v0, 0x3

    if-ne v1, v0, :cond_77

    iget-wide v0, p0, Le5/o;->y:J

    cmp-long v2, v0, v3

    if-nez v2, :cond_74

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Le5/o;->y:J

    :cond_74
    iget-wide v0, p0, Le5/o;->s:J

    return-wide v0

    :cond_77
    iput-wide v3, p0, Le5/o;->y:J

    :cond_79
    iget-wide v0, p0, Le5/o;->s:J

    cmp-long v2, v0, v7

    if-lez v2, :cond_86

    iget-wide v0, p0, Le5/o;->t:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Le5/o;->t:J

    :cond_86
    iput-wide v7, p0, Le5/o;->s:J

    iget-wide v0, p0, Le5/o;->t:J

    const/16 v2, 0x20

    shl-long/2addr v0, v2

    add-long/2addr v7, v0

    return-wide v7
.end method

.method public final b(J)Z
    .registers 6

    invoke-virtual {p0}, Le5/o;->a()J

    move-result-wide v0

    cmp-long v2, p1, v0

    if-gtz v2, :cond_25

    iget-boolean p1, p0, Le5/o;->h:Z

    if-eqz p1, :cond_23

    iget-object p1, p0, Le5/o;->c:Landroid/media/AudioTrack;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Landroid/media/AudioTrack;->getPlayState()I

    move-result p1

    const/4 p2, 0x2

    if-ne p1, p2, :cond_23

    invoke-virtual {p0}, Le5/o;->a()J

    move-result-wide p1

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-nez v2, :cond_23

    goto :goto_25

    :cond_23
    const/4 p1, 0x0

    return p1

    :cond_25
    :goto_25
    const/4 p1, 0x1

    return p1
.end method

.method public final c(Landroid/media/AudioTrack;ZIII)V
    .registers 8

    iput-object p1, p0, Le5/o;->c:Landroid/media/AudioTrack;

    iput p4, p0, Le5/o;->d:I

    iput p5, p0, Le5/o;->e:I

    new-instance v0, Le5/n;

    invoke-direct {v0, p1}, Le5/n;-><init>(Landroid/media/AudioTrack;)V

    iput-object v0, p0, Le5/o;->f:Le5/n;

    invoke-virtual {p1}, Landroid/media/AudioTrack;->getSampleRate()I

    move-result p1

    iput p1, p0, Le5/o;->g:I

    const/4 p1, 0x0

    if-eqz p2, :cond_24

    sget p2, Ld7/j0;->a:I

    const/16 v0, 0x17

    if-ge p2, v0, :cond_24

    const/4 p2, 0x5

    if-eq p3, p2, :cond_22

    const/4 p2, 0x6

    if-ne p3, p2, :cond_24

    :cond_22
    const/4 p2, 0x1

    goto :goto_25

    :cond_24
    const/4 p2, 0x0

    :goto_25
    iput-boolean p2, p0, Le5/o;->h:Z

    invoke-static {p3}, Ld7/j0;->D(I)Z

    move-result p2

    iput-boolean p2, p0, Le5/o;->q:Z

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz p2, :cond_40

    div-int/2addr p5, p4

    int-to-long p2, p5

    const-wide/32 p4, 0xf4240

    mul-long p2, p2, p4

    iget p4, p0, Le5/o;->g:I

    int-to-long p4, p4

    div-long/2addr p2, p4

    goto :goto_41

    :cond_40
    move-wide p2, v0

    :goto_41
    iput-wide p2, p0, Le5/o;->i:J

    const-wide/16 p2, 0x0

    iput-wide p2, p0, Le5/o;->s:J

    iput-wide p2, p0, Le5/o;->t:J

    iput-wide p2, p0, Le5/o;->u:J

    iput-boolean p1, p0, Le5/o;->p:Z

    iput-wide v0, p0, Le5/o;->x:J

    iput-wide v0, p0, Le5/o;->y:J

    iput-wide p2, p0, Le5/o;->r:J

    iput-wide p2, p0, Le5/o;->o:J

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Le5/o;->j:F

    return-void
.end method
