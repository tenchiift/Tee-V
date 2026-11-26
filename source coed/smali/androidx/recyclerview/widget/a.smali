###### Class androidx.recyclerview.widget.a (androidx.recyclerview.widget.a)
.class public final Landroidx/recyclerview/widget/a;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ls0/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ls0/d;"
        }
    .end annotation
.end field

.field public final b:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/recyclerview/widget/a$a;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/recyclerview/widget/a$a;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Landroidx/recyclerview/widget/w;

.field public final e:Landroidx/recyclerview/widget/q;

.field public f:I


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/w;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ls0/d;

    const/16 v1, 0x1e

    invoke-direct {v0, v1}, Ls0/d;-><init>(I)V

    iput-object v0, p0, Landroidx/recyclerview/widget/a;->a:Ls0/d;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/recyclerview/widget/a;->b:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/recyclerview/widget/a;->c:Ljava/util/ArrayList;

    const/4 v0, 0x0

    iput v0, p0, Landroidx/recyclerview/widget/a;->f:I

    iput-object p1, p0, Landroidx/recyclerview/widget/a;->d:Landroidx/recyclerview/widget/w;

    new-instance p1, Landroidx/recyclerview/widget/q;

    invoke-direct {p1, p0}, Landroidx/recyclerview/widget/q;-><init>(Landroidx/recyclerview/widget/a;)V

    iput-object p1, p0, Landroidx/recyclerview/widget/a;->e:Landroidx/recyclerview/widget/q;

    return-void
.end method


# virtual methods
.method public final a(I)Z
    .registers 10

    iget-object v0, p0, Landroidx/recyclerview/widget/a;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_8
    if-ge v3, v1, :cond_3a

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/recyclerview/widget/a$a;

    iget v5, v4, Landroidx/recyclerview/widget/a$a;->a:I

    const/16 v6, 0x8

    const/4 v7, 0x1

    if-ne v5, v6, :cond_22

    iget v4, v4, Landroidx/recyclerview/widget/a$a;->d:I

    add-int/lit8 v5, v3, 0x1

    invoke-virtual {p0, v4, v5}, Landroidx/recyclerview/widget/a;->f(II)I

    move-result v4

    if-ne v4, p1, :cond_37

    goto :goto_33

    :cond_22
    if-ne v5, v7, :cond_37

    iget v5, v4, Landroidx/recyclerview/widget/a$a;->b:I

    iget v4, v4, Landroidx/recyclerview/widget/a$a;->d:I

    add-int/2addr v4, v5

    :goto_29
    if-ge v5, v4, :cond_37

    add-int/lit8 v6, v3, 0x1

    invoke-virtual {p0, v5, v6}, Landroidx/recyclerview/widget/a;->f(II)I

    move-result v6

    if-ne v6, p1, :cond_34

    :goto_33
    return v7

    :cond_34
    add-int/lit8 v5, v5, 0x1

    goto :goto_29

    :cond_37
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_3a
    return v2
.end method

.method public final b()V
    .registers 7

    iget-object v0, p0, Landroidx/recyclerview/widget/a;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_8
    if-ge v3, v1, :cond_18

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/recyclerview/widget/a$a;

    iget-object v5, p0, Landroidx/recyclerview/widget/a;->d:Landroidx/recyclerview/widget/w;

    invoke-virtual {v5, v4}, Landroidx/recyclerview/widget/w;->a(Landroidx/recyclerview/widget/a$a;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_18
    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/a;->k(Ljava/util/ArrayList;)V

    iput v2, p0, Landroidx/recyclerview/widget/a;->f:I

    return-void
.end method

.method public final c()V
    .registers 10

    invoke-virtual {p0}, Landroidx/recyclerview/widget/a;->b()V

    iget-object v0, p0, Landroidx/recyclerview/widget/a;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_b
    if-ge v3, v1, :cond_60

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/recyclerview/widget/a$a;

    iget v5, v4, Landroidx/recyclerview/widget/a$a;->a:I

    const/4 v6, 0x1

    iget-object v7, p0, Landroidx/recyclerview/widget/a;->d:Landroidx/recyclerview/widget/w;

    if-eq v5, v6, :cond_53

    const/4 v8, 0x2

    if-eq v5, v8, :cond_3d

    const/4 v6, 0x4

    if-eq v5, v6, :cond_30

    const/16 v6, 0x8

    if-eq v5, v6, :cond_25

    goto :goto_5d

    :cond_25
    invoke-virtual {v7, v4}, Landroidx/recyclerview/widget/w;->a(Landroidx/recyclerview/widget/a$a;)V

    iget v5, v4, Landroidx/recyclerview/widget/a$a;->b:I

    iget v4, v4, Landroidx/recyclerview/widget/a$a;->d:I

    invoke-virtual {v7, v5, v4}, Landroidx/recyclerview/widget/w;->d(II)V

    goto :goto_5d

    :cond_30
    invoke-virtual {v7, v4}, Landroidx/recyclerview/widget/w;->a(Landroidx/recyclerview/widget/a$a;)V

    iget v5, v4, Landroidx/recyclerview/widget/a$a;->b:I

    iget v6, v4, Landroidx/recyclerview/widget/a$a;->d:I

    iget-object v4, v4, Landroidx/recyclerview/widget/a$a;->c:Ljava/lang/Object;

    invoke-virtual {v7, v5, v6, v4}, Landroidx/recyclerview/widget/w;->b(IILjava/lang/Object;)V

    goto :goto_5d

    :cond_3d
    invoke-virtual {v7, v4}, Landroidx/recyclerview/widget/w;->a(Landroidx/recyclerview/widget/a$a;)V

    iget v5, v4, Landroidx/recyclerview/widget/a$a;->b:I

    iget v4, v4, Landroidx/recyclerview/widget/a$a;->d:I

    iget-object v7, v7, Landroidx/recyclerview/widget/w;->a:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v7, v5, v4, v6}, Landroidx/recyclerview/widget/RecyclerView;->U(IIZ)V

    iput-boolean v6, v7, Landroidx/recyclerview/widget/RecyclerView;->l0:Z

    iget-object v5, v7, Landroidx/recyclerview/widget/RecyclerView;->i0:Landroidx/recyclerview/widget/RecyclerView$z;

    iget v6, v5, Landroidx/recyclerview/widget/RecyclerView$z;->c:I

    add-int/2addr v6, v4

    iput v6, v5, Landroidx/recyclerview/widget/RecyclerView$z;->c:I

    goto :goto_5d

    :cond_53
    invoke-virtual {v7, v4}, Landroidx/recyclerview/widget/w;->a(Landroidx/recyclerview/widget/a$a;)V

    iget v5, v4, Landroidx/recyclerview/widget/a$a;->b:I

    iget v4, v4, Landroidx/recyclerview/widget/a$a;->d:I

    invoke-virtual {v7, v5, v4}, Landroidx/recyclerview/widget/w;->c(II)V

    :goto_5d
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    :cond_60
    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/a;->k(Ljava/util/ArrayList;)V

    iput v2, p0, Landroidx/recyclerview/widget/a;->f:I

    return-void
