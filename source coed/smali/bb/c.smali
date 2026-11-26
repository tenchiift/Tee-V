###### Class bb.c (bb.c)
.class public final Lbb/c;
.super Ljava/lang/Object;


# instance fields
.field public a:I

.field public b:I

.field public c:Z

.field public d:I

.field public e:I

.field public f:I

.field public g:I

.field public h:I


# direct methods
.method public static c(I)Z
    .registers 2

    const/high16 v0, -0x80000000

    if-eq p0, v0, :cond_c

    const v0, 0x7fffffff

    if-ne p0, v0, :cond_a

    goto :goto_c

    :cond_a
    const/4 p0, 0x0

    return p0

    :cond_c
    :goto_c
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public final a(Lcom/rubensousa/dpadrecyclerview/ParentAlignment;)I
    .registers 5

    iget-boolean v0, p0, Lbb/c;->c:Z

    if-nez v0, :cond_16

    iget-boolean v0, p1, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->d:Z

    if-eqz v0, :cond_11

    iget v0, p0, Lbb/c;->d:I

    int-to-float v0, v0

    iget v1, p1, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->c:F

    mul-float v0, v0, v1

    float-to-int v0, v0

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    :goto_12
    iget p1, p1, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->b:I

    add-int/2addr v0, p1

    return v0

    :cond_16
    iget-boolean v0, p1, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->d:Z

    iget v1, p1, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->b:I

    if-eqz v0, :cond_29

    iget v0, p0, Lbb/c;->d:I

    int-to-float v0, v0

    const/high16 v2, 0x3f800000    # 1.0f

    iget p1, p1, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->c:F

    sub-float/2addr v2, p1

    mul-float v2, v2, v0

    float-to-int p1, v2

    :goto_27
    sub-int/2addr p1, v1

    return p1

    :cond_29
    iget p1, p0, Lbb/c;->d:I

    goto :goto_27
.end method

