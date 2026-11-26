###### Class sh.j0 (sh.j0)
.class public final Lsh/j0;
.super Lsh/d;


# instance fields
.field public final e:Z

.field public final f:Z

.field public final g:Z

.field public final h:Lkg/g3;

.field public final i:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public j:Landroid/widget/TextView;

.field public k:Landroid/widget/TextView;

.field public l:Landroid/widget/TextView;

.field public m:Landroid/widget/TextView;

.field public n:Landroid/widget/TextView;

.field public o:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method public constructor <init>(Lkg/g3;Lpc/a;I)V
    .registers 9

    and-int/lit8 v0, p3, 0x1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    goto :goto_9

    :cond_8
    const/4 v0, 0x1

    :goto_9
    and-int/lit8 v3, p3, 0x2

    if-eqz v3, :cond_f

    const/4 v3, 0x0

    goto :goto_10

    :cond_f
    const/4 v3, 0x1

    :goto_10
    and-int/lit8 v4, p3, 0x4

    if-eqz v4, :cond_15

    const/4 v1, 0x0

    :cond_15
    and-int/lit8 v2, p3, 0x8

    const/4 v4, 0x0

    if-eqz v2, :cond_1b

    move-object p1, v4

    :cond_1b
    and-int/lit8 p3, p3, 0x10

    if-eqz p3, :cond_20

    move-object p2, v4

    :cond_20
    const/4 p3, 0x7

    invoke-direct {p0, p3}, Lsh/d;-><init>(I)V

    iput-boolean v0, p0, Lsh/j0;->e:Z

    iput-boolean v3, p0, Lsh/j0;->f:Z

    iput-boolean v1, p0, Lsh/j0;->g:Z

    iput-object p1, p0, Lsh/j0;->h:Lkg/g3;

    iput-object p2, p0, Lsh/j0;->i:Lpc/a;

    return-void
.end method

.method public static o(Ljava/lang/Object;)Lkg/d3;
    .registers 6

    const-wide v0, 0x7dca00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1e

    sget-object p0, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/high16 p0, -0x80000000

    invoke-static {p0, v1}, Lkg/g3$a;->i(IZ)Lkg/d3;

    move-result-object p0

    return-object p0

    :cond_1e
    const-wide v3, 0x7dce00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_38

    sget-object p0, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p0, -0x1

    invoke-static {p0, v1}, Lkg/g3$a;->i(IZ)Lkg/d3;

    move-result-object p0

    return-object p0

    :cond_38
    const-wide v3, 0x7dd300000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_51

    sget-object p0, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v1}, Lkg/g3$a;->i(IZ)Lkg/d3;

    move-result-object p0

    return-object p0

    :cond_51
    const-wide v3, 0x7dd800000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6b

    sget-object p0, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p0, 0x1

    invoke-static {p0, v1}, Lkg/g3$a;->i(IZ)Lkg/d3;

    move-result-object p0

    return-object p0

    :cond_6b
    sget-object v0, Lkg/d3;->e:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_77
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lkg/d3;

    iget-object v2, v2, Lkg/d3;->d:Ljava/lang/String;

    invoke-static {v2, p0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_77

    goto :goto_8e

    :cond_8d
    const/4 v1, 0x0

    :goto_8e
    check-cast v1, Lkg/d3;

    return-object v1
.end method

.method public static p()Ljava/util/List;
    .registers 6

    const-wide v0, 0x7db700000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x7dbb00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v3, 0x7dc000000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x7dc500000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v1, v3, v2}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final b()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final h()I
    .registers 2

    const v0, 0x7f0d017f

    return v0
.end method

.method public final i()V
    .registers 5

    sget v0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->l:I

    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_7

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    iget-object v0, v0, Lsh/w4;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    const-wide v1, 0x7ddd00000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v0}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity$a;->a(Landroid/content/res/Resources$Theme;)V

    sget-boolean v0, Lvh/m1;->a:Z

    sget-object v0, Lvh/m1;->d:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    iget-object v0, p0, Lsh/j0;->i:Lpc/a;

    if-eqz v0, :cond_29

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_29
    return-void
.end method

