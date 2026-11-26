###### Class jh.e0 (jh.e0)
.class public final Ljh/e0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field public final a:I

.field public final b:I

.field public final c:Ljava/lang/String;

.field public final d:I

.field public final e:I

.field public final f:I

.field public final g:Ljava/lang/String;

.field public final h:Ljava/lang/String;

.field public final i:Ljava/lang/String;

.field public final j:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p3, p0, Ljh/e0;->a:I

    iput p4, p0, Ljh/e0;->b:I

    iput-object p1, p0, Ljh/e0;->c:Ljava/lang/String;

    iput p5, p0, Ljh/e0;->d:I

    iput p6, p0, Ljh/e0;->e:I

    iput p7, p0, Ljh/e0;->f:I

    iput-object p2, p0, Ljh/e0;->g:Ljava/lang/String;

    iput-object p8, p0, Ljh/e0;->h:Ljava/lang/String;

    iput-object p9, p0, Ljh/e0;->i:Ljava/lang/String;

    iput-object p10, p0, Ljh/e0;->j:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Ljh/e0;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Ljh/e0;

    iget v1, p0, Ljh/e0;->a:I

    iget v3, p1, Ljh/e0;->a:I

    if-eq v1, v3, :cond_13

    return v2

    :cond_13
    iget v1, p0, Ljh/e0;->b:I

    iget v3, p1, Ljh/e0;->b:I

    if-eq v1, v3, :cond_1a

    return v2

    :cond_1a
    iget-object v1, p0, Ljh/e0;->c:Ljava/lang/String;

    iget-object v3, p1, Ljh/e0;->c:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_25

    return v2

    :cond_25
    iget v1, p0, Ljh/e0;->d:I

    iget v3, p1, Ljh/e0;->d:I

    if-eq v1, v3, :cond_2c

    return v2

    :cond_2c
    iget v1, p0, Ljh/e0;->e:I

    iget v3, p1, Ljh/e0;->e:I

    if-eq v1, v3, :cond_33

    return v2

    :cond_33
    iget v1, p0, Ljh/e0;->f:I

    iget v3, p1, Ljh/e0;->f:I

    if-eq v1, v3, :cond_3a

    return v2

    :cond_3a
    iget-object v1, p0, Ljh/e0;->g:Ljava/lang/String;

    iget-object v3, p1, Ljh/e0;->g:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_45

    return v2

    :cond_45
    iget-object v1, p0, Ljh/e0;->h:Ljava/lang/String;

    iget-object v3, p1, Ljh/e0;->h:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_50

    return v2

    :cond_50
    iget-object v1, p0, Ljh/e0;->i:Ljava/lang/String;

    iget-object v3, p1, Ljh/e0;->i:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5b

    return v2

    :cond_5b
    iget-object v1, p0, Ljh/e0;->j:Ljava/lang/String;

    iget-object p1, p1, Ljh/e0;->j:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_66

    return v2

    :cond_66
    return v0
.end method

.method public final hashCode()I
    .registers 5

    iget v0, p0, Ljh/e0;->a:I

    const/16 v1, 0x1f

    mul-int/lit8 v0, v0, 0x1f

    iget v2, p0, Ljh/e0;->b:I

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Ljh/e0;->c:Ljava/lang/String;

    invoke-static {v0, v1, v2}, La0/a;->a(IILjava/lang/String;)I

    move-result v0

    iget v2, p0, Ljh/e0;->d:I

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget v2, p0, Ljh/e0;->e:I

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget v2, p0, Ljh/e0;->f:I

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    const/4 v2, 0x0

    iget-object v3, p0, Ljh/e0;->g:Ljava/lang/String;

    if-nez v3, :cond_27

    const/4 v3, 0x0

    goto :goto_2b

    :cond_27
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_2b
    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    iget-object v3, p0, Ljh/e0;->h:Ljava/lang/String;

    if-nez v3, :cond_34

    const/4 v3, 0x0

    goto :goto_38

    :cond_34
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_38
    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    iget-object v3, p0, Ljh/e0;->i:Ljava/lang/String;

    if-nez v3, :cond_41

    const/4 v3, 0x0

    goto :goto_45

    :cond_41
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_45
    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Ljh/e0;->j:Ljava/lang/String;

    if-nez v1, :cond_4d

    goto :goto_51

    :cond_4d
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_51
    add-int/2addr v0, v2

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 6

    const-string v0, ", pid="

    const-string v1, ", name="

    const-string v2, "Data(type="

    iget v3, p0, Ljh/e0;->a:I

    iget v4, p0, Ljh/e0;->b:I

    invoke-static {v2, v3, v0, v4, v1}, Landroidx/appcompat/widget/z;->f(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ljh/e0;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", season="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ljh/e0;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", ep="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ljh/e0;->e:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", part="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ljh/e0;->f:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", name2="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", url="

    const-string v2, ", marker="

    iget-object v3, p0, Ljh/e0;->g:Ljava/lang/String;

    iget-object v4, p0, Ljh/e0;->h:Ljava/lang/String;

    invoke-static {v0, v3, v1, v4, v2}, La0/f;->d(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, ", image="

    const-string v2, ")"

    iget-object v3, p0, Ljh/e0;->i:Ljava/lang/String;

    iget-object v4, p0, Ljh/e0;->j:Ljava/lang/String;

    invoke-static {v0, v3, v1, v4, v2}, Landroidx/transition/j;->g(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
