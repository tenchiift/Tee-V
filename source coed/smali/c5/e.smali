###### Class c5.e (c5.e)
.class public abstract Lc5/e;
.super Ljava/lang/Object;

# interfaces
.implements Lc5/g1;


# instance fields
.field public final a:Lc5/q1$c;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lc5/q1$c;

    invoke-direct {v0}, Lc5/q1$c;-><init>()V

    iput-object v0, p0, Lc5/e;->a:Lc5/q1$c;

    return-void
.end method


# virtual methods
.method public F()I
    .registers 2

    invoke-virtual {p0}, Lc5/e;->h()I

    move-result v0

    return v0
.end method

.method public J()J
    .registers 3

    invoke-virtual {p0}, Lc5/e;->getCurrentPosition()J

    move-result-wide v0

    return-wide v0
.end method

.method public K()J
    .registers 3

    invoke-virtual {p0}, Lc5/e;->getCurrentPosition()J

    move-result-wide v0

    return-wide v0
.end method

.method public M()J
    .registers 3

    invoke-virtual {p0}, Lc5/e;->getCurrentPosition()J

    move-result-wide v0

    return-wide v0
.end method

.method public final N()V
    .registers 8

    invoke-interface {p0}, Lc5/g1;->I()J

    move-result-wide v0

    invoke-interface {p0}, Lc5/g1;->getCurrentPosition()J

    move-result-wide v2

    add-long/2addr v2, v0

    invoke-interface {p0}, Lc5/g1;->getDuration()J

    move-result-wide v0

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v6, v0, v4

    if-eqz v6, :cond_1a

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    :cond_1a
    const-wide/16 v0, 0x0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lc5/e;->s(J)V

    return-void
.end method

.method public final O()V
    .registers 8

    invoke-interface {p0}, Lc5/g1;->Q()J

    move-result-wide v0

    neg-long v0, v0

    invoke-interface {p0}, Lc5/g1;->getCurrentPosition()J

    move-result-wide v2

    add-long/2addr v2, v0

    invoke-interface {p0}, Lc5/g1;->getDuration()J

    move-result-wide v0

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v6, v0, v4

    if-eqz v6, :cond_1b

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    :cond_1b
    const-wide/16 v0, 0x0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lc5/e;->s(J)V

    return-void
.end method

