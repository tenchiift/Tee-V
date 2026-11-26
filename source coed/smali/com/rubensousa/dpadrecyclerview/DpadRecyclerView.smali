###### Class com.rubensousa.dpadrecyclerview.DpadRecyclerView (com.rubensousa.dpadrecyclerview.DpadRecyclerView)
.class public Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;
.super Landroidx/recyclerview/widget/RecyclerView;


# static fields
.field public static final synthetic a1:I


# instance fields
.field public final N0:Lza/s;

.field public final O0:Lza/k;

.field public final P0:Ljava/util/ArrayList;

.field public final Q0:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$h;

.field public final R0:Lcc/n;

.field public S0:Z

.field public T0:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

.field public U0:Z

.field public V0:Z

.field public W0:Z

.field public X0:Z

.field public Y0:Z

.field public Z0:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$b;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x4

    invoke-direct {p0, p1, p2, v0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 16

    const/4 v0, 0x2

    and-int/2addr p3, v0

    if-eqz p3, :cond_5

    const/4 p2, 0x0

    :cond_5
    const p3, 0x7f04020b

    invoke-direct {p0, p1, p2, p3}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance v1, Lza/s;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->N0:Lza/s;

    new-instance v1, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$a;

    invoke-direct {v1, p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$a;-><init>(Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;)V

    new-instance v2, Lza/k;

    invoke-direct {v2}, Lza/k;-><init>()V

    iput-object v2, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->O0:Lza/k;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->P0:Ljava/util/ArrayList;

    new-instance v2, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$h;

    invoke-direct {v2, p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$h;-><init>(Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;)V

    iput-object v2, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->Q0:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$h;

    new-instance v2, Lah/q1;

    const/16 v3, 0xc

    invoke-direct {v2, p0, v3}, Lah/q1;-><init>(Ljava/lang/Object;I)V

    new-instance v3, Lcc/n;

    invoke-direct {v3, v2}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v3, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->R0:Lcc/n;

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->U0:Z

    iput-boolean v2, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->X0:Z

    sget-object v3, Lza/q;->a:[I

    const/4 v4, 0x0

    invoke-virtual {p1, p2, v3, p3, v4}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p3

    invoke-virtual {p3, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v3

    if-nez v3, :cond_4f

    invoke-virtual {p0, v2}, Landroid/view/View;->setFocusable(Z)V

    :cond_4f
    invoke-virtual {p3, v0}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v3

    if-nez v3, :cond_58

    invoke-virtual {p0, v2}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    :cond_58
    invoke-static {p1, p2, v4, v4}, Landroidx/recyclerview/widget/RecyclerView$o;->M(Landroid/content/Context;Landroid/util/AttributeSet;II)Landroidx/recyclerview/widget/RecyclerView$o$c;

    move-result-object p1

    new-instance p2, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-direct {p2, p1}, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;-><init>(Landroidx/recyclerview/widget/RecyclerView$o$c;)V

    const/16 p1, 0x8

    iget-object v3, p2, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iget-boolean v5, v3, Lab/c;->e:Z

    invoke-virtual {p3, p1, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    const/4 v5, 0x7

    iget-boolean v6, v3, Lab/c;->f:Z

    invoke-virtual {p3, v5, v6}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v5

    iput-boolean p1, v3, Lab/c;->e:Z

    iput-boolean v5, v3, Lab/c;->f:Z

    const/16 p1, 0xa

    iget-boolean v5, v3, Lab/c;->g:Z

    invoke-virtual {p3, p1, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    const/16 v5, 0x9

    iget-boolean v6, v3, Lab/c;->h:Z

    invoke-virtual {p3, v5, v6}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v5

    iput-boolean p1, v3, Lab/c;->g:Z

    iput-boolean v5, v3, Lab/c;->h:Z

    sget-object p1, Lza/l;->c:Ljc/a;

    const/16 v5, 0xb

    invoke-virtual {p3, v5, v4}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    invoke-virtual {p1, v5}, Ljc/a;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lza/l;

    invoke-virtual {p2, p1}, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->S0(Lza/l;)V

    sget-object p1, Lza/a;->d:Ljc/a;

    const/16 v5, 0x10

    invoke-virtual {p3, v5, v4}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    invoke-virtual {p1, v5}, Ljc/a;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lza/a;

    iget-object v5, v3, Lab/c;->d:Lza/a;

    if-eq v5, p1, :cond_b2

    iput-object p1, v3, Lab/c;->d:Lza/a;

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$o;->A0()V

    :cond_b2
    const/16 p1, 0x16

    invoke-virtual {p3, p1, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, v3, Lab/c;->o:Z

    invoke-virtual {p3, v4}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p1

    if-eqz p1, :cond_cd

    invoke-virtual {p3, v4, v4}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    iget v5, v3, Lab/c;->c:I

    if-eq v5, p1, :cond_cd

    iput p1, v3, Lab/c;->c:I

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$o;->A0()V

    :cond_cd
    sget-object p1, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->f:Ljc/a;

    const/16 v3, 0x11

    const/4 v5, 0x3

    invoke-virtual {p3, v3, v5}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v3

    invoke-virtual {p1, v3}, Ljc/a;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v7, p1

    check-cast v7, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    new-instance v6, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;

    const/16 p1, 0x14

    invoke-virtual {p3, p1, v4}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v8

    const/16 p1, 0x12

    const/high16 v3, 0x3f000000    # 0.5f

    invoke-virtual {p3, p1, v3}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v9

    const/16 p1, 0x13

    invoke-virtual {p3, p1, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v10

    sget-object p1, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->c:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    if-ne v7, p1, :cond_f9

    const/4 p1, 0x1

    goto :goto_fa

    :cond_f9
    const/4 p1, 0x0

    :goto_fa
    const/16 v11, 0x15

    invoke-virtual {p3, v11, p1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v11

    invoke-direct/range {v6 .. v11}, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;-><init>(Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;IFZZ)V

    new-instance p1, Lcom/rubensousa/dpadrecyclerview/ChildAlignment;

    const/4 v7, 0x6

    invoke-virtual {p3, v7, v4}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v7

    const/4 v8, 0x4

    invoke-virtual {p3, v8, v3}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v3

    const/4 v8, 0x5

    invoke-virtual {p3, v8, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v8

    const/16 v9, 0x18

    invoke-direct {p1, v7, v3, v8, v9}, Lcom/rubensousa/dpadrecyclerview/ChildAlignment;-><init>(IFZI)V

    iget-object v3, p2, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->t:Lbb/b;

    iput-object v6, v3, Lbb/b;->d:Lcom/rubensousa/dpadrecyclerview/ParentAlignment;

    iput-object p1, v3, Lbb/b;->c:Lcom/rubensousa/dpadrecyclerview/ChildAlignment;

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$o;->A0()V

    invoke-virtual {p0, p2}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$o;)V

    const/16 p1, 0xf

    invoke-virtual {p3, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_134

    invoke-virtual {p3, p1, v4}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setItemSpacing(I)V

    :cond_134
    const/16 p1, 0xc

    invoke-virtual {p3, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_144

    invoke-virtual {p3, p1, v4}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setItemEdgeSpacing(I)V

    goto :goto_162

    :cond_144
    const/16 p1, 0xe

    invoke-virtual {p3, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_153

    invoke-virtual {p3, p1, v4}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setItemMinEdgeSpacing(I)V

    :cond_153
    const/16 p1, 0xd

    invoke-virtual {p3, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_162

    invoke-virtual {p3, p1, v4}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setItemMaxEdgeSpacing(I)V

    :cond_162
    :goto_162
    invoke-virtual {p0, v4}, Landroidx/recyclerview/widget/RecyclerView;->setPreserveFocusAfterLayout(Z)V

    const/high16 p1, 0x40000

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->setDescendantFocusability(I)V

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getItemAnimator()Landroidx/recyclerview/widget/RecyclerView$l;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setItemAnimator(Landroidx/recyclerview/widget/RecyclerView$l;)V

    invoke-virtual {p3, v5, v4}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p1

    if-lez p1, :cond_17a

    invoke-virtual {p0, p1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setFadingEdgeLength(I)V

    :cond_17a
    invoke-virtual {p0, v2}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setWillNotDraw(Z)V

    invoke-virtual {p0, v1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setChildDrawingOrderCallback(Landroidx/recyclerview/widget/RecyclerView$j;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOverScrollMode(I)V

    invoke-virtual {p3}, Landroid/content/res/TypedArray;->recycle()V

    new-instance p1, Lza/f;

    invoke-direct {p1, p0}, Lza/f;-><init>(Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;)V

    iget-object p2, p0, Landroidx/recyclerview/widget/RecyclerView;->p:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private final getGlobalFocusChangeListener()Lcb/h;
    .registers 2

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->R0:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcb/h;

    return-object v0
.end method


# virtual methods
.method public final Y(I)V
    .registers 4

    if-nez p1, :cond_23

    iget-boolean p1, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->Y0:Z

    if-eqz p1, :cond_15

    iget-boolean p1, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->W0:Z

    if-nez p1, :cond_15

    new-instance p1, Landroidx/appcompat/widget/s0;

    const/4 v0, 0x5

    invoke-direct {p1, p0, v0}, Landroidx/appcompat/widget/s0;-><init>(Ljava/lang/Object;I)V

    sget-object v0, Lt0/i0;->a:Ljava/util/WeakHashMap;

    invoke-virtual {p0, p1}, Landroid/view/View;->postOnAnimation(Ljava/lang/Runnable;)V

    :cond_15
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->W0:Z

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->T0:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    if-eqz v0, :cond_32

    iget-object v1, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iput-boolean p1, v1, Lab/c;->w:Z

    iput-boolean p1, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->C:Z

    return-void

    :cond_23
    iget-boolean p1, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->W0:Z

    if-eqz p1, :cond_32

    iget-object p1, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->T0:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    if-eqz p1, :cond_32

    iget-object v0, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lab/c;->w:Z

    iput-boolean v1, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->C:Z

    :cond_32
    return-void
.end method

.method public final dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 14

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->O0:Lza/k;

    iget-boolean v1, v0, Lza/k;->a:Z

    iget-object v2, v0, Lza/k;->j:Landroid/graphics/Paint;

    iget-object v3, v0, Lza/k;->i:Landroid/graphics/Rect;

    const/4 v4, -0x1

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-nez v1, :cond_f

    :cond_d
    :goto_d
    const/4 v1, 0x0

    goto :goto_53

    :cond_f
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-nez v1, :cond_16

    goto :goto_d

    :cond_16
    invoke-virtual {p0, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getOrientation()I

    move-result v7

    if-nez v7, :cond_22

    const/4 v7, 0x1

    goto :goto_23

    :cond_22
    const/4 v7, 0x0

    :goto_23
    invoke-static {v1}, Landroidx/recyclerview/widget/RecyclerView;->O(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v8

    if-eqz v8, :cond_2e

    invoke-virtual {v8}, Landroidx/recyclerview/widget/RecyclerView$d0;->getLayoutPosition()I

    move-result v8

    goto :goto_2f

    :cond_2e
    const/4 v8, -0x1

    :goto_2f
    if-nez v8, :cond_33

    const/4 v8, 0x1

    goto :goto_34

    :cond_33
    const/4 v8, 0x0

    :goto_34
    if-eqz v7, :cond_3f

    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v7

    goto :goto_47

    :cond_3f
    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v7

    :goto_47
    iget v9, v0, Lza/k;->c:I

    add-int/2addr v9, v7

    if-ge v1, v9, :cond_4e

    if-eqz v8, :cond_52

    :cond_4e
    if-ge v1, v7, :cond_d

    if-eqz v8, :cond_d

    :cond_52
    const/4 v1, 0x1

    :goto_53
    iget-boolean v7, v0, Lza/k;->d:Z

    if-nez v7, :cond_59

    :cond_57
    :goto_57
    const/4 v5, 0x0

    goto :goto_b3

    :cond_59
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v7

    if-nez v7, :cond_60

    goto :goto_57

    :cond_60
    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getOrientation()I

    move-result v8

    if-nez v8, :cond_68

    const/4 v8, 0x1

    goto :goto_69

    :cond_68
    const/4 v8, 0x0

    :goto_69
    sub-int/2addr v7, v5

    invoke-virtual {p0, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$f;

    move-result-object v9

    if-eqz v9, :cond_79

    invoke-virtual {v9}, Landroidx/recyclerview/widget/RecyclerView$f;->getItemCount()I

    move-result v9

    goto :goto_7a

    :cond_79
    const/4 v9, 0x0

    :goto_7a
    invoke-static {v7}, Landroidx/recyclerview/widget/RecyclerView;->O(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v10

    if-eqz v10, :cond_84

    invoke-virtual {v10}, Landroidx/recyclerview/widget/RecyclerView$d0;->getLayoutPosition()I

    move-result v4

    :cond_84
    sub-int/2addr v9, v5

    if-ne v4, v9, :cond_89

    const/4 v4, 0x1

    goto :goto_8a

    :cond_89
    const/4 v4, 0x0

    :goto_8a
    if-eqz v8, :cond_9a

    invoke-virtual {v7}, Landroid/view/View;->getRight()I

    move-result v7

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v8

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v9

    :goto_98
    sub-int/2addr v8, v9

    goto :goto_a7

    :cond_9a
    invoke-virtual {v7}, Landroid/view/View;->getBottom()I

    move-result v7

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v8

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v9

    goto :goto_98

    :goto_a7
    iget v9, v0, Lza/k;->f:I

    sub-int v9, v8, v9

    if-le v7, v9, :cond_af

    if-eqz v4, :cond_b3

    :cond_af
    if-le v7, v8, :cond_57

    if-eqz v4, :cond_57

    :cond_b3
    :goto_b3
    if-nez v5, :cond_bb

    if-nez v1, :cond_bb

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchDraw(Landroid/graphics/Canvas;)V

    return-void

    :cond_bb
    if-eqz v1, :cond_c0

    iget v4, v0, Lza/k;->b:I

    goto :goto_c1

    :cond_c0
    const/4 v4, 0x0

    :goto_c1
    if-eqz v5, :cond_c6

    iget v7, v0, Lza/k;->e:I

    goto :goto_c7

    :cond_c6
    const/4 v7, 0x0

    :goto_c7
    iget-boolean v8, v0, Lza/k;->a:Z

    if-nez v8, :cond_cd

    const/4 v8, 0x0

    goto :goto_df

    :cond_cd
    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getOrientation()I

    move-result v8

    if-nez v8, :cond_d8

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v8

    goto :goto_dc

    :cond_d8
    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v8

    :goto_dc
    iget v9, v0, Lza/k;->c:I

    add-int/2addr v8, v9

    :goto_df
    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getOrientation()I

    move-result v9

    if-nez v9, :cond_ee

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v9

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v10

    goto :goto_f6

    :cond_ee
    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v9

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v10

    :goto_f6
    iget-boolean v11, v0, Lza/k;->d:Z

    if-nez v11, :cond_fb

    goto :goto_ff

    :cond_fb
    sub-int/2addr v10, v9

    iget v9, v0, Lza/k;->f:I

    sub-int/2addr v10, v9

    :goto_ff
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v9

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getOrientation()I

    move-result v11

    if-nez v11, :cond_11c

    if-eqz v1, :cond_10c

    goto :goto_10d

    :cond_10c
    const/4 v8, 0x0

    :goto_10d
    if-eqz v5, :cond_110

    goto :goto_114

    :cond_110
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v10

    :goto_114
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-virtual {p1, v8, v6, v10, v1}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    goto :goto_12e

    :cond_11c
    if-eqz v1, :cond_11f

    goto :goto_120

    :cond_11f
    const/4 v8, 0x0

    :goto_120
    if-eqz v5, :cond_123

    goto :goto_127

    :cond_123
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v10

    :goto_127
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p1, v6, v8, v1, v10}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    :goto_12e
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchDraw(Landroid/graphics/Canvas;)V

    if-lez v4, :cond_164

    iget-object v1, v0, Lza/k;->g:Landroid/graphics/LinearGradient;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getOrientation()I

    move-result v1

    if-nez v1, :cond_150

    iput v6, v3, Landroid/graphics/Rect;->top:I

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    iput v1, v3, Landroid/graphics/Rect;->bottom:I

    iget v1, v0, Lza/k;->c:I

    iput v1, v3, Landroid/graphics/Rect;->left:I

    iget v4, v0, Lza/k;->b:I

    add-int/2addr v1, v4

    iput v1, v3, Landroid/graphics/Rect;->right:I

    goto :goto_161

    :cond_150
    iput v6, v3, Landroid/graphics/Rect;->left:I

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    iput v1, v3, Landroid/graphics/Rect;->right:I

    iget v1, v0, Lza/k;->c:I

    iput v1, v3, Landroid/graphics/Rect;->top:I

    iget v4, v0, Lza/k;->b:I

    add-int/2addr v1, v4

    iput v1, v3, Landroid/graphics/Rect;->bottom:I

    :goto_161
    invoke-virtual {p1, v3, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :cond_164
    if-lez v7, :cond_1ab

    iget-object v1, v0, Lza/k;->h:Landroid/graphics/LinearGradient;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getOrientation()I

    move-result v1

    if-nez v1, :cond_18d

    iput v6, v3, Landroid/graphics/Rect;->top:I

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    iput v1, v3, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v4

    sub-int/2addr v1, v4

    iget v4, v0, Lza/k;->f:I

    sub-int/2addr v1, v4

    iput v1, v3, Landroid/graphics/Rect;->right:I

    iget v0, v0, Lza/k;->e:I

    sub-int/2addr v1, v0

    iput v1, v3, Landroid/graphics/Rect;->left:I

    goto :goto_1a8

    :cond_18d
    iput v6, v3, Landroid/graphics/Rect;->left:I

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    iput v1, v3, Landroid/graphics/Rect;->right:I

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v4

    sub-int/2addr v1, v4

    iget v4, v0, Lza/k;->f:I

    sub-int/2addr v1, v4

    iput v1, v3, Landroid/graphics/Rect;->bottom:I

    iget v0, v0, Lza/k;->e:I

    sub-int/2addr v1, v0

    iput v1, v3, Landroid/graphics/Rect;->top:I

    :goto_1a8
    invoke-virtual {p1, v3, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :cond_1ab
    invoke-virtual {p1, v9}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
.end method

.method public final dispatchGenericFocusedEvent(Landroid/view/MotionEvent;)Z
    .registers 2

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchGenericFocusedEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .registers 4

    if-nez p1, :cond_3

    goto :goto_16

    :cond_3
    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->Z0:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$b;

    const/4 v1, 0x1

    if-eqz v0, :cond_f

    invoke-interface {v0, p1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$b;->a(Landroid/view/KeyEvent;)Z

    move-result v0

    if-ne v0, v1, :cond_f

    goto :goto_15

    :cond_f
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_16

    :goto_15
    return v1

    :cond_16
    :goto_16
    const/4 p1, 0x0

    return p1
.end method

.method public final focusSearch(I)Landroid/view/View;
    .registers 4

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->T0:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    if-eqz v0, :cond_18

    iget-object v1, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->s:Lab/e;

    iget v1, v1, Lab/e;->d:I

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_13

    invoke-virtual {p0, v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->focusSearch(Landroid/view/View;I)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_13
    invoke-virtual {p0, p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->focusSearch(Landroid/view/View;I)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_18
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->focusSearch(I)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public final getChildAlignment()Lcom/rubensousa/dpadrecyclerview/ChildAlignment;
    .registers 2

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->t:Lbb/b;

    iget-object v0, v0, Lbb/b;->c:Lcom/rubensousa/dpadrecyclerview/ChildAlignment;

    return-object v0
.end method

.method public final getCurrentSubPositions()I
    .registers 4

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->T0:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    const/4 v1, 0x0

    if-eqz v0, :cond_1e

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->s:Lab/e;

    iget-object v0, v0, Lab/e;->l:Landroidx/recyclerview/widget/RecyclerView$d0;

    instance-of v2, v0, Lza/i;

    if-eqz v2, :cond_10

    check-cast v0, Lza/i;

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    if-eqz v0, :cond_1e

    invoke-interface {v0}, Lza/i;->b()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1e

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0

    :cond_1e
    return v1
.end method

.method public final getFocusableDirection()Lza/l;
    .registers 2

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iget-object v0, v0, Lab/c;->i:Lza/l;

    return-object v0
.end method

.method public final getInitialPrefetchItemCount()I
    .registers 2

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iget v0, v0, Lab/c;->n:I

    return v0
.end method

.method public final getLoopDirection()Lza/a;
    .registers 2

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iget-object v0, v0, Lab/c;->d:Lza/a;

    return-object v0
.end method

.method public final getMaxEdgeFadingLength()I
    .registers 2

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->O0:Lza/k;

    iget v0, v0, Lza/k;->e:I

    return v0
.end method

.method public final getMaxEdgeFadingOffset()I
    .registers 2

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->O0:Lza/k;

    iget v0, v0, Lza/k;->f:I

    return v0
.end method

.method public final getMinEdgeFadingLength()I
    .registers 2

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->O0:Lza/k;

    iget v0, v0, Lza/k;->b:I

    return v0
.end method

.method public final getMinEdgeFadingOffset()I
    .registers 2

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->O0:Lza/k;

    iget v0, v0, Lza/k;->c:I

    return v0
.end method

.method public final getOnKeyInterceptListener()Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$b;
    .registers 2

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->Z0:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$b;

    return-object v0
.end method

.method public final getOnMotionInterceptListener()Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$d;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getOnUnhandledKeyListener()Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$f;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getOrientation()I
    .registers 2

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iget v0, v0, Lab/c;->a:I

    return v0
.end method

.method public final getParentAlignment()Lcom/rubensousa/dpadrecyclerview/ParentAlignment;
    .registers 2

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->t:Lbb/b;

    iget-object v0, v0, Lbb/b;->d:Lcom/rubensousa/dpadrecyclerview/ParentAlignment;

    return-object v0
.end method

.method public final getSelectedPosition()I
    .registers 2

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->T0:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    if-eqz v0, :cond_9

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->s:Lab/e;

    iget v0, v0, Lab/e;->d:I

    return v0

    :cond_9
    const/4 v0, -0x1

    return v0
.end method

.method public final getSelectedSubPosition()I
    .registers 2

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->T0:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    if-eqz v0, :cond_9

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->s:Lab/e;

    iget v0, v0, Lab/e;->e:I

    return v0

    :cond_9
    const/4 v0, -0x1

    return v0
.end method

.method public final getSmoothScrollMaxPendingAlignments()I
    .registers 2

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iget v0, v0, Lab/c;->q:I

    return v0
.end method

.method public final getSmoothScrollMaxPendingMoves()I
    .registers 2

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iget v0, v0, Lab/c;->p:I

    return v0
.end method

.method public final getSmoothScrollSpeedFactor()F
    .registers 2

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iget v0, v0, Lab/c;->u:F

    return v0
.end method

.method public final getSpacingDecoration()Lib/c;
    .registers 5

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getItemDecorationCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_5
    if-ge v1, v0, :cond_3b

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getItemDecorationCount()I

    move-result v2

    if-ltz v1, :cond_21

    if-ge v1, v2, :cond_21

    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->q:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$n;

    instance-of v3, v2, Lib/c;

    if-eqz v3, :cond_1e

    check-cast v2, Lib/c;

    return-object v2

    :cond_1e
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_21
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " is an invalid index for size "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3b
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getSpanCount()I
    .registers 2

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iget v0, v0, Lab/c;->b:I

    return v0
.end method

.method public final getSpanSizeLookup()Lza/h;
    .registers 2

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iget-object v0, v0, Lab/c;->t:Lza/h;

    return-object v0
.end method

.method public final hasOverlappingRendering()Z
    .registers 2

    iget-boolean v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->U0:Z

    return v0
.end method

.method public final m0(II)V
    .registers 4

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Landroidx/recyclerview/widget/RecyclerView;->o0(IIZ)V

    return-void
.end method

.method public final n0(II)V
    .registers 4

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Landroidx/recyclerview/widget/RecyclerView;->o0(IIZ)V

    return-void
.end method

.method public final onAttachedToWindow()V
    .registers 3

    invoke-super {p0}, Landroidx/recyclerview/widget/RecyclerView;->onAttachedToWindow()V

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->P0:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_28

    iget-boolean v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->S0:Z

    if-eqz v0, :cond_10

    goto :goto_28

    :cond_10
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->S0:Z

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-direct {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getGlobalFocusChangeListener()Lcb/h;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalFocusChangeListener(Landroid/view/ViewTreeObserver$OnGlobalFocusChangeListener;)V

    :cond_28
    :goto_28
    return-void
.end method

.method public final onDetachedFromWindow()V
    .registers 3

    invoke-super {p0}, Landroidx/recyclerview/widget/RecyclerView;->onDetachedFromWindow()V

    iget-boolean v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->S0:Z

    if-nez v0, :cond_8

    goto :goto_20

    :cond_8
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->S0:Z

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-direct {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getGlobalFocusChangeListener()Lcb/h;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnGlobalFocusChangeListener(Landroid/view/ViewTreeObserver$OnGlobalFocusChangeListener;)V

    :cond_20
    :goto_20
    return-void
.end method

.method public final onFocusChanged(ZILandroid/graphics/Rect;)V
    .registers 6

    invoke-super {p0, p1, p2, p3}, Landroid/view/ViewGroup;->onFocusChanged(ZILandroid/graphics/Rect;)V

    iget-object p2, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->T0:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    if-eqz p2, :cond_51

    iget-boolean p3, p2, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->C:Z

    if-nez p3, :cond_51

    iget-object p2, p2, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->y:Lcb/f;

    iget-object p3, p2, Lcb/f;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    if-eqz p1, :cond_18

    iget-object v0, p2, Lcb/f;->c:Lhb/b;

    iget-object v0, v0, Lhb/b;->k:Lhb/f;

    if-eqz v0, :cond_18

    return-void

    :cond_18
    if-eqz p1, :cond_21

    iget-object v0, p2, Lcb/f;->b:Lab/c;

    iget-boolean v0, v0, Lab/c;->s:Z

    if-nez v0, :cond_21

    goto :goto_51

    :cond_21
    if-eqz p1, :cond_51

    iget-object p1, p2, Lcb/f;->e:Lab/e;

    iget p1, p1, Lab/e;->d:I

    const/4 v0, -0x1

    if-ne p1, v0, :cond_2b

    goto :goto_51

    :cond_2b
    :goto_2b
    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView$o;->G()I

    move-result v0

    if-ge p1, v0, :cond_51

    invoke-virtual {p3, p1}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_38

    goto :goto_51

    :cond_38
    invoke-static {v0}, Ldb/b;->l(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_4e

    invoke-virtual {v0}, Landroid/view/View;->hasFocus()Z

    move-result p1

    if-nez p1, :cond_51

    new-instance p1, Lcb/e;

    const/4 p3, 0x0

    invoke-direct {p1, p3, p2, v0}, Lcb/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, p1}, Landroid/view/View;->postOnAnimation(Ljava/lang/Runnable;)V

    return-void

    :cond_4e
    add-int/lit8 p1, p1, 0x1

    goto :goto_2b

    :cond_51
    :goto_51
    return-void
.end method

.method public final onMeasure(II)V
    .registers 8

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$o;

    move-result-object v0

    if-nez v0, :cond_a

    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->onMeasure(II)V

    return-void

    :cond_a
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getOrientation()I

    move-result v1

    const/4 v2, 0x1

    const/high16 v3, 0x40000000    # 2.0f

    const/4 v4, -0x2

    if-ne v1, v2, :cond_28

    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-ne v1, v4, :cond_28

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    invoke-static {p2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->onMeasure(II)V

    return-void

    :cond_28
    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getOrientation()I

    move-result v1

    if-nez v1, :cond_3e

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-ne v0, v4, :cond_3e

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    invoke-static {p1, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->onMeasure(II)V

    return-void

    :cond_3e
    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->onMeasure(II)V

    return-void
.end method

.method public final onRequestFocusInDescendants(ILandroid/graphics/Rect;)Z
    .registers 5

    iget-boolean v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->V0:Z

    if-eqz v0, :cond_5

    goto :goto_24

    :cond_5
    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->T0:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    if-eqz v0, :cond_24

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->y:Lcb/f;

    iget-object v1, v0, Lcb/f;->b:Lab/c;

    iget-boolean v1, v1, Lab/c;->l:Z

    if-eqz v1, :cond_12

    goto :goto_24

    :cond_12
    iget-object v1, v0, Lcb/f;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    iget-object v0, v0, Lcb/f;->e:Lab/e;

    iget v0, v0, Lab/e;->d:I

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1f

    goto :goto_24

    :cond_1f
    invoke-virtual {v0, p1, p2}, Landroid/view/View;->requestFocus(ILandroid/graphics/Rect;)Z

    move-result p1

    return p1

    :cond_24
    :goto_24
    const/4 p1, 0x0

    return p1
.end method

.method public final onRtlPropertiesChanged(I)V
    .registers 4

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onRtlPropertiesChanged(I)V

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->T0:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    if-eqz v0, :cond_11

    iget v1, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->p:I

    if-ne v1, p1, :cond_c

    goto :goto_11

    :cond_c
    iput p1, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->p:I

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->A0()V

    :cond_11
    :goto_11
    return-void
.end method

.method public final onSizeChanged(IIII)V
    .registers 7

    invoke-super {p0, p1, p2, p3, p4}, Landroidx/recyclerview/widget/RecyclerView;->onSizeChanged(IIII)V

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->O0:Lza/k;

    iget v1, v0, Lza/k;->e:I

    if-nez v1, :cond_a

    goto :goto_2c

    :cond_a
    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getOrientation()I

    move-result v1

    if-nez v1, :cond_1d

    if-eq p1, p3, :cond_2c

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result p2

    invoke-virtual {v0, p1, p2}, Lza/k;->a(II)Landroid/graphics/LinearGradient;

    move-result-object p1

    iput-object p1, v0, Lza/k;->h:Landroid/graphics/LinearGradient;

    goto :goto_29

    :cond_1d
    if-eq p2, p4, :cond_2c

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result p1

    invoke-virtual {v0, p2, p1}, Lza/k;->b(II)Landroid/graphics/LinearGradient;

    move-result-object p1

    iput-object p1, v0, Lza/k;->h:Landroid/graphics/LinearGradient;

    :goto_29
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_2c
    :goto_2c
    return-void
.end method

.method public final r0(II)Z
    .registers 3

    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->r0(II)Z

    move-result p1

    if-nez p2, :cond_9

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->W0:Z

    :cond_9
    return p1
.end method

.method public final removeView(Landroid/view/View;)V
    .registers 3

    invoke-virtual {p1}, Landroid/view/View;->hasFocus()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->x0(Z)V

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-boolean p1, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->V0:Z

    if-eqz p1, :cond_17

    invoke-virtual {p0}, Landroid/view/View;->hasFocus()Z

    move-result p1

    if-nez p1, :cond_17

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_17
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->V0:Z

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->T0:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    if-eqz v0, :cond_22

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->s:Lab/e;

    iput-boolean p1, v0, Lab/e;->c:Z

    :cond_22
    return-void
.end method

.method public final removeViewAt(I)V
    .registers 4

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Landroid/view/View;->hasFocus()Z

    move-result v0

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    invoke-virtual {p0, v0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->x0(Z)V

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->removeViewAt(I)V

    iget-boolean p1, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->V0:Z

    if-eqz p1, :cond_20

    invoke-virtual {p0}, Landroid/view/View;->hasFocus()Z

    move-result p1

    if-nez p1, :cond_20

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_20
    iput-boolean v1, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->V0:Z

    iget-object p1, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->T0:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    if-eqz p1, :cond_2a

    iget-object p1, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->s:Lab/e;

    iput-boolean v1, p1, Lab/e;->c:Z

    :cond_2a
    return-void
.end method

.method public final requestLayout()V
    .registers 2

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getScrollState()I

    move-result v0

    if-eqz v0, :cond_f

    iget-boolean v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->X0:Z

    if-eqz v0, :cond_b

    goto :goto_f

    :cond_b
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->Y0:Z

    return-void

    :cond_f
    :goto_f
    invoke-super {p0}, Landroidx/recyclerview/widget/RecyclerView;->requestLayout()V

    return-void
.end method

.method public setAdapter(Landroidx/recyclerview/widget/RecyclerView$f;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/recyclerview/widget/RecyclerView$f<",
            "*>;)V"
        }
    .end annotation

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$f;

    move-result-object v0

    iget-object v1, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->Q0:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$h;

    if-eqz v0, :cond_b

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView$f;->unregisterAdapterDataObserver(Landroidx/recyclerview/widget/RecyclerView$h;)V

    :cond_b
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$f;)V

    if-eqz p1, :cond_13

    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/RecyclerView$f;->registerAdapterDataObserver(Landroidx/recyclerview/widget/RecyclerView$h;)V

    :cond_13
    return-void
.end method

.method public final setChildDrawingOrderCallback(Landroidx/recyclerview/widget/RecyclerView$j;)V
    .registers 2

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setChildDrawingOrderCallback(Landroidx/recyclerview/widget/RecyclerView$j;)V

    return-void
.end method

.method public final setExtraLayoutSpaceStrategy(Lza/j;)V
    .registers 3

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object p1

    iget-object v0, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lza/a;->a:Lza/a;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$o;->A0()V

    return-void
.end method

.method public final setFadingEdgeLength(I)V
    .registers 8

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->setFadingEdgeLength(I)V

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$o;

    move-result-object v0

    if-eqz v0, :cond_55

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->O0:Lza/k;

    iget-boolean v1, v0, Lza/k;->a:Z

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne v1, v5, :cond_14

    goto :goto_2f

    :cond_14
    iput-boolean v5, v0, Lza/k;->a:Z

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    iget-boolean v1, v0, Lza/k;->a:Z

    if-nez v1, :cond_29

    iget-boolean v1, v0, Lza/k;->d:Z

    if-eqz v1, :cond_22

    goto :goto_29

    :cond_22
    invoke-virtual {p0, v3, v4}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    invoke-virtual {p0, v5}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setWillNotDraw(Z)V

    goto :goto_2f

    :cond_29
    :goto_29
    invoke-virtual {p0, v2, v4}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    invoke-virtual {p0, v3}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setWillNotDraw(Z)V

    :goto_2f
    iget-boolean v1, v0, Lza/k;->d:Z

    if-ne v1, v5, :cond_34

    goto :goto_4f

    :cond_34
    iput-boolean v5, v0, Lza/k;->d:Z

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    iget-boolean v1, v0, Lza/k;->a:Z

    if-nez v1, :cond_49

    iget-boolean v0, v0, Lza/k;->d:Z

    if-eqz v0, :cond_42

    goto :goto_49

    :cond_42
    invoke-virtual {p0, v3, v4}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    invoke-virtual {p0, v5}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setWillNotDraw(Z)V

    goto :goto_4f

    :cond_49
    :goto_49
    invoke-virtual {p0, v2, v4}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    invoke-virtual {p0, v3}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setWillNotDraw(Z)V

    :goto_4f
    invoke-virtual {p0, p1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setMaxEdgeFadingLength(I)V

    invoke-virtual {p0, p1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setMinEdgeFadingLength(I)V

    :cond_55
    return-void
.end method

.method public final setFocusDrawingOrderEnabled(Z)V
    .registers 3

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->setChildrenDrawingOrderEnabled(Z)V

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iput-boolean p1, v0, Lab/c;->r:Z

    return-void
.end method

.method public final setFocusSearchDisabled(Z)V
    .registers 3

    if-eqz p1, :cond_5

    const/high16 v0, 0x60000

    goto :goto_7

    :cond_5
    const/high16 v0, 0x40000

    :goto_7
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->setDescendantFocusability(I)V

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iput-boolean p1, v0, Lab/c;->l:Z

    return-void
.end method

.method public final setFocusSearchEnabledDuringAnimations(Z)V
    .registers 3

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iput-boolean p1, v0, Lab/c;->m:Z

    return-void
.end method

.method public final setFocusableDirection(Lza/l;)V
    .registers 3

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->S0(Lza/l;)V

    return-void
.end method

.method public final setGravity(I)V
    .registers 5

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-object v1, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iget v2, v1, Lab/c;->c:I

    if-eq v2, p1, :cond_f

    iput p1, v1, Lab/c;->c:I

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->A0()V

    :cond_f
    return-void
.end method

.method public final setHasFixedSize(Z)V
    .registers 2

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setHasFixedSize(Z)V

    return-void
.end method

.method public final setHasOverlappingRendering(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->U0:Z

    return-void
.end method

.method public final setInitialPrefetchItemCount(I)V
    .registers 3

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    if-ltz p1, :cond_b

    iput p1, v0, Lab/c;->n:I

    return-void

    :cond_b
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Failed requirement."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final setItemAnimator(Landroidx/recyclerview/widget/RecyclerView$l;)V
    .registers 3

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Landroidx/recyclerview/widget/RecyclerView$l;)V

    instance-of v0, p1, Landroidx/recyclerview/widget/z;

    if-eqz v0, :cond_c

    check-cast p1, Landroidx/recyclerview/widget/z;

    const/4 v0, 0x0

    iput-boolean v0, p1, Landroidx/recyclerview/widget/z;->g:Z

    :cond_c
    return-void
.end method

.method public final setItemEdgeSpacing(I)V
    .registers 3

    new-instance v0, Lza/b;

    invoke-direct {v0, p1, p0}, Lza/b;-><init>(ILcom/rubensousa/dpadrecyclerview/DpadRecyclerView;)V

    invoke-virtual {p0, v0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->z0(Lpc/l;)V

    return-void
.end method

.method public final setItemMaxEdgeSpacing(I)V
    .registers 3

    new-instance v0, Lza/d;

    invoke-direct {v0, p1, p0}, Lza/d;-><init>(ILcom/rubensousa/dpadrecyclerview/DpadRecyclerView;)V

    invoke-virtual {p0, v0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->z0(Lpc/l;)V

    return-void
.end method

.method public final setItemMinEdgeSpacing(I)V
    .registers 3

    new-instance v0, Lza/c;

    invoke-direct {v0, p1, p0}, Lza/c;-><init>(ILcom/rubensousa/dpadrecyclerview/DpadRecyclerView;)V

    invoke-virtual {p0, v0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->z0(Lpc/l;)V

    return-void
.end method

.method public final setItemPrefetchEnabled(Z)V
    .registers 4

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-boolean v1, v0, Landroidx/recyclerview/widget/RecyclerView$o;->i:Z

    if-eq p1, v1, :cond_16

    iput-boolean p1, v0, Landroidx/recyclerview/widget/RecyclerView$o;->i:Z

    const/4 p1, 0x0

    iput p1, v0, Landroidx/recyclerview/widget/RecyclerView$o;->j:I

    iget-object p1, v0, Landroidx/recyclerview/widget/RecyclerView$o;->b:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p1, :cond_16

    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView;->c:Landroidx/recyclerview/widget/RecyclerView$v;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$v;->n()V

    :cond_16
    return-void
.end method

.method public final setItemSpacing(I)V
    .registers 3

    new-instance v0, Lza/e;

    invoke-direct {v0, p1, p0}, Lza/e;-><init>(ILcom/rubensousa/dpadrecyclerview/DpadRecyclerView;)V

    invoke-virtual {p0, v0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->z0(Lpc/l;)V

    return-void
.end method

.method public final setLayoutEnabled(Z)V
    .registers 5

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-object v1, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iget-boolean v2, v1, Lab/c;->s:Z

    if-eq v2, p1, :cond_f

    iput-boolean p1, v1, Lab/c;->s:Z

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->A0()V

    :cond_f
    return-void
.end method

.method public final setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$o;)V
    .registers 5

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$o;)V

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->N0:Lza/s;

    if-eqz v0, :cond_12

    iget-object v1, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->T0:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    if-eqz v1, :cond_12

    iget-object v1, v1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->s:Lab/e;

    iget-object v1, v1, Lab/e;->i:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_12
    iget-object v1, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->T0:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    const/4 v2, 0x0

    if-eqz v1, :cond_1a

    invoke-virtual {v1, v2}, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->T0(Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;)V

    :cond_1a
    iget-object v1, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->T0:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    if-eq v1, p1, :cond_36

    if-eqz v1, :cond_22

    iput-object v2, v1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->D:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$i;

    :cond_22
    if-eqz v1, :cond_2b

    iget-object v1, v1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->w:Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;

    iget-object v1, v1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->j:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    :cond_2b
    iget-object v1, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->T0:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    if-eqz v1, :cond_36

    iget-object v1, v1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->s:Lab/e;

    iget-object v1, v1, Lab/e;->i:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    :cond_36
    iput-object v2, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->T0:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    if-eqz p1, :cond_53

    instance-of v1, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    if-eqz v1, :cond_3f

    goto :goto_53

    :cond_3f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Only com.rubensousa.dpadrecyclerview.layoutmanager.PivotLayoutManager is supported, but got "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_53
    :goto_53
    if-eqz p1, :cond_6c

    check-cast p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    invoke-virtual {p1, p0}, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->T0(Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;)V

    new-instance v1, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$i;

    invoke-direct {v1, p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$i;-><init>(Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;)V

    iput-object v1, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->D:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$i;

    if-eqz v0, :cond_6a

    iget-object v1, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->s:Lab/e;

    iget-object v1, v1, Lab/e;->i:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_6a
    iput-object p1, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->T0:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    :cond_6c
    return-void
.end method

.method public final setLayoutWhileScrollingEnabled(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->X0:Z

    return-void
.end method

.method public final setLoopDirection(Lza/a;)V
    .registers 5

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-object v1, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iget-object v2, v1, Lab/c;->d:Lza/a;

    if-eq v2, p1, :cond_11

    iput-object p1, v1, Lab/c;->d:Lza/a;

    sget-object p1, Lza/a;->a:Lza/a;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->A0()V

    :cond_11
    return-void
.end method

.method public final setMaxEdgeFadingLength(I)V
    .registers 4

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->O0:Lza/k;

    iget v1, v0, Lza/k;->e:I

    if-ne v1, p1, :cond_7

    return-void

    :cond_7
    iput p1, v0, Lza/k;->e:I

    if-eqz p1, :cond_2b

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getOrientation()I

    move-result p1

    if-nez p1, :cond_1e

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lza/k;->a(II)Landroid/graphics/LinearGradient;

    move-result-object p1

    goto :goto_2c

    :cond_1e
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lza/k;->b(II)Landroid/graphics/LinearGradient;

    move-result-object p1

    goto :goto_2c

    :cond_2b
    const/4 p1, 0x0

    :goto_2c
    iput-object p1, v0, Lza/k;->h:Landroid/graphics/LinearGradient;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final setMaxEdgeFadingOffset(I)V
    .registers 4

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->O0:Lza/k;

    iget v1, v0, Lza/k;->f:I

    if-eq v1, p1, :cond_b

    iput p1, v0, Lza/k;->f:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_b
    return-void
.end method

.method public final setMinEdgeFadingLength(I)V
    .registers 12

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->O0:Lza/k;

    iget v1, v0, Lza/k;->b:I

    if-ne v1, p1, :cond_7

    return-void

    :cond_7
    iput p1, v0, Lza/k;->b:I

    if-eqz p1, :cond_34

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getOrientation()I

    move-result p1

    if-nez p1, :cond_22

    new-instance v1, Landroid/graphics/LinearGradient;

    iget p1, v0, Lza/k;->b:I

    int-to-float v4, p1

    const/high16 v7, -0x1000000

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    goto :goto_35

    :cond_22
    new-instance v2, Landroid/graphics/LinearGradient;

    iget p1, v0, Lza/k;->b:I

    int-to-float v6, p1

    const/high16 v8, -0x1000000

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object v1, v2

    goto :goto_35

    :cond_34
    const/4 v1, 0x0

    :goto_35
    iput-object v1, v0, Lza/k;->g:Landroid/graphics/LinearGradient;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final setMinEdgeFadingOffset(I)V
    .registers 4

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->O0:Lza/k;

    iget v1, v0, Lza/k;->c:I

    if-eq v1, p1, :cond_b

    iput p1, v0, Lza/k;->c:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_b
    return-void
.end method

.method public final setOnChildLaidOutListener(Lza/m;)V
    .registers 3

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->w:Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->j:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    if-eqz p1, :cond_18

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->w:Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->h:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_18
    return-void
.end method

.method public final setOnKeyInterceptListener(Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$b;)V
    .registers 2

    iput-object p1, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->Z0:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$b;

    return-void
.end method

.method public final setOnMotionInterceptListener(Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$d;)V
    .registers 2

    return-void
.end method

.method public final setOnTouchInterceptListener(Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$e;)V
    .registers 2

    return-void
.end method

.method public final setOnUnhandledKeyListener(Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$f;)V
    .registers 2

    return-void
.end method

.method public final setOrientation(I)V
    .registers 7

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-object v1, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iget v2, v1, Lab/c;->a:I

    if-eq v2, p1, :cond_36

    const/4 v2, 0x1

    if-eqz p1, :cond_18

    if-ne p1, v2, :cond_10

    goto :goto_18

    :cond_10
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid orientation value. Must be RecyclerView.HORIZONTAL or RecyclerView.VERTICAL"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_18
    :goto_18
    iput p1, v1, Lab/c;->a:I

    iget-object p1, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->r:Ldb/b;

    iget-object v1, p1, Ldb/b;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    iget-object v3, p1, Ldb/b;->b:Lab/c;

    iget v4, v3, Lab/c;->a:I

    invoke-static {v1, v4}, Landroidx/recyclerview/widget/t;->a(Landroidx/recyclerview/widget/RecyclerView$o;I)Landroidx/recyclerview/widget/t;

    move-result-object v4

    iput-object v4, p1, Ldb/b;->c:Landroidx/recyclerview/widget/t;

    invoke-virtual {v3}, Lab/c;->b()Z

    move-result v3

    xor-int/2addr v2, v3

    invoke-static {v1, v2}, Landroidx/recyclerview/widget/t;->a(Landroidx/recyclerview/widget/RecyclerView$o;I)Landroidx/recyclerview/widget/t;

    move-result-object v1

    iput-object v1, p1, Ldb/b;->d:Landroidx/recyclerview/widget/t;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->A0()V

    :cond_36
    return-void
.end method

.method public final setRecycleChildrenOnDetach(Z)V
    .registers 3

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iput-boolean p1, v0, Lab/c;->v:Z

    return-void
.end method

.method public final setReverseLayout(Z)V
    .registers 5

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-object v1, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iget-boolean v2, v1, Lab/c;->j:Z

    if-eq v2, p1, :cond_f

    iput-boolean p1, v1, Lab/c;->j:Z

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->A0()V

    :cond_f
    return-void
.end method

.method public final setScrollEnabled(Z)V
    .registers 5

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-object v1, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iget-boolean v2, v1, Lab/c;->k:Z

    if-ne v2, p1, :cond_b

    goto :goto_16

    :cond_b
    iput-boolean p1, v1, Lab/c;->k:Z

    if-eqz p1, :cond_16

    iget-object p1, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->v:Lhb/b;

    iget-boolean v0, v1, Lab/c;->o:Z

    invoke-static {p1, v0}, Lhb/b;->d(Lhb/b;Z)V

    :cond_16
    :goto_16
    return-void
.end method

.method public final setSelectedPosition(I)V
    .registers 4

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    const/4 v1, 0x0

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->v:Lhb/b;

    invoke-virtual {v0, p1, v1, v1}, Lhb/b;->c(IIZ)V

    return-void
.end method

.method public final setSelectedPositionSmooth(I)V
    .registers 5

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    const/4 v1, 0x1

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->v:Lhb/b;

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2, v1}, Lhb/b;->c(IIZ)V

    return-void
.end method

.method public final setSelectedSubPosition(I)V
    .registers 5

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-object v1, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->s:Lab/e;

    iget v1, v1, Lab/e;->d:I

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->v:Lhb/b;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Lhb/b;->c(IIZ)V

    return-void
.end method

.method public final setSelectedSubPositionSmooth(I)V
    .registers 5

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-object v1, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->s:Lab/e;

    iget v1, v1, Lab/e;->d:I

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->v:Lhb/b;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, p1, v2}, Lhb/b;->c(IIZ)V

    return-void
.end method

.method public final setSmoothFocusChangesEnabled(Z)V
    .registers 3

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iput-boolean p1, v0, Lab/c;->o:Z

    return-void
.end method

.method public final setSmoothScrollBehavior(Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$g;)V
    .registers 2

    return-void
.end method

.method public final setSmoothScrollMaxPendingAlignments(I)V
    .registers 3

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    if-lez p1, :cond_b

    iput p1, v0, Lab/c;->q:I

    return-void

    :cond_b
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Failed requirement."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final setSmoothScrollMaxPendingMoves(I)V
    .registers 3

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    if-ltz p1, :cond_b

    iput p1, v0, Lab/c;->p:I

    return-void

    :cond_b
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Failed requirement."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final setSmoothScrollSpeedFactor(F)V
    .registers 4

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    const/4 v1, 0x0

    cmpl-float v1, p1, v1

    if-lez v1, :cond_e

    iput p1, v0, Lab/c;->u:F

    return-void

    :cond_e
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Failed requirement."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final setSpanCount(I)V
    .registers 9

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-object v1, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iget v2, v1, Lab/c;->b:I

    if-eq v2, p1, :cond_4c

    const/4 v2, 0x1

    if-le p1, v2, :cond_12

    iget-object v3, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->t:Lbb/b;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_12
    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, v1, Lab/c;->b:I

    iget-object p1, v1, Lab/c;->t:Lza/h;

    iget-object v1, p1, Lza/h;->a:Landroid/util/SparseIntArray;

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->clear()V

    iget-object p1, p1, Lza/h;->b:Landroid/util/SparseIntArray;

    invoke-virtual {p1}, Landroid/util/SparseIntArray;->clear()V

    iget-object p1, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->u:Lcb/i;

    const/4 v1, -0x1

    iput v1, p1, Lcb/i;->b:I

    iget-object p1, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->w:Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;

    iget-object v1, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->g:Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout$a;

    iget-object v3, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->b:Lbb/b;

    iget-object v4, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->f:Ldb/b;

    iget-object v5, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    iget-object v6, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->c:Lab/c;

    iget v6, v6, Lab/c;->b:I

    if-le v6, v2, :cond_3f

    new-instance v2, Leb/a;

    invoke-direct {v2, v5, v4, v3, v1}, Leb/a;-><init>(Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;Ldb/b;Lbb/b;Ldb/f;)V

    goto :goto_44

    :cond_3f
    new-instance v2, Lfb/a;

    invoke-direct {v2, v5, v4, v3, v1}, Lfb/a;-><init>(Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;Ldb/b;Lbb/b;Ldb/f;)V

    :goto_44
    iput-object v2, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->i:Ldb/h;

    invoke-virtual {p1}, Lcom/rubensousa/dpadrecyclerview/layoutmanager/layout/PivotLayout;->c()V

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->A0()V

    :cond_4c
    return-void
.end method

.method public final setSpanSizeLookup(Lza/h;)V
    .registers 5

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v0

    iget-object v1, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iget-object v2, v1, Lab/c;->t:Lza/h;

    if-eq p1, v2, :cond_1d

    iput-object p1, v1, Lab/c;->t:Lza/h;

    sget-object v1, Lza/h;->e:Lza/h$a;

    if-eq p1, v1, :cond_15

    const/4 v1, 0x1

    iput-boolean v1, p1, Lza/h;->c:Z

    iput-boolean v1, p1, Lza/h;->d:Z

    :cond_15
    iget-object p1, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->u:Lcb/i;

    const/4 v1, -0x1

    iput v1, p1, Lcb/i;->b:I

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->A0()V

    :cond_1d
    return-void
.end method

.method public final setWillNotDraw(Z)V
    .registers 2

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->setWillNotDraw(Z)V

    return-void
.end method

.method public final w0()V
    .registers 3

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->R()Z

    move-result v0

    if-nez v0, :cond_26

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getScrollState()I

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_26

    :cond_d
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->q:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_16

    return-void

    :cond_16
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->n:Landroidx/recyclerview/widget/RecyclerView$o;

    if-eqz v0, :cond_1f

    const-string v1, "Cannot invalidate item decorations during a scroll or layout"

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView$o;->c(Ljava/lang/String;)V

    :cond_1f
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->T()V

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->requestLayout()V

    return-void

    :cond_26
    :goto_26
    new-instance v0, Lcom/applovin/impl/sdk/z;

    const/4 v1, 0x3

    invoke-direct {v0, p0, v1}, Lcom/applovin/impl/sdk/z;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final x0(Z)V
    .registers 3

    if-eqz p1, :cond_a

    invoke-virtual {p0}, Landroid/view/View;->isFocusable()Z

    move-result p1

    if-eqz p1, :cond_a

    const/4 p1, 0x1

    goto :goto_b

    :cond_a
    const/4 p1, 0x0

    :goto_b
    iput-boolean p1, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->V0:Z

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->T0:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    if-eqz v0, :cond_15

    iget-object v0, v0, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->s:Lab/e;

    iput-boolean p1, v0, Lab/e;->c:Z

    :cond_15
    if-eqz p1, :cond_1a

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_1a
    return-void
.end method

.method public final y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;
    .registers 3

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->T0:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "PivotLayoutManager is null. Check for unnecessary usages of RecyclerView.setLayoutManager(null) or just set a new PivotLayoutManager."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final z0(Lpc/l;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Landroidx/recyclerview/widget/RecyclerView$n;",
            "+",
            "Landroidx/recyclerview/widget/RecyclerView$n;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getSpacingDecoration()Lib/c;

    move-result-object v0

    invoke-interface {p1, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$n;

    if-eqz v0, :cond_f

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->g0(Landroidx/recyclerview/widget/RecyclerView$n;)V

    :cond_f
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->i(Landroidx/recyclerview/widget/RecyclerView$n;)V

    return-void
.end method

###### Class com.rubensousa.dpadrecyclerview.DpadRecyclerView.a (com.rubensousa.dpadrecyclerview.DpadRecyclerView$a)
.class public final Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/recyclerview/widget/RecyclerView$j;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# instance fields
.field public final synthetic a:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;


# direct methods
.method public constructor <init>(Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$a;->a:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    return-void
.end method


# virtual methods
.method public final a(II)I
    .registers 6

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$a;->a:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    iget-object v1, v0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->T0:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    if-eqz v1, :cond_23

    iget-object v2, v1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->s:Lab/e;

    iget v2, v2, Lab/e;->d:I

    if-eqz v1, :cond_23

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView$o;->r(I)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_13

    goto :goto_23

    :cond_13
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v0

    if-ge p2, v0, :cond_1a

    goto :goto_23

    :cond_1a
    add-int/lit8 v1, p1, -0x1

    if-ge p2, v1, :cond_22

    add-int/2addr v0, p1

    add-int/lit8 v0, v0, -0x1

    sub-int/2addr v0, p2

    :cond_22
    return v0

    :cond_23
    :goto_23
    return p2
.end method

###### Class com.rubensousa.dpadrecyclerview.DpadRecyclerView.b (com.rubensousa.dpadrecyclerview.DpadRecyclerView$b)
.class public interface abstract Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract a(Landroid/view/KeyEvent;)Z
.end method

###### Class com.rubensousa.dpadrecyclerview.DpadRecyclerView.c (com.rubensousa.dpadrecyclerview.DpadRecyclerView$c)
.class public interface abstract Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "c"
.end annotation


# virtual methods
.method public abstract a()V
.end method

###### Class com.rubensousa.dpadrecyclerview.DpadRecyclerView.d (com.rubensousa.dpadrecyclerview.DpadRecyclerView$d)
.class public interface abstract Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "d"
.end annotation

###### Class com.rubensousa.dpadrecyclerview.DpadRecyclerView.e (com.rubensousa.dpadrecyclerview.DpadRecyclerView$e)
.class public interface abstract Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "e"
.end annotation

###### Class com.rubensousa.dpadrecyclerview.DpadRecyclerView.f (com.rubensousa.dpadrecyclerview.DpadRecyclerView$f)
.class public interface abstract Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$f;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "f"
.end annotation

###### Class com.rubensousa.dpadrecyclerview.DpadRecyclerView.g (com.rubensousa.dpadrecyclerview.DpadRecyclerView$g)
.class public interface abstract Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$g;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "g"
.end annotation

###### Class com.rubensousa.dpadrecyclerview.DpadRecyclerView.h (com.rubensousa.dpadrecyclerview.DpadRecyclerView$h)
.class public final Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$h;
.super Landroidx/recyclerview/widget/RecyclerView$h;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic b:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;


# direct methods
.method public constructor <init>(Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;)V
    .registers 2

    iput-object p1, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$h;->b:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$h;-><init>()V

    return-void
.end method


# virtual methods
.method public final onItemRangeInserted(II)V
    .registers 3

    sget p1, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->a1:I

    iget-object p1, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$h;->b:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    invoke-virtual {p1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->w0()V

    return-void
.end method

.method public final onItemRangeMoved(III)V
    .registers 4

    sget p1, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->a1:I

    iget-object p1, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$h;->b:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    invoke-virtual {p1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->w0()V

    return-void
.end method

.method public final onItemRangeRemoved(II)V
    .registers 3

    sget p1, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->a1:I

    iget-object p1, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$h;->b:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    invoke-virtual {p1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->w0()V

    return-void
.end method

###### Class com.rubensousa.dpadrecyclerview.DpadRecyclerView.i (com.rubensousa.dpadrecyclerview.DpadRecyclerView$i)
.class public final Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$i;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;


# direct methods
.method public constructor <init>(Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$i;->a:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$i;->a:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->Y0:Z

    return-void
.end method

###### Class za.b (za.b)
.class public final synthetic Lza/b;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;


# direct methods
.method public synthetic constructor <init>(ILcom/rubensousa/dpadrecyclerview/DpadRecyclerView;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lza/b;->a:I

    iput-object p2, p0, Lza/b;->b:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$n;

    sget v0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->a1:I

    instance-of v0, p1, Lib/a;

    iget v3, p0, Lza/b;->a:I

    if-eqz v0, :cond_17

    move-object v1, p1

    check-cast v1, Lib/a;

    const/4 v5, 0x0

    const/16 v6, 0x9

    const/4 v2, 0x0

    move v4, v3

    invoke-static/range {v1 .. v6}, Lib/a;->g(Lib/a;IIIII)Lib/a;

    move-result-object p1

    return-object p1

    :cond_17
    instance-of v0, p1, Lib/b;

    const/4 v1, 0x0

    if-eqz v0, :cond_25

    check-cast p1, Lib/b;

    const/16 v0, 0x9

    invoke-static {p1, v1, v3, v3, v0}, Lib/b;->g(Lib/b;IIII)Lib/b;

    move-result-object p1

    return-object p1

    :cond_25
    iget-object p1, p0, Lza/b;->b:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    invoke-virtual {p1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getSpanCount()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_34

    new-instance p1, Lib/b;

    invoke-direct {p1, v1, v3, v3}, Lib/b;-><init>(III)V

    return-object p1

    :cond_34
    new-instance p1, Lib/a;

    invoke-direct {p1, v1, v3, v3, v1}, Lib/a;-><init>(IIII)V

    return-object p1
.end method

###### Class za.c (za.c)
.class public final synthetic Lza/c;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;


# direct methods
.method public synthetic constructor <init>(ILcom/rubensousa/dpadrecyclerview/DpadRecyclerView;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lza/c;->a:I

    iput-object p2, p0, Lza/c;->b:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$n;

    sget v0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->a1:I

    instance-of v0, p1, Lib/a;

    iget v3, p0, Lza/c;->a:I

    if-eqz v0, :cond_17

    move-object v1, p1

    check-cast v1, Lib/a;

    const/4 v5, 0x0

    const/16 v6, 0xd

    const/4 v2, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lib/a;->g(Lib/a;IIIII)Lib/a;

    move-result-object p1

    return-object p1

    :cond_17
    instance-of v0, p1, Lib/b;

    const/4 v1, 0x0

    if-eqz v0, :cond_25

    check-cast p1, Lib/b;

    const/16 v0, 0xd

    invoke-static {p1, v1, v3, v1, v0}, Lib/b;->g(Lib/b;IIII)Lib/b;

    move-result-object p1

    return-object p1

    :cond_25
    iget-object p1, p0, Lza/c;->b:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    invoke-virtual {p1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getSpanCount()I

    move-result p1

    const/4 v0, 0x1

    const/16 v2, 0xc

    if-ne p1, v0, :cond_35

    invoke-static {v1, v3, v1, v2}, Lib/b$a;->a(IIII)Lib/b;

    move-result-object p1

    return-object p1

    :cond_35
    invoke-static {v1, v3, v1, v2}, Lib/a$a;->a(IIII)Lib/a;

    move-result-object p1

    return-object p1
.end method

###### Class za.d (za.d)
.class public final synthetic Lza/d;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;


# direct methods
.method public synthetic constructor <init>(ILcom/rubensousa/dpadrecyclerview/DpadRecyclerView;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lza/d;->a:I

    iput-object p2, p0, Lza/d;->b:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$n;

    sget v0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->a1:I

    instance-of v0, p1, Lib/a;

    iget v4, p0, Lza/d;->a:I

    if-eqz v0, :cond_17

    move-object v1, p1

    check-cast v1, Lib/a;

    const/4 v5, 0x0

    const/16 v6, 0xb

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lib/a;->g(Lib/a;IIIII)Lib/a;

    move-result-object p1

    return-object p1

    :cond_17
    instance-of v0, p1, Lib/b;

    const/4 v1, 0x0

    if-eqz v0, :cond_25

    check-cast p1, Lib/b;

    const/16 v0, 0xb

    invoke-static {p1, v1, v1, v4, v0}, Lib/b;->g(Lib/b;IIII)Lib/b;

    move-result-object p1

    return-object p1

    :cond_25
    iget-object p1, p0, Lza/d;->b:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    invoke-virtual {p1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getSpanCount()I

    move-result p1

    const/4 v0, 0x1

    const/16 v2, 0xa

    if-ne p1, v0, :cond_35

    invoke-static {v1, v1, v4, v2}, Lib/b$a;->a(IIII)Lib/b;

    move-result-object p1

    return-object p1

    :cond_35
    invoke-static {v1, v1, v4, v2}, Lib/a$a;->a(IIII)Lib/a;

    move-result-object p1

    return-object p1
.end method

###### Class za.e (za.e)
.class public final synthetic Lza/e;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;


# direct methods
.method public synthetic constructor <init>(ILcom/rubensousa/dpadrecyclerview/DpadRecyclerView;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lza/e;->a:I

    iput-object p2, p0, Lza/e;->b:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$n;

    sget v0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->a1:I

    instance-of v0, p1, Lib/a;

    iget v2, p0, Lza/e;->a:I

    if-eqz v0, :cond_16

    move-object v1, p1

    check-cast v1, Lib/a;

    const/4 v4, 0x0

    const/4 v6, 0x6

    const/4 v3, 0x0

    move v5, v2

    invoke-static/range {v1 .. v6}, Lib/a;->g(Lib/a;IIIII)Lib/a;

    move-result-object p1

    return-object p1

    :cond_16
    instance-of v0, p1, Lib/b;

    const/4 v1, 0x0

    if-eqz v0, :cond_24

    check-cast p1, Lib/b;

    const/16 v0, 0xe

    invoke-static {p1, v2, v1, v1, v0}, Lib/b;->g(Lib/b;IIII)Lib/b;

    move-result-object p1

    return-object p1

    :cond_24
    iget-object p1, p0, Lza/e;->b:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    invoke-virtual {p1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getSpanCount()I

    move-result p1

    const/4 v0, 0x1

    const/16 v3, 0x8

    if-ne p1, v0, :cond_34

    invoke-static {v2, v1, v1, v3}, Lib/b$a;->a(IIII)Lib/b;

    move-result-object p1

    return-object p1

    :cond_34
    invoke-static {v2, v1, v1, v3}, Lib/a$a;->a(IIII)Lib/a;

    move-result-object p1

    return-object p1
.end method

###### Class za.f (za.f)
.class public final synthetic Lza/f;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/recyclerview/widget/RecyclerView$w;


# instance fields
.field public final synthetic a:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;


# direct methods
.method public synthetic constructor <init>(Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lza/f;->a:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/recyclerview/widget/RecyclerView$d0;)V
    .registers 6

    sget v0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->a1:I

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$d0;->getAbsoluteAdapterPosition()I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_4c

    iget-object v1, p0, Lza/f;->a:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    invoke-virtual {v1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getSelectedPosition()I

    move-result v2

    if-ne p1, v2, :cond_4c

    iget-object p1, v1, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->T0:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    if-eqz p1, :cond_4c

    iget-object v1, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->s:Lab/e;

    iget-boolean p1, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->C:Z

    if-eqz p1, :cond_22

    const/4 p1, 0x0

    iput p1, v1, Lab/e;->d:I

    iput p1, v1, Lab/e;->e:I

    iput p1, v1, Lab/e;->f:I

    :cond_22
    iget-object p1, v1, Lab/e;->l:Landroidx/recyclerview/widget/RecyclerView$d0;

    if-eqz p1, :cond_49

    instance-of v2, p1, Lza/i;

    if-eqz v2, :cond_2f

    check-cast p1, Lza/i;

    invoke-interface {p1}, Lza/i;->c()V

    :cond_2f
    iget-object p1, v1, Lab/e;->g:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz p1, :cond_49

    iget-object p1, v1, Lab/e;->i:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    :goto_3b
    if-ge v0, v2, :cond_49

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lza/p;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v2, v2, -0x1

    goto :goto_3b

    :cond_49
    const/4 p1, 0x0

    iput-object p1, v1, Lab/e;->l:Landroidx/recyclerview/widget/RecyclerView$d0;

    :cond_4c
    return-void
.end method
