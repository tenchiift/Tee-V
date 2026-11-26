###### Class a0.i (a0.i)
.class public final La0/i;
.super La0/p;


# instance fields
.field public A0:I

.field public B0:I

.field public C0:[La0/d;

.field public D0:[La0/d;

.field public E0:I

.field public F0:Z

.field public G0:Z

.field public H0:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "La0/e;",
            ">;"
        }
    .end annotation
.end field

.field public I0:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "La0/e;",
            ">;"
        }
    .end annotation
.end field

.field public J0:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "La0/e;",
            ">;"
        }
    .end annotation
.end field

.field public K0:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "La0/e;",
            ">;"
        }
    .end annotation
.end field

.field public final L0:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "La0/h;",
            ">;"
        }
    .end annotation
.end field

.field public final M0:Lb0/b$a;

.field public final s0:Lb0/b;

.field public final t0:Lb0/e;

.field public u0:I

.field public v0:Lb0/b$b;

.field public w0:Z

.field public final x0:Ly/d;

.field public y0:I

.field public z0:I


# direct methods
.method public constructor <init>()V
    .registers 5

    invoke-direct {p0}, La0/p;-><init>()V

    new-instance v0, Lb0/b;

    invoke-direct {v0, p0}, Lb0/b;-><init>(La0/i;)V

    iput-object v0, p0, La0/i;->s0:Lb0/b;

    new-instance v0, Lb0/e;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x1

    iput-boolean v1, v0, Lb0/e;->b:Z

    iput-boolean v1, v0, Lb0/e;->c:Z

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lb0/e;->e:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    iput-object v1, v0, Lb0/e;->f:Lb0/b$b;

    new-instance v2, Lb0/b$a;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, v0, Lb0/e;->g:Lb0/b$a;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Lb0/e;->h:Ljava/util/ArrayList;

    iput-object p0, v0, Lb0/e;->a:La0/i;

    iput-object p0, v0, Lb0/e;->d:La0/i;

    iput-object v0, p0, La0/i;->t0:Lb0/e;

    iput-object v1, p0, La0/i;->v0:Lb0/b$b;

    const/4 v0, 0x0

    iput-boolean v0, p0, La0/i;->w0:Z

    new-instance v2, Ly/d;

    invoke-direct {v2}, Ly/d;-><init>()V

    iput-object v2, p0, La0/i;->x0:Ly/d;

    iput v0, p0, La0/i;->A0:I

    iput v0, p0, La0/i;->B0:I

    const/4 v2, 0x4

    new-array v3, v2, [La0/d;

    iput-object v3, p0, La0/i;->C0:[La0/d;

    new-array v2, v2, [La0/d;

    iput-object v2, p0, La0/i;->D0:[La0/d;

    const/16 v2, 0x101

    iput v2, p0, La0/i;->E0:I

    iput-boolean v0, p0, La0/i;->F0:Z

    iput-boolean v0, p0, La0/i;->G0:Z

    iput-object v1, p0, La0/i;->H0:Ljava/lang/ref/WeakReference;

    iput-object v1, p0, La0/i;->I0:Ljava/lang/ref/WeakReference;

    iput-object v1, p0, La0/i;->J0:Ljava/lang/ref/WeakReference;

    iput-object v1, p0, La0/i;->K0:Ljava/lang/ref/WeakReference;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, La0/i;->L0:Ljava/util/HashSet;

    new-instance v0, Lb0/b$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, La0/i;->M0:Lb0/b$a;

    return-void
.end method

.method public static V(La0/h;Lb0/b$b;Lb0/b$a;)V
    .registers 13

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget v0, p0, La0/h;->i0:I

    iget-object v1, p0, La0/h;->t:[I

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eq v0, v2, :cond_115

    instance-of v0, p0, La0/k;

    if-nez v0, :cond_115

    instance-of v0, p0, La0/b;

    if-eqz v0, :cond_16

    goto/16 :goto_115

    :cond_16
    iget-object v0, p0, La0/h;->U:[La0/h$a;

    aget-object v2, v0, v3

    iput-object v2, p2, Lb0/b$a;->a:La0/h$a;

    const/4 v2, 0x1

    aget-object v0, v0, v2

    iput-object v0, p2, Lb0/b$a;->b:La0/h$a;

    invoke-virtual {p0}, La0/h;->q()I

    move-result v0

    iput v0, p2, Lb0/b$a;->c:I

    invoke-virtual {p0}, La0/h;->k()I

    move-result v0

    iput v0, p2, Lb0/b$a;->d:I

    iput-boolean v3, p2, Lb0/b$a;->i:Z

    iput v3, p2, Lb0/b$a;->j:I

    iget-object v0, p2, Lb0/b$a;->a:La0/h$a;

    sget-object v4, La0/h$a;->c:La0/h$a;

    if-ne v0, v4, :cond_39

    const/4 v0, 0x1

    goto :goto_3a

    :cond_39
    const/4 v0, 0x0

    :goto_3a
    iget-object v5, p2, Lb0/b$a;->b:La0/h$a;

    if-ne v5, v4, :cond_40

    const/4 v4, 0x1

    goto :goto_41

    :cond_40
    const/4 v4, 0x0

    :goto_41
    const/4 v5, 0x0

    if-eqz v0, :cond_4c

    iget v6, p0, La0/h;->Y:F

    cmpl-float v6, v6, v5

    if-lez v6, :cond_4c

    const/4 v6, 0x1

    goto :goto_4d

    :cond_4c
    const/4 v6, 0x0

    :goto_4d
    if-eqz v4, :cond_57

    iget v7, p0, La0/h;->Y:F

    cmpl-float v5, v7, v5

    if-lez v5, :cond_57

    const/4 v5, 0x1

    goto :goto_58

    :cond_57
    const/4 v5, 0x0

    :goto_58
    sget-object v7, La0/h$a;->b:La0/h$a;

    sget-object v8, La0/h$a;->a:La0/h$a;

    if-eqz v0, :cond_75

    invoke-virtual {p0, v3}, La0/h;->t(I)Z

    move-result v9

    if-eqz v9, :cond_75

    iget v9, p0, La0/h;->r:I

    if-nez v9, :cond_75

    if-nez v6, :cond_75

    iput-object v7, p2, Lb0/b$a;->a:La0/h$a;

    if-eqz v4, :cond_74

    iget v0, p0, La0/h;->s:I

    if-nez v0, :cond_74

    iput-object v8, p2, Lb0/b$a;->a:La0/h$a;

    :cond_74
    const/4 v0, 0x0

    :cond_75
    if-eqz v4, :cond_8e

    invoke-virtual {p0, v2}, La0/h;->t(I)Z

    move-result v9

    if-eqz v9, :cond_8e

    iget v9, p0, La0/h;->s:I

    if-nez v9, :cond_8e

    if-nez v5, :cond_8e

    iput-object v7, p2, Lb0/b$a;->b:La0/h$a;

    if-eqz v0, :cond_8d

    iget v4, p0, La0/h;->r:I

    if-nez v4, :cond_8d

    iput-object v8, p2, Lb0/b$a;->b:La0/h$a;

    :cond_8d
    const/4 v4, 0x0

    :cond_8e
    invoke-virtual {p0}, La0/h;->A()Z

    move-result v9

    if-eqz v9, :cond_97

    iput-object v8, p2, Lb0/b$a;->a:La0/h$a;

    const/4 v0, 0x0

    :cond_97
    invoke-virtual {p0}, La0/h;->B()Z

    move-result v9

    if-eqz v9, :cond_a0

    iput-object v8, p2, Lb0/b$a;->b:La0/h$a;

    const/4 v4, 0x0

    :cond_a0
    const/4 v9, 0x4

    if-eqz v6, :cond_c7

    aget v6, v1, v3

    if-ne v6, v9, :cond_aa

    iput-object v8, p2, Lb0/b$a;->a:La0/h$a;

    goto :goto_c7

    :cond_aa
    if-nez v4, :cond_c7

    iget-object v4, p2, Lb0/b$a;->b:La0/h$a;

    if-ne v4, v8, :cond_b3

    iget v4, p2, Lb0/b$a;->d:I

    goto :goto_bd

    :cond_b3
    iput-object v7, p2, Lb0/b$a;->a:La0/h$a;

    move-object v4, p1

    check-cast v4, Landroidx/constraintlayout/widget/ConstraintLayout$b;

    invoke-virtual {v4, p0, p2}, Landroidx/constraintlayout/widget/ConstraintLayout$b;->b(La0/h;Lb0/b$a;)V

    iget v4, p2, Lb0/b$a;->f:I

    :goto_bd
    iput-object v8, p2, Lb0/b$a;->a:La0/h$a;

    iget v6, p0, La0/h;->Y:F

    int-to-float v4, v4

    mul-float v6, v6, v4

    float-to-int v4, v6

    iput v4, p2, Lb0/b$a;->c:I

    :cond_c7
    :goto_c7
    if-eqz v5, :cond_fa

    aget v1, v1, v2

    if-ne v1, v9, :cond_d0

    iput-object v8, p2, Lb0/b$a;->b:La0/h$a;

    goto :goto_fa

    :cond_d0
    if-nez v0, :cond_fa

    iget-object v0, p2, Lb0/b$a;->a:La0/h$a;

    if-ne v0, v8, :cond_d9

    iget v0, p2, Lb0/b$a;->c:I

    goto :goto_e3

    :cond_d9
    iput-object v7, p2, Lb0/b$a;->b:La0/h$a;

    move-object v0, p1

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;

    invoke-virtual {v0, p0, p2}, Landroidx/constraintlayout/widget/ConstraintLayout$b;->b(La0/h;Lb0/b$a;)V

    iget v0, p2, Lb0/b$a;->e:I

    :goto_e3
    iput-object v8, p2, Lb0/b$a;->b:La0/h$a;

    iget v1, p0, La0/h;->Z:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_f2

    int-to-float v0, v0

    iget v1, p0, La0/h;->Y:F

    div-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p2, Lb0/b$a;->d:I

    goto :goto_fa

    :cond_f2
    iget v1, p0, La0/h;->Y:F

    int-to-float v0, v0

    mul-float v1, v1, v0

    float-to-int v0, v1

    iput v0, p2, Lb0/b$a;->d:I

    :cond_fa
    :goto_fa
    check-cast p1, Landroidx/constraintlayout/widget/ConstraintLayout$b;

    invoke-virtual {p1, p0, p2}, Landroidx/constraintlayout/widget/ConstraintLayout$b;->b(La0/h;Lb0/b$a;)V

    iget p1, p2, Lb0/b$a;->e:I

    invoke-virtual {p0, p1}, La0/h;->O(I)V

    iget p1, p2, Lb0/b$a;->f:I

    invoke-virtual {p0, p1}, La0/h;->L(I)V

    iget-boolean p1, p2, Lb0/b$a;->h:Z

    iput-boolean p1, p0, La0/h;->E:Z

    iget p1, p2, Lb0/b$a;->g:I

    invoke-virtual {p0, p1}, La0/h;->I(I)V

    iput v3, p2, Lb0/b$a;->j:I

    return-void

    :cond_115
    :goto_115
    iput v3, p2, Lb0/b$a;->e:I

    iput v3, p2, Lb0/b$a;->f:I

    return-void
.end method


# virtual methods
.method public final C()V
    .registers 2

    iget-object v0, p0, La0/i;->x0:Ly/d;

    invoke-virtual {v0}, Ly/d;->t()V

    const/4 v0, 0x0

    iput v0, p0, La0/i;->y0:I

    iput v0, p0, La0/i;->z0:I

    invoke-super {p0}, La0/p;->C()V

    return-void
.end method

.method public final P(ZZ)V
    .registers 6

    invoke-super {p0, p1, p2}, La0/h;->P(ZZ)V

    iget-object v0, p0, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_a
    if-ge v1, v0, :cond_1a

    iget-object v2, p0, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La0/h;

    invoke-virtual {v2, p1, p2}, La0/h;->P(ZZ)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_1a
    return-void
.end method

.method public final R()V
    .registers 34

    move-object/from16 v1, p0

    const/4 v2, 0x0

    iput v2, v1, La0/h;->a0:I

    iput v2, v1, La0/h;->b0:I

    iput-boolean v2, v1, La0/i;->F0:Z

    iput-boolean v2, v1, La0/i;->G0:Z

    iget-object v0, v1, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v1}, La0/h;->q()I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {v1}, La0/h;->k()I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    iget-object v5, v1, La0/h;->U:[La0/h$a;

    const/4 v6, 0x1

    aget-object v7, v5, v6

    aget-object v8, v5, v2

    iget v9, v1, La0/i;->u0:I

    sget-object v10, La0/h$a;->c:La0/h$a;

    iget-object v11, v1, La0/h;->K:La0/e;

    iget-object v12, v1, La0/h;->J:La0/e;

    sget-object v14, La0/h$a;->a:La0/h$a;

    if-nez v9, :cond_265

    iget v9, v1, La0/i;->E0:I

    invoke-static {v9, v6}, La0/m;->b(II)Z

    move-result v9

    if-eqz v9, :cond_265

    iget-object v9, v1, La0/i;->v0:Lb0/b$b;

    aget-object v15, v5, v2

    aget-object v13, v5, v6

    invoke-virtual {v1}, La0/h;->E()V

    iget-object v6, v1, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v2

    move-object/from16 v18, v5

    const/4 v5, 0x0

    :goto_4e
    if-ge v5, v2, :cond_5c

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v19

    check-cast v19, La0/h;

    invoke-virtual/range {v19 .. v19}, La0/h;->E()V

    add-int/lit8 v5, v5, 0x1

    goto :goto_4e

    :cond_5c
    iget-boolean v5, v1, La0/i;->w0:Z

    if-ne v15, v14, :cond_6b

    invoke-virtual {v1}, La0/h;->q()I

    move-result v15

    move/from16 v19, v4

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v15}, La0/h;->J(II)V

    goto :goto_73

    :cond_6b
    move/from16 v19, v4

    const/4 v4, 0x0

    invoke-virtual {v12, v4}, La0/e;->l(I)V

    iput v4, v1, La0/h;->a0:I

    :goto_73
    const/4 v4, 0x0

    const/4 v15, 0x0

    const/16 v20, 0x0

    :goto_77
    const/high16 v21, 0x3f000000    # 0.5f

    if-ge v15, v2, :cond_e3

    invoke-virtual {v6, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v22

    move/from16 v23, v4

    move-object/from16 v4, v22

    check-cast v4, La0/h;

    move/from16 v22, v15

    instance-of v15, v4, La0/k;

    if-eqz v15, :cond_cc

    check-cast v4, La0/k;

    iget v15, v4, La0/k;->v0:I

    move-object/from16 v24, v12

    const/4 v12, 0x1

    if-ne v15, v12, :cond_c9

    iget v12, v4, La0/k;->s0:I

    const/4 v15, -0x1

    if-eq v12, v15, :cond_9d

    invoke-virtual {v4, v12}, La0/k;->R(I)V

    goto :goto_c7

    :cond_9d
    iget v12, v4, La0/k;->t0:I

    if-eq v12, v15, :cond_b2

    invoke-virtual {v1}, La0/h;->A()Z

    move-result v12

    if-eqz v12, :cond_b2

    invoke-virtual {v1}, La0/h;->q()I

    move-result v12

    iget v15, v4, La0/k;->t0:I

    sub-int/2addr v12, v15

    invoke-virtual {v4, v12}, La0/k;->R(I)V

    goto :goto_c7

    :cond_b2
    invoke-virtual {v1}, La0/h;->A()Z

    move-result v12

    if-eqz v12, :cond_c7

    iget v12, v4, La0/k;->r0:F

    invoke-virtual {v1}, La0/h;->q()I

    move-result v15

    int-to-float v15, v15

    mul-float v12, v12, v15

    add-float v12, v12, v21

    float-to-int v12, v12

    invoke-virtual {v4, v12}, La0/k;->R(I)V

    :cond_c7
    :goto_c7
    const/16 v23, 0x1

    :cond_c9
    move/from16 v4, v23

    goto :goto_de

    :cond_cc
    move-object/from16 v24, v12

    instance-of v12, v4, La0/b;

    if-eqz v12, :cond_c9

    check-cast v4, La0/b;

    invoke-virtual {v4}, La0/b;->U()I

    move-result v4

    if-nez v4, :cond_c9

    move/from16 v4, v23

    const/16 v20, 0x1

    :goto_de
    add-int/lit8 v15, v22, 0x1

    move-object/from16 v12, v24

    goto :goto_77

    :cond_e3
    move/from16 v23, v4

    move-object/from16 v24, v12

    if-eqz v23, :cond_10d

    const/4 v4, 0x0

    :goto_ea
    if-ge v4, v2, :cond_10d

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, La0/h;

    instance-of v15, v12, La0/k;

    if-eqz v15, :cond_106

    check-cast v12, La0/k;

    iget v15, v12, La0/k;->v0:I

    move/from16 v22, v4

    const/4 v4, 0x1

    if-ne v15, v4, :cond_104

    const/4 v4, 0x0

    invoke-static {v4, v12, v9, v5}, Lb0/h;->b(ILa0/h;Lb0/b$b;Z)V

    goto :goto_109

    :cond_104
    :goto_104
    const/4 v4, 0x0

    goto :goto_109

    :cond_106
    move/from16 v22, v4

    goto :goto_104

    :goto_109
    add-int/lit8 v12, v22, 0x1

    move v4, v12

    goto :goto_ea

    :cond_10d
    const/4 v4, 0x0

    invoke-static {v4, v1, v9, v5}, Lb0/h;->b(ILa0/h;Lb0/b$b;Z)V

    if-eqz v20, :cond_135

    const/4 v4, 0x0

    :goto_114
    if-ge v4, v2, :cond_135

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, La0/h;

    instance-of v15, v12, La0/b;

    if-eqz v15, :cond_132

    check-cast v12, La0/b;

    invoke-virtual {v12}, La0/b;->U()I

    move-result v15

    if-nez v15, :cond_132

    invoke-virtual {v12}, La0/b;->T()Z

    move-result v15

    if-eqz v15, :cond_132

    const/4 v15, 0x1

    invoke-static {v15, v12, v9, v5}, Lb0/h;->b(ILa0/h;Lb0/b$b;Z)V

    :cond_132
    add-int/lit8 v4, v4, 0x1

    goto :goto_114

    :cond_135
    if-ne v13, v14, :cond_140

    invoke-virtual {v1}, La0/h;->k()I

    move-result v4

    const/4 v12, 0x0

    invoke-virtual {v1, v12, v4}, La0/h;->K(II)V

    goto :goto_146

    :cond_140
    const/4 v12, 0x0

    invoke-virtual {v11, v12}, La0/e;->l(I)V

    iput v12, v1, La0/h;->b0:I

    :goto_146
    const/4 v4, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_149
    if-ge v4, v2, :cond_1a3

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, La0/h;

    move/from16 v20, v4

    instance-of v4, v15, La0/k;

    if-eqz v4, :cond_192

    check-cast v15, La0/k;

    iget v4, v15, La0/k;->v0:I

    if-nez v4, :cond_1a0

    iget v4, v15, La0/k;->s0:I

    const/4 v12, -0x1

    if-eq v4, v12, :cond_166

    invoke-virtual {v15, v4}, La0/k;->R(I)V

    goto :goto_190

    :cond_166
    iget v4, v15, La0/k;->t0:I

    if-eq v4, v12, :cond_17b

    invoke-virtual {v1}, La0/h;->B()Z

    move-result v4

    if-eqz v4, :cond_17b

    invoke-virtual {v1}, La0/h;->k()I

    move-result v4

    iget v12, v15, La0/k;->t0:I

    sub-int/2addr v4, v12

    invoke-virtual {v15, v4}, La0/k;->R(I)V

    goto :goto_190

    :cond_17b
    invoke-virtual {v1}, La0/h;->B()Z

    move-result v4

    if-eqz v4, :cond_190

    iget v4, v15, La0/k;->r0:F

    invoke-virtual {v1}, La0/h;->k()I

    move-result v12

    int-to-float v12, v12

    mul-float v4, v4, v12

    add-float v4, v4, v21

    float-to-int v4, v4

    invoke-virtual {v15, v4}, La0/k;->R(I)V

    :cond_190
    :goto_190
    const/4 v12, 0x1

    goto :goto_1a0

    :cond_192
    instance-of v4, v15, La0/b;

    if-eqz v4, :cond_1a0

    check-cast v15, La0/b;

    invoke-virtual {v15}, La0/b;->U()I

    move-result v4

    const/4 v15, 0x1

    if-ne v4, v15, :cond_1a0

    const/4 v13, 0x1

    :cond_1a0
    :goto_1a0
    add-int/lit8 v4, v20, 0x1

    goto :goto_149

    :cond_1a3
    if-eqz v12, :cond_1bf

    const/4 v4, 0x0

    :goto_1a6
    if-ge v4, v2, :cond_1bf

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, La0/h;

    instance-of v15, v12, La0/k;

    if-eqz v15, :cond_1bc

    check-cast v12, La0/k;

    iget v15, v12, La0/k;->v0:I

    if-nez v15, :cond_1bc

    const/4 v15, 0x1

    invoke-static {v15, v12, v9}, Lb0/h;->g(ILa0/h;Lb0/b$b;)V

    :cond_1bc
    add-int/lit8 v4, v4, 0x1

    goto :goto_1a6

    :cond_1bf
    const/4 v4, 0x0

    invoke-static {v4, v1, v9}, Lb0/h;->g(ILa0/h;Lb0/b$b;)V

    if-eqz v13, :cond_1e7

    const/4 v4, 0x0

    :goto_1c6
    if-ge v4, v2, :cond_1e7

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, La0/h;

    instance-of v13, v12, La0/b;

    if-eqz v13, :cond_1e4

    check-cast v12, La0/b;

    invoke-virtual {v12}, La0/b;->U()I

    move-result v13

    const/4 v15, 0x1

    if-ne v13, v15, :cond_1e4

    invoke-virtual {v12}, La0/b;->T()Z

    move-result v13

    if-eqz v13, :cond_1e4

    invoke-static {v15, v12, v9}, Lb0/h;->g(ILa0/h;Lb0/b$b;)V

    :cond_1e4
    add-int/lit8 v4, v4, 0x1

    goto :goto_1c6

    :cond_1e7
    const/4 v4, 0x0

    :goto_1e8
    if-ge v4, v2, :cond_220

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, La0/h;

    invoke-virtual {v12}, La0/h;->z()Z

    move-result v13

    if-eqz v13, :cond_21d

    invoke-static {v12}, Lb0/h;->a(La0/h;)Z

    move-result v13

    if-eqz v13, :cond_21d

    sget-object v13, Lb0/h;->a:Lb0/b$a;

    invoke-static {v12, v9, v13}, La0/i;->V(La0/h;Lb0/b$b;Lb0/b$a;)V

    instance-of v13, v12, La0/k;

    if-eqz v13, :cond_216

    move-object v13, v12

    check-cast v13, La0/k;

    iget v13, v13, La0/k;->v0:I

    if-nez v13, :cond_211

    const/4 v13, 0x0

    invoke-static {v13, v12, v9}, Lb0/h;->g(ILa0/h;Lb0/b$b;)V

    goto :goto_21d

    :cond_211
    const/4 v13, 0x0

    invoke-static {v13, v12, v9, v5}, Lb0/h;->b(ILa0/h;Lb0/b$b;Z)V

    goto :goto_21d

    :cond_216
    const/4 v13, 0x0

    invoke-static {v13, v12, v9, v5}, Lb0/h;->b(ILa0/h;Lb0/b$b;Z)V

    invoke-static {v13, v12, v9}, Lb0/h;->g(ILa0/h;Lb0/b$b;)V

    :cond_21d
    :goto_21d
    add-int/lit8 v4, v4, 0x1

    goto :goto_1e8

    :cond_220
    const/4 v2, 0x0

    :goto_221
    if-ge v2, v3, :cond_26b

    iget-object v4, v1, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La0/h;

    invoke-virtual {v4}, La0/h;->z()Z

    move-result v5

    if-eqz v5, :cond_262

    instance-of v5, v4, La0/k;

    if-nez v5, :cond_262

    instance-of v5, v4, La0/b;

    if-nez v5, :cond_262

    instance-of v5, v4, La0/o;

    if-nez v5, :cond_262

    iget-boolean v5, v4, La0/h;->G:Z

    if-nez v5, :cond_262

    const/4 v12, 0x0

    invoke-virtual {v4, v12}, La0/h;->j(I)La0/h$a;

    move-result-object v5

    const/4 v15, 0x1

    invoke-virtual {v4, v15}, La0/h;->j(I)La0/h$a;

    move-result-object v6

    if-ne v5, v10, :cond_258

    iget v5, v4, La0/h;->r:I

    if-eq v5, v15, :cond_258

    if-ne v6, v10, :cond_258

    iget v5, v4, La0/h;->s:I

    if-eq v5, v15, :cond_258

    goto :goto_262

    :cond_258
    new-instance v5, Lb0/b$a;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    iget-object v6, v1, La0/i;->v0:Lb0/b$b;

    invoke-static {v4, v6, v5}, La0/i;->V(La0/h;Lb0/b$b;Lb0/b$a;)V

    :cond_262
    :goto_262
    add-int/lit8 v2, v2, 0x1

    goto :goto_221

    :cond_265
    move/from16 v19, v4

    move-object/from16 v18, v5

    move-object/from16 v24, v12

    :cond_26b
    const/4 v2, 0x2

    sget-object v5, La0/h$a;->b:La0/h$a;

    iget-object v6, v1, La0/i;->x0:Ly/d;

    if-le v3, v2, :cond_277

    if-eq v8, v5, :cond_285

    if-ne v7, v5, :cond_277

    goto :goto_285

    :cond_277
    move v4, v0

    move/from16 v26, v3

    move-object v3, v5

    move-object v2, v8

    move-object/from16 v23, v11

    move-object v5, v14

    move-object v8, v6

    move-object v6, v7

    move/from16 v7, v19

    goto/16 :goto_67b

    :cond_285
    :goto_285
    iget v9, v1, La0/i;->E0:I

    const/16 v12, 0x400

    invoke-static {v9, v12}, La0/m;->b(II)Z

    move-result v9

    if-eqz v9, :cond_277

    iget-object v9, v1, La0/i;->v0:Lb0/b$b;

    iget-object v12, v1, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v13

    const/4 v15, 0x0

    :goto_298
    if-ge v15, v13, :cond_2d6

    invoke-virtual {v12, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v20

    move-object/from16 v2, v20

    check-cast v2, La0/h;

    const/16 v17, 0x0

    aget-object v4, v18, v17

    move/from16 v22, v15

    const/16 v16, 0x1

    aget-object v15, v18, v16

    move-object/from16 v23, v11

    iget-object v11, v2, La0/h;->U:[La0/h$a;

    move-object/from16 v25, v11

    aget-object v11, v25, v17

    move/from16 v26, v3

    aget-object v3, v25, v16

    invoke-static {v4, v15, v11, v3}, Lb0/i;->b(La0/h$a;La0/h$a;La0/h$a;La0/h$a;)Z

    move-result v3

    if-nez v3, :cond_2c9

    :goto_2be
    move/from16 v25, v0

    move-object v3, v5

    move-object/from16 v22, v7

    move-object/from16 v27, v8

    move-object v5, v14

    move-object v8, v6

    goto/16 :goto_635

    :cond_2c9
    instance-of v2, v2, La0/j;

    if-eqz v2, :cond_2ce

    goto :goto_2be

    :cond_2ce
    add-int/lit8 v15, v22, 0x1

    move-object/from16 v11, v23

    move/from16 v3, v26

    const/4 v2, 0x2

    goto :goto_298

    :cond_2d6
    move/from16 v26, v3

    move-object/from16 v23, v11

    move/from16 v25, v0

    move-object/from16 v22, v7

    const/4 v0, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v11, 0x0

    const/4 v15, 0x0

    :goto_2e5
    if-ge v2, v13, :cond_3c6

    invoke-virtual {v12, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v27

    move/from16 v28, v2

    move-object/from16 v2, v27

    check-cast v2, La0/h;

    move-object/from16 v27, v8

    const/16 v17, 0x0

    aget-object v8, v18, v17

    move-object/from16 v29, v14

    const/16 v16, 0x1

    aget-object v14, v18, v16

    move-object/from16 v30, v6

    iget-object v6, v2, La0/h;->U:[La0/h$a;

    move-object/from16 v31, v6

    aget-object v6, v31, v17

    move-object/from16 v32, v5

    aget-object v5, v31, v16

    invoke-static {v8, v14, v6, v5}, Lb0/i;->b(La0/h$a;La0/h$a;La0/h$a;La0/h$a;)Z

    move-result v5

    if-nez v5, :cond_314

    iget-object v5, v1, La0/i;->M0:Lb0/b$a;

    invoke-static {v2, v9, v5}, La0/i;->V(La0/h;Lb0/b$b;Lb0/b$a;)V

    :cond_314
    instance-of v5, v2, La0/k;

    if-eqz v5, :cond_338

    move-object v6, v2

    check-cast v6, La0/k;

    iget v8, v6, La0/k;->v0:I

    if-nez v8, :cond_329

    if-nez v11, :cond_326

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    :cond_326
    invoke-virtual {v11, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_329
    iget v8, v6, La0/k;->v0:I

    const/4 v14, 0x1

    if-ne v8, v14, :cond_338

    if-nez v3, :cond_335

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    :cond_335
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_338
    instance-of v6, v2, La0/l;

    if-eqz v6, :cond_37c

    instance-of v6, v2, La0/b;

    if-eqz v6, :cond_365

    move-object v6, v2

    check-cast v6, La0/b;

    invoke-virtual {v6}, La0/b;->U()I

    move-result v8

    if-nez v8, :cond_353

    if-nez v4, :cond_350

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    :cond_350
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_353
    invoke-virtual {v6}, La0/b;->U()I

    move-result v8

    const/4 v14, 0x1

    if-ne v8, v14, :cond_37c

    if-nez v15, :cond_361

    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    :cond_361
    invoke-virtual {v15, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_37c

    :cond_365
    move-object v6, v2

    check-cast v6, La0/l;

    if-nez v4, :cond_36f

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    :cond_36f
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-nez v15, :cond_379

    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    :cond_379
    invoke-virtual {v15, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_37c
    :goto_37c
    iget-object v6, v2, La0/h;->J:La0/e;

    iget-object v6, v6, La0/e;->f:La0/e;

    if-nez v6, :cond_398

    iget-object v6, v2, La0/h;->L:La0/e;

    iget-object v6, v6, La0/e;->f:La0/e;

    if-nez v6, :cond_398

    if-nez v5, :cond_398

    instance-of v6, v2, La0/b;

    if-nez v6, :cond_398

    if-nez v7, :cond_395

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    :cond_395
    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_398
    iget-object v6, v2, La0/h;->K:La0/e;

    iget-object v6, v6, La0/e;->f:La0/e;

    if-nez v6, :cond_3ba

    iget-object v6, v2, La0/h;->M:La0/e;

    iget-object v6, v6, La0/e;->f:La0/e;

    if-nez v6, :cond_3ba

    iget-object v6, v2, La0/h;->N:La0/e;

    iget-object v6, v6, La0/e;->f:La0/e;

    if-nez v6, :cond_3ba

    if-nez v5, :cond_3ba

    instance-of v5, v2, La0/b;

    if-nez v5, :cond_3ba

    if-nez v0, :cond_3b7

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :cond_3b7
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3ba
    add-int/lit8 v2, v28, 0x1

    move-object/from16 v8, v27

    move-object/from16 v14, v29

    move-object/from16 v6, v30

    move-object/from16 v5, v32

    goto/16 :goto_2e5

    :cond_3c6
    move-object/from16 v32, v5

    move-object/from16 v30, v6

    move-object/from16 v27, v8

    move-object/from16 v29, v14

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    if-eqz v3, :cond_3ea

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x0

    :goto_3da
    if-ge v6, v5, :cond_3ea

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v6, v6, 0x1

    check-cast v8, La0/k;

    const/4 v9, 0x0

    const/4 v14, 0x0

    invoke-static {v8, v14, v2, v9}, Lb0/i;->a(La0/h;ILjava/util/ArrayList;Lb0/o;)Lb0/o;

    goto :goto_3da

    :cond_3ea
    if-eqz v4, :cond_408

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v5, 0x0

    :goto_3f1
    if-ge v5, v3, :cond_408

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, La0/l;

    const/4 v9, 0x0

    const/4 v14, 0x0

    invoke-static {v6, v14, v2, v9}, Lb0/i;->a(La0/h;ILjava/util/ArrayList;Lb0/o;)Lb0/o;

    move-result-object v8

    invoke-virtual {v6, v14, v8, v2}, La0/l;->R(ILb0/o;Ljava/util/ArrayList;)V

    invoke-virtual {v8, v2}, Lb0/o;->a(Ljava/util/ArrayList;)V

    goto :goto_3f1

    :cond_408
    sget-object v3, La0/e$a;->a:La0/e$a;

    invoke-virtual {v1, v3}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v3

    iget-object v3, v3, La0/e;->a:Ljava/util/HashSet;

    if-eqz v3, :cond_42a

    invoke-virtual {v3}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_416
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_42a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La0/e;

    iget-object v4, v4, La0/e;->d:La0/h;

    const/4 v9, 0x0

    const/4 v14, 0x0

    invoke-static {v4, v14, v2, v9}, Lb0/i;->a(La0/h;ILjava/util/ArrayList;Lb0/o;)Lb0/o;

    goto :goto_416

    :cond_42a
    sget-object v3, La0/e$a;->c:La0/e$a;

    invoke-virtual {v1, v3}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v3

    iget-object v3, v3, La0/e;->a:Ljava/util/HashSet;

    if-eqz v3, :cond_44c

    invoke-virtual {v3}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_438
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_44c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La0/e;

    iget-object v4, v4, La0/e;->d:La0/h;

    const/4 v9, 0x0

    const/4 v14, 0x0

    invoke-static {v4, v14, v2, v9}, Lb0/i;->a(La0/h;ILjava/util/ArrayList;Lb0/o;)Lb0/o;

    goto :goto_438

    :cond_44c
    sget-object v3, La0/e$a;->f:La0/e$a;

    invoke-virtual {v1, v3}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v4

    iget-object v4, v4, La0/e;->a:Ljava/util/HashSet;

    if-eqz v4, :cond_46e

    invoke-virtual {v4}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_45a
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_46e

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, La0/e;

    iget-object v5, v5, La0/e;->d:La0/h;

    const/4 v9, 0x0

    const/4 v14, 0x0

    invoke-static {v5, v14, v2, v9}, Lb0/i;->a(La0/h;ILjava/util/ArrayList;Lb0/o;)Lb0/o;

    goto :goto_45a

    :cond_46e
    if-eqz v7, :cond_485

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_475
    if-ge v5, v4, :cond_485

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, La0/h;

    const/4 v9, 0x0

    const/4 v14, 0x0

    invoke-static {v6, v14, v2, v9}, Lb0/i;->a(La0/h;ILjava/util/ArrayList;Lb0/o;)Lb0/o;

    goto :goto_475

    :cond_485
    if-eqz v11, :cond_49c

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_48c
    if-ge v5, v4, :cond_49c

    invoke-virtual {v11, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, La0/k;

    const/4 v9, 0x0

    const/4 v14, 0x1

    invoke-static {v6, v14, v2, v9}, Lb0/i;->a(La0/h;ILjava/util/ArrayList;Lb0/o;)Lb0/o;

    goto :goto_48c

    :cond_49c
    if-eqz v15, :cond_4ba

    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_4a3
    if-ge v5, v4, :cond_4ba

    invoke-virtual {v15, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, La0/l;

    const/4 v9, 0x0

    const/4 v14, 0x1

    invoke-static {v6, v14, v2, v9}, Lb0/i;->a(La0/h;ILjava/util/ArrayList;Lb0/o;)Lb0/o;

    move-result-object v7

    invoke-virtual {v6, v14, v7, v2}, La0/l;->R(ILb0/o;Ljava/util/ArrayList;)V

    invoke-virtual {v7, v2}, Lb0/o;->a(Ljava/util/ArrayList;)V

    goto :goto_4a3

    :cond_4ba
    sget-object v4, La0/e$a;->b:La0/e$a;

    invoke-virtual {v1, v4}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v4

    iget-object v4, v4, La0/e;->a:Ljava/util/HashSet;

    if-eqz v4, :cond_4dc

    invoke-virtual {v4}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_4c8
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4dc

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, La0/e;

    iget-object v5, v5, La0/e;->d:La0/h;

    const/4 v9, 0x0

    const/4 v15, 0x1

    invoke-static {v5, v15, v2, v9}, Lb0/i;->a(La0/h;ILjava/util/ArrayList;Lb0/o;)Lb0/o;

    goto :goto_4c8

    :cond_4dc
    sget-object v4, La0/e$a;->e:La0/e$a;

    invoke-virtual {v1, v4}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v4

    iget-object v4, v4, La0/e;->a:Ljava/util/HashSet;

    if-eqz v4, :cond_4fe

    invoke-virtual {v4}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_4ea
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4fe

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, La0/e;

    iget-object v5, v5, La0/e;->d:La0/h;

    const/4 v9, 0x0

    const/4 v15, 0x1

    invoke-static {v5, v15, v2, v9}, Lb0/i;->a(La0/h;ILjava/util/ArrayList;Lb0/o;)Lb0/o;

    goto :goto_4ea

    :cond_4fe
    sget-object v4, La0/e$a;->d:La0/e$a;

    invoke-virtual {v1, v4}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v4

    iget-object v4, v4, La0/e;->a:Ljava/util/HashSet;

    if-eqz v4, :cond_520

    invoke-virtual {v4}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_50c
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_520

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, La0/e;

    iget-object v5, v5, La0/e;->d:La0/h;

    const/4 v9, 0x0

    const/4 v15, 0x1

    invoke-static {v5, v15, v2, v9}, Lb0/i;->a(La0/h;ILjava/util/ArrayList;Lb0/o;)Lb0/o;

    goto :goto_50c

    :cond_520
    invoke-virtual {v1, v3}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v3

    iget-object v3, v3, La0/e;->a:Ljava/util/HashSet;

    if-eqz v3, :cond_540

    invoke-virtual {v3}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_52c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_540

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La0/e;

    iget-object v4, v4, La0/e;->d:La0/h;

    const/4 v9, 0x0

    const/4 v15, 0x1

    invoke-static {v4, v15, v2, v9}, Lb0/i;->a(La0/h;ILjava/util/ArrayList;Lb0/o;)Lb0/o;

    goto :goto_52c

    :cond_540
    if-eqz v0, :cond_557

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_547
    if-ge v4, v3, :cond_557

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, La0/h;

    const/4 v9, 0x0

    const/4 v15, 0x1

    invoke-static {v5, v15, v2, v9}, Lb0/i;->a(La0/h;ILjava/util/ArrayList;Lb0/o;)Lb0/o;

    goto :goto_547

    :cond_557
    const/4 v15, 0x1

    const/4 v0, 0x0

    :goto_559
    if-ge v0, v13, :cond_5af

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La0/h;

    iget-object v4, v3, La0/h;->U:[La0/h$a;

    const/16 v17, 0x0

    aget-object v5, v4, v17

    if-ne v5, v10, :cond_5ab

    aget-object v4, v4, v15

    if-ne v4, v10, :cond_5ab

    iget v4, v3, La0/h;->p0:I

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x0

    :goto_574
    if-ge v6, v5, :cond_584

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lb0/o;

    iget v8, v7, Lb0/o;->b:I

    if-ne v4, v8, :cond_581

    goto :goto_585

    :cond_581
    add-int/lit8 v6, v6, 0x1

    goto :goto_574

    :cond_584
    const/4 v7, 0x0

    :goto_585
    iget v3, v3, La0/h;->q0:I

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_58c
    if-ge v5, v4, :cond_59c

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lb0/o;

    iget v8, v6, Lb0/o;->b:I

    if-ne v3, v8, :cond_599

    goto :goto_59d

    :cond_599
    add-int/lit8 v5, v5, 0x1

    goto :goto_58c

    :cond_59c
    const/4 v6, 0x0

    :goto_59d
    if-eqz v7, :cond_5ab

    if-eqz v6, :cond_5ab

    const/4 v14, 0x0

    invoke-virtual {v7, v14, v6}, Lb0/o;->c(ILb0/o;)V

    const/4 v3, 0x2

    iput v3, v6, Lb0/o;->c:I

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_5ab
    add-int/lit8 v0, v0, 0x1

    const/4 v15, 0x1

    goto :goto_559

    :cond_5af
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v15, 0x1

    if-gt v0, v15, :cond_5be

    move-object/from16 v5, v29

    move-object/from16 v8, v30

    move-object/from16 v3, v32

    goto/16 :goto_635

    :cond_5be
    const/16 v17, 0x0

    aget-object v0, v18, v17

    move-object/from16 v3, v32

    if-ne v0, v3, :cond_5fa

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_5cd
    if-ge v5, v0, :cond_5eb

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v5, v5, 0x1

    check-cast v7, Lb0/o;

    iget v8, v7, Lb0/o;->c:I

    const/4 v15, 0x1

    if-ne v8, v15, :cond_5dd

    goto :goto_5cd

    :cond_5dd
    move-object/from16 v8, v30

    const/4 v14, 0x0

    invoke-virtual {v7, v8, v14}, Lb0/o;->b(Ly/d;I)I

    move-result v9

    if-le v9, v4, :cond_5e8

    move-object v6, v7

    move v4, v9

    :cond_5e8
    move-object/from16 v30, v8

    goto :goto_5cd

    :cond_5eb
    move-object/from16 v8, v30

    move-object/from16 v5, v29

    if-eqz v6, :cond_5fe

    invoke-virtual {v1, v5}, La0/h;->M(La0/h$a;)V

    invoke-virtual {v1, v4}, La0/h;->O(I)V

    :goto_5f7
    const/16 v16, 0x1

    goto :goto_600

    :cond_5fa
    move-object/from16 v8, v30

    move-object/from16 v5, v29

    :cond_5fe
    const/4 v6, 0x0

    goto :goto_5f7

    :goto_600
    aget-object v0, v18, v16

    if-ne v0, v3, :cond_62d

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    :cond_60b
    :goto_60b
    if-ge v7, v0, :cond_624

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v7, v7, 0x1

    check-cast v10, Lb0/o;

    iget v11, v10, Lb0/o;->c:I

    if-nez v11, :cond_61a

    goto :goto_60b

    :cond_61a
    const/4 v15, 0x1

    invoke-virtual {v10, v8, v15}, Lb0/o;->b(Ly/d;I)I

    move-result v11

    if-le v11, v4, :cond_60b

    move-object v9, v10

    move v4, v11

    goto :goto_60b

    :cond_624
    if-eqz v9, :cond_62d

    invoke-virtual {v1, v5}, La0/h;->N(La0/h$a;)V

    invoke-virtual {v1, v4}, La0/h;->L(I)V

    goto :goto_62e

    :cond_62d
    const/4 v9, 0x0

    :goto_62e
    if-nez v6, :cond_632

    if-eqz v9, :cond_635

    :cond_632
    move-object/from16 v2, v27

    goto :goto_63e

    :cond_635
    :goto_635
    move/from16 v7, v19

    move-object/from16 v6, v22

    move/from16 v4, v25

    move-object/from16 v2, v27

    goto :goto_67b

    :goto_63e
    if-ne v2, v3, :cond_658

    invoke-virtual {v1}, La0/h;->q()I

    move-result v0

    move/from16 v4, v25

    if-ge v4, v0, :cond_651

    if-lez v4, :cond_651

    invoke-virtual {v1, v4}, La0/h;->O(I)V

    const/4 v15, 0x1

    iput-boolean v15, v1, La0/i;->F0:Z

    goto :goto_65a

    :cond_651
    invoke-virtual {v1}, La0/h;->q()I

    move-result v0

    :goto_655
    move-object/from16 v6, v22

    goto :goto_65c

    :cond_658
    move/from16 v4, v25

    :goto_65a
    move v0, v4

    goto :goto_655

    :goto_65c
    if-ne v6, v3, :cond_674

    invoke-virtual {v1}, La0/h;->k()I

    move-result v4

    move/from16 v7, v19

    if-ge v7, v4, :cond_66f

    if-lez v7, :cond_66f

    invoke-virtual {v1, v7}, La0/h;->L(I)V

    const/4 v15, 0x1

    iput-boolean v15, v1, La0/i;->G0:Z

    goto :goto_676

    :cond_66f
    invoke-virtual {v1}, La0/h;->k()I

    move-result v4

    goto :goto_677

    :cond_674
    move/from16 v7, v19

    :goto_676
    move v4, v7

    :goto_677
    move v7, v4

    move v4, v0

    const/4 v0, 0x1

    goto :goto_67c

    :goto_67b
    const/4 v0, 0x0

    :goto_67c
    const/16 v9, 0x40

    invoke-virtual {v1, v9}, La0/i;->W(I)Z

    move-result v10

    if-nez v10, :cond_68f

    const/16 v10, 0x80

    invoke-virtual {v1, v10}, La0/i;->W(I)Z

    move-result v10

    if-eqz v10, :cond_68d

    goto :goto_68f

    :cond_68d
    const/4 v10, 0x0

    goto :goto_690

    :cond_68f
    :goto_68f
    const/4 v10, 0x1

    :goto_690
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v14, 0x0

    iput-boolean v14, v8, Ly/d;->h:Z

    iget v11, v1, La0/i;->E0:I

    if-eqz v11, :cond_6a0

    if-eqz v10, :cond_6a0

    const/4 v15, 0x1

    iput-boolean v15, v8, Ly/d;->h:Z

    goto :goto_6a1

    :cond_6a0
    const/4 v15, 0x1

    :goto_6a1
    iget-object v10, v1, La0/p;->r0:Ljava/util/ArrayList;

    aget-object v11, v18, v14

    if-eq v11, v3, :cond_6ae

    aget-object v11, v18, v15

    if-ne v11, v3, :cond_6ac

    goto :goto_6ae

    :cond_6ac
    const/4 v11, 0x0

    goto :goto_6af

    :cond_6ae
    :goto_6ae
    const/4 v11, 0x1

    :goto_6af
    iput v14, v1, La0/i;->A0:I

    iput v14, v1, La0/i;->B0:I

    move/from16 v13, v26

    const/4 v12, 0x0

    :goto_6b6
    if-ge v12, v13, :cond_6cc

    iget-object v14, v1, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v14, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, La0/h;

    instance-of v15, v14, La0/p;

    if-eqz v15, :cond_6c9

    check-cast v14, La0/p;

    invoke-virtual {v14}, La0/p;->R()V

    :cond_6c9
    add-int/lit8 v12, v12, 0x1

    goto :goto_6b6

    :cond_6cc
    invoke-virtual {v1, v9}, La0/i;->W(I)Z

    move-result v12

    move v14, v0

    const/4 v0, 0x0

    const/4 v15, 0x1

    :goto_6d3
    if-eqz v15, :cond_935

    const/16 v16, 0x1

    add-int/lit8 v9, v0, 0x1

    :try_start_6d9
    invoke-virtual {v8}, Ly/d;->t()V
    :try_end_6dc
    .catch Ljava/lang/Exception; {:try_start_6d9 .. :try_end_6dc} :catch_7d4

    move-object/from16 v29, v5

    const/4 v5, 0x0

    :try_start_6df
    iput v5, v1, La0/i;->A0:I

    iput v5, v1, La0/i;->B0:I

    invoke-virtual {v1, v8}, La0/h;->g(Ly/d;)V

    const/4 v0, 0x0

    :goto_6e7
    if-ge v0, v13, :cond_702

    iget-object v5, v1, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, La0/h;

    invoke-virtual {v5, v8}, La0/h;->g(Ly/d;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_6e7

    :catch_6f7
    move-exception v0

    move-object/from16 v5, v23

    move/from16 v23, v11

    move-object v11, v5

    :goto_6fd
    move/from16 v25, v14

    const/4 v5, 0x0

    goto/16 :goto_7df

    :cond_702
    invoke-virtual {v1, v8}, La0/i;->T(Ly/d;)V
    :try_end_705
    .catch Ljava/lang/Exception; {:try_start_6df .. :try_end_705} :catch_6f7

    :try_start_705
    iget-object v0, v1, La0/i;->H0:Ljava/lang/ref/WeakReference;
    :try_end_707
    .catch Ljava/lang/Exception; {:try_start_705 .. :try_end_707} :catch_7cb

    if-eqz v0, :cond_742

    :try_start_709
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_742

    iget-object v0, v1, La0/i;->H0:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La0/e;
    :try_end_717
    .catch Ljava/lang/Exception; {:try_start_709 .. :try_end_717} :catch_73a

    move-object/from16 v15, v23

    :try_start_719
    invoke-virtual {v8, v15}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v5

    invoke-virtual {v8, v0}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v0
    :try_end_721
    .catch Ljava/lang/Exception; {:try_start_719 .. :try_end_721} :catch_734

    move/from16 v23, v11

    move/from16 v25, v14

    const/4 v11, 0x5

    const/4 v14, 0x0

    :try_start_727
    invoke-virtual {v8, v0, v5, v14, v11}, Ly/d;->f(Ly/f;Ly/f;II)V

    const/4 v5, 0x0

    iput-object v5, v1, La0/i;->H0:Ljava/lang/ref/WeakReference;
    :try_end_72d
    .catch Ljava/lang/Exception; {:try_start_727 .. :try_end_72d} :catch_72e

    goto :goto_748

    :catch_72e
    move-exception v0

    :goto_72f
    move-object v11, v15

    const/4 v5, 0x0

    :goto_731
    const/4 v15, 0x1

    goto/16 :goto_7df

    :catch_734
    move-exception v0

    move/from16 v23, v11

    move/from16 v25, v14

    goto :goto_72f

    :catch_73a
    move-exception v0

    move/from16 v25, v14

    move-object/from16 v15, v23

    move/from16 v23, v11

    goto :goto_72f

    :cond_742
    move/from16 v25, v14

    move-object/from16 v15, v23

    move/from16 v23, v11

    :goto_748
    :try_start_748
    iget-object v0, v1, La0/i;->J0:Ljava/lang/ref/WeakReference;
    :try_end_74a
    .catch Ljava/lang/Exception; {:try_start_748 .. :try_end_74a} :catch_7c0

    if-eqz v0, :cond_76c

    :try_start_74c
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_76c

    iget-object v0, v1, La0/i;->J0:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La0/e;

    iget-object v5, v1, La0/h;->M:La0/e;

    invoke-virtual {v8, v5}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v5

    invoke-virtual {v8, v0}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v0

    const/4 v11, 0x5

    const/4 v14, 0x0

    invoke-virtual {v8, v5, v0, v14, v11}, Ly/d;->f(Ly/f;Ly/f;II)V

    const/4 v5, 0x0

    iput-object v5, v1, La0/i;->J0:Ljava/lang/ref/WeakReference;
    :try_end_76c
    .catch Ljava/lang/Exception; {:try_start_74c .. :try_end_76c} :catch_72e

    :cond_76c
    :try_start_76c
    iget-object v0, v1, La0/i;->I0:Ljava/lang/ref/WeakReference;
    :try_end_76e
    .catch Ljava/lang/Exception; {:try_start_76c .. :try_end_76e} :catch_7c0

    if-eqz v0, :cond_797

    :try_start_770
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_797

    iget-object v0, v1, La0/i;->I0:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La0/e;
    :try_end_77e
    .catch Ljava/lang/Exception; {:try_start_770 .. :try_end_77e} :catch_72e

    move-object/from16 v5, v24

    :try_start_780
    invoke-virtual {v8, v5}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v11

    invoke-virtual {v8, v0}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v0
    :try_end_788
    .catch Ljava/lang/Exception; {:try_start_780 .. :try_end_788} :catch_793

    move-object/from16 v24, v5

    const/4 v5, 0x0

    const/4 v14, 0x5

    :try_start_78c
    invoke-virtual {v8, v0, v11, v5, v14}, Ly/d;->f(Ly/f;Ly/f;II)V

    const/4 v5, 0x0

    iput-object v5, v1, La0/i;->I0:Ljava/lang/ref/WeakReference;
    :try_end_792
    .catch Ljava/lang/Exception; {:try_start_78c .. :try_end_792} :catch_72e

    goto :goto_797

    :catch_793
    move-exception v0

    move-object/from16 v24, v5

    goto :goto_72f

    :cond_797
    :goto_797
    :try_start_797
    iget-object v0, v1, La0/i;->K0:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_7c3

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_7c3

    iget-object v0, v1, La0/i;->K0:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La0/e;

    iget-object v5, v1, La0/h;->L:La0/e;

    invoke-virtual {v8, v5}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v5

    invoke-virtual {v8, v0}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v0

    const/4 v11, 0x5

    const/4 v14, 0x0

    invoke-virtual {v8, v5, v0, v14, v11}, Ly/d;->f(Ly/f;Ly/f;II)V
    :try_end_7b8
    .catch Ljava/lang/Exception; {:try_start_797 .. :try_end_7b8} :catch_7c0

    const/4 v5, 0x0

    :try_start_7b9
    iput-object v5, v1, La0/i;->K0:Ljava/lang/ref/WeakReference;

    goto :goto_7c4

    :catch_7bc
    move-exception v0

    :goto_7bd
    move-object v11, v15

    goto/16 :goto_731

    :catch_7c0
    move-exception v0

    const/4 v5, 0x0

    goto :goto_7bd

    :cond_7c3
    const/4 v5, 0x0

    :goto_7c4
    invoke-virtual {v8}, Ly/d;->p()V
    :try_end_7c7
    .catch Ljava/lang/Exception; {:try_start_7b9 .. :try_end_7c7} :catch_7bc

    move-object/from16 v22, v15

    const/4 v15, 0x1

    goto :goto_7f7

    :catch_7cb
    move-exception v0

    move/from16 v25, v14

    move-object/from16 v15, v23

    const/4 v5, 0x0

    move/from16 v23, v11

    goto :goto_7bd

    :catch_7d4
    move-exception v0

    move-object/from16 v25, v23

    move/from16 v23, v11

    move-object/from16 v11, v25

    move-object/from16 v29, v5

    goto/16 :goto_6fd

    :goto_7df
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    sget-object v14, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    move-object/from16 v22, v11

    const-string v11, "EXCEPTION : "

    invoke-direct {v5, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :goto_7f7
    sget-object v0, La0/m;->a:[Z

    if-eqz v15, :cond_83a

    const/16 v17, 0x0

    const/16 v21, 0x2

    aput-boolean v17, v0, v21

    const/16 v5, 0x40

    invoke-virtual {v1, v5}, La0/i;->W(I)Z

    move-result v11

    invoke-virtual {v1, v8, v11}, La0/h;->Q(Ly/d;Z)V

    iget-object v14, v1, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v14

    const/4 v5, 0x0

    const/4 v15, 0x0

    :goto_812
    if-ge v5, v14, :cond_836

    move-object/from16 v26, v0

    iget-object v0, v1, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La0/h;

    invoke-virtual {v0, v8, v11}, La0/h;->Q(Ly/d;Z)V

    move/from16 v27, v5

    iget v5, v0, La0/h;->h:I

    move/from16 v28, v11

    const/4 v11, -0x1

    if-ne v5, v11, :cond_82e

    iget v0, v0, La0/h;->i:I

    if-eq v0, v11, :cond_82f

    :cond_82e
    const/4 v15, 0x1

    :cond_82f
    add-int/lit8 v5, v27, 0x1

    move-object/from16 v0, v26

    move/from16 v11, v28

    goto :goto_812

    :cond_836
    move-object/from16 v26, v0

    const/4 v11, -0x1

    goto :goto_852

    :cond_83a
    move-object/from16 v26, v0

    const/4 v11, -0x1

    invoke-virtual {v1, v8, v12}, La0/h;->Q(Ly/d;Z)V

    const/4 v0, 0x0

    :goto_841
    if-ge v0, v13, :cond_851

    iget-object v5, v1, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, La0/h;

    invoke-virtual {v5, v8, v12}, La0/h;->Q(Ly/d;Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_841

    :cond_851
    const/4 v15, 0x0

    :goto_852
    const/16 v0, 0x8

    if-eqz v23, :cond_8ba

    if-ge v9, v0, :cond_8ba

    const/16 v21, 0x2

    aget-boolean v5, v26, v21

    if-eqz v5, :cond_8bc

    const/4 v5, 0x0

    const/4 v11, 0x0

    const/4 v14, 0x0

    :goto_861
    if-ge v5, v13, :cond_889

    iget-object v0, v1, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La0/h;

    move/from16 v27, v5

    iget v5, v0, La0/h;->a0:I

    invoke-virtual {v0}, La0/h;->q()I

    move-result v28

    add-int v5, v28, v5

    invoke-static {v14, v5}, Ljava/lang/Math;->max(II)I

    move-result v14

    iget v5, v0, La0/h;->b0:I

    invoke-virtual {v0}, La0/h;->k()I

    move-result v0

    add-int/2addr v0, v5

    invoke-static {v11, v0}, Ljava/lang/Math;->max(II)I

    move-result v11

    add-int/lit8 v5, v27, 0x1

    const/16 v0, 0x8

    goto :goto_861

    :cond_889
    iget v0, v1, La0/h;->d0:I

    invoke-static {v0, v14}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v5, v1, La0/h;->e0:I

    invoke-static {v5, v11}, Ljava/lang/Math;->max(II)I

    move-result v5

    if-ne v2, v3, :cond_8a7

    invoke-virtual {v1}, La0/h;->q()I

    move-result v11

    if-ge v11, v0, :cond_8a7

    invoke-virtual {v1, v0}, La0/h;->O(I)V

    const/16 v17, 0x0

    aput-object v3, v18, v17

    const/4 v15, 0x1

    const/16 v25, 0x1

    :cond_8a7
    if-ne v6, v3, :cond_8bc

    invoke-virtual {v1}, La0/h;->k()I

    move-result v0

    if-ge v0, v5, :cond_8bc

    invoke-virtual {v1, v5}, La0/h;->L(I)V

    const/16 v16, 0x1

    aput-object v3, v18, v16

    const/4 v15, 0x1

    const/16 v25, 0x1

    goto :goto_8bc

    :cond_8ba
    const/16 v21, 0x2

    :cond_8bc
    :goto_8bc
    iget v0, v1, La0/h;->d0:I

    invoke-virtual {v1}, La0/h;->q()I

    move-result v5

    invoke-static {v0, v5}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {v1}, La0/h;->q()I

    move-result v5

    if-le v0, v5, :cond_8d6

    invoke-virtual {v1, v0}, La0/h;->O(I)V

    const/16 v17, 0x0

    aput-object v29, v18, v17

    const/4 v15, 0x1

    const/16 v25, 0x1

    :cond_8d6
    iget v0, v1, La0/h;->e0:I

    invoke-virtual {v1}, La0/h;->k()I

    move-result v5

    invoke-static {v0, v5}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {v1}, La0/h;->k()I

    move-result v5

    if-le v0, v5, :cond_8f0

    invoke-virtual {v1, v0}, La0/h;->L(I)V

    const/4 v14, 0x1

    aput-object v29, v18, v14

    const/4 v15, 0x1

    const/16 v25, 0x1

    goto :goto_8f1

    :cond_8f0
    const/4 v14, 0x1

    :goto_8f1
    if-nez v25, :cond_923

    const/16 v17, 0x0

    aget-object v0, v18, v17

    if-ne v0, v3, :cond_90b

    if-lez v4, :cond_90b

    invoke-virtual {v1}, La0/h;->q()I

    move-result v0

    if-le v0, v4, :cond_90b

    iput-boolean v14, v1, La0/i;->F0:Z

    aput-object v29, v18, v17

    invoke-virtual {v1, v4}, La0/h;->O(I)V

    const/4 v15, 0x1

    const/16 v25, 0x1

    :cond_90b
    aget-object v0, v18, v14

    if-ne v0, v3, :cond_923

    if-lez v7, :cond_923

    invoke-virtual {v1}, La0/h;->k()I

    move-result v0

    if-le v0, v7, :cond_923

    iput-boolean v14, v1, La0/i;->G0:Z

    aput-object v29, v18, v14

    invoke-virtual {v1, v7}, La0/h;->L(I)V

    const/16 v0, 0x8

    const/4 v14, 0x1

    const/4 v15, 0x1

    goto :goto_927

    :cond_923
    move/from16 v14, v25

    const/16 v0, 0x8

    :goto_927
    if-le v9, v0, :cond_92a

    const/4 v15, 0x0

    :cond_92a
    move v0, v9

    move/from16 v11, v23

    move-object/from16 v5, v29

    const/16 v9, 0x40

    move-object/from16 v23, v22

    goto/16 :goto_6d3

    :cond_935
    move/from16 v25, v14

    iput-object v10, v1, La0/p;->r0:Ljava/util/ArrayList;

    if-eqz v25, :cond_943

    const/16 v17, 0x0

    aput-object v2, v18, v17

    const/16 v16, 0x1

    aput-object v6, v18, v16

    :cond_943
    iget-object v0, v8, Ly/d;->m:Ly/c;

    invoke-virtual {v1, v0}, La0/p;->F(Ly/c;)V

    return-void
.end method

.method public final S(La0/h;I)V
    .registers 8

    const/4 v0, 0x1

    if-nez p2, :cond_28

    iget p2, p0, La0/i;->A0:I

    add-int/2addr p2, v0

    iget-object v1, p0, La0/i;->D0:[La0/d;

    array-length v2, v1

    if-lt p2, v2, :cond_16

    array-length p2, v1

    mul-int/lit8 p2, p2, 0x2

    invoke-static {v1, p2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [La0/d;

    iput-object p2, p0, La0/i;->D0:[La0/d;

    :cond_16
    iget-object p2, p0, La0/i;->D0:[La0/d;

    iget v1, p0, La0/i;->A0:I

    new-instance v2, La0/d;

    const/4 v3, 0x0

    iget-boolean v4, p0, La0/i;->w0:Z

    invoke-direct {v2, p1, v3, v4}, La0/d;-><init>(La0/h;IZ)V

    aput-object v2, p2, v1

    add-int/2addr v1, v0

    iput v1, p0, La0/i;->A0:I

    return-void

    :cond_28
    if-ne p2, v0, :cond_4d

    iget p2, p0, La0/i;->B0:I

    add-int/2addr p2, v0

    iget-object v1, p0, La0/i;->C0:[La0/d;

    array-length v2, v1

    if-lt p2, v2, :cond_3d

    array-length p2, v1

    mul-int/lit8 p2, p2, 0x2

    invoke-static {v1, p2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [La0/d;

    iput-object p2, p0, La0/i;->C0:[La0/d;

    :cond_3d
    iget-object p2, p0, La0/i;->C0:[La0/d;

    iget v1, p0, La0/i;->B0:I

    new-instance v2, La0/d;

    iget-boolean v3, p0, La0/i;->w0:Z

    invoke-direct {v2, p1, v0, v3}, La0/d;-><init>(La0/h;IZ)V

    aput-object v2, p2, v1

    add-int/2addr v1, v0

    iput v1, p0, La0/i;->B0:I

    :cond_4d
    return-void
.end method

.method public final T(Ly/d;)V
    .registers 14

    const/16 v0, 0x40

    invoke-virtual {p0, v0}, La0/i;->W(I)Z

    move-result v0

    invoke-virtual {p0, p1, v0}, La0/h;->b(Ly/d;Z)V

    iget-object v1, p0, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_12
    const/4 v5, 0x1

    if-ge v3, v1, :cond_2b

    iget-object v6, p0, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, La0/h;

    iget-object v7, v6, La0/h;->T:[Z

    aput-boolean v2, v7, v2

    aput-boolean v2, v7, v5

    instance-of v6, v6, La0/b;

    if-eqz v6, :cond_28

    const/4 v4, 0x1

    :cond_28
    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    :cond_2b
    if-eqz v4, :cond_6e

    const/4 v3, 0x0

    :goto_2e
    if-ge v3, v1, :cond_6e

    iget-object v4, p0, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La0/h;

    instance-of v6, v4, La0/b;

    if-eqz v6, :cond_6b

    check-cast v4, La0/b;

    const/4 v6, 0x0

    :goto_3f
    iget v7, v4, La0/l;->s0:I

    if-ge v6, v7, :cond_6b

    iget-object v7, v4, La0/l;->r0:[La0/h;

    aget-object v7, v7, v6

    iget-boolean v8, v4, La0/b;->u0:Z

    if-nez v8, :cond_52

    invoke-virtual {v7}, La0/h;->c()Z

    move-result v8

    if-nez v8, :cond_52

    goto :goto_68

    :cond_52
    iget v8, v4, La0/b;->t0:I

    if-eqz v8, :cond_64

    if-ne v8, v5, :cond_59

    goto :goto_64

    :cond_59
    const/4 v9, 0x2

    if-eq v8, v9, :cond_5f

    const/4 v9, 0x3

    if-ne v8, v9, :cond_68

    :cond_5f
    iget-object v7, v7, La0/h;->T:[Z

    aput-boolean v5, v7, v5

    goto :goto_68

    :cond_64
    :goto_64
    iget-object v7, v7, La0/h;->T:[Z

    aput-boolean v5, v7, v2

    :cond_68
    :goto_68
    add-int/lit8 v6, v6, 0x1

    goto :goto_3f

    :cond_6b
    add-int/lit8 v3, v3, 0x1

    goto :goto_2e

    :cond_6e
    iget-object v3, p0, La0/i;->L0:Ljava/util/HashSet;

    invoke-virtual {v3}, Ljava/util/HashSet;->clear()V

    const/4 v4, 0x0

    :goto_74
    if-ge v4, v1, :cond_95

    iget-object v6, p0, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, La0/h;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v7, v6, La0/o;

    if-nez v7, :cond_89

    instance-of v8, v6, La0/k;

    if-eqz v8, :cond_92

    :cond_89
    if-eqz v7, :cond_8f

    invoke-virtual {v3, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_92

    :cond_8f
    invoke-virtual {v6, p1, v0}, La0/h;->b(Ly/d;Z)V

    :cond_92
    :goto_92
    add-int/lit8 v4, v4, 0x1

    goto :goto_74

    :cond_95
    :goto_95
    invoke-virtual {v3}, Ljava/util/HashSet;->size()I

    move-result v4

    if-lez v4, :cond_e8

    invoke-virtual {v3}, Ljava/util/HashSet;->size()I

    move-result v4

    invoke-virtual {v3}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_a3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_ca

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, La0/h;

    check-cast v7, La0/o;

    const/4 v8, 0x0

    :goto_b2
    iget v9, v7, La0/l;->s0:I

    if-ge v8, v9, :cond_a3

    iget-object v9, v7, La0/l;->r0:[La0/h;

    aget-object v9, v9, v8

    invoke-virtual {v3, v9}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_c7

    invoke-virtual {v7, p1, v0}, La0/h;->b(Ly/d;Z)V

    invoke-virtual {v3, v7}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    goto :goto_ca

    :cond_c7
    add-int/lit8 v8, v8, 0x1

    goto :goto_b2

    :cond_ca
    :goto_ca
    invoke-virtual {v3}, Ljava/util/HashSet;->size()I

    move-result v6

    if-ne v4, v6, :cond_95

    invoke-virtual {v3}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_d4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_e4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, La0/h;

    invoke-virtual {v6, p1, v0}, La0/h;->b(Ly/d;Z)V

    goto :goto_d4

    :cond_e4
    invoke-virtual {v3}, Ljava/util/HashSet;->clear()V

    goto :goto_95

    :cond_e8
    sget-boolean v3, Ly/d;->q:Z

    sget-object v4, La0/h$a;->b:La0/h$a;

    if-eqz v3, :cond_137

    new-instance v9, Ljava/util/HashSet;

    invoke-direct {v9}, Ljava/util/HashSet;-><init>()V

    const/4 v3, 0x0

    :goto_f4
    if-ge v3, v1, :cond_110

    iget-object v6, p0, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, La0/h;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v7, v6, La0/o;

    if-nez v7, :cond_10d

    instance-of v7, v6, La0/k;

    if-eqz v7, :cond_10a

    goto :goto_10d

    :cond_10a
    invoke-virtual {v9, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_10d
    :goto_10d
    add-int/lit8 v3, v3, 0x1

    goto :goto_f4

    :cond_110
    iget-object v1, p0, La0/h;->U:[La0/h$a;

    aget-object v1, v1, v2

    if-ne v1, v4, :cond_118

    const/4 v10, 0x0

    goto :goto_119

    :cond_118
    const/4 v10, 0x1

    :goto_119
    const/4 v11, 0x0

    move-object v7, p0

    move-object v6, p0

    move-object v8, p1

    invoke-virtual/range {v6 .. v11}, La0/h;->a(La0/i;Ly/d;Ljava/util/HashSet;IZ)V

    invoke-virtual {v9}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_124
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_17a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La0/h;

    invoke-static {p0, v8, v1}, La0/m;->a(La0/i;Ly/d;La0/h;)V

    invoke-virtual {v1, v8, v0}, La0/h;->b(Ly/d;Z)V

    goto :goto_124

    :cond_137
    move-object v6, p0

    move-object v8, p1

    const/4 p1, 0x0

    :goto_13a
    if-ge p1, v1, :cond_17a

    iget-object v3, v6, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La0/h;

    instance-of v7, v3, La0/i;

    if-eqz v7, :cond_168

    iget-object v7, v3, La0/h;->U:[La0/h$a;

    aget-object v9, v7, v2

    aget-object v7, v7, v5

    sget-object v10, La0/h$a;->a:La0/h$a;

    if-ne v9, v4, :cond_155

    invoke-virtual {v3, v10}, La0/h;->M(La0/h$a;)V

    :cond_155
    if-ne v7, v4, :cond_15a

    invoke-virtual {v3, v10}, La0/h;->N(La0/h$a;)V

    :cond_15a
    invoke-virtual {v3, v8, v0}, La0/h;->b(Ly/d;Z)V

    if-ne v9, v4, :cond_162

    invoke-virtual {v3, v9}, La0/h;->M(La0/h$a;)V

    :cond_162
    if-ne v7, v4, :cond_177

    invoke-virtual {v3, v7}, La0/h;->N(La0/h$a;)V

    goto :goto_177

    :cond_168
    invoke-static {p0, v8, v3}, La0/m;->a(La0/i;Ly/d;La0/h;)V

    instance-of v7, v3, La0/o;

    if-nez v7, :cond_177

    instance-of v7, v3, La0/k;

    if-eqz v7, :cond_174

    goto :goto_177

    :cond_174
    invoke-virtual {v3, v8, v0}, La0/h;->b(Ly/d;Z)V

    :cond_177
    :goto_177
    add-int/lit8 p1, p1, 0x1

    goto :goto_13a

    :cond_17a
    iget p1, v6, La0/i;->A0:I

    const/4 v0, 0x0

    if-lez p1, :cond_182

    invoke-static {p0, v8, v0, v2}, La0/c;->a(La0/i;Ly/d;Ljava/util/ArrayList;I)V

    :cond_182
    iget p1, v6, La0/i;->B0:I

    if-lez p1, :cond_189

    invoke-static {p0, v8, v0, v5}, La0/c;->a(La0/i;Ly/d;Ljava/util/ArrayList;I)V

    :cond_189
    return-void
.end method

.method public final U(IZ)Z
    .registers 21

    move/from16 v0, p1

    move-object/from16 v1, p0

    iget-object v2, v1, La0/i;->t0:Lb0/e;

    iget-object v3, v2, Lb0/e;->e:Ljava/util/ArrayList;

    iget-object v4, v2, Lb0/e;->a:La0/i;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, La0/h;->j(I)La0/h$a;

    move-result-object v6

    iget-object v7, v4, La0/h;->U:[La0/h$a;

    const/4 v8, 0x1

    invoke-virtual {v4, v8}, La0/h;->j(I)La0/h$a;

    move-result-object v9

    invoke-virtual {v4}, La0/h;->r()I

    move-result v10

    invoke-virtual {v4}, La0/h;->s()I

    move-result v11

    sget-object v12, La0/h$a;->a:La0/h$a;

    if-eqz p2, :cond_81

    sget-object v13, La0/h$a;->b:La0/h$a;

    if-eq v6, v13, :cond_28

    if-ne v9, v13, :cond_81

    :cond_28
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v14

    const/4 v15, 0x0

    :goto_2d
    if-ge v15, v14, :cond_48

    invoke-virtual {v3, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v16

    add-int/lit8 v15, v15, 0x1

    move-object/from16 v8, v16

    check-cast v8, Lb0/p;

    iget v5, v8, Lb0/p;->f:I

    if-ne v5, v0, :cond_45

    invoke-virtual {v8}, Lb0/p;->k()Z

    move-result v5

    if-nez v5, :cond_45

    const/4 v5, 0x0

    goto :goto_4a

    :cond_45
    const/4 v5, 0x0

    const/4 v8, 0x1

    goto :goto_2d

    :cond_48
    move/from16 v5, p2

    :goto_4a
    if-nez v0, :cond_67

    if-eqz v5, :cond_81

    if-ne v6, v13, :cond_81

    invoke-virtual {v4, v12}, La0/h;->M(La0/h$a;)V

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5}, Lb0/e;->d(La0/i;I)I

    move-result v8

    invoke-virtual {v4, v8}, La0/h;->O(I)V

    iget-object v5, v4, La0/h;->d:Lb0/l;

    iget-object v5, v5, Lb0/p;->e:Lb0/g;

    invoke-virtual {v4}, La0/h;->q()I

    move-result v8

    invoke-virtual {v5, v8}, Lb0/g;->d(I)V

    goto :goto_81

    :cond_67
    if-eqz v5, :cond_81

    if-ne v9, v13, :cond_81

    invoke-virtual {v4, v12}, La0/h;->N(La0/h$a;)V

    const/4 v5, 0x1

    invoke-virtual {v2, v4, v5}, Lb0/e;->d(La0/i;I)I

    move-result v8

    invoke-virtual {v4, v8}, La0/h;->L(I)V

    iget-object v5, v4, La0/h;->e:Lb0/n;

    iget-object v5, v5, Lb0/p;->e:Lb0/g;

    invoke-virtual {v4}, La0/h;->k()I

    move-result v8

    invoke-virtual {v5, v8}, Lb0/g;->d(I)V

    :cond_81
    :goto_81
    sget-object v5, La0/h$a;->d:La0/h$a;

    if-nez v0, :cond_a9

    const/16 v16, 0x0

    aget-object v7, v7, v16

    if-eq v7, v12, :cond_91

    if-ne v7, v5, :cond_8e

    goto :goto_91

    :cond_8e
    const/16 v17, 0x1

    goto :goto_b4

    :cond_91
    :goto_91
    invoke-virtual {v4}, La0/h;->q()I

    move-result v5

    add-int/2addr v5, v10

    iget-object v7, v4, La0/h;->d:Lb0/l;

    iget-object v7, v7, Lb0/p;->i:Lb0/f;

    invoke-virtual {v7, v5}, Lb0/f;->d(I)V

    iget-object v7, v4, La0/h;->d:Lb0/l;

    iget-object v7, v7, Lb0/p;->e:Lb0/g;

    sub-int/2addr v5, v10

    invoke-virtual {v7, v5}, Lb0/g;->d(I)V

    const/4 v5, 0x1

    const/16 v17, 0x1

    goto :goto_cb

    :cond_a9
    const/16 v16, 0x0

    const/16 v17, 0x1

    aget-object v7, v7, v17

    if-eq v7, v12, :cond_b6

    if-ne v7, v5, :cond_b4

    goto :goto_b6

    :cond_b4
    :goto_b4
    const/4 v5, 0x0

    goto :goto_cb

    :cond_b6
    :goto_b6
    invoke-virtual {v4}, La0/h;->k()I

    move-result v5

    add-int/2addr v5, v11

    iget-object v7, v4, La0/h;->e:Lb0/n;

    iget-object v7, v7, Lb0/p;->i:Lb0/f;

    invoke-virtual {v7, v5}, Lb0/f;->d(I)V

    iget-object v7, v4, La0/h;->e:Lb0/n;

    iget-object v7, v7, Lb0/p;->e:Lb0/g;

    sub-int/2addr v5, v11

    invoke-virtual {v7, v5}, Lb0/g;->d(I)V

    const/4 v5, 0x1

    :goto_cb
    invoke-virtual {v2}, Lb0/e;->g()V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v7, 0x0

    :goto_d3
    if-ge v7, v2, :cond_ef

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    check-cast v8, Lb0/p;

    iget v10, v8, Lb0/p;->f:I

    if-eq v10, v0, :cond_e2

    goto :goto_d3

    :cond_e2
    iget-object v10, v8, Lb0/p;->b:La0/h;

    if-ne v10, v4, :cond_eb

    iget-boolean v10, v8, Lb0/p;->g:Z

    if-nez v10, :cond_eb

    goto :goto_d3

    :cond_eb
    invoke-virtual {v8}, Lb0/p;->e()V

    goto :goto_d3

    :cond_ef
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v7, 0x0

    :cond_f4
    :goto_f4
    if-ge v7, v2, :cond_124

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    check-cast v8, Lb0/p;

    iget v10, v8, Lb0/p;->f:I

    if-eq v10, v0, :cond_103

    goto :goto_f4

    :cond_103
    if-nez v5, :cond_10a

    iget-object v10, v8, Lb0/p;->b:La0/h;

    if-ne v10, v4, :cond_10a

    goto :goto_f4

    :cond_10a
    iget-object v10, v8, Lb0/p;->h:Lb0/f;

    iget-boolean v10, v10, Lb0/f;->j:Z

    if-nez v10, :cond_112

    :goto_110
    const/4 v5, 0x0

    goto :goto_125

    :cond_112
    iget-object v10, v8, Lb0/p;->i:Lb0/f;

    iget-boolean v10, v10, Lb0/f;->j:Z

    if-nez v10, :cond_119

    goto :goto_110

    :cond_119
    instance-of v10, v8, Lb0/c;

    if-nez v10, :cond_f4

    iget-object v8, v8, Lb0/p;->e:Lb0/g;

    iget-boolean v8, v8, Lb0/f;->j:Z

    if-nez v8, :cond_f4

    goto :goto_110

    :cond_124
    const/4 v5, 0x1

    :goto_125
    invoke-virtual {v4, v6}, La0/h;->M(La0/h$a;)V

    invoke-virtual {v4, v9}, La0/h;->N(La0/h$a;)V

    return v5
.end method

.method public final W(I)Z
    .registers 3

    iget v0, p0, La0/i;->E0:I

    and-int/2addr v0, p1

    if-ne v0, p1, :cond_7

    const/4 p1, 0x1

    return p1

    :cond_7
    const/4 p1, 0x0

    return p1
.end method

.method public final n(Ljava/lang/StringBuilder;)V
    .registers 6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, La0/h;->j:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":{\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  actualWidth:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, La0/h;->W:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "  actualHeight:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, La0/h;->X:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_4b
    if-ge v2, v1, :cond_5e

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, La0/h;

    invoke-virtual {v3, p1}, La0/h;->n(Ljava/lang/StringBuilder;)V

    const-string v3, ",\n"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4b

    :cond_5e
    const-string v0, "}"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method
