###### Class sh.p3 (sh.p3)
.class public final Lsh/p3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lsh/p3$a;,
        Lsh/p3$b;,
        Lsh/p3$c;,
        Lsh/p3$d;,
        Lsh/p3$e;,
        Lsh/p3$f;,
        Lsh/p3$g;,
        Lsh/p3$h;,
        Lsh/p3$i;,
        Lsh/p3$j;,
        Lsh/p3$k;,
        Lsh/p3$l;
    }
.end annotation


# static fields
.field public static final v:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Lcc/j<",
            "Ljava/lang/Long;",
            "Lng/h;",
            ">;>;"
        }
    .end annotation
.end field


# instance fields
.field public final a:Landroid/app/Activity;

.field public final b:Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;

.field public final c:Z

.field public final d:Lpc/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/p<",
            "Lng/c;",
            "Lng/e;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final e:Lpc/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/r<",
            "Lng/c;",
            "Lng/e;",
            "Lng/h;",
            "Ljava/lang/Long;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final f:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final g:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

.field public final h:Lcc/n;

.field public final i:Lcc/n;

.field public final j:Lcc/n;

.field public final k:Lcc/n;

.field public final l:Lcc/n;

.field public m:Lng/e;

.field public n:Lcc/j;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcc/j<",
            "+",
            "Lng/c;",
            "Lng/e;",
            ">;"
        }
    .end annotation
.end field

.field public o:J

.field public p:J

.field public final q:Lsh/k3;

.field public r:Lcc/j;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcc/j<",
            "+",
            "Ljava/lang/ref/WeakReference<",
            "Lng/e;",
            ">;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public final s:Lcc/n;
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ResourceType"
        }
    .end annotation
.end field

.field public t:J