.end method

.method public final d(Landroidx/recyclerview/widget/a$a;)V
    .registers 15

    iget v0, p1, Landroidx/recyclerview/widget/a$a;->a:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_85

    const/16 v2, 0x8

    if-eq v0, v2, :cond_85

    iget v2, p1, Landroidx/recyclerview/widget/a$a;->b:I

    invoke-virtual {p0, v2, v0}, Landroidx/recyclerview/widget/a;->l(II)I

    move-result v0

    iget v2, p1, Landroidx/recyclerview/widget/a$a;->b:I

    iget v3, p1, Landroidx/recyclerview/widget/a$a;->a:I

    const/4 v4, 0x2

    const/4 v5, 0x4

    if-eq v3, v4, :cond_2f

    if-ne v3, v5, :cond_1b

    const/4 v3, 0x1

    goto :goto_30

    :cond_1b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "op should be remove or update."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2f
    const/4 v3, 0x0

    :goto_30
    const/4 v6, 0x1

    const/4 v7, 0x1

    :goto_32
    iget v8, p1, Landroidx/recyclerview/widget/a$a;->d:I

    iget-object v9, p0, Landroidx/recyclerview/widget/a;->a:Ls0/d;

    const/4 v10, 0x0

    if-ge v6, v8, :cond_6d

    iget v8, p1, Landroidx/recyclerview/widget/a$a;->b:I

    mul-int v11, v3, v6

    add-int/2addr v11, v8

    iget v8, p1, Landroidx/recyclerview/widget/a$a;->a:I

    invoke-virtual {p0, v11, v8}, Landroidx/recyclerview/widget/a;->l(II)I

    move-result v8

    iget v11, p1, Landroidx/recyclerview/widget/a$a;->a:I

    if-eq v11, v4, :cond_50

    if-eq v11, v5, :cond_4b

    goto :goto_55

    :cond_4b
    add-int/lit8 v12, v0, 0x1

    if-ne v8, v12, :cond_55

    goto :goto_52

    :cond_50
    if-ne v8, v0, :cond_55

    :goto_52
    add-int/lit8 v7, v7, 0x1

    goto :goto_6a

    :cond_55
    :goto_55
    iget-object v12, p1, Landroidx/recyclerview/widget/a$a;->c:Ljava/lang/Object;

    invoke-virtual {p0, v12, v11, v0, v7}, Landroidx/recyclerview/widget/a;->h(Ljava/lang/Object;III)Landroidx/recyclerview/widget/a$a;

    move-result-object v0

    invoke-virtual {p0, v0, v2}, Landroidx/recyclerview/widget/a;->e(Landroidx/recyclerview/widget/a$a;I)V

    iput-object v10, v0, Landroidx/recyclerview/widget/a$a;->c:Ljava/lang/Object;

    invoke-virtual {v9, v0}, Ls0/d;->c(Ljava/lang/Object;)Z

    iget v0, p1, Landroidx/recyclerview/widget/a$a;->a:I

    if-ne v0, v5, :cond_68

    add-int/2addr v2, v7

    :cond_68
    move v0, v8

    const/4 v7, 0x1

    :goto_6a
    add-int/lit8 v6, v6, 0x1

    goto :goto_32

    :cond_6d
    iget-object v1, p1, Landroidx/recyclerview/widget/a$a;->c:Ljava/lang/Object;

    iput-object v10, p1, Landroidx/recyclerview/widget/a$a;->c:Ljava/lang/Object;

    invoke-virtual {v9, p1}, Ls0/d;->c(Ljava/lang/Object;)Z

    if-lez v7, :cond_84

    iget p1, p1, Landroidx/recyclerview/widget/a$a;->a:I

    invoke-virtual {p0, v1, p1, v0, v7}, Landroidx/recyclerview/widget/a;->h(Ljava/lang/Object;III)Landroidx/recyclerview/widget/a$a;

    move-result-object p1

    invoke-virtual {p0, p1, v2}, Landroidx/recyclerview/widget/a;->e(Landroidx/recyclerview/widget/a$a;I)V

    iput-object v10, p1, Landroidx/recyclerview/widget/a$a;->c:Ljava/lang/Object;

    invoke-virtual {v9, p1}, Ls0/d;->c(Ljava/lang/Object;)Z

    :cond_84
    return-void

    :cond_85
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "should not dispatch add or move for pre layout"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final e(Landroidx/recyclerview/widget/a$a;I)V
    .registers 6

    iget-object v0, p0, Landroidx/recyclerview/widget/a;->d:Landroidx/recyclerview/widget/w;

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/w;->a(Landroidx/recyclerview/widget/a$a;)V

    iget v1, p1, Landroidx/recyclerview/widget/a$a;->a:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1d

    const/4 v2, 0x4

    if-ne v1, v2, :cond_15

    iget v1, p1, Landroidx/recyclerview/widget/a$a;->d:I

    iget-object p1, p1, Landroidx/recyclerview/widget/a$a;->c:Ljava/lang/Object;

    invoke-virtual {v0, p2, v1, p1}, Landroidx/recyclerview/widget/w;->b(IILjava/lang/Object;)V

    return-void

    :cond_15
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "only remove and update ops can be dispatched in first pass"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1d
    iget p1, p1, Landroidx/recyclerview/widget/a$a;->d:I

    iget-object v0, v0, Landroidx/recyclerview/widget/w;->a:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v1, 0x1

    invoke-virtual {v0, p2, p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->U(IIZ)V

    iput-boolean v1, v0, Landroidx/recyclerview/widget/RecyclerView;->l0:Z

    iget-object p2, v0, Landroidx/recyclerview/widget/RecyclerView;->i0:Landroidx/recyclerview/widget/RecyclerView$z;

    iget v0, p2, Landroidx/recyclerview/widget/RecyclerView$z;->c:I

    add-int/2addr v0, p1

    iput v0, p2, Landroidx/recyclerview/widget/RecyclerView$z;->c:I

    return-void
.end method

.method public final f(II)I
    .registers 9

    iget-object v0, p0, Landroidx/recyclerview/widget/a;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    :goto_6
    if-ge p2, v1, :cond_3f

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/recyclerview/widget/a$a;

    iget v3, v2, Landroidx/recyclerview/widget/a$a;->a:I

    const/16 v4, 0x8

    if-ne v3, v4, :cond_26

    iget v3, v2, Landroidx/recyclerview/widget/a$a;->b:I

    if-ne v3, p1, :cond_1b

    iget p1, v2, Landroidx/recyclerview/widget/a$a;->d:I

    goto :goto_3c

    :cond_1b
    if-ge v3, p1, :cond_1f

    add-int/lit8 p1, p1, -0x1

    :cond_1f
    iget v2, v2, Landroidx/recyclerview/widget/a$a;->d:I

    if-gt v2, p1, :cond_3c

    add-int/lit8 p1, p1, 0x1

    goto :goto_3c

    :cond_26
    iget v4, v2, Landroidx/recyclerview/widget/a$a;->b:I

    if-gt v4, p1, :cond_3c

    const/4 v5, 0x2

    if-ne v3, v5, :cond_36

    iget v2, v2, Landroidx/recyclerview/widget/a$a;->d:I

    add-int/2addr v4, v2

    if-ge p1, v4, :cond_34

    const/4 p1, -0x1

    return p1

    :cond_34
    sub-int/2addr p1, v2

    goto :goto_3c

    :cond_36
    const/4 v4, 0x1

    if-ne v3, v4, :cond_3c

    iget v2, v2, Landroidx/recyclerview/widget/a$a;->d:I

    add-int/2addr p1, v2

    :cond_3c
    :goto_3c
    add-int/lit8 p2, p2, 0x1

    goto :goto_6

    :cond_3f
    return p1
.end method

.method public final g()Z
    .registers 2

    iget-object v0, p0, Landroidx/recyclerview/widget/a;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public final h(Ljava/lang/Object;III)Landroidx/recyclerview/widget/a$a;
    .registers 6

    iget-object v0, p0, Landroidx/recyclerview/widget/a;->a:Ls0/d;

    invoke-virtual {v0}, Ls0/d;->a()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/a$a;

    if-nez v0, :cond_18

    new-instance v0, Landroidx/recyclerview/widget/a$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput p2, v0, Landroidx/recyclerview/widget/a$a;->a:I

    iput p3, v0, Landroidx/recyclerview/widget/a$a;->b:I

    iput p4, v0, Landroidx/recyclerview/widget/a$a;->d:I

    iput-object p1, v0, Landroidx/recyclerview/widget/a$a;->c:Ljava/lang/Object;

    return-object v0

    :cond_18
    iput p2, v0, Landroidx/recyclerview/widget/a$a;->a:I

    iput p3, v0, Landroidx/recyclerview/widget/a$a;->b:I

    iput p4, v0, Landroidx/recyclerview/widget/a$a;->d:I

    iput-object p1, v0, Landroidx/recyclerview/widget/a$a;->c:Ljava/lang/Object;

    return-object v0
.end method

.method public final i(Landroidx/recyclerview/widget/a$a;)V
    .registers 6

    iget-object v0, p0, Landroidx/recyclerview/widget/a;->c:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget v0, p1, Landroidx/recyclerview/widget/a$a;->a:I

    iget-object v1, p0, Landroidx/recyclerview/widget/a;->d:Landroidx/recyclerview/widget/w;

    const/4 v2, 0x1

    if-eq v0, v2, :cond_49

    const/4 v3, 0x2

    if-eq v0, v3, :cond_3c

    const/4 v2, 0x4

    if-eq v0, v2, :cond_32

    const/16 v2, 0x8

    if-ne v0, v2, :cond_1e

    iget v0, p1, Landroidx/recyclerview/widget/a$a;->b:I

    iget p1, p1, Landroidx/recyclerview/widget/a$a;->d:I

    invoke-virtual {v1, v0, p1}, Landroidx/recyclerview/widget/w;->d(II)V

    return-void

    :cond_1e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown update op type for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_32
    iget v0, p1, Landroidx/recyclerview/widget/a$a;->b:I

    iget v2, p1, Landroidx/recyclerview/widget/a$a;->d:I

    iget-object p1, p1, Landroidx/recyclerview/widget/a$a;->c:Ljava/lang/Object;

    invoke-virtual {v1, v0, v2, p1}, Landroidx/recyclerview/widget/w;->b(IILjava/lang/Object;)V

    return-void

    :cond_3c
    iget v0, p1, Landroidx/recyclerview/widget/a$a;->b:I

    iget p1, p1, Landroidx/recyclerview/widget/a$a;->d:I

    iget-object v1, v1, Landroidx/recyclerview/widget/w;->a:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v3, 0x0

    invoke-virtual {v1, v0, p1, v3}, Landroidx/recyclerview/widget/RecyclerView;->U(IIZ)V

    iput-boolean v2, v1, Landroidx/recyclerview/widget/RecyclerView;->l0:Z

    return-void

    :cond_49
    iget v0, p1, Landroidx/recyclerview/widget/a$a;->b:I

    iget p1, p1, Landroidx/recyclerview/widget/a$a;->d:I

    invoke-virtual {v1, v0, p1}, Landroidx/recyclerview/widget/w;->c(II)V

    return-void
.end method

.method public final j()V
    .registers 19

    move-object/from16 v0, p0

    iget-object v1, v0, Landroidx/recyclerview/widget/a;->e:Landroidx/recyclerview/widget/q;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_7
    :goto_7
    iget-object v2, v0, Landroidx/recyclerview/widget/a;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    const/4 v6, 0x0

    :goto_10
    const/16 v7, 0x8

    const/4 v8, -0x1

    if-ltz v3, :cond_26

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroidx/recyclerview/widget/a$a;

    iget v9, v9, Landroidx/recyclerview/widget/a$a;->a:I

    if-ne v9, v7, :cond_22

    if-eqz v6, :cond_23

    goto :goto_27

    :cond_22
    const/4 v6, 0x1

    :cond_23
    add-int/lit8 v3, v3, -0x1

    goto :goto_10

    :cond_26
    const/4 v3, -0x1

    :goto_27
    const/4 v6, 0x2

    const/4 v9, 0x4

    const/4 v10, 0x0

    if-eq v3, v8, :cond_1c4

    add-int/lit8 v7, v3, 0x1

    iget-object v11, v1, Landroidx/recyclerview/widget/q;->a:Landroidx/recyclerview/widget/a;

    iget-object v12, v11, Landroidx/recyclerview/widget/a;->a:Ls0/d;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroidx/recyclerview/widget/a$a;

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroidx/recyclerview/widget/a$a;

    iget v15, v14, Landroidx/recyclerview/widget/a$a;->a:I

    if-eq v15, v4, :cond_197

    if-eq v15, v6, :cond_a4

    if-eq v15, v9, :cond_47

    goto :goto_7

    :cond_47
    iget v5, v13, Landroidx/recyclerview/widget/a$a;->d:I

    iget v6, v14, Landroidx/recyclerview/widget/a$a;->b:I

    if-ge v5, v6, :cond_52

    add-int/lit8 v6, v6, -0x1

    iput v6, v14, Landroidx/recyclerview/widget/a$a;->b:I

    goto :goto_64

    :cond_52
    iget v8, v14, Landroidx/recyclerview/widget/a$a;->d:I

    add-int/2addr v6, v8

    if-ge v5, v6, :cond_64

    add-int/lit8 v8, v8, -0x1

    iput v8, v14, Landroidx/recyclerview/widget/a$a;->d:I

    iget v5, v13, Landroidx/recyclerview/widget/a$a;->b:I

    iget-object v6, v14, Landroidx/recyclerview/widget/a$a;->c:Ljava/lang/Object;

    invoke-virtual {v11, v6, v9, v5, v4}, Landroidx/recyclerview/widget/a;->h(Ljava/lang/Object;III)Landroidx/recyclerview/widget/a$a;

    move-result-object v4

    goto :goto_65

    :cond_64
    :goto_64
    move-object v4, v10

    :goto_65
    iget v5, v13, Landroidx/recyclerview/widget/a$a;->b:I

    iget v6, v14, Landroidx/recyclerview/widget/a$a;->b:I

    if-gt v5, v6, :cond_70

    add-int/lit8 v6, v6, 0x1

    iput v6, v14, Landroidx/recyclerview/widget/a$a;->b:I

    goto :goto_84

    :cond_70
    iget v8, v14, Landroidx/recyclerview/widget/a$a;->d:I

    add-int/2addr v6, v8

    if-ge v5, v6, :cond_84

    sub-int/2addr v6, v5

    add-int/lit8 v5, v5, 0x1

    iget-object v8, v14, Landroidx/recyclerview/widget/a$a;->c:Ljava/lang/Object;

    invoke-virtual {v11, v8, v9, v5, v6}, Landroidx/recyclerview/widget/a;->h(Ljava/lang/Object;III)Landroidx/recyclerview/widget/a$a;

    move-result-object v5

    iget v8, v14, Landroidx/recyclerview/widget/a$a;->d:I

    sub-int/2addr v8, v6

    iput v8, v14, Landroidx/recyclerview/widget/a$a;->d:I

    goto :goto_85

    :cond_84
    :goto_84
    move-object v5, v10

    :goto_85
    invoke-virtual {v2, v7, v13}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    iget v6, v14, Landroidx/recyclerview/widget/a$a;->d:I

    if-lez v6, :cond_90

    invoke-virtual {v2, v3, v14}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_98

    :cond_90
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    iput-object v10, v14, Landroidx/recyclerview/widget/a$a;->c:Ljava/lang/Object;

    invoke-virtual {v12, v14}, Ls0/d;->c(Ljava/lang/Object;)Z

    :goto_98
    if-eqz v4, :cond_9d

    invoke-virtual {v2, v3, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :cond_9d
    if-eqz v5, :cond_7

    invoke-virtual {v2, v3, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto/16 :goto_7

    :cond_a4
    iget v8, v13, Landroidx/recyclerview/widget/a$a;->b:I

    iget v9, v13, Landroidx/recyclerview/widget/a$a;->d:I

    if-ge v8, v9, :cond_b9

    iget v15, v14, Landroidx/recyclerview/widget/a$a;->b:I

    if-ne v15, v8, :cond_b7

    iget v15, v14, Landroidx/recyclerview/widget/a$a;->d:I

    sub-int v8, v9, v8

    if-ne v15, v8, :cond_b7

    const/4 v5, 0x1

    :goto_b5
    const/4 v8, 0x0

    goto :goto_c9

    :cond_b7
    const/4 v5, 0x0

    goto :goto_b5

    :cond_b9
    iget v15, v14, Landroidx/recyclerview/widget/a$a;->b:I

    add-int/lit8 v5, v9, 0x1

    if-ne v15, v5, :cond_c7

    iget v5, v14, Landroidx/recyclerview/widget/a$a;->d:I

    sub-int/2addr v8, v9

    if-ne v5, v8, :cond_c7

    const/4 v5, 0x1

    :goto_c5
    const/4 v8, 0x1

    goto :goto_c9

    :cond_c7
    const/4 v5, 0x0

    goto :goto_c5

    :goto_c9
    iget v15, v14, Landroidx/recyclerview/widget/a$a;->b:I

    if-ge v9, v15, :cond_d2

    add-int/lit8 v15, v15, -0x1

    iput v15, v14, Landroidx/recyclerview/widget/a$a;->b:I

    goto :goto_ee

    :cond_d2
    iget v10, v14, Landroidx/recyclerview/widget/a$a;->d:I

    add-int/2addr v15, v10

    if-ge v9, v15, :cond_ee

    add-int/lit8 v10, v10, -0x1

    iput v10, v14, Landroidx/recyclerview/widget/a$a;->d:I

    iput v6, v13, Landroidx/recyclerview/widget/a$a;->a:I

    iput v4, v13, Landroidx/recyclerview/widget/a$a;->d:I

    iget v3, v14, Landroidx/recyclerview/widget/a$a;->d:I

    if-nez v3, :cond_7

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    const/4 v2, 0x0

    iput-object v2, v14, Landroidx/recyclerview/widget/a$a;->c:Ljava/lang/Object;

    invoke-virtual {v12, v14}, Ls0/d;->c(Ljava/lang/Object;)Z

    goto/16 :goto_7

    :cond_ee
    :goto_ee
    iget v4, v13, Landroidx/recyclerview/widget/a$a;->b:I

    iget v9, v14, Landroidx/recyclerview/widget/a$a;->b:I

    if-gt v4, v9, :cond_fa

    add-int/lit8 v9, v9, 0x1

    iput v9, v14, Landroidx/recyclerview/widget/a$a;->b:I

    :cond_f8
    const/4 v10, 0x0

    goto :goto_111

    :cond_fa
    iget v10, v14, Landroidx/recyclerview/widget/a$a;->d:I

    add-int/2addr v9, v10

    if-ge v4, v9, :cond_f8

    sub-int/2addr v9, v4

    add-int/lit8 v4, v4, 0x1

    const/4 v10, 0x0

    invoke-virtual {v11, v10, v6, v4, v9}, Landroidx/recyclerview/widget/a;->h(Ljava/lang/Object;III)Landroidx/recyclerview/widget/a$a;

    move-result-object v17

    iget v4, v13, Landroidx/recyclerview/widget/a$a;->b:I

    iget v6, v14, Landroidx/recyclerview/widget/a$a;->b:I

    sub-int/2addr v4, v6

    iput v4, v14, Landroidx/recyclerview/widget/a$a;->d:I

    move-object/from16 v4, v17

    goto :goto_112

    :goto_111
    move-object v4, v10

    :goto_112
    if-eqz v5, :cond_121

    invoke-virtual {v2, v3, v14}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    iput-object v10, v13, Landroidx/recyclerview/widget/a$a;->c:Ljava/lang/Object;

    invoke-virtual {v12, v13}, Ls0/d;->c(Ljava/lang/Object;)Z

    goto/16 :goto_7

    :cond_121
    if-eqz v8, :cond_152

    if-eqz v4, :cond_13b

    iget v5, v13, Landroidx/recyclerview/widget/a$a;->b:I

    iget v6, v4, Landroidx/recyclerview/widget/a$a;->b:I

    if-le v5, v6, :cond_130

    iget v6, v4, Landroidx/recyclerview/widget/a$a;->d:I

    sub-int/2addr v5, v6

    iput v5, v13, Landroidx/recyclerview/widget/a$a;->b:I

    :cond_130
    iget v5, v13, Landroidx/recyclerview/widget/a$a;->d:I

    iget v6, v4, Landroidx/recyclerview/widget/a$a;->b:I

    if-le v5, v6, :cond_13b

    iget v6, v4, Landroidx/recyclerview/widget/a$a;->d:I

    sub-int/2addr v5, v6

    iput v5, v13, Landroidx/recyclerview/widget/a$a;->d:I

    :cond_13b
    iget v5, v13, Landroidx/recyclerview/widget/a$a;->b:I

    iget v6, v14, Landroidx/recyclerview/widget/a$a;->b:I

    if-le v5, v6, :cond_146

    iget v6, v14, Landroidx/recyclerview/widget/a$a;->d:I

    sub-int/2addr v5, v6

    iput v5, v13, Landroidx/recyclerview/widget/a$a;->b:I

    :cond_146
    iget v5, v13, Landroidx/recyclerview/widget/a$a;->d:I

    iget v6, v14, Landroidx/recyclerview/widget/a$a;->b:I

    if-le v5, v6, :cond_180

    iget v6, v14, Landroidx/recyclerview/widget/a$a;->d:I

    sub-int/2addr v5, v6

    iput v5, v13, Landroidx/recyclerview/widget/a$a;->d:I

    goto :goto_180

    :cond_152
    if-eqz v4, :cond_16a

    iget v5, v13, Landroidx/recyclerview/widget/a$a;->b:I

    iget v6, v4, Landroidx/recyclerview/widget/a$a;->b:I

    if-lt v5, v6, :cond_15f

    iget v6, v4, Landroidx/recyclerview/widget/a$a;->d:I

    sub-int/2addr v5, v6

    iput v5, v13, Landroidx/recyclerview/widget/a$a;->b:I

    :cond_15f
    iget v5, v13, Landroidx/recyclerview/widget/a$a;->d:I

    iget v6, v4, Landroidx/recyclerview/widget/a$a;->b:I

    if-lt v5, v6, :cond_16a

    iget v6, v4, Landroidx/recyclerview/widget/a$a;->d:I

    sub-int/2addr v5, v6

    iput v5, v13, Landroidx/recyclerview/widget/a$a;->d:I

    :cond_16a
    iget v5, v13, Landroidx/recyclerview/widget/a$a;->b:I

    iget v6, v14, Landroidx/recyclerview/widget/a$a;->b:I

    if-lt v5, v6, :cond_175

    iget v6, v14, Landroidx/recyclerview/widget/a$a;->d:I

    sub-int/2addr v5, v6

    iput v5, v13, Landroidx/recyclerview/widget/a$a;->b:I

    :cond_175
    iget v5, v13, Landroidx/recyclerview/widget/a$a;->d:I

    iget v6, v14, Landroidx/recyclerview/widget/a$a;->b:I

    if-lt v5, v6, :cond_180

    iget v6, v14, Landroidx/recyclerview/widget/a$a;->d:I

    sub-int/2addr v5, v6

    iput v5, v13, Landroidx/recyclerview/widget/a$a;->d:I

    :cond_180
    :goto_180
    invoke-virtual {v2, v3, v14}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    iget v5, v13, Landroidx/recyclerview/widget/a$a;->b:I

    iget v6, v13, Landroidx/recyclerview/widget/a$a;->d:I

    if-eq v5, v6, :cond_18d

    invoke-virtual {v2, v7, v13}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_190

    :cond_18d
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :goto_190
    if-eqz v4, :cond_7

    invoke-virtual {v2, v3, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto/16 :goto_7

    :cond_197
    iget v4, v13, Landroidx/recyclerview/widget/a$a;->d:I

    iget v5, v14, Landroidx/recyclerview/widget/a$a;->b:I

    if-ge v4, v5, :cond_1a0

    const/16 v16, -0x1

    goto :goto_1a2

    :cond_1a0
    const/16 v16, 0x0

    :goto_1a2
    iget v6, v13, Landroidx/recyclerview/widget/a$a;->b:I

    if-ge v6, v5, :cond_1a8

    add-int/lit8 v16, v16, 0x1

    :cond_1a8
    if-gt v5, v6, :cond_1af

    iget v5, v14, Landroidx/recyclerview/widget/a$a;->d:I

    add-int/2addr v6, v5

    iput v6, v13, Landroidx/recyclerview/widget/a$a;->b:I

    :cond_1af
    iget v5, v14, Landroidx/recyclerview/widget/a$a;->b:I

    if-gt v5, v4, :cond_1b8

    iget v6, v14, Landroidx/recyclerview/widget/a$a;->d:I

    add-int/2addr v4, v6

    iput v4, v13, Landroidx/recyclerview/widget/a$a;->d:I

    :cond_1b8
    add-int v5, v5, v16

    iput v5, v14, Landroidx/recyclerview/widget/a$a;->b:I

    invoke-virtual {v2, v3, v14}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v2, v7, v13}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_7

    :cond_1c4
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x0

    :goto_1c9
    if-ge v3, v1, :cond_2da

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/recyclerview/widget/a$a;

    iget v10, v5, Landroidx/recyclerview/widget/a$a;->a:I

    if-eq v10, v4, :cond_2cc

    iget-object v11, v0, Landroidx/recyclerview/widget/a;->a:Ls0/d;

    iget-object v12, v0, Landroidx/recyclerview/widget/a;->d:Landroidx/recyclerview/widget/w;

    if-eq v10, v6, :cond_258

    if-eq v10, v9, :cond_1e7

    if-eq v10, v7, :cond_1e3

    :goto_1df
    const/4 v8, 0x2

    const/4 v14, 0x0

    goto/16 :goto_2d1

    :cond_1e3
    invoke-virtual {v0, v5}, Landroidx/recyclerview/widget/a;->i(Landroidx/recyclerview/widget/a$a;)V

    goto :goto_1df

    :cond_1e7
    iget v10, v5, Landroidx/recyclerview/widget/a$a;->b:I

    iget v13, v5, Landroidx/recyclerview/widget/a$a;->d:I

    add-int/2addr v13, v10

    move v14, v10

    const/4 v7, -0x1

    const/4 v15, 0x0

    :goto_1ef
    if-ge v10, v13, :cond_23b

    iget-object v8, v12, Landroidx/recyclerview/widget/w;->a:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v8, v10, v4}, Landroidx/recyclerview/widget/RecyclerView;->J(IZ)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v6

    if-nez v6, :cond_1fb

    :goto_1f9
    const/4 v6, 0x0

    goto :goto_20a

    :cond_1fb
    iget-object v8, v8, Landroidx/recyclerview/widget/RecyclerView;->f:Landroidx/recyclerview/widget/d;

    iget-object v9, v6, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    iget-object v8, v8, Landroidx/recyclerview/widget/d;->c:Ljava/util/ArrayList;

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_20a

    sget-boolean v6, Landroidx/recyclerview/widget/RecyclerView;->E0:Z

    goto :goto_1f9

    :cond_20a
    :goto_20a
    if-nez v6, :cond_212

    invoke-virtual {v0, v10}, Landroidx/recyclerview/widget/a;->a(I)Z

    move-result v6

    if-eqz v6, :cond_214

    :cond_212
    const/4 v8, 0x4

    goto :goto_226

    :cond_214
    if-ne v7, v4, :cond_223

    iget-object v6, v5, Landroidx/recyclerview/widget/a$a;->c:Ljava/lang/Object;

    const/4 v8, 0x4

    invoke-virtual {v0, v6, v8, v14, v15}, Landroidx/recyclerview/widget/a;->h(Ljava/lang/Object;III)Landroidx/recyclerview/widget/a$a;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroidx/recyclerview/widget/a;->i(Landroidx/recyclerview/widget/a$a;)V

    move v14, v10

    const/4 v15, 0x0

    goto :goto_224

    :cond_223
    const/4 v8, 0x4

    :goto_224
    const/4 v7, 0x0

    goto :goto_234

    :goto_226
    if-nez v7, :cond_233

    iget-object v6, v5, Landroidx/recyclerview/widget/a$a;->c:Ljava/lang/Object;

    invoke-virtual {v0, v6, v8, v14, v15}, Landroidx/recyclerview/widget/a;->h(Ljava/lang/Object;III)Landroidx/recyclerview/widget/a$a;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroidx/recyclerview/widget/a;->d(Landroidx/recyclerview/widget/a$a;)V

    move v14, v10

    const/4 v15, 0x0

    :cond_233
    const/4 v7, 0x1

    :goto_234
    add-int/2addr v15, v4

    add-int/lit8 v10, v10, 0x1

    const/4 v6, 0x2

    const/4 v8, -0x1

    const/4 v9, 0x4

    goto :goto_1ef

    :cond_23b
    iget v6, v5, Landroidx/recyclerview/widget/a$a;->d:I

    if-eq v15, v6, :cond_24d

    iget-object v6, v5, Landroidx/recyclerview/widget/a$a;->c:Ljava/lang/Object;

    const/4 v10, 0x0

    iput-object v10, v5, Landroidx/recyclerview/widget/a$a;->c:Ljava/lang/Object;

    invoke-virtual {v11, v5}, Ls0/d;->c(Ljava/lang/Object;)Z

    const/4 v8, 0x4

    invoke-virtual {v0, v6, v8, v14, v15}, Landroidx/recyclerview/widget/a;->h(Ljava/lang/Object;III)Landroidx/recyclerview/widget/a$a;

    move-result-object v5

    goto :goto_24e

    :cond_24d
    const/4 v8, 0x4

    :goto_24e
    if-nez v7, :cond_254

    invoke-virtual {v0, v5}, Landroidx/recyclerview/widget/a;->d(Landroidx/recyclerview/widget/a$a;)V

    goto :goto_1df

    :cond_254
    invoke-virtual {v0, v5}, Landroidx/recyclerview/widget/a;->i(Landroidx/recyclerview/widget/a$a;)V

    goto :goto_1df

    :cond_258
    const/4 v8, 0x4

    iget v6, v5, Landroidx/recyclerview/widget/a$a;->b:I

    iget v7, v5, Landroidx/recyclerview/widget/a$a;->d:I

    add-int/2addr v7, v6

    move v9, v6

    const/4 v10, 0x0

    const/4 v13, -0x1

    :goto_261
    if-ge v9, v7, :cond_2b0

    iget-object v14, v12, Landroidx/recyclerview/widget/w;->a:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v14, v9, v4}, Landroidx/recyclerview/widget/RecyclerView;->J(IZ)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v15

    if-nez v15, :cond_26d

    :goto_26b
    const/4 v15, 0x0

    goto :goto_27c

    :cond_26d
    iget-object v14, v14, Landroidx/recyclerview/widget/RecyclerView;->f:Landroidx/recyclerview/widget/d;

    iget-object v8, v15, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    iget-object v14, v14, Landroidx/recyclerview/widget/d;->c:Ljava/util/ArrayList;

    invoke-virtual {v14, v8}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_27c

    sget-boolean v8, Landroidx/recyclerview/widget/RecyclerView;->E0:Z

    goto :goto_26b

    :cond_27c
    :goto_27c
    if-nez v15, :cond_284

    invoke-virtual {v0, v9}, Landroidx/recyclerview/widget/a;->a(I)Z

    move-result v8

    if-eqz v8, :cond_287

    :cond_284
    const/4 v8, 0x2

    const/4 v14, 0x0

    goto :goto_297

    :cond_287
    const/4 v8, 0x2

    const/4 v14, 0x0

    if-ne v13, v4, :cond_294

    invoke-virtual {v0, v14, v8, v6, v10}, Landroidx/recyclerview/widget/a;->h(Ljava/lang/Object;III)Landroidx/recyclerview/widget/a$a;

    move-result-object v13

    invoke-virtual {v0, v13}, Landroidx/recyclerview/widget/a;->i(Landroidx/recyclerview/widget/a$a;)V

    const/4 v13, 0x1

    goto :goto_295

    :cond_294
    const/4 v13, 0x0

    :goto_295
    const/4 v8, 0x0

    goto :goto_2a4

    :goto_297
    if-nez v13, :cond_2a2

    invoke-virtual {v0, v14, v8, v6, v10}, Landroidx/recyclerview/widget/a;->h(Ljava/lang/Object;III)Landroidx/recyclerview/widget/a$a;

    move-result-object v13

    invoke-virtual {v0, v13}, Landroidx/recyclerview/widget/a;->d(Landroidx/recyclerview/widget/a$a;)V

    const/4 v13, 0x1

    goto :goto_2a3

    :cond_2a2
    const/4 v13, 0x0

    :goto_2a3
    const/4 v8, 0x1

    :goto_2a4
    if-eqz v13, :cond_2aa

    sub-int/2addr v9, v10

    sub-int/2addr v7, v10

    const/4 v10, 0x1

    goto :goto_2ac

    :cond_2aa
    add-int/lit8 v10, v10, 0x1

    :goto_2ac
    add-int/2addr v9, v4

    move v13, v8

    const/4 v8, 0x4

    goto :goto_261

    :cond_2b0
    iget v7, v5, Landroidx/recyclerview/widget/a$a;->d:I

    if-eq v10, v7, :cond_2c0

    const/4 v14, 0x0

    iput-object v14, v5, Landroidx/recyclerview/widget/a$a;->c:Ljava/lang/Object;

    invoke-virtual {v11, v5}, Ls0/d;->c(Ljava/lang/Object;)Z

    const/4 v8, 0x2

    invoke-virtual {v0, v14, v8, v6, v10}, Landroidx/recyclerview/widget/a;->h(Ljava/lang/Object;III)Landroidx/recyclerview/widget/a$a;

    move-result-object v5

    goto :goto_2c2

    :cond_2c0
    const/4 v8, 0x2

    const/4 v14, 0x0

    :goto_2c2
    if-nez v13, :cond_2c8

    invoke-virtual {v0, v5}, Landroidx/recyclerview/widget/a;->d(Landroidx/recyclerview/widget/a$a;)V

    goto :goto_2d1

    :cond_2c8
    invoke-virtual {v0, v5}, Landroidx/recyclerview/widget/a;->i(Landroidx/recyclerview/widget/a$a;)V

    goto :goto_2d1

    :cond_2cc
    const/4 v8, 0x2

    const/4 v14, 0x0

    invoke-virtual {v0, v5}, Landroidx/recyclerview/widget/a;->i(Landroidx/recyclerview/widget/a$a;)V

    :goto_2d1
    add-int/lit8 v3, v3, 0x1

    const/4 v6, 0x2

    const/16 v7, 0x8

    const/4 v8, -0x1

    const/4 v9, 0x4

    goto/16 :goto_1c9

    :cond_2da
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public final k(Ljava/util/ArrayList;)V
    .registers 6

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_5
    if-ge v1, v0, :cond_18

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/recyclerview/widget/a$a;

    const/4 v3, 0x0

    iput-object v3, v2, Landroidx/recyclerview/widget/a$a;->c:Ljava/lang/Object;

    iget-object v3, p0, Landroidx/recyclerview/widget/a;->a:Ls0/d;

    invoke-virtual {v3, v2}, Ls0/d;->c(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_18
    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public final l(II)I
    .registers 12

    iget-object v0, p0, Landroidx/recyclerview/widget/a;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    :goto_8
    const/16 v3, 0x8

    if-ltz v1, :cond_80

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/recyclerview/widget/a$a;

    iget v5, v4, Landroidx/recyclerview/widget/a$a;->a:I

    const/4 v6, 0x2

    if-ne v5, v3, :cond_60

    iget v3, v4, Landroidx/recyclerview/widget/a$a;->b:I

    iget v5, v4, Landroidx/recyclerview/widget/a$a;->d:I

    if-ge v3, v5, :cond_20

    move v7, v3

    move v8, v5

    goto :goto_22

    :cond_20
    move v8, v3

    move v7, v5

    :goto_22
    if-lt p1, v7, :cond_48

    if-gt p1, v8, :cond_48

    if-ne v7, v3, :cond_38

    if-ne p2, v2, :cond_2f

    add-int/lit8 v5, v5, 0x1

    iput v5, v4, Landroidx/recyclerview/widget/a$a;->d:I

    goto :goto_35

    :cond_2f
    if-ne p2, v6, :cond_35

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Landroidx/recyclerview/widget/a$a;->d:I

    :cond_35
    :goto_35
    add-int/lit8 p1, p1, 0x1

    goto :goto_7d

    :cond_38
    if-ne p2, v2, :cond_3f

    add-int/lit8 v3, v3, 0x1

    iput v3, v4, Landroidx/recyclerview/widget/a$a;->b:I

    goto :goto_45

    :cond_3f
    if-ne p2, v6, :cond_45

    add-int/lit8 v3, v3, -0x1

    iput v3, v4, Landroidx/recyclerview/widget/a$a;->b:I

    :cond_45
    :goto_45
    add-int/lit8 p1, p1, -0x1

    goto :goto_7d

    :cond_48
    if-ge p1, v3, :cond_7d

    if-ne p2, v2, :cond_55

    add-int/lit8 v3, v3, 0x1

    iput v3, v4, Landroidx/recyclerview/widget/a$a;->b:I

    add-int/lit8 v5, v5, 0x1

    iput v5, v4, Landroidx/recyclerview/widget/a$a;->d:I

    goto :goto_7d

    :cond_55
    if-ne p2, v6, :cond_7d

    add-int/lit8 v3, v3, -0x1

    iput v3, v4, Landroidx/recyclerview/widget/a$a;->b:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v4, Landroidx/recyclerview/widget/a$a;->d:I

    goto :goto_7d

    :cond_60
    iget v3, v4, Landroidx/recyclerview/widget/a$a;->b:I

    if-gt v3, p1, :cond_70

    if-ne v5, v2, :cond_6a

    iget v3, v4, Landroidx/recyclerview/widget/a$a;->d:I

    sub-int/2addr p1, v3

    goto :goto_7d

    :cond_6a
    if-ne v5, v6, :cond_7d

    iget v3, v4, Landroidx/recyclerview/widget/a$a;->d:I

    add-int/2addr p1, v3

    goto :goto_7d

    :cond_70
    if-ne p2, v2, :cond_77

    add-int/lit8 v3, v3, 0x1

    iput v3, v4, Landroidx/recyclerview/widget/a$a;->b:I

    goto :goto_7d

    :cond_77
    if-ne p2, v6, :cond_7d

    add-int/lit8 v3, v3, -0x1

    iput v3, v4, Landroidx/recyclerview/widget/a$a;->b:I

    :cond_7d
    :goto_7d
    add-int/lit8 v1, v1, -0x1

    goto :goto_8

    :cond_80
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p2

    sub-int/2addr p2, v2

    :goto_85
    if-ltz p2, :cond_b4

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/a$a;

    iget v2, v1, Landroidx/recyclerview/widget/a$a;->a:I

    iget-object v4, p0, Landroidx/recyclerview/widget/a;->a:Ls0/d;

    const/4 v5, 0x0

    if-ne v2, v3, :cond_a5

    iget v2, v1, Landroidx/recyclerview/widget/a$a;->d:I

    iget v6, v1, Landroidx/recyclerview/widget/a$a;->b:I

    if-eq v2, v6, :cond_9c

    if-gez v2, :cond_b1

    :cond_9c
    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    iput-object v5, v1, Landroidx/recyclerview/widget/a$a;->c:Ljava/lang/Object;

    invoke-virtual {v4, v1}, Ls0/d;->c(Ljava/lang/Object;)Z

    goto :goto_b1

    :cond_a5
    iget v2, v1, Landroidx/recyclerview/widget/a$a;->d:I

    if-gtz v2, :cond_b1

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    iput-object v5, v1, Landroidx/recyclerview/widget/a$a;->c:Ljava/lang/Object;

    invoke-virtual {v4, v1}, Ls0/d;->c(Ljava/lang/Object;)Z

    :cond_b1
    :goto_b1
    add-int/lit8 p2, p2, -0x1

    goto :goto_85

    :cond_b4
    return p1
.end method

###### Class androidx.recyclerview.widget.a.C0037a (androidx.recyclerview.widget.a$a)
.class public final Landroidx/recyclerview/widget/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:I

.field public b:I

.field public c:Ljava/lang/Object;

.field public d:I


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    goto :goto_4f

    :cond_4
    instance-of v1, p1, Landroidx/recyclerview/widget/a$a;

    if-nez v1, :cond_9

    goto :goto_4d

    :cond_9
    check-cast p1, Landroidx/recyclerview/widget/a$a;

    iget v1, p0, Landroidx/recyclerview/widget/a$a;->a:I

    iget v2, p1, Landroidx/recyclerview/widget/a$a;->a:I

    if-eq v1, v2, :cond_12

    goto :goto_4d

    :cond_12
    const/16 v2, 0x8

    if-ne v1, v2, :cond_2e

    iget v1, p0, Landroidx/recyclerview/widget/a$a;->d:I

    iget v2, p0, Landroidx/recyclerview/widget/a$a;->b:I

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    if-ne v1, v0, :cond_2e

    iget v1, p0, Landroidx/recyclerview/widget/a$a;->d:I

    iget v2, p1, Landroidx/recyclerview/widget/a$a;->b:I

    if-ne v1, v2, :cond_2e

    iget v1, p0, Landroidx/recyclerview/widget/a$a;->b:I

    iget v2, p1, Landroidx/recyclerview/widget/a$a;->d:I

    if-ne v1, v2, :cond_2e

    goto :goto_4f

    :cond_2e
    iget v1, p0, Landroidx/recyclerview/widget/a$a;->d:I

    iget v2, p1, Landroidx/recyclerview/widget/a$a;->d:I

    if-eq v1, v2, :cond_35

    goto :goto_4d

    :cond_35
    iget v1, p0, Landroidx/recyclerview/widget/a$a;->b:I

    iget v2, p1, Landroidx/recyclerview/widget/a$a;->b:I

    if-eq v1, v2, :cond_3c

    goto :goto_4d

    :cond_3c
    iget-object v1, p0, Landroidx/recyclerview/widget/a$a;->c:Ljava/lang/Object;

    if-eqz v1, :cond_49

    iget-object p1, p1, Landroidx/recyclerview/widget/a$a;->c:Ljava/lang/Object;

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4f

    goto :goto_4d

    :cond_49
    iget-object p1, p1, Landroidx/recyclerview/widget/a$a;->c:Ljava/lang/Object;

    if-eqz p1, :cond_4f

    :goto_4d
    const/4 p1, 0x0

    return p1

    :cond_4f
    :goto_4f
    return v0
.end method

.method public final hashCode()I
    .registers 3

    iget v0, p0, Landroidx/recyclerview/widget/a$a;->a:I

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Landroidx/recyclerview/widget/a$a;->b:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Landroidx/recyclerview/widget/a$a;->d:I

    add-int/2addr v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroidx/recyclerview/widget/a$a;->a:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_30

    const/4 v2, 0x2

    if-eq v1, v2, :cond_2d

    const/4 v2, 0x4

    if-eq v1, v2, :cond_2a

    const/16 v2, 0x8

    if-eq v1, v2, :cond_27

    const-string v1, "??"

    goto :goto_32

    :cond_27
    const-string v1, "mv"

    goto :goto_32

    :cond_2a
    const-string v1, "up"

    goto :goto_32

    :cond_2d
    const-string v1, "rm"

    goto :goto_32

    :cond_30
    const-string v1, "add"

    :goto_32
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",s:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroidx/recyclerview/widget/a$a;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "c:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroidx/recyclerview/widget/a$a;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",p:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroidx/recyclerview/widget/a$a;->c:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
