###### Class ve.e (ve.e)
.class public abstract Lve/e;
.super Ljava/lang/Object;


# instance fields
.field public final a:I

.field public final b:I

.field public final c:I

.field public final d:I

.field public final e:[B

.field public final f:I

.field public g:I

.field public h:I

.field public i:Z

.field public j:I

.field public k:I


# direct methods
.method public constructor <init>(IIIILqe/a;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lve/e;->g:I

    iput v0, p0, Lve/e;->h:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lve/e;->i:Z

    iput v0, p0, Lve/e;->j:I

    iput v0, p0, Lve/e;->k:I

    add-int/2addr p2, p1

    const/16 v0, 0x111

    add-int/2addr p3, v0

    div-int/lit8 p1, p1, 0x2

    const/high16 v1, 0x40000

    add-int/2addr p1, v1

    const/high16 v1, 0x20000000

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    add-int v1, p2, p3

    add-int/2addr v1, p1

    iput v1, p0, Lve/e;->f:I

    invoke-virtual {p5, v1}, Lqe/a;->a(I)[B

    move-result-object p1

    iput-object p1, p0, Lve/e;->e:[B

    iput p2, p0, Lve/e;->a:I

    iput p3, p0, Lve/e;->b:I

    iput v0, p0, Lve/e;->c:I

    iput p4, p0, Lve/e;->d:I

    return-void
.end method

.method public static f([III)V
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    if-ge v1, p1, :cond_11

    aget v2, p0, v1

    if-gt v2, p2, :cond_b

    aput v0, p0, v1

    goto :goto_e

    :cond_b
    sub-int/2addr v2, p2

    aput v2, p0, v1

    :goto_e
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_11
    return-void
.end method


# virtual methods
.method public final a(I[BI)I
    .registers 10

    iget v0, p0, Lve/e;->g:I

    iget v1, p0, Lve/e;->f:I

    iget v2, p0, Lve/e;->b:I

    sub-int v3, v1, v2

    iget-object v4, p0, Lve/e;->e:[B

    if-lt v0, v3, :cond_29

    add-int/lit8 v0, v0, 0x1

    iget v3, p0, Lve/e;->a:I

    sub-int/2addr v0, v3

    and-int/lit8 v0, v0, -0x10

    iget v3, p0, Lve/e;->j:I

    sub-int/2addr v3, v0

    const/4 v5, 0x0

    invoke-static {v4, v0, v4, v5, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v3, p0, Lve/e;->g:I

    sub-int/2addr v3, v0

    iput v3, p0, Lve/e;->g:I

    iget v3, p0, Lve/e;->h:I

    sub-int/2addr v3, v0

    iput v3, p0, Lve/e;->h:I

    iget v3, p0, Lve/e;->j:I

    sub-int/2addr v3, v0

    iput v3, p0, Lve/e;->j:I

    :cond_29
    iget v0, p0, Lve/e;->j:I

    sub-int/2addr v1, v0

    if-le p3, v1, :cond_2f

    move p3, v1

    :cond_2f
    invoke-static {p2, p1, v4, v0, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lve/e;->j:I

    add-int/2addr p1, p3

    iput p1, p0, Lve/e;->j:I

    if-lt p1, v2, :cond_3c

    sub-int/2addr p1, v2

    iput p1, p0, Lve/e;->h:I

    :cond_3c
    invoke-virtual {p0}, Lve/e;->g()V

    return p3
.end method

.method public final b(I)I
    .registers 3

    iget v0, p0, Lve/e;->g:I

    sub-int/2addr v0, p1

    iget-object p1, p0, Lve/e;->e:[B

    aget-byte p1, p1, v0

    and-int/lit16 p1, p1, 0xff

    return p1
.end method

.method public final c(II)I
    .registers 4

    iget v0, p0, Lve/e;->g:I

    add-int/2addr v0, p1

    sub-int/2addr v0, p2

    iget-object p1, p0, Lve/e;->e:[B

    aget-byte p1, p1, v0

    and-int/lit16 p1, p1, 0xff

    return p1
.end method

.method public abstract d()Lve/f;
.end method

.method public final e(I)I
    .registers 4

    iget v0, p0, Lve/e;->g:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lve/e;->g:I

    iget v1, p0, Lve/e;->j:I

    sub-int/2addr v1, v0

    if-ge v1, p1, :cond_1a

    const/4 p1, 0x4

    if-lt v1, p1, :cond_12

    iget-boolean p1, p0, Lve/e;->i:Z

    if-nez p1, :cond_1a

    :cond_12
    iget p1, p0, Lve/e;->k:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lve/e;->k:I

    const/4 p1, 0x0

    return p1

    :cond_1a
    return v1
.end method

.method public final g()V
    .registers 4

    iget v0, p0, Lve/e;->k:I

    if-lez v0, :cond_13

    iget v1, p0, Lve/e;->g:I

    iget v2, p0, Lve/e;->h:I

    if-ge v1, v2, :cond_13

    sub-int/2addr v1, v0

    iput v1, p0, Lve/e;->g:I

    const/4 v1, 0x0

    iput v1, p0, Lve/e;->k:I

    invoke-virtual {p0, v0}, Lve/e;->i(I)V

    :cond_13
    return-void
.end method

.method public abstract h(Lqe/a;)V
.end method

.method public abstract i(I)V
.end method
