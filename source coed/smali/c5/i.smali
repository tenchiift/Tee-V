###### Class c5.i (c5.i)
.class public final Lc5/i;
.super Ljava/lang/Object;

# interfaces
.implements Lc5/s0;


# instance fields
.field public final a:J

.field public final b:J

.field public c:J

.field public d:J

.field public e:J

.field public f:J

.field public g:J

.field public h:J

.field public i:F

.field public j:F

.field public k:F

.field public l:J

.field public m:J

.field public n:J


# direct methods
.method public constructor <init>(JJ)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lc5/i;->a:J

    iput-wide p3, p0, Lc5/i;->b:J

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide p1, p0, Lc5/i;->c:J

    iput-wide p1, p0, Lc5/i;->d:J

    iput-wide p1, p0, Lc5/i;->f:J

    iput-wide p1, p0, Lc5/i;->g:J

    const p3, 0x3f7851ec    # 0.97f

    iput p3, p0, Lc5/i;->j:F

    const p3, 0x3f83d70a    # 1.03f

    iput p3, p0, Lc5/i;->i:F

    const/high16 p3, 0x3f800000    # 1.0f

    iput p3, p0, Lc5/i;->k:F

    iput-wide p1, p0, Lc5/i;->l:J

    iput-wide p1, p0, Lc5/i;->e:J

    iput-wide p1, p0, Lc5/i;->h:J

    iput-wide p1, p0, Lc5/i;->m:J

    iput-wide p1, p0, Lc5/i;->n:J

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 8

    iget-wide v0, p0, Lc5/i;->c:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v0, v2

    if-eqz v4, :cond_29

    iget-wide v4, p0, Lc5/i;->d:J

    cmp-long v6, v4, v2

    if-eqz v6, :cond_12

    move-wide v0, v4

    :cond_12
    iget-wide v4, p0, Lc5/i;->f:J

    cmp-long v6, v4, v2

    if-eqz v6, :cond_1d

    cmp-long v6, v0, v4

    if-gez v6, :cond_1d

    move-wide v0, v4

    :cond_1d
    iget-wide v4, p0, Lc5/i;->g:J

    cmp-long v6, v4, v2

    if-eqz v6, :cond_2a

    cmp-long v6, v0, v4

    if-lez v6, :cond_2a

    move-wide v0, v4

    goto :goto_2a

    :cond_29
    move-wide v0, v2

    :cond_2a
    :goto_2a
    iget-wide v4, p0, Lc5/i;->e:J

    cmp-long v6, v4, v0

    if-nez v6, :cond_31

    return-void

    :cond_31
    iput-wide v0, p0, Lc5/i;->e:J

    iput-wide v0, p0, Lc5/i;->h:J

    iput-wide v2, p0, Lc5/i;->m:J

    iput-wide v2, p0, Lc5/i;->n:J

    iput-wide v2, p0, Lc5/i;->l:J

    return-void
.end method
