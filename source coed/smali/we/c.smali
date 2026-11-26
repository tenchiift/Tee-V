###### Class we.c (we.c)
.class public abstract Lwe/c;
.super Lwe/a;


# instance fields
.field public A:I

.field public final m:Lxe/b;

.field public final n:Lve/e;

.field public final o:Lwe/c$b;

.field public final p:Lwe/c$a;

.field public final q:Lwe/c$a;

.field public final r:I

.field public s:I

.field public t:I

.field public final u:I

.field public final v:[[I

.field public final w:[[I

.field public final x:[I

.field public y:I

.field public z:I


# direct methods
.method public constructor <init>(Lxe/b;Lve/e;IIII)V
    .registers 13

    invoke-direct {p0, p4}, Lwe/a;-><init>(I)V

    const/4 v0, 0x0

    iput v0, p0, Lwe/c;->s:I

    iput v0, p0, Lwe/c;->t:I

    const/4 v1, 0x2

    new-array v2, v1, [I

    const/4 v3, 0x1

    const/16 v4, 0x80

    aput v4, v2, v3

    const/4 v4, 0x4

    aput v4, v2, v0

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[I

    iput-object v2, p0, Lwe/c;->w:[[I

    const/16 v2, 0x10

    new-array v2, v2, [I

    iput-object v2, p0, Lwe/c;->x:[I

    iput v0, p0, Lwe/c;->y:I

    const/4 v2, -0x1

    iput v2, p0, Lwe/c;->z:I

    iput v0, p0, Lwe/c;->A:I

    iput-object p1, p0, Lwe/c;->m:Lxe/b;

    iput-object p2, p0, Lwe/c;->n:Lve/e;

    iput p6, p0, Lwe/c;->r:I

    new-instance p1, Lwe/c$b;

    invoke-direct {p1, p0, p3}, Lwe/c$b;-><init>(Lwe/c;I)V

    iput-object p1, p0, Lwe/c;->o:Lwe/c$b;

    new-instance p1, Lwe/c$a;

    invoke-direct {p1, p0, p4, p6}, Lwe/c$a;-><init>(Lwe/c;II)V

    iput-object p1, p0, Lwe/c;->p:Lwe/c$a;

    new-instance p1, Lwe/c$a;

    invoke-direct {p1, p0, p4, p6}, Lwe/c$a;-><init>(Lwe/c;II)V

    iput-object p1, p0, Lwe/c;->q:Lwe/c$a;

    sub-int/2addr p5, v3

    invoke-static {p5}, Lwe/c;->e(I)I

    move-result p1

    add-int/2addr p1, v3

    iput p1, p0, Lwe/c;->u:I

    new-array p2, v1, [I

    aput p1, p2, v3

    aput v4, p2, v0

    invoke-static {v5, p2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[I

    iput-object p1, p0, Lwe/c;->v:[[I

    invoke-virtual {p0}, Lwe/c;->a()V

    return-void
.end method

.method public static e(I)I
    .registers 3

    const/4 v0, 0x4

    if-gt p0, v0, :cond_6

    if-ltz p0, :cond_6

    return p0

    :cond_6
    invoke-static {p0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    rsub-int/lit8 v1, v0, 0x1f

    shl-int/lit8 v1, v1, 0x1

    rsub-int/lit8 v0, v0, 0x1e

    ushr-int/2addr p0, v0

    and-int/lit8 p0, p0, 0x1

    add-int/2addr v1, p0

    return v1
.end method


# virtual methods
.method public a()V
    .registers 5

    invoke-super {p0}, Lwe/a;->a()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_5
    iget-object v2, p0, Lwe/c;->o:Lwe/c$b;

    iget-object v2, v2, Lwe/c$b;->c:[Lwe/c$b$a;

    array-length v3, v2

    if-ge v1, v3, :cond_16

    aget-object v2, v2, v1

    iget-object v2, v2, Lwe/a$b$a;->a:[S

    invoke-static {v2}, Lk7/c;->m([S)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_16
    iget-object v1, p0, Lwe/c;->p:Lwe/c$a;

    invoke-virtual {v1}, Lwe/c$a;->a()V

    iget-object v1, p0, Lwe/c;->q:Lwe/c$a;

    invoke-virtual {v1}, Lwe/c$a;->a()V

    iput v0, p0, Lwe/c;->s:I

    iput v0, p0, Lwe/c;->t:I

    iget v0, p0, Lwe/c;->A:I

    iget v1, p0, Lwe/c;->z:I

    add-int/lit8 v1, v1, 0x1

    add-int/2addr v1, v0

    iput v1, p0, Lwe/c;->A:I

    const/4 v0, -0x1

    iput v0, p0, Lwe/c;->z:I

    return-void
.end method

.method public final b()Z
    .registers 7

    :try_start_0
    iget-object v0, p0, Lwe/c;->n:Lve/e;

    iget v0, v0, Lve/e;->g:I

    const/4 v1, -0x1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v0, v1, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    if-nez v0, :cond_15

    invoke-virtual {p0}, Lwe/c;->c()Z

    move-result v0

    if-nez v0, :cond_15

    goto :goto_31

    :cond_15
    iget v0, p0, Lwe/c;->A:I

    const v1, 0x1ffeef

    if-gt v0, v1, :cond_32

    iget-object v0, p0, Lwe/c;->m:Lxe/b;

    iget v1, v0, Lxe/b;->f:I

    iget-wide v4, v0, Lxe/b;->c:J

    long-to-int v0, v4

    add-int/2addr v1, v0

    add-int/lit8 v1, v1, 0x4

    const v0, 0xffe6

    if-gt v1, v0, :cond_32

    invoke-virtual {p0}, Lwe/c;->d()Z

    move-result v0
    :try_end_2f
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_2f} :catch_33

    if-nez v0, :cond_15

    :goto_31
    return v3

    :cond_32
    return v2

    :catch_33
    new-instance v0, Ljava/lang/Error;

    invoke-direct {v0}, Ljava/lang/Error;-><init>()V

    throw v0
.end method

.method public final c()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lwe/c;->n:Lve/e;

    iget v1, v0, Lve/e;->g:I

    iget v0, v0, Lve/e;->h:I

    const/4 v2, 0x0

    if-ge v1, v0, :cond_2e

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lwe/c;->k(I)V

    iget-object v1, p0, Lwe/a;->c:Lwe/g;

    iget v1, v1, Lwe/g;->a:I

    iget-object v3, p0, Lwe/a;->d:[[S

    aget-object v1, v3, v1

    iget-object v3, p0, Lwe/c;->m:Lxe/b;

    invoke-virtual {v3, v1, v2, v2}, Lxe/b;->s([SII)V

    iget-object v1, p0, Lwe/c;->o:Lwe/c$b;

    iget-object v1, v1, Lwe/c$b;->c:[Lwe/c$b$a;

    aget-object v1, v1, v2

    invoke-virtual {v1}, Lwe/c$b$a;->a()V

    iget v1, p0, Lwe/c;->z:I

    sub-int/2addr v1, v0

    iput v1, p0, Lwe/c;->z:I

    iget v1, p0, Lwe/c;->A:I

    add-int/2addr v1, v0

    iput v1, p0, Lwe/c;->A:I

    return v0

    :cond_2e
    return v2
.end method

.method public final d()Z
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    iget v1, v0, Lwe/c;->z:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iget-object v3, v0, Lwe/c;->n:Lve/e;

    iget v4, v3, Lve/e;->g:I

    sub-int/2addr v4, v1

    iget v1, v3, Lve/e;->h:I

    const/4 v5, 0x0

    if-ge v4, v1, :cond_172

    invoke-virtual {v0}, Lwe/c;->j()I

    move-result v1

    iget v3, v3, Lve/e;->g:I

    iget v4, v0, Lwe/c;->z:I

    sub-int/2addr v3, v4

    iget v4, v0, Lwe/a;->a:I

    and-int/2addr v3, v4

    iget v4, v0, Lwe/c;->y:I

    iget-object v6, v0, Lwe/a;->d:[[S

    const/4 v7, -0x1

    iget-object v8, v0, Lwe/a;->c:Lwe/g;

    iget-object v9, v0, Lwe/c;->m:Lxe/b;

    if-ne v4, v7, :cond_4d

    iget v4, v8, Lwe/g;->a:I

    aget-object v4, v6, v4

    invoke-virtual {v9, v4, v3, v5}, Lxe/b;->s([SII)V

    iget-object v3, v0, Lwe/c;->o:Lwe/c$b;

    iget-object v4, v3, Lwe/c$b;->d:Lwe/c;

    iget-object v5, v4, Lwe/c;->n:Lve/e;

    iget v6, v4, Lwe/c;->z:I

    add-int/2addr v6, v2

    invoke-virtual {v5, v6}, Lve/e;->b(I)I

    move-result v6

    iget v5, v5, Lve/e;->g:I

    iget v4, v4, Lwe/c;->z:I

    sub-int/2addr v5, v4

    invoke-virtual {v3, v6, v5}, Lwe/a$b;->a(II)I

    move-result v4

    iget-object v3, v3, Lwe/c$b;->c:[Lwe/c$b$a;

    aget-object v3, v3, v4

    invoke-virtual {v3}, Lwe/c$b$a;->a()V

    goto/16 :goto_167

    :cond_4d
    iget v4, v8, Lwe/g;->a:I

    aget-object v4, v6, v4

    invoke-virtual {v9, v4, v3, v2}, Lxe/b;->s([SII)V

    iget v4, v0, Lwe/c;->y:I

    iget-object v6, v0, Lwe/a;->b:[I

    const/4 v10, 0x2

    const/4 v11, 0x3

    iget-object v12, v0, Lwe/a;->e:[S

    const/4 v13, 0x4

    if-ge v4, v13, :cond_c6

    iget v4, v8, Lwe/g;->a:I

    invoke-virtual {v9, v12, v4, v2}, Lxe/b;->s([SII)V

    iget v4, v0, Lwe/c;->y:I

    iget-object v7, v0, Lwe/a;->f:[S

    if-nez v4, :cond_7d

    iget v4, v8, Lwe/g;->a:I

    invoke-virtual {v9, v7, v4, v5}, Lxe/b;->s([SII)V

    iget-object v4, v0, Lwe/a;->i:[[S

    iget v6, v8, Lwe/g;->a:I

    aget-object v4, v4, v6

    if-ne v1, v2, :cond_78

    goto :goto_79

    :cond_78
    const/4 v5, 0x1

    :goto_79
    invoke-virtual {v9, v4, v3, v5}, Lxe/b;->s([SII)V

    goto :goto_ac

    :cond_7d
    aget v12, v6, v4

    iget v13, v8, Lwe/g;->a:I

    invoke-virtual {v9, v7, v13, v2}, Lxe/b;->s([SII)V

    iget-object v7, v0, Lwe/a;->g:[S

    if-ne v4, v2, :cond_8e

    iget v4, v8, Lwe/g;->a:I

    invoke-virtual {v9, v7, v4, v5}, Lxe/b;->s([SII)V

    goto :goto_a6

    :cond_8e
    iget v13, v8, Lwe/g;->a:I

    invoke-virtual {v9, v7, v13, v2}, Lxe/b;->s([SII)V

    iget v7, v8, Lwe/g;->a:I

    add-int/lit8 v13, v4, -0x2

    iget-object v14, v0, Lwe/a;->h:[S

    invoke-virtual {v9, v14, v7, v13}, Lxe/b;->s([SII)V

    if-ne v4, v11, :cond_a2

    aget v4, v6, v10

    aput v4, v6, v11

    :cond_a2
    aget v4, v6, v2

    aput v4, v6, v10

    :goto_a6
    aget v4, v6, v5

    aput v4, v6, v2

    aput v12, v6, v5

    :goto_ac
    if-ne v1, v2, :cond_bc

    iget v3, v8, Lwe/g;->a:I

    const/4 v4, 0x7

    if-ge v3, v4, :cond_b6

    const/16 v3, 0x9

    goto :goto_b8

    :cond_b6
    const/16 v3, 0xb

    :goto_b8
    iput v3, v8, Lwe/g;->a:I

    goto/16 :goto_167

    :cond_bc
    iget-object v4, v0, Lwe/c;->q:Lwe/c$a;

    invoke-virtual {v4, v1, v3}, Lwe/c$a;->b(II)V

    invoke-virtual {v8}, Lwe/g;->c()V

    goto/16 :goto_167

    :cond_c6
    iget v4, v8, Lwe/g;->a:I

    invoke-virtual {v9, v12, v4, v5}, Lxe/b;->s([SII)V

    iget v4, v0, Lwe/c;->y:I

    sub-int/2addr v4, v13

    invoke-virtual {v8}, Lwe/g;->d()V

    iget-object v8, v0, Lwe/c;->p:Lwe/c$a;

    invoke-virtual {v8, v1, v3}, Lwe/c$a;->b(II)V

    invoke-static {v4}, Lwe/c;->e(I)I

    move-result v3

    const/4 v8, 0x6

    if-ge v1, v8, :cond_e0

    add-int/lit8 v8, v1, -0x2

    goto :goto_e1

    :cond_e0
    const/4 v8, 0x3

    :goto_e1
    iget-object v12, v0, Lwe/a;->j:[[S

    aget-object v8, v12, v8

    invoke-virtual {v9, v8, v3}, Lxe/b;->t([SI)V

    if-lt v3, v13, :cond_10b

    ushr-int/lit8 v8, v3, 0x1

    add-int/lit8 v12, v8, -0x1

    and-int/lit8 v14, v3, 0x1

    or-int/2addr v14, v10

    shl-int v12, v14, v12

    sub-int v12, v4, v12

    const/16 v14, 0xe

    if-ge v3, v14, :cond_10e

    iget-object v7, v0, Lwe/a;->k:[[S

    sub-int/2addr v3, v13

    aget-object v3, v7, v3

    array-length v7, v3

    or-int/2addr v7, v12

    const/4 v8, 0x1

    :cond_101
    and-int/lit8 v12, v7, 0x1

    ushr-int/2addr v7, v2

    invoke-virtual {v9, v3, v8, v12}, Lxe/b;->s([SII)V

    shl-int/2addr v8, v2

    or-int/2addr v8, v12

    if-ne v7, v2, :cond_101

    :cond_10b
    const/16 v17, 0x0

    goto :goto_154

    :cond_10e
    ushr-int/lit8 v3, v12, 0x4

    add-int/lit8 v8, v8, -0x5

    :goto_112
    iget v13, v9, Lxe/b;->b:I

    ushr-int/2addr v13, v2

    iput v13, v9, Lxe/b;->b:I

    iget-wide v14, v9, Lxe/b;->a:J

    add-int/2addr v8, v7

    ushr-int v16, v3, v8

    and-int/lit8 v16, v16, 0x1

    rsub-int/lit8 v16, v16, 0x0

    const/16 v17, 0x0

    and-int v5, v13, v16

    move/from16 v18, v8

    int-to-long v7, v5

    add-long/2addr v14, v7

    iput-wide v14, v9, Lxe/b;->a:J

    const/high16 v5, -0x1000000

    and-int/2addr v5, v13

    if-nez v5, :cond_136

    shl-int/lit8 v5, v13, 0x8

    iput v5, v9, Lxe/b;->b:I

    invoke-virtual {v9}, Lxe/b;->w()V

    :cond_136
    if-nez v18, :cond_14f

    and-int/lit8 v3, v12, 0xf

    iget-object v5, v0, Lwe/a;->l:[S

    array-length v7, v5

    or-int/2addr v3, v7

    const/4 v7, 0x1

    :cond_13f
    and-int/lit8 v8, v3, 0x1

    ushr-int/2addr v3, v2

    invoke-virtual {v9, v5, v7, v8}, Lxe/b;->s([SII)V

    shl-int/2addr v7, v2

    or-int/2addr v7, v8

    if-ne v3, v2, :cond_13f

    iget v3, v0, Lwe/c;->t:I

    sub-int/2addr v3, v2

    iput v3, v0, Lwe/c;->t:I

    goto :goto_154

    :cond_14f
    move/from16 v8, v18

    const/4 v5, 0x0

    const/4 v7, -0x1

    goto :goto_112

    :goto_154
    aget v3, v6, v10

    aput v3, v6, v11

    aget v3, v6, v2

    aput v3, v6, v10

    aget v3, v6, v17

    aput v3, v6, v2

    aput v4, v6, v17

    iget v3, v0, Lwe/c;->s:I

    sub-int/2addr v3, v2

    iput v3, v0, Lwe/c;->s:I

    :goto_167
    iget v3, v0, Lwe/c;->z:I

    sub-int/2addr v3, v1

    iput v3, v0, Lwe/c;->z:I

    iget v3, v0, Lwe/c;->A:I

    add-int/2addr v3, v1

    iput v3, v0, Lwe/c;->A:I

    return v2

    :cond_172
    const/16 v17, 0x0

    return v17
.end method

.method public final f(ILwe/g;I)I
    .registers 8

    iget-object v0, p0, Lwe/a;->d:[[S

    iget v1, p2, Lwe/g;->a:I

    aget-object v0, v0, v1

    aget-short v0, v0, p3

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lxe/b;->u(II)I

    move-result v0

    iget-object v2, p0, Lwe/a;->e:[S

    iget v3, p2, Lwe/g;->a:I

    aget-short v2, v2, v3

    invoke-static {v2, v1}, Lxe/b;->u(II)I

    move-result v1

    add-int/2addr v1, v0

    const/4 v0, 0x0

    invoke-virtual {p0, v1, v0, p2, p3}, Lwe/c;->g(IILwe/g;I)I

    move-result p2

    iget-object v0, p0, Lwe/c;->q:Lwe/c$a;

    iget-object v0, v0, Lwe/c$a;->f:[[I

    aget-object p3, v0, p3

    add-int/lit8 p1, p1, -0x2

    aget p1, p3, p1

    add-int/2addr p1, p2

    return p1
.end method

.method public final g(IILwe/g;I)I
    .registers 8

    const/4 v0, 0x0

    iget-object v1, p0, Lwe/a;->f:[S

    const/4 v2, 0x1

    if-nez p2, :cond_1d

    iget p2, p3, Lwe/g;->a:I

    aget-short p2, v1, p2

    invoke-static {p2, v0}, Lxe/b;->u(II)I

    move-result p2

    iget-object v0, p0, Lwe/a;->i:[[S

    iget p3, p3, Lwe/g;->a:I

    aget-object p3, v0, p3

    aget-short p3, p3, p4

    invoke-static {p3, v2}, Lxe/b;->u(II)I

    move-result p3

    add-int/2addr p3, p2

    add-int/2addr p3, p1

    return p3

    :cond_1d
    iget p4, p3, Lwe/g;->a:I

    aget-short p4, v1, p4

    invoke-static {p4, v2}, Lxe/b;->u(II)I

    move-result p4

    add-int/2addr p4, p1

    iget-object p1, p0, Lwe/a;->g:[S

    if-ne p2, v2, :cond_34

    iget p2, p3, Lwe/g;->a:I

    aget-short p1, p1, p2

    invoke-static {p1, v0}, Lxe/b;->u(II)I

    move-result p1

    add-int/2addr p1, p4

    return p1

    :cond_34
    iget v0, p3, Lwe/g;->a:I

    aget-short p1, p1, v0

    invoke-static {p1, v2}, Lxe/b;->u(II)I

    move-result p1

    iget-object v0, p0, Lwe/a;->h:[S

    iget p3, p3, Lwe/g;->a:I

    aget-short p3, v0, p3

    add-int/lit8 p2, p2, -0x2

    invoke-static {p3, p2}, Lxe/b;->u(II)I

    move-result p2

    add-int/2addr p2, p1

    add-int/2addr p2, p4

    return p2
.end method

.method public final h(IIII)I
    .registers 6

    iget-object v0, p0, Lwe/c;->p:Lwe/c$a;

    iget-object v0, v0, Lwe/c$a;->f:[[I

    aget-object p4, v0, p4

    add-int/lit8 v0, p3, -0x2

    aget p4, p4, v0

    add-int/2addr p4, p1

    const/4 p1, 0x6

    if-ge p3, p1, :cond_f

    goto :goto_10

    :cond_f
    const/4 v0, 0x3

    :goto_10
    const/16 p1, 0x80

    if-ge p2, p1, :cond_1c

    iget-object p1, p0, Lwe/c;->w:[[I

    aget-object p1, p1, v0

    aget p1, p1, p2

    add-int/2addr p4, p1

    return p4

    :cond_1c
    invoke-static {p2}, Lwe/c;->e(I)I

    move-result p1

    iget-object p3, p0, Lwe/c;->v:[[I

    aget-object p3, p3, v0

    aget p1, p3, p1

    and-int/lit8 p2, p2, 0xf

    iget-object p3, p0, Lwe/c;->x:[I

    aget p2, p3, p2

    add-int/2addr p1, p2

    add-int/2addr p1, p4

    return p1
.end method

.method public final i()Lve/f;
    .registers 2

    iget v0, p0, Lwe/c;->z:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lwe/c;->z:I

    iget-object v0, p0, Lwe/c;->n:Lve/e;

    invoke-virtual {v0}, Lve/e;->d()Lve/f;

    move-result-object v0

    return-object v0
.end method

.method public abstract j()I
.end method

.method public final k(I)V
    .registers 3

    iget v0, p0, Lwe/c;->z:I

    add-int/2addr v0, p1

    iput v0, p0, Lwe/c;->z:I

    iget-object v0, p0, Lwe/c;->n:Lve/e;

    invoke-virtual {v0, p1}, Lve/e;->i(I)V

    return-void
.end method

###### Class we.c.a (we.c$a)
.class public final Lwe/c$a;
.super Lwe/a$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field public final e:[I

.field public final f:[[I

.field public final synthetic g:Lwe/c;


# direct methods
.method public constructor <init>(Lwe/c;II)V
    .registers 5

    iput-object p1, p0, Lwe/c$a;->g:Lwe/c;

    invoke-direct {p0}, Lwe/a$a;-><init>()V

    const/4 p1, 0x1

    shl-int p2, p1, p2

    new-array v0, p2, [I

    iput-object v0, p0, Lwe/c$a;->e:[I

    sub-int/2addr p3, p1

    const/16 v0, 0x10

    invoke-static {p3, v0}, Ljava/lang/Math;->max(II)I

    move-result p3

    const/4 v0, 0x2

    new-array v0, v0, [I

    aput p3, v0, p1

    const/4 p1, 0x0

    aput p2, v0, p1

    sget-object p1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {p1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[I

    iput-object p1, p0, Lwe/c$a;->f:[[I

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 5

    invoke-super {p0}, Lwe/a$a;->a()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_5
    iget-object v2, p0, Lwe/c$a;->e:[I

    array-length v3, v2

    if-ge v1, v3, :cond_f

    aput v0, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_f
    return-void
.end method

.method public final b(II)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lwe/c$a;->g:Lwe/c;

    iget-object v0, v0, Lwe/c;->m:Lxe/b;

    add-int/lit8 v1, p1, -0x2

    const/4 v2, 0x0

    iget-object v3, p0, Lwe/a$a;->a:[S

    const/4 v4, 0x1

    const/16 v5, 0x8

    if-ge v1, v5, :cond_19

    invoke-virtual {v0, v3, v2, v2}, Lxe/b;->s([SII)V

    iget-object p1, p0, Lwe/a$a;->b:[[S

    aget-object p1, p1, p2

    invoke-virtual {v0, p1, v1}, Lxe/b;->t([SI)V

    goto :goto_35

    :cond_19
    invoke-virtual {v0, v3, v2, v4}, Lxe/b;->s([SII)V

    add-int/lit8 v1, p1, -0xa

    if-ge v1, v5, :cond_2b

    invoke-virtual {v0, v3, v4, v2}, Lxe/b;->s([SII)V

    iget-object p1, p0, Lwe/a$a;->c:[[S

    aget-object p1, p1, p2

    invoke-virtual {v0, p1, v1}, Lxe/b;->t([SI)V

    goto :goto_35

    :cond_2b
    invoke-virtual {v0, v3, v4, v4}, Lxe/b;->s([SII)V

    add-int/lit8 p1, p1, -0x12

    iget-object v1, p0, Lwe/a$a;->d:[S

    invoke-virtual {v0, v1, p1}, Lxe/b;->t([SI)V

    :goto_35
    iget-object p1, p0, Lwe/c$a;->e:[I

    aget v0, p1, p2

    sub-int/2addr v0, v4

    aput v0, p1, p2

    return-void
.end method

.method public final c()V
    .registers 13

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    iget-object v2, p0, Lwe/c$a;->e:[I

    array-length v3, v2

    if-ge v1, v3, :cond_71

    aget v3, v2, v1

    if-gtz v3, :cond_6e

    const/16 v3, 0x20

    aput v3, v2, v1

    iget-object v2, p0, Lwe/a$a;->a:[S

    aget-short v3, v2, v0

    invoke-static {v3, v0}, Lxe/b;->u(II)I

    move-result v3

    const/4 v4, 0x0

    :goto_18
    const/16 v5, 0x8

    iget-object v6, p0, Lwe/c$a;->f:[[I

    if-ge v4, v5, :cond_2e

    aget-object v5, v6, v1

    iget-object v6, p0, Lwe/a$a;->b:[[S

    aget-object v6, v6, v1

    invoke-static {v6, v4}, Lxe/b;->v([SI)I

    move-result v6

    add-int/2addr v6, v3

    aput v6, v5, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_18

    :cond_2e
    aget-short v3, v2, v0

    const/4 v5, 0x1

    invoke-static {v3, v5}, Lxe/b;->u(II)I

    move-result v3

    aget-short v7, v2, v5

    invoke-static {v7, v0}, Lxe/b;->u(II)I

    move-result v7

    :goto_3b
    const/16 v8, 0x10

    if-ge v4, v8, :cond_53

    aget-object v8, v6, v1

    add-int v9, v3, v7

    iget-object v10, p0, Lwe/a$a;->c:[[S

    aget-object v10, v10, v1

    add-int/lit8 v11, v4, -0x8

    invoke-static {v10, v11}, Lxe/b;->v([SI)I

    move-result v10

    add-int/2addr v10, v9

    aput v10, v8, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_3b

    :cond_53
    aget-short v2, v2, v5

    invoke-static {v2, v5}, Lxe/b;->u(II)I

    move-result v2

    :goto_59
    aget-object v5, v6, v1

    array-length v7, v5

    if-ge v4, v7, :cond_6e

    add-int v7, v3, v2

    add-int/lit8 v8, v4, -0x10

    iget-object v9, p0, Lwe/a$a;->d:[S

    invoke-static {v9, v8}, Lxe/b;->v([SI)I

    move-result v8

    add-int/2addr v8, v7

    aput v8, v5, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_59

    :cond_6e
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_71
    return-void
.end method

###### Class we.c.b (we.c$b)
.class public final Lwe/c$b;
.super Lwe/a$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lwe/c$b$a;
    }
.end annotation


# instance fields
.field public final c:[Lwe/c$b$a;

.field public final synthetic d:Lwe/c;


# direct methods
.method public constructor <init>(Lwe/c;I)V
    .registers 4

    iput-object p1, p0, Lwe/c$b;->d:Lwe/c;

    const/4 p1, 0x0

    invoke-direct {p0, p2, p1}, Lwe/a$b;-><init>(II)V

    const/4 v0, 0x1

    shl-int p2, v0, p2

    new-array p2, p2, [Lwe/c$b$a;

    iput-object p2, p0, Lwe/c$b;->c:[Lwe/c$b$a;

    :goto_d
    iget-object p2, p0, Lwe/c$b;->c:[Lwe/c$b$a;

    array-length v0, p2

    if-ge p1, v0, :cond_1c

    new-instance v0, Lwe/c$b$a;

    invoke-direct {v0, p0}, Lwe/c$b$a;-><init>(Lwe/c$b;)V

    aput-object v0, p2, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_d

    :cond_1c
    return-void
.end method


# virtual methods
.method public final b(IIIILwe/g;)I
    .registers 11

    iget-object v0, p0, Lwe/c$b;->d:Lwe/c;

    iget-object v1, v0, Lwe/a;->d:[[S

    iget v2, p5, Lwe/g;->a:I

    aget-object v1, v1, v2

    iget v0, v0, Lwe/a;->a:I

    and-int/2addr v0, p4

    aget-short v0, v1, v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lxe/b;->u(II)I

    move-result v0

    invoke-virtual {p0, p3, p4}, Lwe/a$b;->a(II)I

    move-result p3

    iget p4, p5, Lwe/g;->a:I

    const/high16 p5, 0x10000

    const/4 v2, 0x7

    const/16 v3, 0x100

    iget-object v4, p0, Lwe/c$b;->c:[Lwe/c$b$a;

    if-ge p4, v2, :cond_38

    aget-object p4, v4, p3

    or-int/2addr p1, v3

    :cond_24
    ushr-int/lit8 p2, p1, 0x8

    ushr-int/lit8 p3, p1, 0x7

    and-int/lit8 p3, p3, 0x1

    iget-object v2, p4, Lwe/a$b$a;->a:[S

    aget-short p2, v2, p2

    invoke-static {p2, p3}, Lxe/b;->u(II)I

    move-result p2

    add-int/2addr v1, p2

    shl-int/lit8 p1, p1, 0x1

    if-lt p1, p5, :cond_24

    goto :goto_58

    :cond_38
    aget-object p3, v4, p3

    or-int/2addr p1, v3

    :cond_3b
    shl-int/lit8 p2, p2, 0x1

    and-int p4, p2, v3

    add-int/2addr p4, v3

    ushr-int/lit8 v2, p1, 0x8

    add-int/2addr p4, v2

    ushr-int/lit8 v2, p1, 0x7

    and-int/lit8 v2, v2, 0x1

    iget-object v4, p3, Lwe/a$b$a;->a:[S

    aget-short p4, v4, p4

    invoke-static {p4, v2}, Lxe/b;->u(II)I

    move-result p4

    add-int/2addr v1, p4

    shl-int/lit8 p1, p1, 0x1

    xor-int p4, p2, p1

    not-int p4, p4

    and-int/2addr v3, p4

    if-lt p1, p5, :cond_3b

    :goto_58
    add-int/2addr v0, v1

    return v0
.end method

###### Class we.c.b.a (we.c$b$a)
.class public final Lwe/c$b$a;
.super Lwe/a$b$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field public final synthetic b:Lwe/c$b;


# direct methods
.method public constructor <init>(Lwe/c$b;)V
    .registers 2

    iput-object p1, p0, Lwe/c$b$a;->b:Lwe/c$b;

    invoke-direct {p0}, Lwe/a$b$a;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lwe/c$b$a;->b:Lwe/c$b;

    iget-object v0, v0, Lwe/c$b;->d:Lwe/c;

    iget-object v1, v0, Lwe/c;->n:Lve/e;

    iget v2, v0, Lwe/c;->z:I

    invoke-virtual {v1, v2}, Lve/e;->b(I)I

    move-result v1

    const/16 v2, 0x100

    or-int/2addr v1, v2

    iget-object v3, v0, Lwe/a;->c:Lwe/g;

    iget v3, v3, Lwe/g;->a:I

    const/high16 v4, 0x10000

    iget-object v5, p0, Lwe/a$b$a;->a:[S

    const/4 v6, 0x7

    if-ge v3, v6, :cond_2a

    :cond_1a
    ushr-int/lit8 v2, v1, 0x8

    ushr-int/lit8 v3, v1, 0x7

    and-int/lit8 v3, v3, 0x1

    iget-object v6, v0, Lwe/c;->m:Lxe/b;

    invoke-virtual {v6, v5, v2, v3}, Lxe/b;->s([SII)V

    shl-int/lit8 v1, v1, 0x1

    if-lt v1, v4, :cond_1a

    goto :goto_53

    :cond_2a
    iget-object v3, v0, Lwe/c;->n:Lve/e;

    iget-object v6, v0, Lwe/a;->b:[I

    const/4 v7, 0x0

    aget v6, v6, v7

    add-int/lit8 v6, v6, 0x1

    iget v7, v0, Lwe/c;->z:I

    add-int/2addr v6, v7

    invoke-virtual {v3, v6}, Lve/e;->b(I)I

    move-result v3

    :cond_3a
    shl-int/lit8 v3, v3, 0x1

    and-int v6, v3, v2

    add-int/2addr v6, v2

    ushr-int/lit8 v7, v1, 0x8

    add-int/2addr v6, v7

    ushr-int/lit8 v7, v1, 0x7

    and-int/lit8 v7, v7, 0x1

    iget-object v8, v0, Lwe/c;->m:Lxe/b;

    invoke-virtual {v8, v5, v6, v7}, Lxe/b;->s([SII)V

    shl-int/lit8 v1, v1, 0x1

    xor-int v6, v3, v1

    not-int v6, v6

    and-int/2addr v2, v6

    if-lt v1, v4, :cond_3a

    :goto_53
    iget-object v0, v0, Lwe/a;->c:Lwe/g;

    invoke-virtual {v0}, Lwe/g;->b()V

    return-void
.end method