.method public final m(Landroid/app/Activity;)V
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-wide v2, 0x7cc800000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-super/range {p0 .. p1}, Lsh/d;->m(Landroid/app/Activity;)V

    iget-object v2, v0, Lsh/d;->b:Lsh/w4;

    const/4 v3, 0x0

    if-eqz v2, :cond_17

    goto :goto_18

    :cond_17
    move-object v2, v3

    :goto_18
    const v5, 0x7f0a0dee

    invoke-virtual {v2, v5}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const-wide v5, 0x7cd100000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lsh/j0;->j:Landroid/widget/TextView;

    iget-object v2, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v2, :cond_30

    goto :goto_31

    :cond_30
    move-object v2, v3

    :goto_31
    const v5, 0x7f0a0def

    invoke-virtual {v2, v5}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const-wide v5, 0x7ce300000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lsh/j0;->k:Landroid/widget/TextView;

    iget-object v2, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v2, :cond_49

    goto :goto_4a

    :cond_49
    move-object v2, v3

    :goto_4a
    const v5, 0x7f0a0df1

    invoke-virtual {v2, v5}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const-wide v5, 0x7cf500000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lsh/j0;->l:Landroid/widget/TextView;

    iget-object v2, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v2, :cond_62

    goto :goto_63

    :cond_62
    move-object v2, v3

    :goto_63
    const v5, 0x7f0a0df2

    invoke-virtual {v2, v5}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const-wide v5, 0x7d0700000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lsh/j0;->m:Landroid/widget/TextView;

    iget-object v2, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v2, :cond_7b

    goto :goto_7c

    :cond_7b
    move-object v2, v3

    :goto_7c
    const v5, 0x7f0a0df3

    invoke-virtual {v2, v5}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const-wide v5, 0x7d1900000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lsh/j0;->n:Landroid/widget/TextView;

    iget-object v2, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v2, :cond_94

    goto :goto_95

    :cond_94
    move-object v2, v3

    :goto_95
    const v5, 0x7f0a0df0

    invoke-virtual {v2, v5}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const-wide v5, 0x7d2b00000000L    # 6.79951111299E-310

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v8, v2

    check-cast v8, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v8, v0, Lsh/j0;->o:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v7, Lmh/p;

    new-instance v9, Lsh/j0$c;

    invoke-direct {v9, v0, v1}, Lsh/j0$c;-><init>(Lsh/j0;Landroid/app/Activity;)V

    new-instance v12, Lah/s4;

    const/4 v2, 0x7

    invoke-direct {v12, v0, v2}, Lah/s4;-><init>(Ljava/lang/Object;I)V

    new-instance v14, Lkg/c2;

    const/16 v2, 0x1c

    invoke-direct {v14, v2}, Lkg/c2;-><init>(I)V

    const/16 v16, 0x0

    const/16 v17, 0x6ec

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    invoke-direct/range {v7 .. v17}, Lmh/p;-><init>(Landroidx/recyclerview/widget/RecyclerView;Lmh/b;Lmh/s;Landroid/view/View$OnKeyListener;Lpc/l;Lpc/p;Lpc/l;III)V

    iget-object v2, v0, Lsh/j0;->o:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v2, :cond_d5

    const-wide v5, 0x7d4200000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v2, v3

    :cond_d5
    invoke-virtual {v2}, Landroid/view/View;->isInTouchMode()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    const/4 v5, 0x3

    invoke-virtual {v7, v5, v2}, Lmh/p;->j(IZ)V

    iget-boolean v2, v0, Lsh/j0;->e:Z

    if-eqz v2, :cond_11f

    invoke-static {}, Lsh/j0;->p()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    sget-object v2, Lkg/d3;->e:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    new-instance v4, Ljava/util/ArrayList;

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_fe
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_110

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkg/d3;

    iget-object v5, v5, Lkg/d3;->d:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_fe

    :cond_110
    invoke-static {v4}, Ldc/s;->q0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v2, v1}, Ldc/s;->l0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v7, v1}, Lmh/p;->i(Ljava/util/List;)V

    goto/16 :goto_204

    :cond_11f
    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v5, 0x7f130074

    invoke-virtual {v2, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v5, 0x7d4800000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    sget-object v5, Lkg/d3;->g:Lcc/n;

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-static {v5}, Ldc/s;->q0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    invoke-static {v5, v2}, Ldc/s;->l0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v7, v2}, Lmh/p;->i(Ljava/util/List;)V

    iget-object v2, v0, Lsh/j0;->j:Landroid/widget/TextView;

    if-nez v2, :cond_160

    const-wide v5, 0x7d5700000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v2, v3

    :cond_160
    sget-boolean v5, Lvh/m1;->a:Z

    const v5, 0x7f040086

    invoke-static {v5, v1}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v2, v0, Lsh/j0;->j:Landroid/widget/TextView;

    if-nez v2, :cond_179

    const-wide v5, 0x7d6200000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v2, v3

    :cond_179
    const v5, 0x7f04027c

    invoke-static {v5, v1}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v2, v0, Lsh/j0;->l:Landroid/widget/TextView;

    if-nez v2, :cond_190

    const-wide v8, 0x7d6d00000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v2, v3

    :cond_190
    const v6, 0x7f040088

    invoke-static {v6, v1}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v8

    invoke-virtual {v2, v8}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v2, v0, Lsh/j0;->l:Landroid/widget/TextView;

    if-nez v2, :cond_1a7

    const-wide v8, 0x7d7800000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v2, v3

    :cond_1a7
    invoke-static {v5, v1}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v8

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v2, v0, Lsh/j0;->k:Landroid/widget/TextView;

    if-nez v2, :cond_1bb

    const-wide v8, 0x7d8300000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v2, v3

    :cond_1bb
    const v8, 0x7f040087

    invoke-static {v8, v1}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v8

    invoke-virtual {v2, v8}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v2, v0, Lsh/j0;->k:Landroid/widget/TextView;

    if-nez v2, :cond_1d2

    const-wide v8, 0x7d9100000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v2, v3

    :cond_1d2
    const v8, 0x7f04027b

    invoke-static {v8, v1}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v8

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v2, v0, Lsh/j0;->m:Landroid/widget/TextView;

    if-nez v2, :cond_1e9

    const-wide v8, 0x7d9f00000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v2, v3

    :cond_1e9
    invoke-static {v6, v1}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v2, v0, Lsh/j0;->m:Landroid/widget/TextView;

    if-nez v2, :cond_1fd

    const-wide v8, 0x7dab00000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v2, v3

    :cond_1fd
    invoke-static {v5, v1}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_204
    sget-object v1, Lag/g0;->c:Lcc/n;

    const/16 v1, 0x32

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v4, Lsh/j0$b;

    invoke-direct {v4, v0, v7}, Lsh/j0$b;-><init>(Lsh/j0;Lmh/p;)V

    const-wide/16 v5, 0x0

    cmp-long v7, v1, v5

    if-gtz v7, :cond_227

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_232

    :cond_227
    sget-object v5, Lag/g0;->c:Lcc/n;

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/Handler;

    invoke-virtual {v5, v4, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_232
    iget-object v1, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v1, :cond_237

    move-object v3, v1

    :cond_237
    invoke-virtual {v3}, Lsh/w4;->show()V

    return-void
.end method

###### Class sh.j0.a (sh.j0$a)
.class public final Lsh/j0$a;
.super Landroidx/recyclerview/widget/RecyclerView$d0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final b:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 5

    const-wide v0, 0x7ca200000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$d0;-><init>(Landroid/view/View;)V

    const v0, 0x7f0a121a

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-wide v0, 0x7ca700000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lsh/j0$a;->b:Landroid/widget/TextView;

    return-void
.end method

###### Class sh.j0.b (sh.j0$b)
.class public final Lsh/j0$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lsh/j0;

.field public final synthetic b:Lmh/p;


# direct methods
.method public constructor <init>(Lsh/j0;Lmh/p;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/j0$b;->a:Lsh/j0;

    iput-object p2, p0, Lsh/j0$b;->b:Lmh/p;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lsh/j0$b;->a:Lsh/j0;

    iget-boolean v2, v1, Lsh/j0;->e:Z
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_5} :catch_32

    const/4 v3, 0x1

    iget-object v4, p0, Lsh/j0$b;->b:Lmh/p;

    if-eqz v2, :cond_41

    :try_start_a
    sget-object v1, Lkg/d3;->e:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_16
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_34

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lkg/d3;

    iget-object v5, v5, Lkg/d3;->a:Ljava/lang/String;

    sget-object v6, Lkg/g3;->N1:Lkg/g3;

    invoke-virtual {v6, v3}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_16

    goto :goto_35

    :catch_32
    move-exception v1

    goto :goto_6b

    :cond_34
    move-object v2, v0

    :goto_35
    check-cast v2, Lkg/d3;

    if-eqz v2, :cond_3c

    iget-object v1, v2, Lkg/d3;->d:Ljava/lang/String;

    goto :goto_3d

    :cond_3c
    move-object v1, v0

    :goto_3d
    invoke-virtual {v4, v1, v0}, Lmh/p;->f(Ljava/lang/Object;Loh/d4$h;)Ljava/lang/Object;

    return-void

    :cond_41
    iget-boolean v2, v1, Lsh/j0;->f:Z

    if-eqz v2, :cond_4f

    sget-object v1, Lkg/g3;->O1:Lkg/g3;

    invoke-virtual {v1, v3}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1, v0}, Lmh/p;->f(Ljava/lang/Object;Loh/d4$h;)Ljava/lang/Object;

    return-void

    :cond_4f
    iget-boolean v2, v1, Lsh/j0;->g:Z

    if-eqz v2, :cond_5d

    sget-object v1, Lkg/g3;->P1:Lkg/g3;

    invoke-virtual {v1, v3}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1, v0}, Lmh/p;->f(Ljava/lang/Object;Loh/d4$h;)Ljava/lang/Object;

    return-void

    :cond_5d
    iget-object v1, v1, Lsh/j0;->h:Lkg/g3;

    if-eqz v1, :cond_6a

    sget-object v2, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v1, v3}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1, v0}, Lmh/p;->f(Ljava/lang/Object;Loh/d4$h;)Ljava/lang/Object;
    :try_end_6a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_6a} :catch_32

    :cond_6a
    return-void

    :goto_6b
    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.j0.c (sh.j0$c)
