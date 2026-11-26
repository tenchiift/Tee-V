###### Class og.i0 (og.i0)
.class public abstract Log/i0;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lnh/u;

.field public final b:Landroid/widget/FrameLayout;

.field public final c:Landroid/view/SurfaceView;

.field public final d:Landroid/view/SurfaceHolder;

.field public e:D

.field public f:D

.field public g:I

.field public h:I

.field public i:I

.field public j:I

.field public k:I

.field public l:I

.field public m:Ljava/lang/String;

.field public n:I

.field public volatile o:Z

.field public p:Z

.field public q:Ljava/lang/Long;


# direct methods
.method public constructor <init>(Lnh/u;Landroid/widget/FrameLayout;Landroid/view/SurfaceView;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Log/i0;->a:Lnh/u;

    iput-object p2, p0, Log/i0;->b:Landroid/widget/FrameLayout;

    iput-object p3, p0, Log/i0;->c:Landroid/view/SurfaceView;

    const/4 p2, 0x3

    iput p2, p0, Log/i0;->n:I

    const/4 p2, 0x0

    invoke-virtual {p3, p2}, Landroid/view/SurfaceView;->setVisibility(I)V

    invoke-virtual {p3}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p2

    iput-object p2, p0, Log/i0;->d:Landroid/view/SurfaceHolder;

    const/4 p3, 0x1

    invoke-interface {p2, p3}, Landroid/view/SurfaceHolder;->setKeepScreenOn(Z)V

    sget-boolean p2, Lvh/m1;->a:Z

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-static {p1}, Lvh/m1;->v(Landroid/app/Activity;)Lcc/j;

    move-result-object p1

    iget-object p2, p1, Lcc/j;->a:Ljava/lang/Object;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    int-to-double p2, p2

    iput-wide p2, p0, Log/i0;->e:D

    iget-object p1, p1, Lcc/j;->b:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    int-to-double p1, p1

    iput-wide p1, p0, Log/i0;->f:D

    return-void
.end method

.method public static D(Log/i0;Ljava/util/List;I)Lqg/d;
    .registers 14

    and-int/lit8 v0, p2, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    goto :goto_9

    :cond_8
    const/4 v0, 0x1

    :goto_9
    and-int/lit8 p2, p2, 0x4

    if-eqz p2, :cond_f

    const/4 p2, 0x0

    goto :goto_10

    :cond_f
    const/4 p2, 0x1

    :goto_10
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    const/4 v3, 0x0

    if-gt p0, v1, :cond_1c

    goto/16 :goto_f3

    :cond_1c
    const/16 p0, 0x2c

    if-eqz v0, :cond_27

    sget-object p2, Lkg/g3;->w1:Lkg/g3;

    invoke-static {p2, p0}, Lkg/g3;->s(Lkg/g3;C)Ljava/util/List;

    move-result-object p0

    goto :goto_32

    :cond_27
    if-eqz p2, :cond_30

    sget-object p2, Lkg/g3;->x1:Lkg/g3;

    invoke-static {p2, p0}, Lkg/g3;->s(Lkg/g3;C)Ljava/util/List;

    move-result-object p0

    goto :goto_32

    :cond_30
    sget-object p0, Ldc/u;->a:Ldc/u;

    :goto_32
    check-cast p0, Ljava/util/Collection;

    invoke-static {v3}, Lvh/z;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    sget-object v0, Lvh/z;->a:Ljava/lang/String;

    if-eqz v0, :cond_3d

    goto :goto_4e

    :cond_3d
    :try_start_3d
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getISO3Language()Ljava/lang/String;

    move-result-object v0
    :try_end_45
    .catch Ljava/lang/Exception; {:try_start_3d .. :try_end_45} :catch_46

    goto :goto_4c

    :catch_46
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v0}, Ljava/util/Locale;->getISO3Language()Ljava/lang/String;

    move-result-object v0

    :goto_4c
    sput-object v0, Lvh/z;->a:Ljava/lang/String;

    :goto_4e
    filled-new-array {p2, v0}, [Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p2

    invoke-static {p2, p0}, Ldc/s;->l0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object p0

    new-instance p2, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {p2, v0}, Ljava/util/ArrayList;-><init>(I)V

    new-instance v0, Lah/p1;

    const/4 v1, 0x5

    invoke-direct {v0, p2, v1}, Lah/p1;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v4, 0x0

    :goto_6e
    if-ge v4, v1, :cond_a9

    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Ljava/lang/String;

    move-object v6, p1

    check-cast v6, Ljava/lang/Iterable;

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_84
    :goto_84
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_a5

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Lqg/d;

    iget-object v10, v9, Lqg/d;->c:Ljava/lang/String;

    invoke-static {v10, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_a1

    iget-object v9, v9, Lqg/d;->d:Ljava/lang/String;

    invoke-static {v9, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_84

    :cond_a1
    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_84

    :cond_a5
    invoke-virtual {p2, v7}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_6e

    :cond_a9
    invoke-virtual {v0}, Lah/p1;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lqg/d;

    if-eqz v1, :cond_b2

    return-object v1

    :cond_b2
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v4, 0x0

    :goto_b7
    if-ge v4, v1, :cond_ea

    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Ljava/lang/String;

    move-object v6, p1

    check-cast v6, Ljava/lang/Iterable;

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_cd
    :goto_cd
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_e6

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Lqg/d;

    iget-object v9, v9, Lqg/d;->b:Ljava/lang/String;

    invoke-static {v9, v5, v2}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    if-eqz v9, :cond_cd

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_cd

    :cond_e6
    invoke-virtual {p2, v7}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_b7

    :cond_ea
    invoke-virtual {v0}, Lah/p1;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lqg/d;

    if-eqz p0, :cond_f3

    return-object p0

    :cond_f3
    :goto_f3
    return-object v3
.end method


# virtual methods
.method public abstract A(J)V
.end method

.method public abstract B(Ljava/lang/String;)V
.end method

.method public final C(J)V
    .registers 5

    invoke-virtual {p0}, Log/i0;->j()Z

    move-result v0

    if-nez v0, :cond_a

    invoke-virtual {p0, p1, p2}, Log/i0;->A(J)V

    return-void

    :cond_a
    iget-object v0, p0, Log/i0;->a:Lnh/u;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lnh/u;->o:Z

    sget-object v0, Lah/e2;->a:Lah/e2;

    new-instance v1, Log/f0;

    invoke-direct {v1, p0, p1, p2}, Log/f0;-><init>(Log/i0;J)V

    invoke-static {v0, v1}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    return-void
.end method

.method public E(II)V
    .registers 3

    return-void
.end method

.method public F(J)V
    .registers 3

    return-void
.end method

.method public G(D)V
    .registers 3

    return-void
.end method

.method public abstract H()V
.end method

.method public I()Lqg/a;
    .registers 10

    new-instance v0, Lqg/a;

    const/4 v7, 0x0

    const/16 v8, 0x3ff

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v0 .. v8}, Lqg/a;-><init>(Lcc/j;Ljava/lang/Integer;Ljava/lang/Double;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;I)V

    return-object v0
.end method

.method public J()V
    .registers 1

    return-void
.end method

.method public abstract K(Lnh/u;)Z
.end method

.method public final a()V
    .registers 15

    iget v0, p0, Log/i0;->g:I

    iget v1, p0, Log/i0;->h:I

    iget v2, p0, Log/i0;->i:I

    iget v3, p0, Log/i0;->j:I

    iget v4, p0, Log/i0;->k:I

    mul-int v4, v4, v2

    int-to-double v4, v4

    iget v6, p0, Log/i0;->l:I

    mul-int v6, v6, v3

    int-to-double v6, v6

    div-double/2addr v4, v6

    iget-wide v6, p0, Log/i0;->e:D

    iget-wide v8, p0, Log/i0;->f:D

    iget v10, p0, Log/i0;->n:I

    new-instance v11, Lcom/unity3d/services/core/configuration/b;

    const/4 v12, 0x2

    invoke-direct {v11, p0, v12}, Lcom/unity3d/services/core/configuration/b;-><init>(Ljava/lang/Object;I)V

    iget-object v12, p0, Log/i0;->c:Landroid/view/SurfaceView;

    iget-object v13, p0, Log/i0;->b:Landroid/widget/FrameLayout;

    invoke-static/range {v0 .. v13}, Lrh/m;->a(IIIIDDDILcom/unity3d/services/core/configuration/b;Landroid/view/View;Landroid/widget/FrameLayout;)V

    return-void
.end method

.method public abstract b()V
.end method

.method public abstract c()V
.end method

.method public d()J
    .registers 3

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public abstract e()I
.end method

.method public abstract f()J
.end method

.method public abstract g()D
.end method

.method public h()J
    .registers 3

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public i()Log/i0$b;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final j()Z
    .registers 3

    sget-object v0, Log/a0;->a:Log/a0;

    iget-object v0, p0, Log/i0;->a:Lnh/u;

    iget-object v0, v0, Lnh/u;->b:Lng/e;

    invoke-static {v0}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object v0

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Log/m;->b()Z

    move-result v0

    if-nez v0, :cond_14

    const/4 v0, 0x0

    return v0

    :cond_14
    sget-object v0, Lkg/g3;->l1:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    return v0
.end method

.method public k()D
    .registers 3

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    return-wide v0
.end method

.method public l(I)Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lqg/d;",
            ">;"
        }
    .end annotation

    sget-object p1, Ldc/u;->a:Ldc/u;

    return-object p1
.end method

.method public abstract m()Log/i0$c;
.end method

.method public n()Z
    .registers 2

    instance-of v0, p0, Lzg/c;

    return v0
.end method

.method public final o()V
    .registers 2

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-boolean v0, p0, Log/i0;->o:Z

    if-eqz v0, :cond_7

    return-void

    :cond_7
    const/4 v0, 0x1

    iput-boolean v0, p0, Log/i0;->o:Z

    invoke-virtual {p0}, Log/i0;->b()V

    return-void
.end method

.method public p()Z
    .registers 2

    instance-of v0, p0, Lzg/c;

    return v0
.end method

.method public abstract q()Z
.end method

.method public abstract r()Z
.end method

.method public abstract s()V
.end method

.method public abstract t()V
.end method

.method public final u(Z)V
    .registers 18

    move-object/from16 v0, p0

    sget-object v1, Lag/g0;->c:Lcc/n;

    iget-boolean v1, v0, Log/i0;->p:Z

    const/4 v2, 0x1

    if-nez v1, :cond_e

    iput-boolean v2, v0, Log/i0;->p:Z

    invoke-virtual {v0}, Log/i0;->v()V

    :cond_e
    if-eqz p1, :cond_35c

    iget-object v1, v0, Log/i0;->a:Lnh/u;

    iget-object v3, v1, Lnh/u;->b:Lng/e;

    invoke-virtual {v3}, Lng/e;->q()Lah/m1;

    move-result-object v3

    invoke-virtual {v0}, Log/i0;->p()Z

    move-result v4

    if-eqz v4, :cond_2a

    iget-object v4, v3, Lah/m1;->c:Ljava/lang/Integer;

    if-eqz v4, :cond_2a

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    int-to-long v4, v4

    invoke-virtual {v0, v4, v5}, Log/i0;->F(J)V

    :cond_2a
    invoke-virtual {v0, v2}, Log/i0;->l(I)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    const/16 v6, 0xa

    const/4 v8, 0x0

    if-le v5, v2, :cond_b3

    iget-object v5, v1, Lnh/u;->b:Lng/e;

    invoke-static {v4, v5, v8}, Lag/h0;->o(Ljava/util/List;Lng/e;Z)Ljava/util/List;

    move-result-object v9

    iget-object v10, v3, Lah/m1;->d:Ljava/lang/Integer;

    if-eqz v10, :cond_6e

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    move-object v11, v9

    check-cast v11, Ljava/lang/Iterable;

    instance-of v12, v11, Ljava/util/Collection;

    if-eqz v12, :cond_56

    move-object v12, v11

    check-cast v12, Ljava/util/Collection;

    invoke-interface {v12}, Ljava/util/Collection;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_56

    goto :goto_6e

    :cond_56
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_5a
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_6e

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lqg/d;

    iget v12, v12, Lqg/d;->a:I

    if-ne v12, v10, :cond_5a

    invoke-virtual {v0, v2, v10}, Log/i0;->E(II)V

    goto :goto_b3

    :cond_6e
    :goto_6e
    const-string v10, "at"

    invoke-virtual {v5, v10}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_a5

    invoke-static {v6, v5}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    if-eqz v5, :cond_a5

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v10

    if-gt v2, v10, :cond_89

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v11

    if-gt v10, v11, :cond_89

    goto :goto_8a

    :cond_89
    const/4 v5, 0x0

    :goto_8a
    if-eqz v5, :cond_a5

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    sub-int/2addr v5, v2

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lqg/d;

    invoke-interface {v9, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_a5

    sget-object v9, Lag/g0;->c:Lcc/n;

    iget v5, v5, Lqg/d;->a:I

    invoke-virtual {v0, v2, v5}, Log/i0;->E(II)V

    goto :goto_b3

    :cond_a5
    const/4 v5, 0x4

    invoke-static {v0, v9, v5}, Log/i0;->D(Log/i0;Ljava/util/List;I)Lqg/d;

    move-result-object v5

    if-eqz v5, :cond_b3

    sget-object v9, Lag/g0;->c:Lcc/n;

    iget v5, v5, Lqg/d;->a:I

    invoke-virtual {v0, v2, v5}, Log/i0;->E(II)V

    :cond_b3
    :goto_b3
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    iput v4, v1, Lnh/u;->v:I

    const/4 v4, 0x3

    invoke-virtual {v0, v4}, Log/i0;->l(I)Ljava/util/List;

    move-result-object v5

    move-object v9, v5

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->isEmpty()Z

    move-result v9

    const/4 v10, 0x2

    if-nez v9, :cond_13a

    sget-object v9, Lkg/g3;->P3:Lkg/g3;

    invoke-virtual {v9, v2}, Lkg/g3;->t(Z)J

    move-result-wide v11

    long-to-int v9, v11

    if-ltz v9, :cond_13a

    iget-object v9, v3, Lah/m1;->f:Ljava/lang/Integer;

    if-eqz v9, :cond_104

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    sget-object v11, Lag/g0;->c:Lcc/n;

    move-object v11, v5

    check-cast v11, Ljava/lang/Iterable;

    instance-of v12, v11, Ljava/util/Collection;

    if-eqz v12, :cond_ec

    move-object v12, v11

    check-cast v12, Ljava/util/Collection;

    invoke-interface {v12}, Ljava/util/Collection;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_ec

    goto :goto_104

    :cond_ec
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_f0
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_104

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lqg/d;

    iget v12, v12, Lqg/d;->a:I

    if-ne v12, v9, :cond_f0

    invoke-virtual {v0, v4, v9}, Log/i0;->E(II)V

    goto :goto_13a

    :cond_104
    :goto_104
    invoke-static {v0, v5, v10}, Log/i0;->D(Log/i0;Ljava/util/List;I)Lqg/d;

    move-result-object v9

    if-nez v9, :cond_131

    sget-object v11, Lkg/g3;->P3:Lkg/g3;

    invoke-virtual {v11, v2}, Lkg/g3;->t(Z)J

    move-result-wide v11

    long-to-int v12, v11

    if-lt v12, v2, :cond_131

    move-object v9, v5

    check-cast v9, Ljava/lang/Iterable;

    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_11a
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_12d

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v12, v11

    check-cast v12, Lqg/d;

    iget v12, v12, Lqg/d;->a:I

    const/4 v13, -0x1

    if-eq v12, v13, :cond_11a

    goto :goto_12e

    :cond_12d
    const/4 v11, 0x0

    :goto_12e
    move-object v9, v11

    check-cast v9, Lqg/d;

    :cond_131
    if-eqz v9, :cond_13a

    sget-object v11, Lag/g0;->c:Lcc/n;

    iget v9, v9, Lqg/d;->a:I

    invoke-virtual {v0, v4, v9}, Log/i0;->E(II)V

    :cond_13a
    :goto_13a
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v4

    iput v4, v1, Lnh/u;->u:I

    invoke-virtual {v0, v10}, Log/i0;->l(I)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    if-le v5, v2, :cond_30d

    iget-object v5, v1, Lnh/u;->b:Lng/e;

    invoke-static {v4, v5, v2}, Lag/h0;->o(Ljava/util/List;Lng/e;Z)Ljava/util/List;

    move-result-object v9

    const-string v11, "vtrk"

    iget-object v12, v3, Lah/m1;->u:Ljava/lang/Object;

    invoke-interface {v12, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    if-eqz v11, :cond_18c

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v11

    sget-object v12, Lag/g0;->c:Lcc/n;

    move-object v12, v9

    check-cast v12, Ljava/lang/Iterable;

    instance-of v13, v12, Ljava/util/Collection;

    if-eqz v13, :cond_173

    move-object v13, v12

    check-cast v13, Ljava/util/Collection;

    invoke-interface {v13}, Ljava/util/Collection;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_173

    goto :goto_18c

    :cond_173
    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_177
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_18c

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lqg/d;

    iget v13, v13, Lqg/d;->a:I

    if-ne v13, v11, :cond_177

    invoke-virtual {v0, v10, v11}, Log/i0;->E(II)V

    goto/16 :goto_30d

    :cond_18c
    :goto_18c
    const-string v11, "vt"

    invoke-virtual {v5, v11}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_228

    const/16 v11, 0x78

    invoke-static {v5, v11}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v12

    if-eqz v12, :cond_1f7

    new-array v12, v2, [C

    aput-char v11, v12, v8

    const/4 v11, 0x6

    invoke-static {v5, v12, v11}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-interface {v5, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    move-object v12, v9

    check-cast v12, Ljava/lang/Iterable;

    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_1bc
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_1f3

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    move-object v14, v13

    check-cast v14, Lqg/d;

    iget-object v15, v14, Lqg/d;->e:Lcc/o;

    if-eqz v15, :cond_1d2

    iget-object v15, v15, Lcc/o;->a:Ljava/lang/Object;

    check-cast v15, Ljava/lang/Integer;

    goto :goto_1d3

    :cond_1d2
    const/4 v15, 0x0

    :goto_1d3
    invoke-static {v6, v11}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v15, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1bc

    iget-object v7, v14, Lqg/d;->e:Lcc/o;

    if-eqz v7, :cond_1e6

    iget-object v7, v7, Lcc/o;->b:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Integer;

    goto :goto_1e7

    :cond_1e6
    const/4 v7, 0x0

    :goto_1e7
    invoke-static {v6, v5}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v7, v14}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1bc

    move-object v7, v13

    goto :goto_1f4

    :cond_1f3
    const/4 v7, 0x0

    :goto_1f4
    check-cast v7, Lqg/d;

    goto :goto_21d

    :cond_1f7
    invoke-static {v6, v5}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    if-eqz v6, :cond_21c

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    if-gt v2, v6, :cond_21c

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v7

    if-gt v6, v7, :cond_21c

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    sub-int/2addr v5, v2

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lqg/d;

    invoke-interface {v9, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_21c

    move-object v7, v5

    goto :goto_21d

    :cond_21c
    const/4 v7, 0x0

    :goto_21d
    if-eqz v7, :cond_228

    sget-object v3, Lag/g0;->c:Lcc/n;

    iget v3, v7, Lqg/d;->a:I

    invoke-virtual {v0, v10, v3}, Log/i0;->E(II)V

    goto/16 :goto_30d

    :cond_228
    sget-object v5, Lkg/f3;->f0:Lcg/z;

    invoke-virtual {v5}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_30d

    check-cast v9, Ljava/lang/Iterable;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_23b
    :goto_23b
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_2c4

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v11, v9

    check-cast v11, Lqg/d;

    sget-object v12, Lqg/b;->a:[I

    iget-object v11, v11, Lqg/d;->e:Lcc/o;

    if-eqz v11, :cond_257

    iget-object v11, v11, Lcc/o;->b:Ljava/lang/Object;

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v11

    goto :goto_258

    :cond_257
    const/4 v11, 0x0

    :goto_258
    invoke-static {v11}, Lqg/b;->d(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v12

    const/16 v13, 0x6b7

    if-eq v12, v13, :cond_29c

    const/16 v13, 0xcfc

    if-eq v12, v13, :cond_28e

    const/16 v13, 0xe51

    if-eq v12, v13, :cond_280

    const v13, 0x18be2

    if-eq v12, v13, :cond_272

    goto :goto_2a4

    :cond_272
    const-string v12, "fhd"

    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_27b

    goto :goto_2a4

    :cond_27b
    invoke-virtual {v11, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    goto :goto_2bd

    :cond_280
    const-string v12, "sd"

    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_289

    goto :goto_2a4

    :cond_289
    invoke-virtual {v11, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    goto :goto_2bd

    :cond_28e
    const-string v12, "hd"

    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_297

    goto :goto_2a4

    :cond_297
    invoke-virtual {v11, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    goto :goto_2bd

    :cond_29c
    const-string v12, "4k"

    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_2a6

    :cond_2a4
    :goto_2a4
    const/4 v11, 0x0

    goto :goto_2bd

    :cond_2a6
    const-string v13, "2k"

    invoke-virtual {v11, v13}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_2bc

    invoke-virtual {v11, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_2bc

    const-string v12, "8k"

    invoke-virtual {v11, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_2a4

    :cond_2bc
    const/4 v11, 0x1

    :goto_2bd
    if-eqz v11, :cond_23b

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_23b

    :cond_2c4
    sget-object v5, Lag/g0;->c:Lcc/n;

    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_30d

    invoke-static {v6}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lqg/d;

    iget v5, v5, Lqg/d;->a:I

    invoke-virtual {v0, v10, v5}, Log/i0;->E(II)V

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-le v5, v2, :cond_30d

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v9

    const-wide/16 v11, 0x3e8

    long-to-double v11, v11

    mul-double v9, v9, v11

    double-to-long v9, v9

    new-instance v5, Log/l0;

    invoke-direct {v5, v0, v6, v3}, Log/l0;-><init>(Log/i0;Ljava/util/ArrayList;Lah/m1;)V

    const-wide/16 v6, 0x0

    cmp-long v3, v9, v6

    if-gtz v3, :cond_302

    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_30d

    :cond_302
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v5, v9, v10}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_30d
    :goto_30d
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v3

    if-ne v3, v2, :cond_356

    invoke-static {v4}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lqg/d;

    sget-object v3, Lnh/e;->a:Ljava/util/List;

    iget-object v9, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v10, v1, Lnh/u;->m:Lnh/e$a;

    iget-object v3, v2, Lqg/d;->e:Lcc/o;

    if-eqz v3, :cond_32d

    iget-object v3, v3, Lcc/o;->a:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    move v11, v3

    goto :goto_32e

    :cond_32d
    const/4 v11, 0x0

    :goto_32e
    iget-object v3, v2, Lqg/d;->e:Lcc/o;

    if-eqz v3, :cond_33c

    iget-object v3, v3, Lcc/o;->b:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v8

    move v12, v8

    goto :goto_33d

    :cond_33c
    const/4 v12, 0x0

    :goto_33d
    iget-object v2, v2, Lqg/d;->e:Lcc/o;

    if-eqz v2, :cond_34c

    iget-object v2, v2, Lcc/o;->c:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    float-to-double v2, v2

    :goto_34a
    move-wide v13, v2

    goto :goto_34f

    :cond_34c
    const-wide/16 v2, 0x0

    goto :goto_34a

    :goto_34f
    iget-object v2, v1, Lnh/u;->b:Lng/e;

    iget-object v15, v2, Lng/e;->a:Ljava/lang/String;

    invoke-static/range {v9 .. v15}, Lnh/e;->c(Landroid/app/Activity;Lnh/e$a;IIDLjava/lang/String;)Lnh/e$a;

    :cond_356
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v2

    iput v2, v1, Lnh/u;->w:I

    :cond_35c
    return-void
.end method

.method public v()V
    .registers 1

    return-void
.end method

.method public w(Z)V
    .registers 14

    invoke-virtual {p0}, Log/i0;->o()V

    iget-object v0, p0, Log/i0;->a:Lnh/u;

    invoke-virtual {v0}, Lnh/u;->e()Z

    move-result v1

    iget-object v2, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-eqz v1, :cond_25

    iget-object v4, v0, Lnh/u;->d:Lng/h;

    iget-object v5, v0, Lnh/u;->b:Lng/e;

    iget-object v6, v0, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    iget-object v1, v2, Lstudio/scillarium/ottnavigator/PlayerActivity;->v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    if-eqz v1, :cond_18

    goto :goto_19

    :cond_18
    const/4 v1, 0x0

    :goto_19
    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->getSeekBarMs()J

    move-result-wide v8

    iget v7, v0, Lnh/u;->g:I

    const/4 v3, 0x1

    move v10, p1

    invoke-virtual/range {v2 .. v10}, Lstudio/scillarium/ottnavigator/PlayerActivity;->A(ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZ)V

    return-void

    :cond_25
    move v10, p1

    iget-object v5, v0, Lnh/u;->b:Lng/e;

    iget-object v6, v0, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    const-wide/16 v8, 0x0

    const/16 v11, 0x30

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x0

    invoke-static/range {v2 .. v11}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    return-void
.end method

.method public final x()V
    .registers 2

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-boolean v0, p0, Log/i0;->o:Z

    if-nez v0, :cond_7

    return-void

    :cond_7
    const/4 v0, 0x0

    iput-boolean v0, p0, Log/i0;->o:Z

    invoke-virtual {p0}, Log/i0;->c()V

    return-void
.end method

.method public abstract y(Ljava/lang/String;)Z
.end method

.method public z(Z)V
    .registers 6

    if-eqz p1, :cond_11

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Log/i0;->q:Ljava/lang/Long;

    :cond_11
    return-void
.end method

###### Class og.i0.a (og.i0$a)
.class public final Log/i0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(Lnh/u;Log/i0;)Log/i0;
    .registers 10

    sget-object v0, Lkg/g3;->j1:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_c

    const/4 v0, 0x0

    goto :goto_1c

    :cond_c
    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->d:Lah/p2;

    iget-object v3, p0, Lnh/u;->b:Lng/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Lah/p2;->e(Lng/e;)I

    move-result v0

    :goto_1c
    const/4 v3, 0x4

    if-ne v0, v3, :cond_20

    const/4 v0, 0x0

    :cond_20
    const/4 v4, 0x0

    if-nez v0, :cond_57

    sget-object v5, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->g()Ljava/util/Map;

    move-result-object v5

    sget-object v6, Log/a0;->a:Log/a0;

    iget-object v6, p0, Lnh/u;->b:Lng/e;

    invoke-static {v6}, Log/a0;->l(Lng/e;)Log/a0$a;

    move-result-object v6

    if-eqz v6, :cond_43

    iget-object v6, v6, Log/a0$a;->m:Lag/z;

    if-eqz v6, :cond_43

    const-string v7, "cdc"

    invoke-virtual {v6, v7}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    goto :goto_44

    :cond_43
    move-object v6, v4

    :goto_44
    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcc/j;

    if-eqz v5, :cond_57

    iget-object v0, v5, Lcc/j;->a:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-ne v0, v3, :cond_57

    const/4 v0, 0x0

    :cond_57
    if-nez v0, :cond_5f

    sget-object v0, Lkg/g3;->k0:Lkg/g3;

    invoke-virtual {v0}, Lkg/g3;->p()I

    move-result v0

    :cond_5f
    const/4 v3, 0x3

    if-nez v0, :cond_71

    iget-object v5, p0, Lnh/u;->b:Lng/e;

    iget-object v5, v5, Lng/e;->g:Ljava/lang/String;

    if-eqz v5, :cond_71

    const-string v6, "rtsp"

    invoke-static {v5, v6, v2}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-ne v5, v1, :cond_71

    const/4 v0, 0x3

    :cond_71
    if-ne v0, v3, :cond_7a

    invoke-static {}, Lhg/b;->b()Z

    move-result v5

    if-nez v5, :cond_7a

    const/4 v0, 0x1

    :cond_7a
    sget-object v5, Lag/g0;->c:Lcc/n;

    const/4 v5, 0x2

    const-string v6, "codec"

    const-string v7, "use_codec"

    if-eq v0, v1, :cond_179

    if-eq v0, v3, :cond_125

    const/4 v3, 0x5

    if-eq v0, v3, :cond_104

    const/4 v3, 0x6

    if-eq v0, v3, :cond_ac

    new-array v0, v5, [Ljava/lang/Object;

    aput-object v6, v0, v2

    const-string v2, "default"

    aput-object v2, v0, v1

    invoke-static {v7, v0}, Log/b0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    instance-of v0, p1, Lpg/m;

    if-eqz v0, :cond_9d

    move-object v4, p1

    check-cast v4, Lpg/m;

    :cond_9d
    invoke-static {p0, v4}, Log/i0$a;->d(Lnh/u;Log/i0;)Log/i0;

    move-result-object v0

    if-nez v0, :cond_ab

    new-instance v0, Lpg/m;

    invoke-direct {v0, p0}, Lpg/m;-><init>(Lnh/u;)V

    invoke-static {v0, p1, p0}, Log/i0$a;->b(Log/i0;Log/i0;Lnh/u;)V

    :cond_ab
    return-object v0

    :cond_ac
    new-array v0, v5, [Ljava/lang/Object;

    aput-object v6, v0, v2

    const-string v2, "exo1"

    aput-object v2, v0, v1

    invoke-static {v7, v0}, Log/b0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    instance-of v0, p1, Lrg/g;

    if-eqz v0, :cond_be

    move-object v4, p1

    check-cast v4, Lrg/g;

    :cond_be
    invoke-static {p0, v4}, Log/i0$a;->d(Lnh/u;Log/i0;)Log/i0;

    move-result-object v0

    if-nez v0, :cond_103

    new-instance v0, Lrg/g;

    iget-object v1, p0, Lnh/u;->z:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnh/u$b;

    iget-object v1, v1, Lnh/u$b;->b:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lnh/u;->z:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lnh/u$b;

    invoke-virtual {v3}, Lnh/u$b;->b()Landroid/view/SurfaceView;

    move-result-object v3

    invoke-direct {v0, p0, v1, v3}, Log/i0;-><init>(Lnh/u;Landroid/widget/FrameLayout;Landroid/view/SurfaceView;)V

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnh/u$b;

    invoke-virtual {v1}, Lnh/u$b;->c()V

    iget-object v3, v1, Lnh/u$b;->g:Lstudio/scillarium/ottnavigator/ui/views/SafeVideoView;

    const/16 v4, 0x8

    if-eqz v3, :cond_f1

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    :cond_f1
    iget-object v1, v1, Lnh/u$b;->e:Lcom/google/android/exoplayer2/ui/SubtitleView;

    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnh/u$b;

    iget-object v1, v1, Lnh/u$b;->h:Lcom/google/android/exoplayer/text/SubtitleLayout;

    iput-object v1, v0, Lrg/g;->t:Lcom/google/android/exoplayer/text/SubtitleLayout;

    invoke-static {v0, p1, p0}, Log/i0$a;->b(Log/i0;Log/i0;Lnh/u;)V

    :cond_103
    return-object v0

    :cond_104
    new-array v0, v5, [Ljava/lang/Object;

    aput-object v6, v0, v2

    const-string v2, "system"

    aput-object v2, v0, v1

    invoke-static {v7, v0}, Log/b0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    instance-of v0, p1, Lpg/w;

    if-eqz v0, :cond_116

    move-object v4, p1

    check-cast v4, Lpg/w;

    :cond_116
    invoke-static {p0, v4}, Log/i0$a;->d(Lnh/u;Log/i0;)Log/i0;

    move-result-object v0

    if-nez v0, :cond_124

    new-instance v0, Lpg/w;

    invoke-direct {v0, p0}, Lpg/w;-><init>(Lnh/u;)V

    invoke-static {v0, p1, p0}, Log/i0$a;->b(Log/i0;Log/i0;Lnh/u;)V

    :cond_124
    return-object v0

    :cond_125
    new-array v0, v5, [Ljava/lang/Object;

    aput-object v6, v0, v2

    const-string v3, "vlc"

    aput-object v3, v0, v1

    invoke-static {v7, v0}, Log/b0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    sget-object v0, Lhg/b;->a:Lcc/n;

    sget-object v0, Lhg/b;->f:Lorg/videolan/libvlc/LibVLC;

    if-eqz v0, :cond_154

    instance-of v0, p1, Lzg/c;

    if-eqz v0, :cond_13d

    move-object v4, p1

    check-cast v4, Lzg/c;

    :cond_13d
    invoke-static {p0, v4}, Log/i0$a;->d(Lnh/u;Log/i0;)Log/i0;

    move-result-object v0

    if-nez v0, :cond_153

    new-instance v0, Lag/d0;

    const/16 v1, 0xc

    invoke-direct {v0, v1}, Lag/d0;-><init>(I)V

    new-instance v1, Lzg/c;

    invoke-direct {v1, p0, v0}, Lzg/c;-><init>(Lnh/u;Lpc/a;)V

    invoke-static {v1, p1, p0}, Log/i0$a;->b(Log/i0;Log/i0;Lnh/u;)V

    return-object v1

    :cond_153
    return-object v0

    :cond_154
    new-instance v0, Lkotlin/jvm/internal/a0;

    invoke-direct {v0}, Lkotlin/jvm/internal/a0;-><init>()V

    instance-of v1, p1, Lzg/c;

    if-eqz v1, :cond_160

    move-object v4, p1

    check-cast v4, Lzg/c;

    :cond_160
    invoke-static {p0, v4}, Log/i0$a;->d(Lnh/u;Log/i0;)Log/i0;

    move-result-object p1

    iput-object p1, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    if-nez p1, :cond_174

    new-instance p1, Log/h0;

    invoke-direct {p1, v2, v0, p0}, Log/h0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, Lzg/c;

    invoke-direct {v1, p0, p1}, Lzg/c;-><init>(Lnh/u;Lpc/a;)V

    iput-object v1, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    :cond_174
    iget-object p0, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast p0, Log/i0;

    return-object p0

    :cond_179
    new-array v0, v5, [Ljava/lang/Object;

    aput-object v6, v0, v2

    const-string v2, "exo"

    aput-object v2, v0, v1

    invoke-static {v7, v0}, Log/b0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    instance-of v0, p1, Lpg/m;

    if-eqz v0, :cond_18b

    move-object v4, p1

    check-cast v4, Lpg/m;

    :cond_18b
    invoke-static {p0, v4}, Log/i0$a;->d(Lnh/u;Log/i0;)Log/i0;

    move-result-object v0

    if-nez v0, :cond_199

    new-instance v0, Lpg/m;

    invoke-direct {v0, p0}, Lpg/m;-><init>(Lnh/u;)V

    invoke-static {v0, p1, p0}, Log/i0$a;->b(Log/i0;Log/i0;Lnh/u;)V

    :cond_199
    return-object v0
.end method

.method public static b(Log/i0;Log/i0;Lnh/u;)V
    .registers 4

    sget-object v0, Lpg/p;->a:Lcc/n;

    const/4 v0, 0x0

    sput-object v0, Lpg/p;->e:Ljava/lang/String;

    sget-object v0, Lag/g0;->c:Lcc/n;

    if-eqz p1, :cond_f

    invoke-virtual {p1}, Log/i0;->H()V

    invoke-virtual {p1}, Log/i0;->x()V

    :cond_f
    invoke-virtual {p0}, Log/i0;->o()V

    invoke-virtual {p0, p2}, Log/i0;->K(Lnh/u;)Z

    return-void
.end method

.method public static c(ILnh/u;Lpc/l;)V
    .registers 7

    iget-object v0, p1, Lnh/u;->b:Lng/e;

    iget-object v1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    const/4 v2, 0x0

    if-eqz v1, :cond_a

    goto :goto_b

    :cond_a
    move-object v1, v2

    :goto_b
    invoke-virtual {v1}, Log/i0;->H()V

    iget-object v1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v1, :cond_15

    move-object v2, v1

    :cond_15
    invoke-virtual {v2}, Log/i0;->x()V

    sget-object v1, Lag/g0;->c:Lcc/n;

    const/16 v1, 0xfa

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Log/i0$a$b;

    invoke-direct {v3, v0, p1, p0, p2}, Log/i0$a$b;-><init>(Lng/e;Lnh/u;ILpc/l;)V

    const-wide/16 p0, 0x0

    cmp-long p2, v1, p0

    if-gtz p2, :cond_3b

    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_3b
    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static d(Lnh/u;Log/i0;)Log/i0;
    .registers 4

    sget-object v0, Lpg/p;->a:Lcc/n;

    const/4 v0, 0x0

    sput-object v0, Lpg/p;->e:Ljava/lang/String;

    if-eqz p1, :cond_f

    invoke-virtual {p1, p0}, Log/i0;->K(Lnh/u;)Z

    move-result p0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_f

    return-object p1

    :cond_f
    return-object v0
.end method

###### Class og.i0.a.RunnableC0296a (og.i0$a$a)
.class public final Log/i0$a$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lkotlin/jvm/internal/a0;

.field public final synthetic b:Lnh/u;


# direct methods
.method public constructor <init>(Lkotlin/jvm/internal/a0;Lnh/u;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Log/i0$a$a;->a:Lkotlin/jvm/internal/a0;

    iput-object p2, p0, Log/i0$a$a;->b:Lnh/u;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Log/i0$a$a;->a:Lkotlin/jvm/internal/a0;

    iget-object v1, v1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, Log/i0;

    check-cast v1, Log/i0;

    iget-object v3, p0, Log/i0$a$a;->b:Lnh/u;

    sget-object v4, Lpg/p;->a:Lcc/n;

    sput-object v0, Lpg/p;->e:Ljava/lang/String;

    sget-object v4, Lag/g0;->c:Lcc/n;

    if-eqz v1, :cond_1a

    invoke-virtual {v1}, Log/i0;->H()V

    invoke-virtual {v1}, Log/i0;->x()V

    :cond_1a
    invoke-virtual {v2}, Log/i0;->o()V

    invoke-virtual {v2, v3}, Log/i0;->K(Lnh/u;)Z
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_20} :catch_21

    return-void

    :catch_21
    move-exception v1

    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class og.i0.a.b (og.i0$a$b)
.class public final Log/i0$a$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lng/e;

.field public final synthetic b:Lnh/u;

.field public final synthetic c:I

.field public final synthetic d:Lpc/l;


# direct methods
.method public constructor <init>(Lng/e;Lnh/u;ILpc/l;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Log/i0$a$b;->a:Lng/e;

    iput-object p2, p0, Log/i0$a$b;->b:Lnh/u;

    iput p3, p0, Log/i0$a$b;->c:I

    iput-object p4, p0, Log/i0$a$b;->d:Lpc/l;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 10

    iget-object v0, p0, Log/i0$a$b;->b:Lnh/u;

    :try_start_2
    iget-object v1, p0, Log/i0$a$b;->a:Lng/e;

    iget-object v2, v0, Lnh/u;->b:Lng/e;

    invoke-virtual {v1, v2}, Lng/e;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_ca

    new-instance v1, Log/i0$a$e;

    iget-object v2, p0, Log/i0$a$b;->d:Lpc/l;

    invoke-direct {v1, v0, v2}, Log/i0$a$e;-><init>(Lnh/u;Lpc/l;)V

    iget v2, p0, Log/i0$a$b;->c:I
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_15} :catch_48

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x1

    const-string v6, "codec"

    const-string v7, "switch_codec"

    if-eq v2, v5, :cond_b7

    const/4 v8, 0x5

    if-eq v2, v8, :cond_a3

    const/4 v8, 0x6

    if-eq v2, v8, :cond_58

    :try_start_24
    new-array v2, v3, [Ljava/lang/Object;

    aput-object v6, v2, v4

    const-string v3, "vlc"

    aput-object v3, v2, v5

    invoke-static {v7, v2}, Log/b0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v2, Lkotlin/jvm/internal/a0;

    invoke-direct {v2}, Lkotlin/jvm/internal/a0;-><init>()V

    sget-object v3, Lhg/b;->a:Lcc/n;

    sget-object v3, Lhg/b;->f:Lorg/videolan/libvlc/LibVLC;

    if-eqz v3, :cond_3b

    const/4 v4, 0x1

    :cond_3b
    if-eqz v4, :cond_4b

    sget-object v2, Log/i0$a$d;->a:Log/i0$a$d;

    new-instance v3, Lzg/c;

    invoke-direct {v3, v0, v2}, Lzg/c;-><init>(Lnh/u;Lpc/a;)V

    invoke-virtual {v1, v3}, Log/i0$a$e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :catch_48
    move-exception v0

    goto/16 :goto_cb

    :cond_4b
    new-instance v3, Log/i0$a$c;

    invoke-direct {v3, v1, v2}, Log/i0$a$c;-><init>(Log/i0$a$e;Lkotlin/jvm/internal/a0;)V

    new-instance v1, Lzg/c;

    invoke-direct {v1, v0, v3}, Lzg/c;-><init>(Lnh/u;Lpc/a;)V

    iput-object v1, v2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    return-void

    :cond_58
    new-array v2, v3, [Ljava/lang/Object;

    aput-object v6, v2, v4

    const-string v3, "exo1"

    aput-object v3, v2, v5

    invoke-static {v7, v2}, Log/b0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v2, Lrg/g;

    iget-object v3, v0, Lnh/u;->z:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lnh/u$b;

    iget-object v3, v3, Lnh/u$b;->b:Landroid/widget/FrameLayout;

    iget-object v4, v0, Lnh/u;->z:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lnh/u$b;

    invoke-virtual {v5}, Lnh/u$b;->b()Landroid/view/SurfaceView;

    move-result-object v5

    invoke-direct {v2, v0, v3, v5}, Log/i0;-><init>(Lnh/u;Landroid/widget/FrameLayout;Landroid/view/SurfaceView;)V

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnh/u$b;

    invoke-virtual {v0}, Lnh/u$b;->c()V

    iget-object v3, v0, Lnh/u$b;->g:Lstudio/scillarium/ottnavigator/ui/views/SafeVideoView;

    const/16 v5, 0x8

    if-eqz v3, :cond_90

    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    :cond_90
    iget-object v0, v0, Lnh/u$b;->e:Lcom/google/android/exoplayer2/ui/SubtitleView;

    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnh/u$b;

    iget-object v0, v0, Lnh/u$b;->h:Lcom/google/android/exoplayer/text/SubtitleLayout;

    iput-object v0, v2, Lrg/g;->t:Lcom/google/android/exoplayer/text/SubtitleLayout;

    invoke-virtual {v1, v2}, Log/i0$a$e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_a3
    new-array v2, v3, [Ljava/lang/Object;

    aput-object v6, v2, v4

    const-string v3, "system"

    aput-object v3, v2, v5

    invoke-static {v7, v2}, Log/b0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v2, Lpg/w;

    invoke-direct {v2, v0}, Lpg/w;-><init>(Lnh/u;)V

    invoke-virtual {v1, v2}, Log/i0$a$e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_b7
    new-array v2, v3, [Ljava/lang/Object;

    aput-object v6, v2, v4

    const-string v3, "exo"

    aput-object v3, v2, v5

    invoke-static {v7, v2}, Log/b0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v2, Lpg/m;

    invoke-direct {v2, v0}, Lpg/m;-><init>(Lnh/u;)V

    invoke-virtual {v1, v2}, Log/i0$a$e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_ca
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_ca} :catch_48

    :cond_ca
    return-void

    :goto_cb
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class og.i0.a.c (og.i0$a$c)
.class public final Log/i0$a$c;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Log/i0$a$e;

.field public final synthetic b:Lkotlin/jvm/internal/a0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/a0<",
            "Log/i0;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Log/i0$a$e;Lkotlin/jvm/internal/a0;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Log/i0$a$c;->a:Log/i0$a$e;

    iput-object p2, p0, Log/i0$a$c;->b:Lkotlin/jvm/internal/a0;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 7

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Log/j0;

    iget-object v3, p0, Log/i0$a$c;->a:Log/i0$a$e;

    iget-object v4, p0, Log/i0$a$c;->b:Lkotlin/jvm/internal/a0;

    invoke-direct {v2, v3, v4}, Log/j0;-><init>(Log/i0$a$e;Lkotlin/jvm/internal/a0;)V

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-gtz v5, :cond_26

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_31

    :cond_26
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_31
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class og.i0.a.d (og.i0$a$d)
.class public final Log/i0$a$d;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# static fields
.field public static final a:Log/i0$a$d;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Log/i0$a$d;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Log/i0$a$d;->a:Log/i0$a$d;

    return-void
.end method


# virtual methods
.method public final bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class og.i0.a.e (og.i0$a$e)
.class public final Log/i0$a$e;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/l<",
        "Log/i0;",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lnh/u;

.field public final synthetic b:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Log/i0;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lnh/u;Lpc/l;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lnh/u;",
            "Lpc/l<",
            "-",
            "Log/i0;",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Log/i0$a$e;->a:Lnh/u;

    iput-object p2, p0, Log/i0$a$e;->b:Lpc/l;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Log/i0;

    invoke-virtual {p1}, Log/i0;->o()V

    iget-object v0, p0, Log/i0$a$e;->a:Lnh/u;

    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iput-object p1, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    iget-object v0, p0, Log/i0$a$e;->b:Lpc/l;

    invoke-interface {v0, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class og.i0.b (og.i0$b)
.class public final Log/i0$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:J


# direct methods
.method public constructor <init>(J)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Log/i0$b;->a:J

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Log/i0$b;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Log/i0$b;

    iget-wide v3, p0, Log/i0$b;->a:J

    iget-wide v5, p1, Log/i0$b;->a:J

    cmp-long p1, v3, v5

    if-eqz p1, :cond_15

    return v2

    :cond_15
    return v0
.end method

.method public final hashCode()I
    .registers 6

    const/16 v0, 0x20

    iget-wide v1, p0, Log/i0$b;->a:J

    ushr-long v3, v1, v0

    xor-long/2addr v1, v3

    long-to-int v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 5

    const-string v0, "DvrWindow(durationMs="

    const-string v1, ")"

    iget-wide v2, p0, Log/i0$b;->a:J

    invoke-static {v0, v2, v3, v1}, Landroidx/appcompat/app/s;->e(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class og.i0.c (og.i0$c)
.class public final enum Log/i0$c;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Log/i0$c;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Log/i0$c;

.field public static final enum b:Log/i0$c;

.field public static final enum c:Log/i0$c;

.field public static final enum d:Log/i0$c;

.field public static final synthetic e:[Log/i0$c;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    new-instance v0, Log/i0$c;

    const-string v1, "Idle"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Log/i0$c;->a:Log/i0$c;

    new-instance v1, Log/i0$c;

    const-string v3, "Buffering"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Log/i0$c;->b:Log/i0$c;

    new-instance v3, Log/i0$c;

    const-string v5, "Ready"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Log/i0$c;->c:Log/i0$c;

    new-instance v5, Log/i0$c;

    const-string v7, "Ended"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Log/i0$c;->d:Log/i0$c;

    const/4 v7, 0x4

    new-array v7, v7, [Log/i0$c;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Log/i0$c;->e:[Log/i0$c;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Log/i0$c;
    .registers 2

    const-class v0, Log/i0$c;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Log/i0$c;

    return-object p0
.end method

.method public static values()[Log/i0$c;
    .registers 1

    sget-object v0, Log/i0$c;->e:[Log/i0$c;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Log/i0$c;

    return-object v0
.end method

###### Class og.i0.d (og.i0$d)
.class public final Log/i0$d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Log/i0;

.field public final synthetic b:J

.field public final synthetic c:Ljava/lang/String;


# direct methods
.method public constructor <init>(Log/i0;JLjava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Log/i0$d;->a:Log/i0;

    iput-wide p2, p0, Log/i0$d;->b:J

    iput-object p4, p0, Log/i0$d;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    :try_start_0
    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object v0, p0, Log/i0$d;->a:Log/i0;

    iget-object v1, v0, Log/i0;->a:Lnh/u;

    iget-wide v2, p0, Log/i0$d;->b:J

    iput-wide v2, v1, Lnh/u;->f:J

    const/4 v2, 0x0

    iput-boolean v2, v1, Lnh/u;->o:Z

    iget-object v1, p0, Log/i0$d;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Log/i0;->B(Ljava/lang/String;)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_12} :catch_13

    return-void

    :catch_13
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class og.f0 (og.f0)
.class public final synthetic Log/f0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Log/i0;

.field public final synthetic b:J


# direct methods
.method public synthetic constructor <init>(Log/i0;J)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Log/f0;->a:Log/i0;

    iput-wide p2, p0, Log/f0;->b:J

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 8

    iget-object v0, p0, Log/f0;->a:Log/i0;

    iget-object v1, v0, Log/i0;->a:Lnh/u;

    iget-wide v2, p0, Log/f0;->b:J

    invoke-virtual {v1, v2, v3}, Lnh/u;->d(J)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_12

    iget-object v0, v0, Log/i0;->a:Lnh/u;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lnh/u;->o:Z

    goto :goto_3f

    :cond_12
    sget-object v4, Lag/g0;->c:Lcc/n;

    const/4 v4, -0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    new-instance v6, Log/i0$d;

    invoke-direct {v6, v0, v2, v3, v1}, Log/i0$d;-><init>(Log/i0;JLjava/lang/String;)V

    const-wide/16 v0, 0x0

    cmp-long v2, v4, v0

    if-gtz v2, :cond_34

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_3f

    :cond_34
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v6, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_3f
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
