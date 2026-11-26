###### Class mh.p (mh.p)
.class public final Lmh/p;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/view/View$OnKeyListener;

.field public final b:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "TT;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Lpc/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/p<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final d:I

.field public final e:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "TT;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public final f:I

.field public final g:I

.field public final h:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final i:Landroidx/recyclerview/widget/RecyclerView$f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/recyclerview/widget/RecyclerView$f<",
            "*>;"
        }
    .end annotation
.end field

.field public final j:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

.field public final k:Landroidx/recyclerview/widget/RecyclerView;

.field public final l:Lcc/n;

.field public final m:Z

.field public final n:Lcc/n;

.field public final o:Z

.field public p:F

.field public q:J

.field public r:Landroid/view/View;

.field public s:Z

.field public final t:F


# direct methods
.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public constructor <init>(Landroidx/recyclerview/widget/RecyclerView;Lmh/b;Lmh/s;Landroid/view/View$OnKeyListener;Lpc/l;Lpc/p;Lpc/l;III)V
    .registers 27

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p10

    and-int/lit8 v3, v2, 0x2

    const/4 v4, 0x0

    if-eqz v3, :cond_d

    move-object v3, v4

    goto :goto_f

    :cond_d
    move-object/from16 v3, p2

    :goto_f
    and-int/lit8 v5, v2, 0x4

    if-eqz v5, :cond_15

    move-object v5, v4

    goto :goto_17

    :cond_15
    move-object/from16 v5, p3

    :goto_17
    and-int/lit8 v6, v2, 0x8

    if-eqz v6, :cond_1d

    move-object v6, v4

    goto :goto_1f

    :cond_1d
    move-object/from16 v6, p4

    :goto_1f
    and-int/lit8 v7, v2, 0x10

    if-eqz v7, :cond_25

    move-object v7, v4

    goto :goto_27

    :cond_25
    move-object/from16 v7, p5

    :goto_27
    and-int/lit8 v8, v2, 0x20

    if-eqz v8, :cond_2d

    move-object v8, v4

    goto :goto_2f

    :cond_2d
    move-object/from16 v8, p6

    :goto_2f
    and-int/lit8 v9, v2, 0x40

    if-eqz v9, :cond_43

    sget-object v9, Lkg/f3;->L:Lcg/z;

    invoke-virtual {v9}, Lcg/z;->a()Z

    move-result v9

    if-eqz v9, :cond_43

    sget-boolean v9, Lvh/m1;->a:Z

    const/4 v9, 0x2

    invoke-static {v9}, Lvh/m1;->m(I)I

    move-result v9

    goto :goto_44

    :cond_43
    const/4 v9, 0x0

    :goto_44
    and-int/lit16 v11, v2, 0x80

    const/4 v12, 0x1

    if-eqz v11, :cond_4b

    const/4 v11, 0x1

    goto :goto_4c

    :cond_4b
    const/4 v11, 0x0

    :goto_4c
    and-int/lit16 v13, v2, 0x100

    if-eqz v13, :cond_58

    new-instance v13, Lkg/i2;

    const/16 v14, 0x18

    invoke-direct {v13, v14}, Lkg/i2;-><init>(I)V

    goto :goto_5a

    :cond_58
    move-object/from16 v13, p7

    :goto_5a
    and-int/lit16 v14, v2, 0x200

    if-eqz v14, :cond_60

    const/4 v14, 0x1

    goto :goto_62

    :cond_60
    move/from16 v14, p8

    :goto_62
    and-int/lit16 v2, v2, 0x400

    if-eqz v2, :cond_68

    const/4 v2, 0x0

    goto :goto_6a

    :cond_68
    move/from16 v2, p9

    :goto_6a
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v6, v0, Lmh/p;->a:Landroid/view/View$OnKeyListener;

    iput-object v7, v0, Lmh/p;->b:Lpc/l;

    iput-object v8, v0, Lmh/p;->c:Lpc/p;

    iput v9, v0, Lmh/p;->d:I

    iput-object v13, v0, Lmh/p;->e:Lpc/l;

    iput v14, v0, Lmh/p;->f:I

    iput v2, v0, Lmh/p;->g:I

    new-instance v7, Lmh/e;

    invoke-direct {v7, v11}, Lmh/e;-><init>(Z)V

    new-instance v8, Lcc/n;

    invoke-direct {v8, v7}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v8, v0, Lmh/p;->l:Lcc/n;

    if-eq v14, v12, :cond_8b

    const/4 v7, 0x1

    goto :goto_8c

    :cond_8b
    const/4 v7, 0x0

    :goto_8c
    iput-boolean v7, v0, Lmh/p;->m:Z

    new-instance v8, Ldh/c;

    const/16 v11, 0xa

    invoke-direct {v8, v11}, Ldh/c;-><init>(I)V

    new-instance v13, Lcc/n;

    invoke-direct {v13, v8}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v13, v0, Lmh/p;->n:Lcc/n;

    const/high16 v8, 0x3f800000    # 1.0f

    iput v8, v0, Lmh/p;->p:F

    const/high16 v8, 0x3f000000    # 0.5f

    iput v8, v0, Lmh/p;->t:F

    instance-of v8, v1, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz v8, :cond_ac

    move-object v8, v1

    check-cast v8, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    goto :goto_ad

    :cond_ac
    move-object v8, v4

    :goto_ad
    if-eqz v8, :cond_b6

    invoke-virtual {v8}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getOrientation()I

    move-result v13

    if-ne v13, v12, :cond_c8

    goto :goto_ca

    :cond_b6
    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$o;

    move-result-object v13

    instance-of v15, v13, Landroidx/recyclerview/widget/LinearLayoutManager;

    if-eqz v15, :cond_c1

    check-cast v13, Landroidx/recyclerview/widget/LinearLayoutManager;

    goto :goto_c2

    :cond_c1
    move-object v13, v4

    :goto_c2
    if-eqz v13, :cond_ca

    iget v13, v13, Landroidx/recyclerview/widget/LinearLayoutManager;->p:I

    if-nez v13, :cond_ca

    :cond_c8
    const/4 v13, 0x0

    goto :goto_cb

    :cond_ca
    :goto_ca
    const/4 v13, 0x1

    :goto_cb
    iput-boolean v13, v0, Lmh/p;->o:Z

    sget-object v15, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v15

    if-eqz v15, :cond_140

    if-eqz v8, :cond_140

    invoke-virtual {v8}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v8}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v15

    new-instance v10, Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v10, v11, v4}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-virtual {v8}, Landroid/view/View;->getId()I

    move-result v11

    invoke-virtual {v10, v11}, Landroid/view/View;->setId(I)V

    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v8}, Landroid/view/View;->getPaddingLeft()I

    move-result v11

    invoke-virtual {v8}, Landroid/view/View;->getPaddingTop()I

    move-result v12

    invoke-virtual {v8}, Landroid/view/View;->getPaddingRight()I

    move-result v4

    move/from16 p5, v2

    invoke-virtual {v8}, Landroid/view/View;->getPaddingBottom()I

    move-result v2

    invoke-virtual {v10, v11, v12, v4, v2}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {v8}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v10, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v8}, Landroidx/recyclerview/widget/RecyclerView;->getClipToPadding()Z

    move-result v2

    invoke-virtual {v10, v2}, Landroidx/recyclerview/widget/RecyclerView;->setClipToPadding(Z)V

    invoke-virtual {v8}, Landroidx/recyclerview/widget/RecyclerView;->isNestedScrollingEnabled()Z

    move-result v2

    invoke-virtual {v10, v2}, Landroidx/recyclerview/widget/RecyclerView;->setNestedScrollingEnabled(Z)V

    invoke-virtual {v8}, Landroid/view/View;->getOverScrollMode()I

    move-result v2

    invoke-virtual {v10, v2}, Landroid/view/View;->setOverScrollMode(I)V

    new-instance v2, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    invoke-direct {v2, v13}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(I)V

    invoke-virtual {v10, v2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$o;)V

    invoke-virtual {v1, v15}, Landroid/view/ViewGroup;->removeViewAt(I)V

    invoke-virtual {v1, v10, v15}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    iput-object v10, v0, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v1, 0x0

    iput-object v1, v0, Lmh/p;->j:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    goto :goto_146

    :cond_140
    move/from16 p5, v2

    iput-object v1, v0, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    iput-object v8, v0, Lmh/p;->j:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    :goto_146
    if-eqz v5, :cond_153

    iget-object v1, v5, Lmh/s;->i:Ljava/util/ArrayList;

    invoke-static {v1}, Lkotlin/jvm/internal/d0;->a(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lmh/p;->h:Ljava/util/List;

    iput-object v5, v0, Lmh/p;->i:Landroidx/recyclerview/widget/RecyclerView$f;

    goto :goto_17e

    :cond_153
    if-eqz v3, :cond_164

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lmh/p;->h:Ljava/util/List;

    new-instance v2, Lmh/t;

    invoke-direct {v2, v3, v1}, Lmh/t;-><init>(Lmh/b;Ljava/util/ArrayList;)V

    iput-object v2, v0, Lmh/p;->i:Landroidx/recyclerview/widget/RecyclerView$f;

    goto :goto_17e

    :cond_164
    sget-object v1, Lag/g0;->c:Lcc/n;

    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lmh/p;->h:Ljava/util/List;

    new-instance v2, Lmh/t;

    new-instance v3, Lmh/l;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    invoke-direct {v2, v3, v1}, Lmh/t;-><init>(Lmh/b;Ljava/util/ArrayList;)V

    iput-object v2, v0, Lmh/p;->i:Landroidx/recyclerview/widget/RecyclerView$f;

    :goto_17e
    iget-object v1, v0, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v2, v0, Lmh/p;->i:Landroidx/recyclerview/widget/RecyclerView$f;

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$f;)V

    if-lez v9, :cond_191

    iget-object v1, v0, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v2, Lmh/m;

    invoke-direct {v2, v0}, Lmh/m;-><init>(Lmh/p;)V

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->i(Landroidx/recyclerview/widget/RecyclerView$n;)V

    :cond_191
    if-eqz v7, :cond_1d7

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    if-lez v14, :cond_19a

    goto :goto_19b

    :cond_19a
    const/4 v1, 0x0

    :goto_19b
    if-eqz v1, :cond_1a2

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_1a3

    :cond_1a2
    const/4 v1, 0x1

    :goto_1a3
    iget-object v2, v0, Lmh/p;->j:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz v2, :cond_1b9

    invoke-virtual {v2, v1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setSpanCount(I)V

    if-nez v14, :cond_1df

    if-lez p5, :cond_1df

    iget-object v1, v0, Lmh/p;->j:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    new-instance v2, Lmh/q;

    invoke-direct {v2, v0}, Lmh/q;-><init>(Lmh/p;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    goto :goto_1df

    :cond_1b9
    iget-object v2, v0, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v3, Landroidx/recyclerview/widget/GridLayoutManager;

    iget-object v4, v0, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    invoke-direct {v3, v1, v13}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(II)V

    invoke-virtual {v2, v3}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$o;)V

    if-nez v14, :cond_1df

    if-lez p5, :cond_1df

    iget-object v1, v0, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v2, Lmh/r;

    invoke-direct {v2, v0}, Lmh/r;-><init>(Lmh/p;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    goto :goto_1df

    :cond_1d7
    iget-object v1, v0, Lmh/p;->j:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz v1, :cond_1df

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setSpanCount(I)V

    :cond_1df
    :goto_1df
    iget-object v1, v0, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setItemViewCacheSize(I)V

    iget-object v1, v0, Lmh/p;->j:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz v1, :cond_1fa

    new-instance v2, Lmh/n;

    invoke-direct {v2, v0}, Lmh/n;-><init>(Lmh/p;)V

    invoke-virtual {v1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v1

    iget-object v1, v1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->s:Lab/e;

    iget-object v1, v1, Lab/e;->i:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1fa
    iget-object v1, v0, Lmh/p;->j:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz v1, :cond_215

    iget-object v1, v0, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v2, Lmh/o;

    invoke-direct {v2, v0}, Lmh/o;-><init>(Lmh/p;)V

    iget-object v3, v1, Landroidx/recyclerview/widget/RecyclerView;->D:Ljava/util/ArrayList;

    if-nez v3, :cond_210

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v1, Landroidx/recyclerview/widget/RecyclerView;->D:Ljava/util/ArrayList;

    :cond_210
    iget-object v1, v1, Landroidx/recyclerview/widget/RecyclerView;->D:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_215
    iget-object v1, v0, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v2, Lmh/g;

    invoke-direct {v2, v0}, Lmh/g;-><init>(Lmh/p;)V

    iget-object v1, v1, Landroidx/recyclerview/widget/RecyclerView;->r:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, v0, Lmh/p;->j:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz v1, :cond_264

    iget-object v1, v0, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setOnFlingListener(Landroidx/recyclerview/widget/RecyclerView$r;)V

    if-eqz v7, :cond_246

    new-instance v1, Lza/g;

    invoke-direct {v1}, Lza/g;-><init>()V

    new-instance v2, Lkotlin/jvm/internal/w;

    invoke-direct {v2}, Lkotlin/jvm/internal/w;-><init>()V

    iget-object v3, v0, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v3}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v3

    new-instance v4, Lmh/f;

    invoke-direct {v4, v2, v0, v1}, Lmh/f;-><init>(Lkotlin/jvm/internal/w;Lmh/p;Lza/g;)V

    invoke-virtual {v3, v4}, Landroid/view/ViewTreeObserver;->addOnTouchModeChangeListener(Landroid/view/ViewTreeObserver$OnTouchModeChangeListener;)V

    goto :goto_250

    :cond_246
    new-instance v1, Lza/g;

    invoke-direct {v1}, Lza/g;-><init>()V

    iget-object v2, v0, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v2}, Lza/g;->a(Landroidx/recyclerview/widget/RecyclerView;)V

    :goto_250
    new-instance v1, Lkotlin/jvm/internal/w;

    invoke-direct {v1}, Lkotlin/jvm/internal/w;-><init>()V

    new-instance v2, Lkotlin/jvm/internal/y;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iget-object v3, v0, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v4, Lmh/h;

    invoke-direct {v4, v1, v2, v0}, Lmh/h;-><init>(Lkotlin/jvm/internal/w;Lkotlin/jvm/internal/y;Lmh/p;)V

    invoke-virtual {v3, v4}, Landroidx/recyclerview/widget/RecyclerView;->j(Landroidx/recyclerview/widget/RecyclerView$t;)V

    :cond_264
    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Lmh/p;->j(IZ)V

    iget-object v1, v0, Lmh/p;->j:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz v1, :cond_275

    new-instance v2, Lmh/j;

    invoke-direct {v2, v0}, Lmh/j;-><init>(Lmh/p;)V

    invoke-virtual {v1, v2}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setOnKeyInterceptListener(Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$b;)V

    :cond_275
    iget-object v1, v0, Lmh/p;->j:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-nez v1, :cond_280

    if-eqz v6, :cond_280

    iget-object v1, v0, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v6}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    :cond_280
    return-void
