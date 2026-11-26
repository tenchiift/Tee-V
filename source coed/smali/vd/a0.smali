###### Class vd.a0 (vd.a0)
.class public final Lvd/a0;
.super Ljava/lang/Object;

# interfaces
.implements Lvd/i0;


# instance fields
.field public final a:Lvd/g;

.field public final b:Lvd/e;

.field public c:Lvd/d0;

.field public d:I

.field public e:Z

.field public f:J


# direct methods
.method public constructor <init>(Lvd/g;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvd/a0;->a:Lvd/g;

    invoke-interface {p1}, Lvd/g;->getBuffer()Lvd/e;

    move-result-object p1

    iput-object p1, p0, Lvd/a0;->b:Lvd/e;

    iget-object p1, p1, Lvd/e;->a:Lvd/d0;

    iput-object p1, p0, Lvd/a0;->c:Lvd/d0;

    if-eqz p1, :cond_14

    iget p1, p1, Lvd/d0;->b:I

    goto :goto_15

    :cond_14
    const/4 p1, -0x1

    :goto_15
    iput p1, p0, Lvd/a0;->d:I

    return-void
.end method


# virtual methods
.method public final close()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lvd/a0;->e:Z

    return-void
.end method

.method public final read(Lvd/e;J)J
    .registers 12

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-ltz v2, :cond_63

    iget-boolean v3, p0, Lvd/a0;->e:Z

    if-nez v3, :cond_5b

    iget-object v3, p0, Lvd/a0;->c:Lvd/d0;

    iget-object v4, p0, Lvd/a0;->b:Lvd/e;

    if-eqz v3, :cond_23

    iget-object v5, v4, Lvd/e;->a:Lvd/d0;

    if-ne v3, v5, :cond_1b

    iget v3, p0, Lvd/a0;->d:I

    iget v5, v5, Lvd/d0;->b:I

    if-ne v3, v5, :cond_1b

    goto :goto_23

    :cond_1b
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Peek source is invalid because upstream source was used"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_23
    :goto_23
    if-nez v2, :cond_26

    return-wide v0

    :cond_26
    iget-wide v0, p0, Lvd/a0;->f:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iget-object v2, p0, Lvd/a0;->a:Lvd/g;

    invoke-interface {v2, v0, v1}, Lvd/g;->request(J)Z

    move-result v0

    if-nez v0, :cond_36

    const-wide/16 p1, -0x1

    return-wide p1

    :cond_36
    iget-object v0, p0, Lvd/a0;->c:Lvd/d0;

    if-nez v0, :cond_44

    iget-object v0, v4, Lvd/e;->a:Lvd/d0;

    if-eqz v0, :cond_44

    iput-object v0, p0, Lvd/a0;->c:Lvd/d0;

    iget v0, v0, Lvd/d0;->b:I

    iput v0, p0, Lvd/a0;->d:I

    :cond_44
    iget-wide v0, v4, Lvd/e;->b:J

    iget-wide v2, p0, Lvd/a0;->f:J

    sub-long/2addr v0, v2

    invoke-static {p2, p3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    iget-object v2, p0, Lvd/a0;->b:Lvd/e;

    iget-wide v3, p0, Lvd/a0;->f:J

    move-object v5, p1

    invoke-virtual/range {v2 .. v7}, Lvd/e;->h(JLvd/e;J)V

    iget-wide p1, p0, Lvd/a0;->f:J

    add-long/2addr p1, v6

    iput-wide p1, p0, Lvd/a0;->f:J

    return-wide v6

    :cond_5b
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_63
    const-string p1, "byteCount < 0: "

    invoke-static {p2, p3, p1}, Landroidx/appcompat/view/menu/r;->g(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final timeout()Lvd/j0;
    .registers 2

    iget-object v0, p0, Lvd/a0;->a:Lvd/g;

    invoke-interface {v0}, Lvd/i0;->timeout()Lvd/j0;

    move-result-object v0

    return-object v0
.end method
