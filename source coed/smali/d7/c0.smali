###### Class d7.c0 (d7.c0)
.class public final Ld7/c0;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/r;


# instance fields
.field public final a:Ld7/b;

.field public b:Z

.field public c:J

.field public d:J

.field public e:Lc5/f1;


# direct methods
.method public constructor <init>(Ld7/b;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ld7/c0;->a:Ld7/b;

    sget-object p1, Lc5/f1;->d:Lc5/f1;

    iput-object p1, p0, Ld7/c0;->e:Lc5/f1;

    return-void
.end method


# virtual methods
.method public final a(J)V
    .registers 3

    iput-wide p1, p0, Ld7/c0;->c:J

    iget-boolean p1, p0, Ld7/c0;->b:Z

    if-eqz p1, :cond_e

    iget-object p1, p0, Ld7/c0;->a:Ld7/b;

    invoke-interface {p1}, Ld7/b;->c()J

    move-result-wide p1

    iput-wide p1, p0, Ld7/c0;->d:J

    :cond_e
    return-void
.end method

.method public final getPlaybackParameters()Lc5/f1;
    .registers 2

    iget-object v0, p0, Ld7/c0;->e:Lc5/f1;

    return-object v0
.end method

.method public final getPositionUs()J
    .registers 8

    iget-wide v0, p0, Ld7/c0;->c:J

    iget-boolean v2, p0, Ld7/c0;->b:Z

    if-eqz v2, :cond_25

    iget-object v2, p0, Ld7/c0;->a:Ld7/b;

    invoke-interface {v2}, Ld7/b;->c()J

    move-result-wide v2

    iget-wide v4, p0, Ld7/c0;->d:J

    sub-long/2addr v2, v4

    iget-object v4, p0, Ld7/c0;->e:Lc5/f1;

    iget v5, v4, Lc5/f1;->a:F

    const/high16 v6, 0x3f800000    # 1.0f

    cmpl-float v5, v5, v6

    if-nez v5, :cond_1f

    invoke-static {v2, v3}, Lc5/f;->b(J)J

    move-result-wide v2

    :goto_1d
    add-long/2addr v2, v0

    return-wide v2

    :cond_1f
    iget v4, v4, Lc5/f1;->c:I

    int-to-long v4, v4

    mul-long v2, v2, v4

    goto :goto_1d

    :cond_25
    return-wide v0
.end method

.method public final setPlaybackParameters(Lc5/f1;)V
    .registers 4

    iget-boolean v0, p0, Ld7/c0;->b:Z

    if-eqz v0, :cond_b

    invoke-virtual {p0}, Ld7/c0;->getPositionUs()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Ld7/c0;->a(J)V

    :cond_b
    iput-object p1, p0, Ld7/c0;->e:Lc5/f1;

    return-void
.end method
