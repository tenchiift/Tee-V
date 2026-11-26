###### Class androidx.transition.m (androidx.transition.m)
.class public Landroidx/transition/m;
.super Landroidx/transition/g;


# instance fields
.field public D:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/transition/g;",
            ">;"
        }
    .end annotation
.end field

.field public E:Z

.field public F:I

.field public G:Z

.field public H:I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroidx/transition/g;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/transition/m;->E:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/transition/m;->G:Z

    iput v0, p0, Landroidx/transition/m;->H:I

    return-void
.end method


# virtual methods
.method public final A(Landroid/view/View;)V
    .registers 5

    invoke-super {p0, p1}, Landroidx/transition/g;->A(Landroid/view/View;)V

    iget-object v0, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_a
    if-ge v1, v0, :cond_1a

    iget-object v2, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/transition/g;

    invoke-virtual {v2, p1}, Landroidx/transition/g;->A(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_1a
    return-void
.end method

.method public final B()V
    .registers 7

    iget-object v0, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-virtual {p0}, Landroidx/transition/g;->J()V

    invoke-virtual {p0}, Landroidx/transition/g;->m()V

    return-void

    :cond_f
    new-instance v0, Landroidx/transition/m$c;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object p0, v0, Landroidx/transition/m$c;->a:Landroidx/transition/m;

    iget-object v1, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_1e
    if-ge v4, v2, :cond_2c

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Landroidx/transition/g;

    invoke-virtual {v5, v0}, Landroidx/transition/g;->a(Landroidx/transition/g$f;)V

    goto :goto_1e

    :cond_2c
    iget-object v0, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iput v0, p0, Landroidx/transition/m;->F:I

    iget-boolean v0, p0, Landroidx/transition/m;->E:Z

    if-nez v0, :cond_6c

    const/4 v0, 0x1

    :goto_39
    iget-object v1, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_5e

    iget-object v1, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    add-int/lit8 v2, v0, -0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/transition/g;

    iget-object v2, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/transition/g;

    new-instance v4, Landroidx/transition/m$a;

    invoke-direct {v4, v2}, Landroidx/transition/m$a;-><init>(Landroidx/transition/g;)V

    invoke-virtual {v1, v4}, Landroidx/transition/g;->a(Landroidx/transition/g$f;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_39

    :cond_5e
    iget-object v0, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/transition/g;

    if-eqz v0, :cond_80

    invoke-virtual {v0}, Landroidx/transition/g;->B()V

    return-void

    :cond_6c
    iget-object v0, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    :goto_72
    if-ge v3, v1, :cond_80

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v3, v3, 0x1

    check-cast v2, Landroidx/transition/g;

    invoke-virtual {v2}, Landroidx/transition/g;->B()V

    goto :goto_72

    :cond_80
    return-void
.end method

.method public final C(JJ)V
    .registers 24

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-wide/from16 v3, p3

    iget-wide v5, v0, Landroidx/transition/g;->x:J

    iget-object v7, v0, Landroidx/transition/g;->j:Landroidx/transition/m;

    const-wide/16 v8, 0x0

    if-eqz v7, :cond_20

    cmp-long v7, v1, v8

    if-gez v7, :cond_16

    cmp-long v7, v3, v8

    if-ltz v7, :cond_e2

    :cond_16
    cmp-long v7, v1, v5

    if-lez v7, :cond_20

    cmp-long v7, v3, v5

    if-lez v7, :cond_20

    goto/16 :goto_e2

    :cond_20
    const/4 v7, 0x0

    const/4 v10, 0x1

    cmp-long v11, v1, v3

    if-gez v11, :cond_28

    const/4 v12, 0x1

    goto :goto_29

    :cond_28
    const/4 v12, 0x0

    :goto_29
    cmp-long v13, v1, v8

    if-ltz v13, :cond_31

    cmp-long v14, v3, v8

    if-ltz v14, :cond_39

    :cond_31
    cmp-long v14, v1, v5

    if-gtz v14, :cond_40

    cmp-long v14, v3, v5

    if-lez v14, :cond_40

    :cond_39
    iput-boolean v7, v0, Landroidx/transition/g;->s:Z

    sget-object v14, Landroidx/transition/g$g;->S8:Landroidx/appcompat/app/r;

    invoke-virtual {v0, v0, v14, v12}, Landroidx/transition/g;->w(Landroidx/transition/g;Landroidx/transition/g$g;Z)V

    :cond_40
    iget-boolean v14, v0, Landroidx/transition/m;->E:Z

    if-eqz v14, :cond_5e

    :goto_44
    iget-object v11, v0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v11

    if-ge v7, v11, :cond_5a

    iget-object v11, v0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v11, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroidx/transition/g;

    invoke-virtual {v11, v1, v2, v3, v4}, Landroidx/transition/g;->C(JJ)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_44

    :cond_5a
    move-wide/from16 v16, v8

    goto/16 :goto_c6

    :cond_5e
    const/4 v7, 0x1

    :goto_5f
    iget-object v14, v0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v14

    if-ge v7, v14, :cond_7a

    iget-object v14, v0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v14, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroidx/transition/g;

    iget-wide v14, v14, Landroidx/transition/g;->y:J

    cmp-long v16, v14, v3

    if-lez v16, :cond_77

    :goto_75
    sub-int/2addr v7, v10

    goto :goto_81

    :cond_77
    add-int/lit8 v7, v7, 0x1

    goto :goto_5f

    :cond_7a
    iget-object v7, v0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    goto :goto_75

    :goto_81
    if-ltz v11, :cond_a8

    :goto_83
    iget-object v11, v0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v11

    if-ge v7, v11, :cond_5a

    iget-object v11, v0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v11, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroidx/transition/g;

    iget-wide v14, v11, Landroidx/transition/g;->y:J

    move-wide/from16 v16, v8

    sub-long v8, v1, v14

    cmp-long v18, v8, v16

    if-gez v18, :cond_9e

    goto :goto_c6

    :cond_9e
    sub-long v14, v3, v14

    invoke-virtual {v11, v8, v9, v14, v15}, Landroidx/transition/g;->C(JJ)V

    add-int/lit8 v7, v7, 0x1

    move-wide/from16 v8, v16

    goto :goto_83

    :cond_a8
    move-wide/from16 v16, v8

    :goto_aa
    if-ltz v7, :cond_c6

    iget-object v8, v0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroidx/transition/g;

    iget-wide v14, v8, Landroidx/transition/g;->y:J

    sub-long v10, v1, v14

    sub-long v14, v3, v14

    invoke-virtual {v8, v10, v11, v14, v15}, Landroidx/transition/g;->C(JJ)V

    cmp-long v8, v10, v16

    if-ltz v8, :cond_c2

    goto :goto_c6

    :cond_c2
    add-int/lit8 v7, v7, -0x1

    const/4 v10, 0x1

    goto :goto_aa

    :cond_c6
    :goto_c6
    iget-object v7, v0, Landroidx/transition/g;->j:Landroidx/transition/m;

    if-eqz v7, :cond_e2

    cmp-long v7, v1, v5

    if-lez v7, :cond_d2

    cmp-long v1, v3, v5

    if-lez v1, :cond_d8

    :cond_d2
    if-gez v13, :cond_e2

    cmp-long v1, v3, v16

    if-ltz v1, :cond_e2

    :cond_d8
    if-lez v7, :cond_dd

    const/4 v9, 0x1

    iput-boolean v9, v0, Landroidx/transition/g;->s:Z

    :cond_dd
    sget-object v1, Landroidx/transition/g$g;->T8:Landroidx/appcompat/app/s;

    invoke-virtual {v0, v0, v1, v12}, Landroidx/transition/g;->w(Landroidx/transition/g;Landroidx/transition/g$g;Z)V

    :cond_e2
    :goto_e2
    return-void
.end method

.method public final D(J)V
    .registers 6

    iput-wide p1, p0, Landroidx/transition/g;->c:J

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_21

    iget-object v0, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    if-eqz v0, :cond_21

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_11
    if-ge v1, v0, :cond_21

    iget-object v2, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/transition/g;

    invoke-virtual {v2, p1, p2}, Landroidx/transition/g;->D(J)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    :cond_21
    return-void
.end method

.method public final E(Landroidx/transition/g$c;)V
    .registers 5

    iget v0, p0, Landroidx/transition/m;->H:I

    or-int/lit8 v0, v0, 0x8

    iput v0, p0, Landroidx/transition/m;->H:I

    iget-object v0, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_d
    if-ge v1, v0, :cond_1d

    iget-object v2, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/transition/g;

    invoke-virtual {v2, p1}, Landroidx/transition/g;->E(Landroidx/transition/g$c;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_1d
    return-void
.end method

.method public final F(Landroid/animation/TimeInterpolator;)V
    .registers 5

    iget v0, p0, Landroidx/transition/m;->H:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroidx/transition/m;->H:I

    iget-object v0, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    if-eqz v0, :cond_1f

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_f
    if-ge v1, v0, :cond_1f

    iget-object v2, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/transition/g;

    invoke-virtual {v2, p1}, Landroidx/transition/g;->F(Landroid/animation/TimeInterpolator;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :cond_1f
    iput-object p1, p0, Landroidx/transition/g;->d:Landroid/animation/TimeInterpolator;

    return-void
.end method

.method public final G(Lk7/c;)V
    .registers 4

    invoke-super {p0, p1}, Landroidx/transition/g;->G(Lk7/c;)V

    iget v0, p0, Landroidx/transition/m;->H:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p0, Landroidx/transition/m;->H:I

    iget-object v0, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    if-eqz v0, :cond_24

    const/4 v0, 0x0

    :goto_e
    iget-object v1, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_24

    iget-object v1, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/transition/g;

    invoke-virtual {v1, p1}, Landroidx/transition/g;->G(Lk7/c;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    :cond_24
    return-void
.end method

.method public final H()V
    .registers 4

    iget v0, p0, Landroidx/transition/m;->H:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Landroidx/transition/m;->H:I

    iget-object v0, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_d
    if-ge v1, v0, :cond_1d

    iget-object v2, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/transition/g;

    invoke-virtual {v2}, Landroidx/transition/g;->H()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_1d
    return-void
.end method

.method public final I(J)V
    .registers 3

    iput-wide p1, p0, Landroidx/transition/g;->b:J

    return-void
.end method

.method public final K(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    invoke-super {p0, p1}, Landroidx/transition/g;->K(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    :goto_5
    iget-object v2, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_3a

    const-string v2, "\n"

    invoke-static {v0, v2}, Landroidx/appcompat/app/t;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/transition/g;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroidx/transition/g;->K(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_3a
    return-object v0
.end method

.method public final L(Landroidx/transition/g;)V
    .registers 7

    iget-object v0, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput-object p0, p1, Landroidx/transition/g;->j:Landroidx/transition/m;

    iget-wide v0, p0, Landroidx/transition/g;->c:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_12

    invoke-virtual {p1, v0, v1}, Landroidx/transition/g;->D(J)V

    :cond_12
    iget v0, p0, Landroidx/transition/m;->H:I

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_1d

    iget-object v0, p0, Landroidx/transition/g;->d:Landroid/animation/TimeInterpolator;

    invoke-virtual {p1, v0}, Landroidx/transition/g;->F(Landroid/animation/TimeInterpolator;)V

    :cond_1d
    iget v0, p0, Landroidx/transition/m;->H:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_26

    invoke-virtual {p1}, Landroidx/transition/g;->H()V

    :cond_26
    iget v0, p0, Landroidx/transition/m;->H:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_31

    iget-object v0, p0, Landroidx/transition/g;->w:Lk7/c;

    invoke-virtual {p1, v0}, Landroidx/transition/g;->G(Lk7/c;)V

    :cond_31
    iget v0, p0, Landroidx/transition/m;->H:I

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_3b

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroidx/transition/g;->E(Landroidx/transition/g$c;)V

    :cond_3b
    return-void
.end method

.method public final M(I)V
    .registers 4

    const/4 v0, 0x1

    if-eqz p1, :cond_15

    if-ne p1, v0, :cond_9

    const/4 p1, 0x0

    iput-boolean p1, p0, Landroidx/transition/m;->E:Z

    return-void

    :cond_9
    new-instance v0, Landroid/util/AndroidRuntimeException;

    const-string v1, "Invalid parameter for TransitionSet ordering: "

    invoke-static {p1, v1}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_15
    iput-boolean v0, p0, Landroidx/transition/m;->E:Z

    return-void
.end method

.method public final b(Landroid/view/View;)V
    .registers 4

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_17

    iget-object v1, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/transition/g;

    invoke-virtual {v1, p1}, Landroidx/transition/g;->b(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_17
    iget-object v0, p0, Landroidx/transition/g;->f:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final cancel()V
    .registers 4

    invoke-super {p0}, Landroidx/transition/g;->cancel()V

    iget-object v0, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_a
    if-ge v1, v0, :cond_1a

    iget-object v2, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/transition/g;

    invoke-virtual {v2}, Landroidx/transition/g;->cancel()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_1a
    return-void
.end method

.method public final bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    invoke-virtual {p0}, Landroidx/transition/m;->j()Landroidx/transition/g;

    move-result-object v0

    return-object v0
.end method

.method public final d(Landroidx/transition/o;)V
    .registers 8

    iget-object v0, p1, Landroidx/transition/o;->b:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroidx/transition/g;->v(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_28

    iget-object v1, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :cond_f
    :goto_f
    if-ge v3, v2, :cond_28

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Landroidx/transition/g;

    invoke-virtual {v4, v0}, Landroidx/transition/g;->v(Landroid/view/View;)Z

    move-result v5

    if-eqz v5, :cond_f

    invoke-virtual {v4, p1}, Landroidx/transition/g;->d(Landroidx/transition/o;)V

    iget-object v5, p1, Landroidx/transition/o;->c:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f

    :cond_28
    return-void
.end method

.method public final f(Landroidx/transition/o;)V
    .registers 5

    iget-object v0, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_7
    if-ge v1, v0, :cond_17

    iget-object v2, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/transition/g;

    invoke-virtual {v2, p1}, Landroidx/transition/g;->f(Landroidx/transition/o;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_17
    return-void
.end method

.method public final g(Landroidx/transition/o;)V
    .registers 8

    iget-object v0, p1, Landroidx/transition/o;->b:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroidx/transition/g;->v(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_28

    iget-object v1, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :cond_f
    :goto_f
    if-ge v3, v2, :cond_28

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Landroidx/transition/g;

    invoke-virtual {v4, v0}, Landroidx/transition/g;->v(Landroid/view/View;)Z

    move-result v5

    if-eqz v5, :cond_f

    invoke-virtual {v4, p1}, Landroidx/transition/g;->g(Landroidx/transition/o;)V

    iget-object v5, p1, Landroidx/transition/o;->c:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f

    :cond_28
    return-void
.end method

.method public final j()Landroidx/transition/g;
    .registers 6

    invoke-super {p0}, Landroidx/transition/g;->j()Landroidx/transition/g;

    move-result-object v0

    check-cast v0, Landroidx/transition/m;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    iget-object v1, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_14
    if-ge v2, v1, :cond_2c

    iget-object v3, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/transition/g;

    invoke-virtual {v3}, Landroidx/transition/g;->j()Landroidx/transition/g;

    move-result-object v3

    iget-object v4, v0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput-object v0, v3, Landroidx/transition/g;->j:Landroidx/transition/m;

    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    :cond_2c
    return-object v0
.end method

.method public final l(Landroid/view/ViewGroup;Landroidx/transition/p;Landroidx/transition/p;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .registers 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "Landroidx/transition/p;",
            "Landroidx/transition/p;",
            "Ljava/util/ArrayList<",
            "Landroidx/transition/o;",
            ">;",
            "Ljava/util/ArrayList<",
            "Landroidx/transition/o;",
            ">;)V"
        }
    .end annotation

    iget-wide v0, p0, Landroidx/transition/g;->b:J

    iget-object v2, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_9
    if-ge v3, v2, :cond_3d

    iget-object v4, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Landroidx/transition/g;

    const-wide/16 v6, 0x0

    cmp-long v4, v0, v6

    if-lez v4, :cond_21

    iget-boolean v4, p0, Landroidx/transition/m;->E:Z

    if-nez v4, :cond_28

    if-nez v3, :cond_21

    goto :goto_28

    :cond_21
    :goto_21
    move-object v6, p1

    move-object v7, p2

    move-object v8, p3

    move-object v9, p4

    move-object/from16 v10, p5

    goto :goto_37

    :cond_28
    :goto_28
    iget-wide v8, v5, Landroidx/transition/g;->b:J

    cmp-long v4, v8, v6

    if-lez v4, :cond_33

    add-long/2addr v8, v0

    invoke-virtual {v5, v8, v9}, Landroidx/transition/g;->I(J)V

    goto :goto_21

    :cond_33
    invoke-virtual {v5, v0, v1}, Landroidx/transition/g;->I(J)V

    goto :goto_21

    :goto_37
    invoke-virtual/range {v5 .. v10}, Landroidx/transition/g;->l(Landroid/view/ViewGroup;Landroidx/transition/p;Landroidx/transition/p;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    :cond_3d
    return-void
.end method

.method public final n(Landroid/view/View;)Landroidx/transition/g;
    .registers 2

    const/4 p0, 0x0

    throw p0
.end method

.method public final t()Z
    .registers 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    iget-object v2, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1d

    iget-object v2, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/transition/g;

    invoke-virtual {v2}, Landroidx/transition/g;->t()Z

    move-result v2

    if-eqz v2, :cond_1a

    const/4 v0, 0x1

    return v0

    :cond_1a
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_1d
    return v0
.end method

.method public final x(Landroid/view/View;)V
    .registers 5

    invoke-super {p0, p1}, Landroidx/transition/g;->x(Landroid/view/View;)V

    iget-object v0, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_a
    if-ge v1, v0, :cond_1a

    iget-object v2, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/transition/g;

    invoke-virtual {v2, p1}, Landroidx/transition/g;->x(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_1a
    return-void
.end method

.method public final y()V
    .registers 8

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Landroidx/transition/g;->x:J

    new-instance v0, Landroidx/transition/m$b;

    invoke-direct {v0, p0}, Landroidx/transition/m$b;-><init>(Landroidx/transition/m;)V

    const/4 v1, 0x0

    :goto_a
    iget-object v2, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_39

    iget-object v2, p0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/transition/g;

    invoke-virtual {v2, v0}, Landroidx/transition/g;->a(Landroidx/transition/g$f;)V

    invoke-virtual {v2}, Landroidx/transition/g;->y()V

    iget-wide v3, v2, Landroidx/transition/g;->x:J

    iget-boolean v5, p0, Landroidx/transition/m;->E:Z

    if-eqz v5, :cond_2f

    iget-wide v5, p0, Landroidx/transition/g;->x:J

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    iput-wide v2, p0, Landroidx/transition/g;->x:J

    goto :goto_36

    :cond_2f
    iget-wide v5, p0, Landroidx/transition/g;->x:J

    iput-wide v5, v2, Landroidx/transition/g;->y:J

    add-long/2addr v5, v3

    iput-wide v5, p0, Landroidx/transition/g;->x:J

    :goto_36
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_39
    return-void
.end method

.method public final z(Landroidx/transition/g$f;)Landroidx/transition/g;
    .registers 2

    invoke-super {p0, p1}, Landroidx/transition/g;->z(Landroidx/transition/g$f;)Landroidx/transition/g;

    return-object p0
.end method

###### Class androidx.transition.m.a (androidx.transition.m$a)
.class public final Landroidx/transition/m$a;
.super Landroidx/transition/k;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/transition/g;


# direct methods
.method public constructor <init>(Landroidx/transition/g;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/transition/m$a;->a:Landroidx/transition/g;

    return-void
.end method


# virtual methods
.method public final f(Landroidx/transition/g;)V
    .registers 3

    iget-object v0, p0, Landroidx/transition/m$a;->a:Landroidx/transition/g;

    invoke-virtual {v0}, Landroidx/transition/g;->B()V

    invoke-virtual {p1, p0}, Landroidx/transition/g;->z(Landroidx/transition/g$f;)Landroidx/transition/g;

    return-void
.end method

###### Class androidx.transition.m.b (androidx.transition.m$b)
.class public final Landroidx/transition/m$b;
.super Landroidx/transition/k;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/transition/m;


# direct methods
.method public constructor <init>(Landroidx/transition/m;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/transition/m$b;->a:Landroidx/transition/m;

    return-void
.end method


# virtual methods
.method public final g(Landroidx/transition/g;)V
    .registers 4

    iget-object v0, p0, Landroidx/transition/m$b;->a:Landroidx/transition/m;

    iget-object v1, v0, Landroidx/transition/m;->D:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v0}, Landroidx/transition/m;->t()Z

    move-result p1

    if-nez p1, :cond_1b

    sget-object p1, Landroidx/transition/g$g;->U8:Landroidx/appcompat/app/t;

    const/4 v1, 0x0

    invoke-virtual {v0, v0, p1, v1}, Landroidx/transition/g;->w(Landroidx/transition/g;Landroidx/transition/g$g;Z)V

    const/4 p1, 0x1

    iput-boolean p1, v0, Landroidx/transition/g;->s:Z

    sget-object p1, Landroidx/transition/g$g;->T8:Landroidx/appcompat/app/s;

    invoke-virtual {v0, v0, p1, v1}, Landroidx/transition/g;->w(Landroidx/transition/g;Landroidx/transition/g$g;Z)V

    :cond_1b
    return-void
.end method

###### Class androidx.transition.m.c (androidx.transition.m$c)
.class public final Landroidx/transition/m$c;
.super Landroidx/transition/k;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field public a:Landroidx/transition/m;


# virtual methods
.method public final e(Landroidx/transition/g;)V
    .registers 3

    iget-object p1, p0, Landroidx/transition/m$c;->a:Landroidx/transition/m;

    iget-boolean v0, p1, Landroidx/transition/m;->G:Z

    if-nez v0, :cond_c

    invoke-virtual {p1}, Landroidx/transition/g;->J()V

    const/4 v0, 0x1

    iput-boolean v0, p1, Landroidx/transition/m;->G:Z

    :cond_c
    return-void
.end method

.method public final f(Landroidx/transition/g;)V
    .registers 4

    iget-object v0, p0, Landroidx/transition/m$c;->a:Landroidx/transition/m;

    iget v1, v0, Landroidx/transition/m;->F:I

    add-int/lit8 v1, v1, -0x1

    iput v1, v0, Landroidx/transition/m;->F:I

    if-nez v1, :cond_10

    const/4 v1, 0x0

    iput-boolean v1, v0, Landroidx/transition/m;->G:Z

    invoke-virtual {v0}, Landroidx/transition/g;->m()V

    :cond_10
    invoke-virtual {p1, p0}, Landroidx/transition/g;->z(Landroidx/transition/g$f;)Landroidx/transition/g;

    return-void
.end method
