###### Class y.d (y.d)
.class public final Ly/d;
.super Ljava/lang/Object;


# static fields
.field public static q:Z


# instance fields
.field public a:I

.field public b:Z

.field public c:I

.field public final d:Ly/e;

.field public e:I

.field public f:I

.field public g:[Ly/b;

.field public h:Z

.field public i:[Z

.field public j:I

.field public k:I

.field public l:I

.field public final m:Ly/c;

.field public n:[Ly/f;

.field public o:I

.field public p:Ly/b;


# direct methods
.method public constructor <init>()V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x3e8

    iput v0, p0, Ly/d;->a:I

    const/4 v1, 0x0

    iput-boolean v1, p0, Ly/d;->b:Z

    iput v1, p0, Ly/d;->c:I

    const/16 v2, 0x20

    iput v2, p0, Ly/d;->e:I

    iput v2, p0, Ly/d;->f:I

    iput-boolean v1, p0, Ly/d;->h:Z

    new-array v3, v2, [Z

    iput-object v3, p0, Ly/d;->i:[Z

    const/4 v3, 0x1

    iput v3, p0, Ly/d;->j:I

    iput v1, p0, Ly/d;->k:I

    iput v2, p0, Ly/d;->l:I

    new-array v0, v0, [Ly/f;

    iput-object v0, p0, Ly/d;->n:[Ly/f;

    iput v1, p0, Ly/d;->o:I

    new-array v0, v2, [Ly/b;

    iput-object v0, p0, Ly/d;->g:[Ly/b;

    invoke-virtual {p0}, Ly/d;->s()V

    new-instance v0, Ly/c;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v3, Ls0/d;

    invoke-direct {v3}, Ls0/d;-><init>()V

    iput-object v3, v0, Ly/c;->a:Ls0/d;

    new-instance v3, Ls0/d;

    invoke-direct {v3}, Ls0/d;-><init>()V

    iput-object v3, v0, Ly/c;->b:Ls0/d;

    new-array v2, v2, [Ly/f;

    iput-object v2, v0, Ly/c;->c:[Ly/f;

    iput-object v0, p0, Ly/d;->m:Ly/c;

    new-instance v2, Ly/e;

    invoke-direct {v2, v0}, Ly/b;-><init>(Ly/c;)V

    const/16 v3, 0x80

    new-array v4, v3, [Ly/f;

    iput-object v4, v2, Ly/e;->f:[Ly/f;

    new-array v3, v3, [Ly/f;

    iput-object v3, v2, Ly/e;->g:[Ly/f;

    iput v1, v2, Ly/e;->h:I

    new-instance v1, Ly/e$b;

    invoke-direct {v1, v2}, Ly/e$b;-><init>(Ly/e;)V

    iput-object v1, v2, Ly/e;->i:Ly/e$b;

    iput-object v2, p0, Ly/d;->d:Ly/e;

    new-instance v1, Ly/b;

    invoke-direct {v1, v0}, Ly/b;-><init>(Ly/c;)V

    iput-object v1, p0, Ly/d;->p:Ly/b;

    return-void
.end method

.method public static n(Ljava/lang/Object;)I
    .registers 2

    check-cast p0, La0/e;

    iget-object p0, p0, La0/e;->i:Ly/f;

    if-eqz p0, :cond_d

    iget p0, p0, Ly/f;->e:F

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p0, v0

    float-to-int p0, p0

    return p0

    :cond_d
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public final a(Ly/f$a;)Ly/f;
    .registers 7

    iget-object v0, p0, Ly/d;->m:Ly/c;

    iget-object v0, v0, Ly/c;->b:Ls0/d;

    iget v1, v0, Ls0/d;->b:I

    const/4 v2, 0x0

    if-lez v1, :cond_14

    add-int/lit8 v1, v1, -0x1

    iget-object v3, v0, Ls0/d;->a:[Ljava/lang/Object;

    aget-object v4, v3, v1

    aput-object v2, v3, v1

    iput v1, v0, Ls0/d;->b:I

    move-object v2, v4

    :cond_14
    check-cast v2, Ly/f;

    if-nez v2, :cond_20

    new-instance v2, Ly/f;

    invoke-direct {v2, p1}, Ly/f;-><init>(Ly/f$a;)V

    iput-object p1, v2, Ly/f;->i:Ly/f$a;

    goto :goto_25

    :cond_20
    invoke-virtual {v2}, Ly/f;->c()V

    iput-object p1, v2, Ly/f;->i:Ly/f$a;

    :goto_25
    iget p1, p0, Ly/d;->o:I

    iget v0, p0, Ly/d;->a:I

    if-lt p1, v0, :cond_39

    mul-int/lit8 v0, v0, 0x2

    iput v0, p0, Ly/d;->a:I

    iget-object p1, p0, Ly/d;->n:[Ly/f;

    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ly/f;

    iput-object p1, p0, Ly/d;->n:[Ly/f;

    :cond_39
    iget-object p1, p0, Ly/d;->n:[Ly/f;

    iget v0, p0, Ly/d;->o:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Ly/d;->o:I

    aput-object v2, p1, v0

    return-object v2
.end method

.method public final b(Ly/f;Ly/f;IFLy/f;Ly/f;II)V
    .registers 15

    invoke-virtual {p0}, Ly/d;->l()Ly/b;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    if-ne p2, p5, :cond_1b

    iget-object p3, v0, Ly/b;->d:Ly/b$a;

    invoke-interface {p3, p1, v1}, Ly/b$a;->j(Ly/f;F)V

    iget-object p1, v0, Ly/b;->d:Ly/b$a;

    invoke-interface {p1, p6, v1}, Ly/b$a;->j(Ly/f;F)V

    iget-object p1, v0, Ly/b;->d:Ly/b$a;

    const/high16 p3, -0x40000000    # -2.0f

    invoke-interface {p1, p2, p3}, Ly/b$a;->j(Ly/f;F)V

    goto/16 :goto_93

    :cond_1b
    const/high16 v2, 0x3f000000    # 0.5f

    const/high16 v3, -0x40800000    # -1.0f

    cmpl-float v2, p4, v2

    if-nez v2, :cond_41

    iget-object p4, v0, Ly/b;->d:Ly/b$a;

    invoke-interface {p4, p1, v1}, Ly/b$a;->j(Ly/f;F)V

    iget-object p1, v0, Ly/b;->d:Ly/b$a;

    invoke-interface {p1, p2, v3}, Ly/b$a;->j(Ly/f;F)V

    iget-object p1, v0, Ly/b;->d:Ly/b$a;

    invoke-interface {p1, p5, v3}, Ly/b$a;->j(Ly/f;F)V

    iget-object p1, v0, Ly/b;->d:Ly/b$a;

    invoke-interface {p1, p6, v1}, Ly/b$a;->j(Ly/f;F)V

    if-gtz p3, :cond_3b

    if-lez p7, :cond_93

    :cond_3b
    neg-int p1, p3

    add-int/2addr p1, p7

    int-to-float p1, p1

    iput p1, v0, Ly/b;->b:F

    goto :goto_93

    :cond_41
    const/4 v2, 0x0

    cmpg-float v2, p4, v2

    if-gtz v2, :cond_54

    iget-object p4, v0, Ly/b;->d:Ly/b$a;

    invoke-interface {p4, p1, v3}, Ly/b$a;->j(Ly/f;F)V

    iget-object p1, v0, Ly/b;->d:Ly/b$a;

    invoke-interface {p1, p2, v1}, Ly/b$a;->j(Ly/f;F)V

    int-to-float p1, p3

    iput p1, v0, Ly/b;->b:F

    goto :goto_93

    :cond_54
    cmpl-float v2, p4, v1

    if-ltz v2, :cond_67

    iget-object p1, v0, Ly/b;->d:Ly/b$a;

    invoke-interface {p1, p6, v3}, Ly/b$a;->j(Ly/f;F)V

    iget-object p1, v0, Ly/b;->d:Ly/b$a;

    invoke-interface {p1, p5, v1}, Ly/b$a;->j(Ly/f;F)V

    neg-int p1, p7

    int-to-float p1, p1

    iput p1, v0, Ly/b;->b:F

    goto :goto_93

    :cond_67
    iget-object v2, v0, Ly/b;->d:Ly/b$a;

    sub-float v4, v1, p4

    mul-float v5, v4, v1

    invoke-interface {v2, p1, v5}, Ly/b$a;->j(Ly/f;F)V

    iget-object p1, v0, Ly/b;->d:Ly/b$a;

    mul-float v2, v4, v3

    invoke-interface {p1, p2, v2}, Ly/b$a;->j(Ly/f;F)V

    iget-object p1, v0, Ly/b;->d:Ly/b$a;

    mul-float v3, v3, p4

    invoke-interface {p1, p5, v3}, Ly/b$a;->j(Ly/f;F)V

    iget-object p1, v0, Ly/b;->d:Ly/b$a;

    mul-float v1, v1, p4

    invoke-interface {p1, p6, v1}, Ly/b$a;->j(Ly/f;F)V

    if-gtz p3, :cond_89

    if-lez p7, :cond_93

    :cond_89
    neg-int p1, p3

    int-to-float p1, p1

    mul-float p1, p1, v4

    int-to-float p2, p7

    mul-float p2, p2, p4

    add-float/2addr p2, p1

    iput p2, v0, Ly/b;->b:F

    :cond_93
    :goto_93
    const/16 p1, 0x8

    if-eq p8, p1, :cond_9a

    invoke-virtual {v0, p0, p8}, Ly/b;->b(Ly/d;I)V

    :cond_9a
    invoke-virtual {p0, v0}, Ly/d;->c(Ly/b;)V

    return-void
.end method

.method public final c(Ly/b;)V
    .registers 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v0, Ly/d;->k:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    iget v4, v0, Ly/d;->l:I

    if-ge v2, v4, :cond_13

    iget v2, v0, Ly/d;->j:I

    add-int/2addr v2, v3

    iget v4, v0, Ly/d;->f:I

    if-lt v2, v4, :cond_16

    :cond_13
    invoke-virtual {v0}, Ly/d;->o()V

    :cond_16
    iget-boolean v2, v1, Ly/b;->e:Z

    if-nez v2, :cond_1ad

    iget-object v2, v1, Ly/b;->c:Ljava/util/ArrayList;

    iget-object v5, v0, Ly/d;->g:[Ly/b;

    array-length v5, v5

    const/4 v6, -0x1

    if-nez v5, :cond_23

    goto :goto_7d

    :cond_23
    const/4 v5, 0x0

    :goto_24
    if-nez v5, :cond_6d

    iget-object v7, v1, Ly/b;->d:Ly/b$a;

    invoke-interface {v7}, Ly/b$a;->h()I

    move-result v7

    const/4 v8, 0x0

    :goto_2d
    if-ge v8, v7, :cond_44

    iget-object v9, v1, Ly/b;->d:Ly/b$a;

    invoke-interface {v9, v8}, Ly/b$a;->e(I)Ly/f;

    move-result-object v9

    iget v10, v9, Ly/f;->c:I

    if-ne v10, v6, :cond_3e

    iget-boolean v10, v9, Ly/f;->f:Z

    if-nez v10, :cond_3e

    goto :goto_41

    :cond_3e
    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_41
    add-int/lit8 v8, v8, 0x1

    goto :goto_2d

    :cond_44
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-lez v7, :cond_6b

    const/4 v8, 0x0

    :goto_4b
    if-ge v8, v7, :cond_67

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ly/f;

    iget-boolean v10, v9, Ly/f;->f:Z

    if-eqz v10, :cond_5b

    invoke-virtual {v1, v0, v9, v3}, Ly/b;->h(Ly/d;Ly/f;Z)V

    goto :goto_64

    :cond_5b
    iget-object v10, v0, Ly/d;->g:[Ly/b;

    iget v9, v9, Ly/f;->c:I

    aget-object v9, v10, v9

    invoke-virtual {v1, v0, v9, v3}, Ly/b;->i(Ly/d;Ly/b;Z)V

    :goto_64
    add-int/lit8 v8, v8, 0x1

    goto :goto_4b

    :cond_67
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    goto :goto_24

    :cond_6b
    const/4 v5, 0x1

    goto :goto_24

    :cond_6d
    iget-object v2, v1, Ly/b;->a:Ly/f;

    if-eqz v2, :cond_7d

    iget-object v2, v1, Ly/b;->d:Ly/b$a;

    invoke-interface {v2}, Ly/b$a;->h()I

    move-result v2

    if-nez v2, :cond_7d

    iput-boolean v3, v1, Ly/b;->e:Z

    iput-boolean v3, v0, Ly/d;->b:Z

    :cond_7d
    :goto_7d
    invoke-virtual {v1}, Ly/b;->e()Z

    move-result v2

    if-eqz v2, :cond_85

    goto/16 :goto_1b3

    :cond_85
    iget v2, v1, Ly/b;->b:F

    const/4 v5, 0x0

    cmpg-float v7, v2, v5

    if-gez v7, :cond_97

    const/high16 v7, -0x40800000    # -1.0f

    mul-float v2, v2, v7

    iput v2, v1, Ly/b;->b:F

    iget-object v2, v1, Ly/b;->d:Ly/b$a;

    invoke-interface {v2}, Ly/b$a;->f()V

    :cond_97
    iget-object v2, v1, Ly/b;->d:Ly/b$a;

    invoke-interface {v2}, Ly/b$a;->h()I

    move-result v2

    const/4 v7, 0x0

    move-object v9, v7

    move-object v10, v9

    const/4 v8, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_a5
    sget-object v15, Ly/f$a;->a:Ly/f$a;

    if-ge v8, v2, :cond_103

    iget-object v4, v1, Ly/b;->d:Ly/b$a;

    invoke-interface {v4, v8}, Ly/b$a;->i(I)F

    move-result v4

    const/16 v16, 0x0

    iget-object v5, v1, Ly/b;->d:Ly/b$a;

    invoke-interface {v5, v8}, Ly/b$a;->e(I)Ly/f;

    move-result-object v5

    iget-object v6, v5, Ly/f;->i:Ly/f$a;

    if-ne v6, v15, :cond_da

    if-nez v9, :cond_c7

    iget v6, v5, Ly/f;->l:I

    if-gt v6, v3, :cond_c3

    :goto_c1
    const/4 v12, 0x1

    goto :goto_c4

    :cond_c3
    const/4 v12, 0x0

    :goto_c4
    move v11, v4

    move-object v9, v5

    goto :goto_fe

    :cond_c7
    cmpl-float v6, v11, v4

    if-lez v6, :cond_d0

    iget v6, v5, Ly/f;->l:I

    if-gt v6, v3, :cond_c3

    goto :goto_c1

    :cond_d0
    if-nez v12, :cond_fe

    iget v6, v5, Ly/f;->l:I

    if-gt v6, v3, :cond_fe

    move v11, v4

    move-object v9, v5

    const/4 v12, 0x1

    goto :goto_fe

    :cond_da
    if-nez v9, :cond_fe

    cmpg-float v6, v4, v16

    if-gez v6, :cond_fe

    if-nez v10, :cond_ec

    iget v6, v5, Ly/f;->l:I

    if-gt v6, v3, :cond_e8

    :goto_e6
    const/4 v14, 0x1

    goto :goto_e9

    :cond_e8
    const/4 v14, 0x0

    :goto_e9
    move v13, v4

    move-object v10, v5

    goto :goto_fe

    :cond_ec
    cmpl-float v6, v13, v4

    if-lez v6, :cond_f5

    iget v6, v5, Ly/f;->l:I

    if-gt v6, v3, :cond_e8

    goto :goto_e6

    :cond_f5
    if-nez v14, :cond_fe

    iget v6, v5, Ly/f;->l:I

    if-gt v6, v3, :cond_fe

    move v13, v4

    move-object v10, v5

    const/4 v14, 0x1

    :cond_fe
    :goto_fe
    add-int/lit8 v8, v8, 0x1

    const/4 v5, 0x0

    const/4 v6, -0x1

    goto :goto_a5

    :cond_103
    const/16 v16, 0x0

    if-eqz v9, :cond_108

    goto :goto_109

    :cond_108
    move-object v9, v10

    :goto_109
    if-nez v9, :cond_10d

    const/4 v2, 0x1

    goto :goto_111

    :cond_10d
    invoke-virtual {v1, v9}, Ly/b;->g(Ly/f;)V

    const/4 v2, 0x0

    :goto_111
    iget-object v4, v1, Ly/b;->d:Ly/b$a;

    invoke-interface {v4}, Ly/b$a;->h()I

    move-result v4

    if-nez v4, :cond_11b

    iput-boolean v3, v1, Ly/b;->e:Z

    :cond_11b
    if-eqz v2, :cond_19c

    iget v2, v0, Ly/d;->j:I

    add-int/2addr v2, v3

    iget v4, v0, Ly/d;->f:I

    if-lt v2, v4, :cond_127

    invoke-virtual {v0}, Ly/d;->o()V

    :cond_127
    sget-object v2, Ly/f$a;->b:Ly/f$a;

    invoke-virtual {v0, v2}, Ly/d;->a(Ly/f$a;)Ly/f;

    move-result-object v2

    iget v4, v0, Ly/d;->c:I

    add-int/2addr v4, v3

    iput v4, v0, Ly/d;->c:I

    iget v5, v0, Ly/d;->j:I

    add-int/2addr v5, v3

    iput v5, v0, Ly/d;->j:I

    iput v4, v2, Ly/f;->b:I

    iget-object v5, v0, Ly/d;->m:Ly/c;

    iget-object v6, v5, Ly/c;->c:[Ly/f;

    aput-object v2, v6, v4

    iput-object v2, v1, Ly/b;->a:Ly/f;

    iget v4, v0, Ly/d;->k:I

    invoke-virtual/range {p0 .. p1}, Ly/d;->h(Ly/b;)V

    iget v6, v0, Ly/d;->k:I

    add-int/2addr v4, v3

    if-ne v6, v4, :cond_19c

    iget-object v4, v0, Ly/d;->p:Ly/b;

    iput-object v7, v4, Ly/b;->a:Ly/f;

    iget-object v6, v4, Ly/b;->d:Ly/b$a;

    invoke-interface {v6}, Ly/b$a;->clear()V

    const/4 v6, 0x0

    :goto_155
    iget-object v8, v1, Ly/b;->d:Ly/b$a;

    invoke-interface {v8}, Ly/b$a;->h()I

    move-result v8

    if-ge v6, v8, :cond_171

    iget-object v8, v1, Ly/b;->d:Ly/b$a;

    invoke-interface {v8, v6}, Ly/b$a;->e(I)Ly/f;

    move-result-object v8

    iget-object v9, v1, Ly/b;->d:Ly/b$a;

    invoke-interface {v9, v6}, Ly/b$a;->i(I)F

    move-result v9

    iget-object v10, v4, Ly/b;->d:Ly/b$a;

    invoke-interface {v10, v8, v9, v3}, Ly/b$a;->c(Ly/f;FZ)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_155

    :cond_171
    iget-object v4, v0, Ly/d;->p:Ly/b;

    invoke-virtual {v0, v4}, Ly/d;->r(Ly/d$a;)V

    iget v4, v2, Ly/f;->c:I

    const/4 v6, -0x1

    if-ne v4, v6, :cond_19d

    iget-object v4, v1, Ly/b;->a:Ly/f;

    if-ne v4, v2, :cond_188

    invoke-virtual {v1, v7, v2}, Ly/b;->f([ZLy/f;)Ly/f;

    move-result-object v2

    if-eqz v2, :cond_188

    invoke-virtual {v1, v2}, Ly/b;->g(Ly/f;)V

    :cond_188
    iget-boolean v2, v1, Ly/b;->e:Z

    if-nez v2, :cond_191

    iget-object v2, v1, Ly/b;->a:Ly/f;

    invoke-virtual {v2, v0, v1}, Ly/f;->e(Ly/d;Ly/b;)V

    :cond_191
    iget-object v2, v5, Ly/c;->a:Ls0/d;

    invoke-virtual {v2, v1}, Ls0/d;->b(Ly/b;)V

    iget v2, v0, Ly/d;->k:I

    sub-int/2addr v2, v3

    iput v2, v0, Ly/d;->k:I

    goto :goto_19d

    :cond_19c
    const/4 v3, 0x0

    :cond_19d
    :goto_19d
    iget-object v2, v1, Ly/b;->a:Ly/f;

    if-eqz v2, :cond_1b3

    iget-object v2, v2, Ly/f;->i:Ly/f$a;

    if-eq v2, v15, :cond_1ab

    iget v2, v1, Ly/b;->b:F

    cmpg-float v2, v2, v16

    if-ltz v2, :cond_1b3

    :cond_1ab
    move v4, v3

    goto :goto_1ae

    :cond_1ad
    const/4 v4, 0x0

    :goto_1ae
    if-nez v4, :cond_1b3

    invoke-virtual/range {p0 .. p1}, Ly/d;->h(Ly/b;)V

    :cond_1b3
    :goto_1b3
    return-void
.end method

.method public final d(Ly/f;I)V
    .registers 7

    iget v0, p1, Ly/f;->c:I

    const/4 v1, 0x1

    const/4 v2, -0x1

    if-ne v0, v2, :cond_1a

    int-to-float p2, p2

    invoke-virtual {p1, p0, p2}, Ly/f;->d(Ly/d;F)V

    const/4 p1, 0x0

    :goto_b
    iget p2, p0, Ly/d;->c:I

    add-int/2addr p2, v1

    if-ge p1, p2, :cond_19

    iget-object p2, p0, Ly/d;->m:Ly/c;

    iget-object p2, p2, Ly/c;->c:[Ly/f;

    aget-object p2, p2, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    :cond_19
    return-void

    :cond_1a
    if-eq v0, v2, :cond_57

    iget-object v3, p0, Ly/d;->g:[Ly/b;

    aget-object v0, v3, v0

    iget-boolean v3, v0, Ly/b;->e:Z

    if-eqz v3, :cond_28

    int-to-float p1, p2

    iput p1, v0, Ly/b;->b:F

    return-void

    :cond_28
    iget-object v3, v0, Ly/b;->d:Ly/b$a;

    invoke-interface {v3}, Ly/b$a;->h()I

    move-result v3

    if-nez v3, :cond_36

    iput-boolean v1, v0, Ly/b;->e:Z

    int-to-float p1, p2

    iput p1, v0, Ly/b;->b:F

    return-void

    :cond_36
    invoke-virtual {p0}, Ly/d;->l()Ly/b;

    move-result-object v0

    if-gez p2, :cond_49

    mul-int/lit8 p2, p2, -0x1

    int-to-float p2, p2

    iput p2, v0, Ly/b;->b:F

    iget-object p2, v0, Ly/b;->d:Ly/b$a;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-interface {p2, p1, v1}, Ly/b$a;->j(Ly/f;F)V

    goto :goto_53

    :cond_49
    int-to-float p2, p2

    iput p2, v0, Ly/b;->b:F

    iget-object p2, v0, Ly/b;->d:Ly/b$a;

    const/high16 v1, -0x40800000    # -1.0f

    invoke-interface {p2, p1, v1}, Ly/b$a;->j(Ly/f;F)V

    :goto_53
    invoke-virtual {p0, v0}, Ly/d;->c(Ly/b;)V

    return-void

    :cond_57
    invoke-virtual {p0}, Ly/d;->l()Ly/b;

    move-result-object v0

    iput-object p1, v0, Ly/b;->a:Ly/f;

    int-to-float p2, p2

    iput p2, p1, Ly/f;->e:F

    iput p2, v0, Ly/b;->b:F

    iput-boolean v1, v0, Ly/b;->e:Z

    invoke-virtual {p0, v0}, Ly/d;->c(Ly/b;)V

    return-void
.end method

.method public final e(Ly/f;Ly/f;II)V
    .registers 9

    const/16 v0, 0x8

    if-ne p4, v0, :cond_15

    iget-boolean v1, p2, Ly/f;->f:Z

    if-eqz v1, :cond_15

    iget v1, p1, Ly/f;->c:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_15

    iget p2, p2, Ly/f;->e:F

    int-to-float p3, p3

    add-float/2addr p2, p3

    invoke-virtual {p1, p0, p2}, Ly/f;->d(Ly/d;F)V

    return-void

    :cond_15
    invoke-virtual {p0}, Ly/d;->l()Ly/b;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz p3, :cond_24

    if-gez p3, :cond_21

    mul-int/lit8 p3, p3, -0x1

    const/4 v2, 0x1

    :cond_21
    int-to-float p3, p3

    iput p3, v1, Ly/b;->b:F

    :cond_24
    const/high16 p3, 0x3f800000    # 1.0f

    const/high16 v3, -0x40800000    # -1.0f

    if-nez v2, :cond_35

    iget-object v2, v1, Ly/b;->d:Ly/b$a;

    invoke-interface {v2, p1, v3}, Ly/b$a;->j(Ly/f;F)V

    iget-object p1, v1, Ly/b;->d:Ly/b$a;

    invoke-interface {p1, p2, p3}, Ly/b$a;->j(Ly/f;F)V

    goto :goto_3f

    :cond_35
    iget-object v2, v1, Ly/b;->d:Ly/b$a;

    invoke-interface {v2, p1, p3}, Ly/b$a;->j(Ly/f;F)V

    iget-object p1, v1, Ly/b;->d:Ly/b$a;

    invoke-interface {p1, p2, v3}, Ly/b$a;->j(Ly/f;F)V

    :goto_3f
    if-eq p4, v0, :cond_44

    invoke-virtual {v1, p0, p4}, Ly/b;->b(Ly/d;I)V

    :cond_44
    invoke-virtual {p0, v1}, Ly/d;->c(Ly/b;)V

    return-void
.end method

.method public final f(Ly/f;Ly/f;II)V
    .registers 8

    invoke-virtual {p0}, Ly/d;->l()Ly/b;

    move-result-object v0

    invoke-virtual {p0}, Ly/d;->m()Ly/f;

    move-result-object v1

    const/4 v2, 0x0

    iput v2, v1, Ly/f;->d:I

    invoke-virtual {v0, p1, p2, v1, p3}, Ly/b;->c(Ly/f;Ly/f;Ly/f;I)V

    const/16 p1, 0x8

    if-eq p4, p1, :cond_27

    iget-object p1, v0, Ly/b;->d:Ly/b$a;

    invoke-interface {p1, v1}, Ly/b$a;->g(Ly/f;)F

    move-result p1

    const/high16 p2, -0x40800000    # -1.0f

    mul-float p1, p1, p2

    float-to-int p1, p1

    invoke-virtual {p0, p4}, Ly/d;->j(I)Ly/f;

    move-result-object p2

    iget-object p3, v0, Ly/b;->d:Ly/b$a;

    int-to-float p1, p1

    invoke-interface {p3, p2, p1}, Ly/b$a;->j(Ly/f;F)V

    :cond_27
    invoke-virtual {p0, v0}, Ly/d;->c(Ly/b;)V

    return-void
.end method

.method public final g(Ly/f;Ly/f;II)V
    .registers 8

    invoke-virtual {p0}, Ly/d;->l()Ly/b;

    move-result-object v0

    invoke-virtual {p0}, Ly/d;->m()Ly/f;

    move-result-object v1

    const/4 v2, 0x0

    iput v2, v1, Ly/f;->d:I

    invoke-virtual {v0, p1, p2, v1, p3}, Ly/b;->d(Ly/f;Ly/f;Ly/f;I)V

    const/16 p1, 0x8

    if-eq p4, p1, :cond_27

    iget-object p1, v0, Ly/b;->d:Ly/b$a;

    invoke-interface {p1, v1}, Ly/b$a;->g(Ly/f;)F

    move-result p1

    const/high16 p2, -0x40800000    # -1.0f

    mul-float p1, p1, p2

    float-to-int p1, p1

    invoke-virtual {p0, p4}, Ly/d;->j(I)Ly/f;

    move-result-object p2

    iget-object p3, v0, Ly/b;->d:Ly/b$a;

    int-to-float p1, p1

    invoke-interface {p3, p2, p1}, Ly/b$a;->j(Ly/f;F)V

    :cond_27
    invoke-virtual {p0, v0}, Ly/d;->c(Ly/b;)V

    return-void
.end method

.method public final h(Ly/b;)V
    .registers 9

    iget-boolean v0, p1, Ly/b;->e:Z

    if-eqz v0, :cond_c

    iget-object v0, p1, Ly/b;->a:Ly/f;

    iget p1, p1, Ly/b;->b:F

    invoke-virtual {v0, p0, p1}, Ly/f;->d(Ly/d;F)V

    goto :goto_1d

    :cond_c
    iget-object v0, p0, Ly/d;->g:[Ly/b;

    iget v1, p0, Ly/d;->k:I

    aput-object p1, v0, v1

    iget-object v0, p1, Ly/b;->a:Ly/f;

    iput v1, v0, Ly/f;->c:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Ly/d;->k:I

    invoke-virtual {v0, p0, p1}, Ly/f;->e(Ly/d;Ly/b;)V

    :goto_1d
    iget-boolean p1, p0, Ly/d;->b:Z

    if-eqz p1, :cond_7f

    const/4 p1, 0x0

    const/4 v0, 0x0

    :goto_23
    iget v1, p0, Ly/d;->k:I

    if-ge v0, v1, :cond_7d

    iget-object v1, p0, Ly/d;->g:[Ly/b;

    aget-object v1, v1, v0

    if-nez v1, :cond_34

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "WTF"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_34
    iget-object v1, p0, Ly/d;->g:[Ly/b;

    aget-object v1, v1, v0

    if-eqz v1, :cond_7a

    iget-boolean v2, v1, Ly/b;->e:Z

    if-eqz v2, :cond_7a

    iget-object v2, v1, Ly/b;->a:Ly/f;

    iget v3, v1, Ly/b;->b:F

    invoke-virtual {v2, p0, v3}, Ly/f;->d(Ly/d;F)V

    iget-object v2, p0, Ly/d;->m:Ly/c;

    iget-object v2, v2, Ly/c;->a:Ls0/d;

    invoke-virtual {v2, v1}, Ls0/d;->b(Ly/b;)V

    iget-object v1, p0, Ly/d;->g:[Ly/b;

    const/4 v2, 0x0

    aput-object v2, v1, v0

    add-int/lit8 v1, v0, 0x1

    move v3, v1

    :goto_54
    iget v4, p0, Ly/d;->k:I

    if-ge v1, v4, :cond_6e

    iget-object v3, p0, Ly/d;->g:[Ly/b;

    add-int/lit8 v4, v1, -0x1

    aget-object v5, v3, v1

    aput-object v5, v3, v4

    iget-object v3, v5, Ly/b;->a:Ly/f;

    iget v5, v3, Ly/f;->c:I

    if-ne v5, v1, :cond_68

    iput v4, v3, Ly/f;->c:I

    :cond_68
    add-int/lit8 v3, v1, 0x1

    move v6, v3

    move v3, v1

    move v1, v6

    goto :goto_54

    :cond_6e
    if-ge v3, v4, :cond_74

    iget-object v1, p0, Ly/d;->g:[Ly/b;

    aput-object v2, v1, v3

    :cond_74
    add-int/lit8 v4, v4, -0x1

    iput v4, p0, Ly/d;->k:I

    add-int/lit8 v0, v0, -0x1

    :cond_7a
    add-int/lit8 v0, v0, 0x1

    goto :goto_23

    :cond_7d
    iput-boolean p1, p0, Ly/d;->b:Z

    :cond_7f
    return-void
.end method

.method public final i()V
    .registers 4

    const/4 v0, 0x0

    :goto_1
    iget v1, p0, Ly/d;->k:I

    if-ge v0, v1, :cond_12

    iget-object v1, p0, Ly/d;->g:[Ly/b;

    aget-object v1, v1, v0

    iget-object v2, v1, Ly/b;->a:Ly/f;

    iget v1, v1, Ly/b;->b:F

    iput v1, v2, Ly/f;->e:F

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_12
    return-void
.end method

.method public final j(I)Ly/f;
    .registers 6

    iget v0, p0, Ly/d;->j:I

    add-int/lit8 v0, v0, 0x1

    iget v1, p0, Ly/d;->f:I

    if-lt v0, v1, :cond_b

    invoke-virtual {p0}, Ly/d;->o()V

    :cond_b
    sget-object v0, Ly/f$a;->c:Ly/f$a;

    invoke-virtual {p0, v0}, Ly/d;->a(Ly/f$a;)Ly/f;

    move-result-object v0

    iget-object v1, v0, Ly/f;->h:[F

    iget v2, p0, Ly/d;->c:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Ly/d;->c:I

    iget v3, p0, Ly/d;->j:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Ly/d;->j:I

    iput v2, v0, Ly/f;->b:I

    iput p1, v0, Ly/f;->d:I

    iget-object p1, p0, Ly/d;->m:Ly/c;

    iget-object p1, p1, Ly/c;->c:[Ly/f;

    aput-object v0, p1, v2

    iget-object p1, p0, Ly/d;->d:Ly/e;

    iget-object v2, p1, Ly/e;->i:Ly/e$b;

    iput-object v0, v2, Ly/e$b;->a:Ly/f;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([FF)V

    iget v2, v0, Ly/f;->d:I

    const/high16 v3, 0x3f800000    # 1.0f

    aput v3, v1, v2

    invoke-virtual {p1, v0}, Ly/e;->j(Ly/f;)V

    return-object v0
.end method

.method public final k(Ljava/lang/Object;)Ly/f;
    .registers 6

    if-nez p1, :cond_3

    goto :goto_4c

    :cond_3
    iget v0, p0, Ly/d;->j:I

    add-int/lit8 v0, v0, 0x1

    iget v1, p0, Ly/d;->f:I

    if-lt v0, v1, :cond_e

    invoke-virtual {p0}, Ly/d;->o()V

    :cond_e
    instance-of v0, p1, La0/e;

    if-eqz v0, :cond_4c

    check-cast p1, La0/e;

    iget-object v0, p1, La0/e;->i:Ly/f;

    if-nez v0, :cond_1d

    invoke-virtual {p1}, La0/e;->k()V

    iget-object v0, p1, La0/e;->i:Ly/f;

    :cond_1d
    iget p1, v0, Ly/f;->b:I

    const/4 v1, -0x1

    iget-object v2, p0, Ly/d;->m:Ly/c;

    if-eq p1, v1, :cond_30

    iget v3, p0, Ly/d;->c:I

    if-gt p1, v3, :cond_30

    iget-object v3, v2, Ly/c;->c:[Ly/f;

    aget-object v3, v3, p1

    if-nez v3, :cond_2f

    goto :goto_30

    :cond_2f
    return-object v0

    :cond_30
    :goto_30
    if-eq p1, v1, :cond_35

    invoke-virtual {v0}, Ly/f;->c()V

    :cond_35
    iget p1, p0, Ly/d;->c:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Ly/d;->c:I

    iget v1, p0, Ly/d;->j:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Ly/d;->j:I

    iput p1, v0, Ly/f;->b:I

    sget-object v1, Ly/f$a;->a:Ly/f$a;

    iput-object v1, v0, Ly/f;->i:Ly/f$a;

    iget-object v1, v2, Ly/c;->c:[Ly/f;

    aput-object v0, v1, p1

    return-object v0

    :cond_4c
    :goto_4c
    const/4 p1, 0x0

    return-object p1
.end method

.method public final l()Ly/b;
    .registers 7

    iget-object v0, p0, Ly/d;->m:Ly/c;

    iget-object v1, v0, Ly/c;->a:Ls0/d;

    iget v2, v1, Ls0/d;->b:I

    const/4 v3, 0x0

    if-lez v2, :cond_14

    add-int/lit8 v2, v2, -0x1

    iget-object v4, v1, Ls0/d;->a:[Ljava/lang/Object;

    aget-object v5, v4, v2

    aput-object v3, v4, v2

    iput v2, v1, Ls0/d;->b:I

    goto :goto_15

    :cond_14
    move-object v5, v3

    :goto_15
    check-cast v5, Ly/b;

    if-nez v5, :cond_1f

    new-instance v5, Ly/b;

    invoke-direct {v5, v0}, Ly/b;-><init>(Ly/c;)V

    goto :goto_2c

    :cond_1f
    iput-object v3, v5, Ly/b;->a:Ly/f;

    iget-object v0, v5, Ly/b;->d:Ly/b$a;

    invoke-interface {v0}, Ly/b$a;->clear()V

    const/4 v0, 0x0

    iput v0, v5, Ly/b;->b:F

    const/4 v0, 0x0

    iput-boolean v0, v5, Ly/b;->e:Z

    :goto_2c
    return-object v5
.end method

.method public final m()Ly/f;
    .registers 4

    iget v0, p0, Ly/d;->j:I

    add-int/lit8 v0, v0, 0x1

    iget v1, p0, Ly/d;->f:I

    if-lt v0, v1, :cond_b

    invoke-virtual {p0}, Ly/d;->o()V

    :cond_b
    sget-object v0, Ly/f$a;->b:Ly/f$a;

    invoke-virtual {p0, v0}, Ly/d;->a(Ly/f$a;)Ly/f;

    move-result-object v0

    iget v1, p0, Ly/d;->c:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Ly/d;->c:I

    iget v2, p0, Ly/d;->j:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Ly/d;->j:I

    iput v1, v0, Ly/f;->b:I

    iget-object v2, p0, Ly/d;->m:Ly/c;

    iget-object v2, v2, Ly/c;->c:[Ly/f;

    aput-object v0, v2, v1

    return-object v0
.end method

.method public final o()V
    .registers 4

    iget v0, p0, Ly/d;->e:I

    mul-int/lit8 v0, v0, 0x2

    iput v0, p0, Ly/d;->e:I

    iget-object v1, p0, Ly/d;->g:[Ly/b;

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ly/b;

    iput-object v0, p0, Ly/d;->g:[Ly/b;

    iget-object v0, p0, Ly/d;->m:Ly/c;

    iget-object v1, v0, Ly/c;->c:[Ly/f;

    iget v2, p0, Ly/d;->e:I

    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ly/f;

    iput-object v1, v0, Ly/c;->c:[Ly/f;

    iget v0, p0, Ly/d;->e:I

    new-array v1, v0, [Z

    iput-object v1, p0, Ly/d;->i:[Z

    iput v0, p0, Ly/d;->f:I

    iput v0, p0, Ly/d;->l:I

    return-void
.end method

.method public final p()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    iget-object v0, p0, Ly/d;->d:Ly/e;

    invoke-virtual {v0}, Ly/e;->e()Z

    move-result v1

    if-eqz v1, :cond_c

    invoke-virtual {p0}, Ly/d;->i()V

    return-void

    :cond_c
    iget-boolean v1, p0, Ly/d;->h:Z

    if-eqz v1, :cond_28

    const/4 v1, 0x0

    :goto_11
    iget v2, p0, Ly/d;->k:I

    if-ge v1, v2, :cond_24

    iget-object v2, p0, Ly/d;->g:[Ly/b;

    aget-object v2, v2, v1

    iget-boolean v2, v2, Ly/b;->e:Z

    if-nez v2, :cond_21

    invoke-virtual {p0, v0}, Ly/d;->q(Ly/e;)V

    return-void

    :cond_21
    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    :cond_24
    invoke-virtual {p0}, Ly/d;->i()V

    return-void

    :cond_28
    invoke-virtual {p0, v0}, Ly/d;->q(Ly/e;)V

    return-void
.end method

.method public final q(Ly/e;)V
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    const/4 v2, 0x0

    :goto_3
    iget v3, v0, Ly/d;->k:I

    if-ge v2, v3, :cond_b3

    iget-object v3, v0, Ly/d;->g:[Ly/b;

    aget-object v3, v3, v2

    iget-object v4, v3, Ly/b;->a:Ly/f;

    iget-object v4, v4, Ly/f;->i:Ly/f$a;

    sget-object v5, Ly/f$a;->a:Ly/f$a;

    if-ne v4, v5, :cond_15

    goto/16 :goto_af

    :cond_15
    iget v3, v3, Ly/b;->b:F

    const/4 v4, 0x0

    cmpg-float v3, v3, v4

    if-gez v3, :cond_af

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_1e
    if-nez v2, :cond_b3

    const/4 v6, 0x1

    add-int/2addr v3, v6

    const v8, 0x7f7fffff    # Float.MAX_VALUE

    const/4 v9, 0x0

    const/4 v10, -0x1

    const/4 v11, -0x1

    const/4 v12, 0x0

    :goto_29
    iget v13, v0, Ly/d;->k:I

    if-ge v9, v13, :cond_86

    iget-object v13, v0, Ly/d;->g:[Ly/b;

    aget-object v13, v13, v9

    iget-object v14, v13, Ly/b;->a:Ly/f;

    iget-object v14, v14, Ly/f;->i:Ly/f$a;

    if-ne v14, v5, :cond_38

    goto :goto_7f

    :cond_38
    iget-boolean v14, v13, Ly/b;->e:Z

    if-eqz v14, :cond_3d

    goto :goto_7f

    :cond_3d
    iget v14, v13, Ly/b;->b:F

    cmpg-float v14, v14, v4

    if-gez v14, :cond_7f

    iget-object v14, v13, Ly/b;->d:Ly/b$a;

    invoke-interface {v14}, Ly/b$a;->h()I

    move-result v14

    const/4 v15, 0x0

    :goto_4a
    if-ge v15, v14, :cond_7f

    iget-object v1, v13, Ly/b;->d:Ly/b$a;

    invoke-interface {v1, v15}, Ly/b$a;->e(I)Ly/f;

    move-result-object v1

    const/16 v16, 0x0

    iget-object v4, v13, Ly/b;->d:Ly/b$a;

    invoke-interface {v4, v1}, Ly/b$a;->g(Ly/f;)F

    move-result v4

    cmpg-float v17, v4, v16

    if-gtz v17, :cond_5f

    goto :goto_7a

    :cond_5f
    const/4 v6, 0x0

    :goto_60
    const/16 v7, 0x9

    if-ge v6, v7, :cond_7a

    iget-object v7, v1, Ly/f;->g:[F

    aget v7, v7, v6

    div-float/2addr v7, v4

    cmpg-float v18, v7, v8

    if-gez v18, :cond_6f

    if-eq v6, v12, :cond_71

    :cond_6f
    if-le v6, v12, :cond_77

    :cond_71
    iget v8, v1, Ly/f;->b:I

    move v12, v6

    move v11, v8

    move v10, v9

    move v8, v7

    :cond_77
    add-int/lit8 v6, v6, 0x1

    goto :goto_60

    :cond_7a
    :goto_7a
    add-int/lit8 v15, v15, 0x1

    const/4 v4, 0x0

    const/4 v6, 0x1

    goto :goto_4a

    :cond_7f
    :goto_7f
    const/16 v16, 0x0

    add-int/lit8 v9, v9, 0x1

    const/4 v4, 0x0

    const/4 v6, 0x1

    goto :goto_29

    :cond_86
    const/4 v1, -0x1

    const/16 v16, 0x0

    if-eq v10, v1, :cond_a4

    iget-object v4, v0, Ly/d;->g:[Ly/b;

    aget-object v4, v4, v10

    iget-object v6, v4, Ly/b;->a:Ly/f;

    iput v1, v6, Ly/f;->c:I

    iget-object v1, v0, Ly/d;->m:Ly/c;

    iget-object v1, v1, Ly/c;->c:[Ly/f;

    aget-object v1, v1, v11

    invoke-virtual {v4, v1}, Ly/b;->g(Ly/f;)V

    iget-object v1, v4, Ly/b;->a:Ly/f;

    iput v10, v1, Ly/f;->c:I

    invoke-virtual {v1, v0, v4}, Ly/f;->e(Ly/d;Ly/b;)V

    goto :goto_a5

    :cond_a4
    const/4 v2, 0x1

    :goto_a5
    iget v1, v0, Ly/d;->j:I

    div-int/lit8 v1, v1, 0x2

    if-le v3, v1, :cond_ac

    const/4 v2, 0x1

    :cond_ac
    const/4 v4, 0x0

    goto/16 :goto_1e

    :cond_af
    :goto_af
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_3

    :cond_b3
    invoke-virtual/range {p0 .. p1}, Ly/d;->r(Ly/d$a;)V

    invoke-virtual {v0}, Ly/d;->i()V

    return-void
.end method

.method public final r(Ly/d$a;)V
    .registers 13

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    iget v2, p0, Ly/d;->j:I

    if-ge v1, v2, :cond_d

    iget-object v2, p0, Ly/d;->i:[Z

    aput-boolean v0, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_d
    const/4 v1, 0x0

    const/4 v2, 0x0

    :cond_f
    :goto_f
    if-nez v1, :cond_91

    const/4 v3, 0x1

    add-int/2addr v2, v3

    iget v4, p0, Ly/d;->j:I

    mul-int/lit8 v4, v4, 0x2

    if-lt v2, v4, :cond_1b

    goto/16 :goto_91

    :cond_1b
    move-object v4, p1

    check-cast v4, Ly/b;

    iget-object v4, v4, Ly/b;->a:Ly/f;

    if-eqz v4, :cond_28

    iget-object v5, p0, Ly/d;->i:[Z

    iget v4, v4, Ly/f;->b:I

    aput-boolean v3, v5, v4

    :cond_28
    iget-object v4, p0, Ly/d;->i:[Z

    invoke-interface {p1, v4}, Ly/d$a;->a([Z)Ly/f;

    move-result-object v4

    if-eqz v4, :cond_3b

    iget-object v5, p0, Ly/d;->i:[Z

    iget v6, v4, Ly/f;->b:I

    aget-boolean v7, v5, v6

    if-eqz v7, :cond_39

    goto :goto_91

    :cond_39
    aput-boolean v3, v5, v6

    :cond_3b
    if-eqz v4, :cond_8e

    const/4 v3, -0x1

    const v5, 0x7f7fffff    # Float.MAX_VALUE

    const/4 v6, 0x0

    const/4 v7, -0x1

    :goto_43
    iget v8, p0, Ly/d;->k:I

    if-ge v6, v8, :cond_79

    iget-object v8, p0, Ly/d;->g:[Ly/b;

    aget-object v8, v8, v6

    iget-object v9, v8, Ly/b;->a:Ly/f;

    iget-object v9, v9, Ly/f;->i:Ly/f$a;

    sget-object v10, Ly/f$a;->a:Ly/f$a;

    if-ne v9, v10, :cond_54

    goto :goto_76

    :cond_54
    iget-boolean v9, v8, Ly/b;->e:Z

    if-eqz v9, :cond_59

    goto :goto_76

    :cond_59
    iget-object v9, v8, Ly/b;->d:Ly/b$a;

    invoke-interface {v9, v4}, Ly/b$a;->a(Ly/f;)Z

    move-result v9

    if-eqz v9, :cond_76

    iget-object v9, v8, Ly/b;->d:Ly/b$a;

    invoke-interface {v9, v4}, Ly/b$a;->g(Ly/f;)F

    move-result v9

    const/4 v10, 0x0

    cmpg-float v10, v9, v10

    if-gez v10, :cond_76

    iget v8, v8, Ly/b;->b:F

    neg-float v8, v8

    div-float/2addr v8, v9

    cmpg-float v9, v8, v5

    if-gez v9, :cond_76

    move v7, v6

    move v5, v8

    :cond_76
    :goto_76
    add-int/lit8 v6, v6, 0x1

    goto :goto_43

    :cond_79
    if-le v7, v3, :cond_f

    iget-object v5, p0, Ly/d;->g:[Ly/b;

    aget-object v5, v5, v7

    iget-object v6, v5, Ly/b;->a:Ly/f;

    iput v3, v6, Ly/f;->c:I

    invoke-virtual {v5, v4}, Ly/b;->g(Ly/f;)V

    iget-object v3, v5, Ly/b;->a:Ly/f;

    iput v7, v3, Ly/f;->c:I

    invoke-virtual {v3, p0, v5}, Ly/f;->e(Ly/d;Ly/b;)V

    goto :goto_f

    :cond_8e
    const/4 v1, 0x1

    goto/16 :goto_f

    :cond_91
    :goto_91
    return-void
.end method

.method public final s()V
    .registers 4

    const/4 v0, 0x0

    :goto_1
    iget v1, p0, Ly/d;->k:I

    if-ge v0, v1, :cond_1a

    iget-object v1, p0, Ly/d;->g:[Ly/b;

    aget-object v1, v1, v0

    if-eqz v1, :cond_12

    iget-object v2, p0, Ly/d;->m:Ly/c;

    iget-object v2, v2, Ly/c;->a:Ls0/d;

    invoke-virtual {v2, v1}, Ls0/d;->b(Ly/b;)V

    :cond_12
    iget-object v1, p0, Ly/d;->g:[Ly/b;

    const/4 v2, 0x0

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1a
    return-void
.end method

.method public final t()V
    .registers 11

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    iget-object v2, p0, Ly/d;->m:Ly/c;

    iget-object v3, v2, Ly/c;->c:[Ly/f;

    array-length v4, v3

    if-ge v1, v4, :cond_13

    aget-object v2, v3, v1

    if-eqz v2, :cond_10

    invoke-virtual {v2}, Ly/f;->c()V

    :cond_10
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_13
    iget-object v1, v2, Ly/c;->b:Ls0/d;

    iget-object v3, p0, Ly/d;->n:[Ly/f;

    iget v4, p0, Ly/d;->o:I

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    array-length v5, v3

    if-le v4, v5, :cond_20

    array-length v4, v3

    :cond_20
    const/4 v5, 0x0

    :goto_21
    if-ge v5, v4, :cond_35

    aget-object v6, v3, v5

    iget v7, v1, Ls0/d;->b:I

    iget-object v8, v1, Ls0/d;->a:[Ljava/lang/Object;

    array-length v9, v8

    if-ge v7, v9, :cond_32

    aput-object v6, v8, v7

    add-int/lit8 v7, v7, 0x1

    iput v7, v1, Ls0/d;->b:I

    :cond_32
    add-int/lit8 v5, v5, 0x1

    goto :goto_21

    :cond_35
    iput v0, p0, Ly/d;->o:I

    iget-object v1, v2, Ly/c;->c:[Ly/f;

    const/4 v3, 0x0

    invoke-static {v1, v3}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    iput v0, p0, Ly/d;->c:I

    iget-object v1, p0, Ly/d;->d:Ly/e;

    iput v0, v1, Ly/e;->h:I

    const/4 v3, 0x0

    iput v3, v1, Ly/b;->b:F

    const/4 v1, 0x1

    iput v1, p0, Ly/d;->j:I

    const/4 v1, 0x0

    :goto_4a
    iget v3, p0, Ly/d;->k:I

    if-ge v1, v3, :cond_55

    iget-object v3, p0, Ly/d;->g:[Ly/b;

    aget-object v3, v3, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4a

    :cond_55
    invoke-virtual {p0}, Ly/d;->s()V

    iput v0, p0, Ly/d;->k:I

    new-instance v0, Ly/b;

    invoke-direct {v0, v2}, Ly/b;-><init>(Ly/c;)V

    iput-object v0, p0, Ly/d;->p:Ly/b;

    return-void
.end method

###### Class y.d.a (y.d$a)
.class public interface abstract Ly/d$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a([Z)Ly/f;
.end method
