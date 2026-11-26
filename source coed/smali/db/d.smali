###### Class db.d (db.d)
.class public final Ldb/d;
.super Ljava/lang/Object;


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field public d:I

.field public e:I

.field public f:Z

.field public g:Z

.field public h:I

.field public i:I

.field public j:I

.field public k:I

.field public l:Z

.field public m:Z

.field public n:Z

.field public o:Lza/a;

.field public p:I

.field public q:Z

.field public r:Z


# virtual methods
.method public final a()V
    .registers 2

    const/4 v0, -0x1

    iput v0, p0, Ldb/d;->e:I

    const/4 v0, 0x0

    iput v0, p0, Ldb/d;->i:I

    iput v0, p0, Ldb/d;->h:I

    iput v0, p0, Ldb/d;->d:I

    iput v0, p0, Ldb/d;->j:I

    return-void
.end method

.method public final b()Z
    .registers 3

    iget v0, p0, Ldb/d;->a:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_7

    const/4 v0, 0x1

    return v0

    :cond_7
    const/4 v0, 0x0

    return v0
.end method

.method public final c()V
    .registers 6

    iget v0, p0, Ldb/d;->e:I

    iget v1, p0, Ldb/d;->c:I

    invoke-static {v1}, Landroidx/appcompat/widget/x;->b(I)I

    move-result v1

    add-int/2addr v1, v0

    iput v1, p0, Ldb/d;->e:I

    iget-object v0, p0, Ldb/d;->o:Lza/a;

    sget-object v2, Lza/a;->a:Lza/a;

    if-eq v0, v2, :cond_35

    iget-boolean v2, p0, Ldb/d;->q:Z

    if-nez v2, :cond_16

    goto :goto_35

    :cond_16
    iget v2, p0, Ldb/d;->p:I

    const/4 v3, 0x0

    if-ne v1, v2, :cond_1e

    iput v3, p0, Ldb/d;->e:I

    return-void

    :cond_1e
    const/4 v4, -0x1

    if-eq v1, v4, :cond_22

    goto :goto_35

    :cond_22
    sget-object v1, Lza/a;->b:Lza/a;

    if-ne v0, v1, :cond_2b

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Ldb/d;->e:I

    return-void

    :cond_2b
    iget-boolean v0, p0, Ldb/d;->r:Z

    if-eqz v0, :cond_35

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Ldb/d;->e:I

    iput-boolean v3, p0, Ldb/d;->r:Z

    :cond_35
    :goto_35
    return-void
.end method

.method public final d(I)V
    .registers 3

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Ldb/d;->d:I

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 7

    iget v0, p0, Ldb/d;->a:I

    iget v1, p0, Ldb/d;->d:I

    iget v2, p0, Ldb/d;->e:I

    iget v3, p0, Ldb/d;->j:I

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "LayoutRequest(direction="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v5, 0x1

    if-eq v0, v5, :cond_1b

    const/4 v5, 0x2

    if-eq v0, v5, :cond_18

    const-string v0, "null"

    goto :goto_1d

    :cond_18
    const-string v0, "END"

    goto :goto_1d

    :cond_1b
    const-string v0, "START"

    :goto_1d
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", fillSpace="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", currentPosition="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", checkpoint="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
