###### Class ue.a (ue.a)
.class public abstract Lue/a;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lqe/b0;

.field public b:J

.field public c:J

.field public d:J

.field public e:J


# direct methods
.method public constructor <init>(Lqe/b0;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lue/a;->b:J

    iput-wide v0, p0, Lue/a;->c:J

    iput-wide v0, p0, Lue/a;->d:J

    iput-wide v0, p0, Lue/a;->e:J

    iput-object p1, p0, Lue/a;->a:Lqe/b0;

    return-void
.end method


# virtual methods
.method public a(JJ)V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lqe/b0;
        }
    .end annotation

    iget-wide v0, p0, Lue/a;->b:J

    const-wide/16 v2, 0x3

    add-long/2addr v2, p1

    const-wide/16 v4, -0x4

    and-long/2addr v2, v4

    add-long/2addr v0, v2

    iput-wide v0, p0, Lue/a;->b:J

    iget-wide v0, p0, Lue/a;->c:J

    add-long/2addr v0, p3

    iput-wide v0, p0, Lue/a;->c:J

    iget-wide v0, p0, Lue/a;->d:J

    invoke-static {p1, p2}, La8/d;->n(J)I

    move-result p1

    invoke-static {p3, p4}, La8/d;->n(J)I

    move-result p2

    add-int/2addr p2, p1

    int-to-long p1, p2

    add-long/2addr v0, p1

    iput-wide v0, p0, Lue/a;->d:J

    iget-wide p1, p0, Lue/a;->e:J

    const-wide/16 p3, 0x1

    add-long/2addr p1, p3

    iput-wide p1, p0, Lue/a;->e:J

    iget-wide p3, p0, Lue/a;->b:J

    const-wide/16 v0, 0x0

    cmp-long v2, p3, v0

    if-ltz v2, :cond_66

    iget-wide p3, p0, Lue/a;->c:J

    cmp-long v2, p3, v0

    if-ltz v2, :cond_66

    invoke-static {p1, p2}, La8/d;->n(J)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    int-to-long p1, p1

    iget-wide p3, p0, Lue/a;->d:J

    add-long/2addr p1, p3

    const-wide/16 p3, 0x7

    add-long/2addr p1, p3

    and-long/2addr p1, v4

    const-wide v2, 0x400000000L

    cmp-long v6, p1, v2

    if-gtz v6, :cond_66

    iget-wide p1, p0, Lue/a;->b:J

    const-wide/16 v2, 0xc

    add-long/2addr p1, v2

    iget-wide v6, p0, Lue/a;->e:J

    invoke-static {v6, v7}, La8/d;->n(J)I

    move-result v6

    add-int/lit8 v6, v6, 0x1

    int-to-long v6, v6

    iget-wide v8, p0, Lue/a;->d:J

    add-long/2addr v6, v8

    add-long/2addr v6, p3

    and-long p3, v6, v4

    add-long/2addr p3, p1

    add-long/2addr p3, v2

    cmp-long p1, p3, v0

    if-ltz p1, :cond_66

    return-void

    :cond_66
    iget-object p1, p0, Lue/a;->a:Lqe/b0;

    throw p1
.end method
