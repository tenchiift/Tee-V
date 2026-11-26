###### Class studio.scillarium.ottnavigator.ui.views.ShowDescriptionView (studio.scillarium.ottnavigator.ui.views.ShowDescriptionView)
.class public Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;
.super Landroid/widget/RelativeLayout;


# static fields
.field public static final synthetic U:I


# instance fields
.field public A:Landroid/widget/TextView;

.field public final B:Landroid/view/View;

.field public final C:Landroid/view/View;

.field public final D:Landroid/view/View;

.field public E:Z

.field public F:Z

.field public G:Z

.field public H:Ljava/lang/Boolean;

.field public I:Z

.field public J:Z

.field public K:Z

.field public L:Z

.field public M:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public N:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lfg/c;",
            ">;"
        }
    .end annotation
.end field

.field public O:Z

.field public P:Z

.field public Q:Z

.field public final R:Lcc/n;

.field public final S:Lcc/n;

.field public final T:Lcc/n;

.field public final a:Lcc/n;

.field public b:Z

.field public c:I

.field public d:I

.field public e:Z

.field public f:Ltg/h;

.field public final g:Ljava/util/concurrent/Semaphore;

.field public final h:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final i:Landroid/view/View;

.field public final j:Landroid/widget/TextView;

.field public final k:Landroid/widget/TextView;

.field public final l:Landroid/view/View;

.field public final m:Landroid/view/View;

.field public final n:Landroid/widget/TextView;

.field public final o:Landroid/widget/TextView;

.field public final p:Landroid/widget/TextView;

.field public final q:Landroid/widget/TextView;

.field public final r:Landroid/widget/TextView;

.field public final s:Landroid/widget/TextView;

.field public final t:Landroid/widget/TextView;

.field public final u:Landroid/widget/TextView;

.field public final v:Landroid/widget/TextView;

.field public final w:Landroid/widget/ImageView;

.field public final x:Landroid/widget/ListView;

.field public final y:Landroid/widget/ListView;

