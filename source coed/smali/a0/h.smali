###### Class a0.h (a0.h)
.class public La0/h;
.super Ljava/lang/Object;


# instance fields
.field public A:I

.field public B:F

.field public final C:[I

.field public D:F

.field public E:Z

.field public F:Z

.field public G:Z

.field public H:I

.field public I:I

.field public final J:La0/e;

.field public final K:La0/e;

.field public final L:La0/e;

.field public final M:La0/e;

.field public final N:La0/e;

.field public final O:La0/e;

.field public final P:La0/e;

.field public final Q:La0/e;

.field public final R:[La0/e;

.field public final S:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "La0/e;",
            ">;"
        }
    .end annotation
.end field

.field public final T:[Z

.field public final U:[La0/h$a;

.field public V:La0/h;

.field public W:I

.field public X:I

.field public Y:F

.field public Z:I

.field public a:Z

.field public a0:I

.field public b:Lb0/c;

.field public b0:I

.field public c:Lb0/c;

.field public c0:I

.field public d:Lb0/l;

.field public d0:I

.field public e:Lb0/n;

.field public e0:I

.field public final f:[Z

.field public f0:F

.field public g:Z

.field public g0:F

.field public h:I

.field public h0:Landroid/view/View;

.field public i:I

.field public i0:I

.field public j:Ljava/lang/String;

.field public j0:Ljava/lang/String;

.field public k:Z

.field public k0:I

.field public l:Z

.field public l0:I

.field public m:Z

.field public final m0:[F

.field public n:Z

.field public final n0:[La0/h;

.field public o:I

.field public final o0:[La0/h;

.field public p:I

.field public p0:I

.field public q:I

.field public q0:I

.field public r:I

.field public s:I

.field public final t:[I

.field public u:I

.field public v:I

.field public w:F

.field public x:I

.field public y:I

.field public z:F


# direct methods
.method public constructor <init>()V
    .registers 18

    move-object/from16 v0, p0

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x0

    iput-boolean v1, v0, La0/h;->a:Z

    const/4 v2, 0x0

    iput-object v2, v0, La0/h;->d:Lb0/l;

    iput-object v2, v0, La0/h;->e:Lb0/n;

    const/4 v3, 0x2

    new-array v4, v3, [Z

    fill-array-data v4, :array_124

    iput-object v4, v0, La0/h;->f:[Z

    const/4 v4, 0x1

    iput-boolean v4, v0, La0/h;->g:Z

    const/4 v5, -0x1

    iput v5, v0, La0/h;->h:I

    iput v5, v0, La0/h;->i:I

    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    iput-boolean v1, v0, La0/h;->k:Z

    iput-boolean v1, v0, La0/h;->l:Z

    iput-boolean v1, v0, La0/h;->m:Z

    iput-boolean v1, v0, La0/h;->n:Z

    iput v5, v0, La0/h;->o:I

    iput v5, v0, La0/h;->p:I

    iput v1, v0, La0/h;->q:I

    iput v1, v0, La0/h;->r:I

    iput v1, v0, La0/h;->s:I

    new-array v6, v3, [I

    iput-object v6, v0, La0/h;->t:[I

    iput v1, v0, La0/h;->u:I

    iput v1, v0, La0/h;->v:I

    const/high16 v6, 0x3f800000    # 1.0f

    iput v6, v0, La0/h;->w:F

    iput v1, v0, La0/h;->x:I

    iput v1, v0, La0/h;->y:I

    iput v6, v0, La0/h;->z:F

    iput v5, v0, La0/h;->A:I

    iput v6, v0, La0/h;->B:F

    const v6, 0x7fffffff

    filled-new-array {v6, v6}, [I

    move-result-object v6

    iput-object v6, v0, La0/h;->C:[I

    const/high16 v6, 0x7fc00000    # Float.NaN

    iput v6, v0, La0/h;->D:F

    iput-boolean v1, v0, La0/h;->E:Z

    iput-boolean v1, v0, La0/h;->G:Z

    iput v1, v0, La0/h;->H:I

    iput v1, v0, La0/h;->I:I

    new-instance v6, La0/e;

    sget-object v7, La0/e$a;->a:La0/e$a;

    invoke-direct {v6, v0, v7}, La0/e;-><init>(La0/h;La0/e$a;)V

    iput-object v6, v0, La0/h;->J:La0/e;

    new-instance v7, La0/e;

    sget-object v8, La0/e$a;->b:La0/e$a;

    invoke-direct {v7, v0, v8}, La0/e;-><init>(La0/h;La0/e$a;)V

    iput-object v7, v0, La0/h;->K:La0/e;

    new-instance v8, La0/e;

    sget-object v9, La0/e$a;->c:La0/e$a;

    invoke-direct {v8, v0, v9}, La0/e;-><init>(La0/h;La0/e$a;)V

    iput-object v8, v0, La0/h;->L:La0/e;

    new-instance v9, La0/e;

    sget-object v10, La0/e$a;->d:La0/e$a;

    invoke-direct {v9, v0, v10}, La0/e;-><init>(La0/h;La0/e$a;)V

    iput-object v9, v0, La0/h;->M:La0/e;

    new-instance v10, La0/e;

    sget-object v11, La0/e$a;->e:La0/e$a;

    invoke-direct {v10, v0, v11}, La0/e;-><init>(La0/h;La0/e$a;)V

    iput-object v10, v0, La0/h;->N:La0/e;

    new-instance v11, La0/e;

    sget-object v12, La0/e$a;->g:La0/e$a;

    invoke-direct {v11, v0, v12}, La0/e;-><init>(La0/h;La0/e$a;)V

    iput-object v11, v0, La0/h;->O:La0/e;

    new-instance v12, La0/e;

    sget-object v13, La0/e$a;->h:La0/e$a;

    invoke-direct {v12, v0, v13}, La0/e;-><init>(La0/h;La0/e$a;)V

    iput-object v12, v0, La0/h;->P:La0/e;

    new-instance v13, La0/e;

    sget-object v14, La0/e$a;->f:La0/e$a;

    invoke-direct {v13, v0, v14}, La0/e;-><init>(La0/h;La0/e$a;)V

    iput-object v13, v0, La0/h;->Q:La0/e;

    const/4 v14, 0x6

    new-array v14, v14, [La0/e;

    aput-object v6, v14, v1

    aput-object v8, v14, v4

    aput-object v7, v14, v3

    const/4 v15, 0x3

    aput-object v9, v14, v15

    const/4 v15, 0x4

    aput-object v10, v14, v15

    const/4 v15, 0x5

    aput-object v13, v14, v15

    iput-object v14, v0, La0/h;->R:[La0/e;

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    iput-object v14, v0, La0/h;->S:Ljava/util/ArrayList;

    new-array v15, v3, [Z

    iput-object v15, v0, La0/h;->T:[Z

    new-array v15, v3, [La0/h$a;

    sget-object v16, La0/h$a;->a:La0/h$a;

    aput-object v16, v15, v1

    aput-object v16, v15, v4

    iput-object v15, v0, La0/h;->U:[La0/h$a;

    iput-object v2, v0, La0/h;->V:La0/h;

    iput v1, v0, La0/h;->W:I

    iput v1, v0, La0/h;->X:I

    const/4 v15, 0x0

    iput v15, v0, La0/h;->Y:F

    iput v5, v0, La0/h;->Z:I

    iput v1, v0, La0/h;->a0:I

    iput v1, v0, La0/h;->b0:I

    iput v1, v0, La0/h;->c0:I

    const/high16 v15, 0x3f000000    # 0.5f

    iput v15, v0, La0/h;->f0:F

    iput v15, v0, La0/h;->g0:F

    iput v1, v0, La0/h;->i0:I

    iput-object v2, v0, La0/h;->j0:Ljava/lang/String;

    iput v1, v0, La0/h;->k0:I

    iput v1, v0, La0/h;->l0:I

    new-array v15, v3, [F

    fill-array-data v15, :array_12a

    iput-object v15, v0, La0/h;->m0:[F

    new-array v15, v3, [La0/h;

    aput-object v2, v15, v1

    aput-object v2, v15, v4

    iput-object v15, v0, La0/h;->n0:[La0/h;

    new-array v3, v3, [La0/h;

    aput-object v2, v3, v1

    aput-object v2, v3, v4

    iput-object v3, v0, La0/h;->o0:[La0/h;

    iput v5, v0, La0/h;->p0:I

    iput v5, v0, La0/h;->q0:I

    invoke-virtual {v14, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v14, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v14, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v14, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v14, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v14, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v14, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v14, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    nop

    :array_124
    .array-data 1
        0x1t
        0x1t
    .end array-data

    nop

    :array_12a
    .array-data 4
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
    .end array-data
.end method

.method public static G(IILjava/lang/String;Ljava/lang/StringBuilder;)V
    .registers 4

    if-ne p0, p1, :cond_3

    return-void

    :cond_3
    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " :   "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ",\n"

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method public static H(Ljava/lang/StringBuilder;Ljava/lang/String;FF)V
    .registers 4

    cmpl-float p3, p2, p3

    if-nez p3, :cond_5

    return-void

    :cond_5
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " :   "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, ",\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method public static o(Ljava/lang/StringBuilder;Ljava/lang/String;IIIIIFLa0/h$a;)V
    .registers 11

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " :  {\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p8, "FIXED"

    invoke-virtual {p8, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p8

    if-eqz p8, :cond_15

    goto :goto_1e

    :cond_15
    const-string p8, " :   "

    const-string v0, ",\n"

    const-string v1, "      behavior"

    invoke-static {p0, v1, p8, p1, v0}, La0/f;->d(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1e
    const-string p1, "      size"

    const/4 p8, 0x0

    invoke-static {p2, p8, p1, p0}, La0/h;->G(IILjava/lang/String;Ljava/lang/StringBuilder;)V

    const-string p1, "      min"

    invoke-static {p3, p8, p1, p0}, La0/h;->G(IILjava/lang/String;Ljava/lang/StringBuilder;)V

    const-string p1, "      max"

    const p2, 0x7fffffff

    invoke-static {p4, p2, p1, p0}, La0/h;->G(IILjava/lang/String;Ljava/lang/StringBuilder;)V

    const-string p1, "      matchMin"

    invoke-static {p5, p8, p1, p0}, La0/h;->G(IILjava/lang/String;Ljava/lang/StringBuilder;)V

    const-string p1, "      matchDef"

    invoke-static {p6, p8, p1, p0}, La0/h;->G(IILjava/lang/String;Ljava/lang/StringBuilder;)V

    const-string p1, "      matchPercent"

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {p0, p1, p7, p2}, La0/h;->H(Ljava/lang/StringBuilder;Ljava/lang/String;FF)V

    const-string p1, "    },\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method public static p(Ljava/lang/StringBuilder;Ljava/lang/String;La0/e;)V
    .registers 5

    iget-object v0, p2, La0/e;->f:La0/e;

    if-nez v0, :cond_5

    return-void

    :cond_5
    const-string v0, "    "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " : [ \'"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p2, La0/e;->f:La0/e;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "\'"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p2, La0/e;->h:I

    const/high16 v0, -0x80000000

    if-ne p1, v0, :cond_26

    iget p1, p2, La0/e;->g:I

    if-eqz p1, :cond_3f

    :cond_26
    const-string p1, ","

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p2, La0/e;->g:I

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget v1, p2, La0/e;->h:I

    if-eq v1, v0, :cond_3f

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p2, La0/e;->h:I

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3f
    const-string p1, " ] ,\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method


# virtual methods
.method public A()Z
    .registers 2

    iget-boolean v0, p0, La0/h;->k:Z

    if-nez v0, :cond_13

    iget-object v0, p0, La0/h;->J:La0/e;

    iget-boolean v0, v0, La0/e;->c:Z

    if-eqz v0, :cond_11

    iget-object v0, p0, La0/h;->L:La0/e;

    iget-boolean v0, v0, La0/e;->c:Z

    if-eqz v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 v0, 0x0

    return v0

    :cond_13
    :goto_13
    const/4 v0, 0x1

    return v0
.end method

.method public B()Z
    .registers 2

    iget-boolean v0, p0, La0/h;->l:Z

    if-nez v0, :cond_13

    iget-object v0, p0, La0/h;->K:La0/e;

    iget-boolean v0, v0, La0/e;->c:Z

    if-eqz v0, :cond_11

    iget-object v0, p0, La0/h;->M:La0/e;

    iget-boolean v0, v0, La0/e;->c:Z

    if-eqz v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 v0, 0x0

    return v0

    :cond_13
    :goto_13
    const/4 v0, 0x1

    return v0
.end method

.method public C()V
    .registers 7

    iget-object v0, p0, La0/h;->J:La0/e;

    invoke-virtual {v0}, La0/e;->j()V

    iget-object v0, p0, La0/h;->K:La0/e;

    invoke-virtual {v0}, La0/e;->j()V

    iget-object v0, p0, La0/h;->L:La0/e;

    invoke-virtual {v0}, La0/e;->j()V

    iget-object v0, p0, La0/h;->M:La0/e;

    invoke-virtual {v0}, La0/e;->j()V

    iget-object v0, p0, La0/h;->N:La0/e;

    invoke-virtual {v0}, La0/e;->j()V

    iget-object v0, p0, La0/h;->O:La0/e;

    invoke-virtual {v0}, La0/e;->j()V

    iget-object v0, p0, La0/h;->P:La0/e;

    invoke-virtual {v0}, La0/e;->j()V

    iget-object v0, p0, La0/h;->Q:La0/e;

    invoke-virtual {v0}, La0/e;->j()V

    const/4 v0, 0x0

    iput-object v0, p0, La0/h;->V:La0/h;

    const/high16 v1, 0x7fc00000    # Float.NaN

    iput v1, p0, La0/h;->D:F

    const/4 v1, 0x0

    iput v1, p0, La0/h;->W:I

    iput v1, p0, La0/h;->X:I

    const/4 v2, 0x0

    iput v2, p0, La0/h;->Y:F

    const/4 v2, -0x1

    iput v2, p0, La0/h;->Z:I

    iput v1, p0, La0/h;->a0:I

    iput v1, p0, La0/h;->b0:I

    iput v1, p0, La0/h;->c0:I

    iput v1, p0, La0/h;->d0:I

    iput v1, p0, La0/h;->e0:I

    const/high16 v3, 0x3f000000    # 0.5f

    iput v3, p0, La0/h;->f0:F

    iput v3, p0, La0/h;->g0:F

    iget-object v3, p0, La0/h;->U:[La0/h$a;

    sget-object v4, La0/h$a;->a:La0/h$a;

    aput-object v4, v3, v1

    const/4 v5, 0x1

    aput-object v4, v3, v5

    iput-object v0, p0, La0/h;->h0:Landroid/view/View;

    iput v1, p0, La0/h;->i0:I

    iput v1, p0, La0/h;->k0:I

    iput v1, p0, La0/h;->l0:I

    iget-object v0, p0, La0/h;->m0:[F

    const/high16 v3, -0x40800000    # -1.0f

    aput v3, v0, v1

    aput v3, v0, v5

    iput v2, p0, La0/h;->o:I

    iput v2, p0, La0/h;->p:I

    iget-object v0, p0, La0/h;->C:[I

    const v3, 0x7fffffff

    aput v3, v0, v1

    aput v3, v0, v5

    iput v1, p0, La0/h;->r:I

    iput v1, p0, La0/h;->s:I

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, La0/h;->w:F

    iput v0, p0, La0/h;->z:F

    iput v3, p0, La0/h;->v:I

    iput v3, p0, La0/h;->y:I

    iput v1, p0, La0/h;->u:I

    iput v1, p0, La0/h;->x:I

    iput v2, p0, La0/h;->A:I

    iput v0, p0, La0/h;->B:F

    iget-object v0, p0, La0/h;->f:[Z

    aput-boolean v5, v0, v1

    aput-boolean v5, v0, v5

    iput-boolean v1, p0, La0/h;->G:Z

    iget-object v0, p0, La0/h;->T:[Z

    aput-boolean v1, v0, v1

    aput-boolean v1, v0, v5

    iput-boolean v5, p0, La0/h;->g:Z

    iget-object v0, p0, La0/h;->t:[I

    aput v1, v0, v1

    aput v1, v0, v5

    iput v2, p0, La0/h;->h:I

    iput v2, p0, La0/h;->i:I

    return-void
.end method

.method public final D()V
    .registers 5

    iget-object v0, p0, La0/h;->V:La0/h;

    if-eqz v0, :cond_d

    instance-of v1, v0, La0/i;

    if-eqz v1, :cond_d

    check-cast v0, La0/i;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_d
    iget-object v0, p0, La0/h;->S:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_14
    if-ge v2, v1, :cond_22

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La0/e;

    invoke-virtual {v3}, La0/e;->j()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    :cond_22
    return-void
.end method

.method public final E()V
    .registers 6

    const/4 v0, 0x0

    iput-boolean v0, p0, La0/h;->k:Z

    iput-boolean v0, p0, La0/h;->l:Z

    iput-boolean v0, p0, La0/h;->m:Z

    iput-boolean v0, p0, La0/h;->n:Z

    iget-object v1, p0, La0/h;->S:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_10
    if-ge v3, v2, :cond_1f

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La0/e;

    iput-boolean v0, v4, La0/e;->c:Z

    iput v0, v4, La0/e;->b:I

    add-int/lit8 v3, v3, 0x1

    goto :goto_10

    :cond_1f
    return-void
.end method

.method public F(Ly/c;)V
    .registers 2

    iget-object p1, p0, La0/h;->J:La0/e;

    invoke-virtual {p1}, La0/e;->k()V

    iget-object p1, p0, La0/h;->K:La0/e;

    invoke-virtual {p1}, La0/e;->k()V

    iget-object p1, p0, La0/h;->L:La0/e;

    invoke-virtual {p1}, La0/e;->k()V

    iget-object p1, p0, La0/h;->M:La0/e;

    invoke-virtual {p1}, La0/e;->k()V

    iget-object p1, p0, La0/h;->N:La0/e;

    invoke-virtual {p1}, La0/e;->k()V

    iget-object p1, p0, La0/h;->Q:La0/e;

    invoke-virtual {p1}, La0/e;->k()V

    iget-object p1, p0, La0/h;->O:La0/e;

    invoke-virtual {p1}, La0/e;->k()V

    iget-object p1, p0, La0/h;->P:La0/e;

    invoke-virtual {p1}, La0/e;->k()V

    return-void
.end method

.method public final I(I)V
    .registers 2

    iput p1, p0, La0/h;->c0:I

    if-lez p1, :cond_6

    const/4 p1, 0x1

    goto :goto_7

    :cond_6
    const/4 p1, 0x0

    :goto_7
    iput-boolean p1, p0, La0/h;->E:Z

    return-void
.end method

.method public final J(II)V
    .registers 4

    iget-boolean v0, p0, La0/h;->k:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, La0/h;->J:La0/e;

    invoke-virtual {v0, p1}, La0/e;->l(I)V

    iget-object v0, p0, La0/h;->L:La0/e;

    invoke-virtual {v0, p2}, La0/e;->l(I)V

    iput p1, p0, La0/h;->a0:I

    sub-int/2addr p2, p1

    iput p2, p0, La0/h;->W:I

    const/4 p1, 0x1

    iput-boolean p1, p0, La0/h;->k:Z

    return-void
.end method

.method public final K(II)V
    .registers 4

    iget-boolean v0, p0, La0/h;->l:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, La0/h;->K:La0/e;

    invoke-virtual {v0, p1}, La0/e;->l(I)V

    iget-object v0, p0, La0/h;->M:La0/e;

    invoke-virtual {v0, p2}, La0/e;->l(I)V

    iput p1, p0, La0/h;->b0:I

    sub-int/2addr p2, p1

    iput p2, p0, La0/h;->X:I

    iget-boolean p2, p0, La0/h;->E:Z

    if-eqz p2, :cond_20

    iget p2, p0, La0/h;->c0:I

    add-int/2addr p1, p2

    iget-object p2, p0, La0/h;->N:La0/e;

    invoke-virtual {p2, p1}, La0/e;->l(I)V

    :cond_20
    const/4 p1, 0x1

    iput-boolean p1, p0, La0/h;->l:Z

    return-void
.end method

.method public final L(I)V
    .registers 3

    iput p1, p0, La0/h;->X:I

    iget v0, p0, La0/h;->e0:I

    if-ge p1, v0, :cond_8

    iput v0, p0, La0/h;->X:I

    :cond_8
    return-void
.end method

.method public final M(La0/h$a;)V
    .registers 4

    iget-object v0, p0, La0/h;->U:[La0/h$a;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    return-void
.end method

.method public final N(La0/h$a;)V
    .registers 4

    iget-object v0, p0, La0/h;->U:[La0/h$a;

    const/4 v1, 0x1

    aput-object p1, v0, v1

    return-void
.end method

.method public final O(I)V
    .registers 3

    iput p1, p0, La0/h;->W:I

    iget v0, p0, La0/h;->d0:I

    if-ge p1, v0, :cond_8

    iput v0, p0, La0/h;->W:I

    :cond_8
    return-void
.end method

.method public P(ZZ)V
    .registers 10

    iget-object v0, p0, La0/h;->d:Lb0/l;

    iget-boolean v1, v0, Lb0/p;->g:Z

    and-int/2addr p1, v1

    iget-object v1, p0, La0/h;->e:Lb0/n;

    iget-boolean v2, v1, Lb0/p;->g:Z

    and-int/2addr p2, v2

    iget-object v2, v0, Lb0/p;->h:Lb0/f;

    iget v2, v2, Lb0/f;->g:I

    iget-object v3, v1, Lb0/p;->h:Lb0/f;

    iget v3, v3, Lb0/f;->g:I

    iget-object v0, v0, Lb0/p;->i:Lb0/f;

    iget v0, v0, Lb0/f;->g:I

    iget-object v1, v1, Lb0/p;->i:Lb0/f;

    iget v1, v1, Lb0/f;->g:I

    sub-int v4, v0, v2

    sub-int v5, v1, v3

    const/4 v6, 0x0

    if-ltz v4, :cond_38

    if-ltz v5, :cond_38

    const/high16 v4, -0x80000000

    if-eq v2, v4, :cond_38

    const v5, 0x7fffffff

    if-eq v2, v5, :cond_38

    if-eq v3, v4, :cond_38

    if-eq v3, v5, :cond_38

    if-eq v0, v4, :cond_38

    if-eq v0, v5, :cond_38

    if-eq v1, v4, :cond_38

    if-ne v1, v5, :cond_3c

    :cond_38
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :cond_3c
    sub-int/2addr v0, v2

    sub-int/2addr v1, v3

    if-eqz p1, :cond_42

    iput v2, p0, La0/h;->a0:I

    :cond_42
    if-eqz p2, :cond_46

    iput v3, p0, La0/h;->b0:I

    :cond_46
    iget v2, p0, La0/h;->i0:I

    const/16 v3, 0x8

    if-ne v2, v3, :cond_51

    iput v6, p0, La0/h;->W:I

    iput v6, p0, La0/h;->X:I

    return-void

    :cond_51
    sget-object v2, La0/h$a;->a:La0/h$a;

    iget-object v3, p0, La0/h;->U:[La0/h$a;

    if-eqz p1, :cond_68

    aget-object p1, v3, v6

    if-ne p1, v2, :cond_60

    iget p1, p0, La0/h;->W:I

    if-ge v0, p1, :cond_60

    move v0, p1

    :cond_60
    iput v0, p0, La0/h;->W:I

    iget p1, p0, La0/h;->d0:I

    if-ge v0, p1, :cond_68

    iput p1, p0, La0/h;->W:I

    :cond_68
    if-eqz p2, :cond_7c

    const/4 p1, 0x1

    aget-object p1, v3, p1

    if-ne p1, v2, :cond_74

    iget p1, p0, La0/h;->X:I

    if-ge v1, p1, :cond_74

    move v1, p1

    :cond_74
    iput v1, p0, La0/h;->X:I

    iget p1, p0, La0/h;->e0:I

    if-ge v1, p1, :cond_7c

    iput p1, p0, La0/h;->X:I

    :cond_7c
    return-void
.end method

.method public Q(Ly/d;Z)V
    .registers 9

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p0, La0/h;->J:La0/e;

    invoke-static {p1}, Ly/d;->n(Ljava/lang/Object;)I

    move-result p1

    iget-object v0, p0, La0/h;->K:La0/e;

    invoke-static {v0}, Ly/d;->n(Ljava/lang/Object;)I

    move-result v0

    iget-object v1, p0, La0/h;->L:La0/e;

    invoke-static {v1}, Ly/d;->n(Ljava/lang/Object;)I

    move-result v1

    iget-object v2, p0, La0/h;->M:La0/e;

    invoke-static {v2}, Ly/d;->n(Ljava/lang/Object;)I

    move-result v2

    if-eqz p2, :cond_31

    iget-object v3, p0, La0/h;->d:Lb0/l;

    if-eqz v3, :cond_31

    iget-object v4, v3, Lb0/p;->h:Lb0/f;

    iget-boolean v5, v4, Lb0/f;->j:Z

    if-eqz v5, :cond_31

    iget-object v3, v3, Lb0/p;->i:Lb0/f;

    iget-boolean v5, v3, Lb0/f;->j:Z

    if-eqz v5, :cond_31

    iget p1, v4, Lb0/f;->g:I

    iget v1, v3, Lb0/f;->g:I

    :cond_31
    if-eqz p2, :cond_47

    iget-object p2, p0, La0/h;->e:Lb0/n;

    if-eqz p2, :cond_47

    iget-object v3, p2, Lb0/p;->h:Lb0/f;

    iget-boolean v4, v3, Lb0/f;->j:Z

    if-eqz v4, :cond_47

    iget-object p2, p2, Lb0/p;->i:Lb0/f;

    iget-boolean v4, p2, Lb0/f;->j:Z

    if-eqz v4, :cond_47

    iget v0, v3, Lb0/f;->g:I

    iget v2, p2, Lb0/f;->g:I

    :cond_47
    sub-int p2, v1, p1

    sub-int v3, v2, v0

    const/4 v4, 0x0

    if-ltz p2, :cond_65

    if-ltz v3, :cond_65

    const/high16 p2, -0x80000000

    if-eq p1, p2, :cond_65

    const v3, 0x7fffffff

    if-eq p1, v3, :cond_65

    if-eq v0, p2, :cond_65

    if-eq v0, v3, :cond_65

    if-eq v1, p2, :cond_65

    if-eq v1, v3, :cond_65

    if-eq v2, p2, :cond_65

    if-ne v2, v3, :cond_69

    :cond_65
    const/4 p1, 0x0

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :cond_69
    sub-int/2addr v1, p1

    sub-int/2addr v2, v0

    iput p1, p0, La0/h;->a0:I

    iput v0, p0, La0/h;->b0:I

    iget p1, p0, La0/h;->i0:I

    const/16 p2, 0x8

    if-ne p1, p2, :cond_7a

    iput v4, p0, La0/h;->W:I

    iput v4, p0, La0/h;->X:I

    return-void

    :cond_7a
    iget-object p1, p0, La0/h;->U:[La0/h$a;

    aget-object p2, p1, v4

    sget-object v0, La0/h$a;->a:La0/h$a;

    if-ne p2, v0, :cond_87

    iget v3, p0, La0/h;->W:I

    if-ge v1, v3, :cond_87

    move v1, v3

    :cond_87
    const/4 v3, 0x1

    aget-object v4, p1, v3

    if-ne v4, v0, :cond_91

    iget v0, p0, La0/h;->X:I

    if-ge v2, v0, :cond_91

    move v2, v0

    :cond_91
    iput v1, p0, La0/h;->W:I

    iput v2, p0, La0/h;->X:I

    iget v0, p0, La0/h;->e0:I

    if-ge v2, v0, :cond_9b

    iput v0, p0, La0/h;->X:I

    :cond_9b
    iget v0, p0, La0/h;->d0:I

    if-ge v1, v0, :cond_a1

    iput v0, p0, La0/h;->W:I

    :cond_a1
    iget v0, p0, La0/h;->v:I

    sget-object v4, La0/h$a;->c:La0/h$a;

    if-lez v0, :cond_b1

    if-ne p2, v4, :cond_b1

    iget p2, p0, La0/h;->W:I

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    iput p2, p0, La0/h;->W:I

    :cond_b1
    iget p2, p0, La0/h;->y:I

    if-lez p2, :cond_c1

    aget-object p1, p1, v3

    if-ne p1, v4, :cond_c1

    iget p1, p0, La0/h;->X:I

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, La0/h;->X:I

    :cond_c1
    iget p1, p0, La0/h;->W:I

    if-eq v1, p1, :cond_c7

    iput p1, p0, La0/h;->h:I

    :cond_c7
    iget p1, p0, La0/h;->X:I

    if-eq v2, p1, :cond_cd

    iput p1, p0, La0/h;->i:I

    :cond_cd
    return-void
.end method

.method public final a(La0/i;Ly/d;Ljava/util/HashSet;IZ)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "La0/i;",
            "Ly/d;",
            "Ljava/util/HashSet<",
            "La0/h;",
            ">;IZ)V"
        }
    .end annotation

    if-eqz p5, :cond_19

    invoke-virtual {p3, p0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    goto/16 :goto_c2

    :cond_a
    invoke-static {p1, p2, p0}, La0/m;->a(La0/i;Ly/d;La0/h;)V

    invoke-virtual {p3, p0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    const/16 v0, 0x40

    invoke-virtual {p1, v0}, La0/i;->W(I)Z

    move-result v0

    invoke-virtual {p0, p2, v0}, La0/h;->b(Ly/d;Z)V

    :cond_19
    if-nez p4, :cond_5d

    iget-object v0, p0, La0/h;->J:La0/e;

    iget-object v0, v0, La0/e;->a:Ljava/util/HashSet;

    if-eqz v0, :cond_3c

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_25
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La0/e;

    iget-object v1, v1, La0/e;->d:La0/h;

    const/4 v6, 0x1

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    invoke-virtual/range {v1 .. v6}, La0/h;->a(La0/i;Ly/d;Ljava/util/HashSet;IZ)V

    goto :goto_25

    :cond_3c
    iget-object v0, p0, La0/h;->L:La0/e;

    iget-object v0, v0, La0/e;->a:Ljava/util/HashSet;

    if-eqz v0, :cond_c2

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_46
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_c2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La0/e;

    iget-object v1, v1, La0/e;->d:La0/h;

    const/4 v6, 0x1

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    invoke-virtual/range {v1 .. v6}, La0/h;->a(La0/i;Ly/d;Ljava/util/HashSet;IZ)V

    goto :goto_46

    :cond_5d
    iget-object v0, p0, La0/h;->K:La0/e;

    iget-object v0, v0, La0/e;->a:Ljava/util/HashSet;

    if-eqz v0, :cond_7e

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_67
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La0/e;

    iget-object v1, v1, La0/e;->d:La0/h;

    const/4 v6, 0x1

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    invoke-virtual/range {v1 .. v6}, La0/h;->a(La0/i;Ly/d;Ljava/util/HashSet;IZ)V

    goto :goto_67

    :cond_7e
    iget-object v0, p0, La0/h;->M:La0/e;

    iget-object v0, v0, La0/e;->a:Ljava/util/HashSet;

    if-eqz v0, :cond_9f

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_88
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La0/e;

    iget-object v1, v1, La0/e;->d:La0/h;

    const/4 v6, 0x1

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    invoke-virtual/range {v1 .. v6}, La0/h;->a(La0/i;Ly/d;Ljava/util/HashSet;IZ)V

    goto :goto_88

    :cond_9f
    iget-object v0, p0, La0/h;->N:La0/e;

    iget-object v0, v0, La0/e;->a:Ljava/util/HashSet;

    if-eqz v0, :cond_c2

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_c2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La0/e;

    iget-object v1, v1, La0/e;->d:La0/h;

    const/4 v6, 0x1

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    :try_start_bc
    invoke-virtual/range {v1 .. v6}, La0/h;->a(La0/i;Ly/d;Ljava/util/HashSet;IZ)V
    :try_end_bf
    .catchall {:try_start_bc .. :try_end_bf} :catchall_c0

    goto :goto_a9

    :catchall_c0
    move-exception v0

    throw v0

    :cond_c2
    :goto_c2
    return-void
.end method

.method public b(Ly/d;Z)V
    .registers 64

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, La0/h;->J:La0/e;

    invoke-virtual {v1, v2}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v3

    iget-object v4, v0, La0/h;->L:La0/e;

    invoke-virtual {v1, v4}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v5

    iget-object v6, v0, La0/h;->K:La0/e;

    invoke-virtual {v1, v6}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v7

    iget-object v8, v0, La0/h;->M:La0/e;

    invoke-virtual {v1, v8}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v9

    iget-object v10, v0, La0/h;->N:La0/e;

    invoke-virtual {v1, v10}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v11

    iget-object v12, v0, La0/h;->V:La0/h;

    sget-object v14, La0/h$a;->b:La0/h$a;

    const/4 v15, 0x1

    if-eqz v12, :cond_56

    iget-object v12, v12, La0/h;->U:[La0/h$a;

    const/16 v18, 0x0

    aget-object v13, v12, v18

    if-ne v13, v14, :cond_33

    const/4 v13, 0x1

    goto :goto_34

    :cond_33
    const/4 v13, 0x0

    :goto_34
    aget-object v12, v12, v15

    if-ne v12, v14, :cond_3b

    const/16 v19, 0x1

    goto :goto_3d

    :cond_3b
    const/16 v19, 0x0

    :goto_3d
    iget v12, v0, La0/h;->q:I

    if-eq v12, v15, :cond_52

    const/4 v15, 0x2

    const/16 v20, 0x1

    if-eq v12, v15, :cond_4f

    const/4 v15, 0x3

    if-eq v12, v15, :cond_4c

    move/from16 v12, v19

    goto :goto_5b

    :cond_4c
    :goto_4c
    const/4 v12, 0x0

    :goto_4d
    const/4 v13, 0x0

    goto :goto_5b

    :cond_4f
    move/from16 v12, v19

    goto :goto_4d

    :cond_52
    const/16 v20, 0x1

    const/4 v12, 0x0

    goto :goto_5b

    :cond_56
    const/16 v18, 0x0

    const/16 v20, 0x1

    goto :goto_4c

    :goto_5b
    iget v15, v0, La0/h;->i0:I

    move/from16 v19, v12

    iget-object v12, v0, La0/h;->T:[Z

    move-object/from16 v21, v12

    const/16 v12, 0x8

    if-ne v15, v12, :cond_96

    iget-object v15, v0, La0/h;->S:Ljava/util/ArrayList;

    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v12

    move/from16 v23, v13

    const/4 v13, 0x0

    :goto_70
    if-ge v13, v12, :cond_8d

    invoke-virtual {v15, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v24

    move/from16 v25, v12

    move-object/from16 v12, v24

    check-cast v12, La0/e;

    iget-object v12, v12, La0/e;->a:Ljava/util/HashSet;

    if-nez v12, :cond_81

    goto :goto_88

    :cond_81
    invoke-virtual {v12}, Ljava/util/HashSet;->size()I

    move-result v12

    if-lez v12, :cond_88

    goto :goto_98

    :cond_88
    :goto_88
    add-int/lit8 v13, v13, 0x1

    move/from16 v12, v25

    goto :goto_70

    :cond_8d
    aget-boolean v12, v21, v18

    if-nez v12, :cond_98

    aget-boolean v12, v21, v20

    if-nez v12, :cond_98

    return-void

    :cond_96
    move/from16 v23, v13

    :cond_98
    :goto_98
    iget-boolean v12, v0, La0/h;->k:Z

    if-nez v12, :cond_a0

    iget-boolean v13, v0, La0/h;->l:Z

    if-eqz v13, :cond_17d

    :cond_a0
    if-eqz v12, :cond_fd

    iget v12, v0, La0/h;->a0:I

    invoke-virtual {v1, v3, v12}, Ly/d;->d(Ly/f;I)V

    iget v12, v0, La0/h;->a0:I

    iget v13, v0, La0/h;->W:I

    add-int/2addr v12, v13

    invoke-virtual {v1, v5, v12}, Ly/d;->d(Ly/f;I)V

    if-eqz v23, :cond_fd

    iget-object v12, v0, La0/h;->V:La0/h;

    if-eqz v12, :cond_fd

    check-cast v12, La0/i;

    iget-object v13, v12, La0/i;->I0:Ljava/lang/ref/WeakReference;

    if-eqz v13, :cond_d3

    invoke-virtual {v13}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v13

    if-eqz v13, :cond_d3

    invoke-virtual {v2}, La0/e;->d()I

    move-result v13

    iget-object v15, v12, La0/i;->I0:Ljava/lang/ref/WeakReference;

    invoke-virtual {v15}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, La0/e;

    invoke-virtual {v15}, La0/e;->d()I

    move-result v15

    if-le v13, v15, :cond_da

    :cond_d3
    new-instance v13, Ljava/lang/ref/WeakReference;

    invoke-direct {v13, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v13, v12, La0/i;->I0:Ljava/lang/ref/WeakReference;

    :cond_da
    iget-object v13, v12, La0/i;->K0:Ljava/lang/ref/WeakReference;

    if-eqz v13, :cond_f6

    invoke-virtual {v13}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v13

    if-eqz v13, :cond_f6

    invoke-virtual {v4}, La0/e;->d()I

    move-result v13

    iget-object v15, v12, La0/i;->K0:Ljava/lang/ref/WeakReference;

    invoke-virtual {v15}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, La0/e;

    invoke-virtual {v15}, La0/e;->d()I

    move-result v15

    if-le v13, v15, :cond_fd

    :cond_f6
    new-instance v13, Ljava/lang/ref/WeakReference;

    invoke-direct {v13, v4}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v13, v12, La0/i;->K0:Ljava/lang/ref/WeakReference;

    :cond_fd
    iget-boolean v12, v0, La0/h;->l:Z

    if-eqz v12, :cond_16f

    iget v12, v0, La0/h;->b0:I

    invoke-virtual {v1, v7, v12}, Ly/d;->d(Ly/f;I)V

    iget v12, v0, La0/h;->b0:I

    iget v13, v0, La0/h;->X:I

    add-int/2addr v12, v13

    invoke-virtual {v1, v9, v12}, Ly/d;->d(Ly/f;I)V

    iget-object v12, v10, La0/e;->a:Ljava/util/HashSet;

    if-nez v12, :cond_113

    goto :goto_121

    :cond_113
    invoke-virtual {v12}, Ljava/util/HashSet;->size()I

    move-result v12

    if-lez v12, :cond_121

    iget v12, v0, La0/h;->b0:I

    iget v13, v0, La0/h;->c0:I

    add-int/2addr v12, v13

    invoke-virtual {v1, v11, v12}, Ly/d;->d(Ly/f;I)V

    :cond_121
    :goto_121
    if-eqz v19, :cond_16f

    iget-object v12, v0, La0/h;->V:La0/h;

    if-eqz v12, :cond_16f

    check-cast v12, La0/i;

    iget-object v13, v12, La0/i;->H0:Ljava/lang/ref/WeakReference;

    if-eqz v13, :cond_145

    invoke-virtual {v13}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v13

    if-eqz v13, :cond_145

    invoke-virtual {v6}, La0/e;->d()I

    move-result v13

    iget-object v15, v12, La0/i;->H0:Ljava/lang/ref/WeakReference;

    invoke-virtual {v15}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, La0/e;

    invoke-virtual {v15}, La0/e;->d()I

    move-result v15

    if-le v13, v15, :cond_14c

    :cond_145
    new-instance v13, Ljava/lang/ref/WeakReference;

    invoke-direct {v13, v6}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v13, v12, La0/i;->H0:Ljava/lang/ref/WeakReference;

    :cond_14c
    iget-object v13, v12, La0/i;->J0:Ljava/lang/ref/WeakReference;

    if-eqz v13, :cond_168

    invoke-virtual {v13}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v13

    if-eqz v13, :cond_168

    invoke-virtual {v8}, La0/e;->d()I

    move-result v13

    iget-object v15, v12, La0/i;->J0:Ljava/lang/ref/WeakReference;

    invoke-virtual {v15}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, La0/e;

    invoke-virtual {v15}, La0/e;->d()I

    move-result v15

    if-le v13, v15, :cond_16f

    :cond_168
    new-instance v13, Ljava/lang/ref/WeakReference;

    invoke-direct {v13, v8}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v13, v12, La0/i;->J0:Ljava/lang/ref/WeakReference;

    :cond_16f
    iget-boolean v12, v0, La0/h;->k:Z

    if-eqz v12, :cond_17d

    iget-boolean v12, v0, La0/h;->l:Z

    if-eqz v12, :cond_17d

    const/4 v12, 0x0

    iput-boolean v12, v0, La0/h;->k:Z

    iput-boolean v12, v0, La0/h;->l:Z

    return-void

    :cond_17d
    iget-object v12, v0, La0/h;->f:[Z

    if-eqz p2, :cond_20f

    iget-object v13, v0, La0/h;->d:Lb0/l;

    if-eqz v13, :cond_20f

    iget-object v15, v0, La0/h;->e:Lb0/n;

    if-eqz v15, :cond_20f

    move-object/from16 v24, v10

    iget-object v10, v13, Lb0/p;->h:Lb0/f;

    move-object/from16 v25, v12

    iget-boolean v12, v10, Lb0/f;->j:Z

    if-eqz v12, :cond_20d

    iget-object v12, v13, Lb0/p;->i:Lb0/f;

    iget-boolean v12, v12, Lb0/f;->j:Z

    if-eqz v12, :cond_20d

    iget-object v12, v15, Lb0/p;->h:Lb0/f;

    iget-boolean v12, v12, Lb0/f;->j:Z

    if-eqz v12, :cond_20d

    iget-object v12, v15, Lb0/p;->i:Lb0/f;

    iget-boolean v12, v12, Lb0/f;->j:Z

    if-eqz v12, :cond_20d

    iget v2, v10, Lb0/f;->g:I

    invoke-virtual {v1, v3, v2}, Ly/d;->d(Ly/f;I)V

    iget-object v2, v0, La0/h;->d:Lb0/l;

    iget-object v2, v2, Lb0/p;->i:Lb0/f;

    iget v2, v2, Lb0/f;->g:I

    invoke-virtual {v1, v5, v2}, Ly/d;->d(Ly/f;I)V

    iget-object v2, v0, La0/h;->e:Lb0/n;

    iget-object v2, v2, Lb0/p;->h:Lb0/f;

    iget v2, v2, Lb0/f;->g:I

    invoke-virtual {v1, v7, v2}, Ly/d;->d(Ly/f;I)V

    iget-object v2, v0, La0/h;->e:Lb0/n;

    iget-object v2, v2, Lb0/p;->i:Lb0/f;

    iget v2, v2, Lb0/f;->g:I

    invoke-virtual {v1, v9, v2}, Ly/d;->d(Ly/f;I)V

    iget-object v2, v0, La0/h;->e:Lb0/n;

    iget-object v2, v2, Lb0/n;->k:Lb0/f;

    iget v2, v2, Lb0/f;->g:I

    invoke-virtual {v1, v11, v2}, Ly/d;->d(Ly/f;I)V

    iget-object v2, v0, La0/h;->V:La0/h;

    if-eqz v2, :cond_207

    if-eqz v23, :cond_1ec

    const/4 v12, 0x0

    aget-boolean v2, v25, v12

    if-eqz v2, :cond_1ec

    invoke-virtual {v0}, La0/h;->x()Z

    move-result v2

    if-nez v2, :cond_1ec

    iget-object v2, v0, La0/h;->V:La0/h;

    iget-object v2, v2, La0/h;->L:La0/e;

    invoke-virtual {v1, v2}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v2

    const/16 v3, 0x8

    invoke-virtual {v1, v2, v5, v12, v3}, Ly/d;->f(Ly/f;Ly/f;II)V

    :cond_1ec
    if-eqz v19, :cond_207

    aget-boolean v2, v25, v20

    if-eqz v2, :cond_207

    invoke-virtual {v0}, La0/h;->y()Z

    move-result v2

    if-nez v2, :cond_207

    iget-object v2, v0, La0/h;->V:La0/h;

    iget-object v2, v2, La0/h;->M:La0/e;

    invoke-virtual {v1, v2}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v2

    const/16 v3, 0x8

    const/4 v12, 0x0

    invoke-virtual {v1, v2, v9, v12, v3}, Ly/d;->f(Ly/f;Ly/f;II)V

    goto :goto_208

    :cond_207
    const/4 v12, 0x0

    :goto_208
    iput-boolean v12, v0, La0/h;->k:Z

    iput-boolean v12, v0, La0/h;->l:Z

    return-void

    :cond_20d
    :goto_20d
    const/4 v12, 0x0

    goto :goto_214

    :cond_20f
    move-object/from16 v24, v10

    move-object/from16 v25, v12

    goto :goto_20d

    :goto_214
    iget-object v10, v0, La0/h;->V:La0/h;

    if-eqz v10, :cond_288

    invoke-virtual {v0, v12}, La0/h;->w(I)Z

    move-result v10

    if-eqz v10, :cond_228

    iget-object v10, v0, La0/h;->V:La0/h;

    check-cast v10, La0/i;

    invoke-virtual {v10, v0, v12}, La0/i;->S(La0/h;I)V

    const/4 v10, 0x1

    :goto_226
    const/4 v12, 0x1

    goto :goto_22d

    :cond_228
    invoke-virtual {v0}, La0/h;->x()Z

    move-result v10

    goto :goto_226

    :goto_22d
    invoke-virtual {v0, v12}, La0/h;->w(I)Z

    move-result v13

    if-eqz v13, :cond_23c

    iget-object v13, v0, La0/h;->V:La0/h;

    check-cast v13, La0/i;

    invoke-virtual {v13, v0, v12}, La0/i;->S(La0/h;I)V

    const/4 v12, 0x1

    goto :goto_240

    :cond_23c
    invoke-virtual {v0}, La0/h;->y()Z

    move-result v12

    :goto_240
    if-nez v10, :cond_262

    if-eqz v23, :cond_262

    iget v13, v0, La0/h;->i0:I

    const/16 v15, 0x8

    if-eq v13, v15, :cond_262

    iget-object v13, v2, La0/e;->f:La0/e;

    if-nez v13, :cond_262

    iget-object v13, v4, La0/e;->f:La0/e;

    if-nez v13, :cond_262

    iget-object v13, v0, La0/h;->V:La0/h;

    iget-object v13, v13, La0/h;->L:La0/e;

    invoke-virtual {v1, v13}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v13

    move-object/from16 v26, v2

    const/4 v2, 0x0

    const/4 v15, 0x1

    invoke-virtual {v1, v13, v5, v2, v15}, Ly/d;->f(Ly/f;Ly/f;II)V

    goto :goto_264

    :cond_262
    move-object/from16 v26, v2

    :goto_264
    if-nez v12, :cond_285

    if-eqz v19, :cond_285

    iget v2, v0, La0/h;->i0:I

    const/16 v15, 0x8

    if-eq v2, v15, :cond_285

    iget-object v2, v6, La0/e;->f:La0/e;

    if-nez v2, :cond_285

    iget-object v2, v8, La0/e;->f:La0/e;

    if-nez v2, :cond_285

    if-nez v24, :cond_285

    iget-object v2, v0, La0/h;->V:La0/h;

    iget-object v2, v2, La0/h;->M:La0/e;

    invoke-virtual {v1, v2}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v2

    const/4 v13, 0x0

    const/4 v15, 0x1

    invoke-virtual {v1, v2, v9, v13, v15}, Ly/d;->f(Ly/f;Ly/f;II)V

    :cond_285
    move v2, v12

    move v12, v10

    goto :goto_28c

    :cond_288
    move-object/from16 v26, v2

    const/4 v2, 0x0

    const/4 v12, 0x0

    :goto_28c
    iget v10, v0, La0/h;->W:I

    iget v13, v0, La0/h;->d0:I

    if-ge v10, v13, :cond_293

    goto :goto_294

    :cond_293
    move v13, v10

    :goto_294
    iget v15, v0, La0/h;->X:I

    move/from16 v27, v2

    iget v2, v0, La0/h;->e0:I

    if-ge v15, v2, :cond_29f

    move/from16 v28, v2

    goto :goto_2a1

    :cond_29f
    move/from16 v28, v15

    :goto_2a1
    iget-object v2, v0, La0/h;->U:[La0/h$a;

    move-object/from16 v29, v2

    const/16 v18, 0x0

    aget-object v2, v29, v18

    move-object/from16 v30, v4

    sget-object v4, La0/h$a;->c:La0/h$a;

    if-eq v2, v4, :cond_2b6

    const/16 v31, 0x1

    :goto_2b1
    move-object/from16 v32, v6

    const/16 v20, 0x1

    goto :goto_2b9

    :cond_2b6
    const/16 v31, 0x0

    goto :goto_2b1

    :goto_2b9
    aget-object v6, v29, v20

    if-eq v6, v4, :cond_2c2

    const/16 v33, 0x1

    :goto_2bf
    move-object/from16 v34, v7

    goto :goto_2c5

    :cond_2c2
    const/16 v33, 0x0

    goto :goto_2bf

    :goto_2c5
    iget v7, v0, La0/h;->Z:I

    iput v7, v0, La0/h;->A:I

    move-object/from16 v35, v8

    iget v8, v0, La0/h;->Y:F

    iput v8, v0, La0/h;->B:F

    move/from16 v36, v8

    iget v8, v0, La0/h;->r:I

    move/from16 v37, v8

    iget v8, v0, La0/h;->s:I

    const/16 v38, 0x0

    move/from16 v39, v8

    const/high16 v40, 0x3f800000    # 1.0f

    cmpl-float v38, v36, v38

    if-lez v38, :cond_3eb

    iget v8, v0, La0/h;->i0:I

    move-object/from16 v41, v9

    const/16 v9, 0x8

    if-eq v8, v9, :cond_3e8

    if-ne v2, v4, :cond_2ef

    if-nez v37, :cond_2ef

    const/4 v8, 0x3

    goto :goto_2f1

    :cond_2ef
    move/from16 v8, v37

    :goto_2f1
    if-ne v6, v4, :cond_2f7

    if-nez v39, :cond_2f7

    const/4 v9, 0x3

    goto :goto_2f9

    :cond_2f7
    move/from16 v9, v39

    :goto_2f9
    if-ne v2, v4, :cond_3a9

    if-ne v6, v4, :cond_3a9

    move-object/from16 v42, v11

    const/4 v11, 0x3

    if-ne v8, v11, :cond_3ab

    if-ne v9, v11, :cond_3ab

    const/4 v11, -0x1

    if-ne v7, v11, :cond_31c

    if-eqz v31, :cond_30f

    if-nez v33, :cond_30f

    const/4 v2, 0x0

    iput v2, v0, La0/h;->A:I

    goto :goto_31c

    :cond_30f
    if-nez v31, :cond_31c

    if-eqz v33, :cond_31c

    const/4 v15, 0x1

    iput v15, v0, La0/h;->A:I

    if-ne v7, v11, :cond_31c

    div-float v2, v40, v36

    iput v2, v0, La0/h;->B:F

    :cond_31c
    :goto_31c
    iget v2, v0, La0/h;->A:I

    if-nez v2, :cond_32e

    invoke-virtual/range {v32 .. v32}, La0/e;->h()Z

    move-result v2

    if-eqz v2, :cond_32c

    invoke-virtual/range {v35 .. v35}, La0/e;->h()Z

    move-result v2

    if-nez v2, :cond_32e

    :cond_32c
    const/4 v15, 0x1

    goto :goto_330

    :cond_32e
    const/4 v15, 0x1

    goto :goto_333

    :goto_330
    iput v15, v0, La0/h;->A:I

    goto :goto_346

    :goto_333
    iget v2, v0, La0/h;->A:I

    if-ne v2, v15, :cond_346

    invoke-virtual/range {v26 .. v26}, La0/e;->h()Z

    move-result v2

    if-eqz v2, :cond_343

    invoke-virtual/range {v30 .. v30}, La0/e;->h()Z

    move-result v2

    if-nez v2, :cond_346

    :cond_343
    const/4 v2, 0x0

    iput v2, v0, La0/h;->A:I

    :cond_346
    :goto_346
    iget v2, v0, La0/h;->A:I

    const/4 v11, -0x1

    if-ne v2, v11, :cond_388

    invoke-virtual/range {v32 .. v32}, La0/e;->h()Z

    move-result v2

    if-eqz v2, :cond_363

    invoke-virtual/range {v35 .. v35}, La0/e;->h()Z

    move-result v2

    if-eqz v2, :cond_363

    invoke-virtual/range {v26 .. v26}, La0/e;->h()Z

    move-result v2

    if-eqz v2, :cond_363

    invoke-virtual/range {v30 .. v30}, La0/e;->h()Z

    move-result v2

    if-nez v2, :cond_388

    :cond_363
    invoke-virtual/range {v32 .. v32}, La0/e;->h()Z

    move-result v2

    if-eqz v2, :cond_373

    invoke-virtual/range {v35 .. v35}, La0/e;->h()Z

    move-result v2

    if-eqz v2, :cond_373

    const/4 v2, 0x0

    iput v2, v0, La0/h;->A:I

    goto :goto_388

    :cond_373
    invoke-virtual/range {v26 .. v26}, La0/e;->h()Z

    move-result v2

    if-eqz v2, :cond_388

    invoke-virtual/range {v30 .. v30}, La0/e;->h()Z

    move-result v2

    if-eqz v2, :cond_388

    iget v2, v0, La0/h;->B:F

    div-float v2, v40, v2

    iput v2, v0, La0/h;->B:F

    const/4 v15, 0x1

    iput v15, v0, La0/h;->A:I

    :cond_388
    :goto_388
    iget v2, v0, La0/h;->A:I

    const/4 v11, -0x1

    if-ne v2, v11, :cond_3e5

    iget v2, v0, La0/h;->u:I

    if-lez v2, :cond_399

    iget v6, v0, La0/h;->x:I

    if-nez v6, :cond_399

    const/4 v6, 0x0

    iput v6, v0, La0/h;->A:I

    goto :goto_3e5

    :cond_399
    if-nez v2, :cond_3e5

    iget v2, v0, La0/h;->x:I

    if-lez v2, :cond_3e5

    iget v2, v0, La0/h;->B:F

    div-float v2, v40, v2

    iput v2, v0, La0/h;->B:F

    const/4 v15, 0x1

    iput v15, v0, La0/h;->A:I

    goto :goto_3e5

    :cond_3a9
    move-object/from16 v42, v11

    :cond_3ab
    if-ne v2, v4, :cond_3c5

    const/4 v11, 0x3

    if-ne v8, v11, :cond_3c5

    const/4 v11, 0x0

    iput v11, v0, La0/h;->A:I

    int-to-float v2, v15

    mul-float v2, v2, v36

    float-to-int v2, v2

    move v13, v2

    move/from16 v2, v23

    if-eq v6, v4, :cond_3c2

    const/4 v8, 0x4

    const/16 v30, 0x0

    :goto_3bf
    move/from16 v23, v9

    goto :goto_3f5

    :cond_3c2
    :goto_3c2
    const/16 v30, 0x1

    goto :goto_3bf

    :cond_3c5
    if-ne v6, v4, :cond_3e5

    const/4 v11, 0x3

    if-ne v9, v11, :cond_3e5

    const/4 v15, 0x1

    iput v15, v0, La0/h;->A:I

    const/4 v11, -0x1

    if-ne v7, v11, :cond_3d4

    div-float v6, v40, v36

    iput v6, v0, La0/h;->B:F

    :cond_3d4
    iget v6, v0, La0/h;->B:F

    int-to-float v7, v10

    mul-float v6, v6, v7

    float-to-int v6, v6

    move/from16 v28, v6

    if-eq v2, v4, :cond_3e5

    move/from16 v2, v23

    const/16 v23, 0x4

    :goto_3e2
    const/16 v30, 0x0

    goto :goto_3f5

    :cond_3e5
    :goto_3e5
    move/from16 v2, v23

    goto :goto_3c2

    :cond_3e8
    :goto_3e8
    move-object/from16 v42, v11

    goto :goto_3ee

    :cond_3eb
    move-object/from16 v41, v9

    goto :goto_3e8

    :goto_3ee
    move/from16 v2, v23

    move/from16 v8, v37

    move/from16 v23, v39

    goto :goto_3e2

    :goto_3f5
    iget-object v6, v0, La0/h;->t:[I

    const/16 v18, 0x0

    aput v8, v6, v18

    const/16 v20, 0x1

    aput v23, v6, v20

    if-eqz v30, :cond_40c

    iget v6, v0, La0/h;->A:I

    const/4 v11, -0x1

    if-eqz v6, :cond_408

    if-ne v6, v11, :cond_40d

    :cond_408
    const/16 v17, 0x1

    :goto_40a
    const/4 v15, 0x2

    goto :goto_410

    :cond_40c
    const/4 v11, -0x1

    :cond_40d
    const/16 v17, 0x0

    goto :goto_40a

    :goto_410
    if-eqz v30, :cond_41e

    iget v6, v0, La0/h;->A:I

    const/4 v7, 0x1

    if-eq v6, v7, :cond_419

    if-ne v6, v11, :cond_41e

    :cond_419
    const/16 v31, 0x1

    :goto_41b
    const/16 v18, 0x0

    goto :goto_421

    :cond_41e
    const/16 v31, 0x0

    goto :goto_41b

    :goto_421
    aget-object v6, v29, v18

    if-ne v6, v14, :cond_42b

    instance-of v6, v0, La0/i;

    if-eqz v6, :cond_42b

    const/4 v9, 0x1

    goto :goto_42c

    :cond_42b
    const/4 v9, 0x0

    :goto_42c
    if-eqz v9, :cond_42f

    const/4 v13, 0x0

    :cond_42f
    iget-object v6, v0, La0/h;->Q:La0/e;

    invoke-virtual {v6}, La0/e;->h()Z

    move-result v7

    const/16 v20, 0x1

    xor-int/lit8 v7, v7, 0x1

    move-object/from16 v10, v21

    const/16 v18, 0x0

    aget-boolean v21, v10, v18

    aget-boolean v32, v10, v20

    iget v10, v0, La0/h;->o:I

    iget-object v11, v0, La0/h;->C:[I

    const/16 v33, 0x0

    if-eq v10, v15, :cond_542

    iget-boolean v10, v0, La0/h;->k:Z

    if-nez v10, :cond_542

    if-eqz p2, :cond_4b6

    iget-object v10, v0, La0/h;->d:Lb0/l;

    if-eqz v10, :cond_4b6

    iget-object v15, v10, Lb0/p;->h:Lb0/f;

    move/from16 v26, v2

    iget-boolean v2, v15, Lb0/f;->j:Z

    if-eqz v2, :cond_461

    iget-object v2, v10, Lb0/p;->i:Lb0/f;

    iget-boolean v2, v2, Lb0/f;->j:Z

    if-nez v2, :cond_464

    :cond_461
    :goto_461
    const/16 v15, 0x8

    goto :goto_4b9

    :cond_464
    if-eqz p2, :cond_492

    iget v2, v15, Lb0/f;->g:I

    invoke-virtual {v1, v3, v2}, Ly/d;->d(Ly/f;I)V

    iget-object v2, v0, La0/h;->d:Lb0/l;

    iget-object v2, v2, Lb0/p;->i:Lb0/f;

    iget v2, v2, Lb0/f;->g:I

    invoke-virtual {v1, v5, v2}, Ly/d;->d(Ly/f;I)V

    iget-object v2, v0, La0/h;->V:La0/h;

    if-eqz v2, :cond_492

    if-eqz v26, :cond_492

    const/4 v2, 0x0

    aget-boolean v9, v25, v2

    if-eqz v9, :cond_492

    invoke-virtual {v0}, La0/h;->x()Z

    move-result v9

    if-nez v9, :cond_492

    iget-object v9, v0, La0/h;->V:La0/h;

    iget-object v9, v9, La0/h;->L:La0/e;

    invoke-virtual {v1, v9}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v9

    const/16 v15, 0x8

    invoke-virtual {v1, v9, v5, v2, v15}, Ly/d;->f(Ly/f;Ly/f;II)V

    :cond_492
    move-object/from16 v50, v3

    move-object/from16 v58, v4

    move-object/from16 v51, v5

    move-object/from16 v47, v6

    move/from16 v22, v8

    move-object/from16 v48, v11

    move/from16 v20, v12

    move-object/from16 v55, v14

    move-object/from16 v57, v24

    move/from16 v2, v26

    :goto_4a6
    move/from16 v18, v27

    move-object/from16 v52, v34

    move-object/from16 v56, v35

    move-object/from16 v53, v41

    move-object/from16 v54, v42

    move/from16 v27, v7

    move-object/from16 v34, v25

    goto/16 :goto_556

    :cond_4b6
    move/from16 v26, v2

    goto :goto_461

    :goto_4b9
    iget-object v2, v0, La0/h;->V:La0/h;

    if-eqz v2, :cond_4c4

    iget-object v2, v2, La0/h;->L:La0/e;

    invoke-virtual {v1, v2}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v2

    goto :goto_4c6

    :cond_4c4
    move-object/from16 v2, v33

    :goto_4c6
    iget-object v10, v0, La0/h;->V:La0/h;

    if-eqz v10, :cond_4d5

    iget-object v10, v10, La0/h;->J:La0/e;

    invoke-virtual {v1, v10}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v10

    :goto_4d0
    move-object/from16 v22, v5

    const/16 v18, 0x0

    goto :goto_4d8

    :cond_4d5
    move-object/from16 v10, v33

    goto :goto_4d0

    :goto_4d8
    aget-boolean v5, v25, v18

    move-object/from16 v36, v22

    move/from16 v22, v8

    aget-object v8, v29, v18

    move/from16 v37, v19

    move/from16 v19, v12

    iget v12, v0, La0/h;->a0:I

    move-object/from16 v38, v14

    iget v14, v0, La0/h;->d0:I

    const/16 v39, 0x8

    aget v15, v11, v18

    iget v1, v0, La0/h;->f0:F

    move/from16 v43, v1

    const/16 v20, 0x1

    aget-object v1, v29, v20

    if-ne v1, v4, :cond_4fa

    const/16 v18, 0x1

    :cond_4fa
    iget v1, v0, La0/h;->u:I

    move/from16 v44, v1

    iget v1, v0, La0/h;->v:I

    move/from16 v45, v1

    iget v1, v0, La0/h;->w:F

    move/from16 v20, v27

    const/16 v46, 0x1

    move/from16 v27, v7

    move-object v7, v2

    const/4 v2, 0x1

    move-object/from16 v47, v6

    move-object v6, v10

    iget-object v10, v0, La0/h;->J:La0/e;

    move-object/from16 v48, v11

    iget-object v11, v0, La0/h;->L:La0/e;

    move-object/from16 v50, v3

    move-object/from16 v58, v4

    move-object/from16 v57, v24

    move/from16 v3, v26

    move-object/from16 v52, v34

    move-object/from16 v56, v35

    move-object/from16 v51, v36

    move/from16 v4, v37

    move-object/from16 v55, v38

    move-object/from16 v53, v41

    move-object/from16 v54, v42

    move/from16 v16, v43

    move/from16 v24, v44

    move/from16 v26, v1

    move-object/from16 v34, v25

    move/from16 v25, v45

    move-object/from16 v1, p1

    invoke-virtual/range {v0 .. v27}, La0/h;->d(Ly/d;ZZZZLy/f;Ly/f;La0/h$a;ZLa0/e;La0/e;IIIIFZZZZZIIIIFZ)V

    move v2, v3

    move/from16 v18, v20

    move/from16 v20, v19

    move/from16 v19, v4

    goto :goto_556

    :cond_542
    move-object/from16 v50, v3

    move-object/from16 v58, v4

    move-object/from16 v51, v5

    move-object/from16 v47, v6

    move/from16 v22, v8

    move-object/from16 v48, v11

    move/from16 v20, v12

    move-object/from16 v55, v14

    move-object/from16 v57, v24

    goto/16 :goto_4a6

    :goto_556
    if-eqz p2, :cond_5a9

    iget-object v3, v0, La0/h;->e:Lb0/n;

    if-eqz v3, :cond_5a9

    iget-object v4, v3, Lb0/p;->h:Lb0/f;

    iget-boolean v5, v4, Lb0/f;->j:Z

    if-eqz v5, :cond_5a9

    iget-object v3, v3, Lb0/p;->i:Lb0/f;

    iget-boolean v3, v3, Lb0/f;->j:Z

    if-eqz v3, :cond_5a9

    iget v3, v4, Lb0/f;->g:I

    move-object/from16 v4, v52

    invoke-virtual {v1, v4, v3}, Ly/d;->d(Ly/f;I)V

    iget-object v3, v0, La0/h;->e:Lb0/n;

    iget-object v3, v3, Lb0/p;->i:Lb0/f;

    iget v3, v3, Lb0/f;->g:I

    move-object/from16 v5, v53

    invoke-virtual {v1, v5, v3}, Ly/d;->d(Ly/f;I)V

    iget-object v3, v0, La0/h;->e:Lb0/n;

    iget-object v3, v3, Lb0/n;->k:Lb0/f;

    iget v3, v3, Lb0/f;->g:I

    move-object/from16 v6, v54

    invoke-virtual {v1, v6, v3}, Ly/d;->d(Ly/f;I)V

    iget-object v3, v0, La0/h;->V:La0/h;

    if-eqz v3, :cond_5a3

    if-nez v18, :cond_5a3

    if-eqz v19, :cond_5a3

    const/4 v15, 0x1

    aget-boolean v7, v34, v15

    if-eqz v7, :cond_59f

    iget-object v3, v3, La0/h;->M:La0/e;

    invoke-virtual {v1, v3}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v3

    const/4 v7, 0x0

    const/16 v9, 0x8

    invoke-virtual {v1, v3, v5, v7, v9}, Ly/d;->f(Ly/f;Ly/f;II)V

    goto :goto_5a7

    :cond_59f
    const/4 v7, 0x0

    const/16 v9, 0x8

    goto :goto_5a7

    :cond_5a3
    const/4 v7, 0x0

    const/16 v9, 0x8

    const/4 v15, 0x1

    :goto_5a7
    const/4 v3, 0x0

    goto :goto_5b4

    :cond_5a9
    move-object/from16 v4, v52

    move-object/from16 v5, v53

    move-object/from16 v6, v54

    const/4 v7, 0x0

    const/16 v9, 0x8

    const/4 v15, 0x1

    const/4 v3, 0x1

    :goto_5b4
    iget v8, v0, La0/h;->p:I

    const/4 v10, 0x2

    if-ne v8, v10, :cond_5bb

    const/4 v13, 0x0

    goto :goto_5bc

    :cond_5bb
    move v13, v3

    :goto_5bc
    if-eqz v13, :cond_67a

    iget-boolean v3, v0, La0/h;->l:Z

    if-nez v3, :cond_67a

    aget-object v3, v29, v15

    move-object/from16 v8, v55

    if-ne v3, v8, :cond_5ce

    instance-of v3, v0, La0/i;

    if-eqz v3, :cond_5ce

    const/4 v3, 0x1

    goto :goto_5cf

    :cond_5ce
    const/4 v3, 0x0

    :goto_5cf
    if-eqz v3, :cond_5d3

    const/4 v13, 0x0

    goto :goto_5d5

    :cond_5d3
    move/from16 v13, v28

    :goto_5d5
    iget-object v8, v0, La0/h;->V:La0/h;

    if-eqz v8, :cond_5e0

    iget-object v8, v8, La0/h;->M:La0/e;

    invoke-virtual {v1, v8}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v8

    goto :goto_5e2

    :cond_5e0
    move-object/from16 v8, v33

    :goto_5e2
    iget-object v10, v0, La0/h;->V:La0/h;

    if-eqz v10, :cond_5ec

    iget-object v10, v10, La0/h;->K:La0/e;

    invoke-virtual {v1, v10}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v33

    :cond_5ec
    iget v10, v0, La0/h;->c0:I

    if-gtz v10, :cond_5f4

    iget v11, v0, La0/h;->i0:I

    if-ne v11, v9, :cond_628

    :cond_5f4
    move-object/from16 v11, v57

    iget-object v12, v11, La0/e;->f:La0/e;

    if-eqz v12, :cond_619

    invoke-virtual {v1, v6, v4, v10, v9}, Ly/d;->e(Ly/f;Ly/f;II)V

    iget-object v10, v11, La0/e;->f:La0/e;

    invoke-virtual {v1, v10}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v10

    invoke-virtual {v11}, La0/e;->e()I

    move-result v11

    invoke-virtual {v1, v6, v10, v11, v9}, Ly/d;->e(Ly/f;Ly/f;II)V

    if-eqz v19, :cond_616

    move-object/from16 v6, v56

    invoke-virtual {v1, v6}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v6

    const/4 v9, 0x5

    invoke-virtual {v1, v8, v6, v7, v9}, Ly/d;->f(Ly/f;Ly/f;II)V

    :cond_616
    const/16 v27, 0x0

    goto :goto_628

    :cond_619
    iget v12, v0, La0/h;->i0:I

    if-ne v12, v9, :cond_625

    invoke-virtual {v11}, La0/e;->e()I

    move-result v10

    invoke-virtual {v1, v6, v4, v10, v9}, Ly/d;->e(Ly/f;Ly/f;II)V

    goto :goto_628

    :cond_625
    invoke-virtual {v1, v6, v4, v10, v9}, Ly/d;->e(Ly/f;Ly/f;II)V

    :cond_628
    :goto_628
    aget-boolean v6, v34, v15

    move-object v7, v8

    const/4 v12, 0x0

    aget-object v8, v29, v15

    const/16 v49, 0x0

    iget v12, v0, La0/h;->b0:I

    iget v14, v0, La0/h;->e0:I

    aget v9, v48, v15

    iget v10, v0, La0/h;->g0:F

    aget-object v11, v29, v49

    move-object/from16 v15, v58

    if-ne v11, v15, :cond_640

    const/4 v15, 0x1

    goto :goto_641

    :cond_640
    const/4 v15, 0x0

    :goto_641
    iget v11, v0, La0/h;->x:I

    iget v1, v0, La0/h;->y:I

    move/from16 v25, v1

    iget v1, v0, La0/h;->z:F

    move/from16 v26, v2

    const/4 v2, 0x0

    move/from16 v16, v10

    iget-object v10, v0, La0/h;->K:La0/e;

    move/from16 v24, v11

    iget-object v11, v0, La0/h;->M:La0/e;

    move/from16 v17, v9

    move v9, v3

    move/from16 v3, v19

    move/from16 v19, v18

    move/from16 v18, v15

    move/from16 v15, v17

    move/from16 v17, v23

    move/from16 v23, v22

    move/from16 v22, v17

    move-object/from16 v59, v4

    move-object/from16 v60, v5

    move v5, v6

    move/from16 v4, v26

    move/from16 v17, v31

    move/from16 v21, v32

    move-object/from16 v6, v33

    move/from16 v26, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v0 .. v27}, La0/h;->d(Ly/d;ZZZZLy/f;Ly/f;La0/h$a;ZLa0/e;La0/e;IIIIFZZZZZIIIIFZ)V

    goto :goto_67e

    :cond_67a
    move-object/from16 v59, v4

    move-object/from16 v60, v5

    :goto_67e
    if-eqz v30, :cond_6d8

    iget v2, v0, La0/h;->A:I

    const/high16 v3, -0x40800000    # -1.0f

    const/4 v15, 0x1

    if-ne v2, v15, :cond_6b0

    iget v2, v0, La0/h;->B:F

    invoke-virtual {v1}, Ly/d;->l()Ly/b;

    move-result-object v4

    iget-object v5, v4, Ly/b;->d:Ly/b$a;

    move-object/from16 v6, v60

    invoke-interface {v5, v6, v3}, Ly/b$a;->j(Ly/f;F)V

    iget-object v3, v4, Ly/b;->d:Ly/b$a;

    move-object/from16 v5, v59

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-interface {v3, v5, v7}, Ly/b$a;->j(Ly/f;F)V

    iget-object v3, v4, Ly/b;->d:Ly/b$a;

    move-object/from16 v8, v51

    invoke-interface {v3, v8, v2}, Ly/b$a;->j(Ly/f;F)V

    iget-object v3, v4, Ly/b;->d:Ly/b$a;

    neg-float v2, v2

    move-object/from16 v9, v50

    invoke-interface {v3, v9, v2}, Ly/b$a;->j(Ly/f;F)V

    invoke-virtual {v1, v4}, Ly/d;->c(Ly/b;)V

    goto :goto_6d8

    :cond_6b0
    move-object/from16 v9, v50

    move-object/from16 v8, v51

    move-object/from16 v5, v59

    move-object/from16 v6, v60

    const/high16 v7, 0x3f800000    # 1.0f

    iget v2, v0, La0/h;->B:F

    invoke-virtual {v1}, Ly/d;->l()Ly/b;

    move-result-object v4

    iget-object v10, v4, Ly/b;->d:Ly/b$a;

    invoke-interface {v10, v8, v3}, Ly/b$a;->j(Ly/f;F)V

    iget-object v3, v4, Ly/b;->d:Ly/b$a;

    invoke-interface {v3, v9, v7}, Ly/b$a;->j(Ly/f;F)V

    iget-object v3, v4, Ly/b;->d:Ly/b$a;

    invoke-interface {v3, v6, v2}, Ly/b$a;->j(Ly/f;F)V

    iget-object v3, v4, Ly/b;->d:Ly/b$a;

    neg-float v2, v2

    invoke-interface {v3, v5, v2}, Ly/b$a;->j(Ly/f;F)V

    invoke-virtual {v1, v4}, Ly/d;->c(Ly/b;)V

    :cond_6d8
    :goto_6d8
    invoke-virtual/range {v47 .. v47}, La0/e;->h()Z

    move-result v2

    if-eqz v2, :cond_78f

    move-object/from16 v2, v47

    iget-object v3, v2, La0/e;->f:La0/e;

    iget-object v3, v3, La0/e;->d:La0/h;

    iget v4, v0, La0/h;->D:F

    const/high16 v5, 0x42b40000    # 90.0f

    add-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    double-to-float v4, v4

    invoke-virtual {v2}, La0/e;->e()I

    move-result v2

    sget-object v5, La0/e$a;->a:La0/e$a;

    invoke-virtual {v0, v5}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v6

    invoke-virtual {v1, v6}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v6

    sget-object v7, La0/e$a;->b:La0/e$a;

    invoke-virtual {v0, v7}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v8

    invoke-virtual {v1, v8}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v8

    sget-object v9, La0/e$a;->c:La0/e$a;

    invoke-virtual {v0, v9}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v10

    invoke-virtual {v1, v10}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v10

    sget-object v11, La0/e$a;->d:La0/e$a;

    invoke-virtual {v0, v11}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v12

    invoke-virtual {v1, v12}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v12

    invoke-virtual {v3, v5}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v5

    invoke-virtual {v1, v5}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v5

    invoke-virtual {v3, v7}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v7

    invoke-virtual {v1, v7}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v7

    invoke-virtual {v3, v9}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v9

    invoke-virtual {v1, v9}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v9

    invoke-virtual {v3, v11}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v3

    invoke-virtual {v1, v3}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v3

    invoke-virtual {v1}, Ly/d;->l()Ly/b;

    move-result-object v11

    float-to-double v13, v4

    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v15

    move-wide/from16 v17, v13

    int-to-double v13, v2

    move-wide/from16 v19, v13

    mul-double v13, v15, v19

    double-to-float v2, v13

    iget-object v4, v11, Ly/b;->d:Ly/b$a;

    const/high16 v13, 0x3f000000    # 0.5f

    invoke-interface {v4, v7, v13}, Ly/b$a;->j(Ly/f;F)V

    iget-object v4, v11, Ly/b;->d:Ly/b$a;

    invoke-interface {v4, v3, v13}, Ly/b$a;->j(Ly/f;F)V

    iget-object v3, v11, Ly/b;->d:Ly/b$a;

    const/high16 v4, -0x41000000    # -0.5f

    invoke-interface {v3, v8, v4}, Ly/b$a;->j(Ly/f;F)V

    iget-object v3, v11, Ly/b;->d:Ly/b$a;

    invoke-interface {v3, v12, v4}, Ly/b$a;->j(Ly/f;F)V

    neg-float v2, v2

    iput v2, v11, Ly/b;->b:F

    invoke-virtual {v1, v11}, Ly/d;->c(Ly/b;)V

    invoke-virtual {v1}, Ly/d;->l()Ly/b;

    move-result-object v2

    invoke-static/range {v17 .. v18}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    mul-double v7, v7, v19

    double-to-float v3, v7

    iget-object v7, v2, Ly/b;->d:Ly/b$a;

    invoke-interface {v7, v5, v13}, Ly/b$a;->j(Ly/f;F)V

    iget-object v5, v2, Ly/b;->d:Ly/b$a;

    invoke-interface {v5, v9, v13}, Ly/b$a;->j(Ly/f;F)V

    iget-object v5, v2, Ly/b;->d:Ly/b$a;

    invoke-interface {v5, v6, v4}, Ly/b$a;->j(Ly/f;F)V

    iget-object v5, v2, Ly/b;->d:Ly/b$a;

    invoke-interface {v5, v10, v4}, Ly/b$a;->j(Ly/f;F)V

    neg-float v3, v3

    iput v3, v2, Ly/b;->b:F

    invoke-virtual {v1, v2}, Ly/d;->c(Ly/b;)V

    :cond_78f
    const/4 v2, 0x0

    iput-boolean v2, v0, La0/h;->k:Z

    iput-boolean v2, v0, La0/h;->l:Z

    return-void
.end method

.method public c()Z
    .registers 3

    iget v0, p0, La0/h;->i0:I

    const/16 v1, 0x8

    if-eq v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public final d(Ly/d;ZZZZLy/f;Ly/f;La0/h$a;ZLa0/e;La0/e;IIIIFZZZZZIIIIFZ)V
    .registers 57

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v12, p10

    move-object/from16 v13, p11

    move/from16 v14, p14

    move/from16 v2, p15

    move/from16 v4, p24

    move/from16 v5, p25

    move/from16 v6, p26

    invoke-virtual {v1, v12}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v7

    invoke-virtual {v1, v13}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v8

    iget-object v9, v12, La0/e;->f:La0/e;

    invoke-virtual {v1, v9}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v9

    iget-object v15, v13, La0/e;->f:La0/e;

    invoke-virtual {v1, v15}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v15

    invoke-virtual {v12}, La0/e;->h()Z

    move-result v16

    invoke-virtual {v13}, La0/e;->h()Z

    move-result v17

    iget-object v11, v0, La0/h;->Q:La0/e;

    invoke-virtual {v11}, La0/e;->h()Z

    move-result v11

    if-eqz v17, :cond_39

    add-int/lit8 v18, v16, 0x1

    goto :goto_3b

    :cond_39
    move/from16 v18, v16

    :goto_3b
    if-eqz v11, :cond_3f

    add-int/lit8 v18, v18, 0x1

    :cond_3f
    move/from16 v19, v11

    move/from16 v11, v18

    if-eqz p17, :cond_47

    const/4 v3, 0x3

    goto :goto_49

    :cond_47
    move/from16 v3, p22

    :goto_49
    invoke-virtual/range {p8 .. p8}, Ljava/lang/Enum;->ordinal()I

    move-result v13

    const/4 v10, 0x1

    move-object/from16 v20, v15

    if-eqz v13, :cond_57

    if-eq v13, v10, :cond_57

    const/4 v10, 0x2

    if-eq v13, v10, :cond_59

    :cond_57
    const/4 v13, 0x0

    goto :goto_5d

    :cond_59
    const/4 v10, 0x4

    if-eq v3, v10, :cond_57

    const/4 v13, 0x1

    :goto_5d
    iget v10, v0, La0/h;->h:I

    const/4 v15, -0x1

    if-eq v10, v15, :cond_69

    if-eqz p2, :cond_69

    iput v15, v0, La0/h;->h:I

    move/from16 p13, v10

    const/4 v13, 0x0

    :cond_69
    iget v10, v0, La0/h;->i:I

    if-eq v10, v15, :cond_73

    if-nez p2, :cond_73

    iput v15, v0, La0/h;->i:I

    const/4 v13, 0x0

    goto :goto_75

    :cond_73
    move/from16 v10, p13

    :goto_75
    iget v15, v0, La0/h;->i0:I

    move/from16 p13, v10

    const/16 v10, 0x8

    if-ne v15, v10, :cond_80

    const/4 v13, 0x0

    const/4 v15, 0x0

    goto :goto_82

    :cond_80
    move/from16 v15, p13

    :goto_82
    if-eqz p27, :cond_8f

    if-nez v16, :cond_94

    if-nez v17, :cond_94

    if-nez v19, :cond_94

    move/from16 v10, p12

    invoke-virtual {v1, v7, v10}, Ly/d;->d(Ly/f;I)V

    :cond_8f
    move/from16 v24, v13

    const/16 v13, 0x8

    goto :goto_a3

    :cond_94
    if-eqz v16, :cond_8f

    if-nez v17, :cond_8f

    invoke-virtual {v12}, La0/e;->e()I

    move-result v10

    move/from16 v24, v13

    const/16 v13, 0x8

    invoke-virtual {v1, v7, v9, v10, v13}, Ly/d;->e(Ly/f;Ly/f;II)V

    :goto_a3
    if-nez v24, :cond_c2

    if-eqz p9, :cond_ba

    const/4 v6, 0x3

    const/4 v10, 0x0

    invoke-virtual {v1, v8, v7, v10, v6}, Ly/d;->e(Ly/f;Ly/f;II)V

    if-lez v14, :cond_b1

    invoke-virtual {v1, v8, v7, v14, v13}, Ly/d;->f(Ly/f;Ly/f;II)V

    :cond_b1
    const v6, 0x7fffffff

    if-ge v2, v6, :cond_bd

    invoke-virtual {v1, v8, v7, v2, v13}, Ly/d;->g(Ly/f;Ly/f;II)V

    goto :goto_bd

    :cond_ba
    invoke-virtual {v1, v8, v7, v15, v13}, Ly/d;->e(Ly/f;Ly/f;II)V

    :cond_bd
    :goto_bd
    move/from16 v10, p5

    move v13, v4

    goto/16 :goto_18e

    :cond_c2
    const/4 v10, 0x2

    if-eq v11, v10, :cond_e2

    if-nez p17, :cond_e2

    const/4 v2, 0x1

    if-eq v3, v2, :cond_cc

    if-nez v3, :cond_e2

    :cond_cc
    invoke-static {v4, v15}, Ljava/lang/Math;->max(II)I

    move-result v2

    if-lez v5, :cond_d6

    invoke-static {v5, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    :cond_d6
    const/16 v13, 0x8

    invoke-virtual {v1, v8, v7, v2, v13}, Ly/d;->e(Ly/f;Ly/f;II)V

    move/from16 v10, p5

    move v13, v4

    const/16 v24, 0x0

    goto/16 :goto_18e

    :cond_e2
    const/4 v2, -0x2

    if-ne v4, v2, :cond_e6

    move v4, v15

    :cond_e6
    if-ne v5, v2, :cond_e9

    move v5, v15

    :cond_e9
    if-lez v15, :cond_ef

    const/4 v2, 0x1

    if-eq v3, v2, :cond_ef

    const/4 v15, 0x0

    :cond_ef
    const/16 v13, 0x8

    if-lez v4, :cond_fa

    invoke-virtual {v1, v8, v7, v4, v13}, Ly/d;->f(Ly/f;Ly/f;II)V

    invoke-static {v15, v4}, Ljava/lang/Math;->max(II)I

    move-result v15

    :cond_fa
    const/4 v2, 0x1

    if-lez v5, :cond_109

    if-eqz p3, :cond_102

    if-ne v3, v2, :cond_102

    goto :goto_105

    :cond_102
    invoke-virtual {v1, v8, v7, v5, v13}, Ly/d;->g(Ly/f;Ly/f;II)V

    :goto_105
    invoke-static {v15, v5}, Ljava/lang/Math;->min(II)I

    move-result v15

    :cond_109
    if-ne v3, v2, :cond_123

    if-eqz p3, :cond_111

    invoke-virtual {v1, v8, v7, v15, v13}, Ly/d;->e(Ly/f;Ly/f;II)V

    goto :goto_bd

    :cond_111
    if-eqz p19, :cond_11b

    const/4 v2, 0x5

    invoke-virtual {v1, v8, v7, v15, v2}, Ly/d;->e(Ly/f;Ly/f;II)V

    invoke-virtual {v1, v8, v7, v15, v13}, Ly/d;->g(Ly/f;Ly/f;II)V

    goto :goto_bd

    :cond_11b
    const/4 v2, 0x5

    invoke-virtual {v1, v8, v7, v15, v2}, Ly/d;->e(Ly/f;Ly/f;II)V

    invoke-virtual {v1, v8, v7, v15, v13}, Ly/d;->g(Ly/f;Ly/f;II)V

    goto :goto_bd

    :cond_123
    const/4 v10, 0x2

    if-ne v3, v10, :cond_189

    iget-object v2, v12, La0/e;->e:La0/e$a;

    sget-object v10, La0/e$a;->d:La0/e$a;

    sget-object v13, La0/e$a;->b:La0/e$a;

    if-eq v2, v13, :cond_14a

    if-ne v2, v10, :cond_131

    goto :goto_14a

    :cond_131
    iget-object v2, v0, La0/h;->V:La0/h;

    sget-object v10, La0/e$a;->a:La0/e$a;

    invoke-virtual {v2, v10}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v2

    invoke-virtual {v1, v2}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v2

    iget-object v10, v0, La0/h;->V:La0/h;

    sget-object v13, La0/e$a;->c:La0/e$a;

    invoke-virtual {v10, v13}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v10

    invoke-virtual {v1, v10}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v10

    goto :goto_15e

    :cond_14a
    :goto_14a
    iget-object v2, v0, La0/h;->V:La0/h;

    invoke-virtual {v2, v13}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v2

    invoke-virtual {v1, v2}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v2

    iget-object v13, v0, La0/h;->V:La0/h;

    invoke-virtual {v13, v10}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v10

    invoke-virtual {v1, v10}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v10

    :goto_15e
    invoke-virtual {v1}, Ly/d;->l()Ly/b;

    move-result-object v13

    iget-object v15, v13, Ly/b;->d:Ly/b$a;

    move/from16 p9, v4

    const/high16 v4, -0x40800000    # -1.0f

    invoke-interface {v15, v8, v4}, Ly/b$a;->j(Ly/f;F)V

    iget-object v4, v13, Ly/b;->d:Ly/b$a;

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-interface {v4, v7, v15}, Ly/b$a;->j(Ly/f;F)V

    iget-object v4, v13, Ly/b;->d:Ly/b$a;

    invoke-interface {v4, v10, v6}, Ly/b$a;->j(Ly/f;F)V

    iget-object v4, v13, Ly/b;->d:Ly/b$a;

    neg-float v6, v6

    invoke-interface {v4, v2, v6}, Ly/b$a;->j(Ly/f;F)V

    invoke-virtual {v1, v13}, Ly/d;->c(Ly/b;)V

    if-eqz p3, :cond_184

    const/16 v24, 0x0

    :cond_184
    move/from16 v10, p5

    move/from16 v13, p9

    goto :goto_18e

    :cond_189
    move/from16 p9, v4

    move/from16 v13, p9

    const/4 v10, 0x1

    :goto_18e
    if-eqz p27, :cond_192

    if-eqz p19, :cond_19d

    :cond_192
    move-object/from16 v15, p6

    move-object/from16 v3, p7

    move-object v2, v7

    move-object v7, v8

    move/from16 p5, v10

    const/4 v10, 0x2

    goto/16 :goto_4ca

    :cond_19d
    if-nez v16, :cond_1ad

    if-nez v17, :cond_1ad

    if-nez v19, :cond_1ad

    move-object/from16 v13, p11

    move-object v7, v8

    move/from16 p5, v10

    move-object/from16 v6, v20

    :goto_1aa
    const/4 v4, 0x5

    goto/16 :goto_4b0

    :cond_1ad
    if-eqz v16, :cond_1cb

    if-nez v17, :cond_1cb

    iget-object v2, v12, La0/e;->f:La0/e;

    iget-object v2, v2, La0/e;->d:La0/h;

    if-eqz p3, :cond_1be

    instance-of v2, v2, La0/b;

    if-eqz v2, :cond_1be

    const/16 v2, 0x8

    goto :goto_1bf

    :cond_1be
    const/4 v2, 0x5

    :goto_1bf
    move-object/from16 v13, p11

    move-object v7, v8

    move/from16 p5, v10

    move-object/from16 v6, v20

    move/from16 v20, p3

    move v10, v2

    goto/16 :goto_4b3

    :cond_1cb
    if-nez v16, :cond_1ea

    if-eqz v17, :cond_1ea

    invoke-virtual/range {p11 .. p11}, La0/e;->e()I

    move-result v2

    neg-int v2, v2

    move-object/from16 v6, v20

    const/16 v13, 0x8

    invoke-virtual {v1, v8, v6, v2, v13}, Ly/d;->e(Ly/f;Ly/f;II)V

    if-eqz p3, :cond_1e4

    move-object/from16 v15, p6

    const/4 v2, 0x5

    const/4 v3, 0x0

    invoke-virtual {v1, v7, v15, v3, v2}, Ly/d;->f(Ly/f;Ly/f;II)V

    :cond_1e4
    move-object/from16 v13, p11

    move-object v7, v8

    move/from16 p5, v10

    goto :goto_1aa

    :cond_1ea
    move-object/from16 v15, p6

    move-object/from16 v6, v20

    if-eqz v16, :cond_1e4

    if-eqz v17, :cond_1e4

    iget-object v2, v12, La0/e;->f:La0/e;

    iget-object v11, v2, La0/e;->d:La0/h;

    move-object/from16 v2, p11

    iget-object v4, v2, La0/e;->f:La0/e;

    iget-object v4, v4, La0/e;->d:La0/h;

    move/from16 p5, v10

    iget-object v10, v0, La0/h;->V:La0/h;

    const/16 v16, 0x6

    if-eqz v24, :cond_347

    if-nez v3, :cond_269

    if-nez v5, :cond_22f

    if-nez v13, :cond_22f

    iget-boolean v5, v9, Ly/f;->f:Z

    if-eqz v5, :cond_224

    iget-boolean v5, v6, Ly/f;->f:Z

    if-eqz v5, :cond_224

    invoke-virtual {v12}, La0/e;->e()I

    move-result v3

    const/16 v13, 0x8

    invoke-virtual {v1, v7, v9, v3, v13}, Ly/d;->e(Ly/f;Ly/f;II)V

    invoke-virtual {v2}, La0/e;->e()I

    move-result v2

    neg-int v2, v2

    invoke-virtual {v1, v8, v6, v2, v13}, Ly/d;->e(Ly/f;Ly/f;II)V

    return-void

    :cond_224
    const/16 v5, 0x8

    const/16 v17, 0x8

    const/16 v19, 0x0

    const/16 v20, 0x1

    const/16 v23, 0x0

    goto :goto_238

    :cond_22f
    const/4 v5, 0x5

    const/16 v17, 0x5

    const/16 v19, 0x1

    const/16 v20, 0x0

    const/16 v23, 0x1

    :goto_238
    instance-of v1, v11, La0/b;

    if-nez v1, :cond_255

    instance-of v1, v4, La0/b;

    if-eqz v1, :cond_241

    goto :goto_255

    :cond_241
    move-object v1, v9

    move v9, v5

    move-object v5, v1

    move-object/from16 v1, p1

    move-object v2, v7

    move-object v7, v8

    move/from16 v25, v20

    const/4 v8, 0x6

    move/from16 v20, v19

    move/from16 v19, v17

    move/from16 v17, v3

    :goto_251
    move-object/from16 v3, p7

    goto/16 :goto_39c

    :cond_255
    :goto_255
    move-object v1, v9

    move v9, v5

    move-object v5, v1

    move-object/from16 v1, p1

    move/from16 v17, v3

    move-object v2, v7

    move-object v7, v8

    move/from16 v25, v20

    const/4 v8, 0x6

    move-object/from16 v3, p7

    move/from16 v20, v19

    const/16 v19, 0x4

    goto/16 :goto_39c

    :cond_269
    const/4 v1, 0x2

    if-ne v3, v1, :cond_293

    instance-of v1, v11, La0/b;

    if-nez v1, :cond_287

    instance-of v1, v4, La0/b;

    if-eqz v1, :cond_275

    goto :goto_287

    :cond_275
    move-object/from16 v1, p1

    move/from16 v17, v3

    move-object v2, v7

    move-object v7, v8

    move-object v5, v9

    const/4 v8, 0x6

    const/4 v9, 0x5

    const/16 v19, 0x5

    :goto_280
    const/16 v20, 0x1

    const/16 v23, 0x1

    const/16 v25, 0x0

    goto :goto_251

    :cond_287
    :goto_287
    move-object/from16 v1, p1

    move/from16 v17, v3

    move-object v2, v7

    move-object v7, v8

    move-object v5, v9

    const/4 v8, 0x6

    const/4 v9, 0x5

    :goto_290
    const/16 v19, 0x4

    goto :goto_280

    :cond_293
    const/4 v1, 0x1

    if-ne v3, v1, :cond_2a1

    move-object/from16 v1, p1

    move/from16 v17, v3

    move-object v2, v7

    move-object v7, v8

    move-object v5, v9

    const/4 v8, 0x6

    const/16 v9, 0x8

    goto :goto_290

    :cond_2a1
    const/4 v1, 0x3

    if-ne v3, v1, :cond_333

    iget v1, v0, La0/h;->A:I

    move/from16 v17, v3

    const/4 v3, -0x1

    if-ne v1, v3, :cond_2cf

    if-eqz p20, :cond_2c5

    move-object/from16 v1, p1

    move-object/from16 v3, p7

    move-object v2, v7

    move-object v7, v8

    move-object v5, v9

    if-eqz p3, :cond_2c3

    const/4 v8, 0x5

    :goto_2b7
    const/16 v9, 0x8

    :goto_2b9
    const/16 v19, 0x5

    :goto_2bb
    const/16 v20, 0x1

    const/16 v23, 0x1

    const/16 v25, 0x1

    goto/16 :goto_39c

    :cond_2c3
    const/4 v8, 0x4

    goto :goto_2b7

    :cond_2c5
    move-object/from16 v1, p1

    move-object/from16 v3, p7

    move-object v2, v7

    move-object v7, v8

    move-object v5, v9

    const/16 v8, 0x8

    goto :goto_2b7

    :cond_2cf
    if-eqz p17, :cond_2f3

    move/from16 v3, p23

    const/4 v1, 0x2

    if-eq v3, v1, :cond_2de

    const/4 v1, 0x1

    if-ne v3, v1, :cond_2da

    goto :goto_2de

    :cond_2da
    const/16 v1, 0x8

    const/4 v3, 0x5

    goto :goto_2e0

    :cond_2de
    :goto_2de
    const/4 v1, 0x5

    const/4 v3, 0x4

    :goto_2e0
    move/from16 v19, v3

    move-object v2, v7

    move-object v7, v8

    move-object v5, v9

    const/4 v8, 0x6

    const/16 v20, 0x1

    const/16 v23, 0x1

    const/16 v25, 0x1

    move-object/from16 v3, p7

    :goto_2ee
    move v9, v1

    move-object/from16 v1, p1

    goto/16 :goto_39c

    :cond_2f3
    if-lez v5, :cond_2ff

    move-object/from16 v1, p1

    move-object/from16 v3, p7

    move-object v2, v7

    move-object v7, v8

    move-object v5, v9

    const/4 v8, 0x6

    const/4 v9, 0x5

    goto :goto_2b9

    :cond_2ff
    if-nez v5, :cond_327

    if-nez v13, :cond_327

    if-nez p20, :cond_311

    move-object/from16 v1, p1

    move-object/from16 v3, p7

    move-object v2, v7

    move-object v7, v8

    move-object v5, v9

    const/4 v8, 0x6

    const/4 v9, 0x5

    const/16 v19, 0x8

    goto :goto_2bb

    :cond_311
    if-eq v11, v10, :cond_317

    if-eq v4, v10, :cond_317

    const/4 v1, 0x4

    goto :goto_318

    :cond_317
    const/4 v1, 0x5

    :goto_318
    move-object/from16 v3, p7

    move-object v2, v7

    move-object v7, v8

    move-object v5, v9

    const/4 v8, 0x6

    const/16 v19, 0x4

    const/16 v20, 0x1

    const/16 v23, 0x1

    const/16 v25, 0x1

    goto :goto_2ee

    :cond_327
    move-object/from16 v1, p1

    move-object/from16 v3, p7

    move-object v2, v7

    move-object v7, v8

    move-object v5, v9

    const/4 v8, 0x6

    const/4 v9, 0x5

    const/16 v19, 0x4

    goto :goto_2bb

    :cond_333
    move/from16 v17, v3

    move-object/from16 v1, p1

    move-object/from16 v3, p7

    move-object v2, v7

    move-object v7, v8

    move-object v5, v9

    const/4 v8, 0x6

    const/4 v9, 0x5

    const/16 v19, 0x4

    const/16 v20, 0x0

    const/16 v23, 0x0

    :goto_344
    const/16 v25, 0x0

    goto :goto_39c

    :cond_347
    move/from16 v17, v3

    iget-boolean v1, v9, Ly/f;->f:Z

    if-eqz v1, :cond_38c

    iget-boolean v1, v6, Ly/f;->f:Z

    if-eqz v1, :cond_38c

    invoke-virtual {v12}, La0/e;->e()I

    move-result v1

    invoke-virtual {v2}, La0/e;->e()I

    move-result v3

    const/16 v4, 0x8

    move-object/from16 p17, p1

    move/from16 p21, p16

    move/from16 p20, v1

    move/from16 p24, v3

    move-object/from16 p22, v6

    move-object/from16 p18, v7

    move-object/from16 p23, v8

    move-object/from16 p19, v9

    const/16 p25, 0x8

    invoke-virtual/range {p17 .. p25}, Ly/d;->b(Ly/f;Ly/f;IFLy/f;Ly/f;II)V

    move-object/from16 v1, p17

    move-object/from16 v7, p23

    if-eqz p3, :cond_50c

    if-eqz p5, :cond_50c

    iget-object v3, v2, La0/e;->f:La0/e;

    if-eqz v3, :cond_383

    invoke-virtual {v2}, La0/e;->e()I

    move-result v15

    :goto_380
    move-object/from16 v3, p7

    goto :goto_385

    :cond_383
    const/4 v15, 0x0

    goto :goto_380

    :goto_385
    if-eq v6, v3, :cond_50c

    const/4 v2, 0x5

    invoke-virtual {v1, v3, v7, v15, v2}, Ly/d;->f(Ly/f;Ly/f;II)V

    return-void

    :cond_38c
    move-object/from16 v1, p1

    move-object/from16 v3, p7

    move-object v2, v7

    move-object v7, v8

    move-object v5, v9

    const/4 v8, 0x6

    const/4 v9, 0x5

    const/16 v19, 0x4

    const/16 v20, 0x1

    const/16 v23, 0x1

    goto :goto_344

    :goto_39c
    if-eqz v23, :cond_3a7

    if-ne v5, v6, :cond_3a7

    if-eq v11, v10, :cond_3a7

    const/16 v23, 0x0

    const/16 v26, 0x0

    goto :goto_3a9

    :cond_3a7
    const/16 v26, 0x1

    :goto_3a9
    if-eqz v20, :cond_3e5

    if-nez v24, :cond_3bf

    if-nez p18, :cond_3bf

    if-nez p20, :cond_3bf

    if-ne v5, v15, :cond_3bf

    if-ne v6, v3, :cond_3bf

    const/16 v9, 0x8

    const/16 v20, 0x0

    const/16 v26, 0x8

    const/16 v27, 0x0

    :goto_3bd
    move-object v8, v4

    goto :goto_3c7

    :cond_3bf
    move/from16 v20, p3

    move/from16 v27, v26

    move/from16 v26, v9

    move v9, v8

    goto :goto_3bd

    :goto_3c7
    invoke-virtual {v12}, La0/e;->e()I

    move-result v4

    move-object/from16 v28, v8

    invoke-virtual/range {p11 .. p11}, La0/e;->e()I

    move-result v8

    move-object v3, v5

    move/from16 p8, v13

    move/from16 v14, v17

    move-object/from16 v12, v28

    move-object/from16 v13, p11

    move/from16 v5, p16

    invoke-virtual/range {v1 .. v9}, Ly/d;->b(Ly/f;Ly/f;IFLy/f;Ly/f;II)V

    move-object v5, v3

    move/from16 v9, v26

    move/from16 v26, v27

    goto :goto_3ee

    :cond_3e5
    move-object v12, v4

    move/from16 p8, v13

    move/from16 v14, v17

    move-object/from16 v13, p11

    move/from16 v20, p3

    :goto_3ee
    iget v3, v0, La0/h;->i0:I

    const/16 v4, 0x8

    if-ne v3, v4, :cond_400

    iget-object v3, v13, La0/e;->a:Ljava/util/HashSet;

    if-nez v3, :cond_3fa

    goto/16 :goto_50c

    :cond_3fa
    invoke-virtual {v3}, Ljava/util/HashSet;->size()I

    move-result v3

    if-lez v3, :cond_50c

    :cond_400
    if-eqz v23, :cond_420

    if-eqz v20, :cond_411

    if-eq v5, v6, :cond_411

    if-nez v24, :cond_411

    instance-of v3, v11, La0/b;

    if-nez v3, :cond_410

    instance-of v3, v12, La0/b;

    if-eqz v3, :cond_411

    :cond_410
    const/4 v9, 0x6

    :cond_411
    invoke-virtual/range {p10 .. p10}, La0/e;->e()I

    move-result v3

    invoke-virtual {v1, v2, v5, v3, v9}, Ly/d;->f(Ly/f;Ly/f;II)V

    invoke-virtual {v13}, La0/e;->e()I

    move-result v3

    neg-int v3, v3

    invoke-virtual {v1, v7, v6, v3, v9}, Ly/d;->g(Ly/f;Ly/f;II)V

    :cond_420
    if-eqz v20, :cond_433

    if-eqz p21, :cond_433

    instance-of v3, v11, La0/b;

    if-nez v3, :cond_433

    instance-of v3, v12, La0/b;

    if-nez v3, :cond_433

    if-eq v12, v10, :cond_433

    const/4 v3, 0x6

    const/4 v9, 0x6

    const/16 v21, 0x1

    goto :goto_437

    :cond_433
    move/from16 v3, v19

    move/from16 v21, v26

    :goto_437
    if-eqz v21, :cond_484

    if-eqz v25, :cond_464

    if-eqz p20, :cond_43f

    if-eqz p4, :cond_464

    :cond_43f
    if-eq v11, v10, :cond_446

    if-ne v12, v10, :cond_444

    goto :goto_446

    :cond_444
    move/from16 v16, v3

    :cond_446
    :goto_446
    instance-of v4, v11, La0/k;

    if-nez v4, :cond_44e

    instance-of v4, v12, La0/k;

    if-eqz v4, :cond_450

    :cond_44e
    const/16 v16, 0x5

    :cond_450
    instance-of v4, v11, La0/b;

    if-nez v4, :cond_458

    instance-of v4, v12, La0/b;

    if-eqz v4, :cond_45a

    :cond_458
    const/16 v16, 0x5

    :cond_45a
    if-eqz p20, :cond_45e

    const/4 v4, 0x5

    goto :goto_460

    :cond_45e
    move/from16 v4, v16

    :goto_460
    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    :cond_464
    if-eqz v20, :cond_474

    invoke-static {v9, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    if-eqz p17, :cond_474

    if-nez p20, :cond_474

    if-eq v11, v10, :cond_472

    if-ne v12, v10, :cond_474

    :cond_472
    const/4 v10, 0x4

    goto :goto_475

    :cond_474
    move v10, v3

    :goto_475
    invoke-virtual/range {p10 .. p10}, La0/e;->e()I

    move-result v3

    invoke-virtual {v1, v2, v5, v3, v10}, Ly/d;->e(Ly/f;Ly/f;II)V

    invoke-virtual {v13}, La0/e;->e()I

    move-result v3

    neg-int v3, v3

    invoke-virtual {v1, v7, v6, v3, v10}, Ly/d;->e(Ly/f;Ly/f;II)V

    :cond_484
    if-eqz v20, :cond_494

    if-ne v15, v5, :cond_48d

    invoke-virtual/range {p10 .. p10}, La0/e;->e()I

    move-result v3

    goto :goto_48e

    :cond_48d
    const/4 v3, 0x0

    :goto_48e
    if-eq v5, v15, :cond_494

    const/4 v4, 0x5

    invoke-virtual {v1, v2, v15, v3, v4}, Ly/d;->f(Ly/f;Ly/f;II)V

    :cond_494
    if-eqz v20, :cond_4a7

    if-eqz v24, :cond_4a7

    if-nez p14, :cond_4a7

    if-nez p8, :cond_4a7

    if-eqz v24, :cond_4a9

    const/4 v3, 0x3

    if-ne v14, v3, :cond_4a9

    const/16 v4, 0x8

    const/4 v10, 0x0

    invoke-virtual {v1, v7, v2, v10, v4}, Ly/d;->f(Ly/f;Ly/f;II)V

    :cond_4a7
    const/4 v4, 0x5

    goto :goto_4ae

    :cond_4a9
    const/4 v10, 0x0

    const/4 v4, 0x5

    invoke-virtual {v1, v7, v2, v10, v4}, Ly/d;->f(Ly/f;Ly/f;II)V

    :goto_4ae
    const/4 v10, 0x5

    goto :goto_4b3

    :goto_4b0
    move/from16 v20, p3

    goto :goto_4ae

    :goto_4b3
    if-eqz v20, :cond_50c

    if-eqz p5, :cond_50c

    iget-object v2, v13, La0/e;->f:La0/e;

    if-eqz v2, :cond_4c2

    invoke-virtual {v13}, La0/e;->e()I

    move-result v15

    :goto_4bf
    move-object/from16 v3, p7

    goto :goto_4c4

    :cond_4c2
    const/4 v15, 0x0

    goto :goto_4bf

    :goto_4c4
    if-eq v6, v3, :cond_50c

    invoke-virtual {v1, v3, v7, v15, v10}, Ly/d;->f(Ly/f;Ly/f;II)V

    return-void

    :goto_4ca
    if-ge v11, v10, :cond_50c

    if-eqz p3, :cond_50c

    if-eqz p5, :cond_50c

    const/4 v10, 0x0

    const/16 v13, 0x8

    invoke-virtual {v1, v2, v15, v10, v13}, Ly/d;->f(Ly/f;Ly/f;II)V

    iget-object v2, v0, La0/h;->N:La0/e;

    if-nez p2, :cond_4e1

    iget-object v4, v2, La0/e;->f:La0/e;

    if-nez v4, :cond_4df

    goto :goto_4e1

    :cond_4df
    const/4 v10, 0x0

    goto :goto_4e2

    :cond_4e1
    :goto_4e1
    const/4 v10, 0x1

    :goto_4e2
    if-nez p2, :cond_504

    iget-object v2, v2, La0/e;->f:La0/e;

    if-eqz v2, :cond_504

    iget-object v2, v2, La0/e;->d:La0/h;

    iget v4, v2, La0/h;->Y:F

    const/4 v5, 0x0

    cmpl-float v4, v4, v5

    if-eqz v4, :cond_503

    iget-object v2, v2, La0/h;->U:[La0/h$a;

    const/16 v22, 0x0

    aget-object v4, v2, v22

    sget-object v5, La0/h$a;->c:La0/h$a;

    if-ne v4, v5, :cond_503

    const/16 v21, 0x1

    aget-object v2, v2, v21

    if-ne v2, v5, :cond_503

    const/4 v10, 0x1

    goto :goto_504

    :cond_503
    const/4 v10, 0x0

    :cond_504
    :goto_504
    if-eqz v10, :cond_50c

    const/4 v10, 0x0

    const/16 v13, 0x8

    invoke-virtual {v1, v3, v7, v10, v13}, Ly/d;->f(Ly/f;Ly/f;II)V

    :cond_50c
    :goto_50c
    return-void
.end method

.method public final e(La0/e$a;La0/h;La0/e$a;I)V
    .registers 15

    sget-object v0, La0/e$a;->h:La0/e$a;

    sget-object v1, La0/e$a;->g:La0/e$a;

    sget-object v2, La0/e$a;->a:La0/e$a;

    sget-object v3, La0/e$a;->b:La0/e$a;

    sget-object v4, La0/e$a;->c:La0/e$a;

    sget-object v5, La0/e$a;->d:La0/e$a;

    const/4 v6, 0x0

    sget-object v7, La0/e$a;->f:La0/e$a;

    if-ne p1, v7, :cond_b0

    if-ne p3, v7, :cond_81

    invoke-virtual {p0, v2}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p1

    invoke-virtual {p0, v4}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p3

    invoke-virtual {p0, v3}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p4

    invoke-virtual {p0, v5}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v8

    const/4 v9, 0x1

    if-eqz p1, :cond_2c

    invoke-virtual {p1}, La0/e;->h()Z

    move-result p1

    if-nez p1, :cond_34

    :cond_2c
    if-eqz p3, :cond_36

    invoke-virtual {p3}, La0/e;->h()Z

    move-result p1

    if-eqz p1, :cond_36

    :cond_34
    const/4 p1, 0x0

    goto :goto_3d

    :cond_36
    invoke-virtual {p0, v2, p2, v2, v6}, La0/h;->e(La0/e$a;La0/h;La0/e$a;I)V

    invoke-virtual {p0, v4, p2, v4, v6}, La0/h;->e(La0/e$a;La0/h;La0/e$a;I)V

    const/4 p1, 0x1

    :goto_3d
    if-eqz p4, :cond_45

    invoke-virtual {p4}, La0/e;->h()Z

    move-result p3

    if-nez p3, :cond_4d

    :cond_45
    if-eqz v8, :cond_4f

    invoke-virtual {v8}, La0/e;->h()Z

    move-result p3

    if-eqz p3, :cond_4f

    :cond_4d
    const/4 v9, 0x0

    goto :goto_55

    :cond_4f
    invoke-virtual {p0, v3, p2, v3, v6}, La0/h;->e(La0/e$a;La0/h;La0/e$a;I)V

    invoke-virtual {p0, v5, p2, v5, v6}, La0/h;->e(La0/e$a;La0/h;La0/e$a;I)V

    :goto_55
    if-eqz p1, :cond_65

    if-eqz v9, :cond_65

    invoke-virtual {p0, v7}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p1

    invoke-virtual {p2, v7}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p2

    invoke-virtual {p1, p2, v6}, La0/e;->a(La0/e;I)V

    return-void

    :cond_65
    if-eqz p1, :cond_73

    invoke-virtual {p0, v1}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p1

    invoke-virtual {p2, v1}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p2

    invoke-virtual {p1, p2, v6}, La0/e;->a(La0/e;I)V

    return-void

    :cond_73
    if-eqz v9, :cond_1bd

    invoke-virtual {p0, v0}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p1

    invoke-virtual {p2, v0}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p2

    invoke-virtual {p1, p2, v6}, La0/e;->a(La0/e;I)V

    return-void

    :cond_81
    if-eq p3, v2, :cond_9c

    if-ne p3, v4, :cond_86

    goto :goto_9c

    :cond_86
    if-eq p3, v3, :cond_8a

    if-ne p3, v5, :cond_1bd

    :cond_8a
    invoke-virtual {p0, v3, p2, p3, v6}, La0/h;->e(La0/e$a;La0/h;La0/e$a;I)V

    invoke-virtual {p0, v5, p2, p3, v6}, La0/h;->e(La0/e$a;La0/h;La0/e$a;I)V

    invoke-virtual {p0, v7}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p1

    invoke-virtual {p2, p3}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p2

    invoke-virtual {p1, p2, v6}, La0/e;->a(La0/e;I)V

    return-void

    :cond_9c
    :goto_9c
    invoke-virtual {p0, v2, p2, p3, v6}, La0/h;->e(La0/e$a;La0/h;La0/e$a;I)V

    :try_start_9f
    invoke-virtual {p0, v4, p2, p3, v6}, La0/h;->e(La0/e$a;La0/h;La0/e$a;I)V
    :try_end_a2
    .catchall {:try_start_9f .. :try_end_a2} :catchall_ae

    invoke-virtual {p0, v7}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p1

    invoke-virtual {p2, p3}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p2

    invoke-virtual {p1, p2, v6}, La0/e;->a(La0/e;I)V

    return-void

    :catchall_ae
    move-exception p1

    throw p1

    :cond_b0
    if-ne p1, v1, :cond_d0

    if-eq p3, v2, :cond_b6

    if-ne p3, v4, :cond_d0

    :cond_b6
    invoke-virtual {p0, v2}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p1

    invoke-virtual {p2, p3}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p2

    invoke-virtual {p0, v4}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p3

    invoke-virtual {p1, p2, v6}, La0/e;->a(La0/e;I)V

    invoke-virtual {p3, p2, v6}, La0/e;->a(La0/e;I)V

    invoke-virtual {p0, v1}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p1

    invoke-virtual {p1, p2, v6}, La0/e;->a(La0/e;I)V

    return-void

    :cond_d0
    if-ne p1, v0, :cond_f0

    if-eq p3, v3, :cond_d6

    if-ne p3, v5, :cond_f0

    :cond_d6
    invoke-virtual {p2, p3}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p1

    invoke-virtual {p0, v3}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p2

    invoke-virtual {p2, p1, v6}, La0/e;->a(La0/e;I)V

    invoke-virtual {p0, v5}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p2

    invoke-virtual {p2, p1, v6}, La0/e;->a(La0/e;I)V

    invoke-virtual {p0, v0}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p2

    invoke-virtual {p2, p1, v6}, La0/e;->a(La0/e;I)V

    return-void

    :cond_f0
    if-ne p1, v1, :cond_116

    if-ne p3, v1, :cond_116

    invoke-virtual {p0, v2}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p1

    invoke-virtual {p2, v2}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p4

    invoke-virtual {p1, p4, v6}, La0/e;->a(La0/e;I)V

    invoke-virtual {p0, v4}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p1

    invoke-virtual {p2, v4}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p4

    invoke-virtual {p1, p4, v6}, La0/e;->a(La0/e;I)V

    invoke-virtual {p0, v1}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p1

    invoke-virtual {p2, p3}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p2

    invoke-virtual {p1, p2, v6}, La0/e;->a(La0/e;I)V

    return-void

    :cond_116
    if-ne p1, v0, :cond_13c

    if-ne p3, v0, :cond_13c

    invoke-virtual {p0, v3}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p1

    invoke-virtual {p2, v3}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p4

    invoke-virtual {p1, p4, v6}, La0/e;->a(La0/e;I)V

    invoke-virtual {p0, v5}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p1

    invoke-virtual {p2, v5}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p4

    invoke-virtual {p1, p4, v6}, La0/e;->a(La0/e;I)V

    invoke-virtual {p0, v0}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p1

    invoke-virtual {p2, p3}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p2

    invoke-virtual {p1, p2, v6}, La0/e;->a(La0/e;I)V

    return-void

    :cond_13c
    invoke-virtual {p0, p1}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v6

    invoke-virtual {p2, p3}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p2

    invoke-virtual {v6, p2}, La0/e;->i(La0/e;)Z

    move-result p3

    if-eqz p3, :cond_1bd

    sget-object p3, La0/e$a;->e:La0/e$a;

    if-ne p1, p3, :cond_161

    invoke-virtual {p0, v3}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p1

    invoke-virtual {p0, v5}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p3

    if-eqz p1, :cond_15b

    invoke-virtual {p1}, La0/e;->j()V

    :cond_15b
    if-eqz p3, :cond_1ba

    invoke-virtual {p3}, La0/e;->j()V

    goto :goto_1ba

    :cond_161
    if-eq p1, v3, :cond_18e

    if-ne p1, v5, :cond_166

    goto :goto_18e

    :cond_166
    if-eq p1, v2, :cond_16a

    if-ne p1, v4, :cond_1ba

    :cond_16a
    invoke-virtual {p0, v7}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p3

    iget-object v0, p3, La0/e;->f:La0/e;

    if-eq v0, p2, :cond_175

    invoke-virtual {p3}, La0/e;->j()V

    :cond_175
    invoke-virtual {p0, p1}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p1

    invoke-virtual {p1}, La0/e;->f()La0/e;

    move-result-object p1

    invoke-virtual {p0, v1}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p3

    invoke-virtual {p3}, La0/e;->h()Z

    move-result v0

    if-eqz v0, :cond_1ba

    invoke-virtual {p1}, La0/e;->j()V

    invoke-virtual {p3}, La0/e;->j()V

    goto :goto_1ba

    :cond_18e
    :goto_18e
    invoke-virtual {p0, p3}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p3

    if-eqz p3, :cond_197

    invoke-virtual {p3}, La0/e;->j()V

    :cond_197
    invoke-virtual {p0, v7}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p3

    iget-object v1, p3, La0/e;->f:La0/e;

    if-eq v1, p2, :cond_1a2

    invoke-virtual {p3}, La0/e;->j()V

    :cond_1a2
    invoke-virtual {p0, p1}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p1

    invoke-virtual {p1}, La0/e;->f()La0/e;

    move-result-object p1

    invoke-virtual {p0, v0}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p3

    invoke-virtual {p3}, La0/e;->h()Z

    move-result v0

    if-eqz v0, :cond_1ba

    invoke-virtual {p1}, La0/e;->j()V

    invoke-virtual {p3}, La0/e;->j()V

    :cond_1ba
    :goto_1ba
    invoke-virtual {v6, p2, p4}, La0/e;->a(La0/e;I)V

    :cond_1bd
    return-void
.end method

.method public final f(La0/e;La0/e;I)V
    .registers 5

    iget-object v0, p1, La0/e;->d:La0/h;

    if-ne v0, p0, :cond_d

    iget-object p1, p1, La0/e;->e:La0/e$a;

    iget-object v0, p2, La0/e;->d:La0/h;

    iget-object p2, p2, La0/e;->e:La0/e$a;

    invoke-virtual {p0, p1, v0, p2, p3}, La0/h;->e(La0/e$a;La0/h;La0/e$a;I)V

    :cond_d
    return-void
.end method

.method public final g(Ly/d;)V
    .registers 3

    iget-object v0, p0, La0/h;->J:La0/e;

    invoke-virtual {p1, v0}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    iget-object v0, p0, La0/h;->K:La0/e;

    invoke-virtual {p1, v0}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    iget-object v0, p0, La0/h;->L:La0/e;

    invoke-virtual {p1, v0}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    iget-object v0, p0, La0/h;->M:La0/e;

    invoke-virtual {p1, v0}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    iget v0, p0, La0/h;->c0:I

    if-lez v0, :cond_1d

    iget-object v0, p0, La0/h;->N:La0/e;

    invoke-virtual {p1, v0}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    :cond_1d
    return-void
.end method

.method public final h()V
    .registers 5

    iget-object v0, p0, La0/h;->d:Lb0/l;

    if-nez v0, :cond_1a

    new-instance v0, Lb0/l;

    invoke-direct {v0, p0}, Lb0/p;-><init>(La0/h;)V

    iget-object v1, v0, Lb0/p;->h:Lb0/f;

    sget-object v2, Lb0/f$a;->d:Lb0/f$a;

    iput-object v2, v1, Lb0/f;->e:Lb0/f$a;

    iget-object v1, v0, Lb0/p;->i:Lb0/f;

    sget-object v2, Lb0/f$a;->e:Lb0/f$a;

    iput-object v2, v1, Lb0/f;->e:Lb0/f$a;

    const/4 v1, 0x0

    iput v1, v0, Lb0/p;->f:I

    iput-object v0, p0, La0/h;->d:Lb0/l;

    :cond_1a
    iget-object v0, p0, La0/h;->e:Lb0/n;

    if-nez v0, :cond_42

    new-instance v0, Lb0/n;

    invoke-direct {v0, p0}, Lb0/p;-><init>(La0/h;)V

    new-instance v1, Lb0/f;

    invoke-direct {v1, v0}, Lb0/f;-><init>(Lb0/p;)V

    iput-object v1, v0, Lb0/n;->k:Lb0/f;

    const/4 v2, 0x0

    iput-object v2, v0, Lb0/n;->l:Lb0/a;

    iget-object v2, v0, Lb0/p;->h:Lb0/f;

    sget-object v3, Lb0/f$a;->f:Lb0/f$a;

    iput-object v3, v2, Lb0/f;->e:Lb0/f$a;

    iget-object v2, v0, Lb0/p;->i:Lb0/f;

    sget-object v3, Lb0/f$a;->g:Lb0/f$a;

    iput-object v3, v2, Lb0/f;->e:Lb0/f$a;

    sget-object v2, Lb0/f$a;->h:Lb0/f$a;

    iput-object v2, v1, Lb0/f;->e:Lb0/f$a;

    const/4 v1, 0x1

    iput v1, v0, Lb0/p;->f:I

    iput-object v0, p0, La0/h;->e:Lb0/n;

    :cond_42
    return-void
.end method

.method public i(La0/e$a;)La0/e;
    .registers 3

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    packed-switch v0, :pswitch_data_2c

    new-instance v0, Ljava/lang/AssertionError;

    invoke-virtual {p1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0

    :pswitch_11
    iget-object p1, p0, La0/h;->P:La0/e;

    return-object p1

    :pswitch_14
    iget-object p1, p0, La0/h;->O:La0/e;

    return-object p1

    :pswitch_17
    iget-object p1, p0, La0/h;->Q:La0/e;

    return-object p1

    :pswitch_1a
    iget-object p1, p0, La0/h;->N:La0/e;

    return-object p1

    :pswitch_1d
    iget-object p1, p0, La0/h;->M:La0/e;

    return-object p1

    :pswitch_20
    iget-object p1, p0, La0/h;->L:La0/e;

    return-object p1

    :pswitch_23
    iget-object p1, p0, La0/h;->K:La0/e;

    return-object p1

    :pswitch_26
    iget-object p1, p0, La0/h;->J:La0/e;

    return-object p1

    :pswitch_29
    const/4 p1, 0x0

    return-object p1

    nop

    :pswitch_data_2c
    .packed-switch 0x0
        :pswitch_29
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
        :pswitch_17
        :pswitch_14
        :pswitch_11
    .end packed-switch
.end method

.method public final j(I)La0/h$a;
    .registers 4

    iget-object v0, p0, La0/h;->U:[La0/h$a;

    if-nez p1, :cond_8

    const/4 p1, 0x0

    aget-object p1, v0, p1

    return-object p1

    :cond_8
    const/4 v1, 0x1

    if-ne p1, v1, :cond_e

    aget-object p1, v0, v1

    return-object p1

    :cond_e
    const/4 p1, 0x0

    return-object p1
.end method

.method public final k()I
    .registers 3

    iget v0, p0, La0/h;->i0:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_8

    const/4 v0, 0x0

    return v0

    :cond_8
    iget v0, p0, La0/h;->X:I

    return v0
.end method

.method public final l(I)La0/h;
    .registers 4

    if-nez p1, :cond_f

    iget-object p1, p0, La0/h;->L:La0/e;

    iget-object v0, p1, La0/e;->f:La0/e;

    if-eqz v0, :cond_1f

    iget-object v1, v0, La0/e;->f:La0/e;

    if-ne v1, p1, :cond_1f

    iget-object p1, v0, La0/e;->d:La0/h;

    return-object p1

    :cond_f
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1f

    iget-object p1, p0, La0/h;->M:La0/e;

    iget-object v0, p1, La0/e;->f:La0/e;

    if-eqz v0, :cond_1f

    iget-object v1, v0, La0/e;->f:La0/e;

    if-ne v1, p1, :cond_1f

    iget-object p1, v0, La0/e;->d:La0/h;

    return-object p1

    :cond_1f
    const/4 p1, 0x0

    return-object p1
.end method

.method public final m(I)La0/h;
    .registers 4

    if-nez p1, :cond_f

    iget-object p1, p0, La0/h;->J:La0/e;

    iget-object v0, p1, La0/e;->f:La0/e;

    if-eqz v0, :cond_1f

    iget-object v1, v0, La0/e;->f:La0/e;

    if-ne v1, p1, :cond_1f

    iget-object p1, v0, La0/e;->d:La0/h;

    return-object p1

    :cond_f
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1f

    iget-object p1, p0, La0/h;->K:La0/e;

    iget-object v0, p1, La0/e;->f:La0/e;

    if-eqz v0, :cond_1f

    iget-object v1, v0, La0/e;->f:La0/e;

    if-ne v1, p1, :cond_1f

    iget-object p1, v0, La0/e;->d:La0/h;

    return-object p1

    :cond_1f
    const/4 p1, 0x0

    return-object p1
.end method

.method public n(Ljava/lang/StringBuilder;)V
    .registers 15

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "  "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, La0/h;->j:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":{\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "    actualWidth:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, La0/h;->W:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "    actualHeight:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, La0/h;->X:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "    actualLeft:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, La0/h;->a0:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "    actualTop:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, La0/h;->b0:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "left"

    iget-object v2, p0, La0/h;->J:La0/e;

    invoke-static {p1, v1, v2}, La0/h;->p(Ljava/lang/StringBuilder;Ljava/lang/String;La0/e;)V

    const-string v1, "top"

    iget-object v2, p0, La0/h;->K:La0/e;

    invoke-static {p1, v1, v2}, La0/h;->p(Ljava/lang/StringBuilder;Ljava/lang/String;La0/e;)V

    const-string v1, "right"

    iget-object v2, p0, La0/h;->L:La0/e;

    invoke-static {p1, v1, v2}, La0/h;->p(Ljava/lang/StringBuilder;Ljava/lang/String;La0/e;)V

    const-string v1, "bottom"

    iget-object v2, p0, La0/h;->M:La0/e;

    invoke-static {p1, v1, v2}, La0/h;->p(Ljava/lang/StringBuilder;Ljava/lang/String;La0/e;)V

    const-string v1, "baseline"

    iget-object v2, p0, La0/h;->N:La0/e;

    invoke-static {p1, v1, v2}, La0/h;->p(Ljava/lang/StringBuilder;Ljava/lang/String;La0/e;)V

    const-string v1, "centerX"

    iget-object v2, p0, La0/h;->O:La0/e;

    invoke-static {p1, v1, v2}, La0/h;->p(Ljava/lang/StringBuilder;Ljava/lang/String;La0/e;)V

    const-string v1, "centerY"

    iget-object v2, p0, La0/h;->P:La0/e;

    invoke-static {p1, v1, v2}, La0/h;->p(Ljava/lang/StringBuilder;Ljava/lang/String;La0/e;)V

    iget v2, p0, La0/h;->W:I

    iget v3, p0, La0/h;->d0:I

    iget-object v9, p0, La0/h;->C:[I

    const/4 v10, 0x0

    aget v4, v9, v10

    iget v5, p0, La0/h;->u:I

    iget v6, p0, La0/h;->r:I

    iget v7, p0, La0/h;->w:F

    iget-object v11, p0, La0/h;->U:[La0/h$a;

    aget-object v8, v11, v10

    iget-object v12, p0, La0/h;->m0:[F

    aget v1, v12, v10

    const-string v1, "    width"

    move-object v0, p1

    invoke-static/range {v0 .. v8}, La0/h;->o(Ljava/lang/StringBuilder;Ljava/lang/String;IIIIIFLa0/h$a;)V

    iget v2, p0, La0/h;->X:I

    iget v3, p0, La0/h;->e0:I

    const/4 v0, 0x1

    aget v4, v9, v0

    iget v5, p0, La0/h;->x:I

    iget v6, p0, La0/h;->s:I

    iget v7, p0, La0/h;->z:F

    aget-object v8, v11, v0

    aget v0, v12, v0

    const-string v1, "    height"

    move-object v0, p1

    invoke-static/range {v0 .. v8}, La0/h;->o(Ljava/lang/StringBuilder;Ljava/lang/String;IIIIIFLa0/h$a;)V

    iget v1, p0, La0/h;->Y:F

    iget v2, p0, La0/h;->Z:I

    const/4 v3, 0x0

    cmpl-float v3, v1, v3

    if-nez v3, :cond_e1

    goto :goto_100

    :cond_e1
    const-string v3, "    dimensionRatio"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " :  ["

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "],\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_100
    const-string v1, "    horizontalBias"

    iget v2, p0, La0/h;->f0:F

    const/high16 v3, 0x3f000000    # 0.5f

    invoke-static {p1, v1, v2, v3}, La0/h;->H(Ljava/lang/StringBuilder;Ljava/lang/String;FF)V

    const-string v1, "    verticalBias"

    iget v2, p0, La0/h;->g0:F

    invoke-static {p1, v1, v2, v3}, La0/h;->H(Ljava/lang/StringBuilder;Ljava/lang/String;FF)V

    const-string v1, "    horizontalChainStyle"

    iget v2, p0, La0/h;->k0:I

    invoke-static {v2, v10, v1, p1}, La0/h;->G(IILjava/lang/String;Ljava/lang/StringBuilder;)V

    const-string v1, "    verticalChainStyle"

    iget v2, p0, La0/h;->l0:I

    invoke-static {v2, v10, v1, p1}, La0/h;->G(IILjava/lang/String;Ljava/lang/StringBuilder;)V

    const-string v1, "  }"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method public final q()I
    .registers 3

    iget v0, p0, La0/h;->i0:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_8

    const/4 v0, 0x0

    return v0

    :cond_8
    iget v0, p0, La0/h;->W:I

    return v0
.end method

.method public final r()I
    .registers 3

    iget-object v0, p0, La0/h;->V:La0/h;

    if-eqz v0, :cond_10

    instance-of v1, v0, La0/i;

    if-eqz v1, :cond_10

    check-cast v0, La0/i;

    iget v0, v0, La0/i;->y0:I

    iget v1, p0, La0/h;->a0:I

    add-int/2addr v0, v1

    return v0

    :cond_10
    iget v0, p0, La0/h;->a0:I

    return v0
.end method

.method public final s()I
    .registers 3

    iget-object v0, p0, La0/h;->V:La0/h;

    if-eqz v0, :cond_10

    instance-of v1, v0, La0/i;

    if-eqz v1, :cond_10

    check-cast v0, La0/i;

    iget v0, v0, La0/i;->z0:I

    iget v1, p0, La0/h;->b0:I

    add-int/2addr v0, v1

    return v0

    :cond_10
    iget v0, p0, La0/h;->b0:I

    return v0
.end method

.method public final t(I)Z
    .registers 6

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez p1, :cond_1b

    iget-object p1, p0, La0/h;->J:La0/e;

    iget-object p1, p1, La0/e;->f:La0/e;

    if-eqz p1, :cond_d

    const/4 p1, 0x1

    goto :goto_e

    :cond_d
    const/4 p1, 0x0

    :goto_e
    iget-object v3, p0, La0/h;->L:La0/e;

    iget-object v3, v3, La0/e;->f:La0/e;

    if-eqz v3, :cond_16

    const/4 v3, 0x1

    goto :goto_17

    :cond_16
    const/4 v3, 0x0

    :goto_17
    add-int/2addr p1, v3

    if-ge p1, v0, :cond_3b

    goto :goto_3a

    :cond_1b
    iget-object p1, p0, La0/h;->K:La0/e;

    iget-object p1, p1, La0/e;->f:La0/e;

    if-eqz p1, :cond_23

    const/4 p1, 0x1

    goto :goto_24

    :cond_23
    const/4 p1, 0x0

    :goto_24
    iget-object v3, p0, La0/h;->M:La0/e;

    iget-object v3, v3, La0/e;->f:La0/e;

    if-eqz v3, :cond_2c

    const/4 v3, 0x1

    goto :goto_2d

    :cond_2c
    const/4 v3, 0x0

    :goto_2d
    add-int/2addr p1, v3

    iget-object v3, p0, La0/h;->N:La0/e;

    iget-object v3, v3, La0/e;->f:La0/e;

    if-eqz v3, :cond_36

    const/4 v3, 0x1

    goto :goto_37

    :cond_36
    const/4 v3, 0x0

    :goto_37
    add-int/2addr p1, v3

    if-ge p1, v0, :cond_3b

    :goto_3a
    return v2

    :cond_3b
    return v1
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    const-string v0, ""

    invoke-static {v0}, Landroidx/appcompat/app/q;->d(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, La0/h;->j0:Ljava/lang/String;

    if-eqz v2, :cond_19

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "id: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, La0/h;->j0:Ljava/lang/String;

    const-string v3, " "

    invoke-static {v0, v2, v3}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_19
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "("

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, La0/h;->a0:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, La0/h;->b0:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ") - ("

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, La0/h;->W:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " x "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, La0/h;->X:I

    const-string v2, ")"

    invoke-static {v1, v0, v2}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final u(II)Z
    .registers 6

    if-nez p1, :cond_2e

    iget-object p1, p0, La0/h;->J:La0/e;

    iget-object v0, p1, La0/e;->f:La0/e;

    if-eqz v0, :cond_5b

    iget-boolean v0, v0, La0/e;->c:Z

    if-eqz v0, :cond_5b

    iget-object v0, p0, La0/h;->L:La0/e;

    iget-object v1, v0, La0/e;->f:La0/e;

    if-eqz v1, :cond_5b

    iget-boolean v2, v1, La0/e;->c:Z

    if-eqz v2, :cond_5b

    invoke-virtual {v1}, La0/e;->d()I

    move-result v1

    invoke-virtual {v0}, La0/e;->e()I

    move-result v0

    sub-int/2addr v1, v0

    iget-object v0, p1, La0/e;->f:La0/e;

    invoke-virtual {v0}, La0/e;->d()I

    move-result v0

    invoke-virtual {p1}, La0/e;->e()I

    move-result p1

    add-int/2addr p1, v0

    sub-int/2addr v1, p1

    if-lt v1, p2, :cond_5b

    goto :goto_59

    :cond_2e
    iget-object p1, p0, La0/h;->K:La0/e;

    iget-object v0, p1, La0/e;->f:La0/e;

    if-eqz v0, :cond_5b

    iget-boolean v0, v0, La0/e;->c:Z

    if-eqz v0, :cond_5b

    iget-object v0, p0, La0/h;->M:La0/e;

    iget-object v1, v0, La0/e;->f:La0/e;

    if-eqz v1, :cond_5b

    iget-boolean v2, v1, La0/e;->c:Z

    if-eqz v2, :cond_5b

    invoke-virtual {v1}, La0/e;->d()I

    move-result v1

    invoke-virtual {v0}, La0/e;->e()I

    move-result v0

    sub-int/2addr v1, v0

    iget-object v0, p1, La0/e;->f:La0/e;

    invoke-virtual {v0}, La0/e;->d()I

    move-result v0

    invoke-virtual {p1}, La0/e;->e()I

    move-result p1

    add-int/2addr p1, v0

    sub-int/2addr v1, p1

    if-lt v1, p2, :cond_5b

    :goto_59
    const/4 p1, 0x1

    return p1

    :cond_5b
    const/4 p1, 0x0

    return p1
.end method

.method public final v(La0/e$a;La0/h;La0/e$a;II)V
    .registers 6

    invoke-virtual {p0, p1}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p1

    invoke-virtual {p2, p3}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p2

    const/4 p3, 0x1

    invoke-virtual {p1, p2, p4, p5, p3}, La0/e;->b(La0/e;IIZ)Z

    return-void
.end method

.method public final w(I)Z
    .registers 5

    mul-int/lit8 p1, p1, 0x2

    iget-object v0, p0, La0/h;->R:[La0/e;

    aget-object v1, v0, p1

    iget-object v2, v1, La0/e;->f:La0/e;

    if-eqz v2, :cond_1b

    iget-object v2, v2, La0/e;->f:La0/e;

    if-eq v2, v1, :cond_1b

    const/4 v1, 0x1

    add-int/2addr p1, v1

    aget-object p1, v0, p1

    iget-object v0, p1, La0/e;->f:La0/e;

    if-eqz v0, :cond_1b

    iget-object v0, v0, La0/e;->f:La0/e;

    if-ne v0, p1, :cond_1b

    return v1

    :cond_1b
    const/4 p1, 0x0

    return p1
.end method

.method public final x()Z
    .registers 3

    iget-object v0, p0, La0/h;->J:La0/e;

    iget-object v1, v0, La0/e;->f:La0/e;

    if-eqz v1, :cond_a

    iget-object v1, v1, La0/e;->f:La0/e;

    if-eq v1, v0, :cond_14

    :cond_a
    iget-object v0, p0, La0/h;->L:La0/e;

    iget-object v1, v0, La0/e;->f:La0/e;

    if-eqz v1, :cond_16

    iget-object v1, v1, La0/e;->f:La0/e;

    if-ne v1, v0, :cond_16

    :cond_14
    const/4 v0, 0x1

    return v0

    :cond_16
    const/4 v0, 0x0

    return v0
.end method

.method public final y()Z
    .registers 3

    iget-object v0, p0, La0/h;->K:La0/e;

    iget-object v1, v0, La0/e;->f:La0/e;

    if-eqz v1, :cond_a

    iget-object v1, v1, La0/e;->f:La0/e;

    if-eq v1, v0, :cond_14

    :cond_a
    iget-object v0, p0, La0/h;->M:La0/e;

    iget-object v1, v0, La0/e;->f:La0/e;

    if-eqz v1, :cond_16

    iget-object v1, v1, La0/e;->f:La0/e;

    if-ne v1, v0, :cond_16

    :cond_14
    const/4 v0, 0x1

    return v0

    :cond_16
    const/4 v0, 0x0

    return v0
.end method

.method public final z()Z
    .registers 3

    iget-boolean v0, p0, La0/h;->g:Z

    if-eqz v0, :cond_c

    iget v0, p0, La0/h;->i0:I

    const/16 v1, 0x8

    if-eq v0, v1, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

###### Class a0.h.a (a0.h$a)
.class public final enum La0/h$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "La0/h$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:La0/h$a;

.field public static final enum b:La0/h$a;

.field public static final enum c:La0/h$a;

.field public static final enum d:La0/h$a;

.field public static final synthetic e:[La0/h$a;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    new-instance v0, La0/h$a;

    const-string v1, "FIXED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, La0/h$a;->a:La0/h$a;

    new-instance v1, La0/h$a;

    const-string v3, "WRAP_CONTENT"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, La0/h$a;->b:La0/h$a;

    new-instance v3, La0/h$a;

    const-string v5, "MATCH_CONSTRAINT"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, La0/h$a;->c:La0/h$a;

    new-instance v5, La0/h$a;

    const-string v7, "MATCH_PARENT"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, La0/h$a;->d:La0/h$a;

    const/4 v7, 0x4

    new-array v7, v7, [La0/h$a;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, La0/h$a;->e:[La0/h$a;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)La0/h$a;
    .registers 2

    const-class v0, La0/h$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, La0/h$a;

    return-object p0
.end method

.method public static values()[La0/h$a;
    .registers 1

    sget-object v0, La0/h$a;->e:[La0/h$a;

    invoke-virtual {v0}, [La0/h$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [La0/h$a;

    return-object v0
.end method
