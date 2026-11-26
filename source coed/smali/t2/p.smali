###### Class t2.p (t2.p)
.class public final Lt2/p;
.super Ljava/lang/Object;


# instance fields
.field public a:Ljava/lang/String;

.field public b:Lk2/p;

.field public c:Ljava/lang/String;

.field public d:Ljava/lang/String;

.field public e:Landroidx/work/b;

.field public f:Landroidx/work/b;

.field public g:J

.field public h:J

.field public i:J

.field public j:Lk2/c;

.field public k:I

.field public l:Lk2/a;

.field public m:J

.field public n:J

.field public o:J

.field public p:J

.field public q:Z

.field public r:Lk2/o;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "WorkSpec"

    invoke-static {v0}, Lk2/k;->e(Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lk2/p;->a:Lk2/p;

    iput-object v0, p0, Lt2/p;->b:Lk2/p;

    sget-object v0, Landroidx/work/b;->c:Landroidx/work/b;

    iput-object v0, p0, Lt2/p;->e:Landroidx/work/b;

    iput-object v0, p0, Lt2/p;->f:Landroidx/work/b;

    sget-object v0, Lk2/c;->i:Lk2/c;

    iput-object v0, p0, Lt2/p;->j:Lk2/c;

    sget-object v0, Lk2/a;->a:Lk2/a;

    iput-object v0, p0, Lt2/p;->l:Lk2/a;

    const-wide/16 v0, 0x7530

    iput-wide v0, p0, Lt2/p;->m:J

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lt2/p;->p:J

    sget-object v0, Lk2/o;->a:Lk2/o;

    iput-object v0, p0, Lt2/p;->r:Lk2/o;

    iput-object p1, p0, Lt2/p;->a:Ljava/lang/String;

    iput-object p2, p0, Lt2/p;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()J
    .registers 11

    iget-object v0, p0, Lt2/p;->b:Lk2/p;

    sget-object v1, Lk2/p;->a:Lk2/p;

    if-ne v0, v1, :cond_2b

    iget v0, p0, Lt2/p;->k:I

    if-lez v0, :cond_2b

    iget-object v1, p0, Lt2/p;->l:Lk2/a;

    sget-object v2, Lk2/a;->b:Lk2/a;

    if-ne v1, v2, :cond_16

    iget-wide v1, p0, Lt2/p;->m:J

    int-to-long v3, v0

    mul-long v1, v1, v3

    goto :goto_20

    :cond_16
    iget-wide v1, p0, Lt2/p;->m:J

    long-to-float v1, v1

    add-int/lit8 v0, v0, -0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->scalb(FI)F

    move-result v0

    float-to-long v1, v0

    :goto_20
    iget-wide v3, p0, Lt2/p;->n:J

    const-wide/32 v5, 0x112a880

    invoke-static {v5, v6, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    add-long/2addr v0, v3

    return-wide v0

    :cond_2b
    invoke-virtual {p0}, Lt2/p;->c()Z

    move-result v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_57

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lt2/p;->n:J

    cmp-long v0, v5, v1

    if-nez v0, :cond_40

    iget-wide v5, p0, Lt2/p;->g:J

    add-long/2addr v5, v3

    :cond_40
    iget-wide v3, p0, Lt2/p;->i:J

    iget-wide v7, p0, Lt2/p;->h:J

    cmp-long v9, v3, v7

    if-eqz v9, :cond_51

    if-nez v0, :cond_4e

    const-wide/16 v0, -0x1

    mul-long v1, v3, v0

    :cond_4e
    add-long/2addr v5, v7

    add-long/2addr v5, v1

    return-wide v5

    :cond_51
    if-nez v0, :cond_54

    goto :goto_55

    :cond_54
    move-wide v1, v7

    :goto_55
    add-long/2addr v5, v1

    return-wide v5

    :cond_57
    iget-wide v3, p0, Lt2/p;->n:J

    cmp-long v0, v3, v1

    if-nez v0, :cond_61

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    :cond_61
    iget-wide v0, p0, Lt2/p;->g:J

    add-long/2addr v3, v0

    return-wide v3
.end method

.method public final b()Z
    .registers 3

    sget-object v0, Lk2/c;->i:Lk2/c;

    iget-object v1, p0, Lt2/p;->j:Lk2/c;

    invoke-virtual {v0, v1}, Lk2/c;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public final c()Z
    .registers 6

    iget-wide v0, p0, Lt2/p;->h:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_be

    const-class v2, Lt2/p;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_11

    goto/16 :goto_be

    :cond_11
    check-cast p1, Lt2/p;

    iget-wide v2, p0, Lt2/p;->g:J

    iget-wide v4, p1, Lt2/p;->g:J

    cmp-long v6, v2, v4

    if-eqz v6, :cond_1c

    return v1

    :cond_1c
    iget-wide v2, p0, Lt2/p;->h:J

    iget-wide v4, p1, Lt2/p;->h:J

    cmp-long v6, v2, v4

    if-eqz v6, :cond_25

    return v1

    :cond_25
    iget-wide v2, p0, Lt2/p;->i:J

    iget-wide v4, p1, Lt2/p;->i:J

    cmp-long v6, v2, v4

    if-eqz v6, :cond_2e

    return v1

    :cond_2e
    iget v2, p0, Lt2/p;->k:I

    iget v3, p1, Lt2/p;->k:I

    if-eq v2, v3, :cond_35

    return v1

    :cond_35
    iget-wide v2, p0, Lt2/p;->m:J

    iget-wide v4, p1, Lt2/p;->m:J

    cmp-long v6, v2, v4

    if-eqz v6, :cond_3e

    return v1

    :cond_3e
    iget-wide v2, p0, Lt2/p;->n:J

    iget-wide v4, p1, Lt2/p;->n:J

    cmp-long v6, v2, v4

    if-eqz v6, :cond_47

    return v1

    :cond_47
    iget-wide v2, p0, Lt2/p;->o:J

    iget-wide v4, p1, Lt2/p;->o:J

    cmp-long v6, v2, v4

    if-eqz v6, :cond_50

    return v1

    :cond_50
    iget-wide v2, p0, Lt2/p;->p:J

    iget-wide v4, p1, Lt2/p;->p:J

    cmp-long v6, v2, v4

    if-eqz v6, :cond_59

    return v1

    :cond_59
    iget-boolean v2, p0, Lt2/p;->q:Z

    iget-boolean v3, p1, Lt2/p;->q:Z

    if-eq v2, v3, :cond_60

    return v1

    :cond_60
    iget-object v2, p0, Lt2/p;->a:Ljava/lang/String;

    iget-object v3, p1, Lt2/p;->a:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6b

    return v1

    :cond_6b
    iget-object v2, p0, Lt2/p;->b:Lk2/p;

    iget-object v3, p1, Lt2/p;->b:Lk2/p;

    if-eq v2, v3, :cond_72

    return v1

    :cond_72
    iget-object v2, p0, Lt2/p;->c:Ljava/lang/String;

    iget-object v3, p1, Lt2/p;->c:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7d

    return v1

    :cond_7d
    iget-object v2, p0, Lt2/p;->d:Ljava/lang/String;

    if-eqz v2, :cond_8a

    iget-object v3, p1, Lt2/p;->d:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8f

    goto :goto_8e

    :cond_8a
    iget-object v2, p1, Lt2/p;->d:Ljava/lang/String;

    if-eqz v2, :cond_8f

    :goto_8e
    return v1

    :cond_8f
    iget-object v2, p0, Lt2/p;->e:Landroidx/work/b;

    iget-object v3, p1, Lt2/p;->e:Landroidx/work/b;

    invoke-virtual {v2, v3}, Landroidx/work/b;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9a

    return v1

    :cond_9a
    iget-object v2, p0, Lt2/p;->f:Landroidx/work/b;

    iget-object v3, p1, Lt2/p;->f:Landroidx/work/b;

    invoke-virtual {v2, v3}, Landroidx/work/b;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a5

    return v1

    :cond_a5
    iget-object v2, p0, Lt2/p;->j:Lk2/c;

    iget-object v3, p1, Lt2/p;->j:Lk2/c;

    invoke-virtual {v2, v3}, Lk2/c;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b0

    return v1

    :cond_b0
    iget-object v2, p0, Lt2/p;->l:Lk2/a;

    iget-object v3, p1, Lt2/p;->l:Lk2/a;

    if-eq v2, v3, :cond_b7

    return v1

    :cond_b7
    iget-object v2, p0, Lt2/p;->r:Lk2/o;

    iget-object p1, p1, Lt2/p;->r:Lk2/o;

    if-ne v2, p1, :cond_be

    return v0

    :cond_be
    :goto_be
    return v1
.end method

.method public final hashCode()I
    .registers 8

    iget-object v0, p0, Lt2/p;->a:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v1, 0x1f

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lt2/p;->b:Lk2/p;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v2, v0

    mul-int/lit8 v2, v2, 0x1f

    iget-object v0, p0, Lt2/p;->c:Ljava/lang/String;

    invoke-static {v2, v1, v0}, La0/a;->a(IILjava/lang/String;)I

    move-result v0

    iget-object v2, p0, Lt2/p;->d:Ljava/lang/String;

    if-eqz v2, :cond_22

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    goto :goto_23

    :cond_22
    const/4 v2, 0x0

    :goto_23
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lt2/p;->e:Landroidx/work/b;

    invoke-virtual {v2}, Landroidx/work/b;->hashCode()I

    move-result v2

    add-int/2addr v2, v0

    mul-int/lit8 v2, v2, 0x1f

    iget-object v0, p0, Lt2/p;->f:Landroidx/work/b;

    invoke-virtual {v0}, Landroidx/work/b;->hashCode()I

    move-result v0

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v2, p0, Lt2/p;->g:J

    const/16 v4, 0x20

    ushr-long v5, v2, v4

    xor-long/2addr v2, v5

    long-to-int v3, v2

    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v2, p0, Lt2/p;->h:J

    ushr-long v5, v2, v4

    xor-long/2addr v2, v5

    long-to-int v3, v2

    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v2, p0, Lt2/p;->i:J

    ushr-long v5, v2, v4

    xor-long/2addr v2, v5

    long-to-int v3, v2

    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lt2/p;->j:Lk2/c;

    invoke-virtual {v2}, Lk2/c;->hashCode()I

    move-result v2

    add-int/2addr v2, v0

    mul-int/lit8 v2, v2, 0x1f

    iget v0, p0, Lt2/p;->k:I

    add-int/2addr v2, v0

    mul-int/lit8 v2, v2, 0x1f

    iget-object v0, p0, Lt2/p;->l:Lk2/a;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v2, p0, Lt2/p;->m:J

    ushr-long v5, v2, v4

    xor-long/2addr v2, v5

    long-to-int v3, v2

    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v2, p0, Lt2/p;->n:J

    ushr-long v5, v2, v4

    xor-long/2addr v2, v5

    long-to-int v3, v2

    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v2, p0, Lt2/p;->o:J

    ushr-long v5, v2, v4

    xor-long/2addr v2, v5

    long-to-int v3, v2

    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v2, p0, Lt2/p;->p:J

    ushr-long v4, v2, v4

    xor-long/2addr v2, v4

    long-to-int v3, v2

    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v2, p0, Lt2/p;->q:Z

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lt2/p;->r:Lk2/o;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{WorkSpec: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lt2/p;->a:Ljava/lang/String;

    const-string v2, "}"

    invoke-static {v0, v1, v2}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class t2.p.a (t2.p$a)
.class public final Lt2/p$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public b:Lk2/p;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 5

    if-ne p0, p1, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    instance-of v0, p1, Lt2/p$a;

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    :cond_a
    check-cast p1, Lt2/p$a;

    iget-object v0, p0, Lt2/p$a;->b:Lk2/p;

    iget-object v2, p1, Lt2/p$a;->b:Lk2/p;

    if-eq v0, v2, :cond_13

    return v1

    :cond_13
    iget-object v0, p0, Lt2/p$a;->a:Ljava/lang/String;

    iget-object p1, p1, Lt2/p$a;->a:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final hashCode()I
    .registers 3

    iget-object v0, p0, Lt2/p$a;->a:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lt2/p$a;->b:Lk2/p;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method
