###### Class c5.h (c5.h)
.class public final Lc5/h;
.super Ljava/lang/Object;

# interfaces
.implements Lc5/g;


# instance fields
.field public final a:J

.field public final b:J

.field public final c:Z


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lc5/h;->b:J

    iput-wide v0, p0, Lc5/h;->a:J

    const/4 v0, 0x0

    iput-boolean v0, p0, Lc5/h;->c:Z

    return-void
.end method

.method public constructor <init>(I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lc5/h;->b:J

    iput-wide v0, p0, Lc5/h;->a:J

    const/4 p1, 0x1

    iput-boolean p1, p0, Lc5/h;->c:Z

    return-void
.end method


# virtual methods
.method public final a(Lc5/g1;Lc5/f1;)V
    .registers 3

    invoke-interface {p1, p2}, Lc5/g1;->setPlaybackParameters(Lc5/f1;)V

    return-void
.end method

.method public final b(Lc5/g1;)V
    .registers 2

    invoke-interface {p1}, Lc5/g1;->i()V

    return-void
.end method

.method public final c(Lc5/g1;)V
    .registers 2

    invoke-interface {p1}, Lc5/g1;->j()V

    return-void
.end method

.method public final d(Lc5/g1;)V
    .registers 9

    iget-boolean v0, p0, Lc5/h;->c:Z

    if-nez v0, :cond_8

    invoke-interface {p1}, Lc5/g1;->N()V

    goto :goto_35

    :cond_8
    invoke-virtual {p0}, Lc5/h;->k()Z

    move-result v0

    if-eqz v0, :cond_35

    invoke-interface {p1}, Lc5/g1;->f()Z

    move-result v0

    if-eqz v0, :cond_35

    iget-wide v0, p0, Lc5/h;->b:J

    invoke-interface {p1}, Lc5/g1;->getCurrentPosition()J

    move-result-wide v2

    add-long/2addr v2, v0

    invoke-interface {p1}, Lc5/g1;->getDuration()J

    move-result-wide v0

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v6, v0, v4

    if-eqz v6, :cond_2c

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    :cond_2c
    const-wide/16 v0, 0x0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-interface {p1, v0, v1}, Lc5/g1;->s(J)V

    :cond_35
    :goto_35
    return-void
.end method

.method public final e(Lc5/g1;I)V
    .registers 5

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    invoke-interface {p1, p2, v0, v1}, Lc5/g1;->z(IJ)V

    return-void
.end method

.method public final f(Lc5/g1;Z)V
    .registers 3

    invoke-interface {p1, p2}, Lc5/g1;->m(Z)V

    return-void
.end method

.method public final g(Lc5/g1;)V
    .registers 2

    invoke-interface {p1}, Lc5/g1;->x()V

    return-void
.end method

.method public final h()Z
    .registers 6

    iget-boolean v0, p0, Lc5/h;->c:Z

    if-eqz v0, :cond_f

    iget-wide v0, p0, Lc5/h;->a:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_d

    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    return v0

    :cond_f
    :goto_f
    const/4 v0, 0x1

    return v0
.end method

.method public final i(Lc5/g1;)V
    .registers 9

    iget-boolean v0, p0, Lc5/h;->c:Z

    if-nez v0, :cond_8

    invoke-interface {p1}, Lc5/g1;->O()V

    goto :goto_36

    :cond_8
    invoke-virtual {p0}, Lc5/h;->h()Z

    move-result v0

    if-eqz v0, :cond_36

    invoke-interface {p1}, Lc5/g1;->f()Z

    move-result v0

    if-eqz v0, :cond_36

    iget-wide v0, p0, Lc5/h;->a:J

    neg-long v0, v0

    invoke-interface {p1}, Lc5/g1;->getCurrentPosition()J

    move-result-wide v2

    add-long/2addr v2, v0

    invoke-interface {p1}, Lc5/g1;->getDuration()J

    move-result-wide v0

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v6, v0, v4

    if-eqz v6, :cond_2d

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    :cond_2d
    const-wide/16 v0, 0x0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-interface {p1, v0, v1}, Lc5/g1;->s(J)V

    :cond_36
    :goto_36
    return-void
.end method

.method public final j(Lc5/g1;I)V
    .registers 3

    invoke-interface {p1, p2}, Lc5/g1;->u(I)V

    return-void
.end method

.method public final k()Z
    .registers 6

    iget-boolean v0, p0, Lc5/h;->c:Z

    if-eqz v0, :cond_f

    iget-wide v0, p0, Lc5/h;->b:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_d

    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    return v0

    :cond_f
    :goto_f
    const/4 v0, 0x1

    return v0
.end method
