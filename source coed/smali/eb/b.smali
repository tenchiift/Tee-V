###### Class eb.b (eb.b)
.class public final Leb/b;
.super Ljava/lang/Object;


# instance fields
.field public final a:I

.field public b:I

.field public c:I

.field public d:I

.field public e:I

.field public f:I

.field public g:I

.field public final h:[I

.field public final i:[I


# direct methods
.method public constructor <init>(II)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Leb/b;->a:I

    iput p2, p0, Leb/b;->b:I

    const/4 p2, -0x1

    iput p2, p0, Leb/b;->c:I

    iput p2, p0, Leb/b;->d:I

    new-array v0, p1, [I

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_10
    if-ge v2, p1, :cond_17

    aput p2, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    :cond_17
    iput-object v0, p0, Leb/b;->h:[I

    iget p1, p0, Leb/b;->a:I

    add-int/lit8 p1, p1, 0x1

    new-array p2, p1, [I

    const/4 v0, 0x0

    :goto_20
    if-ge v0, p1, :cond_27

    aput v1, p2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_20

    :cond_27
    iput-object p2, p0, Leb/b;->i:[I

    iget p1, p0, Leb/b;->b:I

    invoke-virtual {p0, p1}, Leb/b;->c(I)V

    return-void
.end method


# virtual methods
.method public final a(Leb/b;)V
    .registers 7

    iget v0, p1, Leb/b;->c:I

    iget-object v1, p1, Leb/b;->i:[I

    iput v0, p0, Leb/b;->c:I

    iget v0, p1, Leb/b;->d:I

    iput v0, p0, Leb/b;->d:I

    iget v0, p1, Leb/b;->e:I

    iput v0, p0, Leb/b;->e:I

    iget v0, p1, Leb/b;->f:I

    iput v0, p0, Leb/b;->f:I

    iget v0, p1, Leb/b;->g:I

    iput v0, p0, Leb/b;->g:I

    const/4 v0, 0x0

    :goto_17
    iget-object v2, p0, Leb/b;->i:[I

    iget v3, p0, Leb/b;->a:I

    if-ge v0, v3, :cond_2c

    iget-object v3, p1, Leb/b;->h:[I

    aget v3, v3, v0

    iget-object v4, p0, Leb/b;->h:[I

    aput v3, v4, v0

    aget v3, v1, v0

    aput v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_17

    :cond_2c
    aget p1, v1, v3

    aput p1, v2, v3

    return-void
.end method

.method public final b(I)V
    .registers 5

    iput p1, p0, Leb/b;->f:I

    iput p1, p0, Leb/b;->g:I

    const/4 p1, 0x0

    const/4 v0, 0x0

    :goto_6
    const/4 v1, -0x1

    iget v2, p0, Leb/b;->a:I

    if-ge v0, v2, :cond_12

    iget-object v2, p0, Leb/b;->h:[I

    aput v1, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_12
    iput p1, p0, Leb/b;->e:I

    iput v1, p0, Leb/b;->c:I

    iput v1, p0, Leb/b;->d:I

    return-void
.end method

.method public final c(I)V
    .registers 9

    iput p1, p0, Leb/b;->b:I

    iget-object v0, p0, Leb/b;->i:[I

    const/4 v1, 0x0

    aput v1, v0, v1

    iget v2, p0, Leb/b;->a:I

    div-int v3, p1, v2

    rem-int/2addr p1, v2

    const/4 v4, 0x1

    if-gt v4, v2, :cond_25

    const/4 v4, 0x0

    const/4 v5, 0x1

    :goto_11
    add-int/2addr v1, p1

    if-lez v1, :cond_1c

    sub-int v6, v2, v1

    if-ge v6, p1, :cond_1c

    add-int/lit8 v6, v3, 0x1

    sub-int/2addr v1, v2

    goto :goto_1d

    :cond_1c
    move v6, v3

    :goto_1d
    add-int/2addr v4, v6

    aput v4, v0, v5

    if-eq v5, v2, :cond_25

    add-int/lit8 v5, v5, 0x1

    goto :goto_11

    :cond_25
    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 7

    instance-of v0, p1, Leb/b;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    check-cast p1, Leb/b;

    iget v0, p1, Leb/b;->a:I

    iget v2, p0, Leb/b;->a:I

    if-ne v2, v0, :cond_40

    iget v0, p0, Leb/b;->b:I

    iget v3, p1, Leb/b;->b:I

    if-eq v0, v3, :cond_15

    goto :goto_40

    :cond_15
    const/4 v0, 0x0

    :goto_16
    if-ge v0, v2, :cond_26

    iget-object v3, p0, Leb/b;->h:[I

    aget v3, v3, v0

    iget-object v4, p1, Leb/b;->h:[I

    aget v4, v4, v0

    if-eq v3, v4, :cond_23

    return v1

    :cond_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_16

    :cond_26
    iget v0, p0, Leb/b;->c:I

    iget v2, p1, Leb/b;->c:I

    if-ne v0, v2, :cond_40

    iget v0, p0, Leb/b;->d:I

    iget v2, p1, Leb/b;->d:I

    if-ne v0, v2, :cond_40

    iget v0, p0, Leb/b;->f:I

    iget v2, p1, Leb/b;->f:I

    if-ne v0, v2, :cond_40

    iget v0, p0, Leb/b;->e:I

    iget p1, p1, Leb/b;->e:I

    if-ne v0, p1, :cond_40

    const/4 p1, 0x1

    return p1

    :cond_40
    :goto_40
    return v1
.end method

.method public final hashCode()I
    .registers 3

    iget v0, p0, Leb/b;->a:I

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Leb/b;->b:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Leb/b;->c:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Leb/b;->d:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Leb/b;->e:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Leb/b;->f:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Leb/b;->h:[I

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([I)I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public final toString()Ljava/lang/String;
    .registers 10

    iget v0, p0, Leb/b;->c:I

    iget v1, p0, Leb/b;->d:I

    iget v2, p0, Leb/b;->e:I

    iget v3, p0, Leb/b;->f:I

    iget v4, p0, Leb/b;->g:I

    iget-object v5, p0, Leb/b;->h:[I

    invoke-static {v5}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v5

    const-string v6, ", endIndex="

    const-string v7, ", height="

    const-string v8, "GridRow(startIndex="

    invoke-static {v8, v0, v6, v1, v7}, Landroidx/appcompat/widget/z;->f(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", startOffset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", endOffset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", positions="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