.method public final R(Lc5/g1$a;)Lc5/g1$a;
    .registers 10

    new-instance v0, Lc5/g1$a$a;

    invoke-direct {v0}, Lc5/g1$a$a;-><init>()V

    iget-object p1, p1, Lc5/g1$a;->a:Ld7/i;

    iget-object v1, v0, Lc5/g1$a$a;->a:Ld7/i$a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_e
    iget-object v4, p1, Ld7/i;->a:Landroid/util/SparseBooleanArray;

    invoke-virtual {v4}, Landroid/util/SparseBooleanArray;->size()I

    move-result v4

    if-ge v3, v4, :cond_20

    invoke-virtual {p1, v3}, Ld7/i;->a(I)I

    move-result v4

    invoke-virtual {v1, v4}, Ld7/i$a;->a(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    :cond_20
    invoke-interface {p0}, Lc5/g1;->a()Z

    move-result p1

    const/4 v3, 0x1

    xor-int/2addr p1, v3

    const/4 v4, 0x3

    invoke-virtual {v0, v4, p1}, Lc5/g1$a$a;->a(IZ)V

    invoke-virtual {p0}, Lc5/e;->f()Z

    move-result p1

    if-eqz p1, :cond_38

    invoke-interface {p0}, Lc5/g1;->a()Z

    move-result p1

    if-nez p1, :cond_38

    const/4 p1, 0x1

    goto :goto_39

    :cond_38
    const/4 p1, 0x0

    :goto_39
    const/4 v4, 0x4

    invoke-virtual {v0, v4, p1}, Lc5/g1$a$a;->a(IZ)V

    invoke-interface {p0}, Lc5/g1;->t()Lc5/q1;

    move-result-object p1

    invoke-virtual {p1}, Lc5/q1;->p()Z

    move-result v4

    const/4 v5, -0x1

    if-eqz v4, :cond_4a

    const/4 p1, -0x1

    goto :goto_5d

    :cond_4a
    invoke-interface {p0}, Lc5/g1;->h()I

    move-result v4

    invoke-interface {p0}, Lc5/g1;->w()I

    move-result v6

    if-ne v6, v3, :cond_55

    const/4 v6, 0x0

    :cond_55
    invoke-interface {p0}, Lc5/g1;->L()Z

    move-result v7

    invoke-virtual {p1, v4, v6, v7}, Lc5/q1;->k(IIZ)I

    move-result p1

    :goto_5d
    if-eq p1, v5, :cond_61

    const/4 p1, 0x1

    goto :goto_62

    :cond_61
    const/4 p1, 0x0

    :goto_62
    if-eqz p1, :cond_6c

    invoke-interface {p0}, Lc5/g1;->a()Z

    move-result p1

    if-nez p1, :cond_6c

    const/4 p1, 0x1

    goto :goto_6d

    :cond_6c
    const/4 p1, 0x0

    :goto_6d
    const/4 v4, 0x5

    invoke-virtual {v0, v4, p1}, Lc5/g1$a$a;->a(IZ)V

    invoke-interface {p0}, Lc5/g1;->t()Lc5/q1;

    move-result-object p1

    invoke-virtual {p1}, Lc5/q1;->p()Z

    move-result p1

    if-nez p1, :cond_b5

    invoke-interface {p0}, Lc5/g1;->t()Lc5/q1;

    move-result-object p1

    invoke-virtual {p1}, Lc5/q1;->p()Z

    move-result v4

    if-eqz v4, :cond_87

    const/4 p1, -0x1

    goto :goto_9a

    :cond_87
    invoke-interface {p0}, Lc5/g1;->h()I

    move-result v4

    invoke-interface {p0}, Lc5/g1;->w()I

    move-result v6

    if-ne v6, v3, :cond_92

    const/4 v6, 0x0

    :cond_92
    invoke-interface {p0}, Lc5/g1;->L()Z

    move-result v7

    invoke-virtual {p1, v4, v6, v7}, Lc5/q1;->k(IIZ)I

    move-result p1

    :goto_9a
    if-eq p1, v5, :cond_9e

    const/4 p1, 0x1

    goto :goto_9f

    :cond_9e
    const/4 p1, 0x0

    :goto_9f
    if-nez p1, :cond_ad

    invoke-virtual {p0}, Lc5/e;->S()Z

    move-result p1

    if-eqz p1, :cond_ad

    invoke-virtual {p0}, Lc5/e;->f()Z

    move-result p1

    if-eqz p1, :cond_b5

    :cond_ad
    invoke-interface {p0}, Lc5/g1;->a()Z

    move-result p1

    if-nez p1, :cond_b5

    const/4 p1, 0x1

    goto :goto_b6

    :cond_b5
    const/4 p1, 0x0

    :goto_b6
    const/4 v4, 0x6

    invoke-virtual {v0, v4, p1}, Lc5/g1$a$a;->a(IZ)V

    invoke-interface {p0}, Lc5/g1;->t()Lc5/q1;

    move-result-object p1

    invoke-virtual {p1}, Lc5/q1;->p()Z

    move-result v4

    if-eqz v4, :cond_c6

    const/4 p1, -0x1

    goto :goto_d9

    :cond_c6
    invoke-interface {p0}, Lc5/g1;->h()I

    move-result v4

    invoke-interface {p0}, Lc5/g1;->w()I

    move-result v6

    if-ne v6, v3, :cond_d1

    const/4 v6, 0x0

    :cond_d1
    invoke-interface {p0}, Lc5/g1;->L()Z

    move-result v7

    invoke-virtual {p1, v4, v6, v7}, Lc5/q1;->e(IIZ)I

    move-result p1

    :goto_d9
    if-eq p1, v5, :cond_dd

    const/4 p1, 0x1

    goto :goto_de

    :cond_dd
    const/4 p1, 0x0

    :goto_de
    if-eqz p1, :cond_e8

    invoke-interface {p0}, Lc5/g1;->a()Z

    move-result p1

    if-nez p1, :cond_e8

    const/4 p1, 0x1

    goto :goto_e9

    :cond_e8
    const/4 p1, 0x0

    :goto_e9
    const/4 v4, 0x7

    invoke-virtual {v0, v4, p1}, Lc5/g1$a$a;->a(IZ)V

    invoke-interface {p0}, Lc5/g1;->t()Lc5/q1;

    move-result-object p1

    invoke-virtual {p1}, Lc5/q1;->p()Z

    move-result p1

    if-nez p1, :cond_131

    invoke-interface {p0}, Lc5/g1;->t()Lc5/q1;

    move-result-object p1

    invoke-virtual {p1}, Lc5/q1;->p()Z

    move-result v4

    if-eqz v4, :cond_103

    const/4 p1, -0x1

    goto :goto_116

    :cond_103
    invoke-interface {p0}, Lc5/g1;->h()I

    move-result v4

    invoke-interface {p0}, Lc5/g1;->w()I

    move-result v6

    if-ne v6, v3, :cond_10e

    const/4 v6, 0x0

    :cond_10e
    invoke-interface {p0}, Lc5/g1;->L()Z

    move-result v7

    invoke-virtual {p1, v4, v6, v7}, Lc5/q1;->e(IIZ)I

    move-result p1

    :goto_116
    if-eq p1, v5, :cond_11a

    const/4 p1, 0x1

    goto :goto_11b

    :cond_11a
    const/4 p1, 0x0

    :goto_11b
    if-nez p1, :cond_129

    invoke-virtual {p0}, Lc5/e;->S()Z

    move-result p1

    if-eqz p1, :cond_131

    invoke-virtual {p0}, Lc5/e;->g()Z

    move-result p1

    if-eqz p1, :cond_131

    :cond_129
    invoke-interface {p0}, Lc5/g1;->a()Z

    move-result p1

    if-nez p1, :cond_131

    const/4 p1, 0x1

    goto :goto_132

    :cond_131
    const/4 p1, 0x0

    :goto_132
    const/16 v4, 0x8

    invoke-virtual {v0, v4, p1}, Lc5/g1$a$a;->a(IZ)V

    invoke-interface {p0}, Lc5/g1;->a()Z

    move-result p1

    xor-int/2addr p1, v3

    const/16 v4, 0x9

    invoke-virtual {v0, v4, p1}, Lc5/g1$a$a;->a(IZ)V

    invoke-virtual {p0}, Lc5/e;->f()Z

    move-result p1

    if-eqz p1, :cond_14f

    invoke-interface {p0}, Lc5/g1;->a()Z

    move-result p1

    if-nez p1, :cond_14f

    const/4 p1, 0x1

    goto :goto_150

    :cond_14f
    const/4 p1, 0x0

    :goto_150
    const/16 v4, 0xa

    invoke-virtual {v0, v4, p1}, Lc5/g1$a$a;->a(IZ)V

    invoke-virtual {p0}, Lc5/e;->f()Z

    move-result p1

    if-eqz p1, :cond_162

    invoke-interface {p0}, Lc5/g1;->a()Z

    move-result p1

    if-nez p1, :cond_162

    const/4 v2, 0x1

    :cond_162
    const/16 p1, 0xb

    invoke-virtual {v0, p1, v2}, Lc5/g1$a$a;->a(IZ)V

    new-instance p1, Lc5/g1$a;

    invoke-virtual {v1}, Ld7/i$a;->b()Ld7/i;

    move-result-object v0

    invoke-direct {p1, v0}, Lc5/g1$a;-><init>(Ld7/i;)V

    return-object p1
.end method

.method public final S()Z
    .registers 6

    invoke-interface {p0}, Lc5/g1;->t()Lc5/q1;

    move-result-object v0

    invoke-virtual {v0}, Lc5/q1;->p()Z

    move-result v1

    if-nez v1, :cond_1e

    invoke-interface {p0}, Lc5/g1;->h()I

    move-result v1

    iget-object v2, p0, Lc5/e;->a:Lc5/q1$c;

    const-wide/16 v3, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    move-result-object v0

    invoke-virtual {v0}, Lc5/q1$c;->a()Z

    move-result v0

    if-eqz v0, :cond_1e

    const/4 v0, 0x1

    return v0

    :cond_1e
    const/4 v0, 0x0

    return v0
.end method

.method public final c()Lc5/t0;
    .registers 6

    invoke-interface {p0}, Lc5/g1;->t()Lc5/q1;

    move-result-object v0

    invoke-virtual {v0}, Lc5/q1;->p()Z

    move-result v1

    if-eqz v1, :cond_c

    const/4 v0, 0x0

    return-object v0

    :cond_c
    invoke-interface {p0}, Lc5/g1;->h()I

    move-result v1

    iget-object v2, p0, Lc5/e;->a:Lc5/q1$c;

    const-wide/16 v3, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    move-result-object v0

    iget-object v0, v0, Lc5/q1$c;->c:Lc5/t0;

    return-object v0
.end method

.method public final f()Z
    .registers 6

    invoke-interface {p0}, Lc5/g1;->t()Lc5/q1;

    move-result-object v0

    invoke-virtual {v0}, Lc5/q1;->p()Z

    move-result v1

    if-nez v1, :cond_1c

    invoke-interface {p0}, Lc5/g1;->h()I

    move-result v1

    iget-object v2, p0, Lc5/e;->a:Lc5/q1$c;

    const-wide/16 v3, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    move-result-object v0

    iget-boolean v0, v0, Lc5/q1$c;->h:Z

    if-eqz v0, :cond_1c

    const/4 v0, 0x1

    return v0

    :cond_1c
    const/4 v0, 0x0

    return v0
.end method

.method public final g()Z
    .registers 6

    invoke-interface {p0}, Lc5/g1;->t()Lc5/q1;

    move-result-object v0

    invoke-virtual {v0}, Lc5/q1;->p()Z

    move-result v1

    if-nez v1, :cond_1c

    invoke-interface {p0}, Lc5/g1;->h()I

    move-result v1

    iget-object v2, p0, Lc5/e;->a:Lc5/q1$c;

    const-wide/16 v3, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    move-result-object v0

    iget-boolean v0, v0, Lc5/q1$c;->i:Z

    if-eqz v0, :cond_1c

    const/4 v0, 0x1

    return v0

    :cond_1c
    const/4 v0, 0x0

    return v0
.end method

.method public final i()V
    .registers 11

    invoke-interface {p0}, Lc5/g1;->t()Lc5/q1;

    move-result-object v0

    invoke-virtual {v0}, Lc5/q1;->p()Z

    move-result v0

    if-nez v0, :cond_ad

    invoke-interface {p0}, Lc5/g1;->a()Z

    move-result v0

    if-eqz v0, :cond_12

    goto/16 :goto_ad

    :cond_12
    invoke-interface {p0}, Lc5/g1;->t()Lc5/q1;

    move-result-object v0

    invoke-virtual {v0}, Lc5/q1;->p()Z

    move-result v1

    const/4 v2, -0x1

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_21

    const/4 v0, -0x1

    goto :goto_34

    :cond_21
    invoke-interface {p0}, Lc5/g1;->h()I

    move-result v1

    invoke-interface {p0}, Lc5/g1;->w()I

    move-result v5

    if-ne v5, v3, :cond_2c

    const/4 v5, 0x0

    :cond_2c
    invoke-interface {p0}, Lc5/g1;->L()Z

    move-result v6

    invoke-virtual {v0, v1, v5, v6}, Lc5/q1;->k(IIZ)I

    move-result v0

    :goto_34
    if-eq v0, v2, :cond_38

    const/4 v0, 0x1

    goto :goto_39

    :cond_38
    const/4 v0, 0x0

    :goto_39
    invoke-virtual {p0}, Lc5/e;->S()Z

    move-result v1

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v1, :cond_72

    invoke-virtual {p0}, Lc5/e;->f()Z

    move-result v1

    if-nez v1, :cond_72

    if-eqz v0, :cond_ad

    invoke-interface {p0}, Lc5/g1;->t()Lc5/q1;

    move-result-object v0

    invoke-virtual {v0}, Lc5/q1;->p()Z

    move-result v1

    if-eqz v1, :cond_58

    const/4 v0, -0x1

    goto :goto_6c

    :cond_58
    invoke-interface {p0}, Lc5/g1;->h()I

    move-result v1

    invoke-interface {p0}, Lc5/g1;->w()I

    move-result v7

    if-ne v7, v3, :cond_63

    goto :goto_64

    :cond_63
    move v4, v7

    :goto_64
    invoke-interface {p0}, Lc5/g1;->L()Z

    move-result v3

    invoke-virtual {v0, v1, v4, v3}, Lc5/q1;->k(IIZ)I

    move-result v0

    :goto_6c
    if-eq v0, v2, :cond_ad

    invoke-interface {p0, v0, v5, v6}, Lc5/g1;->z(IJ)V

    return-void

    :cond_72
    if-eqz v0, :cond_a8

    invoke-interface {p0}, Lc5/g1;->getCurrentPosition()J

    move-result-wide v0

    invoke-interface {p0}, Lc5/g1;->E()V

    const/16 v7, 0xbb8

    int-to-long v7, v7

    cmp-long v9, v0, v7

    if-gtz v9, :cond_a8

    invoke-interface {p0}, Lc5/g1;->t()Lc5/q1;

    move-result-object v0

    invoke-virtual {v0}, Lc5/q1;->p()Z

    move-result v1

    if-eqz v1, :cond_8e

    const/4 v0, -0x1

    goto :goto_a2

    :cond_8e
    invoke-interface {p0}, Lc5/g1;->h()I

    move-result v1

    invoke-interface {p0}, Lc5/g1;->w()I

    move-result v7

    if-ne v7, v3, :cond_99

    goto :goto_9a

    :cond_99
    move v4, v7

    :goto_9a
    invoke-interface {p0}, Lc5/g1;->L()Z

    move-result v3

    invoke-virtual {v0, v1, v4, v3}, Lc5/q1;->k(IIZ)I

    move-result v0

    :goto_a2
    if-eq v0, v2, :cond_ad

    invoke-interface {p0, v0, v5, v6}, Lc5/g1;->z(IJ)V

    return-void

    :cond_a8
    const-wide/16 v0, 0x0

    invoke-virtual {p0, v0, v1}, Lc5/e;->s(J)V

    :cond_ad
    :goto_ad
    return-void
.end method

.method public final isPlaying()Z
    .registers 3

    invoke-interface {p0}, Lc5/g1;->k()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_15

    invoke-interface {p0}, Lc5/g1;->B()Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-interface {p0}, Lc5/g1;->q()I

    move-result v0

    if-nez v0, :cond_15

    const/4 v0, 0x1

    return v0

    :cond_15
    const/4 v0, 0x0

    return v0
.end method

.method public final p(I)Z
    .registers 3

    invoke-interface {p0}, Lc5/g1;->A()Lc5/g1$a;

    move-result-object v0

    iget-object v0, v0, Lc5/g1$a;->a:Ld7/i;

    iget-object v0, v0, Ld7/i;->a:Landroid/util/SparseBooleanArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result p1

    return p1
.end method

.method public final s(J)V
    .registers 4

    invoke-interface {p0}, Lc5/g1;->h()I

    move-result v0

    invoke-interface {p0, v0, p1, p2}, Lc5/g1;->z(IJ)V

    return-void
.end method

.method public final x()V
    .registers 9

    invoke-interface {p0}, Lc5/g1;->t()Lc5/q1;

    move-result-object v0

    invoke-virtual {v0}, Lc5/q1;->p()Z

    move-result v0

    if-nez v0, :cond_78

    invoke-interface {p0}, Lc5/g1;->a()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_78

    :cond_11
    invoke-interface {p0}, Lc5/g1;->t()Lc5/q1;

    move-result-object v0

    invoke-virtual {v0}, Lc5/q1;->p()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, -0x1

    if-eqz v1, :cond_20

    const/4 v0, -0x1

    goto :goto_33

    :cond_20
    invoke-interface {p0}, Lc5/g1;->h()I

    move-result v1

    invoke-interface {p0}, Lc5/g1;->w()I

    move-result v5

    if-ne v5, v2, :cond_2b

    const/4 v5, 0x0

    :cond_2b
    invoke-interface {p0}, Lc5/g1;->L()Z

    move-result v6

    invoke-virtual {v0, v1, v5, v6}, Lc5/q1;->e(IIZ)I

    move-result v0

    :goto_33
    if-eq v0, v4, :cond_37

    const/4 v0, 0x1

    goto :goto_38

    :cond_37
    const/4 v0, 0x0

    :goto_38
    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v0, :cond_65

    invoke-interface {p0}, Lc5/g1;->t()Lc5/q1;

    move-result-object v0

    invoke-virtual {v0}, Lc5/q1;->p()Z

    move-result v1

    if-eqz v1, :cond_4b

    const/4 v0, -0x1

    goto :goto_5f

    :cond_4b
    invoke-interface {p0}, Lc5/g1;->h()I

    move-result v1

    invoke-interface {p0}, Lc5/g1;->w()I

    move-result v7

    if-ne v7, v2, :cond_56

    goto :goto_57

    :cond_56
    move v3, v7

    :goto_57
    invoke-interface {p0}, Lc5/g1;->L()Z

    move-result v2

    invoke-virtual {v0, v1, v3, v2}, Lc5/q1;->e(IIZ)I

    move-result v0

    :goto_5f
    if-eq v0, v4, :cond_78

    invoke-interface {p0, v0, v5, v6}, Lc5/g1;->z(IJ)V

    return-void

    :cond_65
    invoke-virtual {p0}, Lc5/e;->S()Z

    move-result v0

    if-eqz v0, :cond_78

    invoke-virtual {p0}, Lc5/e;->g()Z

    move-result v0

    if-eqz v0, :cond_78

    invoke-interface {p0}, Lc5/g1;->h()I

    move-result v0

    invoke-interface {p0, v0, v5, v6}, Lc5/g1;->z(IJ)V

    :cond_78
    :goto_78
    return-void
.end method