.class public final Lsh/j0$c;
.super Ljava/lang/Object;

# interfaces
.implements Lmh/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lmh/b<",
        "Lsh/j0$a;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lsh/j0;

.field public final synthetic b:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Lsh/j0;Landroid/app/Activity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/j0$c;->a:Lsh/j0;

    iput-object p2, p0, Lsh/j0$c;->b:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/recyclerview/widget/RecyclerView$d0;Ljava/lang/Object;)V
    .registers 13

    check-cast p1, Lsh/j0$a;

    check-cast p2, Ljava/lang/String;

    const-wide v0, 0x7f5b00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x7f6200000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lsh/j0$c;->a:Lsh/j0;

    iget-boolean v1, v0, Lsh/j0;->e:Z

    const/4 v3, -0x1

    const v4, 0x7f04027c

    const/4 v5, 0x0

    iget-object v6, p0, Lsh/j0$c;->b:Landroid/app/Activity;

    if-eqz v1, :cond_57

    invoke-static {p2}, Lsh/j0;->o(Ljava/lang/Object;)Lkg/d3;

    move-result-object v1

    if-nez v1, :cond_2a

    return-void

    :cond_2a
    const v7, 0x7f040088

    filled-new-array {v7, v4}, [I

    move-result-object v4

    iget v1, v1, Lkg/d3;->b:I

    invoke-virtual {v6, v1, v4}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object v1

    const-wide v7, 0x7f6700000000L

    invoke-static {v7, v8, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/high16 v4, -0x1000000

    invoke-virtual {v1, v5, v4}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x1

    invoke-virtual {v1, v5, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    goto/16 :goto_10e

    :cond_57
    iget-boolean v1, v0, Lsh/j0;->f:Z

    const/4 v7, 0x0

    if-eqz v1, :cond_a0

    sget-boolean v1, Lvh/m1;->a:Z

    invoke-static {v4, v6}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v8, Lkg/d3;->g:Lcc/n;

    invoke-virtual {v8}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map;

    invoke-interface {v8, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lkg/d3$a$a;

    if-eqz v8, :cond_9e

    iget-object v1, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v1, :cond_7b

    goto :goto_7c

    :cond_7b
    move-object v1, v7

    :goto_7c
    iget-object v1, v1, Lsh/w4;->a:Landroid/app/Activity;

    iget v8, v8, Lkg/d3$a$a;->b:I

    filled-new-array {v4}, [I

    move-result-object v4

    invoke-virtual {v1, v8, v4}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object v1

    const-wide v8, 0x7f8300000000L

    invoke-static {v8, v9, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v1, v5, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    :goto_9b
    move-object v4, v7

    goto/16 :goto_10e

    :cond_9e
    move-object v3, v1

    goto :goto_9b

    :cond_a0
    iget-boolean v1, v0, Lsh/j0;->g:Z

    if-eqz v1, :cond_e9

    sget-boolean v1, Lvh/m1;->a:Z

    const v1, 0x7f04027b

    invoke-static {v1, v6}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    sget-object v8, Lkg/d3;->g:Lcc/n;

    invoke-virtual {v8}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map;

    invoke-interface {v8, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lkg/d3$a$a;

    if-eqz v8, :cond_e7

    iget-object v4, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v4, :cond_c6

    goto :goto_c7

    :cond_c6
    move-object v4, v7

    :goto_c7
    iget-object v4, v4, Lsh/w4;->a:Landroid/app/Activity;

    iget v8, v8, Lkg/d3$a$a;->c:I

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {v4, v8, v1}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object v1

    const-wide v8, 0x7f9f00000000L

    invoke-static {v8, v9, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v1, v5, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    goto :goto_9b

    :cond_e7
    move-object v3, v4

    goto :goto_9b

    :cond_e9
    iget-object v1, v0, Lsh/j0;->h:Lkg/g3;

    if-eqz v1, :cond_10c

    sget-object v1, Lkg/d3;->g:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    invoke-interface {v1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkg/d3$a$a;

    if-eqz v1, :cond_100

    iget v1, v1, Lkg/d3$a$a;->d:I

    goto :goto_103

    :cond_100
    const v1, 0xf0f0f0

    :goto_103
    invoke-static {v1}, Lag/h0;->z(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_9b

    :cond_10c
    move-object v3, v7

    move-object v4, v3

    :goto_10e
    if-eqz v4, :cond_119

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v1

    iget-object v4, p1, Lsh/j0$a;->b:Landroid/widget/TextView;

    invoke-virtual {v4, v1}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_119
    if-eqz v3, :cond_124

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v1

    iget-object v3, p1, Lsh/j0$a;->b:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_124
    iget-object v1, p1, Lsh/j0$a;->b:Landroid/widget/TextView;

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v3

    const v4, 0x7f130454

    sparse-switch v3, :sswitch_data_1e6

    goto/16 :goto_1be

    :sswitch_132
    const-wide v7, 0x7fbf00000000L

    invoke-static {v7, v8, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_143

    goto/16 :goto_1be

    :cond_143
    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x7fff00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-string v2, " transparent"

    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto/16 :goto_1d8

    :sswitch_15d
    const-wide v7, 0x7fc900000000L

    invoke-static {v7, v8, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_16d

    goto :goto_1be

    :cond_16d
    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x7fdf00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-string v2, " solid"

    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_1d8

    :sswitch_186
    const-wide v7, 0x7fc400000000L

    invoke-static {v7, v8, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_196

    goto :goto_1be

    :cond_196
    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x7fef00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-string v2, " glass"

    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_1d8

    :sswitch_1af
    const-wide v7, 0x7fbb00000000L

    invoke-static {v7, v8, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1c0

    :goto_1be
    move-object v2, p2

    goto :goto_1d8

    :cond_1c0
    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x7fcf00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-string v2, " *"

    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_1d8
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance v1, Lsh/k0;

    invoke-direct {v1, v0, p2, v6}, Lsh/k0;-><init>(Lsh/j0;Ljava/lang/String;Landroid/app/Activity;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    :sswitch_data_1e6
    .sparse-switch
        0x1b9a8 -> :sswitch_1af
        0x357bbf -> :sswitch_186
        0x357bcb -> :sswitch_15d
        0x357bcc -> :sswitch_132
    .end sparse-switch
.end method

.method public final b()I
    .registers 2

    const v0, 0x7f0d017e

    return v0
.end method

.method public final c(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;
    .registers 5

    const-wide v0, 0x7f5600000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Lsh/j0$a;

    invoke-direct {v0, p1}, Lsh/j0$a;-><init>(Landroid/view/View;)V

    return-object v0
.end method

.method public final bridge synthetic d(Landroidx/recyclerview/widget/RecyclerView$d0;)V
    .registers 2

    check-cast p1, Lsh/j0$a;

    return-void
.end method

###### Class sh.k0 (sh.k0)
.class public final synthetic Lsh/k0;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lsh/j0;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Lsh/j0;Ljava/lang/String;Landroid/app/Activity;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/k0;->a:Lsh/j0;

    iput-object p2, p0, Lsh/k0;->b:Ljava/lang/String;

    iput-object p3, p0, Lsh/k0;->c:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 10

    iget-object p1, p0, Lsh/k0;->a:Lsh/j0;

    iget-boolean v0, p1, Lsh/j0;->e:Z

    iget-object v1, p0, Lsh/k0;->b:Ljava/lang/String;

    iget-object v2, p0, Lsh/k0;->c:Landroid/app/Activity;

    const/4 v3, 0x0

    const v4, 0x7f1301df

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    if-eqz v0, :cond_44

    invoke-static {v1}, Lsh/j0;->o(Ljava/lang/Object;)Lkg/d3;

    move-result-object v0

    if-nez v0, :cond_17

    return-void

    :cond_17
    invoke-static {}, Lsh/j0;->p()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_22

    goto :goto_24

    :cond_22
    iget-object v1, v0, Lkg/d3;->a:Ljava/lang/String;

    :goto_24
    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    sget-object v6, Lkg/g3;->N1:Lkg/g3;

    invoke-static {v0, v6, v1}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    sget-boolean v0, Lvh/m1;->a:Z

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v6, 0x800f00000000L

    invoke-static {v6, v7, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v2, v0, v3}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    goto/16 :goto_cf

    :cond_44
    iget-boolean v0, p1, Lsh/j0;->f:Z

    if-eqz v0, :cond_7b

    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    sget-object v6, Lkg/g3;->O1:Lkg/g3;

    sget-object v7, Lkg/d3;->g:Lcc/n;

    invoke-virtual {v7}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map;

    invoke-interface {v7}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5f

    goto :goto_60

    :cond_5f
    move-object v1, v3

    :goto_60
    invoke-static {v0, v6, v1}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    sget-boolean v0, Lvh/m1;->a:Z

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v6, 0x801f00000000L

    invoke-static {v6, v7, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v2, v0, v3}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    goto :goto_cf

    :cond_7b
    iget-boolean v0, p1, Lsh/j0;->g:Z

    if-eqz v0, :cond_b2

    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    sget-object v6, Lkg/g3;->P1:Lkg/g3;

    sget-object v7, Lkg/d3;->g:Lcc/n;

    invoke-virtual {v7}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map;

    invoke-interface {v7}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_96

    goto :goto_97

    :cond_96
    move-object v1, v3

    :goto_97
    invoke-static {v0, v6, v1}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    sget-boolean v0, Lvh/m1;->a:Z

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v6, 0x802f00000000L

    invoke-static {v6, v7, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v2, v0, v3}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    goto :goto_cf

    :cond_b2
    iget-object v0, p1, Lsh/j0;->h:Lkg/g3;

    if-eqz v0, :cond_cf

    sget-object v4, Lkg/g3;->i:Lkg/g3$a;

    sget-object v6, Lkg/d3;->g:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map;

    invoke-interface {v6}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_cb

    goto :goto_cc

    :cond_cb
    move-object v1, v3

    :goto_cc
    invoke-static {v4, v0, v1}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    :cond_cf
    :goto_cf
    sget v0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->l:I

    invoke-virtual {v2}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    const-wide v1, 0x803e00000000L

    invoke-static {v1, v2, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v0}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity$a;->a(Landroid/content/res/Resources$Theme;)V

    sget-boolean v0, Lvh/m1;->a:Z

    sget-object v0, Lvh/m1;->d:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    invoke-virtual {p1}, Lsh/d;->d()V

    return-void
.end method