.method public final b()Z
    .registers 2

    iget v0, p0, Lbb/c;->h:I

    invoke-static {v0}, Lbb/c;->c(I)Z

    move-result v0

    if-nez v0, :cond_12

    iget v0, p0, Lbb/c;->g:I

    invoke-static {v0}, Lbb/c;->c(I)Z

    move-result v0

    if-nez v0, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method public final d(IILcom/rubensousa/dpadrecyclerview/ParentAlignment;)Z
    .registers 8

    iget v0, p0, Lbb/c;->g:I

    invoke-static {v0}, Lbb/c;->c(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_3f

    iget-object v0, p3, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->a:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    sget-object v2, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->d:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    if-eq v0, v2, :cond_1f

    iget-boolean v2, p0, Lbb/c;->c:Z

    if-nez v2, :cond_17

    sget-object v3, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->c:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    if-eq v0, v3, :cond_1f

    :cond_17
    if-eqz v2, :cond_1e

    sget-object v2, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->b:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    if-ne v0, v2, :cond_1e

    goto :goto_1f

    :cond_1e
    return v1

    :cond_1f
    :goto_1f
    sget-object v2, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->a:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    if-ne v0, v2, :cond_24

    goto :goto_3f

    :cond_24
    invoke-virtual {p0}, Lbb/c;->b()Z

    move-result v0

    if-eqz v0, :cond_3b

    iget-boolean p3, p3, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->e:Z

    if-eqz p3, :cond_2f

    goto :goto_3f

    :cond_2f
    iget p3, p0, Lbb/c;->d:I

    iget v0, p0, Lbb/c;->f:I

    sub-int/2addr p3, v0

    add-int/2addr p3, p1

    iget p1, p0, Lbb/c;->g:I

    add-int/2addr p1, p2

    if-lt p3, p1, :cond_3f

    goto :goto_3d

    :cond_3b
    if-le p1, p2, :cond_3f

    :goto_3d
    const/4 p1, 0x1

    return p1

    :cond_3f
    :goto_3f
    return v1
.end method

.method public final e(IILcom/rubensousa/dpadrecyclerview/ParentAlignment;)Z
    .registers 8

    iget v0, p0, Lbb/c;->h:I

    invoke-static {v0}, Lbb/c;->c(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_3c

    iget-object v0, p3, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->a:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    sget-object v2, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->d:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    if-eq v0, v2, :cond_1f

    iget-boolean v2, p0, Lbb/c;->c:Z

    if-nez v2, :cond_17

    sget-object v3, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->b:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    if-eq v0, v3, :cond_1f

    :cond_17
    if-eqz v2, :cond_1e

    sget-object v2, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->c:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    if-ne v0, v2, :cond_1e

    goto :goto_1f

    :cond_1e
    return v1

    :cond_1f
    :goto_1f
    sget-object v2, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->a:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    if-ne v0, v2, :cond_24

    goto :goto_3c

    :cond_24
    invoke-virtual {p0}, Lbb/c;->b()Z

    move-result v0

    if-eqz v0, :cond_38

    iget-boolean p3, p3, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->e:Z

    if-eqz p3, :cond_2f

    goto :goto_3c

    :cond_2f
    iget p3, p0, Lbb/c;->e:I

    add-int/2addr p1, p3

    iget p3, p0, Lbb/c;->h:I

    add-int/2addr p3, p2

    if-gt p1, p3, :cond_3c

    goto :goto_3a

    :cond_38
    if-ge p1, p2, :cond_3c

    :goto_3a
    const/4 p1, 0x1

    return p1

    :cond_3c
    :goto_3c
    return v1
.end method

.method public final f(IIIILcom/rubensousa/dpadrecyclerview/ParentAlignment;Lcom/rubensousa/dpadrecyclerview/ParentAlignment;)V
    .registers 13

    iput p1, p0, Lbb/c;->h:I

    iput p2, p0, Lbb/c;->g:I

    invoke-virtual {p0, p5}, Lbb/c;->a(Lcom/rubensousa/dpadrecyclerview/ParentAlignment;)I

    move-result v0

    iget-object v1, p5, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->a:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    invoke-virtual {p0, p6}, Lbb/c;->a(Lcom/rubensousa/dpadrecyclerview/ParentAlignment;)I

    move-result v2

    iget-object v3, p6, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->a:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    iget v4, p0, Lbb/c;->h:I

    invoke-static {v4}, Lbb/c;->c(I)Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_1c

    const/high16 p1, -0x80000000

    goto :goto_4b

    :cond_1c
    invoke-virtual {p0, p3, v0, p5}, Lbb/c;->e(IILcom/rubensousa/dpadrecyclerview/ParentAlignment;)Z

    move-result v4

    if-eqz v4, :cond_26

    iget p3, p0, Lbb/c;->e:I

    sub-int/2addr p1, p3

    goto :goto_4b

    :cond_26
    sget-object p1, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->d:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    if-eq v1, p1, :cond_38

    iget-boolean p1, p0, Lbb/c;->c:Z

    if-nez p1, :cond_32

    sget-object v4, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->b:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    if-eq v1, v4, :cond_38

    :cond_32
    if-eqz p1, :cond_47

    sget-object p1, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->c:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    if-ne v1, p1, :cond_47

    :cond_38
    iget-boolean p1, p5, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->e:Z

    if-eqz p1, :cond_43

    invoke-virtual {p0}, Lbb/c;->b()Z

    move-result p1

    if-eqz p1, :cond_43

    goto :goto_47

    :cond_43
    sget-object p1, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->a:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    if-ne v1, p1, :cond_4a

    :cond_47
    :goto_47
    sub-int p1, p3, v0

    goto :goto_4b

    :cond_4a
    const/4 p1, 0x0

    :goto_4b
    iput p1, p0, Lbb/c;->a:I

    iget p1, p0, Lbb/c;->g:I

    invoke-static {p1}, Lbb/c;->c(I)Z

    move-result p1

    if-eqz p1, :cond_59

    const v5, 0x7fffffff

    goto :goto_8a

    :cond_59
    invoke-virtual {p0, p4, v2, p6}, Lbb/c;->d(IILcom/rubensousa/dpadrecyclerview/ParentAlignment;)Z

    move-result p1

    if-eqz p1, :cond_67

    iget p1, p0, Lbb/c;->d:I

    iget p3, p0, Lbb/c;->f:I

    sub-int/2addr p1, p3

    sub-int v5, p2, p1

    goto :goto_8a

    :cond_67
    sget-object p1, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->d:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    if-eq v3, p1, :cond_79

    iget-boolean p1, p0, Lbb/c;->c:Z

    if-nez p1, :cond_73

    sget-object p2, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->c:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    if-eq v3, p2, :cond_79

    :cond_73
    if-eqz p1, :cond_88

    sget-object p1, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->b:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    if-ne v3, p1, :cond_88

    :cond_79
    iget-boolean p1, p6, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->e:Z

    if-eqz p1, :cond_84

    invoke-virtual {p0}, Lbb/c;->b()Z

    move-result p1

    if-eqz p1, :cond_84

    goto :goto_88

    :cond_84
    sget-object p1, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->a:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    if-ne v3, p1, :cond_8a

    :cond_88
    :goto_88
    sub-int v5, p4, v2

    :cond_8a
    :goto_8a
    iput v5, p0, Lbb/c;->b:I

    return-void
.end method