.end method

.method public static final a(ILmh/p;)Z
    .registers 2

    iget-object p1, p1, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, p0}, Landroid/view/View;->focusSearch(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_d

    invoke-virtual {p1, p0}, Landroid/view/View;->requestFocus(I)Z

    const/4 p0, 0x1

    return p0

    :cond_d
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public final b()V
    .registers 4

    iget-object v0, p0, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    iget-object v1, p0, Lmh/p;->j:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz v1, :cond_23

    invoke-virtual {v1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getSelectedPosition()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_23

    iget-object v2, p0, Lmh/p;->h:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    add-int/2addr v1, v0

    add-int/lit8 v1, v1, -0x2

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lmh/p;->g(I)V

    :cond_23
    return-void
.end method

.method public final c()V
    .registers 4

    iget-object v0, p0, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    iget-object v1, p0, Lmh/p;->j:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz v1, :cond_1c

    invoke-virtual {v1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getSelectedPosition()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1c

    sub-int/2addr v1, v0

    add-int/lit8 v1, v1, 0x2

    const/4 v0, 0x0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lmh/p;->g(I)V

    :cond_1c
    return-void
.end method

.method public final d(Ljava/util/List;)V
    .registers 26
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NotifyDataSetChanged"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+TT;>;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    iget-object v3, v0, Lmh/p;->h:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/16 v4, 0x3e8

    if-lt v2, v4, :cond_1a

    invoke-virtual/range {p0 .. p1}, Lmh/p;->i(Ljava/util/List;)V

    return-void

    :cond_1a
    move-object v2, v3

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v2}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v3}, Ljava/util/List;->clear()V

    move-object v4, v1

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v3, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    new-instance v3, Lmh/p$a;

    invoke-direct {v3, v2, v1}, Lmh/p$a;-><init>(Ljava/util/List;Ljava/util/List;)V

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    new-instance v6, Landroidx/recyclerview/widget/k$f;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    const/4 v7, 0x0

    iput v7, v6, Landroidx/recyclerview/widget/k$f;->a:I

    iput v2, v6, Landroidx/recyclerview/widget/k$f;->b:I

    iput v7, v6, Landroidx/recyclerview/widget/k$f;->c:I

    iput v1, v6, Landroidx/recyclerview/widget/k$f;->d:I

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/2addr v2, v1

    const/4 v1, 0x1

    add-int/2addr v2, v1

    const/4 v6, 0x2

    div-int/2addr v2, v6

    mul-int/lit8 v2, v2, 0x2

    add-int/2addr v2, v1

    new-array v8, v2, [I

    div-int/lit8 v9, v2, 0x2

    new-array v2, v2, [I

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    :goto_65
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_29b

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v11

    sub-int/2addr v11, v1

    invoke-virtual {v5, v11}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroidx/recyclerview/widget/k$f;

    invoke-virtual {v11}, Landroidx/recyclerview/widget/k$f;->b()I

    move-result v12

    if-lt v12, v1, :cond_207

    invoke-virtual {v11}, Landroidx/recyclerview/widget/k$f;->a()I

    move-result v12

    if-ge v12, v1, :cond_84

    goto/16 :goto_207

    :cond_84
    invoke-virtual {v11}, Landroidx/recyclerview/widget/k$f;->b()I

    move-result v12

    invoke-virtual {v11}, Landroidx/recyclerview/widget/k$f;->a()I

    move-result v14

    add-int/2addr v14, v12

    add-int/2addr v14, v1

    div-int/2addr v14, v6

    iget v12, v11, Landroidx/recyclerview/widget/k$f;->a:I

    add-int v15, v1, v9

    aput v12, v8, v15

    iget v12, v11, Landroidx/recyclerview/widget/k$f;->b:I

    aput v12, v2, v15

    const/4 v12, 0x0

    :goto_9a
    if-ge v12, v14, :cond_207

    invoke-virtual {v11}, Landroidx/recyclerview/widget/k$f;->b()I

    move-result v15

    invoke-virtual {v11}, Landroidx/recyclerview/widget/k$f;->a()I

    move-result v16

    sub-int v15, v15, v16

    invoke-static {v15}, Ljava/lang/Math;->abs(I)I

    move-result v15

    rem-int/2addr v15, v6

    if-ne v15, v1, :cond_af

    const/4 v15, 0x1

    goto :goto_b0

    :cond_af
    const/4 v15, 0x0

    :goto_b0
    invoke-virtual {v11}, Landroidx/recyclerview/widget/k$f;->b()I

    move-result v16

    invoke-virtual {v11}, Landroidx/recyclerview/widget/k$f;->a()I

    move-result v17

    sub-int v16, v16, v17

    neg-int v13, v12

    move v6, v13

    const/16 v17, 0x2

    :goto_be
    if-gt v6, v12, :cond_153

    if-eq v6, v13, :cond_dd

    if-eq v6, v12, :cond_d3

    add-int/lit8 v18, v6, 0x1

    add-int v18, v18, v9

    aget v1, v8, v18

    add-int/lit8 v18, v6, -0x1

    add-int v18, v18, v9

    aget v7, v8, v18

    if-le v1, v7, :cond_d3

    goto :goto_dd

    :cond_d3
    add-int/lit8 v1, v6, -0x1

    add-int/2addr v1, v9

    aget v1, v8, v1

    add-int/lit8 v7, v1, 0x1

    :goto_da
    move/from16 v18, v6

    goto :goto_e4

    :cond_dd
    :goto_dd
    add-int/lit8 v1, v6, 0x1

    add-int/2addr v1, v9

    aget v1, v8, v1

    move v7, v1

    goto :goto_da

    :goto_e4
    iget v6, v11, Landroidx/recyclerview/widget/k$f;->c:I

    move/from16 v20, v6

    iget v6, v11, Landroidx/recyclerview/widget/k$f;->a:I

    sub-int v6, v7, v6

    add-int v6, v6, v20

    sub-int v6, v6, v18

    if-eqz v12, :cond_fe

    if-eq v7, v1, :cond_f5

    goto :goto_fe

    :cond_f5
    add-int/lit8 v20, v6, -0x1

    move/from16 v23, v20

    move/from16 v20, v6

    move/from16 v6, v23

    goto :goto_100

    :cond_fe
    :goto_fe
    move/from16 v20, v6

    :goto_100
    move/from16 v21, v9

    move v9, v7

    move/from16 v7, v20

    move/from16 v20, v21

    move/from16 v21, v14

    :goto_109
    iget v14, v11, Landroidx/recyclerview/widget/k$f;->b:I

    if-ge v9, v14, :cond_11c

    iget v14, v11, Landroidx/recyclerview/widget/k$f;->d:I

    if-ge v7, v14, :cond_11c

    invoke-virtual {v3, v9, v7}, Lmh/p$a;->a(II)Z

    move-result v14

    if-eqz v14, :cond_11c

    add-int/lit8 v9, v9, 0x1

    add-int/lit8 v7, v7, 0x1

    goto :goto_109

    :cond_11c
    add-int v14, v18, v20

    aput v9, v8, v14

    if-eqz v15, :cond_145

    sub-int v14, v16, v18

    move/from16 v22, v15

    add-int/lit8 v15, v13, 0x1

    if-lt v14, v15, :cond_147

    add-int/lit8 v15, v12, -0x1

    if-gt v14, v15, :cond_147

    add-int v14, v14, v20

    aget v14, v2, v14

    if-gt v14, v9, :cond_147

    new-instance v14, Landroidx/recyclerview/widget/k$g;

    invoke-direct {v14}, Ljava/lang/Object;-><init>()V

    iput v1, v14, Landroidx/recyclerview/widget/k$g;->a:I

    iput v6, v14, Landroidx/recyclerview/widget/k$g;->b:I

    iput v9, v14, Landroidx/recyclerview/widget/k$g;->c:I

    iput v7, v14, Landroidx/recyclerview/widget/k$g;->d:I

    const/4 v1, 0x0

    iput-boolean v1, v14, Landroidx/recyclerview/widget/k$g;->e:Z

    goto :goto_158

    :cond_145
    move/from16 v22, v15

    :cond_147
    add-int/lit8 v6, v18, 0x2

    move/from16 v9, v20

    move/from16 v14, v21

    move/from16 v15, v22

    const/4 v1, 0x1

    const/4 v7, 0x0

    goto/16 :goto_be

    :cond_153
    move/from16 v20, v9

    move/from16 v21, v14

    const/4 v14, 0x0

    :goto_158
    if-eqz v14, :cond_15d

    move-object v13, v14

    goto/16 :goto_20c

    :cond_15d
    invoke-virtual {v11}, Landroidx/recyclerview/widget/k$f;->b()I

    move-result v1

    invoke-virtual {v11}, Landroidx/recyclerview/widget/k$f;->a()I

    move-result v6

    sub-int/2addr v1, v6

    rem-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_16c

    const/4 v1, 0x1

    goto :goto_16d

    :cond_16c
    const/4 v1, 0x0

    :goto_16d
    invoke-virtual {v11}, Landroidx/recyclerview/widget/k$f;->b()I

    move-result v6

    invoke-virtual {v11}, Landroidx/recyclerview/widget/k$f;->a()I

    move-result v7

    sub-int/2addr v6, v7

    move v7, v13

    :goto_177
    if-gt v7, v12, :cond_1f7

    if-eq v7, v13, :cond_195

    if-eq v7, v12, :cond_18c

    add-int/lit8 v9, v7, 0x1

    add-int v9, v9, v20

    aget v9, v2, v9

    add-int/lit8 v14, v7, -0x1

    add-int v14, v14, v20

    aget v14, v2, v14

    if-ge v9, v14, :cond_18c

    goto :goto_195

    :cond_18c
    add-int/lit8 v9, v7, -0x1

    add-int v9, v9, v20

    aget v9, v2, v9

    add-int/lit8 v14, v9, -0x1

    goto :goto_19c

    :cond_195
    :goto_195
    add-int/lit8 v9, v7, 0x1

    add-int v9, v9, v20

    aget v9, v2, v9

    move v14, v9

    :goto_19c
    iget v15, v11, Landroidx/recyclerview/widget/k$f;->d:I

    move/from16 v16, v1

    iget v1, v11, Landroidx/recyclerview/widget/k$f;->b:I

    sub-int/2addr v1, v14

    sub-int/2addr v1, v7

    sub-int/2addr v15, v1

    if-eqz v12, :cond_1ad

    if-eq v14, v9, :cond_1aa

    goto :goto_1ad

    :cond_1aa
    add-int/lit8 v1, v15, 0x1

    goto :goto_1ae

    :cond_1ad
    :goto_1ad
    move v1, v15

    :goto_1ae
    move/from16 v18, v6

    :goto_1b0
    iget v6, v11, Landroidx/recyclerview/widget/k$f;->a:I

    if-le v14, v6, :cond_1cb

    iget v6, v11, Landroidx/recyclerview/widget/k$f;->c:I

    if-le v15, v6, :cond_1cb

    add-int/lit8 v6, v14, -0x1

    move/from16 v22, v7

    add-int/lit8 v7, v15, -0x1

    invoke-virtual {v3, v6, v7}, Lmh/p$a;->a(II)Z

    move-result v6

    if-eqz v6, :cond_1cd

    add-int/lit8 v14, v14, -0x1

    add-int/lit8 v15, v15, -0x1

    move/from16 v7, v22

    goto :goto_1b0

    :cond_1cb
    move/from16 v22, v7

    :cond_1cd
    add-int v7, v22, v20

    aput v14, v2, v7

    if-eqz v16, :cond_1f0

    sub-int v6, v18, v22

    if-lt v6, v13, :cond_1f0

    if-gt v6, v12, :cond_1f0

    add-int v6, v6, v20

    aget v6, v8, v6

    if-lt v6, v14, :cond_1f0

    new-instance v6, Landroidx/recyclerview/widget/k$g;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    iput v14, v6, Landroidx/recyclerview/widget/k$g;->a:I

    iput v15, v6, Landroidx/recyclerview/widget/k$g;->b:I

    iput v9, v6, Landroidx/recyclerview/widget/k$g;->c:I

    iput v1, v6, Landroidx/recyclerview/widget/k$g;->d:I

    const/4 v1, 0x1

    iput-boolean v1, v6, Landroidx/recyclerview/widget/k$g;->e:Z

    goto :goto_1f8

    :cond_1f0
    add-int/lit8 v7, v22, 0x2

    move/from16 v1, v16

    move/from16 v6, v18

    goto :goto_177

    :cond_1f7
    const/4 v6, 0x0

    :goto_1f8
    if-eqz v6, :cond_1fc

    move-object v13, v6

    goto :goto_20c

    :cond_1fc
    add-int/lit8 v12, v12, 0x1

    move/from16 v9, v20

    move/from16 v14, v21

    const/4 v1, 0x1

    const/4 v6, 0x2

    const/4 v7, 0x0

    goto/16 :goto_9a

    :cond_207
    :goto_207
    move/from16 v20, v9

    const/16 v17, 0x2

    const/4 v13, 0x0

    :goto_20c
    if-eqz v13, :cond_291

    invoke-virtual {v13}, Landroidx/recyclerview/widget/k$g;->a()I

    move-result v1

    if-lez v1, :cond_250

    iget v1, v13, Landroidx/recyclerview/widget/k$g;->d:I

    iget v6, v13, Landroidx/recyclerview/widget/k$g;->b:I

    sub-int/2addr v1, v6

    iget v7, v13, Landroidx/recyclerview/widget/k$g;->c:I

    iget v9, v13, Landroidx/recyclerview/widget/k$g;->a:I

    sub-int/2addr v7, v9

    if-eq v1, v7, :cond_248

    iget-boolean v12, v13, Landroidx/recyclerview/widget/k$g;->e:Z

    if-eqz v12, :cond_22e

    new-instance v1, Landroidx/recyclerview/widget/k$c;

    invoke-virtual {v13}, Landroidx/recyclerview/widget/k$g;->a()I

    move-result v7

    invoke-direct {v1, v9, v6, v7}, Landroidx/recyclerview/widget/k$c;-><init>(III)V

    goto :goto_24d

    :cond_22e
    if-le v1, v7, :cond_23c

    new-instance v1, Landroidx/recyclerview/widget/k$c;

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v13}, Landroidx/recyclerview/widget/k$g;->a()I

    move-result v7

    invoke-direct {v1, v9, v6, v7}, Landroidx/recyclerview/widget/k$c;-><init>(III)V

    goto :goto_24d

    :cond_23c
    new-instance v1, Landroidx/recyclerview/widget/k$c;

    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v13}, Landroidx/recyclerview/widget/k$g;->a()I

    move-result v7

    invoke-direct {v1, v9, v6, v7}, Landroidx/recyclerview/widget/k$c;-><init>(III)V

    goto :goto_24d

    :cond_248
    new-instance v1, Landroidx/recyclerview/widget/k$c;

    invoke-direct {v1, v9, v6, v7}, Landroidx/recyclerview/widget/k$c;-><init>(III)V

    :goto_24d
    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_250
    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_25c

    new-instance v1, Landroidx/recyclerview/widget/k$f;

    invoke-direct {v1}, Landroidx/recyclerview/widget/k$f;-><init>()V

    goto :goto_26a

    :cond_25c
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/16 v19, 0x1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v10, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/k$f;

    :goto_26a
    iget v6, v11, Landroidx/recyclerview/widget/k$f;->a:I

    iput v6, v1, Landroidx/recyclerview/widget/k$f;->a:I

    iget v6, v11, Landroidx/recyclerview/widget/k$f;->c:I

    iput v6, v1, Landroidx/recyclerview/widget/k$f;->c:I

    iget v6, v13, Landroidx/recyclerview/widget/k$g;->a:I

    iput v6, v1, Landroidx/recyclerview/widget/k$f;->b:I

    iget v6, v13, Landroidx/recyclerview/widget/k$g;->b:I

    iput v6, v1, Landroidx/recyclerview/widget/k$f;->d:I

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget v1, v11, Landroidx/recyclerview/widget/k$f;->b:I

    iput v1, v11, Landroidx/recyclerview/widget/k$f;->b:I

    iget v1, v11, Landroidx/recyclerview/widget/k$f;->d:I

    iput v1, v11, Landroidx/recyclerview/widget/k$f;->d:I

    iget v1, v13, Landroidx/recyclerview/widget/k$g;->c:I

    iput v1, v11, Landroidx/recyclerview/widget/k$f;->a:I

    iget v1, v13, Landroidx/recyclerview/widget/k$g;->d:I

    iput v1, v11, Landroidx/recyclerview/widget/k$f;->c:I

    invoke-virtual {v5, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_294

    :cond_291
    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_294
    move/from16 v9, v20

    const/4 v1, 0x1

    const/4 v6, 0x2

    const/4 v7, 0x0

    goto/16 :goto_65

    :cond_29b
    const/16 v17, 0x2

    sget-object v1, Landroidx/recyclerview/widget/k;->a:Landroidx/recyclerview/widget/k$a;

    invoke-static {v4, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    new-instance v1, Landroidx/recyclerview/widget/k$d;

    invoke-direct {v1, v3, v4, v8, v2}, Landroidx/recyclerview/widget/k$d;-><init>(Lmh/p$a;Ljava/util/ArrayList;[I[I)V

    new-instance v2, Landroidx/recyclerview/widget/b;

    iget-object v3, v0, Lmh/p;->i:Landroidx/recyclerview/widget/RecyclerView$f;

    invoke-direct {v2, v3}, Landroidx/recyclerview/widget/b;-><init>(Landroidx/recyclerview/widget/RecyclerView$f;)V

    new-instance v3, Landroidx/recyclerview/widget/c;

    invoke-direct {v3, v2}, Landroidx/recyclerview/widget/c;-><init>(Landroidx/recyclerview/widget/b;)V

    new-instance v2, Ljava/util/ArrayDeque;

    invoke-direct {v2}, Ljava/util/ArrayDeque;-><init>()V

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/16 v19, 0x1

    add-int/lit8 v5, v5, -0x1

    iget v6, v1, Landroidx/recyclerview/widget/k$d;->c:I

    iget v7, v1, Landroidx/recyclerview/widget/k$d;->d:I

    move v9, v7

    move v7, v6

    :goto_2c6
    if-ltz v5, :cond_3c8

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroidx/recyclerview/widget/k$c;

    iget v11, v10, Landroidx/recyclerview/widget/k$c;->a:I

    iget v12, v10, Landroidx/recyclerview/widget/k$c;->b:I

    iget v10, v10, Landroidx/recyclerview/widget/k$c;->c:I

    add-int v13, v11, v10

    add-int v14, v12, v10

    :goto_2d8
    iget-object v15, v1, Landroidx/recyclerview/widget/k$d;->b:Lmh/p$a;

    if-le v7, v13, :cond_339

    add-int/lit8 v7, v7, -0x1

    aget v16, v8, v7

    and-int/lit8 v18, v16, 0xc

    if-eqz v18, :cond_310

    shr-int/lit8 v0, v16, 0x4

    move-object/from16 p1, v4

    const/4 v4, 0x0

    invoke-static {v2, v0, v4}, Landroidx/recyclerview/widget/k$d;->a(Ljava/util/ArrayDeque;IZ)Landroidx/recyclerview/widget/k$e;

    move-result-object v0

    if-eqz v0, :cond_303

    iget v0, v0, Landroidx/recyclerview/widget/k$e;->b:I

    sub-int v0, v6, v0

    const/4 v4, 0x1

    sub-int/2addr v0, v4

    invoke-virtual {v3, v7, v0}, Landroidx/recyclerview/widget/c;->c(II)V

    and-int/lit8 v16, v16, 0x4

    if-eqz v16, :cond_334

    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v3, v0, v4}, Landroidx/recyclerview/widget/c;->b(II)V

    goto :goto_334

    :cond_303
    const/4 v4, 0x1

    new-instance v0, Landroidx/recyclerview/widget/k$e;

    sub-int v15, v6, v7

    sub-int/2addr v15, v4

    invoke-direct {v0, v7, v15, v4}, Landroidx/recyclerview/widget/k$e;-><init>(IIZ)V

    invoke-virtual {v2, v0}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    goto :goto_334

    :cond_310
    move-object/from16 p1, v4

    iget v0, v3, Landroidx/recyclerview/widget/c;->b:I

    const/4 v4, 0x2

    if-ne v0, v4, :cond_328

    iget v0, v3, Landroidx/recyclerview/widget/c;->c:I

    if-lt v0, v7, :cond_328

    add-int/lit8 v15, v7, 0x1

    if-gt v0, v15, :cond_328

    iget v0, v3, Landroidx/recyclerview/widget/c;->d:I

    const/4 v15, 0x1

    add-int/2addr v0, v15

    iput v0, v3, Landroidx/recyclerview/widget/c;->d:I

    iput v7, v3, Landroidx/recyclerview/widget/c;->c:I

    goto :goto_332

    :cond_328
    const/4 v15, 0x1

    invoke-virtual {v3}, Landroidx/recyclerview/widget/c;->a()V

    iput v7, v3, Landroidx/recyclerview/widget/c;->c:I

    iput v15, v3, Landroidx/recyclerview/widget/c;->d:I

    iput v4, v3, Landroidx/recyclerview/widget/c;->b:I

    :goto_332
    add-int/lit8 v6, v6, -0x1

    :cond_334
    :goto_334
    move-object/from16 v0, p0

    move-object/from16 v4, p1

    goto :goto_2d8

    :cond_339
    move-object/from16 p1, v4

    :cond_33b
    :goto_33b
    if-le v9, v14, :cond_39f

    add-int/lit8 v9, v9, -0x1

    iget-object v0, v1, Landroidx/recyclerview/widget/k$d;->a:[I

    aget v0, v0, v9

    and-int/lit8 v4, v0, 0xc

    if-eqz v4, :cond_376

    shr-int/lit8 v4, v0, 0x4

    const/4 v13, 0x1

    invoke-static {v2, v4, v13}, Landroidx/recyclerview/widget/k$d;->a(Ljava/util/ArrayDeque;IZ)Landroidx/recyclerview/widget/k$e;

    move-result-object v4

    if-nez v4, :cond_35e

    new-instance v0, Landroidx/recyclerview/widget/k$e;

    sub-int v4, v6, v7

    const/4 v13, 0x0

    const/16 v19, 0x1

    invoke-direct {v0, v9, v4, v13}, Landroidx/recyclerview/widget/k$e;-><init>(IIZ)V

    invoke-virtual {v2, v0}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    goto :goto_33b

    :cond_35e
    const/4 v13, 0x0

    const/16 v19, 0x1

    iget v4, v4, Landroidx/recyclerview/widget/k$e;->b:I

    sub-int v4, v6, v4

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v3, v4, v7}, Landroidx/recyclerview/widget/c;->c(II)V

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_33b

    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v4, 0x1

    invoke-virtual {v3, v7, v4}, Landroidx/recyclerview/widget/c;->b(II)V

    goto :goto_33b

    :cond_376
    const/4 v13, 0x0

    iget v0, v3, Landroidx/recyclerview/widget/c;->b:I

    const/4 v4, 0x1

    if-ne v0, v4, :cond_391

    iget v0, v3, Landroidx/recyclerview/widget/c;->c:I

    if-lt v7, v0, :cond_391

    iget v13, v3, Landroidx/recyclerview/widget/c;->d:I

    add-int v4, v0, v13

    if-gt v7, v4, :cond_391

    add-int/lit8 v13, v13, 0x1

    iput v13, v3, Landroidx/recyclerview/widget/c;->d:I

    invoke-static {v7, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, v3, Landroidx/recyclerview/widget/c;->c:I

    goto :goto_39c

    :cond_391
    invoke-virtual {v3}, Landroidx/recyclerview/widget/c;->a()V

    iput v7, v3, Landroidx/recyclerview/widget/c;->c:I

    const/4 v4, 0x1

    iput v4, v3, Landroidx/recyclerview/widget/c;->d:I

    const/4 v0, 0x1

    iput v0, v3, Landroidx/recyclerview/widget/c;->b:I

    :goto_39c
    add-int/lit8 v6, v6, 0x1

    goto :goto_33b

    :cond_39f
    move v4, v11

    const/4 v0, 0x0

    :goto_3a1
    if-ge v0, v10, :cond_3ba

    aget v7, v8, v4

    and-int/lit8 v7, v7, 0xf

    const/4 v9, 0x2

    if-ne v7, v9, :cond_3b2

    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v13, 0x1

    invoke-virtual {v3, v4, v13}, Landroidx/recyclerview/widget/c;->b(II)V

    goto :goto_3b3

    :cond_3b2
    const/4 v13, 0x1

    :goto_3b3
    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v0, v0, 0x1

    const/16 v17, 0x2

    goto :goto_3a1

    :cond_3ba
    const/4 v9, 0x2

    const/4 v13, 0x1

    add-int/lit8 v5, v5, -0x1

    move-object/from16 v0, p0

    move-object/from16 v4, p1

    move v7, v11

    move v9, v12

    const/16 v17, 0x2

    goto/16 :goto_2c6

    :cond_3c8
    invoke-virtual {v3}, Landroidx/recyclerview/widget/c;->a()V

    return-void
.end method

.method public final e()V
    .registers 2

    iget-object v0, p0, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    return-void
.end method

.method public final f(Ljava/lang/Object;Loh/d4$h;)Ljava/lang/Object;
    .registers 5

    const/4 v0, -0x1

    iget-object v1, p0, Lmh/p;->h:Ljava/util/List;

    if-nez p1, :cond_7

    const/4 p1, -0x1

    goto :goto_b

    :cond_7
    invoke-interface {v1, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    :goto_b
    if-eq p1, v0, :cond_15

    invoke-virtual {p0, p1}, Lmh/p;->g(I)V

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_15
    if-eqz p2, :cond_34

    invoke-virtual {p2}, Loh/d4$h;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    if-ltz p1, :cond_34

    move-object p2, v1

    check-cast p2, Ljava/util/Collection;

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result p2

    if-ge p1, p2, :cond_34

    invoke-virtual {p0, p1}, Lmh/p;->g(I)V

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_34
    const/4 p1, 0x0

    return-object p1
.end method

.method public final g(I)V
    .registers 4

    if-ltz p1, :cond_36

    iget-object v0, p0, Lmh/p;->h:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_b

    goto :goto_36

    :cond_b
    iget-object v0, p0, Lmh/p;->j:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz v0, :cond_22

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->R()Z

    move-result v1

    if-eqz v1, :cond_1e

    new-instance v1, Lmh/c;

    invoke-direct {v1, p1, p0, v0}, Lmh/c;-><init>(ILmh/p;Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_1e
    invoke-virtual {v0, p1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setSelectedPosition(I)V

    return-void

    :cond_22
    iget-object v0, p0, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->R()Z

    move-result v1

    if-eqz v1, :cond_33

    new-instance v1, Lmh/d;

    invoke-direct {v1, p1, p0}, Lmh/d;-><init>(ILmh/p;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_33
    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->k0(I)V

    :cond_36
    :goto_36
    return-void
.end method

.method public final h()Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    const/4 v0, 0x0

    iget-object v1, p0, Lmh/p;->j:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz v1, :cond_1a

    invoke-virtual {v1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getSelectedPosition()I

    move-result v1

    if-ltz v1, :cond_1a

    iget-object v2, p0, Lmh/p;->h:Ljava/util/List;

    move-object v3, v2

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result v3

    if-ge v1, v3, :cond_1a

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    :cond_1a
    return-object v0
.end method

.method public final i(Ljava/util/List;)V
    .registers 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NotifyDataSetChanged"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+TT;>;)V"
        }
    .end annotation

    iget-object v0, p0, Lmh/p;->h:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    check-cast p1, Ljava/util/Collection;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    iget-object p1, p0, Lmh/p;->i:Landroidx/recyclerview/widget/RecyclerView$f;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$f;->notifyDataSetChanged()V

    return-void
.end method

.method public final j(IZ)V
    .registers 9

    iget-object v0, p0, Lmh/p;->n:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x2

    const/high16 v3, 0x3f800000    # 1.0f

    iget-object v4, p0, Lmh/p;->j:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eq v0, v1, :cond_77

    const v1, 0x3f828f5c    # 1.02f

    const/4 v5, 0x1

    if-eqz v0, :cond_50

    if-eqz v4, :cond_21

    const/high16 v0, 0x3f400000    # 0.75f

    invoke-virtual {v4, v0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setSmoothScrollSpeedFactor(F)V

    :cond_21
    if-eqz v4, :cond_28

    const/16 v0, 0x8

    invoke-virtual {v4, v0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setSmoothScrollMaxPendingMoves(I)V

    :cond_28
    if-eqz p1, :cond_40

    if-eq p1, v5, :cond_3d

    if-eq p1, v2, :cond_39

    const/4 v0, 0x3

    if-eq p1, v0, :cond_35

    const v3, 0x3f933333    # 1.15f

    goto :goto_40

    :cond_35
    const v3, 0x3f8ccccd    # 1.1f

    goto :goto_40

    :cond_39
    const v3, 0x3f866666    # 1.05f

    goto :goto_40

    :cond_3d
    const v3, 0x3f828f5c    # 1.02f

    :cond_40
    :goto_40
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    const-wide/16 v0, 0xc8

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    new-instance v1, Lcc/j;

    invoke-direct {v1, p1, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_99

    :cond_50
    if-eqz v4, :cond_57

    const/high16 v0, 0x3e800000    # 0.25f

    invoke-virtual {v4, v0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setSmoothScrollSpeedFactor(F)V

    :cond_57
    if-eqz v4, :cond_5d

    const/4 v0, 0x4

    invoke-virtual {v4, v0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setSmoothScrollMaxPendingMoves(I)V

    :cond_5d
    invoke-static {v5, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    if-nez p1, :cond_64

    goto :goto_67

    :cond_64
    const v3, 0x3f828f5c    # 1.02f

    :goto_67
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    const-wide/16 v0, 0x64

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    new-instance v1, Lcc/j;

    invoke-direct {v1, p1, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_99

    :cond_77
    if-eqz v4, :cond_7f

    const p1, 0x3d4ccccd    # 0.05f

    invoke-virtual {v4, p1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setSmoothScrollSpeedFactor(F)V

    :cond_7f
    if-eqz v4, :cond_84

    invoke-virtual {v4, v2}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setSmoothScrollMaxPendingMoves(I)V

    :cond_84
    iget-object p1, p0, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Landroidx/recyclerview/widget/RecyclerView$l;)V

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    new-instance v1, Lcc/j;

    invoke-direct {v1, p1, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_99
    iget-object p1, v1, Lcc/j;->a:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    iget-object v0, v1, Lcc/j;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    iput p1, p0, Lmh/p;->p:F

    iput-wide v0, p0, Lmh/p;->q:J

    iput-boolean p2, p0, Lmh/p;->s:Z

    return-void
.end method

.method public final k()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    iget-object v0, p0, Lmh/p;->h:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

###### Class mh.p.a (mh.p$a)
.class public final Lmh/p$a;
.super Landroidx/recyclerview/widget/k$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final synthetic b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+TT;>;",
            "Ljava/util/List<",
            "+TT;>;)V"
        }
    .end annotation

    iput-object p1, p0, Lmh/p$a;->a:Ljava/util/List;

    iput-object p2, p0, Lmh/p$a;->b:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(II)Z
    .registers 4

    iget-object v0, p0, Lmh/p$a;->a:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    iget-object v0, p0, Lmh/p$a;->b:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, p2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

###### Class mh.c (mh.c)
.class public final synthetic Lmh/c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lmh/p;

.field public final synthetic c:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;


# direct methods
.method public synthetic constructor <init>(ILmh/p;Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lmh/c;->a:I

    iput-object p2, p0, Lmh/c;->b:Lmh/p;

    iput-object p3, p0, Lmh/c;->c:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lmh/c;->b:Lmh/p;

    iget-object v0, v0, Lmh/p;->h:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget v1, p0, Lmh/c;->a:I

    if-ge v1, v0, :cond_11

    iget-object v0, p0, Lmh/c;->c:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    invoke-virtual {v0, v1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setSelectedPosition(I)V

    :cond_11
    return-void
.end method

###### Class mh.d (mh.d)
.class public final synthetic Lmh/d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lmh/p;


# direct methods
.method public synthetic constructor <init>(ILmh/p;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lmh/d;->a:I

    iput-object p2, p0, Lmh/d;->b:Lmh/p;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lmh/d;->b:Lmh/p;

    iget-object v1, v0, Lmh/p;->h:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget v2, p0, Lmh/d;->a:I

    if-ge v2, v1, :cond_11

    iget-object v0, v0, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->k0(I)V

    :cond_11
    return-void
.end method

###### Class mh.e (mh.e)
.class public final synthetic Lmh/e;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Z


# direct methods
.method public synthetic constructor <init>(Z)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lmh/e;->a:Z

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    iget-boolean v0, p0, Lmh/e;->a:Z

    if-eqz v0, :cond_e

    sget-object v0, Lkg/g3;->p1:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_f

    :cond_e
    const/4 v1, 0x0

    :goto_f
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

###### Class mh.f (mh.f)
.class public final synthetic Lmh/f;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/ViewTreeObserver$OnTouchModeChangeListener;


# instance fields
.field public final synthetic a:Lkotlin/jvm/internal/w;

.field public final synthetic b:Lmh/p;

.field public final synthetic c:Lza/g;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/internal/w;Lmh/p;Lza/g;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmh/f;->a:Lkotlin/jvm/internal/w;

    iput-object p2, p0, Lmh/f;->b:Lmh/p;

    iput-object p3, p0, Lmh/f;->c:Lza/g;

    return-void
.end method


# virtual methods
.method public final onTouchModeChanged(Z)V
    .registers 6

    iget-object v0, p0, Lmh/f;->a:Lkotlin/jvm/internal/w;

    iget-object v1, p0, Lmh/f;->c:Lza/g;

    const/4 v2, 0x0

    if-eqz p1, :cond_1b

    iget-boolean v3, v0, Lkotlin/jvm/internal/w;->a:Z

    if-nez v3, :cond_1b

    iget-object p1, p0, Lmh/f;->b:Lmh/p;

    iget-object v3, p1, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v3, v2}, Landroidx/recyclerview/widget/RecyclerView;->setOnFlingListener(Landroidx/recyclerview/widget/RecyclerView$r;)V

    iget-object p1, p1, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, p1}, Lza/g;->a(Landroidx/recyclerview/widget/RecyclerView;)V

    const/4 p1, 0x1

    iput-boolean p1, v0, Lkotlin/jvm/internal/w;->a:Z

    return-void

    :cond_1b
    if-nez p1, :cond_27

    iget-boolean p1, v0, Lkotlin/jvm/internal/w;->a:Z

    if-eqz p1, :cond_27

    invoke-virtual {v1, v2}, Lza/g;->a(Landroidx/recyclerview/widget/RecyclerView;)V

    const/4 p1, 0x0

    iput-boolean p1, v0, Lkotlin/jvm/internal/w;->a:Z

    :cond_27
    return-void
.end method