.field public z:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 9

    const/4 p3, 0x0

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance p2, Lag/e0;

    const/16 v0, 0xd

    invoke-direct {p2, v0}, Lag/e0;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, p2}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->a:Lcc/n;

    const/4 p2, 0x1

    iput-boolean p2, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->b:Z

    invoke-virtual {p0}, Landroid/view/View;->isInEditMode()Z

    move-result v1

    const/4 v2, 0x2

    if-eqz v1, :cond_1e

    const/4 v1, 0x2

    goto :goto_25

    :cond_1e
    sget-object v1, Lkg/g3;->J1:Lkg/g3;

    invoke-virtual {v1, p2}, Lkg/g3;->t(Z)J

    move-result-wide v3

    long-to-int v1, v3

    :goto_25
    iput v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->c:I

    invoke-virtual {p0}, Landroid/view/View;->isInEditMode()Z

    move-result v1

    if-eqz v1, :cond_2e

    goto :goto_35

    :cond_2e
    sget-object v1, Lkg/g3;->K1:Lkg/g3;

    invoke-virtual {v1, p2}, Lkg/g3;->t(Z)J

    move-result-wide v1

    long-to-int v2, v1

    :goto_35
    iput v2, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->d:I

    new-instance v1, Ljava/util/concurrent/Semaphore;

    invoke-direct {v1, p2}, Ljava/util/concurrent/Semaphore;-><init>(I)V

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->g:Ljava/util/concurrent/Semaphore;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v1, p3}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-boolean p2, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->E:Z

    iput-boolean p2, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->G:Z

    iput-boolean p2, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->K:Z

    iput-boolean p2, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->L:Z

    new-instance p3, Lah/z;

    invoke-direct {p3, v0}, Lah/z;-><init>(I)V

    new-instance v0, Lcc/n;

    invoke-direct {v0, p3}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->R:Lcc/n;

    new-instance p3, Lah/q2;

    const/16 v0, 0xc

    invoke-direct {p3, v0}, Lah/q2;-><init>(I)V

    new-instance v0, Lcc/n;

    invoke-direct {v0, p3}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->S:Lcc/n;

    new-instance p3, Lah/x1;

    const/16 v0, 0xa

    invoke-direct {p3, v0}, Lah/x1;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, p3}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->T:Lcc/n;

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->g()I

    move-result p3

    invoke-static {p1, p3, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    const p1, 0x7f0a0637

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->i:Landroid/view/View;

    const p3, 0x7f0a046c

    invoke-virtual {p0, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->j:Landroid/widget/TextView;

    const p3, 0x7f0a05f6

    invoke-virtual {p0, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    iput-object p3, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->l:Landroid/view/View;

    const p3, 0x7f0a02c6

    invoke-virtual {p0, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    iput-object p3, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->m:Landroid/view/View;

    const p3, 0x7f0a1064

    invoke-virtual {p0, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->k:Landroid/widget/TextView;

    const p3, 0x7f0a1062

    invoke-virtual {p0, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->n:Landroid/widget/TextView;

    const p3, 0x7f0a13ff

    invoke-virtual {p0, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->o:Landroid/widget/TextView;

    const p3, 0x7f0a0c65

    invoke-virtual {p0, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->p:Landroid/widget/TextView;

    const p3, 0x7f0a06c5

    invoke-virtual {p0, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->q:Landroid/widget/TextView;

    const p3, 0x7f0a0f23

    invoke-virtual {p0, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->r:Landroid/widget/TextView;

    const p3, 0x7f0a0447

    invoke-virtual {p0, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->s:Landroid/widget/TextView;

    const p3, 0x7f0a008d

    invoke-virtual {p0, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->t:Landroid/widget/TextView;

    const p3, 0x7f0a066b

    invoke-virtual {p0, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->u:Landroid/widget/TextView;

    const p3, 0x7f0a0638

    invoke-virtual {p0, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->v:Landroid/widget/TextView;

    const v1, 0x7f0a0eb5

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->w:Landroid/widget/ImageView;

    const v1, 0x7f0a0ed5

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ListView;

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->x:Landroid/widget/ListView;

    const v1, 0x7f0a0d2a

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ListView;

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->y:Landroid/widget/ListView;

    const v1, 0x7f0a02c4

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->B:Landroid/view/View;

    const v1, 0x7f0a02c3

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->C:Landroid/view/View;

    const v1, 0x7f0a02c5

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->D:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->isInEditMode()Z

    move-result v1

    if-nez v1, :cond_180

    sget-object v1, Lkg/g3;->u0:Lkg/g3;

    invoke-virtual {v1, p2}, Lkg/g3;->t(Z)J

    move-result-wide v1

    long-to-int p2, v1

    int-to-double v1, p2

    const-wide/high16 v3, 0x4024000000000000L    # 10.0

    div-double/2addr v1, v3

    double-to-int p2, v1

    mul-int/lit16 p2, p2, 0xff

    div-int/2addr p2, v0

    shl-int/lit8 p2, p2, 0x18

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    sget-object p1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result p1

    if-nez p1, :cond_174

    invoke-virtual {p3}, Landroid/view/View;->isInTouchMode()Z

    move-result p1

    if-eqz p1, :cond_180

    :cond_174
    iget-boolean p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->G:Z

    if-eqz p1, :cond_180

    new-instance p1, Landroid/text/method/ScrollingMovementMethod;

    invoke-direct {p1}, Landroid/text/method/ScrollingMovementMethod;-><init>()V

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    :cond_180
    return-void
.end method

.method public static final a(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;Ljava/lang/String;Lfg/c;Lng/h;Ljava/util/List;Ljava/util/List;Lng/e;Ljh/j;Ljava/lang/String;IZ)V
    .registers 34

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v3, p2

    move-object/from16 v2, p6

    move-object/from16 v4, p7

    sget-object v5, Ldc/u;->a:Ldc/u;

    iget-object v6, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->l:Landroid/view/View;

    const/4 v7, 0x0

    if-eqz v6, :cond_25

    if-nez v0, :cond_20

    invoke-virtual/range {p8 .. p8}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_1a

    goto :goto_20

    :cond_1a
    if-nez p3, :cond_20

    if-nez v3, :cond_20

    if-eqz v4, :cond_23

    :cond_20
    :goto_20
    invoke-virtual {v6, v7}, Landroid/view/View;->setVisibility(I)V

    :cond_23
    sget-object v6, Lcc/r;->a:Lcc/r;

    :cond_25
    iget-object v6, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->w:Landroid/widget/ImageView;

    const/16 v8, 0x8

    const/4 v9, 0x1

    if-eqz v6, :cond_e8

    if-eqz v3, :cond_40

    sget-boolean v6, Ljg/d;->a:Z

    if-eqz v6, :cond_3d

    invoke-static {}, Llh/b0;->b()Landroid/net/Uri;

    move-result-object v6

    if-eqz v6, :cond_40

    invoke-virtual {v6}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_41

    :cond_3d
    iget-object v6, v3, Lfg/c;->p:Ljava/lang/String;

    goto :goto_41

    :cond_40
    const/4 v6, 0x0

    :goto_41
    if-nez v6, :cond_4c

    if-eqz v4, :cond_4c

    iget-object v11, v4, Ljh/j;->c:Lfg/c;

    iget-object v11, v11, Lfg/c;->p:Ljava/lang/String;

    if-eqz v11, :cond_4c

    move-object v6, v11

    :cond_4c
    if-nez v6, :cond_85

    if-eqz v3, :cond_85

    if-eqz v2, :cond_85

    iget-wide v11, v3, Lfg/c;->h:J

    sget-object v13, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    sget-wide v15, Lag/g0;->a:J

    add-long/2addr v13, v15

    cmp-long v15, v11, v13

    if-gez v15, :cond_85

    iget-wide v11, v3, Lfg/c;->g:J

    iget-wide v13, v3, Lfg/c;->h:J

    sub-long/2addr v13, v11

    const/4 v6, 0x5

    move-wide/from16 v16, v11

    int-to-long v10, v6

    div-long/2addr v13, v10

    add-long v13, v13, v16

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    sget-wide v16, Lag/g0;->a:J

    add-long v10, v10, v16

    invoke-static {v13, v14, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    invoke-static {v2}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object v6

    if-eqz v6, :cond_84

    invoke-virtual {v6, v10, v11, v2}, Log/m;->l(JLng/e;)Ljava/lang/String;

    move-result-object v6

    goto :goto_85

    :cond_84
    const/4 v6, 0x0

    :cond_85
    :goto_85
    iget-boolean v10, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->F:Z

    if-nez v10, :cond_94

    iget-boolean v10, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->J:Z

    if-nez v10, :cond_91

    iget-boolean v10, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->E:Z

    if-nez v10, :cond_94

    :cond_91
    sget-object v6, Lcc/r;->a:Lcc/r;

    goto :goto_e8

    :cond_94
    if-eqz v6, :cond_d9

    sget-object v10, Lkg/g3;->w0:Lkg/g3;

    invoke-virtual {v10, v9}, Lkg/g3;->l(Z)Z

    move-result v10

    if-nez v10, :cond_d9

    iget-object v10, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->w:Landroid/widget/ImageView;

    invoke-virtual {v10, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v10, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->w:Landroid/widget/ImageView;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-static {v11}, Ly2/a;->a(Landroid/content/Context;)Ly2/d;

    move-result-object v11

    new-instance v12, Lh3/g$a;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v13

    invoke-direct {v12, v13}, Lh3/g$a;-><init>(Landroid/content/Context;)V

    iput-object v6, v12, Lh3/g$a;->c:Ljava/lang/Object;

    invoke-virtual {v12, v10}, Lh3/g$a;->d(Landroid/widget/ImageView;)V

    invoke-virtual {v12, v9}, Lh3/g$a;->b(Z)V

    new-instance v6, Llh/c;

    invoke-direct {v6}, Llh/c;-><init>()V

    new-array v10, v9, [Lk3/b;

    aput-object v6, v10, v7

    invoke-static {v10}, Ldc/k;->C([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    invoke-static {v6}, Lm3/b;->a(Ljava/util/List;)Ljava/util/List;

    move-result-object v6

    iput-object v6, v12, Lh3/g$a;->f:Ljava/util/List;

    invoke-virtual {v12}, Lh3/g$a;->a()Lh3/g;

    move-result-object v6

    invoke-interface {v11, v6}, Ly2/d;->a(Lh3/g;)Lh3/d;

    goto :goto_e8

    :cond_d9
    iget-object v6, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->w:Landroid/widget/ImageView;

    iget-boolean v10, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->F:Z

    if-eqz v10, :cond_e1

    const/4 v10, 0x4

    goto :goto_e3

    :cond_e1
    const/16 v10, 0x8

    :goto_e3
    invoke-virtual {v6, v10}, Landroid/widget/ImageView;->setVisibility(I)V

    sget-object v6, Lcc/r;->a:Lcc/r;

    :cond_e8
    :goto_e8
    if-eqz v0, :cond_10a

    iget-object v6, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->S:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-eqz v6, :cond_10a

    iget-object v6, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->j:Landroid/widget/TextView;

    if-eqz v6, :cond_101

    invoke-virtual {v6, v7}, Landroid/view/View;->setVisibility(I)V

    sget-object v6, Lcc/r;->a:Lcc/r;

    :cond_101
    iget-object v6, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->j:Landroid/widget/TextView;

    if-eqz v6, :cond_10a

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    :cond_10a
    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->S:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_123

    if-eqz v3, :cond_123

    iget v0, v3, Lfg/c;->f:I

    if-lez v0, :cond_123

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_124

    :cond_123
    const/4 v0, 0x0

    :goto_124
    iget-object v6, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->S:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-nez v6, :cond_134

    :cond_132
    const/4 v4, 0x0

    goto :goto_151

    :cond_134
    if-eqz v3, :cond_13f

    iget v6, v3, Lfg/c;->o:I

    if-lez v6, :cond_13f

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    goto :goto_151

    :cond_13f
    if-eqz v4, :cond_132

    iget-object v4, v4, Ljh/j;->o:Ljava/lang/Boolean;

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v4, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_132

    const/16 v4, 0x12

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    :goto_151
    if-nez v0, :cond_155

    if-eqz v4, :cond_1e5

    :cond_155
    const-string v6, "+"

    if-eqz v4, :cond_1b2

    iget-object v10, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->p:Landroid/widget/TextView;

    if-nez v10, :cond_1b2

    if-eqz v0, :cond_164

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_165

    :cond_164
    const/4 v0, 0x0

    :goto_165
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v0, v4}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v16

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->o:Landroid/widget/TextView;

    sget-boolean v4, Lvh/m1;->a:Z

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const v6, 0x7f04027c

    invoke-static {v6, v4}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v18

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const v6, 0x7f040087

    invoke-static {v6, v4}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v19

    const-wide v10, 0x3fd999999999999aL    # 0.4

    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v20

    const/16 v21, 0x0

    const/16 v22, 0x92

    const/16 v17, 0x0

    invoke-static/range {v16 .. v22}, Lvh/m1;->r(Ljava/util/ArrayList;Ljava/lang/String;IILjava/lang/Double;Luc/f;I)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->o:Landroid/widget/TextView;

    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1e5

    :cond_1b2
    if-eqz v0, :cond_1c2

    iget-object v10, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->o:Landroid/widget/TextView;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->o:Landroid/widget/TextView;

    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    :cond_1c2
    if-eqz v4, :cond_1e5

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->p:Landroid/widget/TextView;

    if-eqz v0, :cond_1dc

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    :cond_1dc
    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->p:Landroid/widget/TextView;

    if-eqz v0, :cond_1e5

    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    :cond_1e5
    :goto_1e5
    const-string v0, ""

    if-eqz v3, :cond_2ab

    iget-wide v10, v3, Lfg/c;->h:J

    const-wide/16 v12, 0x0

    cmp-long v4, v10, v12

    if-lez v4, :cond_2ab

    iget-object v4, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->S:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_2ab

    iget-object v4, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->q:Landroid/widget/TextView;

    if-eqz v4, :cond_2ab

    invoke-virtual {v1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    iget-wide v10, v3, Lfg/c;->h:J

    const-wide/16 v12, 0x3e8

    div-long/2addr v10, v12

    long-to-int v6, v10

    iget-wide v10, v3, Lfg/c;->g:J

    div-long/2addr v10, v12

    long-to-int v11, v10

    sub-int/2addr v6, v11

    sget-object v10, Lvh/j1;->n:[Ljava/lang/String;

    if-gez v6, :cond_218

    const/4 v11, 0x1

    goto :goto_219

    :cond_218
    const/4 v11, 0x0

    :goto_219
    if-eqz v11, :cond_21c

    neg-int v6, v6

    :cond_21c
    div-int/lit8 v6, v6, 0x3c

    div-int/lit8 v12, v6, 0x3c

    rem-int/lit8 v6, v6, 0x3c

    if-nez v12, :cond_229

    if-nez v6, :cond_229

    const/4 v4, 0x0

    goto/16 :goto_29f

    :cond_229
    if-lez v12, :cond_256

    invoke-static {v12, v0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v13

    aget-object v14, v10, v9

    if-nez v14, :cond_24f

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const v15, 0x7f1302d0

    invoke-virtual {v4, v15}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15, v7}, Ljava/lang/String;->charAt(I)C

    move-result v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    aput-object v14, v10, v9

    :cond_24f
    const-string v15, " "

    invoke-static {v13, v14, v15}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    goto :goto_257

    :cond_256
    move-object v13, v0

    :goto_257
    const/16 v14, 0xa

    if-ge v6, v14, :cond_263

    if-lez v12, :cond_263

    const-string v12, "0"

    invoke-static {v13, v12}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    :cond_263
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v12, 0x2

    aget-object v13, v10, v12

    if-nez v13, :cond_293

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const v14, 0x7f13033c

    invoke-virtual {v4, v14}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    aput-object v13, v10, v12

    :cond_293
    invoke-static {v6, v13}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v11, :cond_29f

    const-string v6, "-"

    invoke-static {v6, v4}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :cond_29f
    :goto_29f
    if-eqz v4, :cond_2ab

    iget-object v6, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->q:Landroid/widget/TextView;

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v4, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->q:Landroid/widget/TextView;

    invoke-virtual {v4, v7}, Landroid/view/View;->setVisibility(I)V

    :cond_2ab
    if-eqz v3, :cond_2e8

    iget-wide v10, v3, Lfg/c;->q:D

    const-wide/high16 v12, 0x3ff0000000000000L    # 1.0

    cmpl-double v4, v10, v12

    if-lez v4, :cond_2e8

    iget-object v4, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->S:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_2e8

    iget-object v4, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->r:Landroid/widget/TextView;

    if-eqz v4, :cond_2df

    new-instance v6, Ljava/text/DecimalFormat;

    const-string v10, "#.#"

    invoke-direct {v6, v10}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v9}, Ljava/text/DecimalFormat;->setDecimalSeparatorAlwaysShown(Z)V

    invoke-virtual {v6, v9}, Ljava/text/DecimalFormat;->setMinimumFractionDigits(I)V

    iget-wide v9, v3, Lfg/c;->q:D

    invoke-virtual {v6, v9, v10}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object v4, Lcc/r;->a:Lcc/r;

    :cond_2df
    iget-object v4, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->r:Landroid/widget/TextView;

    if-eqz v4, :cond_2e8

    invoke-virtual {v4, v7}, Landroid/view/View;->setVisibility(I)V

    sget-object v4, Lcc/r;->a:Lcc/r;

    :cond_2e8
    if-eqz v3, :cond_3bb

    iget-object v4, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->S:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_3bb

    invoke-virtual {v3}, Lfg/c;->g()Ljava/util/List;

    move-result-object v4

    if-nez v4, :cond_2ff

    move-object v4, v5

    :cond_2ff
    check-cast v4, Ljava/util/Collection;

    invoke-virtual {v3}, Lfg/c;->h()Ljava/util/List;

    move-result-object v6

    if-eqz v6, :cond_30a

    move-object v5, v6

    check-cast v5, Ljava/lang/Iterable;

    :cond_30a
    invoke-static {v5, v4}, Ldc/s;->l0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_315

    goto :goto_316

    :cond_315
    const/4 v4, 0x0

    :goto_316
    if-eqz v4, :cond_361

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v9, 0x0

    :cond_322
    :goto_322
    if-ge v9, v6, :cond_33f

    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v9, v9, 0x1

    move-object v11, v10

    check-cast v11, Ljava/lang/String;

    sget-object v12, Log/k;->d:Lcc/n;

    invoke-virtual {v12}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/Set;

    invoke-interface {v12, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_322

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_322

    :cond_33f
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_347

    move-object v9, v5

    goto :goto_348

    :cond_347
    const/4 v9, 0x0

    :goto_348
    if-eqz v9, :cond_361

    iget-object v4, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->s:Landroid/widget/TextView;

    invoke-virtual {v4, v7}, Landroid/view/View;->setVisibility(I)V

    iget-object v4, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->s:Landroid/widget/TextView;

    const/4 v13, 0x0

    const/16 v14, 0x3e

    const-string v10, " \u00b7 "

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-static/range {v9 .. v14}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object v4, Lcc/r;->a:Lcc/r;

    :cond_361
    invoke-virtual {v3}, Lfg/c;->f()Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_38e

    move-object v5, v4

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_371

    goto :goto_372

    :cond_371
    const/4 v4, 0x0

    :goto_372
    if-eqz v4, :cond_38e

    iget-object v5, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->t:Landroid/widget/TextView;

    invoke-virtual {v5, v7}, Landroid/view/View;->setVisibility(I)V

    iget-object v5, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->t:Landroid/widget/TextView;

    move-object v9, v4

    check-cast v9, Ljava/lang/Iterable;

    const/4 v13, 0x0

    const/16 v14, 0x3e

    const-string v10, ". "

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-static/range {v9 .. v14}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object v4, Lcc/r;->a:Lcc/r;

    :cond_38e
    invoke-virtual {v3}, Lfg/c;->j()Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_3bb

    move-object v5, v4

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_39e

    goto :goto_39f

    :cond_39e
    const/4 v4, 0x0

    :goto_39f
    if-eqz v4, :cond_3bb

    iget-object v5, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->u:Landroid/widget/TextView;

    invoke-virtual {v5, v7}, Landroid/view/View;->setVisibility(I)V

    iget-object v5, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->u:Landroid/widget/TextView;

    move-object v9, v4

    check-cast v9, Ljava/lang/Iterable;

    const/4 v13, 0x0

    const/16 v14, 0x3e

    const-string v10, ". "

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-static/range {v9 .. v14}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object v4, Lcc/r;->a:Lcc/r;

    :cond_3bb
    sget-boolean v4, Ljg/d;->a:Z

    if-eqz v4, :cond_3ee

    iget-object v4, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->k:Landroid/widget/TextView;

    if-eqz v4, :cond_3c8

    invoke-virtual {v4, v7}, Landroid/view/View;->setVisibility(I)V

    sget-object v4, Lcc/r;->a:Lcc/r;

    :cond_3c8
    iget-object v4, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->k:Landroid/widget/TextView;

    if-eqz v4, :cond_423

    if-eqz v3, :cond_3e2

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    const-wide v5, 0x12af00000000L

    invoke-static {v5, v6, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v5, 0x12b300000000L

    invoke-static {v5, v6, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_3e8

    :cond_3e2
    if-eqz p3, :cond_3e8

    invoke-static {}, Ljg/d;->a()Ljava/lang/String;

    move-result-object v0

    :cond_3e8
    :goto_3e8
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_423

    :cond_3ee
    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->k:Landroid/widget/TextView;

    if-eqz v0, :cond_423

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->S:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_423

    if-eqz p3, :cond_40b

    invoke-virtual/range {p3 .. p3}, Lng/h;->k()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_409

    goto :goto_40b

    :cond_409
    move-object v10, v0

    goto :goto_411

    :cond_40b
    :goto_40b
    if-eqz v3, :cond_410

    iget-object v10, v3, Lfg/c;->a:Ljava/lang/String;

    goto :goto_411

    :cond_410
    const/4 v10, 0x0

    :goto_411
    if-eqz v10, :cond_41e

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->k:Landroid/widget/TextView;

    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->k:Landroid/widget/TextView;

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_423

    :cond_41e
    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->k:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/view/View;->setVisibility(I)V

    :cond_423
    :goto_423
    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->n:Landroid/widget/TextView;

    if-eqz v0, :cond_451

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->S:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_44c

    if-eqz v3, :cond_44c

    invoke-virtual {v3}, Lfg/c;->n()Z

    move-result v0

    if-nez v0, :cond_44c

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->n:Landroid/widget/TextView;

    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->n:Landroid/widget/TextView;

    invoke-virtual {v3}, Lfg/c;->c()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_451

    :cond_44c
    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->n:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/view/View;->setVisibility(I)V

    :cond_451
    :goto_451
    invoke-static/range {p8 .. p8}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_468

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->v:Landroid/widget/TextView;

    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->v:Landroid/widget/TextView;

    move-object/from16 v4, p8

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->v:Landroid/widget/TextView;

    invoke-virtual {v0, v7, v7}, Landroid/view/View;->scrollTo(II)V

    :cond_468
    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->m:Landroid/view/View;

    if-eqz v0, :cond_49b

    iget-object v4, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->o:Landroid/widget/TextView;

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_475

    goto :goto_495

    :cond_475
    iget-object v4, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->p:Landroid/widget/TextView;

    if-eqz v4, :cond_480

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_480

    goto :goto_495

    :cond_480
    iget-object v4, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->r:Landroid/widget/TextView;

    if-eqz v4, :cond_48b

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_48b

    goto :goto_495

    :cond_48b
    iget-object v4, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->q:Landroid/widget/TextView;

    if-eqz v4, :cond_496

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_496

    :goto_495
    const/4 v8, 0x0

    :cond_496
    invoke-virtual {v0, v8}, Landroid/view/View;->setVisibility(I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    :cond_49b
    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->B:Landroid/view/View;

    if-eqz v0, :cond_4aa

    iget-object v4, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->s:Landroid/widget/TextView;

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    :cond_4aa
    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->C:Landroid/view/View;

    if-eqz v0, :cond_4b9

    iget-object v4, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->t:Landroid/widget/TextView;

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    :cond_4b9
    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->D:Landroid/view/View;

    if-eqz v0, :cond_4c8

    iget-object v4, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->u:Landroid/widget/TextView;

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    :cond_4c8
    move-object/from16 v0, p4

    check-cast v0, Ljava/util/Collection;

    if-eqz v0, :cond_52a

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4d5

    goto :goto_52a

    :cond_4d5
    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->x:Landroid/widget/ListView;

    if-eqz v0, :cond_52a

    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->x:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$a;

    if-nez v0, :cond_4f4

    new-instance v0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$a;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v0, v4, v7}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    iget-object v4, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->x:Landroid/widget/ListView;

    invoke-virtual {v4, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    :cond_4f4
    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->clear()V

    move-object/from16 v4, p4

    check-cast v4, Ljava/lang/Iterable;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_4ff
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_52a

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lfg/c;

    new-instance v6, Lcc/o;

    iget-wide v8, v5, Lfg/c;->g:J

    sget-boolean v10, Lvh/j1;->a:Z

    invoke-static {v8, v9, v10}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v9

    iget-wide v10, v5, Lfg/c;->g:J

    invoke-virtual {v1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-static {v10, v11, v5}, Lvh/j1;->d(JLandroid/content/res/Resources;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v6, v8, v9, v5}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v6}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    goto :goto_4ff

    :cond_52a
    :goto_52a
    move-object/from16 v0, p5

    check-cast v0, Ljava/util/Collection;

    if-eqz v0, :cond_58c

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_537

    goto :goto_58c

    :cond_537
    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->y:Landroid/widget/ListView;

    if-eqz v0, :cond_58c

    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->y:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$a;

    if-nez v0, :cond_556

    new-instance v0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$a;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v0, v4, v7}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    iget-object v4, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->y:Landroid/widget/ListView;

    invoke-virtual {v4, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    :cond_556
    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->clear()V

    move-object/from16 v4, p5

    check-cast v4, Ljava/lang/Iterable;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_561
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_58c

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lfg/c;

    new-instance v6, Lcc/o;

    iget-wide v7, v5, Lfg/c;->g:J

    sget-boolean v9, Lvh/j1;->a:Z

    invoke-static {v7, v8, v9}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v8

    iget-wide v9, v5, Lfg/c;->g:J

    invoke-virtual {v1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-static {v9, v10, v5}, Lvh/j1;->d(JLandroid/content/res/Resources;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v6, v7, v8, v5}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v6}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    goto :goto_561

    :cond_58c
    :goto_58c
    if-nez p10, :cond_5be

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->T:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_5be

    iget-boolean v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->K:Z

    if-eqz v0, :cond_5bb

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->H:Ljava/lang/Boolean;

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5bb

    if-eqz v2, :cond_5bb

    sget-object v6, Lah/e2;->a:Lah/e2;

    new-instance v0, Lrh/r;

    move-object/from16 v4, p3

    move/from16 v5, p9

    invoke-direct/range {v0 .. v5}, Lrh/r;-><init>(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;Lng/e;Lfg/c;Lng/h;I)V

    invoke-static {v6, v0}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    return-void

    :cond_5bb
    invoke-virtual/range {p0 .. p0}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->e()V

    :cond_5be
    return-void
.end method

.method public static b(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;Ljava/lang/Object;Lpc/a;I)V
    .registers 14

    and-int/lit8 v0, p3, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_8

    const/4 v7, 0x0

    goto :goto_9

    :cond_8
    const/4 v7, 0x1

    :goto_9
    and-int/lit8 v0, p3, 0x4

    if-eqz v0, :cond_f

    const/4 v8, 0x0

    goto :goto_10

    :cond_f
    const/4 v8, 0x1

    :goto_10
    and-int/lit8 p3, p3, 0x8

    const/4 v0, 0x0

    if-eqz p3, :cond_17

    move-object v9, v0

    goto :goto_18

    :cond_17
    move-object v9, p2

    :goto_18
    iget-object p2, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    if-nez p1, :cond_1d

    goto :goto_3e

    :cond_1d
    sget-object p3, Lag/g0;->c:Lcc/n;

    if-eqz v8, :cond_27

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result p2

    :goto_25
    move v4, p2

    goto :goto_44

    :cond_27
    if-eqz v7, :cond_3c

    iget-object p3, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->M:Ljava/lang/ref/WeakReference;

    if-eqz p3, :cond_31

    invoke-virtual {p3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    :cond_31
    invoke-static {v0, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3c

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p2

    goto :goto_25

    :cond_3c
    if-eqz v7, :cond_3f

    :goto_3e
    return-void

    :cond_3f
    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result p2

    goto :goto_25

    :goto_44
    if-nez v7, :cond_85

    iget-boolean p2, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->K:Z

    if-eqz p2, :cond_82

    iget-object p2, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->H:Ljava/lang/Boolean;

    if-nez p2, :cond_82

    sget-object p2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p2

    invoke-virtual {p2}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result p2

    if-nez p2, :cond_5d

    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto :goto_80

    :cond_5d
    iget-boolean p2, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->I:Z

    if-eqz p2, :cond_6c

    sget-object p2, Lkg/g3;->y3:Lkg/g3;

    invoke-virtual {p2, v1}, Lkg/g3;->l(Z)Z

    move-result p2

    if-nez p2, :cond_6c

    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto :goto_80

    :cond_6c
    iget-boolean p2, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->J:Z

    if-eqz p2, :cond_73

    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto :goto_80

    :cond_73
    sget-object p2, Lkg/g3;->r4:Lkg/g3;

    invoke-virtual {p2, v1}, Lkg/g3;->l(Z)Z

    move-result p2

    if-nez p2, :cond_7e

    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto :goto_80

    :cond_7e
    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    :goto_80
    iput-object p2, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->H:Ljava/lang/Boolean;

    :cond_82
    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->f()V

    :cond_85
    sget-object p2, Lag/g0;->c:Lcc/n;

    const/16 p2, 0x32

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Number;->longValue()J

    move-result-wide p2

    new-instance v3, Lrh/o;

    move-object v5, p0

    move-object v6, p1

    invoke-direct/range {v3 .. v9}, Lrh/o;-><init>(ILstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;Ljava/lang/Object;ZZLpc/a;)V

    invoke-static {p2, p3, v3}, Lag/g0;->c(JLpc/a;)V

    return-void
.end method

.method public static h(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;ZI)V
    .registers 5

    and-int/lit8 v0, p2, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    const/4 p1, 0x0

    :cond_6
    and-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_b

    goto :goto_c

    :cond_b
    const/4 v1, 0x1

    :goto_c
    iput-boolean p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->I:Z

    iput-boolean v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->J:Z

    return-void
.end method

.method public static i(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;Lng/e;)V
    .registers 4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lah/t2;

    const/4 v1, 0x5

    invoke-direct {v0, v1, p0, p1}, Lah/t2;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    return-void
.end method


# virtual methods
.method public final c(Z)V
    .registers 8

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->v:Landroid/widget/TextView;

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->g:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v1}, Ljava/util/concurrent/Semaphore;->tryAcquire()Z

    move-result v2

    if-nez v2, :cond_b

    return-void

    :cond_b
    const/4 v2, 0x0

    :try_start_c
    iput-object v2, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->M:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->d()V

    if-nez p1, :cond_47

    iget-boolean v2, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->b:Z

    if-eqz v2, :cond_47

    iget-object v2, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->a:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfh/c;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {p0}, Landroid/view/View;->isInTouchMode()Z

    move-result v4

    iget-boolean v5, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->I:Z

    invoke-virtual {v2, v3, v4, v5}, Lfh/c;->a(Landroid/content/Context;ZZ)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_47

    iget-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->l:Landroid/view/View;

    const/4 v4, 0x0

    if-eqz v3, :cond_3e

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_3e

    :catchall_3c
    move-exception p1

    goto :goto_5e

    :cond_3e
    :goto_3e
    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v4, v4}, Landroid/view/View;->scrollTo(II)V

    :cond_47
    if-nez p1, :cond_57

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->T:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_5a

    :cond_57
    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->e()V
    :try_end_5a
    .catchall {:try_start_c .. :try_end_5a} :catchall_3c

    :cond_5a
    invoke-virtual {v1}, Ljava/util/concurrent/Semaphore;->release()V

    return-void

    :goto_5e
    invoke-virtual {v1}, Ljava/util/concurrent/Semaphore;->release()V

    throw p1
.end method

.method public final d()V
    .registers 4

    const/16 v0, 0x8

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->w:Landroid/widget/ImageView;

    if-eqz v1, :cond_11

    iget-boolean v2, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->F:Z

    if-eqz v2, :cond_c

    const/4 v2, 0x4

    goto :goto_e

    :cond_c
    const/16 v2, 0x8

    :goto_e
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_11
    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->j:Landroid/widget/TextView;

    if-eqz v1, :cond_18

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_18
    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->l:Landroid/view/View;

    if-eqz v1, :cond_1f

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_1f
    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->m:Landroid/view/View;

    if-eqz v1, :cond_26

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_26
    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->o:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->p:Landroid/widget/TextView;

    if-eqz v1, :cond_32

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_32
    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->q:Landroid/widget/TextView;

    if-eqz v1, :cond_39

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_39
    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->r:Landroid/widget/TextView;

    if-eqz v1, :cond_40

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_40
    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->s:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->t:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->u:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->k:Landroid/widget/TextView;

    if-eqz v1, :cond_56

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_56
    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->n:Landroid/widget/TextView;

    if-eqz v1, :cond_5d

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_5d
    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->v:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    const-string v2, ""

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->x:Landroid/widget/ListView;

    if-eqz v1, :cond_6e

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_6e
    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->y:Landroid/widget/ListView;

    if-eqz v1, :cond_75

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_75
    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->B:Landroid/view/View;

    if-eqz v1, :cond_7c

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_7c
    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->C:Landroid/view/View;

    if-eqz v1, :cond_83

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_83
    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->D:Landroid/view/View;

    if-eqz v1, :cond_8a

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_8a
    return-void
.end method

.method public final e()V
    .registers 3

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->k()V

    iget-boolean v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->K:Z

    if-eqz v0, :cond_19

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->H:Ljava/lang/Boolean;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->z:Landroid/view/View;

    if-eqz v0, :cond_19

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    :cond_19
    return-void
.end method

.method public f()V
    .registers 12

    new-instance v0, Lah/f0;

    const/16 v1, 0x10

    invoke-direct {v0, p0, v1}, Lah/f0;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    iget-boolean v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->K:Z

    const v2, 0x7f0a0c29

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v0, :cond_72

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->H:Ljava/lang/Boolean;

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_72

    iget-boolean v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->Q:Z

    if-nez v0, :cond_72

    iput-boolean v5, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->Q:Z

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->getCodecForPreview()I

    move-result v6

    if-eq v6, v5, :cond_4c

    const/4 v7, 0x3

    if-eq v6, v7, :cond_4c

    const/4 v7, 0x6

    if-eq v6, v7, :cond_4c

    new-instance v6, Lstudio/scillarium/ottnavigator/ui/views/SafeVideoView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    const/4 v9, 0x0

    invoke-direct {v6, v8, v9, v7}, Lstudio/scillarium/ottnavigator/ui/views/SafeVideoView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-virtual {v6, v4}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v6, v4}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {v6, v4}, Landroid/view/View;->setEnabled(Z)V

    goto :goto_55

    :cond_4c
    new-instance v6, Landroid/view/SurfaceView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v6, v7}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    :goto_55
    invoke-virtual {v6, v5}, Landroid/view/SurfaceView;->setZOrderMediaOverlay(Z)V

    invoke-virtual {v6, v3}, Landroid/view/SurfaceView;->setAlpha(F)V

    iput-object v6, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->z:Landroid/view/View;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    const/16 v9, 0x11

    const/4 v10, -0x1

    invoke-direct {v7, v10, v8, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v6, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_72
    iget-boolean v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->P:Z

    if-nez v0, :cond_92

    iget-boolean v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->E:Z

    if-eqz v0, :cond_90

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->w:Landroid/widget/ImageView;

    if-eqz v0, :cond_90

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_90

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_90
    iput-boolean v5, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->P:Z

    :cond_92
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->z:Landroid/view/View;

    if-eqz v0, :cond_ea

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->A:Landroid/widget/TextView;

    if-nez v0, :cond_ea

    sget-object v0, Lkg/g3;->w3:Lkg/g3;

    invoke-virtual {v0, v5}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v0

    const-string v1, "num"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ea

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_ea

    new-instance v1, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const v2, 0x3f4ccccd    # 0.8f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextScaleX(F)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    sget-boolean v2, Lvh/m1;->a:Z

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const v6, 0x7f0402b7

    invoke-static {v6, v2}, Lvh/m1;->d(ILandroid/content/Context;)F

    move-result v2

    invoke-virtual {v1, v4, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-static {v5}, Lvh/m1;->m(I)I

    move-result v2

    int-to-float v2, v2

    const/high16 v4, -0x1000000

    invoke-virtual {v1, v2, v3, v3, v4}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->A:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const v3, 0x800055

    const/4 v4, -0x2

    invoke-direct {v2, v4, v4, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_ea
    return-void
.end method

.method public g()I
    .registers 2

    const v0, 0x7f0d01b7

    return v0
.end method

.method public final getCodecForPreview()I
    .registers 4

    sget-object v0, Lkg/g3;->s4:Lkg/g3;

    invoke-virtual {v0}, Lkg/g3;->p()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_14

    const/4 v2, 0x3

    if-eq v0, v2, :cond_13

    const/4 v2, 0x5

    if-eq v0, v2, :cond_13

    const/4 v2, 0x6

    if-eq v0, v2, :cond_13

    return v1

    :cond_13
    return v2

    :cond_14
    return v1
.end method

.method public final getDescriptionManualScrollAllowed()Z
    .registers 2

    iget-boolean v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->G:Z

    return v0
.end method

.method public final getHolder()Landroid/view/View;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->i:Landroid/view/View;

    return-object v0
.end method

.method public final getMaxNextShows()I
    .registers 2

    iget v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->d:I

    return v0
.end method

.method public final getMaxPrevShows()I
    .registers 2

    iget v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->c:I

    return v0
.end method

.method public final getMediaSizeInitialized()Z
    .registers 2

    iget-boolean v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->P:Z

    return v0
.end method

.method public final getMediaVideoSizeInitialized()Z
    .registers 2

    iget-boolean v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->Q:Z

    return v0
.end method

.method public final getPoster()Landroid/widget/ImageView;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->w:Landroid/widget/ImageView;

    return-object v0
.end method

.method public final getPosterAllowed()Z
    .registers 2

    iget-boolean v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->E:Z

    return v0
.end method

.method public final getPosterAllowedAlways()Z
    .registers 2

    iget-boolean v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->F:Z

    return v0
.end method

.method public final getShowVideoPreview()Ljava/lang/Boolean;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->H:Ljava/lang/Boolean;

    return-object v0
.end method

.method public final getShowVodPath()Z
    .registers 2

    iget-boolean v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->e:Z

    return v0
.end method

.method public final getValidateNumOfConnectionsForPreview()Z
    .registers 2

    iget-boolean v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->L:Z

    return v0
.end method

.method public final getVideoPreview()Landroid/view/View;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->z:Landroid/view/View;

    return-object v0
.end method

.method public final getVideoPreviewAllowed()Z
    .registers 2

    iget-boolean v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->K:Z

    return v0
.end method

.method public final getWithHints()Z
    .registers 2

    iget-boolean v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->b:Z

    return v0
.end method

.method public final get_largePreview()Z
    .registers 2

    iget-boolean v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->O:Z

    return v0
.end method

.method public final j(Lng/e;Lfg/c;Lng/h;Ljava/lang/Integer;)Z
    .registers 16

    invoke-static {p1}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_9

    goto/16 :goto_b8

    :cond_9
    const/4 v2, 0x0

    if-eqz p2, :cond_1d

    iget-wide v3, p2, Lfg/c;->g:J

    sget-object v5, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v5, v7

    cmp-long v7, v3, v5

    if-lez v7, :cond_1d

    :goto_1b
    move-object v7, v2

    goto :goto_70

    :cond_1d
    invoke-virtual {p1}, Lng/e;->u()Z

    move-result v3

    if-eqz v3, :cond_24

    goto :goto_1b

    :cond_24
    iget-object v3, v0, Log/m;->a:Log/a0$a;

    if-eqz v3, :cond_29

    goto :goto_2a

    :cond_29
    move-object v3, v2

    :goto_2a
    iget-object v3, v3, Log/a0$a;->m:Lag/z;

    const-string v4, "woprv"

    invoke-virtual {v3, v4}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "1"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3b

    goto :goto_1b

    :cond_3b
    if-eqz p2, :cond_57

    iget-wide v3, p2, Lfg/c;->h:J

    sget-object v5, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v5, v7

    cmp-long v7, v3, v5

    if-gez v7, :cond_57

    new-instance p3, Lng/h;

    invoke-direct {p3, p2}, Lng/h;-><init>(Lfg/c;)V

    invoke-virtual {v0, p1, p3, v1}, Log/m;->m(Lng/e;Lng/h;I)Ljava/lang/String;

    move-result-object p3

    :goto_55
    move-object v7, p3

    goto :goto_70

    :cond_57
    if-eqz p3, :cond_6b

    invoke-virtual {p3}, Lng/h;->u()J

    move-result-wide v3

    sget-object p3, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v5, v7

    cmp-long p3, v3, v5

    if-lez p3, :cond_6b

    goto :goto_1b

    :cond_6b
    invoke-virtual {v0, p1}, Log/m;->f(Lng/e;)Ljava/lang/String;

    move-result-object p3

    goto :goto_55

    :goto_70
    if-nez v7, :cond_73

    goto :goto_b8

    :cond_73
    iget-boolean p3, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->I:Z

    const/4 v10, 0x1

    if-eqz p3, :cond_aa

    iget-boolean p3, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->L:Z

    if-eqz p3, :cond_aa

    invoke-virtual {v0}, Log/m;->w()I

    move-result p3

    if-gt p3, v10, :cond_aa

    sget-object p3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p3

    invoke-virtual {p3}, Lstudio/scillarium/ottnavigator/b;->i()Lag/c;

    move-result-object p3

    invoke-virtual {p3}, Lag/c;->a()Landroid/app/Activity;

    move-result-object p3

    instance-of v3, p3, Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-eqz v3, :cond_b8

    check-cast p3, Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p3, p3, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz p3, :cond_9b

    goto :goto_9c

    :cond_9b
    move-object p3, v2

    :goto_9c
    iget-object p3, p3, Lnh/u;->b:Lng/e;

    iget p3, p3, Lng/e;->m:I

    iget-object v0, v0, Log/m;->a:Log/a0$a;

    if-eqz v0, :cond_a5

    move-object v2, v0

    :cond_a5
    iget v0, v2, Log/a0$a;->a:I

    if-ne p3, v0, :cond_aa

    goto :goto_b8

    :cond_aa
    if-eqz p4, :cond_b9

    iget-object p3, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p3

    invoke-virtual {p4}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eq v0, p3, :cond_b9

    :cond_b8
    :goto_b8
    return v1

    :cond_b9
    sget-object p3, Lag/g0;->c:Lcc/n;

    iget-object p3, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->R:Lcc/n;

    invoke-virtual {p3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    new-instance v3, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$c;

    move-object v6, p0

    move-object v8, p1

    move-object v9, p2

    move-object v5, p4

    invoke-direct/range {v3 .. v9}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$c;-><init>(Ljava/lang/ref/WeakReference;Ljava/lang/Integer;Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;Ljava/lang/String;Lng/e;Lfg/c;)V

    const-wide/16 p1, 0x0

    cmp-long p3, v0, p1

    if-gtz p3, :cond_e7

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return v10

    :cond_e7
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return v10
.end method

.method public final k()V
    .registers 7

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->z:Landroid/view/View;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$e;

    invoke-direct {v2, p0}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$e;-><init>(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;)V

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-static {v3, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c

    invoke-virtual {v2}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$e;->run()V

    return-void

    :cond_2c
    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-gtz v5, :cond_3e

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_3e
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final onDetachedFromWindow()V
    .registers 2

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->k()V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->f:Ltg/h;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Ltg/h;->b()V

    :cond_d
    const/4 v0, 0x0

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->f:Ltg/h;

    return-void
.end method

.method public final onVisibilityChanged(Landroid/view/View;I)V
    .registers 3

    invoke-super {p0, p1, p2}, Landroid/widget/RelativeLayout;->onVisibilityChanged(Landroid/view/View;I)V

    if-eqz p2, :cond_8

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->k()V

    :cond_8
    return-void
.end method

.method public final onWindowFocusChanged(Z)V
    .registers 2

    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->onWindowFocusChanged(Z)V

    if-nez p1, :cond_8

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->k()V

    :cond_8
    return-void
.end method

.method public final setDescriptionManualScrollAllowed(Z)V
    .registers 2

    iput-boolean p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->G:Z

    return-void
.end method

.method public setLargePreview(Z)V
    .registers 2

    iput-boolean p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->O:Z

    return-void
.end method

.method public final setMaxNextShows(I)V
    .registers 2

    iput p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->d:I

    return-void
.end method

.method public final setMaxPrevShows(I)V
    .registers 2

    iput p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->c:I

    return-void
.end method

.method public final setMediaSizeInitialized(Z)V
    .registers 2

    iput-boolean p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->P:Z

    return-void
.end method

.method public final setMediaVideoSizeInitialized(Z)V
    .registers 2

    iput-boolean p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->Q:Z

    return-void
.end method

.method public final setPosterAllowed(Z)V
    .registers 2

    iput-boolean p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->E:Z

    return-void
.end method

.method public final setPosterAllowedAlways(Z)V
    .registers 2

    iput-boolean p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->F:Z

    return-void
.end method

.method public final setShowVideoPreview(Ljava/lang/Boolean;)V
    .registers 2

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->H:Ljava/lang/Boolean;

    return-void
.end method

.method public final setShowVodPath(Z)V
    .registers 2

    iput-boolean p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->e:Z

    return-void
.end method

.method public final setValidateNumOfConnectionsForPreview(Z)V
    .registers 2

    iput-boolean p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->L:Z

    return-void
.end method

.method public final setVideoPreview(Landroid/view/View;)V
    .registers 2

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->z:Landroid/view/View;

    return-void
.end method

.method public final setVideoPreviewAllowed(Z)V
    .registers 2

    iput-boolean p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->K:Z

    return-void
.end method

.method public final setWithHints(Z)V
    .registers 2

    iput-boolean p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->b:Z

    return-void
.end method

.method public final set_largePreview(Z)V
    .registers 2

    iput-boolean p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->O:Z

    return-void
.end method

###### Class studio.scillarium.ottnavigator.ui.views.ShowDescriptionView.a (studio.scillarium.ottnavigator.ui.views.ShowDescriptionView$a)
.class public final Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$a;
.super Landroid/widget/ArrayAdapter;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Lcc/o<",
        "+",
        "Ljava/lang/String;",
        "+",
        "Ljava/lang/String;",
        "+",
        "Ljava/lang/String;",
        ">;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method


# virtual methods
.method public final getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 7

    const v0, 0x7f0a11a1

    if-nez p2, :cond_1e

    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v1, 0x7f0d01b5

    const/4 v2, 0x0

    invoke-virtual {p2, v1, p3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$b;

    invoke-direct {p3, p2}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$b;-><init>(Landroid/view/View;)V

    invoke-virtual {p2, v0, p3}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    goto :goto_24

    :cond_1e
    invoke-virtual {p2, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$b;

    :goto_24
    invoke-virtual {p0, p1}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcc/o;

    if-nez p1, :cond_2d

    return-object p2

    :cond_2d
    iget-object v0, p3, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$b;->a:Landroid/widget/TextView;

    iget-object v1, p1, Lcc/o;->a:Ljava/lang/Object;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p3, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$b;->b:Landroid/widget/TextView;

    iget-object v1, p1, Lcc/o;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p3, p3, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$b;->c:Landroid/widget/TextView;

    iget-object p1, p1, Lcc/o;->c:Ljava/lang/Object;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2
.end method

###### Class studio.scillarium.ottnavigator.ui.views.ShowDescriptionView.b (studio.scillarium.ottnavigator.ui.views.ShowDescriptionView$b)
.class public final Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:Landroid/widget/TextView;

.field public final b:Landroid/widget/TextView;

.field public final c:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x7f0a0afc

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$b;->a:Landroid/widget/TextView;

    const v0, 0x7f0a0afe

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$b;->b:Landroid/widget/TextView;

    const v0, 0x7f0a0afa

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$b;->c:Landroid/widget/TextView;

    return-void
.end method

###### Class studio.scillarium.ottnavigator.ui.views.ShowDescriptionView.c (studio.scillarium.ottnavigator.ui.views.ShowDescriptionView$c)
.class public final Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$c;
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

.field public final synthetic b:Ljava/lang/Integer;

.field public final synthetic c:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:Lng/e;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Ljava/lang/Integer;Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;Ljava/lang/String;Lng/e;Lfg/c;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$c;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$c;->b:Ljava/lang/Integer;

    iput-object p3, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$c;->c:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    iput-object p4, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$c;->d:Ljava/lang/String;

    iput-object p5, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$c;->e:Lng/e;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    :try_start_0
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$c;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_c

    goto/16 :goto_cd

    :cond_c
    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_14

    goto/16 :goto_cd

    :cond_14
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$c;->b:Ljava/lang/Integer;
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_16} :catch_28

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$c;->c:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    if-eqz v0, :cond_2b

    :try_start_1a
    iget-object v2, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eq v0, v2, :cond_2b

    goto/16 :goto_cd

    :catch_28
    move-exception v0

    goto/16 :goto_ce

    :cond_2b
    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->f:Ltg/h;

    if-nez v0, :cond_a8

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->getVideoPreview()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->getCodecForPreview()I

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_6b

    const/4 v4, 0x3

    if-eq v2, v4, :cond_61

    const/4 v4, 0x5

    if-eq v2, v4, :cond_57

    const/4 v4, 0x6

    if-eq v2, v4, :cond_4d

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    new-instance v4, Ltg/e;

    invoke-direct {v4, v2}, Ltg/h;-><init>(Landroid/content/Context;)V

    goto :goto_7b

    :cond_4d
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    new-instance v4, Ltg/a;

    invoke-direct {v4, v2}, Ltg/h;-><init>(Landroid/content/Context;)V

    goto :goto_7b

    :cond_57
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    new-instance v4, Ltg/e;

    invoke-direct {v4, v2}, Ltg/h;-><init>(Landroid/content/Context;)V

    goto :goto_7b

    :cond_61
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    new-instance v4, Ltg/f;

    invoke-direct {v4, v2}, Ltg/h;-><init>(Landroid/content/Context;)V

    goto :goto_7b

    :cond_6b
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    sget-object v4, Lkg/g3;->x3:Lkg/g3;

    invoke-virtual {v4, v3}, Lkg/g3;->l(Z)Z

    move-result v4

    new-instance v5, Ltg/b;

    invoke-direct {v5, v2, v4}, Ltg/b;-><init>(Landroid/content/Context;Z)V

    move-object v4, v5

    :goto_7b
    new-instance v2, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$d;

    invoke-direct {v2, v1}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$d;-><init>(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;)V

    iput-object v2, v4, Ltg/h;->b:Lpc/a;

    instance-of v2, v0, Landroid/widget/VideoView;

    if-eqz v2, :cond_8b

    check-cast v0, Landroid/widget/VideoView;

    iput-object v0, v4, Ltg/h;->d:Landroid/widget/VideoView;

    goto :goto_93

    :cond_8b
    instance-of v2, v0, Landroid/view/SurfaceView;

    if-eqz v2, :cond_93

    check-cast v0, Landroid/view/SurfaceView;

    iput-object v0, v4, Ltg/h;->c:Landroid/view/SurfaceView;

    :cond_93
    :goto_93
    invoke-virtual {v4}, Ltg/h;->a()V

    iget-boolean v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->I:Z

    if-nez v0, :cond_a4

    sget-object v0, Lkg/g3;->x3:Lkg/g3;

    invoke-virtual {v0, v3}, Lkg/g3;->l(Z)Z

    move-result v0

    if-nez v0, :cond_a3

    goto :goto_a4

    :cond_a3
    const/4 v3, 0x0

    :cond_a4
    :goto_a4
    iput-boolean v3, v4, Ltg/h;->e:Z

    iput-object v4, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->f:Ltg/h;

    :cond_a8
    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->A:Landroid/widget/TextView;

    if-eqz v0, :cond_b1

    const-string v2, ""

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_b1
    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->getVideoPreview()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_bb

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    :cond_bb
    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->f:Ltg/h;

    if-eqz v0, :cond_c2

    invoke-virtual {v0}, Ltg/h;->j()V

    :cond_c2
    iget-object v0, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->f:Ltg/h;

    if-eqz v0, :cond_cd

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$c;->d:Ljava/lang/String;

    iget-object v2, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$c;->e:Lng/e;

    invoke-virtual {v0, v1, v2}, Ltg/h;->i(Ljava/lang/String;Lng/e;)V
    :try_end_cd
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_cd} :catch_28

    :cond_cd
    :goto_cd
    return-void

    :goto_ce
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class studio.scillarium.ottnavigator.ui.views.ShowDescriptionView.d (studio.scillarium.ottnavigator.ui.views.ShowDescriptionView$d)
.class public final Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$d;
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
.field public final synthetic a:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$d;->a:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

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

    new-instance v2, Lrh/u;

    iget-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$d;->a:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    invoke-direct {v2, v3}, Lrh/u;-><init>(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;)V

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-gtz v5, :cond_24

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_2f

    :cond_24
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_2f
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class studio.scillarium.ottnavigator.ui.views.ShowDescriptionView.e (studio.scillarium.ottnavigator.ui.views.ShowDescriptionView$e)
.class public final Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$e;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$e;->a:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView$e;->a:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    :try_start_2
    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->f:Ltg/h;

    if-eqz v1, :cond_c

    invoke-virtual {v1}, Ltg/h;->j()V

    goto :goto_c

    :catch_a
    move-exception v0

    goto :goto_16

    :cond_c
    :goto_c
    iget-object v0, v0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->A:Landroid/widget/TextView;

    if-eqz v0, :cond_15

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_15} :catch_a

    :cond_15
    return-void

    :goto_16
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class rh.o (rh.o)
.class public final synthetic Lrh/o;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Z

.field public final synthetic e:Z

.field public final synthetic f:Lpc/a;


# direct methods
.method public synthetic constructor <init>(ILstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;Ljava/lang/Object;ZZLpc/a;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lrh/o;->a:I

    iput-object p2, p0, Lrh/o;->b:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    iput-object p3, p0, Lrh/o;->c:Ljava/lang/Object;

    iput-boolean p4, p0, Lrh/o;->d:Z

    iput-boolean p5, p0, Lrh/o;->e:Z

    iput-object p6, p0, Lrh/o;->f:Lpc/a;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 34

    move-object/from16 v0, p0

    iget-object v4, v0, Lrh/o;->b:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    iget-object v1, v4, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    iget v3, v0, Lrh/o;->a:I

    if-eq v3, v1, :cond_11

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :cond_11
    iget-object v1, v4, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->M:Ljava/lang/ref/WeakReference;

    const/4 v2, 0x0

    if-eqz v1, :cond_1c

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v5, v2

    goto :goto_1e

    :cond_1c
    move-object v1, v2

    move-object v5, v1

    :goto_1e
    iget-object v2, v0, Lrh/o;->c:Ljava/lang/Object;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    iget-boolean v12, v0, Lrh/o;->d:Z

    if-eqz v1, :cond_31

    if-nez v12, :cond_31

    iget-boolean v1, v0, Lrh/o;->e:Z

    if-nez v1, :cond_31

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :cond_31
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, v4, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->M:Ljava/lang/ref/WeakReference;

    new-instance v6, Lkotlin/jvm/internal/a0;

    invoke-direct {v6}, Lkotlin/jvm/internal/a0;-><init>()V

    instance-of v1, v2, Lfg/c;

    if-eqz v1, :cond_45

    move-object v1, v2

    check-cast v1, Lfg/c;

    goto :goto_46

    :cond_45
    move-object v1, v5

    :goto_46
    iput-object v1, v6, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    new-instance v8, Lkotlin/jvm/internal/a0;

    invoke-direct {v8}, Lkotlin/jvm/internal/a0;-><init>()V

    new-instance v11, Lkotlin/jvm/internal/a0;

    invoke-direct {v11}, Lkotlin/jvm/internal/a0;-><init>()V

    new-instance v7, Lkotlin/jvm/internal/a0;

    invoke-direct {v7}, Lkotlin/jvm/internal/a0;-><init>()V

    new-instance v9, Lkotlin/jvm/internal/a0;

    invoke-direct {v9}, Lkotlin/jvm/internal/a0;-><init>()V

    new-instance v10, Lkotlin/jvm/internal/a0;

    invoke-direct {v10}, Lkotlin/jvm/internal/a0;-><init>()V

    move-object v1, v5

    new-instance v5, Lkotlin/jvm/internal/a0;

    invoke-direct {v5}, Lkotlin/jvm/internal/a0;-><init>()V

    instance-of v13, v2, Lng/i;

    iget-object v14, v0, Lrh/o;->f:Lpc/a;

    const/4 v15, -0x1

    const-wide/16 v16, 0x0

    if-eqz v13, :cond_8c

    move-object v13, v2

    check-cast v13, Lng/i;

    iget-object v13, v13, Lng/i;->k:Ljava/util/HashSet;

    if-eqz v13, :cond_7c

    invoke-static {v13}, Ldc/s;->d0(Ljava/util/Set;)Ljava/lang/Object;

    move-result-object v13

    goto :goto_7d

    :cond_7c
    const/4 v13, 0x0

    :goto_7d
    instance-of v1, v13, Lng/h;

    if-eqz v1, :cond_84

    check-cast v13, Lng/h;

    goto :goto_85

    :cond_84
    const/4 v13, 0x0

    :goto_85
    iput-object v13, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    move-object v13, v14

    const/16 v23, -0x1

    goto/16 :goto_184

    :cond_8c
    instance-of v1, v2, Lng/e;

    if-eqz v1, :cond_153

    iput-object v2, v11, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    move-object v1, v2

    check-cast v1, Lng/e;

    invoke-virtual {v1}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v8, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    iget-object v1, v11, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v1, Lng/e;

    iget-boolean v1, v1, Lng/e;->k:Z

    const/4 v13, 0x1

    if-eqz v1, :cond_bb

    sget-object v1, Lag/g0;->c:Lcc/n;

    sget-object v1, Lkg/g3;->c4:Lkg/g3;

    invoke-virtual {v1, v13}, Lkg/g3;->t(Z)J

    move-result-wide v0

    long-to-int v1, v0

    move-object v0, v14

    const-wide/32 v13, 0x36ee80

    long-to-double v13, v13

    move-object/from16 v18, v0

    int-to-double v0, v1

    mul-double v13, v13, v0

    double-to-long v0, v13

    move-wide/from16 v22, v0

    goto :goto_bf

    :cond_bb
    move-object/from16 v18, v14

    move-wide/from16 v22, v16

    :goto_bf
    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v19, Lah/e2;->e:Lah/i0;

    iget-object v0, v11, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    move-object/from16 v20, v0

    check-cast v20, Lng/e;

    const/16 v21, 0x0

    const/16 v24, 0x2

    invoke-static/range {v19 .. v24}, Lah/i0;->u(Lah/i0;Lng/e;ZJI)Lng/h;

    move-result-object v0

    iput-object v0, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    cmp-long v1, v22, v16

    if-nez v1, :cond_150

    invoke-virtual {v0}, Lng/h;->x()Z

    move-result v0

    if-nez v0, :cond_150

    iget-object v0, v4, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->x:Landroid/widget/ListView;

    if-eqz v0, :cond_10b

    sget-object v0, Lah/e2;->f:Lah/v0;

    iget-object v1, v11, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v1, Lng/e;

    const-wide/16 v19, 0x1

    iget v13, v4, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->c:I

    if-ne v13, v15, :cond_f8

    iget-boolean v13, v1, Lng/e;->k:Z

    if-eqz v13, :cond_f7

    iget v13, v4, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->d:I

    goto :goto_f8

    :cond_f7
    const/4 v13, 0x0

    :cond_f8
    :goto_f8
    iget-object v14, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v14, Lng/h;

    invoke-virtual {v14}, Lng/h;->u()J

    move-result-wide v21

    const/16 v23, -0x1

    add-long v14, v21, v19

    invoke-virtual {v0, v1, v13, v14, v15}, Lah/v0;->h(Lng/e;IJ)Ljava/util/List;

    move-result-object v0

    iput-object v0, v9, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    goto :goto_10f

    :cond_10b
    const-wide/16 v19, 0x1

    const/16 v23, -0x1

    :goto_10f
    iget-object v0, v4, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->y:Landroid/widget/ListView;

    if-eqz v0, :cond_14d

    sget-object v24, Lah/e2;->f:Lah/v0;

    iget-object v0, v11, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    move-object/from16 v25, v0

    check-cast v25, Lng/e;

    iget v0, v4, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->d:I

    iget-object v1, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v1, Lng/h;

    invoke-virtual {v1}, Lng/h;->v()J

    move-result-wide v13

    sub-long v26, v13, v19

    invoke-virtual/range {v24 .. v24}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v25, :cond_149

    const/4 v1, 0x1

    if-ge v0, v1, :cond_130

    goto :goto_149

    :cond_130
    int-to-long v13, v0

    const/4 v1, 0x3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v19

    mul-long v19, v19, v13

    add-long v28, v19, v26

    const/16 v31, 0x0

    const/16 v32, 0x10

    move/from16 v30, v0

    invoke-static/range {v24 .. v32}, Lah/v0;->j(Lah/v0;Lng/e;JJIZI)Ljava/util/List;

    move-result-object v0

    goto :goto_14b

    :cond_149
    :goto_149
    sget-object v0, Ldc/u;->a:Ldc/u;

    :goto_14b
    iput-object v0, v10, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    :cond_14d
    :goto_14d
    move-object/from16 v13, v18

    goto :goto_184

    :cond_150
    const/16 v23, -0x1

    goto :goto_14d

    :cond_153
    move-object/from16 v18, v14

    const/16 v23, -0x1

    instance-of v0, v2, Lng/h;

    if-eqz v0, :cond_15e

    iput-object v2, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    goto :goto_14d

    :cond_15e
    instance-of v0, v2, Ljh/j;

    if-eqz v0, :cond_14d

    iput-object v2, v5, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    move-object v0, v2

    check-cast v0, Ljh/j;

    iget-object v1, v0, Ljh/j;->c:Lfg/c;

    iput-object v1, v6, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    new-instance v1, Lrh/p;

    move-object/from16 v13, v18

    invoke-direct {v1, v13, v3, v4}, Lrh/p;-><init>(Lpc/a;ILstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;)V

    invoke-static {v0}, Log/a0;->b(Ljh/j;)Log/m;

    move-result-object v14

    if-eqz v14, :cond_17b

    invoke-virtual {v14, v0, v1}, Log/m;->B(Ljh/j;Lrh/p;)V

    :cond_17b
    sget-object v0, Log/d0;->a:Lcc/n;

    iget-object v0, v6, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v0, Lfg/c;

    invoke-static {v0, v1}, Log/d0;->c(Lfg/c;Lpc/a;)V

    :goto_184
    iget-object v0, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    if-eqz v0, :cond_1ed

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    iget-object v1, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v1, Lng/h;

    iget-object v1, v1, Lng/h;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v0

    iput-object v0, v11, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    if-eqz v0, :cond_1a3

    invoke-virtual {v0}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1a7

    :cond_1a3
    iget-object v0, v8, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    :cond_1a7
    iput-object v0, v8, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    iget-object v0, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v0, Lng/h;

    invoke-virtual {v0}, Lng/h;->x()Z

    move-result v0

    if-nez v0, :cond_1ed

    iget-object v0, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v0, Lng/h;

    iget-object v0, v0, Lng/h;->k:Lfg/c;

    if-eqz v0, :cond_1bd

    iput-object v0, v6, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    :cond_1bd
    iget-object v0, v6, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    if-nez v0, :cond_1de

    sget-object v0, Lah/e2;->f:Lah/v0;

    iget-object v1, v11, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v1, Lng/e;

    iget-object v14, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v14, Lng/h;

    invoke-virtual {v14}, Lng/h;->u()J

    move-result-wide v14

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v14, v15, v1}, Lah/v0;->f(JLng/e;)Lfg/c;

    move-result-object v0

    iput-object v0, v6, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    iget-object v1, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v1, Lng/h;

    iput-object v0, v1, Lng/h;->k:Lfg/c;

    :cond_1de
    iget-object v0, v6, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v0, Lfg/c;

    if-eqz v0, :cond_1ed

    new-instance v1, Lrh/q;

    const/4 v14, 0x0

    invoke-direct {v1, v3, v14, v13, v4}, Lrh/q;-><init>(IILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0, v1}, Log/d0;->c(Lfg/c;Lpc/a;)V

    :cond_1ed
    if-eqz v12, :cond_206

    iget-object v0, v4, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->N:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_1fa

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfg/c;

    goto :goto_1fb

    :cond_1fa
    const/4 v0, 0x0

    :goto_1fb
    iget-object v1, v6, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_206

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :cond_206
    new-instance v0, Ljava/lang/ref/WeakReference;

    iget-object v1, v6, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, v4, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->N:Ljava/lang/ref/WeakReference;

    iget-object v0, v4, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-eq v3, v0, :cond_21a

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :cond_21a
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v13

    new-instance v1, Lrh/t;

    invoke-direct/range {v1 .. v12}, Lrh/t;-><init>(Ljava/lang/Object;ILstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/a0;Z)V

    cmp-long v0, v13, v16

    if-gtz v0, :cond_239

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_244

    :cond_239
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1, v13, v14}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_244
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class rh.r (rh.r)
.class public final synthetic Lrh/r;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

.field public final synthetic b:Lng/e;

.field public final synthetic c:Lfg/c;

.field public final synthetic d:Lng/h;

.field public final synthetic e:I


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;Lng/e;Lfg/c;Lng/h;I)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrh/r;->a:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    iput-object p2, p0, Lrh/r;->b:Lng/e;

    iput-object p3, p0, Lrh/r;->c:Lfg/c;

    iput-object p4, p0, Lrh/r;->d:Lng/h;

    iput p5, p0, Lrh/r;->e:I

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    sget v0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->U:I

    iget v0, p0, Lrh/r;->e:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lrh/r;->a:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    iget-object v2, p0, Lrh/r;->b:Lng/e;

    iget-object v3, p0, Lrh/r;->c:Lfg/c;

    iget-object v4, p0, Lrh/r;->d:Lng/h;

    invoke-virtual {v1, v2, v3, v4, v0}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->j(Lng/e;Lfg/c;Lng/h;Ljava/lang/Integer;)Z

    move-result v0

    if-nez v0, :cond_19

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->e()V

    :cond_19
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
