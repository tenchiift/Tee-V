###### Class db.g (db.g)
.class public final Ldb/g;
.super Ljava/lang/Object;


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field public d:I

.field public e:I

.field public f:Landroid/view/View;

.field public g:Landroid/view/View;


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 9

    iget v0, p0, Ldb/g;->a:I

    iget v1, p0, Ldb/g;->b:I

    iget v2, p0, Ldb/g;->c:I

    iget v3, p0, Ldb/g;->d:I

    iget v4, p0, Ldb/g;->e:I

    const-string v5, ", lastPosition="

    const-string v6, ", startOffset="

    const-string v7, "PreLayoutRequest(firstPosition="

    invoke-static {v7, v0, v5, v1, v6}, Landroidx/appcompat/widget/z;->f(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", endOffset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", extraLayoutSpace="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-static {v0, v4, v1}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
