###### Class a0.k (a0.k)
.class public final La0/k;
.super La0/h;


# instance fields
.field public r0:F

.field public s0:I

.field public t0:I

.field public u0:La0/e;

.field public v0:I

.field public w0:Z


# direct methods
.method public constructor <init>()V
    .registers 5

    invoke-direct {p0}, La0/h;-><init>()V

    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, La0/k;->r0:F

    const/4 v0, -0x1

    iput v0, p0, La0/k;->s0:I

    iput v0, p0, La0/k;->t0:I

    iget-object v0, p0, La0/h;->K:La0/e;

    iput-object v0, p0, La0/k;->u0:La0/e;

    const/4 v0, 0x0

    iput v0, p0, La0/k;->v0:I

    iget-object v1, p0, La0/h;->S:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iget-object v1, p0, La0/h;->S:Ljava/util/ArrayList;

    iget-object v2, p0, La0/k;->u0:La0/e;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, La0/h;->R:[La0/e;

    array-length v1, v1

    :goto_22
    if-ge v0, v1, :cond_2d

    iget-object v2, p0, La0/h;->R:[La0/e;

    iget-object v3, p0, La0/k;->u0:La0/e;

    aput-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    :cond_2d
    return-void
.end method


# virtual methods
.method public final A()Z
    .registers 2

    iget-boolean v0, p0, La0/k;->w0:Z

    return v0
.end method

.method public final B()Z
    .registers 2

    iget-boolean v0, p0, La0/k;->w0:Z

    return v0
.end method

.method public final Q(Ly/d;Z)V
    .registers 5

    iget-object p2, p0, La0/h;->V:La0/h;

    if-nez p2, :cond_5

    return-void

    :cond_5
    iget-object p2, p0, La0/k;->u0:La0/e;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2}, Ly/d;->n(Ljava/lang/Object;)I

    move-result p1

    iget p2, p0, La0/k;->v0:I

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ne p2, v0, :cond_25

    iput p1, p0, La0/h;->a0:I

    iput v1, p0, La0/h;->b0:I

    iget-object p1, p0, La0/h;->V:La0/h;

    invoke-virtual {p1}, La0/h;->k()I

    move-result p1

    invoke-virtual {p0, p1}, La0/h;->L(I)V

    invoke-virtual {p0, v1}, La0/h;->O(I)V

    return-void

    :cond_25
    iput v1, p0, La0/h;->a0:I

    iput p1, p0, La0/h;->b0:I

    iget-object p1, p0, La0/h;->V:La0/h;

    invoke-virtual {p1}, La0/h;->q()I

    move-result p1

    invoke-virtual {p0, p1}, La0/h;->O(I)V

    invoke-virtual {p0, v1}, La0/h;->L(I)V

    return-void
.end method

.method public final R(I)V
    .registers 3

    iget-object v0, p0, La0/k;->u0:La0/e;

    invoke-virtual {v0, p1}, La0/e;->l(I)V

    const/4 p1, 0x1

    iput-boolean p1, p0, La0/k;->w0:Z

    return-void
.end method

.method public final S(I)V
    .registers 5

    iget v0, p0, La0/k;->v0:I

    if-ne v0, p1, :cond_5

    goto :goto_2c

    :cond_5
    iput p1, p0, La0/k;->v0:I

    iget-object p1, p0, La0/h;->S:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    iget v0, p0, La0/k;->v0:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_16

    iget-object v0, p0, La0/h;->J:La0/e;

    iput-object v0, p0, La0/k;->u0:La0/e;

    goto :goto_1a

    :cond_16
    iget-object v0, p0, La0/h;->K:La0/e;

    iput-object v0, p0, La0/k;->u0:La0/e;

    :goto_1a
    iget-object v0, p0, La0/k;->u0:La0/e;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, La0/h;->R:[La0/e;

    array-length v0, p1

    const/4 v1, 0x0

    :goto_23
    if-ge v1, v0, :cond_2c

    iget-object v2, p0, La0/k;->u0:La0/e;

    aput-object v2, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_23

    :cond_2c
    :goto_2c
    return-void
.end method

.method public final b(Ly/d;Z)V
    .registers 10

    iget-object p2, p0, La0/h;->V:La0/h;

    check-cast p2, La0/i;

    if-nez p2, :cond_8

    goto/16 :goto_e5

    :cond_8
    sget-object v0, La0/e$a;->a:La0/e$a;

    invoke-virtual {p2, v0}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v0

    sget-object v1, La0/e$a;->c:La0/e$a;

    invoke-virtual {p2, v1}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v1

    iget-object v2, p0, La0/h;->V:La0/h;

    sget-object v3, La0/h$a;->b:La0/h$a;

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_24

    iget-object v2, v2, La0/h;->U:[La0/h$a;

    aget-object v2, v2, v5

    if-ne v2, v3, :cond_24

    const/4 v2, 0x1

    goto :goto_25

    :cond_24
    const/4 v2, 0x0

    :goto_25
    iget v6, p0, La0/k;->v0:I

    if-nez v6, :cond_42

    sget-object v0, La0/e$a;->b:La0/e$a;

    invoke-virtual {p2, v0}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v0

    sget-object v1, La0/e$a;->d:La0/e$a;

    invoke-virtual {p2, v1}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v1

    iget-object p2, p0, La0/h;->V:La0/h;

    if-eqz p2, :cond_40

    iget-object p2, p2, La0/h;->U:[La0/h$a;

    aget-object p2, p2, v4

    if-ne p2, v3, :cond_40

    goto :goto_41

    :cond_40
    const/4 v4, 0x0

    :goto_41
    move v2, v4

    :cond_42
    iget-boolean p2, p0, La0/k;->w0:Z

    const/4 v3, -0x1

    const/4 v4, 0x5

    if-eqz p2, :cond_80

    iget-object p2, p0, La0/k;->u0:La0/e;

    iget-boolean v6, p2, La0/e;->c:Z

    if-eqz v6, :cond_80

    invoke-virtual {p1, p2}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object p2

    iget-object v6, p0, La0/k;->u0:La0/e;

    invoke-virtual {v6}, La0/e;->d()I

    move-result v6

    invoke-virtual {p1, p2, v6}, Ly/d;->d(Ly/f;I)V

    iget v6, p0, La0/k;->s0:I

    if-eq v6, v3, :cond_69

    if-eqz v2, :cond_7d

    invoke-virtual {p1, v1}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v0

    invoke-virtual {p1, v0, p2, v5, v4}, Ly/d;->f(Ly/f;Ly/f;II)V

    goto :goto_7d

    :cond_69
    iget v6, p0, La0/k;->t0:I

    if-eq v6, v3, :cond_7d

    if-eqz v2, :cond_7d

    invoke-virtual {p1, v1}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v1

    invoke-virtual {p1, v0}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v0

    invoke-virtual {p1, p2, v0, v5, v4}, Ly/d;->f(Ly/f;Ly/f;II)V

    invoke-virtual {p1, v1, p2, v5, v4}, Ly/d;->f(Ly/f;Ly/f;II)V

    :cond_7d
    :goto_7d
    iput-boolean v5, p0, La0/k;->w0:Z

    return-void

    :cond_80
    iget p2, p0, La0/k;->s0:I

    const/16 v6, 0x8

    if-eq p2, v3, :cond_9f

    iget-object p2, p0, La0/k;->u0:La0/e;

    invoke-virtual {p1, p2}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object p2

    invoke-virtual {p1, v0}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v0

    iget v3, p0, La0/k;->s0:I

    invoke-virtual {p1, p2, v0, v3, v6}, Ly/d;->e(Ly/f;Ly/f;II)V

    if-eqz v2, :cond_e5

    invoke-virtual {p1, v1}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v0

    invoke-virtual {p1, v0, p2, v5, v4}, Ly/d;->f(Ly/f;Ly/f;II)V

    return-void

    :cond_9f
    iget p2, p0, La0/k;->t0:I

    if-eq p2, v3, :cond_c0

    iget-object p2, p0, La0/k;->u0:La0/e;

    invoke-virtual {p1, p2}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object p2

    invoke-virtual {p1, v1}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v1

    iget v3, p0, La0/k;->t0:I

    neg-int v3, v3

    invoke-virtual {p1, p2, v1, v3, v6}, Ly/d;->e(Ly/f;Ly/f;II)V

    if-eqz v2, :cond_e5

    invoke-virtual {p1, v0}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v0

    invoke-virtual {p1, p2, v0, v5, v4}, Ly/d;->f(Ly/f;Ly/f;II)V

    invoke-virtual {p1, v1, p2, v5, v4}, Ly/d;->f(Ly/f;Ly/f;II)V

    return-void

    :cond_c0
    iget p2, p0, La0/k;->r0:F

    const/high16 v0, -0x40800000    # -1.0f

    cmpl-float p2, p2, v0

    if-eqz p2, :cond_e5

    iget-object p2, p0, La0/k;->u0:La0/e;

    invoke-virtual {p1, p2}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object p2

    invoke-virtual {p1, v1}, Ly/d;->k(Ljava/lang/Object;)Ly/f;

    move-result-object v1

    iget v2, p0, La0/k;->r0:F

    invoke-virtual {p1}, Ly/d;->l()Ly/b;

    move-result-object v3

    iget-object v4, v3, Ly/b;->d:Ly/b$a;

    invoke-interface {v4, p2, v0}, Ly/b$a;->j(Ly/f;F)V

    iget-object p2, v3, Ly/b;->d:Ly/b$a;

    invoke-interface {p2, v1, v2}, Ly/b$a;->j(Ly/f;F)V

    invoke-virtual {p1, v3}, Ly/d;->c(Ly/b;)V

    :cond_e5
    :goto_e5
    return-void
.end method

.method public final c()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final i(La0/e$a;)La0/e;
    .registers 4

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_18

    const/4 v1, 0x2

    if-eq p1, v1, :cond_11

    const/4 v1, 0x3

    if-eq p1, v1, :cond_18

    const/4 v0, 0x4

    if-eq p1, v0, :cond_11

    goto :goto_1f

    :cond_11
    iget p1, p0, La0/k;->v0:I

    if-nez p1, :cond_1f

    iget-object p1, p0, La0/k;->u0:La0/e;

    return-object p1

    :cond_18
    iget p1, p0, La0/k;->v0:I

    if-ne p1, v0, :cond_1f

    iget-object p1, p0, La0/k;->u0:La0/e;

    return-object p1

    :cond_1f
    :goto_1f
    const/4 p1, 0x0

    return-object p1
.end method