.field public u:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Landroid/util/LruCache;

    const/16 v1, 0x96

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    sput-object v0, Lsh/p3;->v:Landroid/util/LruCache;

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;ZLng/c;Lng/e;Ljava/lang/Object;Lpc/p;Lpc/r;Lah/v2;Z)V
    .registers 23

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/p3;->a:Landroid/app/Activity;

    iput-object p2, p0, Lsh/p3;->b:Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;

    iput-boolean p3, p0, Lsh/p3;->c:Z

    move-object/from16 v2, p7

    iput-object v2, p0, Lsh/p3;->d:Lpc/p;

    move-object/from16 v2, p8

    iput-object v2, p0, Lsh/p3;->e:Lpc/r;

    move-object/from16 v2, p9

    iput-object v2, p0, Lsh/p3;->f:Lpc/a;

    iget-object v2, p2, Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;->b:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    iget-object v3, p2, Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;->a:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_22

    move-object v2, v3

    goto :goto_2a

    :cond_22
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_29

    goto :goto_2a

    :cond_29
    move-object v2, v5

    :goto_2a
    iput-object v2, p0, Lsh/p3;->g:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    new-instance v3, Lah/z;

    const/16 v4, 0x10

    invoke-direct {v3, v4}, Lah/z;-><init>(I)V

    new-instance v4, Lcc/n;

    invoke-direct {v4, v3}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v4, p0, Lsh/p3;->h:Lcc/n;

    new-instance v3, Lah/q2;

    const/16 v4, 0xf

    invoke-direct {v3, v4}, Lah/q2;-><init>(I)V

    new-instance v6, Lcc/n;

    invoke-direct {v6, v3}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v6, p0, Lsh/p3;->i:Lcc/n;

    new-instance v3, Lah/x1;

    invoke-direct {v3, v4}, Lah/x1;-><init>(I)V

    new-instance v4, Lcc/n;

    invoke-direct {v4, v3}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v4, p0, Lsh/p3;->j:Lcc/n;

    new-instance v3, Lah/s3;

    const/16 v4, 0xd

    invoke-direct {v3, v4}, Lah/s3;-><init>(I)V

    new-instance v6, Lcc/n;

    invoke-direct {v6, v3}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v6, p0, Lsh/p3;->k:Lcc/n;

    new-instance v3, Lah/e;

    const/16 v6, 0x11

    invoke-direct {v3, v6}, Lah/e;-><init>(I)V

    new-instance v6, Lcc/n;

    invoke-direct {v6, v3}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v6, p0, Lsh/p3;->l:Lcc/n;

    new-instance v3, Lcc/j;

    invoke-direct {v3, v5, v5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v3, p0, Lsh/p3;->n:Lcc/j;

    new-instance v3, Lsh/k3;

    invoke-direct {v3, p1, p0, p2}, Lsh/k3;-><init>(Landroid/app/Activity;Lsh/p3;Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;)V

    iput-object v3, p0, Lsh/p3;->q:Lsh/k3;

    const/4 p1, 0x2

    if-eqz v2, :cond_84

    invoke-static {v2, p3, p1}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->h(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;ZI)V

    :cond_84
    const/4 v1, 0x1

    if-eqz v2, :cond_8a

    invoke-virtual {v2, v1}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->c(Z)V

    :cond_8a
    const/4 v6, 0x0

    if-nez p10, :cond_92

    if-eqz v2, :cond_92

    invoke-virtual {v2, v6}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->setValidateNumOfConnectionsForPreview(Z)V

    :cond_92
    iget-boolean v7, v3, Lsh/k3;->j:Z

    const/4 v8, -0x1

    if-eqz v7, :cond_c1

    if-eqz v2, :cond_9c

    invoke-virtual {v2, v6}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->setMaxNextShows(I)V

    :cond_9c
    if-eqz v2, :cond_a1

    invoke-virtual {v2, v6}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->setMaxPrevShows(I)V

    :cond_a1
    if-eqz v2, :cond_b4

    iget-object p1, v2, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->l:Landroid/view/View;

    if-eqz p1, :cond_ab

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    :cond_ab
    check-cast v5, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-virtual {v5, v6, v6, v6, v6}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    iput v8, v5, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    iput v8, v5, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    :cond_b4
    invoke-virtual {p2}, Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;->getGrid()Landroidx/recyclerview/widget/RecyclerView;

    move-result-object p1

    new-instance v0, Lsh/l3;

    invoke-direct {v0, v3, p1}, Lsh/l3;-><init>(Lsh/k3;Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    goto :goto_ff

    :cond_c1
    invoke-virtual {p2}, Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;->getGrid()Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v0

    invoke-virtual {v3, v0, v8}, Lsh/k3;->d(Landroidx/recyclerview/widget/RecyclerView;I)Lmh/p;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v5, Lcc/j;

    invoke-direct {v5, v2, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v7, Lcc/j;

    invoke-direct {v7, v2, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v9, Lcc/j;

    invoke-direct {v9, v8, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v8, 0x4

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v11, Lcc/j;

    invoke-direct {v11, v10, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v0, v8, [Lcc/j;

    aput-object v5, v0, v6

    aput-object v7, v0, v1

    aput-object v9, v0, p1

    aput-object v11, v0, v2

    invoke-static {v0}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, v3, Lsh/k3;->f:Ljava/lang/Object;

    :goto_ff
    const/4 v9, 0x0

    const/16 v10, 0x18

    move-object v5, p0

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    invoke-static/range {v5 .. v10}, Lsh/p3;->h(Lsh/p3;Lng/c;Lng/e;Ljava/lang/Object;Lsh/n3;I)V

    invoke-virtual {p0}, Lsh/p3;->c()V

    new-instance p1, Lah/i4;

    invoke-direct {p1, p0, v4}, Lah/i4;-><init>(Ljava/lang/Object;I)V

    new-instance v0, Lcc/n;

    invoke-direct {v0, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v0, p0, Lsh/p3;->s:Lcc/n;

    return-void
.end method

.method public static final a(Lsh/p3;Ljava/lang/Object;)V
    .registers 6

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lsh/p3;->q:Lsh/k3;

    iget-object v2, v1, Lsh/k3;->f:Ljava/lang/Object;

    iget v1, v1, Lsh/k3;->g:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmh/p;

    if-eqz v1, :cond_1c

    invoke-virtual {v1}, Lmh/p;->k()Ljava/util/List;

    move-result-object v1

    goto :goto_1e

    :cond_1c
    sget-object v1, Ldc/u;->a:Ldc/u;

    :goto_1e
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_22
    :goto_22
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lng/e;

    if-eqz v3, :cond_34

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_22

    :cond_34
    instance-of v3, v2, Lng/c;

    if-eqz v3, :cond_22

    sget-boolean v3, Lvh/c0;->c:Z

    if-nez v3, :cond_47

    move-object v3, v2

    check-cast v3, Lng/c;

    iget-object v3, v3, Lng/c;->a:Log/i;

    invoke-virtual {v3}, Log/i;->k()Z

    move-result v3

    if-nez v3, :cond_22

    :cond_47
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_22

    :cond_4b
    new-instance v1, Lsh/n2;

    new-instance v2, Lsh/o3;

    invoke-direct {v2, v0, p1, p0}, Lsh/o3;-><init>(Ljava/util/ArrayList;Ljava/lang/Object;Lsh/p3;)V

    invoke-direct {v1, v0, p1, v2}, Lsh/n2;-><init>(Ljava/util/ArrayList;Ljava/lang/Object;Lsh/o3;)V

    iget-object p0, p0, Lsh/p3;->a:Landroid/app/Activity;

    invoke-virtual {v1, p0}, Lsh/n2;->m(Landroid/app/Activity;)V

    return-void
.end method

.method public static final b(Lsh/p3;Ljava/lang/Object;)V
    .registers 6

    sget-object v0, Lkg/g3;->r4:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    if-nez v0, :cond_a

    goto :goto_64

    :cond_a
    iget-boolean v0, p0, Lsh/p3;->c:Z

    if-eqz v0, :cond_f

    goto :goto_64

    :cond_f
    instance-of v0, p1, Lng/e;

    const/4 v2, 0x0

    if-nez v0, :cond_17

    iput-object v2, p0, Lsh/p3;->r:Lcc/j;

    return-void

    :cond_17
    iget-object v0, p0, Lsh/p3;->r:Lcc/j;

    if-eqz v0, :cond_28

    iget-object v0, v0, Lcc/j;->a:Ljava/lang/Object;

    check-cast v0, Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_28

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lng/e;

    :cond_28
    iget-object v0, p0, Lsh/p3;->r:Lcc/j;

    if-eqz v0, :cond_35

    iget-object v0, v0, Lcc/j;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    goto :goto_36

    :cond_35
    const/4 v0, 0x0

    :goto_36
    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_65

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    add-int/lit8 v2, v0, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Lcc/j;

    invoke-direct {v3, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v3, p0, Lsh/p3;->r:Lcc/j;

    const/4 v1, 0x3

    if-ne v0, v1, :cond_64

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object v0, p0, Lsh/p3;->d:Lpc/p;

    iget-object v1, p0, Lsh/p3;->n:Lcc/j;

    iget-object v1, v1, Lcc/j;->a:Ljava/lang/Object;

    check-cast v1, Lng/c;

    if-nez v1, :cond_61

    iget-object p0, p0, Lsh/p3;->q:Lsh/k3;

    iget-object v1, p0, Lsh/k3;->u:Lng/c;

    :cond_61
    invoke-interface {v0, v1, p1}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_64
    :goto_64
    return-void

    :cond_65
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-instance v1, Lcc/j;

    invoke-direct {v1, v0, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v1, p0, Lsh/p3;->r:Lcc/j;

    return-void
.end method

.method public static g(Lsh/p3;ZI)Z
    .registers 18

    and-int/lit8 v1, p2, 0x1

    const/4 v2, 0x2

    if-eqz v1, :cond_9

    const v1, 0x7fffffff

    goto :goto_a

    :cond_9
    const/4 v1, 0x2

    :goto_a
    and-int/lit8 v3, p2, 0x2

    const/4 v4, 0x0

    if-eqz v3, :cond_11

    const/4 v3, 0x0

    goto :goto_13

    :cond_11
    move/from16 v3, p1

    :goto_13
    const/4 v5, 0x4

    and-int/lit8 v6, p2, 0x4

    const/4 v7, 0x1

    if-eqz v6, :cond_1b

    const/4 v6, 0x0

    goto :goto_1c

    :cond_1b
    const/4 v6, 0x1

    :goto_1c
    iget-object v8, p0, Lsh/p3;->q:Lsh/k3;

    iget-object v9, v8, Lsh/k3;->b:Lsh/p3;

    iget-boolean v10, v8, Lsh/k3;->j:Z

    const/16 v11, 0xd

    const/16 v12, 0x11

    const/4 v13, 0x3

    if-nez v10, :cond_2b

    goto/16 :goto_b1

    :cond_2b
    iget v10, v8, Lsh/k3;->g:I

    if-eq v10, v7, :cond_93

    const/4 v14, 0x0

    if-eq v10, v2, :cond_6f

    if-eq v10, v5, :cond_36

    goto/16 :goto_b1

    :cond_36
    iput v13, v8, Lsh/k3;->g:I

    invoke-virtual {v8}, Lsh/k3;->a()V

    iget-object v0, v8, Lsh/k3;->f:Ljava/lang/Object;

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmh/p;

    if-eqz v0, :cond_6e

    invoke-virtual {v0}, Lmh/p;->k()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0}, Lmh/p;->h()Ljava/lang/Object;

    move-result-object v2

    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v5, Lag/g0;->a:J

    add-long/2addr v3, v5

    iput-wide v3, v8, Lsh/k3;->w:J

    invoke-virtual {v0, v1}, Lmh/p;->i(Ljava/util/List;)V

    invoke-virtual {v0, v2, v14}, Lmh/p;->f(Ljava/lang/Object;Loh/d4$h;)Ljava/lang/Object;

    iget-object v1, v9, Lsh/p3;->g:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    if-eqz v1, :cond_6b

    const/16 v3, 0xe

    invoke-static {v1, v2, v14, v3}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->b(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;Ljava/lang/Object;Lpc/a;I)V

    :cond_6b
    invoke-virtual {v0}, Lmh/p;->e()V

    :cond_6e
    return v7

    :cond_6f
    iget-object v5, v9, Lsh/p3;->n:Lcc/j;

    iget-object v5, v5, Lcc/j;->a:Ljava/lang/Object;

    check-cast v5, Lng/c;

    iget-object v9, v8, Lsh/k3;->f:Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v9, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmh/p;

    if-eqz v2, :cond_87

    invoke-virtual {v2}, Lmh/p;->h()Ljava/lang/Object;

    move-result-object v14

    :cond_87
    if-eqz v5, :cond_b1

    instance-of v2, v14, Lng/e;

    if-eqz v2, :cond_b1

    iget-object v2, v8, Lsh/k3;->i:Ljava/util/HashMap;

    invoke-virtual {v2, v5, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_b1

    :cond_93
    if-nez v3, :cond_b1

    iget-boolean v2, v9, Lsh/p3;->c:Z

    if-nez v2, :cond_a1

    sget-object v2, Lkg/g3;->W0:Lkg/g3;

    invoke-virtual {v2, v7}, Lkg/g3;->l(Z)Z

    move-result v2

    if-nez v2, :cond_b1

    :cond_a1
    iget-object v0, v9, Lsh/p3;->a:Landroid/app/Activity;

    new-instance v1, Lah/f0;

    invoke-direct {v1, v9, v12}, Lah/f0;-><init>(Ljava/lang/Object;I)V

    new-instance v2, Lah/u3;

    invoke-direct {v2, v9, v11}, Lah/u3;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0, v1, v2, v7}, Lsh/f2;->a(Landroid/app/Activity;Lpc/a;Lah/u3;Z)V

    return v7

    :cond_b1
    :goto_b1
    iget-object v2, p0, Lsh/p3;->n:Lcc/j;

    move v5, v3

    iget-object v3, v2, Lcc/j;->b:Ljava/lang/Object;

    iget-object v2, v2, Lcc/j;->a:Ljava/lang/Object;

    if-eqz v3, :cond_c8

    if-lt v1, v13, :cond_106

    move-object v1, v2

    check-cast v1, Lng/c;

    const/4 v4, 0x0

    const/16 v5, 0x1a

    const/4 v2, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lsh/p3;->h(Lsh/p3;Lng/c;Lng/e;Ljava/lang/Object;Lsh/n3;I)V

    return v7

    :cond_c8
    if-eqz v2, :cond_e6

    iget-object v1, p0, Lsh/p3;->i:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_e6

    iget-object v1, p0, Lsh/p3;->n:Lcc/j;

    iget-object v3, v1, Lcc/j;->a:Ljava/lang/Object;

    const/4 v4, 0x0

    const/16 v5, 0x1b

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lsh/p3;->h(Lsh/p3;Lng/c;Lng/e;Ljava/lang/Object;Lsh/n3;I)V

    return v7

    :cond_e6
    if-nez v5, :cond_106

    iget-boolean v1, p0, Lsh/p3;->c:Z

    if-nez v1, :cond_f6

    if-eqz v6, :cond_106

    sget-object v1, Lkg/g3;->W0:Lkg/g3;

    invoke-virtual {v1, v7}, Lkg/g3;->l(Z)Z

    move-result v1

    if-nez v1, :cond_106

    :cond_f6
    iget-object v1, p0, Lsh/p3;->a:Landroid/app/Activity;

    new-instance v2, Lah/f0;

    invoke-direct {v2, p0, v12}, Lah/f0;-><init>(Ljava/lang/Object;I)V

    new-instance v3, Lah/u3;

    invoke-direct {v3, p0, v11}, Lah/u3;-><init>(Ljava/lang/Object;I)V

    invoke-static {v1, v2, v3, v7}, Lsh/f2;->a(Landroid/app/Activity;Lpc/a;Lah/u3;Z)V

    return v7

    :cond_106
    return v4
.end method

.method public static h(Lsh/p3;Lng/c;Lng/e;Ljava/lang/Object;Lsh/n3;I)V
    .registers 16

    and-int/lit8 v0, p5, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    move-object v5, v1

    goto :goto_8

    :cond_7
    move-object v5, p1

    :goto_8
    and-int/lit8 p1, p5, 0x2

    if-eqz p1, :cond_e

    move-object v4, v1

    goto :goto_f

    :cond_e
    move-object v4, p2

    :goto_f
    and-int/lit8 p1, p5, 0x4

    if-eqz p1, :cond_15

    move-object v8, v1

    goto :goto_16

    :cond_15
    move-object v8, p3

    :goto_16
    and-int/lit8 p1, p5, 0x8

    if-eqz p1, :cond_1d

    const/4 p1, 0x1

    const/4 v6, 0x1

    goto :goto_1f

    :cond_1d
    const/4 p1, 0x0

    const/4 v6, 0x0

    :goto_1f
    const/16 p1, 0x10

    and-int/lit8 p2, p5, 0x10

    if-eqz p2, :cond_27

    move-object v9, v1

    goto :goto_28

    :cond_27
    move-object v9, p4

    :goto_28
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p2, p0, Lsh/p3;->a:Landroid/app/Activity;

    sget-object p3, Lag/g0;->c:Lcc/n;

    iget-wide p3, p0, Lsh/p3;->o:J

    const/16 p5, 0x3e8

    int-to-long v0, p5

    add-long/2addr p3, v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    cmp-long p5, p3, v0

    if-gez p5, :cond_65

    sget-object p3, Lng/b;->a:Lcc/n;

    new-instance p3, Ljh/e;

    const/4 p4, 0x6

    invoke-direct {p3, p0, p4}, Ljh/e;-><init>(Ljava/lang/Object;I)V

    new-instance p4, Ldh/h;

    invoke-direct {p4, p0, p1}, Ldh/h;-><init>(Ljava/lang/Object;I)V

    const/4 p1, 0x4

    invoke-static {p1, p2, v5, p4, p3}, Lng/b;->a(ILandroid/app/Activity;Lng/c;Lpc/a;Lpc/l;)Z

    move-result p1

    if-eqz p1, :cond_55

    goto :goto_65

    :cond_55
    new-instance v7, Lsh/x;

    invoke-direct {v7, p2}, Lsh/x;-><init>(Landroid/app/Activity;)V

    sget-object p1, Lah/e2;->a:Lah/e2;

    new-instance v2, Lsh/m3;

    move-object v3, p0

    invoke-direct/range {v2 .. v9}, Lsh/m3;-><init>(Lsh/p3;Lng/e;Lng/c;ZLsh/x;Ljava/lang/Object;Lpc/l;)V

    invoke-static {p1, v2}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    :cond_65
    :goto_65
    return-void
.end method


# virtual methods
.method public final c()V
    .registers 7

    iget-object v0, p0, Lsh/p3;->g:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    if-nez v0, :cond_5

    return-void

    :cond_5
    sget-object v1, Lag/g0;->c:Lcc/n;

    const/16 v1, 0x3c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    long-to-double v3, v3

    mul-double v1, v1, v3

    double-to-long v1, v1

    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    new-instance v0, Lsh/p3$m;

    invoke-direct {v0, v3, p0}, Lsh/p3$m;-><init>(Ljava/lang/ref/WeakReference;Lsh/p3;)V

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-gtz v5, :cond_33

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_33
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final d()Ljava/util/ArrayList;
    .registers 4

    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    const/4 v2, 0x7

    invoke-static {v1, v2}, Lah/i0;->j(Lah/i0;I)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-boolean v1, p0, Lsh/p3;->c:Z

    if-nez v1, :cond_22

    sget-object v1, Lkg/g3;->W0:Lkg/g3;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lkg/g3;->l(Z)Z

    move-result v1

    if-nez v1, :cond_21

    goto :goto_22

    :cond_21
    return-object v0

    :cond_22
    :goto_22
    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    return-object v0
.end method

.method public final e(Lng/c;)Ljava/util/ArrayList;
    .registers 6

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x64

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iget-object v1, p0, Lsh/p3;->i:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_23

    iget-object v1, p0, Lsh/p3;->q:Lsh/k3;

    iget-boolean v2, v1, Lsh/k3;->j:Z

    if-nez v2, :cond_23

    iget-boolean v1, v1, Lsh/k3;->k:Z

    if-nez v1, :cond_23

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_23
    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    const/4 v2, 0x0

    const/16 v3, 0x3e

    invoke-static {v1, p1, v2, v3}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/util/Collection;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method public final f(Lng/e;)Ljava/util/List;
    .registers 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lng/e;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p1

    sget-object v0, Ldc/u;->a:Ldc/u;

    move-object/from16 v9, p0

    iget-object v2, v9, Lsh/p3;->q:Lsh/k3;

    const/4 v10, 0x0

    if-nez v1, :cond_15

    iget-boolean v1, v2, Lsh/k3;->j:Z

    if-eqz v1, :cond_10

    return-object v0

    :cond_10
    invoke-static {v10}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_15
    new-instance v11, Ljava/util/ArrayList;

    const/16 v3, 0x64

    invoke-direct {v11, v3}, Ljava/util/ArrayList;-><init>(I)V

    iget-boolean v2, v2, Lsh/k3;->j:Z

    if-nez v2, :cond_23

    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_23
    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object v2, v0

    sget-object v0, Lah/e2;->f:Lah/v0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v12, 0x1

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const-string v3, "ext"

    invoke-virtual {v1, v3}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_40

    move-object v0, v2

    move-object/from16 v20, v11

    goto/16 :goto_159

    :cond_40
    invoke-virtual {v1}, Lng/e;->p()J

    move-result-wide v2

    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v4, v6

    const/4 v6, 0x7

    invoke-static {v6, v4, v5}, Landroidx/appcompat/app/q;->b(IJ)J

    move-result-wide v4

    const/4 v6, 0x0

    const/16 v8, 0x8

    const/4 v7, 0x1

    invoke-static/range {v0 .. v8}, Lah/v0;->j(Lah/v0;Lng/e;JJIZI)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v6, Ljava/util/ArrayList;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_69
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_7e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lfg/c;

    new-instance v8, Lng/h;

    invoke-direct {v8, v7}, Lng/h;-><init>(Lfg/c;)V

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_69

    :cond_7e
    invoke-static {v13}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v7

    new-instance v0, Ljava/util/ArrayList;

    sub-long/2addr v4, v2

    div-long/2addr v4, v7

    long-to-int v5, v4

    invoke-direct {v0, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {v6}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lng/h;

    if-eqz v4, :cond_9b

    invoke-virtual {v4}, Lng/h;->u()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    goto :goto_9c

    :cond_9b
    move-object v4, v10

    :goto_9c
    sget-object v5, Lkg/f3;->n0:Lcg/z;

    invoke-virtual {v5}, Lcg/z;->a()Z

    move-result v5

    const v15, 0x7f1303a2

    if-eqz v5, :cond_f3

    if-eqz v4, :cond_f3

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v16

    invoke-static {v13}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v18

    add-long v18, v18, v2

    cmp-long v5, v16, v18

    if-lez v5, :cond_f3

    sget-object v5, Lkg/g3;->v3:Lkg/g3;

    invoke-virtual {v5, v12}, Lkg/g3;->l(Z)Z

    move-result v5

    if-eqz v5, :cond_f3

    move-wide/from16 v16, v2

    :goto_c1
    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v18

    cmp-long v5, v16, v18

    if-gez v5, :cond_f3

    new-instance v5, Lng/h;

    sget-object v13, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v13

    invoke-virtual {v13, v15}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v13

    const-wide/16 v18, 0x3e8

    move-object/from16 v20, v11

    div-long v10, v16, v18

    long-to-int v11, v10

    add-long v16, v16, v7

    div-long v14, v16, v18

    long-to-int v15, v14

    iget-object v14, v1, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v5, v11, v13, v15, v14}, Lng/h;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    const/4 v10, 0x6

    iput v10, v5, Lng/h;->g:I

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v11, v20

    const/4 v10, 0x0

    const v15, 0x7f1303a2

    goto :goto_c1

    :cond_f3
    move-object/from16 v20, v11

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_159

    sget-object v4, Lkg/f3;->n0:Lcg/z;

    invoke-virtual {v4}, Lcg/z;->a()Z

    move-result v4

    if-eqz v4, :cond_11c

    sget-object v4, Lkg/g3;->v3:Lkg/g3;

    invoke-virtual {v4, v12}, Lkg/g3;->l(Z)Z

    move-result v4

    if-eqz v4, :cond_11c

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f1303a2

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_11e

    :cond_11c
    const-string v4, " "

    :goto_11e
    const/16 v5, 0x3e8

    int-to-long v5, v5

    div-long v13, v7, v5

    long-to-int v11, v13

    sget-object v13, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    sget-wide v15, Lag/g0;->a:J

    add-long/2addr v13, v15

    div-long/2addr v2, v7

    long-to-int v3, v2

    div-long/2addr v13, v7

    long-to-int v2, v13

    add-int/2addr v2, v12

    if-gt v3, v2, :cond_159

    :goto_134
    mul-int v7, v3, v11

    sget-object v8, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    sget-wide v14, Lag/g0;->a:J

    add-long/2addr v12, v14

    div-long/2addr v12, v5

    long-to-int v8, v12

    if-gt v7, v8, :cond_153

    new-instance v8, Lng/h;

    add-int v12, v7, v11

    iget-object v13, v1, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v8, v7, v4, v12, v13}, Lng/h;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    const/4 v10, 0x6

    iput v10, v8, Lng/h;->g:I

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_154

    :cond_153
    const/4 v10, 0x6

    :goto_154
    if-eq v3, v2, :cond_159

    add-int/lit8 v3, v3, 0x1

    goto :goto_134

    :cond_159
    :goto_159
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v3, 0x0

    :goto_16c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1a5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lng/h;

    invoke-virtual {v4}, Lng/h;->u()J

    move-result-wide v5

    invoke-static {v5, v6}, Lvh/j1;->l(J)Ljava/lang/String;

    move-result-object v5

    if-eqz v3, :cond_187

    iget-object v6, v3, Lcc/j;->b:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    goto :goto_188

    :cond_187
    const/4 v6, 0x0

    :goto_188
    invoke-static {v5, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1a1

    new-instance v3, Lcc/j;

    invoke-virtual {v4}, Lng/h;->u()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-direct {v3, v6, v5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1a1
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_16c

    :cond_1a5
    sget-boolean v0, Lkg/a;->a:Z

    move-object/from16 v0, v20

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method public final i(Ljava/lang/Object;)Z
    .registers 10

    instance-of v0, p1, Lng/c;

    const/4 v1, 0x1

    if-eqz v0, :cond_26

    move-object v0, p1

    check-cast v0, Lng/c;

    new-instance v2, Lah/z3;

    const/16 v3, 0xb

    invoke-direct {v2, v3, p0, p1}, Lah/z3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v3, Lag/j;

    const/4 v4, 0x3

    invoke-direct {v3, v4, p0, p1}, Lag/j;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iget-object p1, p0, Lsh/p3;->a:Landroid/app/Activity;

    invoke-static {v0, p1, v2, v3}, Loh/u;->b(Lng/c;Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    iput-wide v2, p0, Lsh/p3;->o:J

    return v1

    :cond_26
    instance-of v0, p1, Lng/e;

    if-eqz v0, :cond_4d

    move-object v2, p1

    check-cast v2, Lng/e;

    new-instance v4, Lah/v;

    const/4 v0, 0x6

    invoke-direct {v4, v0, p0, p1}, Lah/v;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v5, Lmg/s;

    const/4 v0, 0x5

    invoke-direct {v5, v0, p0, p1}, Lmg/s;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const/4 v6, 0x0

    const/16 v7, 0x10

    iget-object v3, p0, Lsh/p3;->a:Landroid/app/Activity;

    invoke-static/range {v2 .. v7}, Loh/c1;->b(Lng/e;Landroid/app/Activity;Lah/v;Lmg/s;Loh/n2;I)V

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    iput-wide v2, p0, Lsh/p3;->o:J

    return v1

    :cond_4d
    const/4 p1, 0x0

    return p1
.end method

.method public final j(Lcc/j;)V
    .registers 28
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcc/j<",
            "Ljava/lang/Long;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v4, v0, Lsh/p3;->q:Lsh/k3;

    iget-object v5, v4, Lsh/k3;->f:Ljava/lang/Object;

    iget v4, v4, Lsh/k3;->g:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lmh/p;

    if-eqz v4, :cond_20

    invoke-virtual {v4}, Lmh/p;->k()Ljava/util/List;

    move-result-object v4

    goto :goto_22

    :cond_20
    sget-object v4, Ldc/u;->a:Ldc/u;

    :goto_22
    check-cast v4, Ljava/lang/Iterable;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2d
    :goto_2d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    instance-of v7, v6, Lcc/j;

    if-eqz v7, :cond_2d

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2d

    :cond_3f
    invoke-static {v5}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    if-le v5, v2, :cond_17f

    new-instance v6, Lsh/h;

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v7, 0x7f130433

    invoke-virtual {v5, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x6

    const/4 v8, 0x0

    invoke-direct {v6, v5, v8, v7}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iget-object v5, v0, Lsh/p3;->n:Lcc/j;

    iget-object v5, v5, Lcc/j;->b:Ljava/lang/Object;

    check-cast v5, Lng/e;

    if-eqz v5, :cond_6a

    invoke-virtual {v5}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v5

    goto :goto_6b

    :cond_6a
    move-object v5, v8

    :goto_6b
    const/4 v7, 0x2

    invoke-static {v6, v5, v8, v7}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    sget-object v5, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sget-wide v9, Lag/g0;->a:J

    add-long/2addr v7, v9

    invoke-static {v3}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v9

    sub-long/2addr v7, v9

    invoke-static {v7, v8}, Lvh/j1;->l(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sget-wide v9, Lag/g0;->a:J

    add-long/2addr v7, v9

    invoke-static {v7, v8}, Lvh/j1;->l(J)Ljava/lang/String;

    move-result-object v7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sget-wide v10, Lag/g0;->a:J

    add-long/2addr v8, v10

    invoke-static {v3}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v10

    add-long/2addr v10, v8

    invoke-static {v10, v11}, Lvh/j1;->l(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v8, -0x1

    :goto_a1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_17a

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcc/j;

    iget-object v10, v9, Lcc/j;->b:Ljava/lang/Object;

    move-object v11, v10

    check-cast v11, Ljava/lang/String;

    invoke-static {v11, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_c6

    sget-object v11, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v11

    const v12, 0x7f130536

    invoke-virtual {v11, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    goto :goto_f1

    :cond_c6
    invoke-static {v11, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_da

    sget-object v11, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v11

    const v12, 0x7f1304fa

    invoke-virtual {v11, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    goto :goto_f1

    :cond_da
    invoke-static {v11, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_ee

    sget-object v11, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v11

    const v12, 0x7f1304fc

    invoke-virtual {v11, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    goto :goto_f1

    :cond_ee
    move-object v11, v10

    check-cast v11, Ljava/lang/String;

    :goto_f1
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_118

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v13, 0x0

    invoke-virtual {v11, v13}, Ljava/lang/String;->charAt(I)C

    move-result v13

    invoke-static {v13}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v14

    if-eqz v14, :cond_110

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v14

    invoke-static {v13, v14}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    goto :goto_114

    :cond_110
    invoke-static {v13}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v13

    :goto_114
    invoke-static {v12, v13, v11, v2}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v11

    :cond_118
    if-eqz v1, :cond_120

    iget-object v12, v1, Lcc/j;->b:Ljava/lang/Object;

    check-cast v12, Ljava/lang/String;

    if-nez v12, :cond_121

    :cond_120
    move-object v12, v7

    :cond_121
    invoke-static {v10, v12}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v18

    if-gez v8, :cond_132

    invoke-static {v7, v10}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_132

    const/16 v8, 0x7f2

    const/16 v24, 0x1

    goto :goto_141

    :cond_132
    if-gez v8, :cond_13b

    const/16 v10, 0x2d9

    move/from16 v24, v8

    const/16 v8, 0x2d9

    goto :goto_141

    :cond_13b
    const/16 v10, 0x68c

    move/from16 v24, v8

    const/16 v8, 0x68c

    :goto_141
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    new-instance v8, Lah/x0;

    const/4 v10, 0x4

    invoke-direct {v8, v10, v0, v9}, Lah/x0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v23, 0xf7be

    move-object/from16 v22, v8

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v12, v7

    move-object v7, v11

    const/4 v11, 0x0

    move-object v14, v12

    const/4 v12, 0x0

    move-object v15, v14

    const/4 v14, 0x0

    move-object/from16 v16, v15

    const/4 v15, 0x0

    move-object/from16 v17, v16

    const/16 v16, 0x0

    move-object/from16 v19, v17

    const/16 v17, 0x0

    move-object/from16 v20, v19

    const/16 v19, 0x0

    move-object/from16 v21, v20

    const/16 v20, 0x0

    move-object/from16 v25, v21

    const/16 v21, 0x0

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move/from16 v8, v24

    move-object/from16 v7, v25

    goto/16 :goto_a1

    :cond_17a
    iget-object v1, v0, Lsh/p3;->a:Landroid/app/Activity;

    invoke-virtual {v6, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    :cond_17f
    return-void
.end method

.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 24

    move-object/from16 v0, p0

    move/from16 v1, p2

    invoke-virtual/range {p3 .. p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v2

    const/4 v3, 0x0

    const/4 v6, 0x1

    if-ne v2, v6, :cond_e

    const/4 v2, 0x1

    goto :goto_f

    :cond_e
    const/4 v2, 0x0

    :goto_f
    invoke-virtual/range {p3 .. p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v4

    const/4 v5, 0x4

    const/16 v7, 0x16

    const/16 v8, 0x15

    iget-object v9, v0, Lsh/p3;->a:Landroid/app/Activity;

    const/16 v10, 0x11

    const/4 v11, 0x7

    iget-object v12, v0, Lsh/p3;->q:Lsh/k3;

    const/4 v13, 0x0

    if-eqz v4, :cond_12f

    if-eq v4, v6, :cond_26

    goto/16 :goto_27c

    :cond_26
    if-gt v11, v1, :cond_4e

    if-ge v1, v10, :cond_4e

    sget-object v2, Lkg/g3;->P:Lkg/g3;

    invoke-virtual {v2, v6}, Lkg/g3;->l(Z)Z

    move-result v2

    if-nez v2, :cond_27c

    invoke-virtual/range {p3 .. p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v2

    if-nez v2, :cond_27c

    iget-object v2, v0, Lsh/p3;->n:Lcc/j;

    iget-object v2, v2, Lcc/j;->a:Ljava/lang/Object;

    check-cast v2, Lng/c;

    if-nez v2, :cond_42

    iget-object v2, v12, Lsh/k3;->u:Lng/c;

    :cond_42
    new-instance v3, Lsh/m;

    sub-int/2addr v1, v11

    new-instance v4, Lag/e;

    invoke-direct {v4, v5, v0, v2}, Lag/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-direct {v3, v9, v2, v1, v4}, Lsh/m;-><init>(Landroid/app/Activity;Lng/c;ILpc/l;)V

    return v6

    :cond_4e
    if-ne v1, v8, :cond_60

    iget-boolean v1, v12, Lsh/k3;->k:Z

    if-eqz v1, :cond_27c

    iget-object v1, v0, Lsh/p3;->n:Lcc/j;

    iget-object v2, v1, Lcc/j;->a:Ljava/lang/Object;

    if-eqz v2, :cond_27c

    iget-object v1, v1, Lcc/j;->b:Ljava/lang/Object;

    if-nez v1, :cond_27c

    goto/16 :goto_2a4

    :cond_60
    if-ne v1, v7, :cond_27c

    sget-object v1, Lag/g0;->c:Lcc/n;

    iget-wide v1, v0, Lsh/p3;->u:J

    const/16 v4, 0x3e8

    int-to-long v7, v4

    add-long/2addr v1, v7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sget-wide v9, Lag/g0;->a:J

    add-long/2addr v7, v9

    cmp-long v4, v1, v7

    if-gez v4, :cond_77

    goto/16 :goto_2a4

    :cond_77
    iget-boolean v1, v12, Lsh/k3;->k:Z

    if-eqz v1, :cond_87

    iget-object v1, v0, Lsh/p3;->n:Lcc/j;

    iget-object v2, v1, Lcc/j;->a:Ljava/lang/Object;

    if-eqz v2, :cond_87

    iget-object v1, v1, Lcc/j;->b:Ljava/lang/Object;

    if-nez v1, :cond_87

    goto/16 :goto_2a4

    :cond_87
    iget-wide v1, v0, Lsh/p3;->t:J

    const/16 v4, 0x64

    int-to-long v7, v4

    add-long/2addr v1, v7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sget-wide v9, Lag/g0;->a:J

    add-long/2addr v7, v9

    cmp-long v4, v1, v7

    if-gez v4, :cond_27c

    iget-boolean v1, v12, Lsh/k3;->l:Z

    if-nez v1, :cond_27c

    sget-object v1, Lkg/g3;->p1:Lkg/g3;

    invoke-virtual {v1, v6}, Lkg/g3;->l(Z)Z

    move-result v1

    if-eqz v1, :cond_a6

    goto/16 :goto_27c

    :cond_a6
    invoke-virtual {v12}, Lsh/k3;->e()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lng/c;

    if-eqz v2, :cond_b9

    check-cast v1, Lng/c;

    const/4 v4, 0x0

    const/16 v5, 0x1e

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lsh/p3;->h(Lsh/p3;Lng/c;Lng/e;Ljava/lang/Object;Lsh/n3;I)V

    return v6

    :cond_b9
    instance-of v2, v1, Lng/e;

    if-eqz v2, :cond_de

    iget-object v2, v0, Lsh/p3;->n:Lcc/j;

    iget-object v2, v2, Lcc/j;->a:Ljava/lang/Object;

    check-cast v2, Lng/c;

    move-object v8, v1

    check-cast v8, Lng/e;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lah/e2;->e:Lah/i0;

    const-wide/16 v10, 0x0

    const/4 v12, 0x6

    const/4 v9, 0x0

    invoke-static/range {v7 .. v12}, Lah/i0;->u(Lah/i0;Lng/e;ZJI)Lng/h;

    move-result-object v3

    const/4 v4, 0x0

    const/16 v5, 0x18

    move-object v1, v2

    move-object v2, v8

    invoke-static/range {v0 .. v5}, Lsh/p3;->h(Lsh/p3;Lng/c;Lng/e;Ljava/lang/Object;Lsh/n3;I)V

    return v6

    :cond_de
    instance-of v2, v1, Lcc/j;

    if-nez v2, :cond_e6

    instance-of v1, v1, Lng/h;

    if-eqz v1, :cond_27c

    :cond_e6
    iget-boolean v1, v12, Lsh/k3;->j:Z

    if-eqz v1, :cond_12b

    if-eqz v1, :cond_2a4

    iget v1, v12, Lsh/k3;->g:I

    if-ne v1, v5, :cond_f2

    goto/16 :goto_2a4

    :cond_f2
    iput v5, v12, Lsh/k3;->g:I

    invoke-virtual {v12}, Lsh/k3;->a()V

    iget-object v1, v12, Lsh/k3;->f:Ljava/lang/Object;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmh/p;

    if-eqz v1, :cond_2a4

    invoke-virtual {v1}, Lmh/p;->k()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1}, Lmh/p;->h()Ljava/lang/Object;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v4, v7

    iput-wide v4, v12, Lsh/k3;->w:J

    invoke-virtual {v1, v2}, Lmh/p;->i(Ljava/util/List;)V

    invoke-virtual {v1, v3, v13}, Lmh/p;->f(Ljava/lang/Object;Loh/d4$h;)Ljava/lang/Object;

    iget-object v2, v12, Lsh/k3;->b:Lsh/p3;

    iget-object v2, v2, Lsh/p3;->g:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    if-eqz v2, :cond_127

    const/16 v4, 0xe

    invoke-static {v2, v3, v13, v4}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->b(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;Ljava/lang/Object;Lpc/a;I)V

    :cond_127
    invoke-virtual {v1}, Lmh/p;->e()V

    return v6

    :cond_12b
    invoke-virtual {v0, v13}, Lsh/p3;->j(Lcc/j;)V

    return v6

    :cond_12f
    if-ne v1, v8, :cond_159

    iget-boolean v1, v12, Lsh/k3;->k:Z

    if-eqz v1, :cond_143

    iget-object v1, v0, Lsh/p3;->n:Lcc/j;

    iget-object v2, v1, Lcc/j;->a:Ljava/lang/Object;

    if-eqz v2, :cond_143

    iget-object v1, v1, Lcc/j;->b:Ljava/lang/Object;

    if-nez v1, :cond_143

    invoke-virtual {v12, v3}, Lsh/k3;->b(Z)V

    return v6

    :cond_143
    iget-boolean v1, v12, Lsh/k3;->l:Z

    if-nez v1, :cond_27c

    sget-object v1, Lkg/g3;->p1:Lkg/g3;

    invoke-virtual {v1, v6}, Lkg/g3;->l(Z)Z

    move-result v1

    if-eqz v1, :cond_151

    goto/16 :goto_27c

    :cond_151
    invoke-static {v0, v3, v6}, Lsh/p3;->g(Lsh/p3;ZI)Z

    move-result v1

    if-eqz v1, :cond_27c

    goto/16 :goto_2a4

    :cond_159
    if-ne v1, v7, :cond_1fc

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v4, v7

    iput-wide v4, v0, Lsh/p3;->u:J

    if-eqz v2, :cond_1dc

    invoke-virtual {v12}, Lsh/k3;->e()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lng/h;

    if-eqz v2, :cond_17d

    move-object v2, v1

    check-cast v2, Lng/h;

    invoke-virtual {v2}, Lng/h;->A()Lfg/c;

    move-result-object v2

    new-instance v13, Lcc/j;

    invoke-direct {v13, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_1c2

    :cond_17d
    instance-of v2, v1, Lfg/c;

    if-eqz v2, :cond_187

    new-instance v13, Lcc/j;

    invoke-direct {v13, v1, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_1c2

    :cond_187
    instance-of v2, v1, Lng/e;

    if-eqz v2, :cond_1b4

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v14, Lah/e2;->e:Lah/i0;

    move-object v15, v1

    check-cast v15, Lng/e;

    const-wide/16 v17, 0x0

    const/16 v19, 0x6

    const/16 v16, 0x0

    invoke-static/range {v14 .. v19}, Lah/i0;->u(Lah/i0;Lng/e;ZJI)Lng/h;

    move-result-object v2

    invoke-virtual {v2}, Lng/h;->x()Z

    move-result v4

    if-nez v4, :cond_1a6

    goto :goto_1a7

    :cond_1a6
    move-object v2, v13

    :goto_1a7
    if-eqz v2, :cond_1ad

    invoke-virtual {v2}, Lng/h;->A()Lfg/c;

    move-result-object v13

    :cond_1ad
    new-instance v2, Lcc/j;

    invoke-direct {v2, v1, v13}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v13, v2

    goto :goto_1c2

    :cond_1b4
    instance-of v2, v1, Ljh/j;

    if-eqz v2, :cond_1c2

    move-object v2, v1

    check-cast v2, Ljh/j;

    iget-object v2, v2, Ljh/j;->c:Lfg/c;

    new-instance v13, Lcc/j;

    invoke-direct {v13, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_1c2
    :goto_1c2
    if-eqz v13, :cond_27c

    iget-object v1, v13, Lcc/j;->a:Ljava/lang/Object;

    iget-object v2, v13, Lcc/j;->b:Ljava/lang/Object;

    check-cast v2, Lfg/c;

    new-instance v4, Lsh/n;

    invoke-direct {v4, v1, v2, v3}, Lsh/n;-><init>(Ljava/lang/Object;Lfg/c;Z)V

    invoke-virtual {v4, v9}, Lsh/n;->m(Landroid/app/Activity;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v3, Lag/g0;->a:J

    add-long/2addr v1, v3

    iput-wide v1, v0, Lsh/p3;->t:J

    return v6

    :cond_1dc
    iget-boolean v1, v12, Lsh/k3;->k:Z

    if-eqz v1, :cond_1ee

    iget-object v1, v0, Lsh/p3;->n:Lcc/j;

    iget-object v2, v1, Lcc/j;->a:Ljava/lang/Object;

    if-eqz v2, :cond_1ee

    iget-object v1, v1, Lcc/j;->b:Ljava/lang/Object;

    if-nez v1, :cond_1ee

    invoke-virtual {v12, v6}, Lsh/k3;->b(Z)V

    return v6

    :cond_1ee
    iget-boolean v1, v12, Lsh/k3;->l:Z

    if-nez v1, :cond_27c

    sget-object v1, Lkg/g3;->p1:Lkg/g3;

    invoke-virtual {v1, v6}, Lkg/g3;->l(Z)Z

    move-result v1

    if-nez v1, :cond_27c

    goto/16 :goto_2a4

    :cond_1fc
    sget-object v4, Lvh/k0;->c:Ljava/util/Set;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v4, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_221

    iget-boolean v1, v0, Lsh/p3;->c:Z

    if-nez v1, :cond_212

    const/4 v1, 0x5

    invoke-static {v0, v6, v1}, Lsh/p3;->g(Lsh/p3;ZI)Z

    move-result v1

    return v1

    :cond_212
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->isInTouchMode()Z

    move-result v1

    if-nez v1, :cond_27c

    iget-boolean v1, v12, Lsh/k3;->l:Z

    if-eqz v1, :cond_27c

    invoke-static {v0, v6, v5}, Lsh/p3;->g(Lsh/p3;ZI)Z

    move-result v1

    return v1

    :cond_221
    const/16 v4, 0x5c

    if-eq v1, v4, :cond_291

    const/16 v4, 0xa6

    if-eq v1, v4, :cond_291

    const/16 v4, 0x113

    if-eq v1, v4, :cond_291

    const/16 v4, 0x59

    if-eq v1, v4, :cond_291

    const/16 v4, 0x58

    if-ne v1, v4, :cond_236

    goto :goto_291

    :cond_236
    const/16 v4, 0x5d

    if-eq v1, v4, :cond_27d

    const/16 v4, 0xa7

    if-eq v1, v4, :cond_27d

    const/16 v4, 0x112

    if-eq v1, v4, :cond_27d

    const/16 v4, 0x5a

    if-eq v1, v4, :cond_27d

    const/16 v4, 0x57

    if-ne v1, v4, :cond_24b

    goto :goto_27d

    :cond_24b
    if-gt v11, v1, :cond_258

    if-ge v1, v10, :cond_258

    sget-object v1, Lkg/g3;->P:Lkg/g3;

    invoke-virtual {v1, v6}, Lkg/g3;->l(Z)Z

    move-result v1

    if-nez v1, :cond_27c

    goto :goto_2a4

    :cond_258
    sget-object v4, Lvh/k0;->a:Ljava/util/Set;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_26f

    if-eqz v2, :cond_27c

    invoke-virtual {v12}, Lsh/k3;->e()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Lsh/p3;->i(Ljava/lang/Object;)Z

    move-result v1

    return v1

    :cond_26f
    const/16 v2, 0x52

    if-ne v1, v2, :cond_27c

    invoke-virtual {v12}, Lsh/k3;->e()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Lsh/p3;->i(Ljava/lang/Object;)Z

    move-result v1

    return v1

    :cond_27c
    :goto_27c
    return v3

    :cond_27d
    :goto_27d
    iget-object v1, v12, Lsh/k3;->f:Ljava/lang/Object;

    iget v2, v12, Lsh/k3;->g:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmh/p;

    if-eqz v1, :cond_2a4

    invoke-virtual {v1}, Lmh/p;->b()V

    return v6

    :cond_291
    :goto_291
    iget-object v1, v12, Lsh/k3;->f:Ljava/lang/Object;

    iget v2, v12, Lsh/k3;->g:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmh/p;

    if-eqz v1, :cond_2a4

    invoke-virtual {v1}, Lmh/p;->c()V

    :cond_2a4
    :goto_2a4
    return v6
.end method

###### Class sh.p3.a (sh.p3$a)
.class public final Lsh/p3$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a()V
    .registers 1

    sget-object v0, Lsh/p3;->v:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    return-void
.end method

###### Class sh.p3.b (sh.p3$b)
.class public final Lsh/p3$b;
.super Lmh/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lmh/a<",
        "Lsh/p3$h;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic c:Lsh/p3;


# direct methods
.method public constructor <init>(Lsh/p3;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lsh/p3$b;->c:Lsh/p3;

    iget-object p1, p1, Lsh/p3;->q:Lsh/k3;

    iget p1, p1, Lsh/k3;->p:I

    new-instance v0, Log/t;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Log/t;-><init>(I)V

    invoke-direct {p0, p1, v0}, Lmh/a;-><init>(ILpc/l;)V

    return-void
.end method


# virtual methods
.method public final e(Landroidx/recyclerview/widget/RecyclerView$d0;Ljava/lang/Object;)V
    .registers 9

    check-cast p1, Lsh/p3$h;

    iget-object p2, p1, Lsh/p3$h;->b:Landroid/widget/TextView;

    iget-object v0, p0, Lsh/p3$b;->c:Lsh/p3;

    iget-object v1, v0, Lsh/p3;->n:Lcc/j;

    iget-object v2, v1, Lcc/j;->b:Ljava/lang/Object;

    iget-object v1, v1, Lcc/j;->a:Ljava/lang/Object;

    const-string v3, "/ "

    const/4 v4, 0x0

    if-eqz v2, :cond_26

    check-cast v1, Lng/c;

    if-eqz v1, :cond_18

    iget-object v1, v1, Lng/c;->b:Ljava/lang/String;

    goto :goto_19

    :cond_18
    move-object v1, v4

    :goto_19
    check-cast v2, Lng/e;

    invoke-virtual {v2}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v2

    const-string v5, " / "

    invoke-static {v3, v1, v5, v2}, La9/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_33

    :cond_26
    if-eqz v1, :cond_31

    check-cast v1, Lng/c;

    iget-object v1, v1, Lng/c;->b:Ljava/lang/String;

    invoke-static {v3, v1}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_33

    :cond_31
    const-string v1, ""

    :goto_33
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, ".. "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p2, v0, Lsh/p3;->q:Lsh/k3;

    iget-object v1, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    const/4 v2, 0x1

    invoke-virtual {p2, v1, v4, v2}, Lsh/k3;->f(Landroid/view/View;Ljava/lang/Object;Z)V

    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance p2, Loh/r2;

    const/4 v1, 0x5

    invoke-direct {p2, v0, v1}, Loh/r2;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

###### Class sh.p3.c (sh.p3$c)
.class public final Lsh/p3$c;
.super Lmh/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lmh/a<",
        "Lsh/p3$i;",
        "Lng/c;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic c:Lsh/p3;


# direct methods
.method public constructor <init>(Lsh/p3;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lsh/p3$c;->c:Lsh/p3;

    iget-object p1, p1, Lsh/p3;->q:Lsh/k3;

    iget p1, p1, Lsh/k3;->m:I

    new-instance v0, Lsh/t1;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lsh/t1;-><init>(I)V

    invoke-direct {p0, p1, v0}, Lmh/a;-><init>(ILpc/l;)V

    return-void
.end method


# virtual methods
.method public final e(Landroidx/recyclerview/widget/RecyclerView$d0;Ljava/lang/Object;)V
    .registers 31

    move-object/from16 v0, p1

    check-cast v0, Lsh/p3$i;

    move-object/from16 v1, p2

    check-cast v1, Lng/c;

    iget-object v2, v0, Lsh/p3$i;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    iget-object v3, v2, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->a:Landroid/widget/ImageView;

    invoke-virtual {v1}, Lng/c;->hashCode()I

    move-result v4

    iget v5, v2, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->c:I

    const/4 v6, 0x1

    if-eqz v5, :cond_19

    if-ne v5, v4, :cond_19

    goto/16 :goto_cd3

    :cond_19
    iput v4, v2, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->c:I

    invoke-virtual {v2}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->e()V

    iget-object v4, v1, Lng/c;->d:Ljava/lang/String;

    const/4 v5, 0x0

    if-eqz v4, :cond_51

    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    iget-object v4, v1, Lng/c;->d:Ljava/lang/String;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Ly2/a;->a(Landroid/content/Context;)Ly2/d;

    move-result-object v5

    new-instance v7, Lh3/g$a;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8}, Lh3/g$a;-><init>(Landroid/content/Context;)V

    iput-object v4, v7, Lh3/g$a;->c:Ljava/lang/Object;

    invoke-virtual {v7, v3}, Lh3/g$a;->d(Landroid/widget/ImageView;)V

    invoke-virtual {v7, v6}, Lh3/g$a;->b(Z)V

    new-instance v3, Lrh/a;

    invoke-direct {v3, v2, v1}, Lrh/a;-><init>(Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;Lng/c;)V

    iput-object v3, v7, Lh3/g$a;->e:Lh3/g$b;

    invoke-virtual {v7}, Lh3/g$a;->a()Lh3/g;

    move-result-object v2

    invoke-interface {v5, v2}, Ly2/d;->a(Lh3/g;)Lh3/d;

    goto/16 :goto_cd3

    :cond_51
    sget-object v4, Lkg/f3;->o0:Lcg/z;

    invoke-virtual {v4}, Lcg/z;->a()Z

    move-result v4

    if-eqz v4, :cond_cd0

    sget-object v4, Lvh/l;->a:Ljava/lang/Object;

    iget-object v4, v1, Lng/c;->b:Ljava/lang/String;

    sget-object v7, Lvh/l;->a:Ljava/lang/Object;

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ldc/l;->J([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v8

    const/16 v9, 0x2022

    invoke-static {v4, v9}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v10

    const/4 v11, 0x6

    if-eqz v10, :cond_7e

    new-array v10, v6, [C

    aput-char v9, v10, v5

    invoke-static {v4, v10, v11}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/util/Collection;

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_a9

    :cond_7e
    const/16 v9, 0x7c

    invoke-static {v4, v9}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v10

    if-eqz v10, :cond_94

    new-array v10, v6, [C

    aput-char v9, v10, v5

    invoke-static {v4, v10, v11}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/util/Collection;

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_a9

    :cond_94
    const/16 v9, 0x3a

    invoke-static {v4, v9}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v10

    if-eqz v10, :cond_a9

    new-array v10, v6, [C

    aput-char v9, v10, v5

    invoke-static {v4, v10, v11}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/util/Collection;

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_a9
    :goto_a9
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v9, 0x0

    const/4 v10, 0x0

    :cond_af
    const-string v11, "ar"

    const/4 v12, 0x0

    if-ge v10, v4, :cond_c8c

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    add-int/lit8 v10, v10, 0x1

    check-cast v13, Ljava/lang/String;

    invoke-static {v13}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v13

    sget-object v14, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v13, v14}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v14

    if-lez v14, :cond_af

    invoke-virtual {v13, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_d8

    const/4 v9, 0x1

    goto :goto_e3

    :cond_d8
    invoke-interface {v7, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    if-eqz v11, :cond_e3

    move-object v12, v11

    goto/16 :goto_c95

    :cond_e3
    :goto_e3
    invoke-virtual {v13}, Ljava/lang/String;->hashCode()I

    move-result v11

    const-string v14, "AL"

    const-string v15, "EE"

    const-string v16, "LV"

    const-string v17, "LT"

    const-string v18, "MK"

    const-string v19, "PL"

    const-string v20, "RU"

    const-string v21, "UA"

    const-string v22, "RS"

    const-string v23, "IQ"

    const-string v24, "AF"

    const-string v25, "GB"

    const-string v26, "BD"

    const-string v27, "IN"

    sparse-switch v11, :sswitch_data_d1a

    goto/16 :goto_c89

    :sswitch_108
    const-string v11, "philippines"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_112

    goto/16 :goto_c89

    :cond_112
    const-string v12, "PH"

    goto/16 :goto_c89

    :sswitch_116
    const-string v11, "malayalam"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_120

    goto/16 :goto_c89

    :cond_120
    move-object/from16 v12, v27

    goto/16 :goto_c89

    :sswitch_124
    const-string v11, "ireland"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_12e

    goto/16 :goto_c89

    :cond_12e
    const-string v12, "IE"

    goto/16 :goto_c89

    :sswitch_132
    const-string v11, "sierra leone"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_13c

    goto/16 :goto_c89

    :cond_13c
    const-string v12, "SL"

    goto/16 :goto_c89

    :sswitch_140
    const-string v11, "senegal"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_14a

    goto/16 :goto_c89

    :cond_14a
    const-string v12, "SN"

    goto/16 :goto_c89

    :sswitch_14e
    const-string v11, "nigeria"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_158

    goto/16 :goto_c89

    :cond_158
    const-string v12, "NG"

    goto/16 :goto_c89

    :sswitch_15c
    const-string v11, "united kingdom"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_166

    goto/16 :goto_c89

    :cond_166
    move-object/from16 v12, v25

    goto/16 :goto_c89

    :sswitch_16a
    const-string v11, "mauritius"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_174

    goto/16 :goto_c89

    :cond_174
    const-string v12, "MU"

    goto/16 :goto_c89

    :sswitch_178
    const-string v11, "nicaragua"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_182

    goto/16 :goto_c89

    :cond_182
    const-string v12, "NI"

    goto/16 :goto_c89

    :sswitch_186
    const-string v11, "marshall islands"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_190

    goto/16 :goto_c89

    :cond_190
    const-string v12, "MH"

    goto/16 :goto_c89

    :sswitch_194
    const-string v11, "azerbaijan"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_19e

    goto/16 :goto_c89

    :cond_19e
    const-string v12, "AZ"

    goto/16 :goto_c89

    :sswitch_1a2
    const-string v11, "vatican city"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_1ac

    goto/16 :goto_c89

    :cond_1ac
    const-string v12, "VA"

    goto/16 :goto_c89

    :sswitch_1b0
    const-string v11, "argentina"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_1ba

    goto/16 :goto_c89

    :cond_1ba
    const-string v12, "AR"

    goto/16 :goto_c89

    :sswitch_1be
    const-string v11, "afghanistan"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_1c8

    goto/16 :goto_c89

    :cond_1c8
    move-object/from16 v12, v24

    goto/16 :goto_c89

    :sswitch_1cc
    const-string v11, "namibia"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_1d6

    goto/16 :goto_c89

    :cond_1d6
    const-string v12, "NA"

    goto/16 :goto_c89

    :sswitch_1da
    const-string v11, "netherlands"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_1e4

    goto/16 :goto_c89

    :cond_1e4
    const-string v12, "NL"

    goto/16 :goto_c89

    :sswitch_1e8
    const-string v11, "antigua and barbuda"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_1f2

    goto/16 :goto_c89

    :cond_1f2
    const-string v12, "AG"

    goto/16 :goto_c89

    :sswitch_1f6
    const-string v11, "iceland"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_200

    goto/16 :goto_c89

    :cond_200
    const-string v12, "IS"

    goto/16 :goto_c89

    :sswitch_204
    const-string v11, "south sudan"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_20e

    goto/16 :goto_c89

    :cond_20e
    const-string v12, "SS"

    goto/16 :goto_c89

    :sswitch_212
    const-string v11, "denmark"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_21c

    goto/16 :goto_c89

    :cond_21c
    const-string v12, "DK"

    goto/16 :goto_c89

    :sswitch_220
    const-string v11, "bangladesh"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_22a

    goto/16 :goto_c89

    :cond_22a
    move-object/from16 v12, v26

    goto/16 :goto_c89

    :sswitch_22e
    const-string v11, "myanmar"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_238

    goto/16 :goto_c89

    :cond_238
    const-string v12, "MM"

    goto/16 :goto_c89

    :sswitch_23c
    const-string v11, "guinea-bissau"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_246

    goto/16 :goto_c89

    :cond_246
    const-string v12, "GW"

    goto/16 :goto_c89

    :sswitch_24a
    const-string v11, "dominican republic"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_254

    goto/16 :goto_c89

    :cond_254
    const-string v12, "DO"

    goto/16 :goto_c89

    :sswitch_258
    const-string v11, "south africa"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_262

    goto/16 :goto_c89

    :cond_262
    const-string v12, "ZA"

    goto/16 :goto_c89

    :sswitch_266
    const-string v11, "saudi arabia"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_270

    goto/16 :goto_c89

    :cond_270
    const-string v12, "SA"

    goto/16 :goto_c89

    :sswitch_274
    const-string v11, "romania"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_27e

    goto/16 :goto_c89

    :cond_27e
    const-string v12, "RO"

    goto/16 :goto_c89

    :sswitch_282
    const-string v11, "micronesia"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_28c

    goto/16 :goto_c89

    :cond_28c
    const-string v12, "FM"

    goto/16 :goto_c89

    :sswitch_290
    const-string v11, "tajikistan"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_29a

    goto/16 :goto_c89

    :cond_29a
    const-string v12, "TJ"

    goto/16 :goto_c89

    :sswitch_29e
    const-string v11, "cote d\'ivoire"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_2a8

    goto/16 :goto_c89

    :cond_2a8
    const-string v12, "CI"

    goto/16 :goto_c89

    :sswitch_2ac
    const-string v11, "bangla/bengali"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_22a

    goto/16 :goto_c89

    :sswitch_2b6
    const-string v11, "hungary"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_2c0

    goto/16 :goto_c89

    :cond_2c0
    const-string v12, "HU"

    goto/16 :goto_c89

    :sswitch_2c4
    const-string v11, "czechia"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_2ce

    goto/16 :goto_c89

    :cond_2ce
    const-string v12, "CZ"

    goto/16 :goto_c89

    :sswitch_2d2
    const-string v11, "sao tome and principe"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_2dc

    goto/16 :goto_c89

    :cond_2dc
    const-string v12, "ST"

    goto/16 :goto_c89

    :sswitch_2e0
    const-string v11, "morocco"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_2ea

    goto/16 :goto_c89

    :cond_2ea
    const-string v12, "MA"

    goto/16 :goto_c89

    :sswitch_2ee
    const-string v11, "moldova"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_2f8

    goto/16 :goto_c89

    :cond_2f8
    const-string v12, "MD"

    goto/16 :goto_c89

    :sswitch_2fc
    const-string v11, "equatorial guinea"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_306

    goto/16 :goto_c89

    :cond_306
    const-string v12, "GQ"

    goto/16 :goto_c89

    :sswitch_30a
    const-string v11, "paraguay"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_314

    goto/16 :goto_c89

    :cond_314
    const-string v12, "PY"

    goto/16 :goto_c89

    :sswitch_318
    const-string v11, "dominica"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_322

    goto/16 :goto_c89

    :cond_322
    const-string v12, "DM"

    goto/16 :goto_c89

    :sswitch_326
    const-string v11, "palestine"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_330

    goto/16 :goto_c89

    :cond_330
    const-string v12, "PS"

    goto/16 :goto_c89

    :sswitch_334
    const-string v11, "croatia"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_33e

    goto/16 :goto_c89

    :cond_33e
    const-string v12, "HR"

    goto/16 :goto_c89

    :sswitch_342
    const-string v11, "united arab emirates"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_34c

    goto/16 :goto_c89

    :cond_34c
    const-string v12, "AE"

    goto/16 :goto_c89

    :sswitch_350
    const-string v11, "switzerland"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_35a

    goto/16 :goto_c89

    :cond_35a
    const-string v12, "CH"

    goto/16 :goto_c89

    :sswitch_35e
    const-string v11, "thailand"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_368

    goto/16 :goto_c89

    :cond_368
    const-string v12, "TH"

    goto/16 :goto_c89

    :sswitch_36c
    const-string v11, "pakistan"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_376

    goto/16 :goto_c89

    :cond_376
    const-string v12, "PK"

    goto/16 :goto_c89

    :sswitch_37a
    const-string v11, "comoros"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_384

    goto/16 :goto_c89

    :cond_384
    const-string v12, "KM"

    goto/16 :goto_c89

    :sswitch_388
    const-string v11, "australia"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_392

    goto/16 :goto_c89

    :cond_392
    const-string v12, "AU"

    goto/16 :goto_c89

    :sswitch_396
    const-string v11, "djibouti"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_3a0

    goto/16 :goto_c89

    :cond_3a0
    const-string v12, "DJ"

    goto/16 :goto_c89

    :sswitch_3a4
    const-string v11, "marathi"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_120

    goto/16 :goto_c89

    :sswitch_3ae
    const-string v11, "portugal"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_3b8

    goto/16 :goto_c89

    :cond_3b8
    const-string v12, "PT"

    goto/16 :goto_c89

    :sswitch_3bc
    const-string v11, "new zealand"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_3c6

    goto/16 :goto_c89

    :cond_3c6
    const-string v12, "NZ"

    goto/16 :goto_c89

    :sswitch_3ca
    const-string v11, "papua new guinea"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_3d4

    goto/16 :goto_c89

    :cond_3d4
    const-string v12, "PG"

    goto/16 :goto_c89

    :sswitch_3d8
    const-string v11, "turkmenistan"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_3e2

    goto/16 :goto_c89

    :cond_3e2
    const-string v12, "TM"

    goto/16 :goto_c89

    :sswitch_3e6
    const-string v11, "luxembourg"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_3f0

    goto/16 :goto_c89

    :cond_3f0
    const-string v12, "LU"

    goto/16 :goto_c89

    :sswitch_3f4
    const-string v11, "vietnam"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_3fe

    goto/16 :goto_c89

    :cond_3fe
    const-string v12, "VN"

    goto/16 :goto_c89

    :sswitch_402
    const-string v11, "saint lucia"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_40c

    goto/16 :goto_c89

    :cond_40c
    const-string v12, "LC"

    goto/16 :goto_c89

    :sswitch_410
    const-string v11, "trinidad and tobago"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_41a

    goto/16 :goto_c89

    :cond_41a
    const-string v12, "TT"

    goto/16 :goto_c89

    :sswitch_41e
    const-string v11, "grenada"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_428

    goto/16 :goto_c89

    :cond_428
    const-string v12, "GD"

    goto/16 :goto_c89

    :sswitch_42c
    const-string v11, "burundi"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_436

    goto/16 :goto_c89

    :cond_436
    const-string v12, "BI"

    goto/16 :goto_c89

    :sswitch_43a
    const-string v11, "vanuatu"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_444

    goto/16 :goto_c89

    :cond_444
    const-string v12, "VU"

    goto/16 :goto_c89

    :sswitch_448
    const-string v11, "costa rica"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_452

    goto/16 :goto_c89

    :cond_452
    const-string v12, "CR"

    goto/16 :goto_c89

    :sswitch_456
    const-string v11, "liberia"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_460

    goto/16 :goto_c89

    :cond_460
    const-string v12, "LR"

    goto/16 :goto_c89

    :sswitch_464
    const-string v11, "yemen"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_46e

    goto/16 :goto_c89

    :cond_46e
    const-string v12, "YE"

    goto/16 :goto_c89

    :sswitch_472
    const-string v11, "tonga"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_47c

    goto/16 :goto_c89

    :cond_47c
    const-string v12, "TO"

    goto/16 :goto_c89

    :sswitch_480
    const-string v11, "tamil"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_120

    goto/16 :goto_c89

    :sswitch_48a
    const-string v11, "syria"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_494

    goto/16 :goto_c89

    :cond_494
    const-string v12, "SY"

    goto/16 :goto_c89

    :sswitch_498
    const-string v11, "sudan"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_4a2

    goto/16 :goto_c89

    :cond_4a2
    const-string v12, "SD"

    goto/16 :goto_c89

    :sswitch_4a6
    const-string v11, "spain"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_4b0

    goto/16 :goto_c89

    :cond_4b0
    const-string v12, "ES"

    goto/16 :goto_c89

    :sswitch_4b4
    const-string v11, "samoa"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_4be

    goto/16 :goto_c89

    :cond_4be
    const-string v12, "WS"

    goto/16 :goto_c89

    :sswitch_4c2
    const-string v11, "qatar"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_4cc

    goto/16 :goto_c89

    :cond_4cc
    const-string v12, "QA"

    goto/16 :goto_c89

    :sswitch_4d0
    const-string v11, "palau"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_4da

    goto/16 :goto_c89

    :cond_4da
    const-string v12, "PW"

    goto/16 :goto_c89

    :sswitch_4de
    const-string v11, "niger"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_4e8

    goto/16 :goto_c89

    :cond_4e8
    const-string v12, "NE"

    goto/16 :goto_c89

    :sswitch_4ec
    const-string v11, "nepal"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_4f6

    goto/16 :goto_c89

    :cond_4f6
    const-string v12, "NP"

    goto/16 :goto_c89

    :sswitch_4fa
    const-string v11, "nauru"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_504

    goto/16 :goto_c89

    :cond_504
    const-string v12, "NR"

    goto/16 :goto_c89

    :sswitch_508
    const-string v11, "malta"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_512

    goto/16 :goto_c89

    :cond_512
    const-string v12, "MT"

    goto/16 :goto_c89

    :sswitch_516
    const-string v11, "libya"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_520

    goto/16 :goto_c89

    :cond_520
    const-string v12, "LY"

    goto/16 :goto_c89

    :sswitch_524
    const-string v11, "kenya"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_52e

    goto/16 :goto_c89

    :cond_52e
    const-string v12, "KE"

    goto/16 :goto_c89

    :sswitch_532
    const-string v11, "japan"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_53c

    goto/16 :goto_c89

    :cond_53c
    const-string v12, "JP"

    goto/16 :goto_c89

    :sswitch_540
    const-string v11, "italy"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_54a

    goto/16 :goto_c89

    :cond_54a
    const-string v12, "IT"

    goto/16 :goto_c89

    :sswitch_54e
    const-string v11, "india"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_120

    goto/16 :goto_c89

    :sswitch_558
    const-string v11, "haiti"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_562

    goto/16 :goto_c89

    :cond_562
    const-string v12, "HT"

    goto/16 :goto_c89

    :sswitch_566
    const-string v11, "ghana"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_570

    goto/16 :goto_c89

    :cond_570
    const-string v12, "GH"

    goto/16 :goto_c89

    :sswitch_574
    const-string v11, "gabon"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_57e

    goto/16 :goto_c89

    :cond_57e
    const-string v12, "GA"

    goto/16 :goto_c89

    :sswitch_582
    const-string v11, "egypt"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_58c

    goto/16 :goto_c89

    :cond_58c
    const-string v12, "EG"

    goto/16 :goto_c89

    :sswitch_590
    const-string v11, "congo"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_59a

    goto/16 :goto_c89

    :cond_59a
    const-string v12, "CG"

    goto/16 :goto_c89

    :sswitch_59e
    const-string v11, "china"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_5a8

    goto/16 :goto_c89

    :cond_5a8
    const-string v12, "CN"

    goto/16 :goto_c89

    :sswitch_5ac
    const-string v11, "chile"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_5b6

    goto/16 :goto_c89

    :cond_5b6
    const-string v12, "CL"

    goto/16 :goto_c89

    :sswitch_5ba
    const-string v11, "benin"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_5c4

    goto/16 :goto_c89

    :cond_5c4
    const-string v12, "BJ"

    goto/16 :goto_c89

    :sswitch_5c8
    const-string v11, "maldives"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_5d2

    goto/16 :goto_c89

    :cond_5d2
    const-string v12, "MV"

    goto/16 :goto_c89

    :sswitch_5d6
    const-string v11, "lesotho"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_5e0

    goto/16 :goto_c89

    :cond_5e0
    const-string v12, "LS"

    goto/16 :goto_c89

    :sswitch_5e4
    const-string v11, "malaysia"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_5ee

    goto/16 :goto_c89

    :cond_5ee
    const-string v12, "MY"

    goto/16 :goto_c89

    :sswitch_5f2
    const-string v11, "bolivia"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_5fc

    goto/16 :goto_c89

    :cond_5fc
    const-string v12, "BO"

    goto/16 :goto_c89

    :sswitch_600
    const-string v11, "lebanon"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_60a

    goto/16 :goto_c89

    :cond_60a
    const-string v12, "LB"

    goto/16 :goto_c89

    :sswitch_60e
    const-string v11, "togo"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_618

    goto/16 :goto_c89

    :cond_618
    const-string v12, "TG"

    goto/16 :goto_c89

    :sswitch_61c
    const-string v11, "peru"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_626

    goto/16 :goto_c89

    :cond_626
    const-string v12, "PE"

    goto/16 :goto_c89

    :sswitch_62a
    const-string v11, "oman"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_634

    goto/16 :goto_c89

    :cond_634
    const-string v12, "OM"

    goto/16 :goto_c89

    :sswitch_638
    const-string v11, "mali"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_642

    goto/16 :goto_c89

    :cond_642
    const-string v12, "ML"

    goto/16 :goto_c89

    :sswitch_646
    const-string v11, "laos"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_650

    goto/16 :goto_c89

    :cond_650
    const-string v12, "LA"

    goto/16 :goto_c89

    :sswitch_654
    const-string v11, "iraq"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_65e

    goto/16 :goto_c89

    :cond_65e
    move-object/from16 v12, v23

    goto/16 :goto_c89

    :sswitch_662
    const-string v11, "iran"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_66c

    goto/16 :goto_c89

    :cond_66c
    const-string v12, "IR"

    goto/16 :goto_c89

    :sswitch_670
    const-string v11, "irak"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_65e

    goto/16 :goto_c89

    :sswitch_67a
    const-string v11, "fiji"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_684

    goto/16 :goto_c89

    :cond_684
    const-string v12, "FJ"

    goto/16 :goto_c89

    :sswitch_688
    const-string v11, "exyu"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_692

    goto/16 :goto_c89

    :cond_692
    move-object/from16 v12, v22

    goto/16 :goto_c89

    :sswitch_696
    const-string v11, "cuba"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_6a0

    goto/16 :goto_c89

    :cond_6a0
    const-string v12, "CU"

    goto/16 :goto_c89

    :sswitch_6a4
    const-string v11, "chad"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_6ae

    goto/16 :goto_c89

    :cond_6ae
    const-string v12, "TD"

    goto/16 :goto_c89

    :sswitch_6b2
    const-string v11, "ukr"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_6bc

    goto/16 :goto_c89

    :cond_6bc
    move-object/from16 v12, v21

    goto/16 :goto_c89

    :sswitch_6c0
    const-string v11, "rus"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_6ca

    goto/16 :goto_c89

    :cond_6ca
    move-object/from16 v12, v20

    goto/16 :goto_c89

    :sswitch_6ce
    const-string v11, "pol"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_6d8

    goto/16 :goto_c89

    :cond_6d8
    move-object/from16 v12, v19

    goto/16 :goto_c89

    :sswitch_6dc
    const-string v11, "mkd"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_6e6

    goto/16 :goto_c89

    :cond_6e6
    move-object/from16 v12, v18

    goto/16 :goto_c89

    :sswitch_6ea
    const-string v11, "lit"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_6f4

    goto/16 :goto_c89

    :cond_6f4
    move-object/from16 v12, v17

    goto/16 :goto_c89

    :sswitch_6f8
    const-string v11, "lat"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_702

    goto/16 :goto_c89

    :cond_702
    move-object/from16 v12, v16

    goto/16 :goto_c89

    :sswitch_706
    const-string v11, "est"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_710

    goto/16 :goto_c89

    :cond_710
    move-object v12, v15

    goto/16 :goto_c89

    :sswitch_713
    const-string v11, "alb"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_71d

    goto/16 :goto_c89

    :cond_71d
    move-object v12, v14

    goto/16 :goto_c89

    :sswitch_720
    const-string v11, "afg"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_1c8

    goto/16 :goto_c89

    :sswitch_72a
    const-string v11, "uk"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_166

    goto/16 :goto_c89

    :sswitch_734
    const-string v11, "germany"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_73e

    goto/16 :goto_c89

    :cond_73e
    const-string v12, "DE"

    goto/16 :goto_c89

    :sswitch_742
    const-string v11, "georgia"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_74c

    goto/16 :goto_c89

    :cond_74c
    const-string v12, "GE"

    goto/16 :goto_c89

    :sswitch_750
    const-string v11, "bosnia and herzegovina"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_75a

    goto/16 :goto_c89

    :cond_75a
    const-string v12, "BA"

    goto/16 :goto_c89

    :sswitch_75e
    const-string v11, "guatemala"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_768

    goto/16 :goto_c89

    :cond_768
    const-string v12, "GT"

    goto/16 :goto_c89

    :sswitch_76c
    const-string v11, "cameroon"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_776

    goto/16 :goto_c89

    :cond_776
    const-string v12, "CM"

    goto/16 :goto_c89

    :sswitch_77a
    const-string v11, "cambodia"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_784

    goto/16 :goto_c89

    :cond_784
    const-string v12, "KH"

    goto/16 :goto_c89

    :sswitch_788
    const-string v11, "uruguay"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_792

    goto/16 :goto_c89

    :cond_792
    const-string v12, "UY"

    goto/16 :goto_c89

    :sswitch_796
    const-string v11, "mauritania"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_7a0

    goto/16 :goto_c89

    :cond_7a0
    const-string v12, "MR"

    goto/16 :goto_c89

    :sswitch_7a4
    const-string v11, "zimbabwe"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_7ae

    goto/16 :goto_c89

    :cond_7ae
    const-string v12, "ZW"

    goto/16 :goto_c89

    :sswitch_7b2
    const-string v11, "bengali"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_22a

    goto/16 :goto_c89

    :sswitch_7bc
    const-string v11, "belgium"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_7c6

    goto/16 :goto_c89

    :cond_7c6
    const-string v12, "BE"

    goto/16 :goto_c89

    :sswitch_7ca
    const-string v11, "belarus"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_7d4

    goto/16 :goto_c89

    :cond_7d4
    const-string v12, "BY"

    goto/16 :goto_c89

    :sswitch_7d8
    const-string v11, "korea (south)"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_7e2

    goto/16 :goto_c89

    :cond_7e2
    const-string v12, "KR"

    goto/16 :goto_c89

    :sswitch_7e6
    const-string v11, "liechtenstein"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_7f0

    goto/16 :goto_c89

    :cond_7f0
    const-string v12, "LI"

    goto/16 :goto_c89

    :sswitch_7f4
    const-string v11, "mongolia"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_7fe

    goto/16 :goto_c89

    :cond_7fe
    const-string v12, "MN"

    goto/16 :goto_c89

    :sswitch_802
    const-string v11, "bahrain"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_80c

    goto/16 :goto_c89

    :cond_80c
    const-string v12, "BH"

    goto/16 :goto_c89

    :sswitch_810
    const-string v11, "bahamas"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_81a

    goto/16 :goto_c89

    :cond_81a
    const-string v12, "BS"

    goto/16 :goto_c89

    :sswitch_81e
    const-string v11, "ukraine"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_6bc

    goto/16 :goto_c89

    :sswitch_828
    const-string v11, "san marino"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_832

    goto/16 :goto_c89

    :cond_832
    const-string v12, "SM"

    goto/16 :goto_c89

    :sswitch_836
    const-string v11, "north macedonia"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_6e6

    goto/16 :goto_c89

    :sswitch_840
    const-string v11, "kiribati"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_84a

    goto/16 :goto_c89

    :cond_84a
    const-string v12, "KI"

    goto/16 :goto_c89

    :sswitch_84e
    const-string v11, "korea (north)"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_858

    goto/16 :goto_c89

    :cond_858
    const-string v12, "KP"

    goto/16 :goto_c89

    :sswitch_85c
    const-string v11, "honduras"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_866

    goto/16 :goto_c89

    :cond_866
    const-string v12, "HN"

    goto/16 :goto_c89

    :sswitch_86a
    const-string v11, "saint kitts and nevis"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_874

    goto/16 :goto_c89

    :cond_874
    const-string v12, "KN"

    goto/16 :goto_c89

    :sswitch_878
    const-string v11, "indonesia"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_882

    goto/16 :goto_c89

    :cond_882
    const-string v12, "ID"

    goto/16 :goto_c89

    :sswitch_886
    const-string v11, "tanzania"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_890

    goto/16 :goto_c89

    :cond_890
    const-string v12, "TZ"

    goto/16 :goto_c89

    :sswitch_894
    const-string v11, "colombia"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_89e

    goto/16 :goto_c89

    :cond_89e
    const-string v12, "CO"

    goto/16 :goto_c89

    :sswitch_8a2
    const-string v11, "austria"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_8ac

    goto/16 :goto_c89

    :cond_8ac
    const-string v12, "AT"

    goto/16 :goto_c89

    :sswitch_8b0
    const-string v11, "lithuania"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_6f4

    goto/16 :goto_c89

    :sswitch_8ba
    const-string v11, "zambia"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_8c4

    goto/16 :goto_c89

    :cond_8c4
    const-string v12, "ZM"

    goto/16 :goto_c89

    :sswitch_8c8
    const-string v11, "armenia"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_8d2

    goto/16 :goto_c89

    :cond_8d2
    const-string v12, "AM"

    goto/16 :goto_c89

    :sswitch_8d6
    const-string v11, "uganda"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_8e0

    goto/16 :goto_c89

    :cond_8e0
    const-string v12, "UG"

    goto/16 :goto_c89

    :sswitch_8e4
    const-string v11, "finland"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_8ee

    goto/16 :goto_c89

    :cond_8ee
    const-string v12, "FI"

    goto/16 :goto_c89

    :sswitch_8f2
    const-string v11, "central african republic"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_8fc

    goto/16 :goto_c89

    :cond_8fc
    const-string v12, "CF"

    goto/16 :goto_c89

    :sswitch_900
    const-string v11, "andorra"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_90a

    goto/16 :goto_c89

    :cond_90a
    const-string v12, "AD"

    goto/16 :goto_c89

    :sswitch_90e
    const-string v11, "tuvalu"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_918

    goto/16 :goto_c89

    :cond_918
    const-string v12, "TV"

    goto/16 :goto_c89

    :sswitch_91c
    const-string v11, "turkey"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_926

    goto/16 :goto_c89

    :cond_926
    const-string v12, "TR"

    goto/16 :goto_c89

    :sswitch_92a
    const-string v11, "sri lanka"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_934

    goto/16 :goto_c89

    :cond_934
    const-string v12, "LK"

    goto/16 :goto_c89

    :sswitch_938
    const-string v11, "telugu"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_120

    goto/16 :goto_c89

    :sswitch_942
    const-string v11, "taiwan"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_94c

    goto/16 :goto_c89

    :cond_94c
    const-string v12, "TW"

    goto/16 :goto_c89

    :sswitch_950
    const-string v11, "sweden"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_95a

    goto/16 :goto_c89

    :cond_95a
    const-string v12, "SE"

    goto/16 :goto_c89

    :sswitch_95e
    const-string v11, "el salvador"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_968

    goto/16 :goto_c89

    :cond_968
    const-string v12, "SV"

    goto/16 :goto_c89

    :sswitch_96c
    const-string v11, "serbia"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_692

    goto/16 :goto_c89

    :sswitch_976
    const-string v11, "algeria"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_980

    goto/16 :goto_c89

    :cond_980
    const-string v12, "DZ"

    goto/16 :goto_c89

    :sswitch_984
    const-string v11, "rwanda"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_98e

    goto/16 :goto_c89

    :cond_98e
    const-string v12, "RW"

    goto/16 :goto_c89

    :sswitch_992
    const-string v11, "russia"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_6ca

    goto/16 :goto_c89

    :sswitch_99c
    const-string v11, "albania"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_71d

    goto/16 :goto_c89

    :sswitch_9a6
    const-string v11, "kannada"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_120

    goto/16 :goto_c89

    :sswitch_9b0
    const-string v11, "tunisia"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_9ba

    goto/16 :goto_c89

    :cond_9ba
    const-string v12, "TN"

    goto/16 :goto_c89

    :sswitch_9be
    const-string v11, "punjab"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_120

    goto/16 :goto_c89

    :sswitch_9c8
    const-string v11, "poland"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_6d8

    goto/16 :goto_c89

    :sswitch_9d2
    const-string v11, "panama"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_9dc

    goto/16 :goto_c89

    :cond_9dc
    const-string v12, "PA"

    goto/16 :goto_c89

    :sswitch_9e0
    const-string v11, "norway"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_9ea

    goto/16 :goto_c89

    :cond_9ea
    const-string v12, "NO"

    goto/16 :goto_c89

    :sswitch_9ee
    const-string v11, "solomon islands"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_9f8

    goto/16 :goto_c89

    :cond_9f8
    const-string v12, "SB"

    goto/16 :goto_c89

    :sswitch_9fc
    const-string v11, "venezuela"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_a06

    goto/16 :goto_c89

    :cond_a06
    const-string v12, "VE"

    goto/16 :goto_c89

    :sswitch_a0a
    const-string v11, "monaco"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_a14

    goto/16 :goto_c89

    :cond_a14
    const-string v12, "MC"

    goto/16 :goto_c89

    :sswitch_a18
    const-string v11, "mexico"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_a22

    goto/16 :goto_c89

    :cond_a22
    const-string v12, "MX"

    goto/16 :goto_c89

    :sswitch_a26
    const-string v11, "malawi"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_a30

    goto/16 :goto_c89

    :cond_a30
    const-string v12, "MW"

    goto/16 :goto_c89

    :sswitch_a34
    const-string v11, "slovenia"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_a3e

    goto/16 :goto_c89

    :cond_a3e
    const-string v12, "SI"

    goto/16 :goto_c89

    :sswitch_a42
    const-string v11, "slovakia"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_a4c

    goto/16 :goto_c89

    :cond_a4c
    const-string v12, "SK"

    goto/16 :goto_c89

    :sswitch_a50
    const-string v11, "latvia"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_702

    goto/16 :goto_c89

    :sswitch_a5a
    const-string v11, "burkina faso"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_a64

    goto/16 :goto_c89

    :cond_a64
    const-string v12, "BF"

    goto/16 :goto_c89

    :sswitch_a68
    const-string v11, "kuwait"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_a72

    goto/16 :goto_c89

    :cond_a72
    const-string v12, "KW"

    goto/16 :goto_c89

    :sswitch_a76
    const-string v11, "jordan"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_a80

    goto/16 :goto_c89

    :cond_a80
    const-string v12, "JO"

    goto/16 :goto_c89

    :sswitch_a84
    const-string v11, "israel"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_a8e

    goto/16 :goto_c89

    :cond_a8e
    const-string v12, "IL"

    goto/16 :goto_c89

    :sswitch_a92
    const-string v11, "timor-leste"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_a9c

    goto/16 :goto_c89

    :cond_a9c
    const-string v12, "TL"

    goto/16 :goto_c89

    :sswitch_aa0
    const-string v11, "guyana"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_aaa

    goto/16 :goto_c89

    :cond_aaa
    const-string v12, "GY"

    goto/16 :goto_c89

    :sswitch_aae
    const-string v11, "guinea"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_ab8

    goto/16 :goto_c89

    :cond_ab8
    const-string v12, "GN"

    goto/16 :goto_c89

    :sswitch_abc
    const-string v11, "greece"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_ac6

    goto/16 :goto_c89

    :cond_ac6
    const-string v12, "GR"

    goto/16 :goto_c89

    :sswitch_aca
    const-string v11, "gambia"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_ad4

    goto/16 :goto_c89

    :cond_ad4
    const-string v12, "GM"

    goto/16 :goto_c89

    :sswitch_ad8
    const-string v11, "france"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_ae2

    goto/16 :goto_c89

    :cond_ae2
    const-string v12, "FR"

    goto/16 :goto_c89

    :sswitch_ae6
    const-string v11, "gujarati"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_120

    goto/16 :goto_c89

    :sswitch_af0
    const-string v11, "cyprus"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_afa

    goto/16 :goto_c89

    :cond_afa
    const-string v12, "CY"

    goto/16 :goto_c89

    :sswitch_afe
    const-string v11, "bulgaria"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_b08

    goto/16 :goto_c89

    :cond_b08
    const-string v12, "BG"

    goto/16 :goto_c89

    :sswitch_b0c
    const-string v11, "saint vincent and the grenadines"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_b16

    goto/16 :goto_c89

    :cond_b16
    const-string v12, "VC"

    goto/16 :goto_c89

    :sswitch_b1a
    const-string v11, "canada"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_b24

    goto/16 :goto_c89

    :cond_b24
    const-string v12, "CA"

    goto/16 :goto_c89

    :sswitch_b28
    const-string v11, "uzbekistan"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_b32

    goto/16 :goto_c89

    :cond_b32
    const-string v12, "UZ"

    goto/16 :goto_c89

    :sswitch_b36
    const-string v11, "brunei"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_b40

    goto/16 :goto_c89

    :cond_b40
    const-string v12, "BN"

    goto/16 :goto_c89

    :sswitch_b44
    const-string v11, "brazil"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_b4e

    goto/16 :goto_c89

    :cond_b4e
    const-string v12, "BR"

    goto/16 :goto_c89

    :sswitch_b52
    const-string v11, "bhutan"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_b5c

    goto/16 :goto_c89

    :cond_b5c
    const-string v12, "BT"

    goto/16 :goto_c89

    :sswitch_b60
    const-string v11, "belize"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_b6a

    goto/16 :goto_c89

    :cond_b6a
    const-string v12, "BZ"

    goto/16 :goto_c89

    :sswitch_b6e
    const-string v11, "bangla"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_22a

    goto/16 :goto_c89

    :sswitch_b78
    const-string v11, "angola"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_b82

    goto/16 :goto_c89

    :cond_b82
    const-string v12, "AO"

    goto/16 :goto_c89

    :sswitch_b86
    const-string v11, "ethiopia"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_b90

    goto/16 :goto_c89

    :cond_b90
    const-string v12, "ET"

    goto/16 :goto_c89

    :sswitch_b94
    const-string v11, "estonia"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_710

    goto/16 :goto_c89

    :sswitch_b9e
    const-string v11, "eritrea"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_ba8

    goto/16 :goto_c89

    :cond_ba8
    const-string v12, "ER"

    goto/16 :goto_c89

    :sswitch_bac
    const-string v11, "singapore"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_bb6

    goto/16 :goto_c89

    :cond_bb6
    const-string v12, "SG"

    goto/16 :goto_c89

    :sswitch_bba
    const-string v11, "suriname"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_bc4

    goto/16 :goto_c89

    :cond_bc4
    const-string v12, "SR"

    goto/16 :goto_c89

    :sswitch_bc8
    const-string v11, "montenegro"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_bd2

    goto/16 :goto_c89

    :cond_bd2
    const-string v12, "ME"

    goto/16 :goto_c89

    :sswitch_bd6
    const-string v11, "mozambique"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_be0

    goto/16 :goto_c89

    :cond_be0
    const-string v12, "MZ"

    goto/16 :goto_c89

    :sswitch_be4
    const-string v11, "cabo verde"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_bee

    goto/16 :goto_c89

    :cond_bee
    const-string v12, "CV"

    goto/16 :goto_c89

    :sswitch_bf2
    const-string v11, "barbados"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_bfc

    goto/16 :goto_c89

    :cond_bfc
    const-string v12, "BB"

    goto/16 :goto_c89

    :sswitch_c00
    const-string v11, "jamaica"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_c0a

    goto/16 :goto_c89

    :cond_c0a
    const-string v12, "JM"

    goto/16 :goto_c89

    :sswitch_c0e
    const-string v11, "kazakhstan"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_c18

    goto/16 :goto_c89

    :cond_c18
    const-string v12, "KZ"

    goto/16 :goto_c89

    :sswitch_c1c
    const-string v11, "eswatini"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_c26

    goto/16 :goto_c89

    :cond_c26
    const-string v12, "SZ"

    goto/16 :goto_c89

    :sswitch_c2a
    const-string v11, "kyrgyzstan"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_c33

    goto :goto_c89

    :cond_c33
    const-string v12, "KG"

    goto :goto_c89

    :sswitch_c36
    const-string v11, "ecuador"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_c3f

    goto :goto_c89

    :cond_c3f
    const-string v12, "EC"

    goto :goto_c89

    :sswitch_c42
    const-string v11, "united states"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_c4b

    goto :goto_c89

    :cond_c4b
    const-string v12, "US"

    goto :goto_c89

    :sswitch_c4e
    const-string v11, "congo (democratic republic)"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_c57

    goto :goto_c89

    :cond_c57
    const-string v12, "CD"

    goto :goto_c89

    :sswitch_c5a
    const-string v11, "somalia"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_c63

    goto :goto_c89

    :cond_c63
    const-string v12, "SO"

    goto :goto_c89

    :sswitch_c66
    const-string v11, "madagascar"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_c6f

    goto :goto_c89

    :cond_c6f
    const-string v12, "MG"

    goto :goto_c89

    :sswitch_c72
    const-string v11, "seychelles"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_c7b

    goto :goto_c89

    :cond_c7b
    const-string v12, "SC"

    goto :goto_c89

    :sswitch_c7e
    const-string v11, "botswana"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_c87

    goto :goto_c89

    :cond_c87
    const-string v12, "BW"

    :goto_c89
    if-eqz v12, :cond_af

    goto :goto_c95

    :cond_c8c
    if-eqz v9, :cond_c95

    invoke-interface {v7, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object v12, v4

    check-cast v12, Ljava/lang/String;

    :cond_c95
    :goto_c95
    if-eqz v12, :cond_cd0

    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v12, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "https://flagcdn.com/48x36/"

    const-string v7, ".png"

    invoke-static {v5, v4, v7}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Ly2/a;->a(Landroid/content/Context;)Ly2/d;

    move-result-object v5

    new-instance v7, Lh3/g$a;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8}, Lh3/g$a;-><init>(Landroid/content/Context;)V

    iput-object v4, v7, Lh3/g$a;->c:Ljava/lang/Object;

    invoke-virtual {v7, v3}, Lh3/g$a;->d(Landroid/widget/ImageView;)V

    invoke-virtual {v7, v6}, Lh3/g$a;->b(Z)V

    new-instance v3, Lrh/b;

    invoke-direct {v3, v2, v1}, Lrh/b;-><init>(Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;Lng/c;)V

    iput-object v3, v7, Lh3/g$a;->e:Lh3/g$b;

    invoke-virtual {v7}, Lh3/g$a;->a()Lh3/g;

    move-result-object v2

    invoke-interface {v5, v2}, Ly2/d;->a(Lh3/g;)Lh3/d;

    goto :goto_cd3

    :cond_cd0
    invoke-virtual {v2, v1}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->f(Lng/c;)V

    :goto_cd3
    iget-object v2, v0, Lsh/p3$i;->c:Landroid/widget/TextView;

    sget-boolean v3, Ljg/d;->a:Z

    if-eqz v3, :cond_cf4

    iget-object v3, v1, Lng/c;->a:Log/i;

    invoke-virtual {v3}, Log/i;->k()Z

    move-result v3

    if-nez v3, :cond_cf4

    const-wide v3, 0x12dc00000000L

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget v3, v1, Lng/c;->f:I

    const-string v4, "Sample Category "

    invoke-static {v3, v4}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_cf6

    :cond_cf4
    iget-object v3, v1, Lng/c;->b:Ljava/lang/String;

    :goto_cf6
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move-object/from16 v2, p0

    iget-object v3, v2, Lsh/p3$c;->c:Lsh/p3;

    iget-object v4, v3, Lsh/p3;->q:Lsh/k3;

    iget-object v5, v0, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    invoke-virtual {v4, v5, v1, v6}, Lsh/k3;->f(Landroid/view/View;Ljava/lang/Object;Z)V

    iget-object v4, v0, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance v5, Lsh/g0;

    const/4 v6, 0x2

    invoke-direct {v5, v6, v3, v1}, Lsh/g0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance v4, Lsh/q3;

    invoke-direct {v4, v3, v1}, Lsh/q3;-><init>(Lsh/p3;Lng/c;)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void

    :sswitch_data_d1a
    .sparse-switch
        -0x7f7ad877 -> :sswitch_c7e
        -0x7e514379 -> :sswitch_c72
        -0x7a4af554 -> :sswitch_c66
        -0x78fbb86c -> :sswitch_c5a
        -0x766aa202 -> :sswitch_c4e
        -0x7229dc61 -> :sswitch_c42
        -0x719c7ea3 -> :sswitch_c36
        -0x70a5d12e -> :sswitch_c2a
        -0x701ec118 -> :sswitch_c1c
        -0x6e4db598 -> :sswitch_c0e
        -0x6cf7b264 -> :sswitch_c00
        -0x68754b8a -> :sswitch_bf2
        -0x685ac7d1 -> :sswitch_be4
        -0x66ec31aa -> :sswitch_bd6
        -0x65638890 -> :sswitch_bc8
        -0x601c2ddc -> :sswitch_bba
        -0x59aa9cdc -> :sswitch_bac
        -0x58a4110a -> :sswitch_b9e
        -0x56568a43 -> :sswitch_b94
        -0x5462a757 -> :sswitch_b86
        -0x543b51f6 -> :sswitch_b78
        -0x533a9a53 -> :sswitch_b6e
        -0x53031bd5 -> :sswitch_b60
        -0x52d497ae -> :sswitch_b52
        -0x5250ac94 -> :sswitch_b44
        -0x5247c2b3 -> :sswitch_b36
        -0x5235a3ac -> :sswitch_b28
        -0x5185d932 -> :sswitch_b1a
        -0x511704e2 -> :sswitch_b0c
        -0x506f14e9 -> :sswitch_afe
        -0x50327a6a -> :sswitch_af0
        -0x4cbff6f7 -> :sswitch_ae6
        -0x4b7d77e5 -> :sswitch_ad8
        -0x4ab2e6b9 -> :sswitch_aca
        -0x49c6ef93 -> :sswitch_abc
        -0x499ab591 -> :sswitch_aae
        -0x49939f57 -> :sswitch_aa0
        -0x4907d9c7 -> :sswitch_a92
        -0x46494cc0 -> :sswitch_a84
        -0x44ccc75c -> :sswitch_a76
        -0x42c12621 -> :sswitch_a68
        -0x42688019 -> :sswitch_a5a
        -0x422731f1 -> :sswitch_a50
        -0x40a15f3e -> :sswitch_a42
        -0x409f827f -> :sswitch_a34
        -0x40764965 -> :sswitch_a26
        -0x40385b4b -> :sswitch_a18
        -0x3fb019ff -> :sswitch_a0a
        -0x3e694967 -> :sswitch_9fc
        -0x3e66a655 -> :sswitch_9ee
        -0x3df91d82 -> :sswitch_9e0
        -0x3b56d808 -> :sswitch_9d2
        -0x3a927796 -> :sswitch_9c8
        -0x3a3ce19e -> :sswitch_9be
        -0x39c694b1 -> :sswitch_9b0
        -0x37fd94b8 -> :sswitch_9a6
        -0x36e567e4 -> :sswitch_99c
        -0x36d0c7c5 -> :sswitch_992
        -0x36bcdad1 -> :sswitch_984
        -0x369d11df -> :sswitch_976
        -0x35fe1b66 -> :sswitch_96c
        -0x35e06f09 -> :sswitch_95e
        -0x35065614 -> :sswitch_950
        -0x34856a38 -> :sswitch_942
        -0x344bb5d8 -> :sswitch_938
        -0x33d31907 -> :sswitch_92a
        -0x3367a952 -> :sswitch_91c
        -0x3365fc8b -> :sswitch_90e
        -0x33591a57 -> :sswitch_900
        -0x332420ed -> :sswitch_8f2
        -0x32d6df8a -> :sswitch_8e4
        -0x327fc904 -> :sswitch_8d6
        -0x2c0b8023 -> :sswitch_8c8
        -0x2a46d2ec -> :sswitch_8ba
        -0x275c6a17 -> :sswitch_8b0
        -0x269188ab -> :sswitch_8a2
        -0x257d5724 -> :sswitch_894
        -0x20212d82 -> :sswitch_886
        -0x1f965ebc -> :sswitch_878
        -0x1c451e4a -> :sswitch_86a
        -0x1b44e9f4 -> :sswitch_85c
        -0x1a50938a -> :sswitch_84e
        -0x19f5cf77 -> :sswitch_840
        -0x171262f6 -> :sswitch_836
        -0x15fee1f4 -> :sswitch_828
        -0x15bc3985 -> :sswitch_81e
        -0x146ff319 -> :sswitch_810
        -0x146864e3 -> :sswitch_802
        -0x13b792f0 -> :sswitch_7f4
        -0x135073c7 -> :sswitch_7e6
        -0x11c6fb52 -> :sswitch_7d8
        -0xd641d68 -> :sswitch_7ca
        -0xd6184fd -> :sswitch_7bc
        -0xd45751e -> :sswitch_7b2
        -0xcaf7e4d -> :sswitch_7a4
        -0xc9f9fdf -> :sswitch_796
        -0x99d20e2 -> :sswitch_788
        -0x915fd60 -> :sswitch_77a
        -0x8ea2fae -> :sswitch_76c
        -0x79ced13 -> :sswitch_75e
        -0x5ba14db -> :sswitch_750
        -0x4b31f22 -> :sswitch_742
        -0x48b344d -> :sswitch_734
        0xe96 -> :sswitch_72a
        0x178e2 -> :sswitch_720
        0x17997 -> :sswitch_713
        0x18986 -> :sswitch_706
        0x1a19f -> :sswitch_6f8
        0x1a297 -> :sswitch_6ea
        0x1a686 -> :sswitch_6dc
        0x1b24d -> :sswitch_6ce
        0x1ba90 -> :sswitch_6c0
        0x1c49c -> :sswitch_6b2
        0x2e9348 -> :sswitch_6a4
        0x2ec431 -> :sswitch_696
        0x2fbb0f -> :sswitch_688
        0x2ff542 -> :sswitch_67a
        0x317313 -> :sswitch_670
        0x317316 -> :sswitch_662
        0x317319 -> :sswitch_654
        0x329219 -> :sswitch_646
        0x330611 -> :sswitch_638
        0x341a8b -> :sswitch_62a
        0x3472f8 -> :sswitch_61c
        0x3668a3 -> :sswitch_60e
        0x30d3855 -> :sswitch_600
        0x3b00944 -> :sswitch_5f2
        0x3f7973b -> :sswitch_5e4
        0x4033ac6 -> :sswitch_5d6
        0x41aa2a7 -> :sswitch_5c8
        0x59492f0 -> :sswitch_5ba
        0x5a3f51d -> :sswitch_5ac
        0x5a3f557 -> :sswitch_59e
        0x5a735ea -> :sswitch_590
        0x5bfec5b -> :sswitch_582
        0x5d90aa7 -> :sswitch_574
        0x5dc3553 -> :sswitch_566
        0x5e73d05 -> :sswitch_558
        0x5fb2937 -> :sswitch_54e
        0x5fdd8a3 -> :sswitch_540
        0x6038406 -> :sswitch_532
        0x613685c -> :sswitch_524
        0x623244d -> :sswitch_516
        0x62dbdc5 -> :sswitch_508
        0x63bf6e5 -> :sswitch_4fa
        0x63db384 -> :sswitch_4ec
        0x63f63b9 -> :sswitch_4de
        0x658020f -> :sswitch_4d0
        0x6663795 -> :sswitch_4c2
        0x6824df1 -> :sswitch_4b4
        0x688f1c9 -> :sswitch_4a6
        0x68b41ef -> :sswitch_498
        0x68d48e4 -> :sswitch_48a
        0x69064c3 -> :sswitch_480
        0x696c56d -> :sswitch_472
        0x6d8ab4a -> :sswitch_464
        0x9e27a8a -> :sswitch_456
        0xc0b4f41 -> :sswitch_448
        0xdea27b0 -> :sswitch_43a
        0xe46ffdd -> :sswitch_42c
        0x10ed0d4a -> :sswitch_41e
        0x11fafd2a -> :sswitch_410
        0x1a798093 -> :sswitch_402
        0x1b11d338 -> :sswitch_3f4
        0x223e5366 -> :sswitch_3e6
        0x25bba09b -> :sswitch_3d8
        0x292b78c4 -> :sswitch_3ca
        0x2aced301 -> :sswitch_3bc
        0x2b792e3e -> :sswitch_3ae
        0x32019ed2 -> :sswitch_3a4
        0x3410237a -> :sswitch_396
        0x37aa8980 -> :sswitch_388
        0x38a70808 -> :sswitch_37a
        0x3a5449dd -> :sswitch_36c
        0x3b10b187 -> :sswitch_35e
        0x3b847ba3 -> :sswitch_350
        0x3c89ab83 -> :sswitch_342
        0x3ddb6a6b -> :sswitch_334
        0x3e47e8f5 -> :sswitch_326
        0x43c4af40 -> :sswitch_318
        0x45d00986 -> :sswitch_30a
        0x482ed11a -> :sswitch_2fc
        0x49923680 -> :sswitch_2ee
        0x49eb9450 -> :sswitch_2e0
        0x4af0a759 -> :sswitch_2d2
        0x4af6000b -> :sswitch_2c4
        0x4b6d7922 -> :sswitch_2b6
        0x4ee13080 -> :sswitch_2ac
        0x50c30320 -> :sswitch_29e
        0x51746818 -> :sswitch_290
        0x51991b70 -> :sswitch_282
        0x521e13d5 -> :sswitch_274
        0x53de049e -> :sswitch_266
        0x5424482d -> :sswitch_258
        0x5518290e -> :sswitch_24a
        0x5946e879 -> :sswitch_23c
        0x5a0c2be5 -> :sswitch_22e
        0x5b3fc5c3 -> :sswitch_220
        0x5c89bc5a -> :sswitch_212
        0x5e91d1dc -> :sswitch_204
        0x611feaf6 -> :sswitch_1f6
        0x62beae4b -> :sswitch_1e8
        0x65387a90 -> :sswitch_1da
        0x66a4c40b -> :sswitch_1cc
        0x67dce3a4 -> :sswitch_1be
        0x6b73c4e7 -> :sswitch_1b0
        0x6cda2a1b -> :sswitch_1a2
        0x6f9103f3 -> :sswitch_194
        0x707ccb6c -> :sswitch_186
        0x71c638eb -> :sswitch_178
        0x7334c72b -> :sswitch_16a
        0x73a86c4e -> :sswitch_15c
        0x73f56691 -> :sswitch_14e
        0x7603a6a9 -> :sswitch_140
        0x784caf9f -> :sswitch_132
        0x7ab89c47 -> :sswitch_124
        0x7af32d27 -> :sswitch_116
        0x7cdd5ec1 -> :sswitch_108
    .end sparse-switch
.end method

###### Class sh.q3 (sh.q3)
.class public final synthetic Lsh/q3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic a:Lsh/p3;

.field public final synthetic b:Lng/c;


# direct methods
.method public synthetic constructor <init>(Lsh/p3;Lng/c;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/q3;->a:Lsh/p3;

    iput-object p2, p0, Lsh/q3;->b:Lng/c;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .registers 9

    sget-object p1, Lag/g0;->c:Lcc/n;

    iget-object p1, p0, Lsh/q3;->a:Lsh/p3;

    iget-wide v0, p1, Lsh/p3;->p:J

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    long-to-double v5, v5

    mul-double v3, v3, v5

    double-to-long v3, v3

    add-long/2addr v0, v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v5, Lag/g0;->a:J

    add-long/2addr v3, v5

    cmp-long v5, v0, v3

    if-gez v5, :cond_28

    iget-object v0, p0, Lsh/q3;->b:Lng/c;

    invoke-virtual {p1, v0}, Lsh/p3;->i(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_28
    return v2
.end method

###### Class sh.p3.d (sh.p3$d)
.class public final Lsh/p3$d;
.super Lmh/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lmh/a<",
        "Lsh/p3$j;",
        "Lng/e;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic c:Lsh/p3;


# direct methods
.method public constructor <init>(Lsh/p3;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lsh/p3$d;->c:Lsh/p3;

    iget-object v0, p1, Lsh/p3;->q:Lsh/k3;

    iget v0, v0, Lsh/k3;->n:I

    new-instance v1, Lsh/n3;

    const/4 v2, 0x1

    invoke-direct {v1, p1, v2}, Lsh/n3;-><init>(Lsh/p3;I)V

    invoke-direct {p0, v0, v1}, Lmh/a;-><init>(ILpc/l;)V

    return-void
.end method


# virtual methods
.method public final bridge synthetic e(Landroidx/recyclerview/widget/RecyclerView$d0;Ljava/lang/Object;)V
    .registers 3

    check-cast p1, Lsh/p3$j;

    check-cast p2, Lng/e;

    invoke-virtual {p0, p1, p2}, Lsh/p3$d;->h(Lsh/p3$j;Lng/e;)V

    return-void
.end method

.method public final f(Landroidx/recyclerview/widget/RecyclerView$d0;)V
    .registers 3

    check-cast p1, Lsh/p3$j;

    const/4 v0, 0x0

    iput-object v0, p1, Lsh/p3$j;->k:Ljava/lang/String;

    iput-object v0, p1, Lsh/p3$j;->l:Ljava/lang/String;

    return-void
.end method

.method public final g(Lsh/p3$j;Lng/e;Lng/h;Lng/c;)V
    .registers 16

    iget-object v0, p1, Lsh/p3$j;->e:Landroid/widget/TextView;

    iget-object v1, p0, Lsh/p3$d;->c:Lsh/p3;

    iget-object v1, v1, Lsh/p3;->k:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const-string v2, ""

    if-nez v1, :cond_1b

    sget-boolean v1, Lvh/m1;->a:Z

    invoke-static {p4, p2}, Lvh/m1;->g(Lng/c;Lng/e;)Ljava/lang/String;

    move-result-object p4

    goto :goto_49

    :cond_1b
    if-nez p3, :cond_1f

    move-object p4, v2

    goto :goto_49

    :cond_1f
    iget-object v1, p0, Lsh/p3$d;->c:Lsh/p3;

    iget-object v1, v1, Lsh/p3;->j:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    if-gez v1, :cond_3c

    invoke-virtual {p3}, Lng/h;->x()Z

    move-result v1

    if-eqz v1, :cond_3c

    sget-boolean v1, Lvh/m1;->a:Z

    invoke-static {p4, p2}, Lvh/m1;->g(Lng/c;Lng/e;)Ljava/lang/String;

    move-result-object p4

    goto :goto_49

    :cond_3c
    sget-boolean p4, Ljg/d;->a:Z

    if-eqz p4, :cond_45

    invoke-static {}, Ljg/d;->a()Ljava/lang/String;

    move-result-object p4

    goto :goto_49

    :cond_45
    invoke-virtual {p3}, Lng/h;->k()Ljava/lang/String;

    move-result-object p4

    :goto_49
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p4, p1, Lsh/p3$j;->f:Landroid/widget/TextView;

    const/4 v0, 0x4

    const/4 v1, 0x0

    if-eqz p4, :cond_167

    invoke-virtual {p4, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p4, p0, Lsh/p3$d;->c:Lsh/p3;

    iget-object p4, p4, Lsh/p3;->k:Lcc/n;

    invoke-virtual {p4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/Boolean;

    invoke-virtual {p4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p4

    if-nez p4, :cond_6c

    iget-object p4, p1, Lsh/p3$j;->f:Landroid/widget/TextView;

    invoke-virtual {p4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_167

    :cond_6c
    if-nez p3, :cond_75

    iget-object p4, p1, Lsh/p3$j;->f:Landroid/widget/TextView;

    invoke-virtual {p4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_167

    :cond_75
    iget p4, p3, Lng/h;->h:I

    const-string v3, " \u2014 "

    const-string v4, "."

    const-string v5, " "

    const v6, 0x7f13005d

    if-eqz p4, :cond_bf

    iget v7, p3, Lng/h;->i:I

    if-eqz v7, :cond_bf

    iget-object v7, p3, Lng/h;->j:Ljava/lang/String;

    if-eqz v7, :cond_bf

    iget-object p4, p1, Lsh/p3$j;->f:Landroid/widget/TextView;

    sget-object v7, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    iget v7, p3, Lng/h;->h:I

    iget v8, p3, Lng/h;->i:I

    iget-object v9, p3, Lng/h;->j:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p4, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_167

    :cond_bf
    if-eqz p4, :cond_f2

    iget p4, p3, Lng/h;->i:I

    if-eqz p4, :cond_f2

    iget-object p4, p1, Lsh/p3$j;->f:Landroid/widget/TextView;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    iget v6, p3, Lng/h;->h:I

    iget v7, p3, Lng/h;->i:I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p4, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_167

    :cond_f2
    iget p4, p3, Lng/h;->i:I

    if-eqz p4, :cond_126

    iget-object v4, p3, Lng/h;->j:Ljava/lang/String;

    if-eqz v4, :cond_126

    iget-object p4, p1, Lsh/p3$j;->f:Landroid/widget/TextView;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    iget v6, p3, Lng/h;->i:I

    iget-object v7, p3, Lng/h;->j:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p4, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_167

    :cond_126
    if-eqz p4, :cond_14c

    iget-object p4, p1, Lsh/p3$j;->f:Landroid/widget/TextView;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    iget v4, p3, Lng/h;->i:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p4, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_167

    :cond_14c
    iget-object p4, p3, Lng/h;->j:Ljava/lang/String;

    if-eqz p4, :cond_156

    iget-object v3, p1, Lsh/p3$j;->f:Landroid/widget/TextView;

    invoke-virtual {v3, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_167

    :cond_156
    iget-object p4, p1, Lsh/p3$j;->f:Landroid/widget/TextView;

    iget-object v3, p0, Lsh/p3$d;->c:Lsh/p3;

    iget-object v3, v3, Lsh/p3;->q:Lsh/k3;

    iget-boolean v3, v3, Lsh/k3;->l:Z

    if-eqz v3, :cond_162

    const/4 v3, 0x4

    goto :goto_164

    :cond_162
    const/16 v3, 0x8

    :goto_164
    invoke-virtual {p4, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_167
    :goto_167
    iget-object p4, p1, Lsh/p3$j;->g:Landroid/widget/TextView;

    if-eqz p4, :cond_193

    if-eqz p3, :cond_18f

    invoke-virtual {p3}, Lng/h;->x()Z

    move-result v3

    if-eqz v3, :cond_174

    goto :goto_18f

    :cond_174
    invoke-virtual {p3}, Lng/h;->u()J

    move-result-wide v3

    sget-boolean v5, Lvh/j1;->a:Z

    invoke-static {v3, v4, v5}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3}, Lng/h;->v()J

    move-result-wide v4

    sget-boolean v6, Lvh/j1;->a:Z

    invoke-static {v4, v5, v6}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v4

    const-string v5, "-"

    invoke-static {v3, v5, v4}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_190

    :cond_18f
    :goto_18f
    move-object v3, v2

    :goto_190
    invoke-virtual {p4, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_193
    iget-object p4, p1, Lsh/p3$j;->h:Landroid/widget/TextView;

    if-eqz p4, :cond_1ad

    if-eqz p3, :cond_1aa

    invoke-virtual {p3}, Lng/h;->x()Z

    move-result v3

    if-eqz v3, :cond_1a0

    goto :goto_1aa

    :cond_1a0
    invoke-virtual {p3}, Lng/h;->u()J

    move-result-wide v2

    sget-boolean v4, Lvh/j1;->a:Z

    invoke-static {v2, v3, v4}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v2

    :cond_1aa
    :goto_1aa
    invoke-virtual {p4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1ad
    if-eqz p3, :cond_1ef

    invoke-virtual {p3}, Lng/h;->x()Z

    move-result p4

    if-eqz p4, :cond_1b6

    goto :goto_1ef

    :cond_1b6
    iget-object p4, p0, Lsh/p3$d;->c:Lsh/p3;

    iget-object p4, p4, Lsh/p3;->h:Lcc/n;

    invoke-virtual {p4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/Number;

    invoke-virtual {p4}, Ljava/lang/Number;->intValue()I

    move-result p4

    if-eqz p4, :cond_1e2

    iget-boolean p2, p2, Lng/e;->k:Z

    if-eqz p2, :cond_1e2

    sget-object p2, Lag/g0;->c:Lcc/n;

    iget-object p2, p0, Lsh/p3$d;->c:Lsh/p3;

    iget-object p2, p2, Lsh/p3;->h:Lcc/n;

    invoke-virtual {p2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    const-wide/32 v2, 0x36ee80

    long-to-double v2, v2

    invoke-virtual {p2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v4

    mul-double v4, v4, v2

    double-to-long v2, v4

    goto :goto_1e4

    :cond_1e2
    const-wide/16 v2, 0x0

    :goto_1e4
    iget-object p2, p1, Lsh/p3$j;->i:Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;

    invoke-virtual {p2, p3, v2, v3}, Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;->b(Lng/h;J)V

    iget-object p1, p1, Lsh/p3$j;->i:Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_1ef
    :goto_1ef
    iget-object p1, p1, Lsh/p3$j;->i:Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public final h(Lsh/p3$j;Lng/e;)V
    .registers 26

    move-object/from16 v4, p0

    move-object/from16 v3, p1

    move-object/from16 v2, p2

    iget-object v0, v2, Lng/e;->c:Ljava/lang/String;

    iget v1, v2, Lng/e;->m:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lsh/p3$j;->k:Ljava/lang/String;

    iget-object v6, v3, Lsh/p3$j;->j:Landroid/view/View;

    iget-object v0, v3, Lsh/p3$j;->n:Ljava/lang/Integer;

    iget-object v1, v3, Lsh/p3$j;->e:Landroid/widget/TextView;

    iget-object v5, v3, Lsh/p3$j;->c:Landroid/widget/TextView;

    iget-object v7, v4, Lsh/p3$d;->c:Lsh/p3;

    iget-object v8, v7, Lsh/p3;->q:Lsh/k3;

    iget-object v9, v7, Lsh/p3;->s:Lcc/n;

    iget-object v10, v7, Lsh/p3;->a:Landroid/app/Activity;

    iget-object v11, v7, Lsh/p3;->k:Lcc/n;

    iget-object v12, v7, Lsh/p3;->n:Lcc/j;

    iget-object v12, v12, Lcc/j;->a:Ljava/lang/Object;

    check-cast v12, Lng/c;

    if-nez v12, :cond_37

    iget-object v12, v8, Lsh/k3;->u:Lng/c;

    :cond_37
    iget-object v13, v3, Lsh/p3$j;->l:Ljava/lang/String;

    iget-object v14, v2, Lng/e;->a:Ljava/lang/String;

    invoke-static {v13, v14}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_104

    iget-object v13, v3, Lsh/p3$j;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    invoke-virtual {v13, v2}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->c(Lng/e;)V

    const-string v13, ""

    const/16 v16, 0x0

    if-eqz v5, :cond_76

    sget-object v17, Lah/e2;->a:Lah/e2;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v14, Lah/e2;->i:Lah/v1;

    const/4 v15, 0x4

    invoke-static {v14, v2, v12, v15}, Lah/v1;->j(Lah/v1;Lng/e;Lng/c;I)I

    move-result v14

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    move-object/from16 v19, v0

    const/4 v0, 0x1

    if-gt v0, v14, :cond_66

    const/16 v0, 0x2710

    if-ge v14, v0, :cond_66

    goto :goto_68

    :cond_66
    move-object/from16 v15, v16

    :goto_68
    if-eqz v15, :cond_71

    invoke-virtual {v15}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_71

    goto :goto_72

    :cond_71
    move-object v0, v13

    :goto_72
    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_78

    :cond_76
    move-object/from16 v19, v0

    :goto_78
    iget-object v0, v3, Lsh/p3$j;->d:Landroid/widget/TextView;

    invoke-virtual {v11}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Boolean;

    invoke-virtual {v14}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v14

    if-nez v14, :cond_87

    goto :goto_e0

    :cond_87
    iget-object v14, v7, Lsh/p3;->j:Lcc/n;

    invoke-virtual {v14}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Number;

    invoke-virtual {v14}, Ljava/lang/Number;->intValue()I

    move-result v14

    if-gez v14, :cond_96

    goto :goto_e0

    :cond_96
    if-eqz v12, :cond_9b

    iget-object v13, v12, Lng/c;->a:Log/i;

    goto :goto_9d

    :cond_9b
    move-object/from16 v13, v16

    :goto_9d
    sget-object v14, Log/i;->s:Log/i;

    if-ne v13, v14, :cond_d0

    const-string v13, "]"

    const-string v14, " ["

    if-nez v5, :cond_bc

    sget-boolean v5, Lvh/m1;->a:Z

    invoke-static {v12, v2}, Lvh/m1;->g(Lng/c;Lng/e;)Ljava/lang/String;

    move-result-object v5

    iget-object v15, v2, Lng/e;->f:Lng/c;

    if-eqz v15, :cond_b4

    iget-object v15, v15, Lng/c;->b:Ljava/lang/String;

    goto :goto_b6

    :cond_b4
    move-object/from16 v15, v16

    :goto_b6
    invoke-static {v5, v14, v15, v13}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :goto_ba
    move-object v13, v5

    goto :goto_e0

    :cond_bc
    sget-boolean v5, Lvh/m1;->a:Z

    invoke-static {v2}, Lvh/m1;->f(Lng/e;)Ljava/lang/String;

    move-result-object v5

    iget-object v15, v2, Lng/e;->f:Lng/c;

    if-eqz v15, :cond_c9

    iget-object v15, v15, Lng/c;->b:Ljava/lang/String;

    goto :goto_cb

    :cond_c9
    move-object/from16 v15, v16

    :goto_cb
    invoke-static {v5, v14, v15, v13}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_ba

    :cond_d0
    if-nez v5, :cond_d9

    sget-boolean v5, Lvh/m1;->a:Z

    invoke-static {v12, v2}, Lvh/m1;->g(Lng/c;Lng/e;)Ljava/lang/String;

    move-result-object v5

    goto :goto_ba

    :cond_d9
    sget-boolean v5, Lvh/m1;->a:Z

    invoke-static {v2}, Lvh/m1;->f(Lng/e;)Ljava/lang/String;

    move-result-object v5

    goto :goto_ba

    :goto_e0
    invoke-virtual {v0, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, v3, Lsh/p3$j;->m:Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;

    invoke-static {v0, v2, v10}, Lcom/google/android/gms/common/api/internal/n;->g(Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;Lng/e;Landroid/app/Activity;)V

    iget-object v0, v2, Lng/e;->a:Ljava/lang/String;

    iput-object v0, v3, Lsh/p3$j;->l:Ljava/lang/String;

    iget-object v0, v3, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    iget-object v5, v7, Lsh/p3;->g:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    if-nez v5, :cond_f4

    const/4 v15, 0x1

    goto :goto_f5

    :cond_f4
    const/4 v15, 0x0

    :goto_f5
    invoke-virtual {v8, v0, v2, v15}, Lsh/k3;->f(Landroid/view/View;Ljava/lang/Object;Z)V

    iget-object v0, v3, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance v5, Lsh/r3;

    const/4 v8, 0x0

    invoke-direct {v5, v8, v7, v2}, Lsh/r3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v5}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    goto :goto_109

    :cond_104
    move-object/from16 v19, v0

    const/4 v8, 0x0

    const/16 v16, 0x0

    :goto_109
    instance-of v0, v10, Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-eqz v0, :cond_171

    move-object v0, v10

    check-cast v0, Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v0, :cond_115

    goto :goto_117

    :cond_115
    move-object/from16 v0, v16

    :goto_117
    iget-object v0, v0, Lnh/u;->b:Lng/e;

    invoke-virtual {v0, v2}, Lng/e;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_159

    check-cast v10, Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v10, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v0, :cond_126

    goto :goto_128

    :cond_126
    move-object/from16 v0, v16

    :goto_128
    invoke-virtual {v0}, Lnh/u;->g()Z

    move-result v0

    if-eqz v0, :cond_140

    invoke-virtual {v9}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcc/j;

    iget-object v0, v0, Lcc/j;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_171

    :cond_140
    if-eqz v19, :cond_147

    invoke-virtual/range {v19 .. v19}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_155

    :cond_147
    invoke-virtual {v9}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcc/j;

    iget-object v0, v0, Lcc/j;->a:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    :goto_155
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_171

    :cond_159
    if-eqz v19, :cond_160

    invoke-virtual/range {v19 .. v19}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_16e

    :cond_160
    invoke-virtual {v9}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcc/j;

    iget-object v0, v0, Lcc/j;->a:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    :goto_16e
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_171
    :goto_171
    new-instance v9, Lkotlin/jvm/internal/a0;

    invoke-direct {v9}, Lkotlin/jvm/internal/a0;-><init>()V

    sget-object v0, Lsh/p3;->v:Landroid/util/LruCache;

    iget-object v1, v2, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcc/j;

    if-eqz v0, :cond_1d8

    iget-object v1, v0, Lcc/j;->b:Ljava/lang/Object;

    invoke-virtual {v11}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-nez v5, :cond_191

    goto :goto_1cf

    :cond_191
    sget-object v5, Lag/g0;->c:Lcc/n;

    iget-object v5, v0, Lcc/j;->a:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v13

    const/16 v5, 0xa

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v5}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v17

    add-long v17, v17, v13

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    sget-wide v19, Lag/g0;->a:J

    add-long v13, v13, v19

    cmp-long v5, v17, v13

    if-gez v5, :cond_1b4

    goto :goto_1cf

    :cond_1b4
    check-cast v1, Lng/h;

    invoke-virtual {v1}, Lng/h;->u()J

    move-result-wide v13

    invoke-virtual {v1}, Lng/h;->v()J

    move-result-wide v17

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v19

    sget-wide v21, Lag/g0;->a:J

    add-long v19, v19, v21

    cmp-long v1, v13, v19

    if-gtz v1, :cond_1cf

    cmp-long v1, v19, v17

    if-gtz v1, :cond_1cf

    goto :goto_1d1

    :cond_1cf
    :goto_1cf
    move-object/from16 v0, v16

    :goto_1d1
    if-eqz v0, :cond_1d8

    iget-object v0, v0, Lcc/j;->b:Ljava/lang/Object;

    check-cast v0, Lng/h;

    goto :goto_1da

    :cond_1d8
    move-object/from16 v0, v16

    :goto_1da
    iput-object v0, v9, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    if-nez v0, :cond_216

    invoke-virtual {v11}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_216

    invoke-static/range {v16 .. v16}, Lvh/m1;->p(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_203

    sget-object v0, Lag/g0;->c:Lcc/n;

    new-instance v0, Loh/g;

    move-object v1, v7

    move-object v5, v12

    invoke-direct/range {v0 .. v5}, Loh/g;-><init>(Lsh/p3;Lng/e;Lsh/p3$j;Lsh/p3$d;Lng/c;)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    move-object/from16 v4, p0

    move-object/from16 v3, p1

    move-object/from16 v2, p2

    goto :goto_217

    :cond_203
    move-object v1, v7

    sget-object v0, Lag/g0;->c:Lcc/n;

    new-instance v0, Lah/n3;

    const/4 v5, 0x4

    move-object/from16 v4, p0

    move-object/from16 v3, p1

    move-object/from16 v2, p2

    invoke-direct/range {v0 .. v5}, Lah/n3;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    goto :goto_217

    :cond_216
    move-object v1, v7

    :goto_217
    iget-object v0, v9, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v0, Lng/h;

    invoke-virtual {v4, v3, v2, v0, v12}, Lsh/p3$d;->g(Lsh/p3$j;Lng/e;Lng/h;Lng/c;)V

    if-eqz v6, :cond_237

    iget-object v0, v3, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isInTouchMode()Z

    move-result v0

    if-eqz v0, :cond_22a

    const/4 v14, 0x0

    goto :goto_22c

    :cond_22a
    const/16 v14, 0x8

    :goto_22c
    invoke-virtual {v6, v14}, Landroid/view/View;->setVisibility(I)V

    new-instance v0, Lsh/s3;

    invoke-direct {v0, v9, v12, v2, v1}, Lsh/s3;-><init>(Lkotlin/jvm/internal/a0;Lng/c;Lng/e;Lsh/p3;)V

    invoke-virtual {v6, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_237
    iget-object v0, v3, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance v5, Lsh/t3;

    invoke-direct {v5, v9, v12, v2, v1}, Lsh/t3;-><init>(Lkotlin/jvm/internal/a0;Lng/c;Lng/e;Lsh/p3;)V

    invoke-virtual {v0, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static/range {v16 .. v16}, Lvh/m1;->p(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_293

    invoke-virtual {v11}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_293

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/16 v0, 0x3c

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    const-wide/16 v7, 0x3e8

    long-to-double v7, v7

    mul-double v5, v5, v7

    double-to-long v5, v5

    iget-object v0, v1, Lsh/p3;->b:Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;

    if-eqz v0, :cond_26f

    new-instance v15, Ljava/lang/ref/WeakReference;

    invoke-direct {v15, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    goto :goto_271

    :cond_26f
    move-object/from16 v15, v16

    :goto_271
    new-instance v0, Lsh/p3$d$a;

    invoke-direct {v0, v15, v3, v2, v4}, Lsh/p3$d$a;-><init>(Ljava/lang/ref/WeakReference;Lsh/p3$j;Lng/e;Lsh/p3$d;)V

    const-wide/16 v1, 0x0

    cmp-long v3, v5, v1

    if-gtz v3, :cond_288

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_288
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_293
    return-void
.end method

###### Class sh.p3.d.a (sh.p3$d$a)
.class public final Lsh/p3$d$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Lsh/p3$j;

.field public final synthetic c:Lng/e;

.field public final synthetic d:Lsh/p3$d;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Lsh/p3$j;Lng/e;Lsh/p3$d;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/p3$d$a;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lsh/p3$d$a;->b:Lsh/p3$j;

    iput-object p3, p0, Lsh/p3$d$a;->c:Lng/e;

    iput-object p4, p0, Lsh/p3$d$a;->d:Lsh/p3$d;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    iget-object v2, p0, Lsh/p3$d$a;->c:Lng/e;

    iget-object v3, p0, Lsh/p3$d$a;->b:Lsh/p3$j;

    :try_start_4
    iget-object v0, p0, Lsh/p3$d$a;->a:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_11

    goto :goto_44

    :cond_11
    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_1a

    goto :goto_44

    :catch_18
    move-exception v0

    goto :goto_45

    :cond_1a
    iget-object v0, v3, Lsh/p3$j;->k:Ljava/lang/String;

    iget-object v1, v2, Lng/e;->c:Ljava/lang/String;

    iget v4, v2, Lng/e;->m:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_44

    iget-object v4, p0, Lsh/p3$d$a;->d:Lsh/p3$d;

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object v1, v4, Lsh/p3$d;->c:Lsh/p3;

    new-instance v0, Lah/n3;

    const/4 v5, 0x4

    invoke-direct/range {v0 .. v5}, Lah/n3;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V
    :try_end_44
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_44} :catch_18

    :cond_44
    :goto_44
    return-void

    :goto_45
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.s3 (sh.s3)
.class public final synthetic Lsh/s3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lsh/p3;

.field public final synthetic b:Lng/c;

.field public final synthetic c:Lng/e;

.field public final synthetic d:Lkotlin/jvm/internal/a0;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/internal/a0;Lng/c;Lng/e;Lsh/p3;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p4, p0, Lsh/s3;->a:Lsh/p3;

    iput-object p2, p0, Lsh/s3;->b:Lng/c;

    iput-object p3, p0, Lsh/s3;->c:Lng/e;

    iput-object p1, p0, Lsh/s3;->d:Lkotlin/jvm/internal/a0;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 8

    iget-object p1, p0, Lsh/s3;->d:Lkotlin/jvm/internal/a0;

    iget-object v3, p1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    const/4 v4, 0x0

    const/16 v5, 0x18

    iget-object v0, p0, Lsh/s3;->a:Lsh/p3;

    iget-object v1, p0, Lsh/s3;->b:Lng/c;

    iget-object v2, p0, Lsh/s3;->c:Lng/e;

    invoke-static/range {v0 .. v5}, Lsh/p3;->h(Lsh/p3;Lng/c;Lng/e;Ljava/lang/Object;Lsh/n3;I)V

    return-void
.end method

###### Class sh.t3 (sh.t3)
.class public final synthetic Lsh/t3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lsh/p3;

.field public final synthetic b:Lng/e;

.field public final synthetic c:Lkotlin/jvm/internal/a0;

.field public final synthetic d:Lng/c;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/internal/a0;Lng/c;Lng/e;Lsh/p3;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p4, p0, Lsh/t3;->a:Lsh/p3;

    iput-object p3, p0, Lsh/t3;->b:Lng/e;

    iput-object p1, p0, Lsh/t3;->c:Lkotlin/jvm/internal/a0;

    iput-object p2, p0, Lsh/t3;->d:Lng/c;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 12

    sget-object p1, Lag/g0;->c:Lcc/n;

    iget-object p1, p0, Lsh/t3;->a:Lsh/p3;

    iget-wide v0, p1, Lsh/p3;->o:J

    iget-object v2, p1, Lsh/p3;->h:Lcc/n;

    iget-object v3, p1, Lsh/p3;->g:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    const/16 v4, 0x3e8

    int-to-long v4, v4

    add-long/2addr v0, v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v4, v6

    cmp-long v6, v0, v4

    if-gez v6, :cond_a6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v0, v4

    iput-wide v0, p1, Lsh/p3;->p:J

    iget-object v0, p1, Lsh/p3;->l:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iget-object v1, p0, Lsh/t3;->b:Lng/e;

    if-eqz v0, :cond_42

    iget-object v0, p1, Lsh/p3;->m:Lng/e;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_42

    iput-object v1, p1, Lsh/p3;->m:Lng/e;

    if-eqz v3, :cond_a6

    invoke-static {v3, v1}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->i(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;Lng/e;)V

    return-void

    :cond_42
    sget-object v0, Lsh/p3;->v:Landroid/util/LruCache;

    invoke-static {}, Lsh/p3$a;->a()V

    if-eqz v3, :cond_4c

    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->k()V

    :cond_4c
    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    iget-object v3, p0, Lsh/t3;->d:Lng/c;

    if-eqz v0, :cond_9a

    iget-boolean v0, v1, Lng/e;->k:Z

    if-eqz v0, :cond_9a

    iget-object v0, p0, Lsh/t3;->c:Lkotlin/jvm/internal/a0;

    iget-object v4, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    if-nez v4, :cond_65

    goto :goto_9a

    :cond_65
    const-string v4, "live_warp"

    iget-object v5, v1, Lng/e;->c:Ljava/lang/String;

    invoke-static {v4, v5}, Log/b0;->m(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    const-wide/32 v4, 0x36ee80

    long-to-double v4, v4

    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v6

    mul-double v6, v6, v4

    double-to-long v4, v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sget-wide v8, Lag/g0;->a:J

    add-long/2addr v6, v8

    sub-long/2addr v6, v4

    iget-object v2, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v2, Lng/h;

    invoke-virtual {v2}, Lng/h;->u()J

    move-result-wide v4

    sub-long/2addr v6, v4

    iget-object p1, p1, Lsh/p3;->e:Lpc/r;

    iget-object v0, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {p1, v3, v1, v0, v2}, Lpc/r;->a(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_9a
    :goto_9a
    const-string v0, "live_channel"

    iget-object v2, v1, Lng/e;->c:Ljava/lang/String;

    invoke-static {v0, v2}, Log/b0;->m(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p1, Lsh/p3;->d:Lpc/p;

    invoke-interface {p1, v3, v1}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_a6
    return-void
.end method

###### Class sh.p3.e (sh.p3$e)
.class public final Lsh/p3$e;
.super Lmh/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "e"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lmh/a<",
        "Lsh/p3$k;",
        "Lcc/j<",
        "+",
        "Ljava/lang/Long;",
        "+",
        "Ljava/lang/String;",
        ">;>;"
    }
.end annotation


# instance fields
.field public final synthetic c:Lsh/p3;


# direct methods
.method public constructor <init>(Lsh/p3;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lsh/p3$e;->c:Lsh/p3;

    iget-object p1, p1, Lsh/p3;->q:Lsh/k3;

    iget p1, p1, Lsh/k3;->q:I

    new-instance v0, Lsh/s1;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lsh/s1;-><init>(I)V

    invoke-direct {p0, p1, v0}, Lmh/a;-><init>(ILpc/l;)V

    return-void
.end method


# virtual methods
.method public final e(Landroidx/recyclerview/widget/RecyclerView$d0;Ljava/lang/Object;)V
    .registers 11

    check-cast p1, Lsh/p3$k;

    check-cast p2, Lcc/j;

    iget-object v0, p1, Lsh/p3$k;->b:Landroid/widget/TextView;

    iget-object v1, p2, Lcc/j;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v5}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v6

    sub-long/2addr v2, v6

    invoke-static {v2, v3}, Lvh/j1;->l(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_35

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130536

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_7c

    :cond_35
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v2, v6

    invoke-static {v2, v3}, Lvh/j1;->l(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_54

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1304fa

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_7c

    :cond_54
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v2, v6

    invoke-static {v5}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v5

    add-long/2addr v5, v2

    invoke-static {v5, v6}, Lvh/j1;->l(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_78

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1304fc

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_7c

    :cond_78
    iget-object v1, p2, Lcc/j;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    :goto_7c
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_a3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v5

    if-eqz v5, :cond_9b

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v5

    invoke-static {v3, v5}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    goto :goto_9f

    :cond_9b
    invoke-static {v3}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v3

    :goto_9f
    invoke-static {v2, v3, v1, v4}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    :cond_a3
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lsh/p3$e;->c:Lsh/p3;

    iget-object v1, v0, Lsh/p3;->q:Lsh/k3;

    iget-object v2, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    invoke-virtual {v1, v2, p2, v4}, Lsh/k3;->f(Landroid/view/View;Ljava/lang/Object;Z)V

    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance v1, Lsh/w3;

    invoke-direct {v1, v0, p2}, Lsh/w3;-><init>(Lsh/p3;Lcc/j;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

###### Class sh.w3 (sh.w3)
.class public final synthetic Lsh/w3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lsh/p3;

.field public final synthetic b:Lcc/j;


# direct methods
.method public synthetic constructor <init>(Lsh/p3;Lcc/j;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/w3;->a:Lsh/p3;

    iput-object p2, p0, Lsh/w3;->b:Lcc/j;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, Lsh/w3;->a:Lsh/p3;

    iget-object v0, p1, Lsh/p3;->q:Lsh/k3;

    iget-boolean v0, v0, Lsh/k3;->j:Z

    if-nez v0, :cond_d

    iget-object v0, p0, Lsh/w3;->b:Lcc/j;

    invoke-virtual {p1, v0}, Lsh/p3;->j(Lcc/j;)V

    :cond_d
    return-void
.end method

###### Class sh.p3.f (sh.p3$f)
.class public final Lsh/p3$f;
.super Lmh/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "f"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lmh/a<",
        "Lsh/p3$k;",
        "Lcc/j<",
        "+",
        "Ljava/lang/Long;",
        "+",
        "Ljava/lang/String;",
        ">;>;"
    }
.end annotation


# instance fields
.field public final synthetic c:Lsh/p3;


# direct methods
.method public constructor <init>(Lsh/p3;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lsh/p3$f;->c:Lsh/p3;

    new-instance p1, Log/q;

    const/4 v0, 0x5

    invoke-direct {p1, v0}, Log/q;-><init>(I)V

    const v0, 0x7f0d0056

    invoke-direct {p0, v0, p1}, Lmh/a;-><init>(ILpc/l;)V

    return-void
.end method


# virtual methods
.method public final e(Landroidx/recyclerview/widget/RecyclerView$d0;Ljava/lang/Object;)V
    .registers 7

    check-cast p1, Lsh/p3$k;

    check-cast p2, Lcc/j;

    iget-object v0, p1, Lsh/p3$k;->b:Landroid/widget/TextView;

    iget-object v1, p2, Lcc/j;->a:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    invoke-static {v1, v2}, Lvh/j1;->k(J)J

    move-result-wide v1

    sget-object v3, Lvh/j1;->m:Lvh/j1$c;

    invoke-virtual {v3}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/text/SimpleDateFormat;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/text/Format;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lsh/p3$f;->c:Lsh/p3;

    iget-object v1, v0, Lsh/p3;->q:Lsh/k3;

    iget-object v2, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    const/4 v3, 0x1

    invoke-virtual {v1, v2, p2, v3}, Lsh/k3;->f(Landroid/view/View;Ljava/lang/Object;Z)V

    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance v1, Loh/q1;

    const/4 v2, 0x1

    invoke-direct {v1, v2, v0, p2}, Loh/q1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

###### Class sh.p3.g (sh.p3$g)
.class public final Lsh/p3$g;
.super Lmh/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "g"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lmh/a<",
        "Lsh/p3$l;",
        "Lng/h;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic c:Lsh/p3;


# direct methods
.method public constructor <init>(Lsh/p3;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lsh/p3$g;->c:Lsh/p3;

    iget-object p1, p1, Lsh/p3;->q:Lsh/k3;

    iget p1, p1, Lsh/k3;->o:I

    new-instance v0, Log/p;

    const/16 v1, 0xe

    invoke-direct {v0, v1}, Log/p;-><init>(I)V

    invoke-direct {p0, p1, v0}, Lmh/a;-><init>(ILpc/l;)V

    return-void
.end method


# virtual methods
.method public final e(Landroidx/recyclerview/widget/RecyclerView$d0;Ljava/lang/Object;)V
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, Lsh/p3$l;

    move-object/from16 v2, p2

    check-cast v2, Lng/h;

    invoke-virtual {v2}, Lng/h;->v()J

    move-result-wide v3

    sget-object v5, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v5, v7

    const/4 v7, 0x4

    const-string v8, "   "

    const-string v9, "-"

    const/4 v10, 0x1

    const/16 v11, 0x8

    const/4 v12, 0x0

    cmp-long v13, v3, v5

    if-gez v13, :cond_a9

    iget-object v3, v1, Lsh/p3$l;->b:Lnet/steamcrafted/materialiconlib/MaterialIconView;

    invoke-virtual {v3, v12}, Landroid/view/View;->setVisibility(I)V

    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->e:Lah/i0;

    iget-object v4, v2, Lng/h;->a:Ljava/lang/String;

    invoke-static {v3, v4}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v3

    if-eqz v3, :cond_55

    iget-boolean v4, v3, Lng/e;->k:Z

    if-ne v4, v10, :cond_55

    invoke-virtual {v3}, Lng/e;->p()J

    move-result-wide v3

    invoke-virtual {v2}, Lng/h;->u()J

    move-result-wide v5

    cmp-long v13, v3, v5

    if-lez v13, :cond_49

    goto :goto_55

    :cond_49
    iget-object v3, v1, Lsh/p3$l;->b:Lnet/steamcrafted/materialiconlib/MaterialIconView;

    const/16 v4, 0x2d9

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->setIcon(Ljava/lang/Integer;)V

    goto :goto_60

    :cond_55
    :goto_55
    iget-object v3, v1, Lsh/p3$l;->b:Lnet/steamcrafted/materialiconlib/MaterialIconView;

    const/16 v4, 0xef

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->setIcon(Ljava/lang/Integer;)V

    :goto_60
    iget-object v3, v1, Lsh/p3$l;->d:Landroid/widget/TextView;

    if-eqz v3, :cond_8f

    invoke-virtual {v2}, Lng/h;->u()J

    move-result-wide v4

    sget-boolean v6, Lvh/j1;->a:Z

    invoke-static {v4, v5, v6}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Lng/h;->v()J

    move-result-wide v5

    sget-boolean v13, Lvh/j1;->a:Z

    invoke-static {v5, v6, v13}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2}, Lng/h;->u()J

    move-result-wide v13

    iget-object v6, v0, Lsh/p3$g;->c:Lsh/p3;

    iget-object v6, v6, Lsh/p3;->a:Landroid/app/Activity;

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-static {v13, v14, v6}, Lvh/j1;->d(JLandroid/content/res/Resources;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v9, v5, v8, v6}, Landroidx/appcompat/app/s;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_8f
    iget-object v3, v1, Lsh/p3$l;->e:Landroid/widget/TextView;

    if-eqz v3, :cond_a0

    invoke-virtual {v2}, Lng/h;->u()J

    move-result-wide v4

    sget-boolean v6, Lvh/j1;->a:Z

    invoke-static {v4, v5, v6}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_a0
    iget-object v3, v1, Lsh/p3$l;->c:Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;

    if-eqz v3, :cond_187

    invoke-virtual {v3, v11}, Landroid/view/View;->setVisibility(I)V

    goto/16 :goto_187

    :cond_a9
    invoke-virtual {v2}, Lng/h;->u()J

    move-result-wide v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v13, Lag/g0;->a:J

    add-long/2addr v5, v13

    cmp-long v13, v3, v5

    if-gez v13, :cond_119

    iget-object v3, v1, Lsh/p3$l;->b:Lnet/steamcrafted/materialiconlib/MaterialIconView;

    invoke-virtual {v3, v12}, Landroid/view/View;->setVisibility(I)V

    iget-object v3, v1, Lsh/p3$l;->b:Lnet/steamcrafted/materialiconlib/MaterialIconView;

    const/16 v4, 0x7f2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->setIcon(Ljava/lang/Integer;)V

    iget-object v3, v1, Lsh/p3$l;->d:Landroid/widget/TextView;

    if-eqz v3, :cond_f5

    invoke-virtual {v2}, Lng/h;->u()J

    move-result-wide v4

    sget-boolean v6, Lvh/j1;->a:Z

    invoke-static {v4, v5, v6}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Lng/h;->v()J

    move-result-wide v5

    sget-boolean v8, Lvh/j1;->a:Z

    invoke-static {v5, v6, v8}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_f5
    iget-object v3, v1, Lsh/p3$l;->e:Landroid/widget/TextView;

    if-eqz v3, :cond_106

    invoke-virtual {v2}, Lng/h;->u()J

    move-result-wide v4

    sget-boolean v6, Lvh/j1;->a:Z

    invoke-static {v4, v5, v6}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_106
    iget-object v3, v1, Lsh/p3$l;->c:Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;

    if-eqz v3, :cond_10d

    invoke-virtual {v3, v12}, Landroid/view/View;->setVisibility(I)V

    :cond_10d
    iget-object v3, v1, Lsh/p3$l;->c:Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;

    if-eqz v3, :cond_187

    sget v4, Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;->e:I

    const-wide/16 v4, 0x0

    invoke-virtual {v3, v2, v4, v5}, Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;->b(Lng/h;J)V

    goto :goto_187

    :cond_119
    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->g:Lah/q5;

    invoke-virtual {v2}, Lng/h;->A()Lfg/c;

    move-result-object v4

    invoke-virtual {v3, v4}, Lah/q5;->f(Lfg/c;)Z

    move-result v3

    if-eqz v3, :cond_13b

    iget-object v3, v1, Lsh/p3$l;->b:Lnet/steamcrafted/materialiconlib/MaterialIconView;

    invoke-virtual {v3, v12}, Landroid/view/View;->setVisibility(I)V

    iget-object v3, v1, Lsh/p3$l;->b:Lnet/steamcrafted/materialiconlib/MaterialIconView;

    const/16 v4, 0x1f

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->setIcon(Ljava/lang/Integer;)V

    goto :goto_140

    :cond_13b
    iget-object v3, v1, Lsh/p3$l;->b:Lnet/steamcrafted/materialiconlib/MaterialIconView;

    invoke-virtual {v3, v7}, Landroid/view/View;->setVisibility(I)V

    :goto_140
    iget-object v3, v1, Lsh/p3$l;->d:Landroid/widget/TextView;

    if-eqz v3, :cond_16f

    invoke-virtual {v2}, Lng/h;->u()J

    move-result-wide v4

    sget-boolean v6, Lvh/j1;->a:Z

    invoke-static {v4, v5, v6}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Lng/h;->v()J

    move-result-wide v5

    sget-boolean v13, Lvh/j1;->a:Z

    invoke-static {v5, v6, v13}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2}, Lng/h;->u()J

    move-result-wide v13

    iget-object v6, v0, Lsh/p3$g;->c:Lsh/p3;

    iget-object v6, v6, Lsh/p3;->a:Landroid/app/Activity;

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-static {v13, v14, v6}, Lvh/j1;->d(JLandroid/content/res/Resources;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v9, v5, v8, v6}, Landroidx/appcompat/app/s;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_16f
    iget-object v3, v1, Lsh/p3$l;->e:Landroid/widget/TextView;

    if-eqz v3, :cond_180

    invoke-virtual {v2}, Lng/h;->u()J

    move-result-wide v4

    sget-boolean v6, Lvh/j1;->a:Z

    invoke-static {v4, v5, v6}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_180
    iget-object v3, v1, Lsh/p3$l;->c:Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;

    if-eqz v3, :cond_187

    invoke-virtual {v3, v11}, Landroid/view/View;->setVisibility(I)V

    :cond_187
    :goto_187
    iget-object v3, v0, Lsh/p3$g;->c:Lsh/p3;

    iget-object v3, v3, Lsh/p3;->a:Landroid/app/Activity;

    instance-of v4, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;

    const/4 v5, 0x0

    if-eqz v4, :cond_1a2

    check-cast v3, Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v3, :cond_197

    goto :goto_198

    :cond_197
    move-object v3, v5

    :goto_198
    iget-object v3, v3, Lnh/u;->d:Lng/h;

    invoke-static {v3, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1a2

    const/4 v3, 0x1

    goto :goto_1a3

    :cond_1a2
    const/4 v3, 0x0

    :goto_1a3
    if-eqz v3, :cond_1cd

    iget-object v4, v1, Lsh/p3$l;->b:Lnet/steamcrafted/materialiconlib/MaterialIconView;

    invoke-virtual {v4, v12}, Landroid/view/View;->setVisibility(I)V

    iget-object v4, v1, Lsh/p3$l;->b:Lnet/steamcrafted/materialiconlib/MaterialIconView;

    const/16 v6, 0x40b

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v6}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->setIcon(Ljava/lang/Integer;)V

    iget-object v4, v1, Lsh/p3$l;->b:Lnet/steamcrafted/materialiconlib/MaterialIconView;

    iget-object v6, v0, Lsh/p3$g;->c:Lsh/p3;

    iget-object v6, v6, Lsh/p3;->s:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcc/j;

    iget-object v6, v6, Lcc/j;->b:Ljava/lang/Object;

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    invoke-virtual {v4, v6}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->setColor(I)V

    goto :goto_1ea

    :cond_1cd
    iget-object v4, v0, Lsh/p3$g;->c:Lsh/p3;

    iget-object v6, v4, Lsh/p3;->a:Landroid/app/Activity;

    instance-of v6, v6, Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-eqz v6, :cond_1ea

    iget-object v6, v1, Lsh/p3$l;->b:Lnet/steamcrafted/materialiconlib/MaterialIconView;

    iget-object v4, v4, Lsh/p3;->s:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcc/j;

    iget-object v4, v4, Lcc/j;->a:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    invoke-virtual {v6, v4}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->setColor(I)V

    :cond_1ea
    :goto_1ea
    iget-object v4, v1, Lsh/p3$l;->f:Landroid/widget/TextView;

    sget-boolean v6, Ljg/d;->a:Z

    if-eqz v6, :cond_1f5

    invoke-static {}, Ljg/d;->a()Ljava/lang/String;

    move-result-object v6

    goto :goto_202

    :cond_1f5
    iget-object v6, v1, Lsh/p3$l;->g:Landroid/widget/TextView;

    if-nez v6, :cond_1fe

    invoke-virtual {v2}, Lng/h;->r()Ljava/lang/String;

    move-result-object v6

    goto :goto_202

    :cond_1fe
    invoke-virtual {v2}, Lng/h;->k()Ljava/lang/String;

    move-result-object v6

    :goto_202
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v4, v1, Lsh/p3$l;->f:Landroid/widget/TextView;

    if-eqz v3, :cond_21d

    iget-object v3, v0, Lsh/p3$g;->c:Lsh/p3;

    iget-object v3, v3, Lsh/p3;->s:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcc/j;

    iget-object v3, v3, Lcc/j;->b:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    goto/16 :goto_290

    :cond_21d
    iget-object v3, v0, Lsh/p3$g;->c:Lsh/p3;

    iget-object v3, v3, Lsh/p3;->a:Landroid/app/Activity;

    instance-of v6, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-eqz v6, :cond_254

    check-cast v3, Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v3, :cond_22d

    move-object v6, v3

    goto :goto_22e

    :cond_22d
    move-object v6, v5

    :goto_22e
    iget-object v6, v6, Lnh/u;->d:Lng/h;

    if-eqz v6, :cond_254

    if-eqz v3, :cond_235

    move-object v5, v3

    :cond_235
    iget-object v3, v5, Lnh/u;->b:Lng/e;

    iget-object v3, v3, Lng/e;->a:Ljava/lang/String;

    iget-object v5, v2, Lng/h;->a:Ljava/lang/String;

    invoke-static {v3, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_254

    iget-object v3, v0, Lsh/p3$g;->c:Lsh/p3;

    iget-object v3, v3, Lsh/p3;->s:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcc/j;

    iget-object v3, v3, Lcc/j;->a:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    goto :goto_290

    :cond_254
    invoke-virtual {v2}, Lng/h;->u()J

    move-result-wide v5

    invoke-virtual {v2}, Lng/h;->v()J

    move-result-wide v8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    sget-wide v15, Lag/g0;->a:J

    add-long/2addr v13, v15

    cmp-long v3, v5, v13

    if-gtz v3, :cond_27e

    cmp-long v3, v13, v8

    if-gtz v3, :cond_27e

    iget-object v3, v0, Lsh/p3$g;->c:Lsh/p3;

    iget-object v3, v3, Lsh/p3;->s:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcc/j;

    iget-object v3, v3, Lcc/j;->b:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    goto :goto_290

    :cond_27e
    iget-object v3, v0, Lsh/p3$g;->c:Lsh/p3;

    iget-object v3, v3, Lsh/p3;->s:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcc/j;

    iget-object v3, v3, Lcc/j;->a:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    :goto_290
    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v3, v1, Lsh/p3$l;->g:Landroid/widget/TextView;

    if-eqz v3, :cond_38b

    invoke-virtual {v3, v12}, Landroid/view/View;->setVisibility(I)V

    iget v3, v2, Lng/h;->h:I

    const-string v4, " \u2014 "

    const-string v5, "."

    const-string v6, " "

    const v8, 0x7f13005d

    if-eqz v3, :cond_2e4

    iget v9, v2, Lng/h;->i:I

    if-eqz v9, :cond_2e4

    iget-object v9, v2, Lng/h;->j:Ljava/lang/String;

    if-eqz v9, :cond_2e4

    iget-object v3, v1, Lsh/p3$l;->g:Landroid/widget/TextView;

    sget-object v7, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    iget v8, v2, Lng/h;->h:I

    iget v9, v2, Lng/h;->i:I

    iget-object v13, v2, Lng/h;->j:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_38b

    :cond_2e4
    if-eqz v3, :cond_317

    iget v3, v2, Lng/h;->i:I

    if-eqz v3, :cond_317

    iget-object v3, v1, Lsh/p3$l;->g:Landroid/widget/TextView;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    iget v7, v2, Lng/h;->h:I

    iget v8, v2, Lng/h;->i:I

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_38b

    :cond_317
    iget v3, v2, Lng/h;->i:I

    if-eqz v3, :cond_34b

    iget-object v5, v2, Lng/h;->j:Ljava/lang/String;

    if-eqz v5, :cond_34b

    iget-object v3, v1, Lsh/p3$l;->g:Landroid/widget/TextView;

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    iget v7, v2, Lng/h;->i:I

    iget-object v8, v2, Lng/h;->j:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_38b

    :cond_34b
    if-eqz v3, :cond_371

    iget-object v3, v1, Lsh/p3$l;->g:Landroid/widget/TextView;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    iget v5, v2, Lng/h;->i:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_38b

    :cond_371
    iget-object v3, v2, Lng/h;->j:Ljava/lang/String;

    if-eqz v3, :cond_37b

    iget-object v4, v1, Lsh/p3$l;->g:Landroid/widget/TextView;

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_38b

    :cond_37b
    iget-object v3, v1, Lsh/p3$l;->g:Landroid/widget/TextView;

    iget-object v4, v0, Lsh/p3$g;->c:Lsh/p3;

    iget-object v4, v4, Lsh/p3;->q:Lsh/k3;

    iget-boolean v4, v4, Lsh/k3;->l:Z

    if-eqz v4, :cond_386

    goto :goto_388

    :cond_386
    const/16 v7, 0x8

    :goto_388
    invoke-virtual {v3, v7}, Landroid/view/View;->setVisibility(I)V

    :cond_38b
    :goto_38b
    iget-object v3, v1, Lsh/p3$l;->h:Landroid/view/View;

    if-eqz v3, :cond_3ab

    iget-object v4, v1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->isInTouchMode()Z

    move-result v4

    if-eqz v4, :cond_39c

    iget-object v4, v2, Lng/h;->k:Lfg/c;

    if-eqz v4, :cond_39c

    const/4 v11, 0x0

    :cond_39c
    invoke-virtual {v3, v11}, Landroid/view/View;->setVisibility(I)V

    iget-object v3, v1, Lsh/p3$l;->h:Landroid/view/View;

    iget-object v4, v0, Lsh/p3$g;->c:Lsh/p3;

    new-instance v5, Lsh/x3;

    invoke-direct {v5, v2, v4}, Lsh/x3;-><init>(Lng/h;Lsh/p3;)V

    invoke-virtual {v3, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_3ab
    iget-object v3, v0, Lsh/p3$g;->c:Lsh/p3;

    iget-object v4, v3, Lsh/p3;->q:Lsh/k3;

    iget-object v5, v1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    iget-object v3, v3, Lsh/p3;->g:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    if-nez v3, :cond_3b6

    goto :goto_3b7

    :cond_3b6
    const/4 v10, 0x0

    :goto_3b7
    invoke-virtual {v4, v5, v2, v10}, Lsh/k3;->f(Landroid/view/View;Ljava/lang/Object;Z)V

    iget-object v1, v1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    iget-object v3, v0, Lsh/p3$g;->c:Lsh/p3;

    new-instance v4, Lsh/y3;

    invoke-direct {v4, v12, v3, v2}, Lsh/y3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

###### Class sh.x3 (sh.x3)
.class public final synthetic Lsh/x3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lng/h;

.field public final synthetic b:Lsh/p3;


# direct methods
.method public synthetic constructor <init>(Lng/h;Lsh/p3;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/x3;->a:Lng/h;

    iput-object p2, p0, Lsh/x3;->b:Lsh/p3;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    new-instance p1, Lsh/n;

    iget-object v0, p0, Lsh/x3;->a:Lng/h;

    iget-object v1, v0, Lng/h;->k:Lfg/c;

    const/4 v2, 0x0

    invoke-direct {p1, v0, v1, v2}, Lsh/n;-><init>(Ljava/lang/Object;Lfg/c;Z)V

    iget-object v0, p0, Lsh/x3;->b:Lsh/p3;

    iget-object v0, v0, Lsh/p3;->a:Landroid/app/Activity;

    invoke-virtual {p1, v0}, Lsh/n;->m(Landroid/app/Activity;)V

    return-void
.end method

###### Class sh.p3.h (sh.p3$h)
.class public final Lsh/p3$h;
.super Landroidx/recyclerview/widget/RecyclerView$d0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "h"
.end annotation


# instance fields
.field public final b:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$d0;-><init>(Landroid/view/View;)V

    const v0, 0x7f0a0230

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lsh/p3$h;->b:Landroid/widget/TextView;

    return-void
.end method

###### Class sh.p3.i (sh.p3$i)
.class public final Lsh/p3$i;
.super Landroidx/recyclerview/widget/RecyclerView$d0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "i"
.end annotation


# instance fields
.field public final b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

.field public final c:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$d0;-><init>(Landroid/view/View;)V

    const v0, 0x7f0a0448

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    iput-object v0, p0, Lsh/p3$i;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    const v0, 0x7f0a0449

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lsh/p3$i;->c:Landroid/widget/TextView;

    return-void
.end method

###### Class sh.p3.j (sh.p3$j)
.class public final Lsh/p3$j;
.super Landroidx/recyclerview/widget/RecyclerView$d0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "j"
.end annotation


# instance fields
.field public final b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

.field public final c:Landroid/widget/TextView;

.field public final d:Landroid/widget/TextView;

.field public final e:Landroid/widget/TextView;

.field public final f:Landroid/widget/TextView;

.field public final g:Landroid/widget/TextView;

.field public final h:Landroid/widget/TextView;

.field public final i:Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;

.field public final j:Landroid/view/View;

.field public k:Ljava/lang/String;

.field public l:Ljava/lang/String;

.field public final m:Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;

.field public final n:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Lsh/p3;Landroid/view/View;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    iget-object v0, p1, Lsh/p3;->a:Landroid/app/Activity;

    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$d0;-><init>(Landroid/view/View;)V

    const v1, 0x7f0a0a84

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    iput-object v1, p0, Lsh/p3$j;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    const v1, 0x7f0a0466

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lsh/p3$j;->c:Landroid/widget/TextView;

    const v1, 0x7f0a0477

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lsh/p3$j;->d:Landroid/widget/TextView;

    const v2, 0x7f0a106a

    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lsh/p3$j;->e:Landroid/widget/TextView;

    const v3, 0x7f0a1067

    invoke-virtual {p2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, p0, Lsh/p3$j;->f:Landroid/widget/TextView;

    const v3, 0x7f0a1068

    invoke-virtual {p2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, p0, Lsh/p3$j;->g:Landroid/widget/TextView;

    const v3, 0x7f0a1069

    invoke-virtual {p2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, p0, Lsh/p3$j;->h:Landroid/widget/TextView;

    const v3, 0x7f0a1066

    invoke-virtual {p2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;

    iput-object v3, p0, Lsh/p3$j;->i:Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;

    const v3, 0x7f0a0363

    invoke-virtual {p2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iput-object v3, p0, Lsh/p3$j;->j:Landroid/view/View;

    const v3, 0x7f0a0ab7

    invoke-virtual {p2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;

    iput-object p2, p0, Lsh/p3$j;->m:Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;

    sget-object v3, Lkg/d3;->e:Lcc/n;

    sget-object v3, Lkg/g3;->i0:Lkg/g3;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lkg/d3$a;->b(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    if-eqz v3, :cond_87

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v5

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_87
    sget-object v5, Lkg/g3;->j0:Lkg/g3;

    invoke-virtual {v5, v4}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lkg/d3$a;->b(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    if-eqz v4, :cond_a0

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iput-object v4, p0, Lsh/p3$j;->n:Ljava/lang/Integer;

    :cond_a0
    iget-object v4, p1, Lsh/p3;->j:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    if-lez v4, :cond_da

    sget-boolean v4, Lvh/m1;->a:Z

    const v4, 0x7f0402b3

    invoke-static {v4, v0}, Lvh/m1;->d(ILandroid/content/Context;)F

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    if-nez v3, :cond_d0

    iget-object p1, p1, Lsh/p3;->s:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcc/j;

    iget-object p1, p1, Lcc/j;->b:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_d0
    const p1, 0x7f0402b4

    invoke-static {p1, v0}, Lvh/m1;->d(ILandroid/content/Context;)F

    move-result p1

    invoke-virtual {v2, v5, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_da
    invoke-static {p2}, Lcom/google/android/gms/common/api/internal/n;->e(Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;)V

    return-void
.end method

###### Class sh.p3.k (sh.p3$k)
.class public final Lsh/p3$k;
.super Landroidx/recyclerview/widget/RecyclerView$d0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "k"
.end annotation


# instance fields
.field public final b:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$d0;-><init>(Landroid/view/View;)V

    const v0, 0x7f0a0619

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lsh/p3$k;->b:Landroid/widget/TextView;

    return-void
.end method

###### Class sh.p3.l (sh.p3$l)
.class public final Lsh/p3$l;
.super Landroidx/recyclerview/widget/RecyclerView$d0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "l"
.end annotation


# instance fields
.field public final b:Lnet/steamcrafted/materialiconlib/MaterialIconView;

.field public final c:Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;

.field public final d:Landroid/widget/TextView;

.field public final e:Landroid/widget/TextView;

.field public final f:Landroid/widget/TextView;

.field public final g:Landroid/widget/TextView;

.field public final h:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$d0;-><init>(Landroid/view/View;)V

    const v0, 0x7f0a0a84

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lnet/steamcrafted/materialiconlib/MaterialIconView;

    iput-object v0, p0, Lsh/p3$l;->b:Lnet/steamcrafted/materialiconlib/MaterialIconView;

    const v0, 0x7f0a1066

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;

    iput-object v0, p0, Lsh/p3$l;->c:Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;

    const v0, 0x7f0a120b

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lsh/p3$l;->d:Landroid/widget/TextView;

    const v0, 0x7f0a120c

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lsh/p3$l;->e:Landroid/widget/TextView;

    const v0, 0x7f0a106a

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lsh/p3$l;->f:Landroid/widget/TextView;

    const v0, 0x7f0a1067

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lsh/p3$l;->g:Landroid/widget/TextView;

    const v0, 0x7f0a0364

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lsh/p3$l;->h:Landroid/view/View;

    return-void
.end method

###### Class sh.p3.m (sh.p3$m)
.class public final Lsh/p3$m;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Lsh/p3;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Lsh/p3;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/p3$m;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lsh/p3$m;->b:Lsh/p3;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    iget-object v0, p0, Lsh/p3$m;->b:Lsh/p3;

    const/4 v1, 0x0

    :try_start_3
    iget-object v2, p0, Lsh/p3$m;->a:Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_19

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    if-nez v2, :cond_10

    goto :goto_16

    :cond_10
    invoke-virtual {v2}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-nez v2, :cond_19

    :goto_16
    return-void

    :catch_17
    move-exception v0

    goto :goto_52

    :cond_19
    iget-object v2, v0, Lsh/p3;->a:Landroid/app/Activity;

    instance-of v3, v2, Landroidx/activity/ComponentActivity;

    if-eqz v3, :cond_22

    check-cast v2, Landroidx/activity/ComponentActivity;

    goto :goto_23

    :cond_22
    move-object v2, v1

    :goto_23
    if-eqz v2, :cond_4e

    invoke-virtual {v2}, Landroidx/activity/ComponentActivity;->getLifecycle()Landroidx/lifecycle/k;

    move-result-object v2

    if-eqz v2, :cond_4e

    invoke-virtual {v2}, Landroidx/lifecycle/k;->b()Landroidx/lifecycle/k$b;

    move-result-object v2

    if-eqz v2, :cond_4e

    sget-object v3, Landroidx/lifecycle/k$b;->e:Landroidx/lifecycle/k$b;

    invoke-virtual {v2, v3}, Landroidx/lifecycle/k$b;->a(Landroidx/lifecycle/k$b;)Z

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_4e

    iget-object v2, v0, Lsh/p3;->q:Lsh/k3;

    invoke-virtual {v2}, Lsh/k3;->e()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lng/e;

    if-eqz v3, :cond_4b

    iget-object v3, v0, Lsh/p3;->g:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    const/16 v4, 0xc

    invoke-static {v3, v2, v1, v4}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->b(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;Ljava/lang/Object;Lpc/a;I)V

    :cond_4b
    invoke-static {v0, v2}, Lsh/p3;->b(Lsh/p3;Ljava/lang/Object;)V

    :cond_4e
    invoke-virtual {v0}, Lsh/p3;->c()V
    :try_end_51
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_51} :catch_17

    return-void

    :goto_52
    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.p3.n (sh.p3$n)
.class public final Lsh/p3$n;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Lsh/p3;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Lsh/p3;Ljava/lang/Object;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/p3$n;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lsh/p3$n;->b:Lsh/p3;

    iput-object p3, p0, Lsh/p3$n;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    :try_start_0
    iget-object v0, p0, Lsh/p3$n;->a:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_d

    goto :goto_13

    :cond_d
    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_16

    :goto_13
    return-void

    :catch_14
    move-exception v0

    goto :goto_2c

    :cond_16
    iget-object v1, p0, Lsh/p3$n;->b:Lsh/p3;

    iget-object v0, v1, Lsh/p3;->n:Lcc/j;

    iget-object v2, v0, Lcc/j;->a:Ljava/lang/Object;

    check-cast v2, Lng/c;

    iget-object v0, v0, Lcc/j;->b:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Lng/e;

    iget-object v4, p0, Lsh/p3$n;->c:Ljava/lang/Object;

    const/4 v5, 0x0

    const/16 v6, 0x18

    invoke-static/range {v1 .. v6}, Lsh/p3;->h(Lsh/p3;Lng/c;Lng/e;Ljava/lang/Object;Lsh/n3;I)V
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_2b} :catch_14

    return-void

    :goto_2c
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.p3.o (sh.p3$o)
.class public final Lsh/p3$o;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Lsh/p3;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Lsh/p3;Ljava/lang/Object;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/p3$o;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lsh/p3$o;->b:Lsh/p3;

    iput-object p3, p0, Lsh/p3$o;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lsh/p3$o;->a:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_d

    goto :goto_13

    :cond_d
    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_16

    :goto_13
    return-void

    :catch_14
    move-exception v0

    goto :goto_1e

    :cond_16
    iget-object v0, p0, Lsh/p3$o;->b:Lsh/p3;

    iget-object v1, p0, Lsh/p3$o;->c:Ljava/lang/Object;

    invoke-static {v0, v1}, Lsh/p3;->a(Lsh/p3;Ljava/lang/Object;)V
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1d} :catch_14

    return-void

    :goto_1e
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.p3.p (sh.p3$p)
.class public final Lsh/p3$p;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Lsh/p3;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Lsh/p3;Ljava/lang/Object;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/p3$p;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lsh/p3$p;->b:Lsh/p3;

    iput-object p3, p0, Lsh/p3$p;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    :try_start_0
    iget-object v0, p0, Lsh/p3$p;->a:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_d

    goto :goto_13

    :cond_d
    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_16

    :goto_13
    return-void

    :catch_14
    move-exception v0

    goto :goto_2c

    :cond_16
    iget-object v1, p0, Lsh/p3$p;->b:Lsh/p3;

    iget-object v0, v1, Lsh/p3;->n:Lcc/j;

    iget-object v2, v0, Lcc/j;->a:Ljava/lang/Object;

    check-cast v2, Lng/c;

    iget-object v0, v0, Lcc/j;->b:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Lng/e;

    iget-object v4, p0, Lsh/p3$p;->c:Ljava/lang/Object;

    const/4 v5, 0x0

    const/16 v6, 0x18

    invoke-static/range {v1 .. v6}, Lsh/p3;->h(Lsh/p3;Lng/c;Lng/e;Ljava/lang/Object;Lsh/n3;I)V
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_2b} :catch_14

    return-void

    :goto_2c
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.p3.q (sh.p3$q)
.class public final Lsh/p3$q;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Lsh/p3;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Lsh/p3;Ljava/lang/Object;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/p3$q;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lsh/p3$q;->b:Lsh/p3;

    iput-object p3, p0, Lsh/p3$q;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lsh/p3$q;->a:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_d

    goto :goto_13

    :cond_d
    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_16

    :goto_13
    return-void

    :catch_14
    move-exception v0

    goto :goto_1e

    :cond_16
    iget-object v0, p0, Lsh/p3$q;->b:Lsh/p3;

    iget-object v1, p0, Lsh/p3$q;->c:Ljava/lang/Object;

    invoke-static {v0, v1}, Lsh/p3;->a(Lsh/p3;Ljava/lang/Object;)V
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1d} :catch_14

    return-void

    :goto_1e
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.m3 (sh.m3)
.class public final synthetic Lsh/m3;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lsh/p3;

.field public final synthetic b:Lng/e;

.field public final synthetic c:Lng/c;

.field public final synthetic d:Z

.field public final synthetic e:Lsh/x;

.field public final synthetic f:Ljava/lang/Object;

.field public final synthetic g:Lpc/l;


# direct methods
.method public synthetic constructor <init>(Lsh/p3;Lng/e;Lng/c;ZLsh/x;Ljava/lang/Object;Lpc/l;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/m3;->a:Lsh/p3;

    iput-object p2, p0, Lsh/m3;->b:Lng/e;

    iput-object p3, p0, Lsh/m3;->c:Lng/c;

    iput-boolean p4, p0, Lsh/m3;->d:Z

    iput-object p5, p0, Lsh/m3;->e:Lsh/x;

    iput-object p6, p0, Lsh/m3;->f:Ljava/lang/Object;

    iput-object p7, p0, Lsh/m3;->g:Lpc/l;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 10

    new-instance v3, Lkotlin/jvm/internal/a0;

    invoke-direct {v3}, Lkotlin/jvm/internal/a0;-><init>()V

    iget-object v2, p0, Lsh/m3;->a:Lsh/p3;

    iget-object v0, v2, Lsh/p3;->i:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iget-object v1, p0, Lsh/m3;->b:Lng/e;

    if-eqz v0, :cond_23

    sget-object v0, Lng/b;->b:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    new-instance v4, Lcc/j;

    invoke-direct {v4, v0, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_2a

    :cond_23
    new-instance v4, Lcc/j;

    iget-object v0, p0, Lsh/m3;->c:Lng/c;

    invoke-direct {v4, v0, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_2a
    iput-object v4, v3, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    new-instance v5, Lkotlin/jvm/internal/a0;

    invoke-direct {v5}, Lkotlin/jvm/internal/a0;-><init>()V

    iget-object v0, v3, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v0, Lcc/j;

    iget-object v1, v0, Lcc/j;->b:Ljava/lang/Object;

    if-eqz v1, :cond_40

    check-cast v1, Lng/e;

    invoke-virtual {v2, v1}, Lsh/p3;->f(Lng/e;)Ljava/util/List;

    move-result-object v0

    goto :goto_4f

    :cond_40
    iget-object v0, v0, Lcc/j;->a:Ljava/lang/Object;

    if-eqz v0, :cond_4b

    check-cast v0, Lng/c;

    invoke-virtual {v2, v0}, Lsh/p3;->e(Lng/c;)Ljava/util/ArrayList;

    move-result-object v0

    goto :goto_4f

    :cond_4b
    invoke-virtual {v2}, Lsh/p3;->d()Ljava/util/ArrayList;

    move-result-object v0

    :goto_4f
    check-cast v0, Ljava/util/Collection;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v1, v5, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_81

    iget-object v0, v3, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v0, Lcc/j;

    iget-object v4, v0, Lcc/j;->a:Ljava/lang/Object;

    if-eqz v4, :cond_81

    iget-object v0, v0, Lcc/j;->b:Ljava/lang/Object;

    if-nez v0, :cond_81

    iget-boolean v0, p0, Lsh/m3;->d:Z

    if-eqz v0, :cond_81

    invoke-virtual {v2}, Lsh/p3;->d()Ljava/util/ArrayList;

    move-result-object v0

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v4, v5, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    new-instance v0, Lcc/j;

    invoke-direct {v0, v1, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v0, v3, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    :cond_81
    iget-object v0, p0, Lsh/m3;->e:Lsh/x;

    invoke-virtual {v0}, Lsh/x;->b()V

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object v0, v2, Lsh/p3;->a:Landroid/app/Activity;

    const/4 v4, -0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    if-eqz v0, :cond_9a

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    :cond_9a
    new-instance v0, Lsh/z3;

    iget-object v4, p0, Lsh/m3;->f:Ljava/lang/Object;

    iget-object v6, p0, Lsh/m3;->g:Lpc/l;

    invoke-direct/range {v0 .. v6}, Lsh/z3;-><init>(Ljava/lang/ref/WeakReference;Lsh/p3;Lkotlin/jvm/internal/a0;Ljava/lang/Object;Lkotlin/jvm/internal/a0;Lpc/l;)V

    const-wide/16 v1, 0x0

    cmp-long v3, v7, v1

    if-gtz v3, :cond_b5

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_c0

    :cond_b5
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_c0
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
