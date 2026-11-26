###### Class oh.p1 (oh.p1)
.class public final Loh/p1;
.super Llh/b;

# interfaces
.implements Loh/j1;


# instance fields
.field public V:Loh/p1$c;

.field public final W:[[Ljava/lang/Integer;

.field public X:[Ljava/lang/Integer;

.field public final Y:Ljh/j;

.field public final Z:Ljh/j;

.field public final a0:I

.field public b0:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljh/j;",
            ">;"
        }
    .end annotation
.end field

.field public final c0:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method public constructor <init>()V
    .registers 9

    invoke-direct {p0}, Llh/b;-><init>()V

    sget-boolean v0, Lvh/m1;->a:Z

    const/16 v0, 0xc8

    invoke-static {v0}, Lvh/m1;->m(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0}, Lvh/m1;->m(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Integer;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const/4 v1, 0x1

    aput-object v0, v3, v1

    const/16 v0, 0x32

    invoke-static {v0}, Lvh/m1;->m(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/16 v5, 0xfa

    invoke-static {v5}, Lvh/m1;->m(I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-array v6, v2, [Ljava/lang/Integer;

    aput-object v0, v6, v4

    aput-object v5, v6, v1

    invoke-static {v4}, Lvh/m1;->m(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v4}, Lvh/m1;->m(I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-array v7, v2, [Ljava/lang/Integer;

    aput-object v0, v7, v4

    aput-object v5, v7, v1

    const/4 v0, 0x3

    new-array v0, v0, [[Ljava/lang/Integer;

    aput-object v3, v0, v4

    aput-object v6, v0, v1

    aput-object v7, v0, v2

    iput-object v0, p0, Loh/p1;->W:[[Ljava/lang/Integer;

    aget-object v0, v0, v1

    iput-object v0, p0, Loh/p1;->X:[Ljava/lang/Integer;

    new-instance v0, Ljh/j;

    sget-object v1, Lng/j;->d:Lng/j;

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v5, 0x7f1302eb

    invoke-virtual {v3, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljh/j;->k(Ljava/lang/String;)V

    iput-object v0, p0, Loh/p1;->Y:Ljh/j;

    new-instance v0, Ljh/j;

    invoke-direct {v0, v2, v1}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    const v1, 0x7f130197

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljh/j;->k(Ljava/lang/String;)V

    iput-object v0, p0, Loh/p1;->Z:Ljh/j;

    const/4 v0, 0x7

    iput v0, p0, Loh/p1;->a0:I

    sget-object v0, Ldc/u;->a:Ldc/u;

    iput-object v0, p0, Loh/p1;->b0:Ljava/util/List;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0, v4}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Loh/p1;->c0:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method public static final T(Loh/p1;Z)V
    .registers 8

    iget-object v0, p0, Loh/p1;->V:Loh/p1$c;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    move-object v0, v1

    :cond_6
    iget-object v0, v0, Loh/p1$c;->n:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    const/16 v2, 0x8

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne p1, v4, :cond_10

    const/4 v5, 0x0

    goto :goto_12

    :cond_10
    const/16 v5, 0x8

    :goto_12
    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Loh/p1;->V:Loh/p1$c;

    if-nez p0, :cond_1a

    goto :goto_1b

    :cond_1a
    move-object v1, p0

    :goto_1b
    iget-object p0, v1, Loh/p1$c;->o:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    if-ne p1, v4, :cond_20

    const/4 v2, 0x0

    :cond_20
    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public static U(Loh/p1;I)V
    .registers 16

    and-int/lit8 v0, p1, 0x1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_8

    const/4 v6, 0x0

    goto :goto_9

    :cond_8
    const/4 v6, 0x1

    :goto_9
    and-int/lit8 v0, p1, 0x2

    if-eqz v0, :cond_f

    const/4 v7, 0x0

    goto :goto_10

    :cond_f
    const/4 v7, 0x1

    :goto_10
    and-int/lit8 v0, p1, 0x4

    if-eqz v0, :cond_16

    const/4 v8, 0x0

    goto :goto_17

    :cond_16
    const/4 v8, 0x1

    :goto_17
    const/16 v0, 0x8

    and-int/2addr p1, v0

    if-eqz p1, :cond_1e

    const/4 p1, 0x0

    goto :goto_1f

    :cond_1e
    const/4 p1, 0x1

    :goto_1f
    const/4 v3, -0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v4, p0, Loh/p1;->W:[[Ljava/lang/Integer;

    iget-object v5, p0, Loh/p1;->V:Loh/p1$c;

    const/4 v9, 0x0

    if-nez v5, :cond_2d

    move-object v10, v9

    goto :goto_2e

    :cond_2d
    move-object v10, v5

    :goto_2e
    iget-object v10, v10, Loh/p1$c;->a:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v5, :cond_34

    move-object v11, v9

    goto :goto_35

    :cond_34
    move-object v11, v5

    :goto_35
    iget-object v11, v11, Loh/p1$c;->c:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v5, :cond_3a

    move-object v5, v9

    :cond_3a
    iget-object v5, v5, Loh/p1$c;->e:Landroid/view/View;

    const/4 v12, 0x3

    new-array v12, v12, [Landroid/view/View;

    aput-object v10, v12, v2

    aput-object v11, v12, v1

    const/4 v10, 0x2

    aput-object v5, v12, v10

    invoke-static {v12}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_50
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_63

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/view/View;

    const v12, 0x3f333333    # 0.7f

    invoke-virtual {v11, v12}, Landroid/view/View;->setAlpha(F)V

    goto :goto_50

    :cond_63
    if-eqz v6, :cond_74

    iget-object v5, p0, Loh/p1;->V:Loh/p1$c;

    if-nez v5, :cond_6a

    move-object v5, v9

    :cond_6a
    iget-object v5, v5, Loh/p1$c;->a:Landroidx/recyclerview/widget/RecyclerView;

    aget-object v10, v4, v2

    new-instance v11, Lcc/j;

    invoke-direct {v11, v5, v10}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_95

    :cond_74
    if-eqz v7, :cond_85

    iget-object v5, p0, Loh/p1;->V:Loh/p1$c;

    if-nez v5, :cond_7b

    move-object v5, v9

    :cond_7b
    iget-object v5, v5, Loh/p1$c;->c:Landroidx/recyclerview/widget/RecyclerView;

    aget-object v10, v4, v1

    new-instance v11, Lcc/j;

    invoke-direct {v11, v5, v10}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_95

    :cond_85
    if-eqz v8, :cond_17f

    iget-object v5, p0, Loh/p1;->V:Loh/p1$c;

    if-nez v5, :cond_8c

    move-object v5, v9

    :cond_8c
    iget-object v5, v5, Loh/p1$c;->i:Landroidx/recyclerview/widget/RecyclerView;

    aget-object v10, v4, v10

    new-instance v11, Lcc/j;

    invoke-direct {v11, v5, v10}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_95
    iget-object v5, v11, Lcc/j;->a:Ljava/lang/Object;

    check-cast v5, Landroidx/recyclerview/widget/RecyclerView;

    iget-object v10, v11, Lcc/j;->b:Ljava/lang/Object;

    check-cast v10, [Ljava/lang/Integer;

    iget-object v11, p0, Loh/p1;->V:Loh/p1$c;

    if-nez v11, :cond_a2

    move-object v11, v9

    :cond_a2
    iget-object v11, v11, Loh/p1$c;->n:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    invoke-virtual {v11, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object v11, p0, Loh/p1;->V:Loh/p1$c;

    if-nez v11, :cond_ac

    move-object v11, v9

    :cond_ac
    iget-object v11, v11, Loh/p1$c;->o:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    invoke-virtual {v11, v0}, Landroid/view/View;->setVisibility(I)V

    const-wide/16 v11, 0x0

    if-eqz p1, :cond_11b

    iget-object p1, p0, Loh/p1;->V:Loh/p1$c;

    if-nez p1, :cond_ba

    move-object p1, v9

    :cond_ba
    iget-object p1, p1, Loh/p1$c;->a:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    aget-object v0, v10, v2

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget-object p1, p0, Loh/p1;->V:Loh/p1$c;

    if-nez p1, :cond_cd

    move-object p1, v9

    :cond_cd
    iget-object p1, p1, Loh/p1$c;->a:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->requestLayout()V

    iget-object p1, p0, Loh/p1;->V:Loh/p1$c;

    if-nez p1, :cond_d7

    move-object p1, v9

    :cond_d7
    iget-object p1, p1, Loh/p1$c;->c:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    aget-object v0, v10, v1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget-object p1, p0, Loh/p1;->V:Loh/p1$c;

    if-nez p1, :cond_ea

    goto :goto_eb

    :cond_ea
    move-object v9, p1

    :goto_eb
    iget-object p1, v9, Loh/p1$c;->c:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->requestLayout()V

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v3, Loh/c2;

    move-object v4, v5

    move-object v5, p0

    invoke-direct/range {v3 .. v8}, Loh/c2;-><init>(Landroidx/recyclerview/widget/RecyclerView;Loh/p1;ZZZ)V

    cmp-long p0, v0, v11

    if-gtz p0, :cond_10d

    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_118

    :cond_10d
    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_118
    iput-object v10, v5, Loh/p1;->X:[Ljava/lang/Integer;

    return-void

    :cond_11b
    move-object v13, v5

    move-object v5, p0

    move-object p0, v4

    move-object v4, v13

    invoke-static {v10, p0}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_126

    goto :goto_17f

    :cond_126
    iget-object p0, v5, Loh/p1;->V:Loh/p1$c;

    if-nez p0, :cond_12b

    move-object p0, v9

    :cond_12b
    iget-object p0, p0, Loh/p1$c;->a:Landroidx/recyclerview/widget/RecyclerView;

    iget-object p1, v5, Loh/p1;->X:[Ljava/lang/Integer;

    aget-object p1, p1, v2

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    aget-object v0, v10, v2

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {p0, p1, v0, v2, v2}, Lvh/e;->d(Landroidx/recyclerview/widget/RecyclerView;IIII)V

    iget-object p0, v5, Loh/p1;->V:Loh/p1$c;

    if-nez p0, :cond_143

    goto :goto_144

    :cond_143
    move-object v9, p0

    :goto_144
    iget-object p0, v9, Loh/p1$c;->c:Landroidx/recyclerview/widget/RecyclerView;

    iget-object p1, v5, Loh/p1;->X:[Ljava/lang/Integer;

    aget-object p1, p1, v1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    aget-object v0, v10, v1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {p0, p1, v0, v2, v2}, Lvh/e;->d(Landroidx/recyclerview/widget/RecyclerView;IIII)V

    iput-object v10, v5, Loh/p1;->X:[Ljava/lang/Integer;

    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    new-instance v3, Loh/d2;

    invoke-direct/range {v3 .. v8}, Loh/d2;-><init>(Landroidx/recyclerview/widget/RecyclerView;Loh/p1;ZZZ)V

    cmp-long v0, p0, v11

    if-gtz v0, :cond_174

    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_174
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_17f
    :goto_17f
    return-void
.end method


# virtual methods
.method public final H(Landroid/view/View;)V
    .registers 3

    new-instance v0, Loh/p1$c;

    invoke-direct {v0, p0, p1}, Loh/p1$c;-><init>(Loh/p1;Landroid/view/View;)V

    iput-object v0, p0, Loh/p1;->V:Loh/p1$c;

    invoke-virtual {p0}, Loh/p1;->V()V

    iget-object p1, p0, Landroidx/fragment/app/c;->w:Landroidx/fragment/app/c;

    check-cast p1, Lstudio/scillarium/ottnavigator/c;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/c;->i0:Lmh/p;

    if-eqz p1, :cond_13

    goto :goto_14

    :cond_13
    const/4 p1, 0x0

    :goto_14
    invoke-virtual {p1}, Lmh/p;->k()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Loh/p1;->a(Ljava/util/List;)V

    const/4 p1, 0x5

    invoke-static {p0, p1}, Loh/p1;->U(Loh/p1;I)V

    return-void
.end method

.method public final P()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Landroidx/fragment/app/c;->f:Landroid/os/Bundle;

    const/4 v1, 0x0

    if-eqz v0, :cond_b

    const-string v2, "is_series"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    :cond_b
    if-eqz v1, :cond_10

    const-string v0, "series"

    return-object v0

    :cond_10
    const-string v0, "movies"

    return-object v0
.end method

.method public final Q()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final R()I
    .registers 2

    const v0, 0x7f0d0182

    return v0
.end method

.method public final V()V
    .registers 3

    iget-object v0, p0, Loh/p1;->V:Loh/p1$c;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    move-object v0, v1

    :cond_6
    iget-object v0, v0, Loh/p1$c;->d:Lmh/p;

    iget-object v0, v0, Lmh/p;->h:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_21

    iget-object v0, p0, Loh/p1;->V:Loh/p1$c;

    if-nez v0, :cond_15

    goto :goto_16

    :cond_15
    move-object v1, v0

    :goto_16
    iget-object v0, v1, Loh/p1$c;->d:Lmh/p;

    iget-object v1, p0, Loh/p1;->Y:Ljh/j;

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lmh/p;->i(Ljava/util/List;)V

    :cond_21
    new-instance v0, Leg/a;

    const/4 v1, 0x7

    invoke-direct {v0, p0, v1}, Leg/a;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    return-void
.end method

.method public final W(Ljh/j;Z)V
    .registers 7

    iget-object v0, p0, Loh/p1;->V:Loh/p1$c;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    move-object v0, v1

    :cond_6
    iget-object v0, v0, Loh/p1$c;->j:Lmh/p;

    iget-object v0, v0, Lmh/p;->h:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v2, p0, Loh/p1;->Y:Ljh/j;

    if-nez v0, :cond_39

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Loh/p1;->b0:Ljava/util/List;

    iget-object v3, p0, Loh/p1;->V:Loh/p1$c;

    if-nez v3, :cond_1d

    move-object v3, v1

    :cond_1d
    iget-object v3, v3, Loh/p1$c;->j:Lmh/p;

    invoke-virtual {v3, v0}, Lmh/p;->i(Ljava/util/List;)V

    iget-object v0, p0, Loh/p1;->V:Loh/p1$c;

    if-nez v0, :cond_27

    move-object v0, v1

    :cond_27
    iget-object v0, v0, Loh/p1$c;->n:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Loh/p1;->V:Loh/p1$c;

    if-nez v0, :cond_33

    goto :goto_34

    :cond_33
    move-object v1, v0

    :goto_34
    iget-object v0, v1, Loh/p1$c;->o:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_39
    if-nez p1, :cond_3c

    goto :goto_6a

    :cond_3c
    iget-object v0, p0, Loh/p1;->Z:Ljh/j;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6a

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4b

    goto :goto_6a

    :cond_4b
    iget-object v0, p0, Loh/p1;->c0:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    sget-object v1, Lag/g0;->c:Lcc/n;

    if-eqz p2, :cond_60

    const/16 p2, 0xc8

    :goto_57
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    goto :goto_62

    :cond_60
    const/4 p2, 0x1

    goto :goto_57

    :goto_62
    new-instance p2, Loh/o1;

    invoke-direct {p2, v0, p0, p1}, Loh/o1;-><init>(ILoh/p1;Ljh/j;)V

    invoke-static {v1, v2, p2}, Lag/g0;->c(JLpc/a;)V

    :cond_6a
    :goto_6a
    return-void
.end method

.method public final a(Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lstudio/scillarium/ottnavigator/c$b;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Loh/p1;->V:Loh/p1$c;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    move-object v0, v1

    :cond_6
    iget-object v0, v0, Loh/p1$c;->b:Lmh/p;

    invoke-virtual {v0, p1}, Lmh/p;->d(Ljava/util/List;)V

    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_11
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_33

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lstudio/scillarium/ottnavigator/c$b;

    iget-object v3, p0, Landroidx/fragment/app/c;->f:Landroid/os/Bundle;

    const/4 v4, 0x0

    if-eqz v3, :cond_29

    const-string v5, "is_series"

    invoke-virtual {v3, v5, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    :cond_29
    if-eqz v4, :cond_2e

    sget-object v3, Lstudio/scillarium/ottnavigator/c$b;->i:Lstudio/scillarium/ottnavigator/c$b;

    goto :goto_30

    :cond_2e
    sget-object v3, Lstudio/scillarium/ottnavigator/c$b;->h:Lstudio/scillarium/ottnavigator/c$b;

    :goto_30
    if-ne v2, v3, :cond_11

    goto :goto_34

    :cond_33
    move-object v0, v1

    :goto_34
    check-cast v0, Lstudio/scillarium/ottnavigator/c$b;

    if-eqz v0, :cond_45

    iget-object p1, p0, Loh/p1;->V:Loh/p1$c;

    if-nez p1, :cond_3d

    move-object p1, v1

    :cond_3d
    iget-object p1, p1, Loh/p1$c;->b:Lmh/p;

    invoke-virtual {p1, v0, v1}, Lmh/p;->f(Ljava/lang/Object;Loh/d4$h;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lstudio/scillarium/ottnavigator/c$b;

    :cond_45
    return-void
.end method

###### Class oh.p1.a (oh.p1$a)
.class public final Loh/p1$a;
.super Landroidx/recyclerview/widget/RecyclerView$d0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final b:Lstudio/scillarium/icon/IconView;

.field public final c:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$d0;-><init>(Landroid/view/View;)V

    const v0, 0x7f0a0666

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/icon/IconView;

    iput-object v0, p0, Loh/p1$a;->b:Lstudio/scillarium/icon/IconView;

    const v0, 0x7f0a0667

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Loh/p1$a;->c:Landroid/widget/TextView;

    return-void
.end method

###### Class oh.p1.b (oh.p1$b)
.class public final Loh/p1$b;
.super Landroidx/recyclerview/widget/RecyclerView$d0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final b:Lnet/steamcrafted/materialiconlib/MaterialIconView;

.field public final c:Landroid/widget/ImageView;

.field public final d:Landroid/widget/TextView;

.field public final e:Landroid/view/View;

.field public final f:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$d0;-><init>(Landroid/view/View;)V

    const v0, 0x7f0a134d

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lnet/steamcrafted/materialiconlib/MaterialIconView;

    iput-object v0, p0, Loh/p1$b;->b:Lnet/steamcrafted/materialiconlib/MaterialIconView;

    const v0, 0x7f0a134b

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Loh/p1$b;->c:Landroid/widget/ImageView;

    const v0, 0x7f0a1356

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Loh/p1$b;->d:Landroid/widget/TextView;

    const v0, 0x7f0a1354

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Loh/p1$b;->e:Landroid/view/View;

    const v0, 0x7f0a0af9

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Loh/p1$b;->f:Landroid/widget/TextView;

    return-void
.end method

###### Class oh.p1.c (oh.p1$c)
.class public final Loh/p1$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Loh/p1;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Loh/p1$c$c;
    }
.end annotation


# instance fields
.field public final a:Landroidx/recyclerview/widget/RecyclerView;

.field public final b:Lmh/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmh/p<",
            "Lstudio/scillarium/ottnavigator/c$b;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Landroidx/recyclerview/widget/RecyclerView;

.field public final d:Lmh/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmh/p<",
            "Ljh/j;",
            ">;"
        }
    .end annotation
.end field

.field public final e:Landroid/view/View;

.field public final f:Landroid/widget/ImageView;

.field public final g:Landroid/view/View;

.field public final h:Landroid/view/View;

.field public final i:Landroidx/recyclerview/widget/RecyclerView;

.field public final j:Lmh/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmh/p<",
            "Ljh/j;",
            ">;"
        }
    .end annotation
.end field

.field public final k:Landroid/widget/TextView;

.field public final l:Landroid/widget/TextView;

.field public final m:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

.field public final n:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

.field public final o:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

.field public p:Ljava/lang/String;

.field public final synthetic q:Loh/p1;


# direct methods
.method public constructor <init>(Loh/p1;Landroid/view/View;)V
    .registers 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v1, v0, Loh/p1$c;->q:Loh/p1;

    const v3, 0x7f0a1352

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v5, v0, Loh/p1$c;->a:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v6, Lstudio/scillarium/ottnavigator/c$a;

    iget-object v3, v1, Landroidx/fragment/app/c;->w:Landroidx/fragment/app/c;

    check-cast v3, Lstudio/scillarium/ottnavigator/c;

    const v4, 0x7f0d0136

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v6, v3, v4}, Lstudio/scillarium/ottnavigator/c$a;-><init>(Lstudio/scillarium/ottnavigator/c;Ljava/lang/Integer;)V

    new-instance v8, Loh/p1$c$e;

    invoke-direct {v8, v1}, Loh/p1$c$e;-><init>(Loh/p1;)V

    new-instance v4, Lmh/p;

    const/4 v13, 0x0

    const/16 v14, 0x774

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v4 .. v14}, Lmh/p;-><init>(Landroidx/recyclerview/widget/RecyclerView;Lmh/b;Lmh/s;Landroid/view/View$OnKeyListener;Lpc/l;Lpc/p;Lpc/l;III)V

    iput-object v4, v0, Loh/p1$c;->b:Lmh/p;

    const v3, 0x7f0a134f

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v5, v0, Loh/p1$c;->c:Landroidx/recyclerview/widget/RecyclerView;

    const v3, 0x7f0a1351

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iput-object v3, v0, Loh/p1$c;->e:Landroid/view/View;

    const v3, 0x7f0a133c

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    iput-object v3, v0, Loh/p1$c;->f:Landroid/widget/ImageView;

    const v3, 0x7f0a0234

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iput-object v3, v0, Loh/p1$c;->g:Landroid/view/View;

    const v3, 0x7f0a133d

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    sget-boolean v4, Lvh/m1;->a:Z

    invoke-virtual {v1}, Landroidx/fragment/app/c;->L()Landroid/content/Context;

    move-result-object v4

    const v6, 0x7f040088

    invoke-static {v6, v4}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v4

    new-instance v6, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v6, v4}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v3, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const v4, 0x3e99999a    # 0.3f

    invoke-virtual {v3, v4}, Landroid/view/View;->setAlpha(F)V

    iput-object v3, v0, Loh/p1$c;->h:Landroid/view/View;

    const v3, 0x7f0a1341

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v3, v0, Loh/p1$c;->i:Landroidx/recyclerview/widget/RecyclerView;

    const v4, 0x7f0a0ae1

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v0, Loh/p1$c;->k:Landroid/widget/TextView;

    const v4, 0x7f0a0ae5

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v0, Loh/p1$c;->l:Landroid/widget/TextView;

    const v4, 0x7f0a0ae6

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    const/4 v15, 0x0

    invoke-virtual {v4, v15}, Landroid/view/View;->setVisibility(I)V

    const/4 v6, 0x1

    invoke-static {v4, v15, v6}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->h(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;ZI)V

    invoke-virtual {v4, v15}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->setPosterAllowed(Z)V

    invoke-virtual {v4, v15}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->setPosterAllowedAlways(Z)V

    invoke-virtual {v4, v15}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->c(Z)V

    iput-object v4, v0, Loh/p1$c;->m:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    const v4, 0x7f0a0373

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    iput-object v4, v0, Loh/p1$c;->n:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    const v7, 0x7f0a0369

    invoke-virtual {v2, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    iput-object v2, v0, Loh/p1$c;->o:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    new-instance v7, Lkg/e2;

    const/16 v8, 0x1b

    invoke-direct {v7, v8}, Lkg/e2;-><init>(I)V

    const/4 v9, 0x1

    new-instance v6, Loh/p1$c$a;

    invoke-direct {v6, v1, v7}, Loh/p1$c$a;-><init>(Loh/p1;Lkg/e2;)V

    new-instance v7, Loh/p1$c$b;

    invoke-direct {v7, v0, v1}, Loh/p1$c$b;-><init>(Loh/p1$c;Loh/p1;)V

    move-object v10, v4

    new-instance v4, Lmh/p;

    const/4 v11, 0x1

    new-instance v9, Lch/j;

    const/4 v12, 0x4

    invoke-direct {v9, v1, v12}, Lch/j;-><init>(Ljava/lang/Object;I)V

    const/4 v13, 0x1

    new-instance v11, Lkg/m2;

    invoke-direct {v11, v8}, Lkg/m2;-><init>(I)V

    const/4 v8, 0x1

    const/4 v13, 0x0

    const/16 v14, 0x664

    move-object v8, v7

    const/16 v16, 0x1

    const/4 v7, 0x0

    move-object/from16 v17, v10

    const/4 v10, 0x0

    const/16 v18, 0x4

    const/4 v12, 0x0

    move-object/from16 p2, v2

    move-object/from16 v19, v3

    move-object/from16 v3, v17

    const/4 v2, 0x4

    const/16 v17, 0x1

    invoke-direct/range {v4 .. v14}, Lmh/p;-><init>(Landroidx/recyclerview/widget/RecyclerView;Lmh/b;Lmh/s;Landroid/view/View$OnKeyListener;Lpc/l;Lpc/p;Lpc/l;III)V

    iput-object v4, v0, Loh/p1$c;->d:Lmh/p;

    new-instance v6, Lmh/p;

    new-instance v8, Loh/p1$c$c;

    invoke-direct {v8, v0}, Loh/p1$c$c;-><init>(Loh/p1$c;)V

    new-instance v10, Loh/t1;

    invoke-direct {v10, v0, v1}, Loh/t1;-><init>(Loh/p1$c;Loh/p1;)V

    new-instance v11, Ldc/a;

    invoke-direct {v11, v0, v2}, Ldc/a;-><init>(Ljava/lang/Object;I)V

    new-instance v13, Lkg/i2;

    const/16 v4, 0x1c

    invoke-direct {v13, v4}, Lkg/i2;-><init>(I)V

    invoke-virtual {v1}, Landroidx/fragment/app/c;->m()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f07055f

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    const/16 v16, 0xe4

    const/4 v9, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    move v15, v4

    move-object/from16 v7, v19

    const/4 v4, 0x0

    invoke-direct/range {v6 .. v16}, Lmh/p;-><init>(Landroidx/recyclerview/widget/RecyclerView;Lmh/b;Lmh/s;Landroid/view/View$OnKeyListener;Lpc/l;Lpc/p;Lpc/l;III)V

    iput-object v6, v0, Loh/p1$c;->j:Lmh/p;

    invoke-virtual {v6, v2, v4}, Lmh/p;->j(IZ)V

    const/16 v2, 0x15

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v5, 0x14

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x2

    new-array v7, v6, [Ljava/lang/Integer;

    aput-object v2, v7, v4

    aput-object v5, v7, v17

    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    new-instance v8, Lah/y0;

    const/16 v9, 0x9

    invoke-direct {v8, v0, v9}, Lah/y0;-><init>(Ljava/lang/Object;I)V

    new-instance v9, Lcc/j;

    invoke-direct {v9, v7, v8}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v13, 0x1

    new-array v7, v13, [Lcc/j;

    aput-object v9, v7, v4

    new-instance v8, Lvh/l1;

    invoke-direct {v8, v7}, Lvh/l1;-><init>([Lcc/j;)V

    invoke-virtual {v3, v8}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    new-instance v7, Lah/z0;

    const/4 v8, 0x6

    invoke-direct {v7, v8, v1, v0}, Lah/z0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v8, Lcc/j;

    invoke-direct {v8, v2, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v5}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    new-instance v5, Lah/a1;

    const/16 v7, 0xa

    invoke-direct {v5, v0, v7}, Lah/a1;-><init>(Ljava/lang/Object;I)V

    new-instance v7, Lcc/j;

    invoke-direct {v7, v2, v5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v2, v6, [Lcc/j;

    aput-object v8, v2, v4

    const/16 v17, 0x1

    aput-object v7, v2, v17

    new-instance v5, Lvh/l1;

    invoke-direct {v5, v2}, Lvh/l1;-><init>([Lcc/j;)V

    move-object/from16 v2, p2

    invoke-virtual {v2, v5}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    const/16 v5, 0x69

    invoke-virtual {v3, v5}, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;->setIcon-QDZElBA(I)V

    const/4 v5, 0x0

    invoke-static {v5}, Lvh/m1;->p(Landroid/view/View;)Z

    move-result v7

    if-nez v7, :cond_1cc

    sget-object v7, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    const v8, 0x7f130335

    invoke-virtual {v7, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const/4 v13, 0x1

    invoke-virtual {v3, v7, v13}, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;->a(Ljava/lang/String;Z)V

    goto :goto_1cd

    :cond_1cc
    const/4 v13, 0x1

    :goto_1cd
    new-array v6, v6, [Landroid/view/View;

    aput-object v3, v6, v4

    aput-object v2, v6, v13

    invoke-static {v6}, Lvh/m1;->a([Landroid/view/View;)V

    new-instance v6, Loh/q1;

    invoke-direct {v6, v4, v1, v0}, Loh/q1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v3, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/16 v3, 0x6a

    invoke-virtual {v2, v3}, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;->setIcon-QDZElBA(I)V

    invoke-static {v5}, Lvh/m1;->p(Landroid/view/View;)Z

    move-result v3

    if-nez v3, :cond_1fa

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v5, 0x7f130336

    invoke-virtual {v3, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v13, 0x1

    invoke-virtual {v2, v3, v13}, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;->a(Ljava/lang/String;Z)V

    :cond_1fa
    new-instance v3, Loh/s1;

    invoke-direct {v3, v1, v4}, Loh/s1;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public final a(Ljh/j;)V
    .registers 10

    if-eqz p1, :cond_6

    iget-object v0, p1, Ljh/j;->i:Ljava/lang/String;

    if-nez v0, :cond_10

    :cond_6
    if-eqz p1, :cond_f

    iget-object p1, p1, Ljh/j;->c:Lfg/c;

    if-eqz p1, :cond_f

    iget-object v0, p1, Lfg/c;->p:Ljava/lang/String;

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :cond_10
    :goto_10
    iget-object p1, p0, Loh/p1$c;->p:Ljava/lang/String;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_19

    return-void

    :cond_19
    iput-object v0, p0, Loh/p1$c;->p:Ljava/lang/String;

    iget-object p1, p0, Loh/p1$c;->h:Landroid/view/View;

    iget-object v1, p0, Loh/p1$c;->g:Landroid/view/View;

    const/4 v2, 0x0

    const/16 v3, 0x8

    iget-object v4, p0, Loh/p1$c;->f:Landroid/widget/ImageView;

    if-nez v0, :cond_30

    invoke-virtual {v4, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_30
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Ly2/a;->a(Landroid/content/Context;)Ly2/d;

    move-result-object v5

    new-instance v6, Lh3/g$a;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v6, v7}, Lh3/g$a;-><init>(Landroid/content/Context;)V

    iput-object v0, v6, Lh3/g$a;->c:Ljava/lang/Object;

    invoke-virtual {v6, v4}, Lh3/g$a;->d(Landroid/widget/ImageView;)V

    const/4 v0, 0x1

    invoke-virtual {v6, v0}, Lh3/g$a;->b(Z)V

    new-instance v7, Llh/d;

    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    new-array v0, v0, [Lk3/b;

    aput-object v7, v0, v2

    invoke-static {v0}, Ldc/k;->C([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lm3/b;->a(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, v6, Lh3/g$a;->f:Ljava/util/List;

    invoke-virtual {v6}, Lh3/g$a;->a()Lh3/g;

    move-result-object v0

    invoke-interface {v5, v0}, Ly2/d;->a(Lh3/g;)Lh3/d;

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v4, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    invoke-virtual {p1, v3}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

###### Class oh.p1.c.a (oh.p1$c$a)
.class public final Loh/p1$c$a;
.super Lmh/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lmh/a<",
        "Loh/p1$a;",
        "Ljh/j;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic c:Loh/p1;


# direct methods
.method public constructor <init>(Loh/p1;Lkg/e2;)V
    .registers 3

    iput-object p1, p0, Loh/p1$c$a;->c:Loh/p1;

    const p1, 0x7f0d0180

    invoke-direct {p0, p1, p2}, Lmh/a;-><init>(ILpc/l;)V

    return-void
.end method


# virtual methods
.method public final e(Landroidx/recyclerview/widget/RecyclerView$d0;Ljava/lang/Object;)V
    .registers 7

    check-cast p1, Loh/p1$a;

    check-cast p2, Ljh/j;

    sget-boolean v0, Lvh/m1;->a:Z

    iget-object v0, p1, Loh/p1$a;->b:Lstudio/scillarium/icon/IconView;

    invoke-virtual {p2}, Ljh/j;->f()I

    move-result v1

    invoke-static {v0, v1}, Lvh/m1;->w(Lstudio/scillarium/icon/IconView;I)V

    iget-object v0, p1, Loh/p1$a;->c:Landroid/widget/TextView;

    iget-object v1, p2, Ljh/j;->c:Lfg/c;

    invoke-virtual {v1}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance v1, Loh/u1;

    const/4 v2, 0x0

    iget-object v3, p0, Loh/p1$c$a;->c:Loh/p1;

    invoke-direct {v1, v2, p2, v3}, Loh/u1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance v0, Loh/v1;

    invoke-direct {v0, p2, v3}, Loh/v1;-><init>(Ljh/j;Loh/p1;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

###### Class oh.v1 (oh.v1)
.class public final synthetic Loh/v1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic a:Ljh/j;

.field public final synthetic b:Loh/p1;


# direct methods
.method public synthetic constructor <init>(Ljh/j;Loh/p1;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/v1;->a:Ljh/j;

    iput-object p2, p0, Loh/v1;->b:Loh/p1;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .registers 9

    iget-object p1, p0, Loh/v1;->b:Loh/p1;

    iget-object v0, p1, Loh/p1;->Y:Ljh/j;

    iget-object v2, p0, Loh/v1;->a:Ljh/j;

    invoke-static {v2, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_27

    iget-object v0, p1, Loh/p1;->Z:Ljh/j;

    invoke-static {v2, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_27

    :cond_15
    invoke-virtual {p1}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    new-instance v5, Lah/d0;

    const/16 v0, 0xb

    invoke-direct {v5, p1, v0}, Lah/d0;-><init>(Ljava/lang/Object;I)V

    const/16 v6, 0xc

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Loh/u3;->b(Landroid/app/Activity;Ljh/j;Ljh/j;ZLpc/a;I)V

    :cond_27
    :goto_27
    const/4 p1, 0x1

    return p1
.end method

###### Class oh.p1.c.b (oh.p1$c$b)
.class public final Loh/p1$c$b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Loh/p1$c;

.field public final synthetic b:Loh/p1;


# direct methods
.method public constructor <init>(Loh/p1$c;Loh/p1;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/p1$c$b;->a:Loh/p1$c;

    iput-object p2, p0, Loh/p1$c$b;->b:Loh/p1;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 13

    iget-object p1, p0, Loh/p1$c$b;->a:Loh/p1$c;

    iget-object p1, p1, Loh/p1$c;->d:Lmh/p;

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_95

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-lt v0, v1, :cond_25

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x14

    if-eq v0, v1, :cond_25

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x13

    if-eq v0, v1, :cond_25

    goto :goto_8e

    :cond_25
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p3

    iget-object v0, p0, Loh/p1$c$b;->b:Loh/p1;

    if-ne p3, v2, :cond_54

    sget-object p3, Lvh/k0;->a:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p3, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_95

    invoke-virtual {p1}, Lmh/p;->h()Ljava/lang/Object;

    move-result-object p1

    move-object v4, p1

    check-cast v4, Ljh/j;

    if-eqz v4, :cond_8e

    invoke-virtual {v0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    new-instance v7, Lah/i4;

    const/4 p1, 0x7

    invoke-direct {v7, v0, p1}, Lah/i4;-><init>(Ljava/lang/Object;I)V

    const/16 v8, 0xc

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Loh/u3;->b(Landroid/app/Activity;Ljh/j;Ljh/j;ZLpc/a;I)V

    return v2

    :cond_54
    const/16 p3, 0x16

    if-ne p2, p3, :cond_5e

    const/16 p1, 0xb

    invoke-static {v0, p1}, Loh/p1;->U(Loh/p1;I)V

    return v2

    :cond_5e
    const/16 p3, 0x15

    if-eq p2, p3, :cond_8f

    sget-object p3, Lvh/k0;->c:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p3, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_6f

    goto :goto_8f

    :cond_6f
    const/16 p3, 0x52

    if-ne p2, p3, :cond_95

    invoke-virtual {p1}, Lmh/p;->h()Ljava/lang/Object;

    move-result-object p1

    move-object v4, p1

    check-cast v4, Ljh/j;

    if-eqz v4, :cond_8e

    invoke-virtual {v0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    new-instance v7, Lah/f0;

    const/16 p1, 0xa

    invoke-direct {v7, v0, p1}, Lah/f0;-><init>(Ljava/lang/Object;I)V

    const/16 v8, 0xc

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Loh/u3;->b(Landroid/app/Activity;Ljh/j;Ljh/j;ZLpc/a;I)V

    :cond_8e
    :goto_8e
    return v2

    :cond_8f
    :goto_8f
    const/16 p1, 0xe

    invoke-static {v0, p1}, Loh/p1;->U(Loh/p1;I)V

    return v2

    :cond_95
    const/4 p1, 0x0

    return p1
.end method

###### Class oh.p1.c.C0298c (oh.p1$c$c)
.class public final Loh/p1$c$c;
.super Lmh/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lmh/a<",
        "Loh/p1$b;",
        "Ljh/j;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic c:Loh/p1$c;


# direct methods
.method public constructor <init>(Loh/p1$c;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Loh/p1$c$c;->c:Loh/p1$c;

    new-instance p1, Llh/m;

    const/4 v0, 0x4

    invoke-direct {p1, v0}, Llh/m;-><init>(I)V

    const v0, 0x7f0d01d8

    invoke-direct {p0, v0, p1}, Lmh/a;-><init>(ILpc/l;)V

    return-void
.end method


# virtual methods
.method public final e(Landroidx/recyclerview/widget/RecyclerView$d0;Ljava/lang/Object;)V
    .registers 14

    check-cast p1, Loh/p1$b;

    check-cast p2, Ljh/j;

    iget-object v0, p0, Loh/p1$c$c;->c:Loh/p1$c;

    iget-object v1, v0, Loh/p1$c;->q:Loh/p1;

    iget-object v2, p2, Ljh/j;->c:Lfg/c;

    iget-object v2, v2, Lfg/c;->p:Ljava/lang/String;

    const/16 v3, 0x8

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_3e

    iget-object v2, p1, Loh/p1$b;->c:Landroid/widget/ImageView;

    invoke-virtual {v2, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v2, p1, Loh/p1$b;->c:Landroid/widget/ImageView;

    iget-object v6, p2, Ljh/j;->c:Lfg/c;

    iget-object v6, v6, Lfg/c;->p:Ljava/lang/String;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7}, Ly2/a;->a(Landroid/content/Context;)Ly2/d;

    move-result-object v7

    new-instance v8, Lh3/g$a;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v8, v9}, Lh3/g$a;-><init>(Landroid/content/Context;)V

    iput-object v6, v8, Lh3/g$a;->c:Ljava/lang/Object;

    invoke-virtual {v8, v2}, Lh3/g$a;->d(Landroid/widget/ImageView;)V

    invoke-virtual {v8, v4}, Lh3/g$a;->b(Z)V

    invoke-virtual {v8}, Lh3/g$a;->a()Lh3/g;

    move-result-object v2

    invoke-interface {v7, v2}, Ly2/d;->a(Lh3/g;)Lh3/d;

    goto :goto_43

    :cond_3e
    iget-object v2, p1, Loh/p1$b;->c:Landroid/widget/ImageView;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_43
    iget-object v2, p1, Loh/p1$b;->b:Lnet/steamcrafted/materialiconlib/MaterialIconView;

    iget-object v6, p1, Loh/p1$b;->f:Landroid/widget/TextView;

    invoke-virtual {p2}, Ljh/j;->f()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v2, v7}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->setIcon(Ljava/lang/Integer;)V

    iget-object v2, p1, Loh/p1$b;->d:Landroid/widget/TextView;

    iget-object v7, p2, Ljh/j;->c:Lfg/c;

    invoke-virtual {v7}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, p1, Loh/p1$b;->e:Landroid/view/View;

    const/4 v7, 0x2

    const/4 v8, 0x0

    invoke-static {p2, v8, v7}, Lah/k5;->e(Ljh/j;Lfg/c;I)Ljava/lang/Integer;

    move-result-object v7

    if-eqz v7, :cond_69

    const/4 v7, 0x0

    goto :goto_6b

    :cond_69
    const/16 v7, 0x8

    :goto_6b
    invoke-virtual {v2, v7}, Landroid/view/View;->setVisibility(I)V

    iget-object v2, p2, Ljh/j;->c:Lfg/c;

    iget-wide v7, v2, Lfg/c;->q:D

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    cmpl-double v2, v7, v9

    if-lez v2, :cond_96

    if-eqz v6, :cond_96

    invoke-virtual {v6, v5}, Landroid/view/View;->setVisibility(I)V

    new-instance v2, Ljava/text/DecimalFormat;

    const-string v3, "#.#"

    invoke-direct {v2, v3}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/text/DecimalFormat;->setDecimalSeparatorAlwaysShown(Z)V

    invoke-virtual {v2, v4}, Ljava/text/DecimalFormat;->setMinimumFractionDigits(I)V

    iget-object v3, p2, Ljh/j;->c:Lfg/c;

    iget-wide v3, v3, Lfg/c;->q:D

    invoke-virtual {v2, v3, v4}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_9b

    :cond_96
    if-eqz v6, :cond_9b

    invoke-virtual {v6, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_9b
    :goto_9b
    iget-object v2, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance v3, Loh/w1;

    invoke-direct {v3, p2, v1, v0}, Loh/w1;-><init>(Ljh/j;Loh/p1;Loh/p1$c;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance v0, Loh/x1;

    const/4 v2, 0x0

    invoke-direct {v0, v2, p2, v1}, Loh/x1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

###### Class oh.w1 (oh.w1)
.class public final synthetic Loh/w1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic a:Ljh/j;

.field public final synthetic b:Loh/p1;

.field public final synthetic c:Loh/p1$c;


# direct methods
.method public synthetic constructor <init>(Ljh/j;Loh/p1;Loh/p1$c;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/w1;->a:Ljh/j;

    iput-object p2, p0, Loh/w1;->b:Loh/p1;

    iput-object p3, p0, Loh/w1;->c:Loh/p1$c;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .registers 8

    iget-object p1, p0, Loh/w1;->b:Loh/p1;

    iget-object v0, p1, Loh/p1;->Y:Ljh/j;

    iget-object v1, p0, Loh/w1;->a:Ljh/j;

    invoke-static {v1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_2d

    iget-object v0, p1, Loh/p1;->Z:Ljh/j;

    invoke-static {v1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    goto :goto_2d

    :cond_16
    iget-object v0, p0, Loh/w1;->c:Loh/p1$c;

    iget-object v0, v0, Loh/p1$c;->d:Lmh/p;

    invoke-virtual {v0}, Lmh/p;->h()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljh/j;

    invoke-virtual {p1}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    new-instance v4, Lig/a;

    const/4 v5, 0x5

    invoke-direct {v4, v5, p1, v0}, Lig/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v3, v1, v0, v2, v4}, Loh/u3;->a(Landroid/app/Activity;Ljh/j;Ljh/j;ZLpc/a;)V

    :cond_2d
    :goto_2d
    return v2
.end method

###### Class oh.p1.c.d (oh.p1$c$d)
.class public final Loh/p1$c$d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Loh/p1$c;

.field public final synthetic b:Ljh/j;


# direct methods
.method public constructor <init>(Loh/p1$c;Ljh/j;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/p1$c$d;->a:Loh/p1$c;

    iput-object p2, p0, Loh/p1$c$d;->b:Ljh/j;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Loh/p1$c$d;->a:Loh/p1$c;

    iget-object v1, p0, Loh/p1$c$d;->b:Ljh/j;

    invoke-virtual {v0, v1}, Loh/p1$c;->a(Ljh/j;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class oh.p1.c.e (oh.p1$c$e)
.class public final Loh/p1$c$e;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Loh/p1;


# direct methods
.method public constructor <init>(Loh/p1;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/p1$c$e;->a:Loh/p1;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 4

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_15

    const/16 p1, 0x16

    if-ne p2, p1, :cond_15

    iget-object p1, p0, Loh/p1$c$e;->a:Loh/p1;

    const/16 p2, 0xd

    invoke-static {p1, p2}, Loh/p1;->U(Loh/p1;I)V

    const/4 p1, 0x1

    return p1

    :cond_15
    const/4 p1, 0x0

    return p1
.end method

###### Class oh.t1 (oh.t1)
.class public final synthetic Loh/t1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final synthetic a:Loh/p1$c;

.field public final synthetic b:Loh/p1;


# direct methods
.method public synthetic constructor <init>(Loh/p1$c;Loh/p1;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/t1;->a:Loh/p1$c;

    iput-object p2, p0, Loh/t1;->b:Loh/p1;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 16

    iget-object p1, p0, Loh/t1;->a:Loh/p1$c;

    iget-object v0, p1, Loh/p1$c;->n:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    iget-object v1, p1, Loh/p1$c;->d:Lmh/p;

    iget-object p1, p1, Loh/p1$c;->j:Lmh/p;

    iget-object v2, p0, Loh/t1;->b:Loh/p1;

    iget-object v3, v2, Loh/p1;->Z:Ljh/j;

    iget-object v4, v2, Loh/p1;->Y:Ljh/j;

    iget v5, v2, Loh/p1;->a0:I

    invoke-virtual {p3}, Landroid/view/KeyEvent;->isCanceled()Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_19

    goto/16 :goto_178

    :cond_19
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v6

    if-nez v6, :cond_178

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v6

    const/4 v8, 0x2

    const/16 v9, 0x13

    const/16 v10, 0x14

    const/4 v11, 0x1

    if-lt v6, v8, :cond_39

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v6

    if-eq v6, v10, :cond_39

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v6

    if-eq v6, v9, :cond_39

    goto/16 :goto_153

    :cond_39
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v6

    if-ne v6, v11, :cond_8c

    sget-object p3, Lvh/k0;->a:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_75

    invoke-virtual {p1}, Lmh/p;->h()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljh/j;

    if-eqz p1, :cond_153

    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_153

    invoke-virtual {p1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_61

    goto/16 :goto_153

    :cond_61
    invoke-virtual {v1}, Lmh/p;->h()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljh/j;

    invoke-virtual {v2}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    new-instance v0, Ljg/q0;

    const/4 v1, 0x4

    invoke-direct {v0, v1, v2, p2}, Ljg/q0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p3, p1, p2, v11, v0}, Loh/u3;->a(Landroid/app/Activity;Ljh/j;Ljh/j;ZLpc/a;)V

    return v11

    :cond_75
    const/16 p1, 0x16

    if-ne p2, p1, :cond_178

    new-instance p1, Lsh/x;

    invoke-virtual {v2}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-direct {p1, p2}, Lsh/x;-><init>(Landroid/app/Activity;)V

    new-instance p2, Log/h0;

    const/4 p3, 0x2

    invoke-direct {p2, p3, v2, p1}, Log/h0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p2}, Lag/g0;->d(Lpc/a;)V

    return v11

    :cond_8c
    sget-object v6, Lvh/k0;->a:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9c

    invoke-virtual {p3}, Landroid/view/KeyEvent;->startTracking()V

    return v7

    :cond_9c
    const/16 p3, 0x52

    if-ne p2, p3, :cond_ca

    invoke-virtual {p1}, Lmh/p;->h()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljh/j;

    if-eqz p1, :cond_153

    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_153

    invoke-virtual {p1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_b6

    goto/16 :goto_153

    :cond_b6
    invoke-virtual {v1}, Lmh/p;->h()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljh/j;

    invoke-virtual {v2}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    new-instance v0, Lag/h;

    const/4 v1, 0x5

    invoke-direct {v0, v1, v2, p2}, Lag/h;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p3, p1, p2, v11, v0}, Loh/u3;->a(Landroid/app/Activity;Ljh/j;Ljh/j;ZLpc/a;)V

    return v11

    :cond_ca
    const/4 p3, 0x7

    if-gt p3, p2, :cond_d3

    const/16 p3, 0x11

    if-ge p2, p3, :cond_d3

    goto/16 :goto_153

    :cond_d3
    sget-object p3, Lvh/k0;->c:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p3, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p3

    const/16 v1, 0xd

    if-eqz p3, :cond_e5

    invoke-static {v2, v1}, Loh/p1;->U(Loh/p1;I)V

    return v11

    :cond_e5
    const/4 p3, -0x1

    if-ne p2, v9, :cond_127

    iget-object p1, p1, Lmh/p;->j:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz p1, :cond_f0

    invoke-virtual {p1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getSelectedPosition()I

    move-result p3

    :cond_f0
    if-ltz p3, :cond_178

    if-ge p3, v5, :cond_178

    iget-object p1, v2, Loh/p1;->V:Loh/p1$c;

    const/4 p2, 0x0

    if-nez p1, :cond_fa

    move-object p1, p2

    :cond_fa
    iget-object p1, p1, Loh/p1$c;->n:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_10e

    iget-object p1, v2, Loh/p1;->V:Loh/p1$c;

    if-nez p1, :cond_107

    goto :goto_108

    :cond_107
    move-object p2, p1

    :goto_108
    iget-object p1, p2, Loh/p1$c;->n:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    return v11

    :cond_10e
    iget-object p1, v2, Loh/p1;->V:Loh/p1$c;

    if-nez p1, :cond_113

    move-object p1, p2

    :cond_113
    iget-object p1, p1, Loh/p1$c;->o:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_153

    iget-object p1, v2, Loh/p1;->V:Loh/p1$c;

    if-nez p1, :cond_120

    goto :goto_121

    :cond_120
    move-object p2, p1

    :goto_121
    iget-object p1, p2, Loh/p1$c;->o:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    return v11

    :cond_127
    if-ne p2, v10, :cond_154

    new-instance p2, Luc/f;

    iget-object v0, p1, Lmh/p;->h:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {p2, v11, v0, v11}, Luc/d;-><init>(III)V

    invoke-static {p2, v5}, Ldc/s;->T(Ljava/lang/Iterable;I)Ljava/util/ArrayList;

    move-result-object p2

    invoke-static {p2}, Ldc/s;->j0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    if-eqz p2, :cond_178

    iget-object p1, p1, Lmh/p;->j:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz p1, :cond_148

    invoke-virtual {p1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getSelectedPosition()I

    move-result p3

    :cond_148
    add-int/2addr p3, v11

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-ne p1, v11, :cond_178

    :cond_153
    :goto_153
    return v11

    :cond_154
    const/16 v3, 0x15

    if-ne p2, v3, :cond_167

    iget-object p1, p1, Lmh/p;->j:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz p1, :cond_160

    invoke-virtual {p1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getSelectedPosition()I

    move-result p3

    :cond_160
    rem-int/2addr p3, v5

    if-nez p3, :cond_178

    invoke-static {v2, v1}, Loh/p1;->U(Loh/p1;I)V

    return v11

    :cond_167
    const/16 p1, 0x54

    if-eq p2, p1, :cond_16f

    const/16 p1, 0x57

    if-ne p2, p1, :cond_178

    :cond_16f
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_178

    invoke-virtual {v0}, Landroid/view/View;->callOnClick()Z

    :cond_178
    :goto_178
    return v7
.end method

###### Class vh.l1 (vh.l1)
.class public final synthetic Lvh/l1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final synthetic a:[Lcc/j;


# direct methods
.method public synthetic constructor <init>([Lcc/j;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/l1;->a:[Lcc/j;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 9

    invoke-virtual {p3}, Landroid/view/KeyEvent;->isTracking()Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_38

    invoke-virtual {p3}, Landroid/view/KeyEvent;->isCanceled()Z

    move-result p1

    if-eqz p1, :cond_e

    goto :goto_38

    :cond_e
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_38

    sget-object p1, Lag/g0;->c:Lcc/n;

    iget-object p1, p0, Lvh/l1;->a:[Lcc/j;

    array-length p3, p1

    const/4 v1, 0x0

    :goto_1a
    if-ge v1, p3, :cond_38

    aget-object v2, p1, v1

    iget-object v3, v2, Lcc/j;->a:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    iget-object v2, v2, Lcc/j;->b:Ljava/lang/Object;

    check-cast v2, Lpc/a;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_35

    invoke-interface {v2}, Lpc/a;->invoke()Ljava/lang/Object;

    const/4 p1, 0x1

    return p1

    :cond_35
    add-int/lit8 v1, v1, 0x1

    goto :goto_1a

    :cond_38
    :goto_38
    return v0
.end method

###### Class oh.p1.d (oh.p1$d)
.class public final Loh/p1$d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Loh/p1;

.field public final synthetic b:Ljava/util/List;


# direct methods
.method public constructor <init>(Loh/p1;Ljava/util/ArrayList;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/p1$d;->a:Loh/p1;

    iput-object p2, p0, Loh/p1$d;->b:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Loh/p1$d;->a:Loh/p1;

    iget-object v2, v1, Loh/p1;->V:Loh/p1$c;

    if-nez v2, :cond_8

    move-object v2, v0

    :cond_8
    iget-object v2, v2, Loh/p1$c;->d:Lmh/p;

    iget-object v3, p0, Loh/p1$d;->b:Ljava/util/List;

    if-eqz v3, :cond_f

    goto :goto_15

    :cond_f
    iget-object v1, v1, Loh/p1;->Z:Ljh/j;

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    :goto_15
    invoke-virtual {v2, v3}, Lmh/p;->d(Ljava/util/List;)V
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_18} :catch_19

    return-void

    :catch_19
    move-exception v1

    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class oh.p1.e (oh.p1$e)
.class public final Loh/p1$e;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Loh/p1;

.field public final synthetic c:Ljh/j;

.field public final synthetic d:Ljava/util/List;


# direct methods
.method public constructor <init>(ILoh/p1;Ljh/j;Ljava/util/ArrayList;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Loh/p1$e;->a:I

    iput-object p2, p0, Loh/p1$e;->b:Loh/p1;

    iput-object p3, p0, Loh/p1$e;->c:Ljh/j;

    iput-object p4, p0, Loh/p1$e;->d:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    iget-object v0, p0, Loh/p1$e;->b:Loh/p1;

    const/4 v1, 0x0

    :try_start_3
    iget v2, p0, Loh/p1$e;->a:I

    iget-object v3, v0, Loh/p1;->c0:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v3

    if-ne v2, v3, :cond_57

    iget-object v2, v0, Loh/p1;->V:Loh/p1$c;

    if-nez v2, :cond_12

    move-object v2, v1

    :cond_12
    iget-object v2, v2, Loh/p1$c;->k:Landroid/widget/TextView;

    iget-object v3, p0, Loh/p1$e;->c:Ljh/j;

    iget-object v3, v3, Ljh/j;->c:Lfg/c;

    iget-object v3, v3, Lfg/c;->a:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_1d} :catch_3c

    iget-object v2, p0, Loh/p1$e;->d:Ljava/util/List;

    if-eqz v2, :cond_23

    move-object v3, v2

    goto :goto_29

    :cond_23
    :try_start_23
    iget-object v3, v0, Loh/p1;->Z:Ljh/j;

    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    :goto_29
    iput-object v3, v0, Loh/p1;->b0:Ljava/util/List;

    iget-object v4, v0, Loh/p1;->V:Loh/p1$c;

    if-nez v4, :cond_30

    move-object v4, v1

    :cond_30
    iget-object v4, v4, Loh/p1$c;->j:Lmh/p;

    invoke-virtual {v4, v3}, Lmh/p;->i(Ljava/util/List;)V

    if-eqz v2, :cond_3e

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    goto :goto_3f

    :catch_3c
    move-exception v0

    goto :goto_58

    :cond_3e
    const/4 v2, 0x0

    :goto_3f
    if-nez v2, :cond_57

    iget-object v2, v0, Loh/p1;->V:Loh/p1$c;

    if-nez v2, :cond_46

    move-object v2, v1

    :cond_46
    iget-object v2, v2, Loh/p1$c;->n:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v0, Loh/p1;->V:Loh/p1$c;

    if-nez v0, :cond_52

    move-object v0, v1

    :cond_52
    iget-object v0, v0, Loh/p1$c;->o:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V
    :try_end_57
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_57} :catch_3c

    :cond_57
    return-void

    :goto_58
    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class oh.o1 (oh.o1)
.class public final synthetic Loh/o1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Loh/p1;

.field public final synthetic c:Ljh/j;


# direct methods
.method public synthetic constructor <init>(ILoh/p1;Ljh/j;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Loh/o1;->a:I

    iput-object p2, p0, Loh/o1;->b:Loh/p1;

    iput-object p3, p0, Loh/o1;->c:Ljh/j;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 10

    iget-object v0, p0, Loh/o1;->b:Loh/p1;

    iget-object v4, v0, Loh/p1;->c0:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    iget v7, p0, Loh/o1;->a:I

    if-eq v7, v1, :cond_f

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :cond_f
    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->h:Lah/d5;

    iget-object v2, v0, Landroidx/fragment/app/c;->f:Landroid/os/Bundle;

    const/4 v3, 0x0

    if-eqz v2, :cond_21

    const-string v5, "is_series"

    invoke-virtual {v2, v5, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    :cond_21
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v6, 0x10

    iget-object v2, p0, Loh/o1;->c:Ljh/j;

    invoke-static/range {v1 .. v6}, Lah/d5;->D(Lah/d5;Ljh/j;ZLjava/util/concurrent/atomic/AtomicInteger;Ljava/lang/Integer;I)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_38
    :goto_38
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_56

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Ljh/j;

    sget-object v8, Lah/e2;->a:Lah/e2;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lah/e2;->h:Lah/d5;

    invoke-virtual {v8, v6}, Lah/d5;->z(Ljh/j;)Z

    move-result v6

    if-nez v6, :cond_38

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_38

    :cond_56
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5d

    goto :goto_5e

    :cond_5d
    const/4 v3, 0x0

    :goto_5e
    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    if-eq v7, v1, :cond_67

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :cond_67
    sget-object v1, Lag/g0;->c:Lcc/n;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    new-instance v1, Loh/p1$e;

    invoke-direct {v1, v7, v0, v2, v3}, Loh/p1$e;-><init>(ILoh/p1;Ljh/j;Ljava/util/ArrayList;)V

    const-wide/16 v2, 0x0

    cmp-long v0, v4, v2

    if-gtz v0, :cond_89

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_94

    :cond_89
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_94
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
