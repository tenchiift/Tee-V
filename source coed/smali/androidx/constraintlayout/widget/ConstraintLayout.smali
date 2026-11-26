###### Class androidx.constraintlayout.widget.ConstraintLayout (androidx.constraintlayout.widget.ConstraintLayout)
.class public Landroidx/constraintlayout/widget/ConstraintLayout;
.super Landroid/view/ViewGroup;


# static fields
.field public static p:Landroidx/constraintlayout/widget/c;


# instance fields
.field public final a:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/constraintlayout/widget/ConstraintHelper;",
            ">;"
        }
    .end annotation
.end field

.field public final c:La0/i;

.field public d:I

.field public e:I

.field public f:I

.field public g:I

.field public h:Z

.field public i:I

.field public j:Landroidx/constraintlayout/widget/b;

.field public k:Ld0/a;

.field public l:I

.field public m:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public final n:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "La0/h;",
            ">;"
        }
    .end annotation
.end field

.field public final o:Landroidx/constraintlayout/widget/ConstraintLayout$b;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->a:Landroid/util/SparseArray;

    new-instance p1, Ljava/util/ArrayList;

    const/4 v0, 0x4

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->b:Ljava/util/ArrayList;

    new-instance p1, La0/i;

    invoke-direct {p1}, La0/i;-><init>()V

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->c:La0/i;

    const/4 p1, 0x0

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->d:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->e:I

    const v0, 0x7fffffff

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->f:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->g:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->h:Z

    const/16 v0, 0x101

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->i:I

    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->j:Landroidx/constraintlayout/widget/b;

    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->k:Ld0/a;

    const/4 v0, -0x1

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->l:I

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->m:Ljava/util/HashMap;

    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->n:Landroid/util/SparseArray;

    new-instance v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;

    invoke-direct {v0, p0, p0}, Landroidx/constraintlayout/widget/ConstraintLayout$b;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/ConstraintLayout;)V

    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->o:Landroidx/constraintlayout/widget/ConstraintLayout$b;

    invoke-virtual {p0, p2, p1}, Landroidx/constraintlayout/widget/ConstraintLayout;->d(Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->a:Landroid/util/SparseArray;

    new-instance p1, Ljava/util/ArrayList;

    const/4 v0, 0x4

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->b:Ljava/util/ArrayList;

    new-instance p1, La0/i;

    invoke-direct {p1}, La0/i;-><init>()V

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->c:La0/i;

    const/4 p1, 0x0

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->d:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->e:I

    const p1, 0x7fffffff

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->f:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->g:I

    const/4 p1, 0x1

    iput-boolean p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->h:Z

    const/16 p1, 0x101

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->i:I

    const/4 p1, 0x0

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->j:Landroidx/constraintlayout/widget/b;

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->k:Ld0/a;

    const/4 p1, -0x1

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->l:I

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->m:Ljava/util/HashMap;

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->n:Landroid/util/SparseArray;

    new-instance p1, Landroidx/constraintlayout/widget/ConstraintLayout$b;

    invoke-direct {p1, p0, p0}, Landroidx/constraintlayout/widget/ConstraintLayout$b;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/ConstraintLayout;)V

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->o:Landroidx/constraintlayout/widget/ConstraintLayout$b;

    invoke-virtual {p0, p2, p3}, Landroidx/constraintlayout/widget/ConstraintLayout;->d(Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private getPaddingWidth()I
    .registers 5

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int/2addr v2, v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingStart()I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingEnd()I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    add-int/2addr v1, v0

    if-lez v1, :cond_26

    return v1

    :cond_26
    return v2
.end method

.method public static getSharedValues()Landroidx/constraintlayout/widget/c;
    .registers 2

    sget-object v0, Landroidx/constraintlayout/widget/ConstraintLayout;->p:Landroidx/constraintlayout/widget/c;

    if-nez v0, :cond_17

    new-instance v0, Landroidx/constraintlayout/widget/c;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Landroid/util/SparseIntArray;

    invoke-direct {v1}, Landroid/util/SparseIntArray;-><init>()V

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, v0, Landroidx/constraintlayout/widget/c;->a:Ljava/util/HashMap;

    sput-object v0, Landroidx/constraintlayout/widget/ConstraintLayout;->p:Landroidx/constraintlayout/widget/c;

    :cond_17
    sget-object v0, Landroidx/constraintlayout/widget/ConstraintLayout;->p:Landroidx/constraintlayout/widget/c;

    return-object v0
.end method


# virtual methods
.method public final b(I)Landroid/view/View;
    .registers 3

    iget-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->a:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    return-object p1
.end method

.method public final c(Landroid/view/View;)La0/h;
    .registers 4

    if-ne p1, p0, :cond_5

    iget-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->c:La0/i;

    return-object p1

    :cond_5
    if-eqz p1, :cond_35

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v0, v0, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    if-eqz v0, :cond_18

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    iget-object p1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->q0:La0/h;

    return-object p1

    :cond_18
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    new-instance v1, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    invoke-direct {v1, v0}, Landroidx/constraintlayout/widget/ConstraintLayout$a;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v0, v0, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    if-eqz v0, :cond_35

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    iget-object p1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->q0:La0/h;

    return-object p1

    :cond_35
    const/4 p1, 0x0

    return-object p1
.end method

.method public final checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z
    .registers 2

    instance-of p1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    return p1
.end method

.method public final d(Landroid/util/AttributeSet;I)V
    .registers 10

    iget-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->c:La0/i;

    iput-object p0, v0, La0/h;->h0:Landroid/view/View;

    iget-object v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->o:Landroidx/constraintlayout/widget/ConstraintLayout$b;

    iput-object v1, v0, La0/i;->v0:Lb0/b$b;

    iget-object v2, v0, La0/i;->t0:Lb0/e;

    iput-object v1, v2, Lb0/e;->f:Lb0/b$b;

    iget-object v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->a:Landroid/util/SparseArray;

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v2

    invoke-virtual {v1, v2, p0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v1, 0x0

    iput-object v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->j:Landroidx/constraintlayout/widget/b;

    if-eqz p1, :cond_a3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    sget-object v3, Ld0/d;->b:[I

    const/4 v4, 0x0

    invoke-virtual {v2, p1, v3, p2, v4}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->getIndexCount()I

    move-result p2

    const/4 v2, 0x0

    :goto_2a
    if-ge v2, p2, :cond_a0

    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result v3

    const/16 v5, 0x10

    if-ne v3, v5, :cond_3d

    iget v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->d:I

    invoke-virtual {p1, v3, v5}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v3

    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->d:I

    goto :goto_9d

    :cond_3d
    const/16 v5, 0x11

    if-ne v3, v5, :cond_4a

    iget v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->e:I

    invoke-virtual {p1, v3, v5}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v3

    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->e:I

    goto :goto_9d

    :cond_4a
    const/16 v5, 0xe

    if-ne v3, v5, :cond_57

    iget v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->f:I

    invoke-virtual {p1, v3, v5}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v3

    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->f:I

    goto :goto_9d

    :cond_57
    const/16 v5, 0xf

    if-ne v3, v5, :cond_64

    iget v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->g:I

    invoke-virtual {p1, v3, v5}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v3

    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->g:I

    goto :goto_9d

    :cond_64
    const/16 v5, 0x71

    if-ne v3, v5, :cond_71

    iget v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->i:I

    invoke-virtual {p1, v3, v5}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v3

    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->i:I

    goto :goto_9d

    :cond_71
    const/16 v5, 0x38

    if-ne v3, v5, :cond_82

    invoke-virtual {p1, v3, v4}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    if-eqz v3, :cond_9d

    :try_start_7b
    invoke-virtual {p0, v3}, Landroidx/constraintlayout/widget/ConstraintLayout;->f(I)V
    :try_end_7e
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_7b .. :try_end_7e} :catch_7f

    goto :goto_9d

    :catch_7f
    iput-object v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->k:Ld0/a;

    goto :goto_9d

    :cond_82
    const/16 v5, 0x22

    if-ne v3, v5, :cond_9d

    invoke-virtual {p1, v3, v4}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    :try_start_8a
    new-instance v5, Landroidx/constraintlayout/widget/b;

    invoke-direct {v5}, Landroidx/constraintlayout/widget/b;-><init>()V

    iput-object v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->j:Landroidx/constraintlayout/widget/b;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Landroidx/constraintlayout/widget/b;->e(ILandroid/content/Context;)V
    :try_end_98
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_8a .. :try_end_98} :catch_99

    goto :goto_9b

    :catch_99
    iput-object v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->j:Landroidx/constraintlayout/widget/b;

    :goto_9b
    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->l:I

    :cond_9d
    :goto_9d
    add-int/lit8 v2, v2, 0x1

    goto :goto_2a

    :cond_a0
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    :cond_a3
    iget p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->i:I

    iput p1, v0, La0/i;->E0:I

    const/16 p1, 0x200

    invoke-virtual {v0, p1}, La0/i;->W(I)Z

    move-result p1

    sput-boolean p1, Ly/d;->q:Z

    return-void
.end method

.method public dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 19

    move-object/from16 v0, p0

    const/4 v1, 0x0

    iget-object v2, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->b:Ljava/util/ArrayList;

    if-eqz v2, :cond_1c

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lez v3, :cond_1c

    const/4 v4, 0x0

    :goto_e
    if-ge v4, v3, :cond_1c

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/constraintlayout/widget/ConstraintHelper;

    invoke-virtual {v5, v0}, Landroidx/constraintlayout/widget/ConstraintHelper;->l(Landroidx/constraintlayout/widget/ConstraintLayout;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_e

    :cond_1c
    invoke-super/range {p0 .. p1}, Landroid/view/ViewGroup;->dispatchDraw(Landroid/graphics/Canvas;)V

    invoke-virtual {v0}, Landroid/view/View;->isInEditMode()Z

    move-result v2

    if-eqz v2, :cond_cf

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    const/4 v5, 0x0

    :goto_34
    if-ge v5, v4, :cond_cf

    invoke-virtual {v0, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    move-result v7

    const/16 v8, 0x8

    if-ne v7, v8, :cond_44

    goto/16 :goto_cb

    :cond_44
    invoke-virtual {v6}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_cb

    instance-of v7, v6, Ljava/lang/String;

    if-eqz v7, :cond_cb

    check-cast v6, Ljava/lang/String;

    const-string v7, ","

    invoke-virtual {v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    array-length v7, v6

    const/4 v8, 0x4

    if-ne v7, v8, :cond_cb

    aget-object v7, v6, v1

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    const/4 v8, 0x1

    aget-object v8, v6, v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    const/4 v9, 0x2

    aget-object v9, v6, v9

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    const/4 v10, 0x3

    aget-object v6, v6, v10

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    int-to-float v7, v7

    const/high16 v10, 0x44870000    # 1080.0f

    div-float/2addr v7, v10

    mul-float v7, v7, v2

    float-to-int v7, v7

    int-to-float v8, v8

    const/high16 v11, 0x44f00000    # 1920.0f

    div-float/2addr v8, v11

    mul-float v8, v8, v3

    float-to-int v8, v8

    int-to-float v9, v9

    div-float/2addr v9, v10

    mul-float v9, v9, v2

    float-to-int v9, v9

    int-to-float v6, v6

    div-float/2addr v6, v11

    mul-float v6, v6, v3

    float-to-int v6, v6

    new-instance v15, Landroid/graphics/Paint;

    invoke-direct {v15}, Landroid/graphics/Paint;-><init>()V

    const/high16 v10, -0x10000

    invoke-virtual {v15, v10}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v11, v7

    int-to-float v12, v8

    add-int/2addr v7, v9

    int-to-float v13, v7

    move v14, v12

    move-object/from16 v10, p1

    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v7, v11

    add-int/2addr v8, v6

    int-to-float v14, v8

    move v11, v13

    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v6, v12

    move v12, v14

    move v13, v7

    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v7, v11

    move v11, v13

    move v14, v6

    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move/from16 v16, v14

    move v14, v12

    move/from16 v12, v16

    const v6, -0xff0100

    invoke-virtual {v15, v6}, Landroid/graphics/Paint;->setColor(I)V

    move v13, v7

    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move/from16 v16, v14

    move v14, v12

    move/from16 v12, v16

    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_cb
    :goto_cb
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_34

    :cond_cf
    return-void
.end method

.method public final e()Z
    .registers 3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->flags:I

    const/high16 v1, 0x400000

    and-int/2addr v0, v1

    if-eqz v0, :cond_17

    invoke-virtual {p0}, Landroid/view/View;->getLayoutDirection()I

    move-result v0

    const/4 v1, 0x1

    if-ne v1, v0, :cond_17

    return v1

    :cond_17
    const/4 v0, 0x0

    return v0
.end method

.method public f(I)V
    .registers 4

    new-instance v0, Ld0/a;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p0, p1}, Ld0/a;-><init>(Landroid/content/Context;Landroidx/constraintlayout/widget/ConstraintLayout;I)V

    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->k:Ld0/a;

    return-void
.end method

.method public final forceLayout()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->h:Z

    invoke-super {p0}, Landroid/view/ViewGroup;->forceLayout()V

    return-void
.end method

.method public final g(La0/i;III)V
    .registers 34

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-static/range {p3 .. p3}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v3

    invoke-static/range {p3 .. p3}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v4

    invoke-static/range {p4 .. p4}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v5

    invoke-static/range {p4 .. p4}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v6

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v7

    const/4 v8, 0x0

    invoke-static {v8, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v9

    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    add-int v10, v7, v9

    invoke-direct {v0}, Landroidx/constraintlayout/widget/ConstraintLayout;->getPaddingWidth()I

    move-result v11

    iget-object v12, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->o:Landroidx/constraintlayout/widget/ConstraintLayout$b;

    iput v7, v12, Landroidx/constraintlayout/widget/ConstraintLayout$b;->b:I

    iput v9, v12, Landroidx/constraintlayout/widget/ConstraintLayout$b;->c:I

    iput v11, v12, Landroidx/constraintlayout/widget/ConstraintLayout$b;->d:I

    iput v10, v12, Landroidx/constraintlayout/widget/ConstraintLayout$b;->e:I

    move/from16 v9, p3

    iput v9, v12, Landroidx/constraintlayout/widget/ConstraintLayout$b;->f:I

    move/from16 v9, p4

    iput v9, v12, Landroidx/constraintlayout/widget/ConstraintLayout$b;->g:I

    invoke-virtual {v0}, Landroid/view/View;->getPaddingStart()I

    move-result v9

    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    invoke-virtual {v0}, Landroid/view/View;->getPaddingEnd()I

    move-result v13

    invoke-static {v8, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    if-gtz v9, :cond_5d

    if-lez v13, :cond_54

    goto :goto_5d

    :cond_54
    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v9

    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    goto :goto_64

    :cond_5d
    :goto_5d
    invoke-virtual {v0}, Landroidx/constraintlayout/widget/ConstraintLayout;->e()Z

    move-result v14

    if-eqz v14, :cond_64

    move v9, v13

    :cond_64
    :goto_64
    sub-int/2addr v4, v11

    sub-int/2addr v6, v10

    iget v10, v12, Landroidx/constraintlayout/widget/ConstraintLayout$b;->e:I

    iget v11, v12, Landroidx/constraintlayout/widget/ConstraintLayout$b;->d:I

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v12

    const/high16 v13, 0x40000000    # 2.0f

    sget-object v14, La0/h$a;->b:La0/h$a;

    sget-object v15, La0/h$a;->a:La0/h$a;

    const/high16 v8, -0x80000000

    if-eq v3, v8, :cond_a4

    if-eqz v3, :cond_90

    if-eq v3, v13, :cond_83

    move/from16 p4, v10

    move-object v8, v15

    :goto_7f
    const/high16 v10, -0x80000000

    const/4 v13, 0x0

    goto :goto_b3

    :cond_83
    iget v13, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->f:I

    sub-int/2addr v13, v11

    invoke-static {v13, v4}, Ljava/lang/Math;->min(II)I

    move-result v13

    move/from16 p4, v10

    move-object v8, v15

    :goto_8d
    const/high16 v10, -0x80000000

    goto :goto_b3

    :cond_90
    if-nez v12, :cond_9f

    iget v13, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->d:I

    const/4 v8, 0x0

    invoke-static {v8, v13}, Ljava/lang/Math;->max(II)I

    move-result v16

    move/from16 p4, v10

    move-object v8, v14

    move/from16 v13, v16

    goto :goto_8d

    :cond_9f
    const/4 v8, 0x0

    move/from16 p4, v10

    move-object v8, v14

    goto :goto_7f

    :cond_a4
    const/4 v8, 0x0

    if-nez v12, :cond_b1

    iget v13, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->d:I

    invoke-static {v8, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    :goto_ad
    move/from16 p4, v10

    move-object v8, v14

    goto :goto_8d

    :cond_b1
    move v13, v4

    goto :goto_ad

    :goto_b3
    if-eq v5, v10, :cond_e1

    if-eqz v5, :cond_cd

    const/high16 v10, 0x40000000    # 2.0f

    if-eq v5, v10, :cond_c0

    move/from16 v17, v11

    move-object v10, v15

    const/4 v12, 0x0

    goto :goto_ed

    :cond_c0
    iget v10, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->g:I

    sub-int v10, v10, p4

    invoke-static {v10, v6}, Ljava/lang/Math;->min(II)I

    move-result v10

    move v12, v10

    move/from16 v17, v11

    move-object v10, v15

    goto :goto_ed

    :cond_cd
    if-nez v12, :cond_dc

    iget v10, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->e:I

    const/4 v12, 0x0

    invoke-static {v12, v10}, Ljava/lang/Math;->max(II)I

    move-result v16

    move/from16 v17, v11

    move-object v10, v14

    move/from16 v12, v16

    goto :goto_ed

    :cond_dc
    const/4 v12, 0x0

    :goto_dd
    move/from16 v17, v11

    move-object v10, v14

    goto :goto_ed

    :cond_e1
    const/4 v10, 0x0

    if-nez v12, :cond_eb

    iget v12, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->e:I

    invoke-static {v10, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    goto :goto_dd

    :cond_eb
    move v12, v6

    goto :goto_dd

    :goto_ed
    invoke-virtual {v1}, La0/h;->q()I

    move-result v11

    move-object/from16 v18, v15

    iget-object v15, v1, La0/i;->t0:Lb0/e;

    move-object/from16 v19, v14

    iget-object v14, v1, La0/h;->C:[I

    move-object/from16 v20, v14

    const/4 v14, 0x1

    if-ne v13, v11, :cond_107

    invoke-virtual {v1}, La0/h;->k()I

    move-result v11

    if-eq v12, v11, :cond_105

    goto :goto_107

    :cond_105
    :goto_105
    const/4 v11, 0x0

    goto :goto_10a

    :cond_107
    :goto_107
    iput-boolean v14, v15, Lb0/e;->c:Z

    goto :goto_105

    :goto_10a
    iput v11, v1, La0/h;->a0:I

    iput v11, v1, La0/h;->b0:I

    const/16 v21, 0x1

    iget v14, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->f:I

    sub-int v14, v14, v17

    aput v14, v20, v11

    iget v14, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->g:I

    sub-int v14, v14, p4

    aput v14, v20, v21

    iput v11, v1, La0/h;->d0:I

    iput v11, v1, La0/h;->e0:I

    invoke-virtual {v1, v8}, La0/h;->M(La0/h$a;)V

    invoke-virtual {v1, v13}, La0/h;->O(I)V

    invoke-virtual {v1, v10}, La0/h;->N(La0/h$a;)V

    invoke-virtual {v1, v12}, La0/h;->L(I)V

    iget v8, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->d:I

    sub-int v8, v8, v17

    if-gez v8, :cond_135

    iput v11, v1, La0/h;->d0:I

    goto :goto_137

    :cond_135
    iput v8, v1, La0/h;->d0:I

    :goto_137
    iget v8, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->e:I

    sub-int v8, v8, p4

    if-gez v8, :cond_140

    iput v11, v1, La0/h;->e0:I

    goto :goto_142

    :cond_140
    iput v8, v1, La0/h;->e0:I

    :goto_142
    iput v9, v1, La0/i;->y0:I

    iput v7, v1, La0/i;->z0:I

    iget-object v7, v1, La0/i;->s0:Lb0/b;

    iget-object v8, v7, Lb0/b;->c:La0/i;

    iget-object v9, v7, Lb0/b;->a:Ljava/util/ArrayList;

    iget-object v10, v1, La0/i;->v0:Lb0/b$b;

    iget-object v11, v1, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v11

    invoke-virtual {v1}, La0/h;->q()I

    move-result v12

    invoke-virtual {v1}, La0/h;->k()I

    move-result v13

    const/16 v14, 0x80

    invoke-static {v2, v14}, La0/m;->b(II)Z

    move-result v14

    const/16 v0, 0x40

    if-nez v14, :cond_16f

    invoke-static {v2, v0}, La0/m;->b(II)Z

    move-result v2

    if-eqz v2, :cond_16d

    goto :goto_16f

    :cond_16d
    const/4 v2, 0x0

    goto :goto_170

    :cond_16f
    :goto_16f
    const/4 v2, 0x1

    :goto_170
    const/16 v17, 0x0

    sget-object v0, La0/h$a;->c:La0/h$a;

    move/from16 p2, v2

    if-eqz v2, :cond_1d6

    const/4 v2, 0x0

    :goto_179
    move/from16 v22, v11

    if-ge v2, v11, :cond_1d8

    iget-object v11, v1, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v11, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, La0/h;

    move/from16 v23, v2

    iget-object v2, v11, La0/h;->U:[La0/h$a;

    move-object/from16 v24, v2

    const/16 v16, 0x0

    aget-object v2, v24, v16

    if-ne v2, v0, :cond_194

    const/16 v25, 0x1

    goto :goto_196

    :cond_194
    const/16 v25, 0x0

    :goto_196
    aget-object v2, v24, v21

    if-ne v2, v0, :cond_19c

    const/4 v2, 0x1

    goto :goto_19d

    :cond_19c
    const/4 v2, 0x0

    :goto_19d
    if-eqz v25, :cond_1a9

    if-eqz v2, :cond_1a9

    iget v2, v11, La0/h;->Y:F

    cmpl-float v2, v2, v17

    if-lez v2, :cond_1a9

    const/4 v2, 0x1

    goto :goto_1aa

    :cond_1a9
    const/4 v2, 0x0

    :goto_1aa
    invoke-virtual {v11}, La0/h;->x()Z

    move-result v24

    if-eqz v24, :cond_1b6

    if-eqz v2, :cond_1b6

    :cond_1b2
    :goto_1b2
    const/4 v2, 0x0

    :goto_1b3
    const/high16 v11, 0x40000000    # 2.0f

    goto :goto_1db

    :cond_1b6
    invoke-virtual {v11}, La0/h;->y()Z

    move-result v24

    if-eqz v24, :cond_1bf

    if-eqz v2, :cond_1bf

    goto :goto_1b2

    :cond_1bf
    instance-of v2, v11, La0/o;

    if-eqz v2, :cond_1c4

    goto :goto_1b2

    :cond_1c4
    invoke-virtual {v11}, La0/h;->x()Z

    move-result v2

    if-nez v2, :cond_1b2

    invoke-virtual {v11}, La0/h;->y()Z

    move-result v2

    if-eqz v2, :cond_1d1

    goto :goto_1b2

    :cond_1d1
    add-int/lit8 v2, v23, 0x1

    move/from16 v11, v22

    goto :goto_179

    :cond_1d6
    move/from16 v22, v11

    :cond_1d8
    move/from16 v2, p2

    goto :goto_1b3

    :goto_1db
    if-ne v3, v11, :cond_1df

    if-eq v5, v11, :cond_1e1

    :cond_1df
    if-eqz v14, :cond_1e3

    :cond_1e1
    const/4 v11, 0x1

    goto :goto_1e4

    :cond_1e3
    const/4 v11, 0x0

    :goto_1e4
    and-int/2addr v2, v11

    if-eqz v2, :cond_471

    const/16 v16, 0x0

    aget v11, v20, v16

    invoke-static {v11, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    aget v11, v20, v21

    invoke-static {v11, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    const/high16 v11, 0x40000000    # 2.0f

    if-ne v3, v11, :cond_20a

    invoke-virtual {v1}, La0/h;->q()I

    move-result v11

    if-eq v11, v4, :cond_208

    invoke-virtual {v1, v4}, La0/h;->O(I)V

    const/4 v4, 0x1

    iput-boolean v4, v15, Lb0/e;->b:Z

    :goto_205
    const/high16 v11, 0x40000000    # 2.0f

    goto :goto_20b

    :cond_208
    const/4 v4, 0x1

    goto :goto_205

    :cond_20a
    const/4 v4, 0x1

    :goto_20b
    if-ne v5, v11, :cond_21a

    invoke-virtual {v1}, La0/h;->k()I

    move-result v11

    if-eq v11, v6, :cond_218

    invoke-virtual {v1, v6}, La0/h;->L(I)V

    iput-boolean v4, v15, Lb0/e;->b:Z

    :cond_218
    const/high16 v11, 0x40000000    # 2.0f

    :cond_21a
    if-ne v3, v11, :cond_3ca

    if-ne v5, v11, :cond_3ca

    iget-object v4, v15, Lb0/e;->e:Ljava/util/ArrayList;

    iget-object v6, v15, Lb0/e;->a:La0/i;

    iget-boolean v11, v15, Lb0/e;->b:Z

    if-nez v11, :cond_231

    iget-boolean v11, v15, Lb0/e;->c:Z

    if-eqz v11, :cond_22b

    goto :goto_231

    :cond_22b
    move/from16 v20, v2

    move-object/from16 v23, v10

    const/4 v10, 0x0

    goto :goto_273

    :cond_231
    :goto_231
    iget-object v11, v6, La0/p;->r0:Ljava/util/ArrayList;

    move/from16 v20, v2

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v2

    move-object/from16 v23, v10

    const/4 v10, 0x0

    :goto_23c
    if-ge v10, v2, :cond_261

    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v24

    add-int/lit8 v10, v10, 0x1

    move/from16 v25, v2

    move-object/from16 v2, v24

    check-cast v2, La0/h;

    invoke-virtual {v2}, La0/h;->h()V

    move/from16 v24, v10

    const/4 v10, 0x0

    iput-boolean v10, v2, La0/h;->a:Z

    iget-object v10, v2, La0/h;->d:Lb0/l;

    invoke-virtual {v10}, Lb0/l;->n()V

    iget-object v2, v2, La0/h;->e:Lb0/n;

    invoke-virtual {v2}, Lb0/n;->m()V

    move/from16 v10, v24

    move/from16 v2, v25

    goto :goto_23c

    :cond_261
    invoke-virtual {v6}, La0/h;->h()V

    const/4 v10, 0x0

    iput-boolean v10, v6, La0/h;->a:Z

    iget-object v2, v6, La0/h;->d:Lb0/l;

    invoke-virtual {v2}, Lb0/l;->n()V

    iget-object v2, v6, La0/h;->e:Lb0/n;

    invoke-virtual {v2}, Lb0/n;->m()V

    iput-boolean v10, v15, Lb0/e;->c:Z

    :goto_273
    iget-object v2, v15, Lb0/e;->d:La0/i;

    invoke-virtual {v15, v2}, Lb0/e;->b(La0/i;)V

    iput v10, v6, La0/h;->a0:I

    iget-object v2, v6, La0/h;->U:[La0/h$a;

    iput v10, v6, La0/h;->b0:I

    invoke-virtual {v6, v10}, La0/h;->j(I)La0/h$a;

    move-result-object v11

    move-object/from16 v24, v2

    const/4 v10, 0x1

    invoke-virtual {v6, v10}, La0/h;->j(I)La0/h$a;

    move-result-object v2

    iget-boolean v10, v15, Lb0/e;->b:Z

    if-eqz v10, :cond_290

    invoke-virtual {v15}, Lb0/e;->c()V

    :cond_290
    invoke-virtual {v6}, La0/h;->r()I

    move-result v10

    move-object/from16 v25, v9

    invoke-virtual {v6}, La0/h;->s()I

    move-result v9

    move-object/from16 v26, v8

    iget-object v8, v6, La0/h;->d:Lb0/l;

    iget-object v8, v8, Lb0/p;->h:Lb0/f;

    invoke-virtual {v8, v10}, Lb0/f;->d(I)V

    iget-object v8, v6, La0/h;->e:Lb0/n;

    iget-object v8, v8, Lb0/p;->h:Lb0/f;

    invoke-virtual {v8, v9}, Lb0/f;->d(I)V

    invoke-virtual {v15}, Lb0/e;->g()V

    move-object/from16 v8, v19

    if-eq v11, v8, :cond_2bd

    if-ne v2, v8, :cond_2b4

    goto :goto_2bd

    :cond_2b4
    move/from16 v19, v9

    move/from16 v27, v10

    move-object/from16 v9, v18

    :cond_2ba
    :goto_2ba
    const/16 v16, 0x0

    goto :goto_31a

    :cond_2bd
    :goto_2bd
    move/from16 v19, v9

    if-eqz v14, :cond_2da

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v9

    move/from16 v27, v10

    const/4 v10, 0x0

    :cond_2c8
    if-ge v10, v9, :cond_2dc

    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v28

    add-int/lit8 v10, v10, 0x1

    check-cast v28, Lb0/p;

    invoke-virtual/range {v28 .. v28}, Lb0/p;->k()Z

    move-result v28

    if-nez v28, :cond_2c8

    const/4 v14, 0x0

    goto :goto_2dc

    :cond_2da
    move/from16 v27, v10

    :cond_2dc
    :goto_2dc
    if-eqz v14, :cond_2fb

    if-ne v11, v8, :cond_2fb

    move-object/from16 v9, v18

    invoke-virtual {v6, v9}, La0/h;->M(La0/h$a;)V

    move/from16 v18, v14

    const/4 v10, 0x0

    invoke-virtual {v15, v6, v10}, Lb0/e;->d(La0/i;I)I

    move-result v14

    invoke-virtual {v6, v14}, La0/h;->O(I)V

    iget-object v10, v6, La0/h;->d:Lb0/l;

    iget-object v10, v10, Lb0/p;->e:Lb0/g;

    invoke-virtual {v6}, La0/h;->q()I

    move-result v14

    invoke-virtual {v10, v14}, Lb0/g;->d(I)V

    goto :goto_2ff

    :cond_2fb
    move-object/from16 v9, v18

    move/from16 v18, v14

    :goto_2ff
    if-eqz v18, :cond_2ba

    if-ne v2, v8, :cond_2ba

    invoke-virtual {v6, v9}, La0/h;->N(La0/h$a;)V

    const/4 v10, 0x1

    invoke-virtual {v15, v6, v10}, Lb0/e;->d(La0/i;I)I

    move-result v14

    invoke-virtual {v6, v14}, La0/h;->L(I)V

    iget-object v10, v6, La0/h;->e:Lb0/n;

    iget-object v10, v10, Lb0/p;->e:Lb0/g;

    invoke-virtual {v6}, La0/h;->k()I

    move-result v14

    invoke-virtual {v10, v14}, Lb0/g;->d(I)V

    goto :goto_2ba

    :goto_31a
    aget-object v10, v24, v16

    sget-object v14, La0/h$a;->d:La0/h$a;

    if-eq v10, v9, :cond_327

    if-ne v10, v14, :cond_323

    goto :goto_327

    :cond_323
    move-object/from16 v18, v8

    const/4 v8, 0x0

    goto :goto_364

    :cond_327
    :goto_327
    invoke-virtual {v6}, La0/h;->q()I

    move-result v10

    add-int v10, v10, v27

    move-object/from16 v18, v8

    iget-object v8, v6, La0/h;->d:Lb0/l;

    iget-object v8, v8, Lb0/p;->i:Lb0/f;

    invoke-virtual {v8, v10}, Lb0/f;->d(I)V

    iget-object v8, v6, La0/h;->d:Lb0/l;

    iget-object v8, v8, Lb0/p;->e:Lb0/g;

    sub-int v10, v10, v27

    invoke-virtual {v8, v10}, Lb0/g;->d(I)V

    invoke-virtual {v15}, Lb0/e;->g()V

    const/16 v21, 0x1

    aget-object v8, v24, v21

    if-eq v8, v9, :cond_34a

    if-ne v8, v14, :cond_360

    :cond_34a
    invoke-virtual {v6}, La0/h;->k()I

    move-result v8

    add-int v8, v8, v19

    iget-object v10, v6, La0/h;->e:Lb0/n;

    iget-object v10, v10, Lb0/p;->i:Lb0/f;

    invoke-virtual {v10, v8}, Lb0/f;->d(I)V

    iget-object v10, v6, La0/h;->e:Lb0/n;

    iget-object v10, v10, Lb0/p;->e:Lb0/g;

    sub-int v8, v8, v19

    invoke-virtual {v10, v8}, Lb0/g;->d(I)V

    :cond_360
    invoke-virtual {v15}, Lb0/e;->g()V

    const/4 v8, 0x1

    :goto_364
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v10

    const/4 v14, 0x0

    :goto_369
    if-ge v14, v10, :cond_384

    invoke-virtual {v4, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    add-int/lit8 v14, v14, 0x1

    check-cast v15, Lb0/p;

    move/from16 v19, v8

    iget-object v8, v15, Lb0/p;->b:La0/h;

    if-ne v8, v6, :cond_380

    iget-boolean v8, v15, Lb0/p;->g:Z

    if-nez v8, :cond_380

    :goto_37d
    move/from16 v8, v19

    goto :goto_369

    :cond_380
    invoke-virtual {v15}, Lb0/p;->e()V

    goto :goto_37d

    :cond_384
    move/from16 v19, v8

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v10, 0x0

    :cond_38b
    :goto_38b
    if-ge v10, v8, :cond_3be

    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    add-int/lit8 v10, v10, 0x1

    check-cast v14, Lb0/p;

    if-nez v19, :cond_39c

    iget-object v15, v14, Lb0/p;->b:La0/h;

    if-ne v15, v6, :cond_39c

    goto :goto_38b

    :cond_39c
    iget-object v15, v14, Lb0/p;->h:Lb0/f;

    iget-boolean v15, v15, Lb0/f;->j:Z

    if-nez v15, :cond_3a4

    :goto_3a2
    const/4 v4, 0x0

    goto :goto_3bf

    :cond_3a4
    iget-object v15, v14, Lb0/p;->i:Lb0/f;

    iget-boolean v15, v15, Lb0/f;->j:Z

    if-nez v15, :cond_3af

    instance-of v15, v14, Lb0/j;

    if-nez v15, :cond_3af

    goto :goto_3a2

    :cond_3af
    iget-object v15, v14, Lb0/p;->e:Lb0/g;

    iget-boolean v15, v15, Lb0/f;->j:Z

    if-nez v15, :cond_38b

    instance-of v15, v14, Lb0/c;

    if-nez v15, :cond_38b

    instance-of v14, v14, Lb0/j;

    if-nez v14, :cond_38b

    goto :goto_3a2

    :cond_3be
    const/4 v4, 0x1

    :goto_3bf
    invoke-virtual {v6, v11}, La0/h;->M(La0/h$a;)V

    invoke-virtual {v6, v2}, La0/h;->N(La0/h$a;)V

    const/4 v2, 0x2

    const/high16 v10, 0x40000000    # 2.0f

    goto/16 :goto_461

    :cond_3ca
    move/from16 v20, v2

    move-object/from16 v26, v8

    move-object/from16 v25, v9

    move-object/from16 v23, v10

    move-object/from16 v9, v18

    move-object/from16 v18, v19

    iget-object v2, v15, Lb0/e;->a:La0/i;

    iget-boolean v4, v15, Lb0/e;->b:Z

    if-eqz v4, :cond_432

    iget-object v4, v2, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v8, 0x0

    :goto_3e3
    if-ge v8, v6, :cond_412

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v8, v8, 0x1

    check-cast v10, La0/h;

    invoke-virtual {v10}, La0/h;->h()V

    const/4 v11, 0x0

    iput-boolean v11, v10, La0/h;->a:Z

    move-object/from16 v16, v4

    iget-object v4, v10, La0/h;->d:Lb0/l;

    move/from16 v19, v6

    iget-object v6, v4, Lb0/p;->e:Lb0/g;

    iput-boolean v11, v6, Lb0/f;->j:Z

    iput-boolean v11, v4, Lb0/p;->g:Z

    invoke-virtual {v4}, Lb0/l;->n()V

    iget-object v4, v10, La0/h;->e:Lb0/n;

    iget-object v6, v4, Lb0/p;->e:Lb0/g;

    iput-boolean v11, v6, Lb0/f;->j:Z

    iput-boolean v11, v4, Lb0/p;->g:Z

    invoke-virtual {v4}, Lb0/n;->m()V

    move-object/from16 v4, v16

    move/from16 v6, v19

    goto :goto_3e3

    :cond_412
    const/4 v11, 0x0

    invoke-virtual {v2}, La0/h;->h()V

    iput-boolean v11, v2, La0/h;->a:Z

    iget-object v4, v2, La0/h;->d:Lb0/l;

    iget-object v6, v4, Lb0/p;->e:Lb0/g;

    iput-boolean v11, v6, Lb0/f;->j:Z

    iput-boolean v11, v4, Lb0/p;->g:Z

    invoke-virtual {v4}, Lb0/l;->n()V

    iget-object v4, v2, La0/h;->e:Lb0/n;

    iget-object v6, v4, Lb0/p;->e:Lb0/g;

    iput-boolean v11, v6, Lb0/f;->j:Z

    iput-boolean v11, v4, Lb0/p;->g:Z

    invoke-virtual {v4}, Lb0/n;->m()V

    invoke-virtual {v15}, Lb0/e;->c()V

    goto :goto_433

    :cond_432
    const/4 v11, 0x0

    :goto_433
    iget-object v4, v15, Lb0/e;->d:La0/i;

    invoke-virtual {v15, v4}, Lb0/e;->b(La0/i;)V

    iput v11, v2, La0/h;->a0:I

    iput v11, v2, La0/h;->b0:I

    iget-object v4, v2, La0/h;->d:Lb0/l;

    iget-object v4, v4, Lb0/p;->h:Lb0/f;

    invoke-virtual {v4, v11}, Lb0/f;->d(I)V

    iget-object v2, v2, La0/h;->e:Lb0/n;

    iget-object v2, v2, Lb0/p;->h:Lb0/f;

    invoke-virtual {v2, v11}, Lb0/f;->d(I)V

    const/high16 v10, 0x40000000    # 2.0f

    if-ne v3, v10, :cond_455

    invoke-virtual {v1, v11, v14}, La0/i;->U(IZ)Z

    move-result v2

    move v4, v2

    const/4 v2, 0x1

    goto :goto_457

    :cond_455
    const/4 v2, 0x0

    const/4 v4, 0x1

    :goto_457
    if-ne v5, v10, :cond_461

    const/4 v6, 0x1

    invoke-virtual {v1, v6, v14}, La0/i;->U(IZ)Z

    move-result v8

    and-int/2addr v4, v8

    add-int/lit8 v2, v2, 0x1

    :cond_461
    :goto_461
    if-eqz v4, :cond_47f

    if-ne v3, v10, :cond_467

    const/4 v3, 0x1

    goto :goto_468

    :cond_467
    const/4 v3, 0x0

    :goto_468
    if-ne v5, v10, :cond_46c

    const/4 v5, 0x1

    goto :goto_46d

    :cond_46c
    const/4 v5, 0x0

    :goto_46d
    invoke-virtual {v1, v3, v5}, La0/i;->P(ZZ)V

    goto :goto_47f

    :cond_471
    move/from16 v20, v2

    move-object/from16 v26, v8

    move-object/from16 v25, v9

    move-object/from16 v23, v10

    move-object/from16 v9, v18

    move-object/from16 v18, v19

    const/4 v2, 0x0

    const/4 v4, 0x0

    :cond_47f
    :goto_47f
    if-eqz v4, :cond_486

    const/4 v3, 0x2

    if-eq v2, v3, :cond_485

    goto :goto_486

    :cond_485
    return-void

    :cond_486
    :goto_486
    iget v2, v1, La0/i;->E0:I

    if-lez v22, :cond_594

    iget-object v4, v1, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/16 v5, 0x40

    invoke-virtual {v1, v5}, La0/i;->W(I)Z

    move-result v5

    iget-object v6, v1, La0/i;->v0:Lb0/b$b;

    const/4 v8, 0x0

    :goto_499
    if-ge v8, v4, :cond_525

    iget-object v10, v1, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v10, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, La0/h;

    instance-of v11, v10, La0/k;

    if-eqz v11, :cond_4a9

    goto/16 :goto_521

    :cond_4a9
    instance-of v11, v10, La0/b;

    if-eqz v11, :cond_4af

    goto/16 :goto_521

    :cond_4af
    iget-boolean v11, v10, La0/h;->G:Z

    if-eqz v11, :cond_4b5

    goto/16 :goto_521

    :cond_4b5
    if-eqz v5, :cond_4cc

    iget-object v11, v10, La0/h;->d:Lb0/l;

    if-eqz v11, :cond_4cc

    iget-object v14, v10, La0/h;->e:Lb0/n;

    if-eqz v14, :cond_4cc

    iget-object v11, v11, Lb0/p;->e:Lb0/g;

    iget-boolean v11, v11, Lb0/f;->j:Z

    if-eqz v11, :cond_4cc

    iget-object v11, v14, Lb0/p;->e:Lb0/g;

    iget-boolean v11, v11, Lb0/f;->j:Z

    if-eqz v11, :cond_4cc

    goto :goto_521

    :cond_4cc
    const/4 v11, 0x0

    invoke-virtual {v10, v11}, La0/h;->j(I)La0/h$a;

    move-result-object v14

    const/4 v11, 0x1

    invoke-virtual {v10, v11}, La0/h;->j(I)La0/h$a;

    move-result-object v15

    if-ne v14, v0, :cond_4e4

    iget v3, v10, La0/h;->r:I

    if-eq v3, v11, :cond_4e4

    if-ne v15, v0, :cond_4e4

    iget v3, v10, La0/h;->s:I

    if-eq v3, v11, :cond_4e4

    const/4 v3, 0x1

    goto :goto_4e5

    :cond_4e4
    const/4 v3, 0x0

    :goto_4e5
    if-nez v3, :cond_51a

    invoke-virtual {v1, v11}, La0/i;->W(I)Z

    move-result v19

    if-eqz v19, :cond_51a

    instance-of v11, v10, La0/o;

    if-nez v11, :cond_51a

    if-ne v14, v0, :cond_500

    iget v11, v10, La0/h;->r:I

    if-nez v11, :cond_500

    if-eq v15, v0, :cond_500

    invoke-virtual {v10}, La0/h;->x()Z

    move-result v11

    if-nez v11, :cond_500

    const/4 v3, 0x1

    :cond_500
    if-ne v15, v0, :cond_50f

    iget v11, v10, La0/h;->s:I

    if-nez v11, :cond_50f

    if-eq v14, v0, :cond_50f

    invoke-virtual {v10}, La0/h;->x()Z

    move-result v11

    if-nez v11, :cond_50f

    const/4 v3, 0x1

    :cond_50f
    if-eq v14, v0, :cond_513

    if-ne v15, v0, :cond_51a

    :cond_513
    iget v11, v10, La0/h;->Y:F

    cmpl-float v11, v11, v17

    if-lez v11, :cond_51a

    const/4 v3, 0x1

    :cond_51a
    if-eqz v3, :cond_51d

    goto :goto_521

    :cond_51d
    const/4 v11, 0x0

    invoke-virtual {v7, v11, v10, v6}, Lb0/b;->a(ILa0/h;Lb0/b$b;)Z

    :goto_521
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_499

    :cond_525
    check-cast v6, Landroidx/constraintlayout/widget/ConstraintLayout$b;

    iget-object v0, v6, Landroidx/constraintlayout/widget/ConstraintLayout$b;->a:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    iget-object v4, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->b:Ljava/util/ArrayList;

    const/4 v8, 0x0

    :goto_530
    if-ge v8, v3, :cond_57f

    invoke-virtual {v0, v8}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    instance-of v6, v5, Landroidx/constraintlayout/widget/Placeholder;

    if-eqz v6, :cond_57c

    check-cast v5, Landroidx/constraintlayout/widget/Placeholder;

    iget-object v6, v5, Landroidx/constraintlayout/widget/Placeholder;->b:Landroid/view/View;

    if-nez v6, :cond_541

    goto :goto_57c

    :cond_541
    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    iget-object v5, v5, Landroidx/constraintlayout/widget/Placeholder;->b:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    iget-object v10, v5, Landroidx/constraintlayout/widget/ConstraintLayout$a;->q0:La0/h;

    const/4 v11, 0x0

    iput v11, v10, La0/h;->i0:I

    iget-object v14, v6, Landroidx/constraintlayout/widget/ConstraintLayout$a;->q0:La0/h;

    iget-object v15, v14, La0/h;->U:[La0/h$a;

    aget-object v15, v15, v11

    if-eq v15, v9, :cond_563

    invoke-virtual {v10}, La0/h;->q()I

    move-result v10

    invoke-virtual {v14, v10}, La0/h;->O(I)V

    :cond_563
    iget-object v6, v6, Landroidx/constraintlayout/widget/ConstraintLayout$a;->q0:La0/h;

    iget-object v10, v6, La0/h;->U:[La0/h$a;

    const/16 v21, 0x1

    aget-object v10, v10, v21

    if-eq v10, v9, :cond_576

    iget-object v10, v5, Landroidx/constraintlayout/widget/ConstraintLayout$a;->q0:La0/h;

    invoke-virtual {v10}, La0/h;->k()I

    move-result v10

    invoke-virtual {v6, v10}, La0/h;->L(I)V

    :cond_576
    iget-object v5, v5, Landroidx/constraintlayout/widget/ConstraintLayout$a;->q0:La0/h;

    const/16 v6, 0x8

    iput v6, v5, La0/h;->i0:I

    :cond_57c
    :goto_57c
    add-int/lit8 v8, v8, 0x1

    goto :goto_530

    :cond_57f
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_594

    const/4 v8, 0x0

    :goto_586
    if-ge v8, v0, :cond_594

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/constraintlayout/widget/ConstraintHelper;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v8, v8, 0x1

    goto :goto_586

    :cond_594
    invoke-virtual {v7, v1}, Lb0/b;->c(La0/i;)V

    invoke-virtual/range {v25 .. v25}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v11, 0x0

    if-lez v22, :cond_5a1

    invoke-virtual {v7, v1, v11, v12, v13}, Lb0/b;->b(La0/i;III)V

    :cond_5a1
    if-lez v0, :cond_761

    iget-object v3, v1, La0/h;->U:[La0/h$a;

    aget-object v4, v3, v11

    move-object/from16 v8, v18

    if-ne v4, v8, :cond_5af

    const/4 v4, 0x1

    :goto_5ac
    const/16 v21, 0x1

    goto :goto_5b1

    :cond_5af
    const/4 v4, 0x0

    goto :goto_5ac

    :goto_5b1
    aget-object v3, v3, v21

    if-ne v3, v8, :cond_5b7

    const/4 v8, 0x1

    goto :goto_5b8

    :cond_5b7
    const/4 v8, 0x0

    :goto_5b8
    invoke-virtual {v1}, La0/h;->q()I

    move-result v3

    move-object/from16 v5, v26

    iget v6, v5, La0/h;->d0:I

    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {v1}, La0/h;->k()I

    move-result v6

    iget v5, v5, La0/h;->e0:I

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    const/4 v6, 0x0

    const/4 v9, 0x0

    :goto_5d0
    sget-object v10, La0/e$a;->d:La0/e$a;

    sget-object v14, La0/e$a;->c:La0/e$a;

    if-ge v6, v0, :cond_675

    move-object/from16 v15, v25

    invoke-virtual {v15, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v11, v16

    check-cast v11, La0/h;

    move/from16 p4, v4

    instance-of v4, v11, La0/o;

    if-nez v4, :cond_5f0

    move/from16 v22, v2

    move/from16 v16, v6

    move/from16 v18, v8

    move-object/from16 v8, v23

    goto/16 :goto_666

    :cond_5f0
    invoke-virtual {v11}, La0/h;->q()I

    move-result v4

    move/from16 v16, v6

    invoke-virtual {v11}, La0/h;->k()I

    move-result v6

    move/from16 v18, v8

    move/from16 v19, v9

    move-object/from16 v8, v23

    const/4 v9, 0x1

    invoke-virtual {v7, v9, v11, v8}, Lb0/b;->a(ILa0/h;Lb0/b$b;)Z

    move-result v22

    or-int v9, v19, v22

    move/from16 v19, v9

    invoke-virtual {v11}, La0/h;->q()I

    move-result v9

    move/from16 v22, v2

    invoke-virtual {v11}, La0/h;->k()I

    move-result v2

    if-eq v9, v4, :cond_639

    invoke-virtual {v11, v9}, La0/h;->O(I)V

    if-eqz p4, :cond_637

    invoke-virtual {v11}, La0/h;->r()I

    move-result v4

    iget v9, v11, La0/h;->W:I

    add-int/2addr v4, v9

    if-le v4, v3, :cond_637

    invoke-virtual {v11}, La0/h;->r()I

    move-result v4

    iget v9, v11, La0/h;->W:I

    add-int/2addr v4, v9

    invoke-virtual {v11, v14}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v9

    invoke-virtual {v9}, La0/e;->e()I

    move-result v9

    add-int/2addr v9, v4

    invoke-static {v3, v9}, Ljava/lang/Math;->max(II)I

    move-result v3

    :cond_637
    const/4 v4, 0x1

    goto :goto_63b

    :cond_639
    move/from16 v4, v19

    :goto_63b
    if-eq v2, v6, :cond_660

    invoke-virtual {v11, v2}, La0/h;->L(I)V

    if-eqz v18, :cond_65f

    invoke-virtual {v11}, La0/h;->s()I

    move-result v2

    iget v4, v11, La0/h;->X:I

    add-int/2addr v2, v4

    if-le v2, v5, :cond_65f

    invoke-virtual {v11}, La0/h;->s()I

    move-result v2

    iget v4, v11, La0/h;->X:I

    add-int/2addr v2, v4

    invoke-virtual {v11, v10}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v4

    invoke-virtual {v4}, La0/e;->e()I

    move-result v4

    add-int/2addr v4, v2

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v5

    :cond_65f
    const/4 v4, 0x1

    :cond_660
    check-cast v11, La0/o;

    iget-boolean v2, v11, La0/o;->z0:Z

    or-int/2addr v2, v4

    move v9, v2

    :goto_666
    add-int/lit8 v6, v16, 0x1

    move/from16 v4, p4

    move-object/from16 v23, v8

    move-object/from16 v25, v15

    move/from16 v8, v18

    move/from16 v2, v22

    const/4 v11, 0x0

    goto/16 :goto_5d0

    :cond_675
    move/from16 v22, v2

    move/from16 p4, v4

    move/from16 v18, v8

    move/from16 v19, v9

    move-object/from16 v8, v23

    move-object/from16 v15, v25

    const/4 v2, 0x0

    :goto_682
    const/4 v4, 0x2

    if-ge v2, v4, :cond_75e

    const/4 v6, 0x0

    :goto_686
    if-ge v6, v0, :cond_74d

    invoke-virtual {v15, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, La0/h;

    instance-of v11, v9, La0/l;

    if-eqz v11, :cond_69a

    instance-of v11, v9, La0/o;

    if-eqz v11, :cond_697

    goto :goto_69a

    :cond_697
    :goto_697
    const/16 v4, 0x8

    goto :goto_6bd

    :cond_69a
    :goto_69a
    instance-of v11, v9, La0/k;

    if-eqz v11, :cond_69f

    goto :goto_697

    :cond_69f
    iget v11, v9, La0/h;->i0:I

    const/16 v4, 0x8

    if-ne v11, v4, :cond_6a6

    goto :goto_6bd

    :cond_6a6
    if-eqz v20, :cond_6b9

    iget-object v11, v9, La0/h;->d:Lb0/l;

    iget-object v11, v11, Lb0/p;->e:Lb0/g;

    iget-boolean v11, v11, Lb0/f;->j:Z

    if-eqz v11, :cond_6b9

    iget-object v11, v9, La0/h;->e:Lb0/n;

    iget-object v11, v11, Lb0/p;->e:Lb0/g;

    iget-boolean v11, v11, Lb0/f;->j:Z

    if-eqz v11, :cond_6b9

    goto :goto_6bd

    :cond_6b9
    instance-of v11, v9, La0/o;

    if-eqz v11, :cond_6c5

    :goto_6bd
    move/from16 v16, v0

    move/from16 v24, v2

    move/from16 v23, v6

    goto/16 :goto_744

    :cond_6c5
    invoke-virtual {v9}, La0/h;->q()I

    move-result v11

    invoke-virtual {v9}, La0/h;->k()I

    move-result v4

    move/from16 v16, v0

    iget v0, v9, La0/h;->c0:I

    move/from16 v23, v6

    const/4 v6, 0x1

    if-ne v2, v6, :cond_6d7

    const/4 v6, 0x2

    :cond_6d7
    invoke-virtual {v7, v6, v9, v8}, Lb0/b;->a(ILa0/h;Lb0/b$b;)Z

    move-result v6

    or-int v6, v19, v6

    move/from16 v24, v2

    invoke-virtual {v9}, La0/h;->q()I

    move-result v2

    move/from16 v19, v6

    invoke-virtual {v9}, La0/h;->k()I

    move-result v6

    if-eq v2, v11, :cond_70f

    invoke-virtual {v9, v2}, La0/h;->O(I)V

    if-eqz p4, :cond_70d

    invoke-virtual {v9}, La0/h;->r()I

    move-result v2

    iget v11, v9, La0/h;->W:I

    add-int/2addr v2, v11

    if-le v2, v3, :cond_70d

    invoke-virtual {v9}, La0/h;->r()I

    move-result v2

    iget v11, v9, La0/h;->W:I

    add-int/2addr v2, v11

    invoke-virtual {v9, v14}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v11

    invoke-virtual {v11}, La0/e;->e()I

    move-result v11

    add-int/2addr v11, v2

    invoke-static {v3, v11}, Ljava/lang/Math;->max(II)I

    move-result v3

    :cond_70d
    const/16 v19, 0x1

    :cond_70f
    if-eq v6, v4, :cond_735

    invoke-virtual {v9, v6}, La0/h;->L(I)V

    if-eqz v18, :cond_733

    invoke-virtual {v9}, La0/h;->s()I

    move-result v2

    iget v4, v9, La0/h;->X:I

    add-int/2addr v2, v4

    if-le v2, v5, :cond_733

    invoke-virtual {v9}, La0/h;->s()I

    move-result v2

    iget v4, v9, La0/h;->X:I

    add-int/2addr v2, v4

    invoke-virtual {v9, v10}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v4

    invoke-virtual {v4}, La0/e;->e()I

    move-result v4

    add-int/2addr v4, v2

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v5

    :cond_733
    const/4 v4, 0x1

    goto :goto_737

    :cond_735
    move/from16 v4, v19

    :goto_737
    iget-boolean v2, v9, La0/h;->E:Z

    if-eqz v2, :cond_742

    iget v2, v9, La0/h;->c0:I

    if-eq v0, v2, :cond_742

    const/16 v19, 0x1

    goto :goto_744

    :cond_742
    move/from16 v19, v4

    :goto_744
    add-int/lit8 v6, v23, 0x1

    move/from16 v0, v16

    move/from16 v2, v24

    const/4 v4, 0x2

    goto/16 :goto_686

    :cond_74d
    move/from16 v16, v0

    move/from16 v24, v2

    if-eqz v19, :cond_75e

    add-int/lit8 v2, v24, 0x1

    invoke-virtual {v7, v1, v2, v12, v13}, Lb0/b;->b(La0/i;III)V

    move/from16 v0, v16

    const/16 v19, 0x0

    goto/16 :goto_682

    :cond_75e
    move/from16 v0, v22

    goto :goto_762

    :cond_761
    move v0, v2

    :goto_762
    iput v0, v1, La0/i;->E0:I

    const/16 v0, 0x200

    invoke-virtual {v1, v0}, La0/i;->W(I)Z

    move-result v0

    sput-boolean v0, Ly/d;->q:Z

    return-void
.end method

.method public final generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .registers 3

    new-instance v0, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroidx/constraintlayout/widget/ConstraintLayout$a;-><init>(II)V

    return-object v0
.end method

.method public final generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 4

    new-instance v0, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Landroidx/constraintlayout/widget/ConstraintLayout$a;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-object v0
.end method

.method public final generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .registers 3

    new-instance v0, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    invoke-direct {v0, p1}, Landroidx/constraintlayout/widget/ConstraintLayout$a;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public getMaxHeight()I
    .registers 2

    iget v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->g:I

    return v0
.end method

.method public getMaxWidth()I
    .registers 2

    iget v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->f:I

    return v0
.end method

.method public getMinHeight()I
    .registers 2

    iget v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->e:I

    return v0
.end method

.method public getMinWidth()I
    .registers 2

    iget v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->d:I

    return v0
.end method

.method public getOptimizationLevel()I
    .registers 2

    iget-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->c:La0/i;

    iget v0, v0, La0/i;->E0:I

    return v0
.end method

.method public getSceneString()Ljava/lang/String;
    .registers 12

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->c:La0/i;

    iget-object v2, v1, La0/h;->j:Ljava/lang/String;

    const/4 v3, -0x1

    if-nez v2, :cond_25

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v2

    if-eq v2, v3, :cond_21

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, La0/h;->j:Ljava/lang/String;

    goto :goto_25

    :cond_21
    const-string v2, "parent"

    iput-object v2, v1, La0/h;->j:Ljava/lang/String;

    :cond_25
    :goto_25
    iget-object v2, v1, La0/h;->j0:Ljava/lang/String;

    const-string v4, " setDebugName "

    const-string v5, "ConstraintLayout"

    if-nez v2, :cond_42

    iget-object v2, v1, La0/h;->j:Ljava/lang/String;

    iput-object v2, v1, La0/h;->j0:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v1, La0/h;->j0:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_42
    iget-object v2, v1, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v7, 0x0

    :cond_49
    :goto_49
    if-ge v7, v6, :cond_89

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    check-cast v8, La0/h;

    iget-object v9, v8, La0/h;->h0:Landroid/view/View;

    if-eqz v9, :cond_49

    iget-object v10, v8, La0/h;->j:Ljava/lang/String;

    if-nez v10, :cond_6f

    invoke-virtual {v9}, Landroid/view/View;->getId()I

    move-result v9

    if-eq v9, v3, :cond_6f

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    invoke-virtual {v10, v9}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v8, La0/h;->j:Ljava/lang/String;

    :cond_6f
    iget-object v9, v8, La0/h;->j0:Ljava/lang/String;

    if-nez v9, :cond_49

    iget-object v9, v8, La0/h;->j:Ljava/lang/String;

    iput-object v9, v8, La0/h;->j0:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v8, v8, La0/h;->j0:Ljava/lang/String;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_49

    :cond_89
    invoke-virtual {v1, v0}, La0/i;->n(Ljava/lang/StringBuilder;)V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final h(La0/h;Landroidx/constraintlayout/widget/ConstraintLayout$a;Landroid/util/SparseArray;ILa0/e$a;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "La0/h;",
            "Landroidx/constraintlayout/widget/ConstraintLayout$a;",
            "Landroid/util/SparseArray<",
            "La0/h;",
            ">;I",
            "La0/e$a;",
            ")V"
        }
    .end annotation

    iget-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->a:Landroid/util/SparseArray;

    invoke-virtual {v0, p4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {p3, p4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, La0/h;

    if-eqz p3, :cond_50

    if-eqz v0, :cond_50

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p4

    instance-of p4, p4, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    if-eqz p4, :cond_50

    const/4 p4, 0x1

    iput-boolean p4, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->c0:Z

    sget-object v1, La0/e$a;->e:La0/e$a;

    if-ne p5, v1, :cond_2d

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    iput-boolean p4, v0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->c0:Z

    iget-object v0, v0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->q0:La0/h;

    iput-boolean p4, v0, La0/h;->E:Z

    :cond_2d
    invoke-virtual {p1, v1}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v0

    invoke-virtual {p3, p5}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p3

    iget p5, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->D:I

    iget p2, p2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->C:I

    invoke-virtual {v0, p3, p5, p2, p4}, La0/e;->b(La0/e;IIZ)Z

    iput-boolean p4, p1, La0/h;->E:Z

    sget-object p2, La0/e$a;->b:La0/e$a;

    invoke-virtual {p1, p2}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p2

    invoke-virtual {p2}, La0/e;->j()V

    sget-object p2, La0/e$a;->d:La0/e$a;

    invoke-virtual {p1, p2}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object p1

    invoke-virtual {p1}, La0/e;->j()V

    :cond_50
    return-void
.end method

.method public onLayout(ZIIII)V
    .registers 11

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->isInEditMode()Z

    move-result p2

    const/4 p3, 0x0

    const/4 p4, 0x0

    :goto_a
    if-ge p4, p1, :cond_5a

    invoke-virtual {p0, p4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p5

    invoke-virtual {p5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    iget-object v1, v0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->q0:La0/h;

    invoke-virtual {p5}, Landroid/view/View;->getVisibility()I

    move-result v2

    const/16 v3, 0x8

    if-ne v2, v3, :cond_2b

    iget-boolean v2, v0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->d0:Z

    if-nez v2, :cond_2b

    iget-boolean v2, v0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->e0:Z

    if-nez v2, :cond_2b

    if-nez p2, :cond_2b

    goto :goto_57

    :cond_2b
    iget-boolean v0, v0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->f0:Z

    if-eqz v0, :cond_30

    goto :goto_57

    :cond_30
    invoke-virtual {v1}, La0/h;->r()I

    move-result v0

    invoke-virtual {v1}, La0/h;->s()I

    move-result v2

    invoke-virtual {v1}, La0/h;->q()I

    move-result v3

    add-int/2addr v3, v0

    invoke-virtual {v1}, La0/h;->k()I

    move-result v1

    add-int/2addr v1, v2

    invoke-virtual {p5, v0, v2, v3, v1}, Landroid/view/View;->layout(IIII)V

    instance-of v4, p5, Landroidx/constraintlayout/widget/Placeholder;

    if-eqz v4, :cond_57

    check-cast p5, Landroidx/constraintlayout/widget/Placeholder;

    invoke-virtual {p5}, Landroidx/constraintlayout/widget/Placeholder;->getContent()Landroid/view/View;

    move-result-object p5

    if-eqz p5, :cond_57

    invoke-virtual {p5, p3}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p5, v0, v2, v3, v1}, Landroid/view/View;->layout(IIII)V

    :cond_57
    :goto_57
    add-int/lit8 p4, p4, 0x1

    goto :goto_a

    :cond_5a
    iget-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->b:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_70

    :goto_62
    if-ge p3, p2, :cond_70

    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroidx/constraintlayout/widget/ConstraintHelper;

    invoke-virtual {p4}, Landroidx/constraintlayout/widget/ConstraintHelper;->k()V

    add-int/lit8 p3, p3, 0x1

    goto :goto_62

    :cond_70
    return-void
.end method

.method public onMeasure(II)V
    .registers 37

    move-object/from16 v0, p0

    move/from16 v6, p1

    move/from16 v7, p2

    iget-boolean v1, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->h:Z

    iput-boolean v1, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->h:Z

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-nez v1, :cond_25

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_13
    if-ge v2, v1, :cond_25

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->isLayoutRequested()Z

    move-result v3

    if-eqz v3, :cond_22

    iput-boolean v8, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->h:Z

    goto :goto_25

    :cond_22
    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    :cond_25
    :goto_25
    invoke-virtual {v0}, Landroidx/constraintlayout/widget/ConstraintLayout;->e()Z

    move-result v1

    iget-object v10, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->c:La0/i;

    iput-boolean v1, v10, La0/i;->w0:Z

    iget-boolean v1, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->h:Z

    if-eqz v1, :cond_617

    iput-boolean v9, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->h:Z

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_38
    if-ge v2, v1, :cond_49

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->isLayoutRequested()Z

    move-result v3

    if-eqz v3, :cond_46

    const/4 v11, 0x1

    goto :goto_4a

    :cond_46
    add-int/lit8 v2, v2, 0x1

    goto :goto_38

    :cond_49
    const/4 v11, 0x0

    :goto_4a
    if-eqz v11, :cond_60e

    invoke-virtual {v0}, Landroid/view/View;->isInEditMode()Z

    move-result v12

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v13

    const/4 v1, 0x0

    :goto_55
    if-ge v1, v13, :cond_68

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroidx/constraintlayout/widget/ConstraintLayout;->c(Landroid/view/View;)La0/h;

    move-result-object v2

    if-nez v2, :cond_62

    goto :goto_65

    :cond_62
    invoke-virtual {v2}, La0/h;->C()V

    :goto_65
    add-int/lit8 v1, v1, 0x1

    goto :goto_55

    :cond_68
    const/4 v1, 0x0

    const/4 v14, -0x1

    if-eqz v12, :cond_fe

    const/4 v2, 0x0

    :goto_6d
    if-ge v2, v13, :cond_fe

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    :try_start_73
    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    if-eqz v4, :cond_8b

    const/4 v15, 0x1

    goto :goto_8c

    :cond_8b
    const/4 v15, 0x0

    :goto_8c
    if-eqz v15, :cond_b5

    iget-object v15, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->m:Ljava/util/HashMap;

    if-nez v15, :cond_99

    new-instance v15, Ljava/util/HashMap;

    invoke-direct {v15}, Ljava/util/HashMap;-><init>()V

    iput-object v15, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->m:Ljava/util/HashMap;

    :cond_99
    const-string v15, "/"

    invoke-virtual {v4, v15}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v15

    if-eq v15, v14, :cond_ad

    add-int/lit8 v15, v15, 0x1

    invoke-virtual {v4, v15}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v15
    :try_end_a7
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_73 .. :try_end_a7} :catch_aa

    :goto_a7
    const/16 v16, 0x1

    goto :goto_af

    :catch_aa
    const/16 v16, 0x1

    goto :goto_f9

    :cond_ad
    move-object v15, v4

    goto :goto_a7

    :goto_af
    :try_start_af
    iget-object v8, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->m:Ljava/util/HashMap;

    invoke-virtual {v8, v15, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_b7

    :cond_b5
    const/16 v16, 0x1

    :goto_b7
    const/16 v5, 0x2f

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-eq v5, v14, :cond_c5

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    :cond_c5
    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v3

    if-nez v3, :cond_cd

    :goto_cb
    move-object v3, v10

    goto :goto_f7

    :cond_cd
    iget-object v5, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->a:Landroid/util/SparseArray;

    invoke-virtual {v5, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    if-nez v5, :cond_e8

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_e8

    if-eq v5, v0, :cond_e8

    invoke-virtual {v5}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    if-ne v3, v0, :cond_e8

    invoke-virtual {v0, v5}, Landroidx/constraintlayout/widget/ConstraintLayout;->onViewAdded(Landroid/view/View;)V

    :cond_e8
    if-ne v5, v0, :cond_eb

    goto :goto_cb

    :cond_eb
    if-nez v5, :cond_ef

    move-object v3, v1

    goto :goto_f7

    :cond_ef
    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    iget-object v3, v3, Landroidx/constraintlayout/widget/ConstraintLayout$a;->q0:La0/h;

    :goto_f7
    iput-object v4, v3, La0/h;->j0:Ljava/lang/String;
    :try_end_f9
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_af .. :try_end_f9} :catch_f9

    :catch_f9
    :goto_f9
    add-int/lit8 v2, v2, 0x1

    const/4 v8, 0x1

    goto/16 :goto_6d

    :cond_fe
    const/16 v16, 0x1

    iget v2, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->l:I

    if-eq v2, v14, :cond_122

    const/4 v2, 0x0

    :goto_105
    if-ge v2, v13, :cond_122

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v4

    iget v5, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->l:I

    if-ne v4, v5, :cond_11f

    instance-of v4, v3, Landroidx/constraintlayout/widget/Constraints;

    if-eqz v4, :cond_11f

    check-cast v3, Landroidx/constraintlayout/widget/Constraints;

    invoke-virtual {v3}, Landroidx/constraintlayout/widget/Constraints;->getConstraintSet()Landroidx/constraintlayout/widget/b;

    move-result-object v3

    iput-object v3, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->j:Landroidx/constraintlayout/widget/b;

    :cond_11f
    add-int/lit8 v2, v2, 0x1

    goto :goto_105

    :cond_122
    iget-object v2, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->j:Landroidx/constraintlayout/widget/b;

    if-eqz v2, :cond_129

    invoke-virtual {v2, v0}, Landroidx/constraintlayout/widget/b;->a(Landroidx/constraintlayout/widget/ConstraintLayout;)V

    :cond_129
    iget-object v2, v10, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    iget-object v2, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lez v3, :cond_1dc

    const/4 v4, 0x0

    :goto_137
    if-ge v4, v3, :cond_1dc

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/constraintlayout/widget/ConstraintHelper;

    iget-object v15, v5, Landroidx/constraintlayout/widget/ConstraintHelper;->i:Ljava/util/HashMap;

    invoke-virtual {v5}, Landroid/view/View;->isInEditMode()Z

    move-result v17

    if-eqz v17, :cond_14f

    const/16 v17, 0x2

    iget-object v8, v5, Landroidx/constraintlayout/widget/ConstraintHelper;->f:Ljava/lang/String;

    invoke-virtual {v5, v8}, Landroidx/constraintlayout/widget/ConstraintHelper;->setIds(Ljava/lang/String;)V

    goto :goto_151

    :cond_14f
    const/16 v17, 0x2

    :goto_151
    iget-object v8, v5, Landroidx/constraintlayout/widget/ConstraintHelper;->d:La0/l;

    if-nez v8, :cond_159

    move-object/from16 v21, v2

    goto/16 :goto_1d3

    :cond_159
    iput v9, v8, La0/l;->s0:I

    iget-object v8, v8, La0/l;->r0:[La0/h;

    invoke-static {v8, v1}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v8, 0x0

    :goto_161
    iget v1, v5, Landroidx/constraintlayout/widget/ConstraintHelper;->b:I

    if-ge v8, v1, :cond_1cc

    iget-object v1, v5, Landroidx/constraintlayout/widget/ConstraintHelper;->a:[I

    aget v1, v1, v8

    invoke-virtual {v0, v1}, Landroidx/constraintlayout/widget/ConstraintLayout;->b(I)Landroid/view/View;

    move-result-object v19

    if-nez v19, :cond_18e

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v15, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v5, v0, v1}, Landroidx/constraintlayout/widget/ConstraintHelper;->g(Landroidx/constraintlayout/widget/ConstraintLayout;Ljava/lang/String;)I

    move-result v9

    if-eqz v9, :cond_18e

    iget-object v14, v5, Landroidx/constraintlayout/widget/ConstraintHelper;->a:[I

    aput v9, v14, v8

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v15, v14, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0, v9}, Landroidx/constraintlayout/widget/ConstraintLayout;->b(I)Landroid/view/View;

    move-result-object v19

    :cond_18e
    move-object/from16 v1, v19

    if-eqz v1, :cond_1c3

    iget-object v9, v5, Landroidx/constraintlayout/widget/ConstraintHelper;->d:La0/l;

    invoke-virtual {v0, v1}, Landroidx/constraintlayout/widget/ConstraintLayout;->c(Landroid/view/View;)La0/h;

    move-result-object v1

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eq v1, v9, :cond_1c3

    if-nez v1, :cond_1a0

    goto :goto_1c3

    :cond_1a0
    iget v14, v9, La0/l;->s0:I

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v19, v1

    iget-object v1, v9, La0/l;->r0:[La0/h;

    move-object/from16 v21, v2

    array-length v2, v1

    if-le v14, v2, :cond_1b8

    array-length v2, v1

    mul-int/lit8 v2, v2, 0x2

    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [La0/h;

    iput-object v1, v9, La0/l;->r0:[La0/h;

    :cond_1b8
    iget-object v1, v9, La0/l;->r0:[La0/h;

    iget v2, v9, La0/l;->s0:I

    aput-object v19, v1, v2

    add-int/lit8 v2, v2, 0x1

    iput v2, v9, La0/l;->s0:I

    goto :goto_1c5

    :cond_1c3
    :goto_1c3
    move-object/from16 v21, v2

    :goto_1c5
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v2, v21

    const/4 v9, 0x0

    const/4 v14, -0x1

    goto :goto_161

    :cond_1cc
    move-object/from16 v21, v2

    iget-object v1, v5, Landroidx/constraintlayout/widget/ConstraintHelper;->d:La0/l;

    invoke-virtual {v1}, La0/l;->S()V

    :goto_1d3
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v2, v21

    const/4 v1, 0x0

    const/4 v9, 0x0

    const/4 v14, -0x1

    goto/16 :goto_137

    :cond_1dc
    const/16 v17, 0x2

    const/4 v1, 0x0

    :goto_1df
    if-ge v1, v13, :cond_21e

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    instance-of v3, v2, Landroidx/constraintlayout/widget/Placeholder;

    if-eqz v3, :cond_218

    check-cast v2, Landroidx/constraintlayout/widget/Placeholder;

    iget v3, v2, Landroidx/constraintlayout/widget/Placeholder;->a:I

    const/4 v4, -0x1

    if-ne v3, v4, :cond_1fb

    invoke-virtual {v2}, Landroid/view/View;->isInEditMode()Z

    move-result v3

    if-nez v3, :cond_1fb

    iget v3, v2, Landroidx/constraintlayout/widget/Placeholder;->c:I

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_1fb
    iget v3, v2, Landroidx/constraintlayout/widget/Placeholder;->a:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iput-object v3, v2, Landroidx/constraintlayout/widget/Placeholder;->b:Landroid/view/View;

    if-eqz v3, :cond_218

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    const/4 v4, 0x1

    iput-boolean v4, v3, Landroidx/constraintlayout/widget/ConstraintLayout$a;->f0:Z

    iget-object v3, v2, Landroidx/constraintlayout/widget/Placeholder;->b:Landroid/view/View;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_219

    :cond_218
    const/4 v4, 0x0

    :goto_219
    add-int/lit8 v1, v1, 0x1

    const/16 v16, 0x1

    goto :goto_1df

    :cond_21e
    const/4 v4, 0x0

    iget-object v3, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->n:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->clear()V

    invoke-virtual {v3, v4, v10}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v1

    invoke-virtual {v3, v1, v10}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v1, 0x0

    :goto_22f
    if-ge v1, v13, :cond_243

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroidx/constraintlayout/widget/ConstraintLayout;->c(Landroid/view/View;)La0/h;

    move-result-object v4

    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v2

    invoke-virtual {v3, v2, v4}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_22f

    :cond_243
    const/4 v8, 0x0

    :goto_244
    if-ge v8, v13, :cond_60e

    invoke-virtual {v0, v8}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/constraintlayout/widget/ConstraintLayout;->c(Landroid/view/View;)La0/h;

    move-result-object v2

    if-nez v2, :cond_260

    :cond_250
    :goto_250
    move-object/from16 v21, v3

    move/from16 v18, v8

    move/from16 v29, v11

    move/from16 v22, v12

    move/from16 v23, v13

    const/4 v3, 0x2

    const/4 v13, -0x1

    const/16 v16, 0x1

    goto/16 :goto_600

    :cond_260
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    iget-object v5, v10, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v5, v2, La0/h;->V:La0/h;

    if-eqz v5, :cond_279

    check-cast v5, La0/p;

    iget-object v5, v5, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v2}, La0/h;->C()V

    :cond_279
    iput-object v10, v2, La0/h;->V:La0/h;

    invoke-virtual {v4}, Landroidx/constraintlayout/widget/ConstraintLayout$a;->a()V

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v5

    iput v5, v2, La0/h;->i0:I

    iget-boolean v5, v4, Landroidx/constraintlayout/widget/ConstraintLayout$a;->f0:Z

    if-eqz v5, :cond_28f

    const/4 v5, 0x1

    iput-boolean v5, v2, La0/h;->F:Z

    const/16 v5, 0x8

    iput v5, v2, La0/h;->i0:I

    :cond_28f
    iput-object v1, v2, La0/h;->h0:Landroid/view/View;

    instance-of v5, v1, Landroidx/constraintlayout/widget/ConstraintHelper;

    if-eqz v5, :cond_29c

    check-cast v1, Landroidx/constraintlayout/widget/ConstraintHelper;

    iget-boolean v5, v10, La0/i;->w0:Z

    invoke-virtual {v1, v2, v5}, Landroidx/constraintlayout/widget/ConstraintHelper;->j(La0/h;Z)V

    :cond_29c
    iget-boolean v1, v4, Landroidx/constraintlayout/widget/ConstraintLayout$a;->d0:Z

    if-eqz v1, :cond_2cf

    check-cast v2, La0/k;

    iget v1, v4, Landroidx/constraintlayout/widget/ConstraintLayout$a;->n0:I

    iget v5, v4, Landroidx/constraintlayout/widget/ConstraintLayout$a;->o0:I

    iget v4, v4, Landroidx/constraintlayout/widget/ConstraintLayout$a;->p0:F

    const/high16 v9, -0x40800000    # -1.0f

    cmpl-float v14, v4, v9

    if-eqz v14, :cond_2b8

    if-lez v14, :cond_250

    iput v4, v2, La0/k;->r0:F

    const/4 v4, -0x1

    iput v4, v2, La0/k;->s0:I

    iput v4, v2, La0/k;->t0:I

    goto :goto_250

    :cond_2b8
    const/4 v4, -0x1

    if-eq v1, v4, :cond_2c4

    if-le v1, v4, :cond_250

    iput v9, v2, La0/k;->r0:F

    iput v1, v2, La0/k;->s0:I

    iput v4, v2, La0/k;->t0:I

    goto :goto_250

    :cond_2c4
    if-eq v5, v4, :cond_250

    if-le v5, v4, :cond_250

    iput v9, v2, La0/k;->r0:F

    iput v4, v2, La0/k;->s0:I

    iput v5, v2, La0/k;->t0:I

    goto :goto_250

    :cond_2cf
    iget v1, v4, Landroidx/constraintlayout/widget/ConstraintLayout$a;->g0:I

    iget v5, v4, Landroidx/constraintlayout/widget/ConstraintLayout$a;->h0:I

    iget v9, v4, Landroidx/constraintlayout/widget/ConstraintLayout$a;->i0:I

    iget v14, v4, Landroidx/constraintlayout/widget/ConstraintLayout$a;->j0:I

    iget v15, v4, Landroidx/constraintlayout/widget/ConstraintLayout$a;->k0:I

    iget v0, v4, Landroidx/constraintlayout/widget/ConstraintLayout$a;->l0:I

    move/from16 v18, v8

    iget v8, v4, Landroidx/constraintlayout/widget/ConstraintLayout$a;->m0:F

    move/from16 v19, v0

    iget v0, v4, Landroidx/constraintlayout/widget/ConstraintLayout$a;->p:I

    sget-object v27, La0/e$a;->c:La0/e$a;

    sget-object v28, La0/e$a;->a:La0/e$a;

    move/from16 v29, v11

    sget-object v30, La0/e$a;->d:La0/e$a;

    sget-object v31, La0/e$a;->b:La0/e$a;

    const/4 v11, -0x1

    const/16 v32, 0x0

    if-eq v0, v11, :cond_31d

    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v23, v0

    check-cast v23, La0/h;

    if-eqz v23, :cond_30f

    iget v0, v4, Landroidx/constraintlayout/widget/ConstraintLayout$a;->r:F

    iget v1, v4, Landroidx/constraintlayout/widget/ConstraintLayout$a;->q:I

    sget-object v22, La0/e$a;->f:La0/e$a;

    const/16 v26, 0x0

    move-object/from16 v24, v22

    move/from16 v25, v1

    move-object/from16 v21, v2

    invoke-virtual/range {v21 .. v26}, La0/h;->v(La0/e$a;La0/h;La0/e$a;II)V

    iput v0, v2, La0/h;->D:F

    :cond_30f
    move-object/from16 v0, p0

    move-object v1, v2

    move-object v2, v4

    move-object/from16 v14, v27

    move-object/from16 v9, v28

    move-object/from16 v5, v30

    move-object/from16 v15, v31

    goto/16 :goto_45b

    :cond_31d
    if-eq v1, v11, :cond_342

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v23, v0

    check-cast v23, La0/h;

    if-eqz v23, :cond_339

    iget v0, v4, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    move-object/from16 v24, v28

    move/from16 v25, v0

    move-object/from16 v21, v2

    move/from16 v26, v15

    move-object/from16 v22, v28

    invoke-virtual/range {v21 .. v26}, La0/h;->v(La0/e$a;La0/h;La0/e$a;II)V

    goto :goto_33d

    :cond_339
    move-object/from16 v21, v2

    move-object/from16 v22, v28

    :cond_33d
    :goto_33d
    move-object/from16 v24, v22

    move-object/from16 v22, v27

    goto :goto_363

    :cond_342
    move-object/from16 v21, v2

    move/from16 v26, v15

    move-object/from16 v22, v28

    if-eq v5, v11, :cond_33d

    invoke-virtual {v3, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v23, v0

    check-cast v23, La0/h;

    if-eqz v23, :cond_33d

    iget v0, v4, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    move/from16 v25, v0

    move-object/from16 v24, v27

    invoke-virtual/range {v21 .. v26}, La0/h;->v(La0/e$a;La0/h;La0/e$a;II)V

    move-object/from16 v33, v24

    move-object/from16 v24, v22

    move-object/from16 v22, v33

    :goto_363
    if-eq v9, v11, :cond_37d

    invoke-virtual {v3, v9}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v23, v0

    check-cast v23, La0/h;

    if-eqz v23, :cond_378

    iget v0, v4, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    move/from16 v25, v0

    move/from16 v26, v19

    invoke-virtual/range {v21 .. v26}, La0/h;->v(La0/e$a;La0/h;La0/e$a;II)V

    :cond_378
    move-object/from16 v9, v24

    :cond_37a
    :goto_37a
    move-object/from16 v14, v22

    goto :goto_397

    :cond_37d
    move/from16 v26, v19

    move-object/from16 v9, v24

    if-eq v14, v11, :cond_37a

    invoke-virtual {v3, v14}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v23, v0

    check-cast v23, La0/h;

    if-eqz v23, :cond_37a

    iget v0, v4, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    move-object/from16 v24, v22

    move/from16 v25, v0

    invoke-virtual/range {v21 .. v26}, La0/h;->v(La0/e$a;La0/h;La0/e$a;II)V

    goto :goto_37a

    :goto_397
    iget v0, v4, Landroidx/constraintlayout/widget/ConstraintLayout$a;->i:I

    if-eq v0, v11, :cond_3bd

    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v23, v0

    check-cast v23, La0/h;

    if-eqz v23, :cond_3b5

    iget v0, v4, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget v1, v4, Landroidx/constraintlayout/widget/ConstraintLayout$a;->x:I

    move-object/from16 v24, v31

    move/from16 v25, v0

    move/from16 v26, v1

    move-object/from16 v22, v31

    invoke-virtual/range {v21 .. v26}, La0/h;->v(La0/e$a;La0/h;La0/e$a;II)V

    goto :goto_3b7

    :cond_3b5
    move-object/from16 v22, v31

    :goto_3b7
    move-object/from16 v5, v22

    move-object/from16 v22, v30

    const/4 v11, -0x1

    goto :goto_3e4

    :cond_3bd
    move-object/from16 v22, v31

    iget v0, v4, Landroidx/constraintlayout/widget/ConstraintLayout$a;->j:I

    const/4 v11, -0x1

    if-eq v0, v11, :cond_3e0

    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v23, v0

    check-cast v23, La0/h;

    if-eqz v23, :cond_3e0

    iget v0, v4, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget v1, v4, Landroidx/constraintlayout/widget/ConstraintLayout$a;->x:I

    move/from16 v25, v0

    move/from16 v26, v1

    move-object/from16 v24, v30

    invoke-virtual/range {v21 .. v26}, La0/h;->v(La0/e$a;La0/h;La0/e$a;II)V

    move-object/from16 v5, v22

    move-object/from16 v22, v24

    goto :goto_3e4

    :cond_3e0
    move-object/from16 v5, v22

    move-object/from16 v22, v30

    :goto_3e4
    iget v0, v4, Landroidx/constraintlayout/widget/ConstraintLayout$a;->k:I

    if-eq v0, v11, :cond_405

    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v23, v0

    check-cast v23, La0/h;

    if-eqz v23, :cond_402

    iget v0, v4, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    iget v1, v4, Landroidx/constraintlayout/widget/ConstraintLayout$a;->z:I

    move/from16 v25, v0

    move/from16 v26, v1

    move-object/from16 v24, v5

    invoke-virtual/range {v21 .. v26}, La0/h;->v(La0/e$a;La0/h;La0/e$a;II)V

    move-object/from16 v15, v24

    goto :goto_403

    :cond_402
    move-object v15, v5

    :cond_403
    :goto_403
    move-object v2, v4

    goto :goto_422

    :cond_405
    move-object v15, v5

    iget v0, v4, Landroidx/constraintlayout/widget/ConstraintLayout$a;->l:I

    if-eq v0, v11, :cond_403

    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v23, v0

    check-cast v23, La0/h;

    if-eqz v23, :cond_403

    iget v0, v4, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    iget v1, v4, Landroidx/constraintlayout/widget/ConstraintLayout$a;->z:I

    move-object/from16 v24, v22

    move/from16 v25, v0

    move/from16 v26, v1

    invoke-virtual/range {v21 .. v26}, La0/h;->v(La0/e$a;La0/h;La0/e$a;II)V

    goto :goto_403

    :goto_422
    iget v4, v2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->m:I

    const/4 v11, -0x1

    if-eq v4, v11, :cond_433

    sget-object v5, La0/e$a;->e:La0/e$a;

    move-object/from16 v0, p0

    move-object/from16 v1, v21

    invoke-virtual/range {v0 .. v5}, Landroidx/constraintlayout/widget/ConstraintLayout;->h(La0/h;Landroidx/constraintlayout/widget/ConstraintLayout$a;Landroid/util/SparseArray;ILa0/e$a;)V

    :goto_430
    move-object/from16 v5, v22

    goto :goto_44d

    :cond_433
    iget v4, v2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->n:I

    if-eq v4, v11, :cond_440

    move-object/from16 v0, p0

    move-object v5, v15

    move-object/from16 v1, v21

    invoke-virtual/range {v0 .. v5}, Landroidx/constraintlayout/widget/ConstraintLayout;->h(La0/h;Landroidx/constraintlayout/widget/ConstraintLayout$a;Landroid/util/SparseArray;ILa0/e$a;)V

    goto :goto_430

    :cond_440
    iget v4, v2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->o:I

    move-object/from16 v0, p0

    move-object/from16 v1, v21

    move-object/from16 v5, v22

    if-eq v4, v11, :cond_44d

    invoke-virtual/range {v0 .. v5}, Landroidx/constraintlayout/widget/ConstraintLayout;->h(La0/h;Landroidx/constraintlayout/widget/ConstraintLayout$a;Landroid/util/SparseArray;ILa0/e$a;)V

    :cond_44d
    :goto_44d
    cmpl-float v4, v8, v32

    if-ltz v4, :cond_453

    iput v8, v1, La0/h;->f0:F

    :cond_453
    iget v4, v2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->F:F

    cmpl-float v8, v4, v32

    if-ltz v8, :cond_45b

    iput v4, v1, La0/h;->g0:F

    :cond_45b
    :goto_45b
    if-eqz v12, :cond_46c

    iget v4, v2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->T:I

    const/4 v11, -0x1

    if-ne v4, v11, :cond_466

    iget v8, v2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->U:I

    if-eq v8, v11, :cond_46c

    :cond_466
    iget v8, v2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->U:I

    iput v4, v1, La0/h;->a0:I

    iput v8, v1, La0/h;->b0:I

    :cond_46c
    iget-boolean v4, v2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->a0:Z

    sget-object v8, La0/h$a;->b:La0/h$a;

    sget-object v11, La0/h$a;->a:La0/h$a;

    move-object/from16 v21, v3

    sget-object v3, La0/h$a;->d:La0/h$a;

    move/from16 v22, v4

    sget-object v4, La0/h$a;->c:La0/h$a;

    if-nez v22, :cond_4a9

    move/from16 v22, v12

    iget v12, v2, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    move/from16 v23, v13

    const/4 v13, -0x1

    if-ne v12, v13, :cond_4a1

    iget-boolean v12, v2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->W:Z

    if-eqz v12, :cond_48d

    invoke-virtual {v1, v4}, La0/h;->M(La0/h$a;)V

    goto :goto_490

    :cond_48d
    invoke-virtual {v1, v3}, La0/h;->M(La0/h$a;)V

    :goto_490
    invoke-virtual {v1, v9}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v9

    iget v12, v2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iput v12, v9, La0/e;->g:I

    invoke-virtual {v1, v14}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v9

    iget v12, v2, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    iput v12, v9, La0/e;->g:I

    goto :goto_4bd

    :cond_4a1
    invoke-virtual {v1, v4}, La0/h;->M(La0/h$a;)V

    const/4 v9, 0x0

    invoke-virtual {v1, v9}, La0/h;->O(I)V

    goto :goto_4bd

    :cond_4a9
    move/from16 v22, v12

    move/from16 v23, v13

    invoke-virtual {v1, v11}, La0/h;->M(La0/h$a;)V

    iget v9, v2, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    invoke-virtual {v1, v9}, La0/h;->O(I)V

    iget v9, v2, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    const/4 v12, -0x2

    if-ne v9, v12, :cond_4bd

    invoke-virtual {v1, v8}, La0/h;->M(La0/h$a;)V

    :cond_4bd
    :goto_4bd
    iget-boolean v9, v2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->b0:Z

    if-nez v9, :cond_4ea

    iget v8, v2, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    const/4 v13, -0x1

    if-ne v8, v13, :cond_4e2

    iget-boolean v8, v2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->X:Z

    if-eqz v8, :cond_4ce

    invoke-virtual {v1, v4}, La0/h;->N(La0/h$a;)V

    goto :goto_4d1

    :cond_4ce
    invoke-virtual {v1, v3}, La0/h;->N(La0/h$a;)V

    :goto_4d1
    invoke-virtual {v1, v15}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v3

    iget v4, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iput v4, v3, La0/e;->g:I

    invoke-virtual {v1, v5}, La0/h;->i(La0/e$a;)La0/e;

    move-result-object v3

    iget v4, v2, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    iput v4, v3, La0/e;->g:I

    goto :goto_4fb

    :cond_4e2
    invoke-virtual {v1, v4}, La0/h;->N(La0/h$a;)V

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, La0/h;->L(I)V

    goto :goto_4fb

    :cond_4ea
    const/4 v13, -0x1

    invoke-virtual {v1, v11}, La0/h;->N(La0/h$a;)V

    iget v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    invoke-virtual {v1, v3}, La0/h;->L(I)V

    iget v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    const/4 v12, -0x2

    if-ne v3, v12, :cond_4fb

    invoke-virtual {v1, v8}, La0/h;->N(La0/h$a;)V

    :cond_4fb
    :goto_4fb
    iget-object v3, v2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->G:Ljava/lang/String;

    if-eqz v3, :cond_505

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_508

    :cond_505
    const/4 v3, 0x0

    goto/16 :goto_592

    :cond_508
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x2c

    invoke-virtual {v3, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-lez v5, :cond_535

    add-int/lit8 v8, v4, -0x1

    if-ge v5, v8, :cond_535

    const/4 v9, 0x0

    invoke-virtual {v3, v9, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    const-string v9, "W"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_527

    const/4 v8, 0x0

    goto :goto_532

    :cond_527
    const-string v9, "H"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_531

    const/4 v8, 0x1

    goto :goto_532

    :cond_531
    const/4 v8, -0x1

    :goto_532
    add-int/lit8 v5, v5, 0x1

    goto :goto_537

    :cond_535
    const/4 v5, 0x0

    const/4 v8, -0x1

    :goto_537
    const/16 v9, 0x3a

    invoke-virtual {v3, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    if-ltz v9, :cond_578

    add-int/lit8 v4, v4, -0x1

    if-ge v9, v4, :cond_578

    invoke-virtual {v3, v5, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v3, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_588

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_588

    :try_start_559
    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    cmpl-float v5, v4, v32

    if-lez v5, :cond_588

    cmpl-float v5, v3, v32

    if-lez v5, :cond_588

    const/4 v5, 0x1

    if-ne v8, v5, :cond_572

    div-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    goto :goto_589

    :cond_572
    div-float/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v3
    :try_end_577
    .catch Ljava/lang/NumberFormatException; {:try_start_559 .. :try_end_577} :catch_587

    goto :goto_589

    :cond_578
    invoke-virtual {v3, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_588

    :try_start_582
    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3
    :try_end_586
    .catch Ljava/lang/NumberFormatException; {:try_start_582 .. :try_end_586} :catch_587

    goto :goto_589

    :catch_587
    nop

    :cond_588
    const/4 v3, 0x0

    :goto_589
    cmpl-float v4, v3, v32

    if-lez v4, :cond_594

    iput v3, v1, La0/h;->Y:F

    iput v8, v1, La0/h;->Z:I

    goto :goto_594

    :goto_592
    iput v3, v1, La0/h;->Y:F

    :cond_594
    :goto_594
    iget v3, v2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->H:F

    iget-object v4, v1, La0/h;->m0:[F

    const/16 v20, 0x0

    aput v3, v4, v20

    iget v3, v2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->I:F

    const/16 v16, 0x1

    aput v3, v4, v16

    iget v3, v2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->J:I

    iput v3, v1, La0/h;->k0:I

    iget v3, v2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->K:I

    iput v3, v1, La0/h;->l0:I

    iget v3, v2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->Z:I

    if-ltz v3, :cond_5b3

    const/4 v4, 0x3

    if-gt v3, v4, :cond_5b3

    iput v3, v1, La0/h;->q:I

    :cond_5b3
    iget v3, v2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->L:I

    iget v4, v2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->N:I

    iget v5, v2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->P:I

    iget v8, v2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->R:F

    iput v3, v1, La0/h;->r:I

    iput v4, v1, La0/h;->u:I

    const v4, 0x7fffffff

    if-ne v5, v4, :cond_5c5

    const/4 v5, 0x0

    :cond_5c5
    iput v5, v1, La0/h;->v:I

    iput v8, v1, La0/h;->w:F

    const/high16 v5, 0x3f800000    # 1.0f

    const/16 v32, 0x0

    cmpl-float v9, v8, v32

    if-lez v9, :cond_5da

    cmpg-float v8, v8, v5

    if-gez v8, :cond_5da

    if-nez v3, :cond_5da

    const/4 v3, 0x2

    iput v3, v1, La0/h;->r:I

    :cond_5da
    iget v3, v2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->M:I

    iget v8, v2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->O:I

    iget v9, v2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->Q:I

    iget v2, v2, Landroidx/constraintlayout/widget/ConstraintLayout$a;->S:F

    iput v3, v1, La0/h;->s:I

    iput v8, v1, La0/h;->x:I

    if-ne v9, v4, :cond_5ea

    const/4 v4, 0x0

    goto :goto_5eb

    :cond_5ea
    move v4, v9

    :goto_5eb
    iput v4, v1, La0/h;->y:I

    iput v2, v1, La0/h;->z:F

    const/16 v32, 0x0

    cmpl-float v4, v2, v32

    if-lez v4, :cond_5ff

    cmpg-float v2, v2, v5

    if-gez v2, :cond_5ff

    if-nez v3, :cond_5ff

    const/4 v3, 0x2

    iput v3, v1, La0/h;->s:I

    goto :goto_600

    :cond_5ff
    const/4 v3, 0x2

    :goto_600
    add-int/lit8 v8, v18, 0x1

    move-object/from16 v3, v21

    move/from16 v12, v22

    move/from16 v13, v23

    move/from16 v11, v29

    const/16 v17, 0x2

    goto/16 :goto_244

    :cond_60e
    move/from16 v29, v11

    if-eqz v29, :cond_617

    iget-object v1, v10, La0/i;->s0:Lb0/b;

    invoke-virtual {v1, v10}, Lb0/b;->c(La0/i;)V

    :cond_617
    iget-object v1, v10, La0/i;->x0:Ly/d;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v1, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->i:I

    invoke-virtual {v0, v10, v1, v6, v7}, Landroidx/constraintlayout/widget/ConstraintLayout;->g(La0/i;III)V

    invoke-virtual {v10}, La0/h;->q()I

    move-result v1

    invoke-virtual {v10}, La0/h;->k()I

    move-result v2

    iget-boolean v3, v10, La0/i;->F0:Z

    iget-boolean v4, v10, La0/i;->G0:Z

    iget-object v5, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->o:Landroidx/constraintlayout/widget/ConstraintLayout$b;

    iget v8, v5, Landroidx/constraintlayout/widget/ConstraintLayout$b;->e:I

    iget v5, v5, Landroidx/constraintlayout/widget/ConstraintLayout$b;->d:I

    add-int/2addr v1, v5

    add-int/2addr v2, v8

    const/4 v9, 0x0

    invoke-static {v1, v6, v9}, Landroid/view/View;->resolveSizeAndState(III)I

    move-result v1

    invoke-static {v2, v7, v9}, Landroid/view/View;->resolveSizeAndState(III)I

    move-result v2

    const v5, 0xffffff

    and-int/2addr v1, v5

    and-int/2addr v2, v5

    iget v5, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->f:I

    invoke-static {v5, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget v5, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->g:I

    invoke-static {v5, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/high16 v5, 0x1000000

    if-eqz v3, :cond_654

    or-int/2addr v1, v5

    :cond_654
    if-eqz v4, :cond_657

    or-int/2addr v2, v5

    :cond_657
    invoke-virtual {v0, v1, v2}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void
.end method

.method public onViewAdded(Landroid/view/View;)V
    .registers 6

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onViewAdded(Landroid/view/View;)V

    invoke-virtual {p0, p1}, Landroidx/constraintlayout/widget/ConstraintLayout;->c(Landroid/view/View;)La0/h;

    move-result-object v0

    instance-of v1, p1, Landroidx/constraintlayout/widget/Guideline;

    const/4 v2, 0x1

    if-eqz v1, :cond_24

    instance-of v0, v0, La0/k;

    if-nez v0, :cond_24

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    new-instance v1, La0/k;

    invoke-direct {v1}, La0/k;-><init>()V

    iput-object v1, v0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->q0:La0/h;

    iput-boolean v2, v0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->d0:Z

    iget v0, v0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->V:I

    invoke-virtual {v1, v0}, La0/k;->S(I)V

    :cond_24
    instance-of v0, p1, Landroidx/constraintlayout/widget/ConstraintHelper;

    if-eqz v0, :cond_41

    move-object v0, p1

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintHelper;

    invoke-virtual {v0}, Landroidx/constraintlayout/widget/ConstraintHelper;->m()V

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    iput-boolean v2, v1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->e0:Z

    iget-object v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->b:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_41

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_41
    iget-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->a:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    iput-boolean v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->h:Z

    return-void
.end method

.method public onViewRemoved(Landroid/view/View;)V
    .registers 4

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onViewRemoved(Landroid/view/View;)V

    iget-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->a:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->remove(I)V

    invoke-virtual {p0, p1}, Landroidx/constraintlayout/widget/ConstraintLayout;->c(Landroid/view/View;)La0/h;

    move-result-object v0

    iget-object v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->c:La0/i;

    iget-object v1, v1, La0/p;->r0:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v0}, La0/h;->C()V

    iget-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    const/4 p1, 0x1

    iput-boolean p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->h:Z

    return-void
.end method

.method public requestLayout()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->h:Z

    invoke-super {p0}, Landroid/view/ViewGroup;->requestLayout()V

    return-void
.end method

.method public setConstraintSet(Landroidx/constraintlayout/widget/b;)V
    .registers 2

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->j:Landroidx/constraintlayout/widget/b;

    return-void
.end method

.method public setId(I)V
    .registers 4

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v0

    iget-object v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->a:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->remove(I)V

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->setId(I)V

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result p1

    invoke-virtual {v1, p1, p0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public setMaxHeight(I)V
    .registers 3

    iget v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->g:I

    if-ne p1, v0, :cond_5

    return-void

    :cond_5
    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->g:I

    invoke-virtual {p0}, Landroidx/constraintlayout/widget/ConstraintLayout;->requestLayout()V

    return-void
.end method

.method public setMaxWidth(I)V
    .registers 3

    iget v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->f:I

    if-ne p1, v0, :cond_5

    return-void

    :cond_5
    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->f:I

    invoke-virtual {p0}, Landroidx/constraintlayout/widget/ConstraintLayout;->requestLayout()V

    return-void
.end method

.method public setMinHeight(I)V
    .registers 3

    iget v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->e:I

    if-ne p1, v0, :cond_5

    return-void

    :cond_5
    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->e:I

    invoke-virtual {p0}, Landroidx/constraintlayout/widget/ConstraintLayout;->requestLayout()V

    return-void
.end method

.method public setMinWidth(I)V
    .registers 3

    iget v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->d:I

    if-ne p1, v0, :cond_5

    return-void

    :cond_5
    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->d:I

    invoke-virtual {p0}, Landroidx/constraintlayout/widget/ConstraintLayout;->requestLayout()V

    return-void
.end method

.method public setOnConstraintsChanged(Ld0/b;)V
    .registers 2

    iget-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->k:Ld0/a;

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_7
    return-void
.end method

.method public setOptimizationLevel(I)V
    .registers 3

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->i:I

    iget-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->c:La0/i;

    iput p1, v0, La0/i;->E0:I

    const/16 p1, 0x200

    invoke-virtual {v0, p1}, La0/i;->W(I)Z

    move-result p1

    sput-boolean p1, Ly/d;->q:Z

    return-void
.end method

.method public final shouldDelayChildPressedState()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class androidx.constraintlayout.widget.ConstraintLayout.a (androidx.constraintlayout.widget.ConstraintLayout$a)
.class public Landroidx/constraintlayout/widget/ConstraintLayout$a;
.super Landroid/view/ViewGroup$MarginLayoutParams;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/constraintlayout/widget/ConstraintLayout$a$a;
    }
.end annotation


# instance fields
.field public A:I

.field public B:I

.field public final C:I

.field public final D:I

.field public E:F

.field public F:F

.field public G:Ljava/lang/String;

.field public H:F

.field public I:F

.field public J:I

.field public K:I

.field public L:I

.field public M:I

.field public N:I

.field public O:I

.field public P:I

.field public Q:I

.field public R:F

.field public S:F

.field public T:I

.field public U:I

.field public V:I

.field public W:Z

.field public X:Z

.field public Y:Ljava/lang/String;

.field public Z:I

.field public a:I

.field public a0:Z

.field public b:I

.field public b0:Z

.field public c:F

.field public c0:Z

.field public final d:Z

.field public d0:Z

.field public e:I

.field public e0:Z

.field public f:I

.field public f0:Z

.field public g:I

.field public g0:I

.field public h:I

.field public h0:I

.field public i:I

.field public i0:I

.field public j:I

.field public j0:I

.field public k:I

.field public k0:I

.field public l:I

.field public l0:I

.field public m:I

.field public m0:F

.field public n:I

.field public n0:I

.field public o:I

.field public o0:I

.field public p:I

.field public p0:F

.field public q:I

.field public q0:La0/h;

.field public r:F

.field public s:I

.field public t:I

.field public u:I

.field public v:I

.field public final w:I

.field public x:I

.field public final y:I

.field public z:I


# direct methods
.method public constructor <init>(II)V
    .registers 8

    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V

    const/4 p1, -0x1

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->a:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->b:I

    const/high16 p2, -0x40800000    # -1.0f

    iput p2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->c:F

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->d:Z

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->e:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->f:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->g:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->h:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->i:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->j:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->k:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->l:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->m:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->n:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->o:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->p:I

    const/4 v1, 0x0

    iput v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->q:I

    const/4 v2, 0x0

    iput v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->r:F

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->s:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->t:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->u:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->v:I

    const/high16 v2, -0x80000000

    iput v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->w:I

    iput v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->x:I

    iput v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->y:I

    iput v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->z:I

    iput v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->A:I

    iput v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->B:I

    iput v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->C:I

    iput v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->D:I

    const/high16 v3, 0x3f000000    # 0.5f

    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->E:F

    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->F:F

    const/4 v4, 0x0

    iput-object v4, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->G:Ljava/lang/String;

    iput p2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->H:F

    iput p2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->I:F

    iput v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->J:I

    iput v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->K:I

    iput v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->L:I

    iput v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->M:I

    iput v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->N:I

    iput v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->O:I

    iput v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->P:I

    iput v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->Q:I

    const/high16 p2, 0x3f800000    # 1.0f

    iput p2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->R:F

    iput p2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->S:F

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->T:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->U:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->V:I

    iput-boolean v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->W:Z

    iput-boolean v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->X:Z

    iput-object v4, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->Y:Ljava/lang/String;

    iput v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->Z:I

    iput-boolean v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->a0:Z

    iput-boolean v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->b0:Z

    iput-boolean v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->c0:Z

    iput-boolean v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->d0:Z

    iput-boolean v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->e0:Z

    iput-boolean v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->f0:Z

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->g0:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->h0:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->i0:I

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->j0:I

    iput v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->k0:I

    iput v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->l0:I

    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->m0:F

    new-instance p1, La0/h;

    invoke-direct {p1}, La0/h;-><init>()V

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->q0:La0/h;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 13

    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, -0x1

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->a:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->b:I

    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->c:F

    const/4 v2, 0x1

    iput-boolean v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->d:Z

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->e:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->f:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->g:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->h:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->i:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->j:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->k:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->l:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->m:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->n:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->o:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->p:I

    const/4 v3, 0x0

    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->q:I

    const/4 v4, 0x0

    iput v4, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->r:F

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->s:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->t:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->u:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->v:I

    const/high16 v5, -0x80000000

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->w:I

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->x:I

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->y:I

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->z:I

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->A:I

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->B:I

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->C:I

    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->D:I

    const/high16 v6, 0x3f000000    # 0.5f

    iput v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->E:F

    iput v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->F:F

    const/4 v7, 0x0

    iput-object v7, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->G:Ljava/lang/String;

    iput v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->H:F

    iput v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->I:F

    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->J:I

    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->K:I

    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->L:I

    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->M:I

    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->N:I

    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->O:I

    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->P:I

    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->Q:I

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->R:F

    iput v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->S:F

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->T:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->U:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->V:I

    iput-boolean v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->W:Z

    iput-boolean v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->X:Z

    iput-object v7, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->Y:Ljava/lang/String;

    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->Z:I

    iput-boolean v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->a0:Z

    iput-boolean v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->b0:Z

    iput-boolean v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->c0:Z

    iput-boolean v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->d0:Z

    iput-boolean v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->e0:Z

    iput-boolean v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->f0:Z

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->g0:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->h0:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->i0:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->j0:I

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->k0:I

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->l0:I

    iput v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->m0:F

    new-instance v1, La0/h;

    invoke-direct {v1}, La0/h;-><init>()V

    iput-object v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->q0:La0/h;

    sget-object v1, Ld0/d;->b:[I

    invoke-virtual {p1, p2, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->getIndexCount()I

    move-result p2

    const/4 v1, 0x0

    :goto_a4
    if-ge v1, p2, :cond_39a

    invoke-virtual {p1, v1}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result v5

    sget-object v6, Landroidx/constraintlayout/widget/ConstraintLayout$a$a;->a:Landroid/util/SparseIntArray;

    invoke-virtual {v6, v5}, Landroid/util/SparseIntArray;->get(I)I

    move-result v6

    const-string v7, "ConstraintLayout"

    const/4 v8, 0x2

    const/4 v9, -0x2

    packed-switch v6, :pswitch_data_3a2

    packed-switch v6, :pswitch_data_3f2

    packed-switch v6, :pswitch_data_40e

    goto/16 :goto_396

    :pswitch_bf
    iget-boolean v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->d:Z

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v5

    iput-boolean v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->d:Z

    goto/16 :goto_396

    :pswitch_c9
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->Z:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->Z:I

    goto/16 :goto_396

    :pswitch_d3
    invoke-static {p0, p1, v5, v2}, Landroidx/constraintlayout/widget/b;->g(Ljava/lang/Object;Landroid/content/res/TypedArray;II)V

    goto/16 :goto_396

    :pswitch_d8
    invoke-static {p0, p1, v5, v3}, Landroidx/constraintlayout/widget/b;->g(Ljava/lang/Object;Landroid/content/res/TypedArray;II)V

    goto/16 :goto_396

    :pswitch_dd
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->C:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->C:I

    goto/16 :goto_396

    :pswitch_e7
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->D:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->D:I

    goto/16 :goto_396

    :pswitch_f1
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->o:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v6

    iput v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->o:I

    if-ne v6, v0, :cond_396

    invoke-virtual {p1, v5, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->o:I

    goto/16 :goto_396

    :pswitch_103
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->n:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v6

    iput v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->n:I

    if-ne v6, v0, :cond_396

    invoke-virtual {p1, v5, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->n:I

    goto/16 :goto_396

    :pswitch_115
    invoke-virtual {p1, v5}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->Y:Ljava/lang/String;

    goto/16 :goto_396

    :pswitch_11d
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->U:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->U:I

    goto/16 :goto_396

    :pswitch_127
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->T:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->T:I

    goto/16 :goto_396

    :pswitch_131
    invoke-virtual {p1, v5, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->K:I

    goto/16 :goto_396

    :pswitch_139
    invoke-virtual {p1, v5, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->J:I

    goto/16 :goto_396

    :pswitch_141
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->I:F

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->I:F

    goto/16 :goto_396

    :pswitch_14b
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->H:F

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->H:F

    goto/16 :goto_396

    :pswitch_155
    invoke-virtual {p1, v5}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v5}, Landroidx/constraintlayout/widget/b;->h(Landroidx/constraintlayout/widget/ConstraintLayout$a;Ljava/lang/String;)V

    goto/16 :goto_396

    :pswitch_15e
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->S:F

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->S:F

    iput v8, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->M:I

    goto/16 :goto_396

    :pswitch_16e
    :try_start_16e
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->Q:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->Q:I
    :try_end_176
    .catch Ljava/lang/Exception; {:try_start_16e .. :try_end_176} :catch_178

    goto/16 :goto_396

    :catch_178
    nop

    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->Q:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    if-ne v5, v9, :cond_396

    iput v9, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->Q:I

    goto/16 :goto_396

    :pswitch_185
    :try_start_185
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->O:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->O:I
    :try_end_18d
    .catch Ljava/lang/Exception; {:try_start_185 .. :try_end_18d} :catch_18f

    goto/16 :goto_396

    :catch_18f
    nop

    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->O:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    if-ne v5, v9, :cond_396

    iput v9, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->O:I

    goto/16 :goto_396

    :pswitch_19c
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->R:F

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->R:F

    iput v8, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->L:I

    goto/16 :goto_396

    :pswitch_1ac
    :try_start_1ac
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->P:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->P:I
    :try_end_1b4
    .catch Ljava/lang/Exception; {:try_start_1ac .. :try_end_1b4} :catch_1b6

    goto/16 :goto_396

    :catch_1b6
    nop

    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->P:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    if-ne v5, v9, :cond_396

    iput v9, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->P:I

    goto/16 :goto_396

    :pswitch_1c3
    :try_start_1c3
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->N:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v6

    iput v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->N:I
    :try_end_1cb
    .catch Ljava/lang/Exception; {:try_start_1c3 .. :try_end_1cb} :catch_1cd

    goto/16 :goto_396

    :catch_1cd
    nop

    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->N:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    if-ne v5, v9, :cond_396

    iput v9, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->N:I

    goto/16 :goto_396

    :pswitch_1da
    invoke-virtual {p1, v5, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->M:I

    if-ne v5, v2, :cond_396

    const-string v5, "layout_constraintHeight_default=\"wrap\" is deprecated.\nUse layout_height=\"WRAP_CONTENT\" and layout_constrainedHeight=\"true\" instead."

    invoke-static {v7, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_396

    :pswitch_1e9
    invoke-virtual {p1, v5, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->L:I

    if-ne v5, v2, :cond_396

    const-string v5, "layout_constraintWidth_default=\"wrap\" is deprecated.\nUse layout_width=\"WRAP_CONTENT\" and layout_constrainedWidth=\"true\" instead."

    invoke-static {v7, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_396

    :pswitch_1f8
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->F:F

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->F:F

    goto/16 :goto_396

    :pswitch_202
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->E:F

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->E:F

    goto/16 :goto_396

    :pswitch_20c
    iget-boolean v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->X:Z

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v5

    iput-boolean v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->X:Z

    goto/16 :goto_396

    :pswitch_216
    iget-boolean v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->W:Z

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v5

    iput-boolean v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->W:Z

    goto/16 :goto_396

    :pswitch_220
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->B:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->B:I

    goto/16 :goto_396

    :pswitch_22a
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->A:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->A:I

    goto/16 :goto_396

    :pswitch_234
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->z:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->z:I

    goto/16 :goto_396

    :pswitch_23e
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->y:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->y:I

    goto/16 :goto_396

    :pswitch_248
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->x:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->x:I

    goto/16 :goto_396

    :pswitch_252
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->w:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->w:I

    goto/16 :goto_396

    :pswitch_25c
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->v:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v6

    iput v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->v:I

    if-ne v6, v0, :cond_396

    invoke-virtual {p1, v5, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->v:I

    goto/16 :goto_396

    :pswitch_26e
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->u:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v6

    iput v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->u:I

    if-ne v6, v0, :cond_396

    invoke-virtual {p1, v5, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->u:I

    goto/16 :goto_396

    :pswitch_280
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->t:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v6

    iput v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->t:I

    if-ne v6, v0, :cond_396

    invoke-virtual {p1, v5, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->t:I

    goto/16 :goto_396

    :pswitch_292
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->s:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v6

    iput v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->s:I

    if-ne v6, v0, :cond_396

    invoke-virtual {p1, v5, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->s:I

    goto/16 :goto_396

    :pswitch_2a4
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->m:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v6

    iput v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->m:I

    if-ne v6, v0, :cond_396

    invoke-virtual {p1, v5, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->m:I

    goto/16 :goto_396

    :pswitch_2b6
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->l:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v6

    iput v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->l:I

    if-ne v6, v0, :cond_396

    invoke-virtual {p1, v5, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->l:I

    goto/16 :goto_396

    :pswitch_2c8
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->k:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v6

    iput v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->k:I

    if-ne v6, v0, :cond_396

    invoke-virtual {p1, v5, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->k:I

    goto/16 :goto_396

    :pswitch_2da
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->j:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v6

    iput v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->j:I

    if-ne v6, v0, :cond_396

    invoke-virtual {p1, v5, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->j:I

    goto/16 :goto_396

    :pswitch_2ec
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->i:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v6

    iput v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->i:I

    if-ne v6, v0, :cond_396

    invoke-virtual {p1, v5, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->i:I

    goto/16 :goto_396

    :pswitch_2fe
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->h:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v6

    iput v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->h:I

    if-ne v6, v0, :cond_396

    invoke-virtual {p1, v5, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->h:I

    goto/16 :goto_396

    :pswitch_310
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->g:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v6

    iput v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->g:I

    if-ne v6, v0, :cond_396

    invoke-virtual {p1, v5, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->g:I

    goto/16 :goto_396

    :pswitch_322
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->f:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v6

    iput v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->f:I

    if-ne v6, v0, :cond_396

    invoke-virtual {p1, v5, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->f:I

    goto :goto_396

    :pswitch_333
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->e:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v6

    iput v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->e:I

    if-ne v6, v0, :cond_396

    invoke-virtual {p1, v5, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->e:I

    goto :goto_396

    :pswitch_344
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->c:F

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->c:F

    goto :goto_396

    :pswitch_34d
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->b:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->b:I

    goto :goto_396

    :pswitch_356
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->a:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->a:I

    goto :goto_396

    :pswitch_35f
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->r:F

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v5

    const/high16 v6, 0x43b40000    # 360.0f

    rem-float/2addr v5, v6

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->r:F

    cmpg-float v7, v5, v4

    if-gez v7, :cond_396

    sub-float v5, v6, v5

    rem-float/2addr v5, v6

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->r:F

    goto :goto_396

    :pswitch_374
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->q:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->q:I

    goto :goto_396

    :pswitch_37d
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->p:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v6

    iput v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->p:I

    if-ne v6, v0, :cond_396

    invoke-virtual {p1, v5, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->p:I

    goto :goto_396

    :pswitch_38e
    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->V:I

    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->V:I

    :cond_396
    :goto_396
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_a4

    :cond_39a
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    invoke-virtual {p0}, Landroidx/constraintlayout/widget/ConstraintLayout$a;->a()V

    return-void

    nop

    :pswitch_data_3a2
    .packed-switch 0x1
        :pswitch_38e
        :pswitch_37d
        :pswitch_374
        :pswitch_35f
        :pswitch_356
        :pswitch_34d
        :pswitch_344
        :pswitch_333
        :pswitch_322
        :pswitch_310
        :pswitch_2fe
        :pswitch_2ec
        :pswitch_2da
        :pswitch_2c8
        :pswitch_2b6
        :pswitch_2a4
        :pswitch_292
        :pswitch_280
        :pswitch_26e
        :pswitch_25c
        :pswitch_252
        :pswitch_248
        :pswitch_23e
        :pswitch_234
        :pswitch_22a
        :pswitch_220
        :pswitch_216
        :pswitch_20c
        :pswitch_202
        :pswitch_1f8
        :pswitch_1e9
        :pswitch_1da
        :pswitch_1c3
        :pswitch_1ac
        :pswitch_19c
        :pswitch_185
        :pswitch_16e
        :pswitch_15e
    .end packed-switch

    :pswitch_data_3f2
    .packed-switch 0x2c
        :pswitch_155
        :pswitch_14b
        :pswitch_141
        :pswitch_139
        :pswitch_131
        :pswitch_127
        :pswitch_11d
        :pswitch_115
        :pswitch_103
        :pswitch_f1
        :pswitch_e7
        :pswitch_dd
    .end packed-switch

    :pswitch_data_40e
    .packed-switch 0x40
        :pswitch_d8
        :pswitch_d3
        :pswitch_c9
        :pswitch_bf
    .end packed-switch
.end method

.method public constructor <init>(Landroid/view/ViewGroup$LayoutParams;)V
    .registers 9
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ClassVerificationFailure"
        }
    .end annotation

    invoke-direct {p0, p1}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, -0x1

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->a:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->b:I

    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->c:F

    const/4 v2, 0x1

    iput-boolean v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->d:Z

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->e:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->f:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->g:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->h:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->i:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->j:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->k:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->l:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->m:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->n:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->o:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->p:I

    const/4 v3, 0x0

    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->q:I

    const/4 v4, 0x0

    iput v4, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->r:F

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->s:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->t:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->u:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->v:I

    const/high16 v4, -0x80000000

    iput v4, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->w:I

    iput v4, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->x:I

    iput v4, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->y:I

    iput v4, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->z:I

    iput v4, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->A:I

    iput v4, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->B:I

    iput v4, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->C:I

    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->D:I

    const/high16 v5, 0x3f000000    # 0.5f

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->E:F

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->F:F

    const/4 v6, 0x0

    iput-object v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->G:Ljava/lang/String;

    iput v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->H:F

    iput v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->I:F

    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->J:I

    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->K:I

    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->L:I

    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->M:I

    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->N:I

    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->O:I

    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->P:I

    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->Q:I

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->R:F

    iput v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->S:F

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->T:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->U:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->V:I

    iput-boolean v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->W:Z

    iput-boolean v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->X:Z

    iput-object v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->Y:Ljava/lang/String;

    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->Z:I

    iput-boolean v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->a0:Z

    iput-boolean v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->b0:Z

    iput-boolean v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->c0:Z

    iput-boolean v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->d0:Z

    iput-boolean v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->e0:Z

    iput-boolean v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->f0:Z

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->g0:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->h0:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->i0:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->j0:I

    iput v4, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->k0:I

    iput v4, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->l0:I

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->m0:F

    new-instance v0, La0/h;

    invoke-direct {v0}, La0/h;-><init>()V

    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->q0:La0/h;

    instance-of v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v0, :cond_be

    move-object v0, p1

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iput v1, p0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iget v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    iput v1, p0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    iget v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iput v1, p0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    iput v1, p0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-virtual {v0}, Landroid/view/ViewGroup$MarginLayoutParams;->getMarginStart()I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    invoke-virtual {v0}, Landroid/view/ViewGroup$MarginLayoutParams;->getMarginEnd()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    :cond_be
    instance-of v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    if-nez v0, :cond_c3

    return-void

    :cond_c3
    check-cast p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->a:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->a:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->b:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->b:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->c:F

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->c:F

    iget-boolean v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->d:Z

    iput-boolean v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->d:Z

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->e:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->e:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->f:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->f:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->g:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->g:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->h:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->h:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->i:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->i:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->j:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->j:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->k:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->k:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->l:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->l:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->m:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->m:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->n:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->n:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->o:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->o:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->p:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->p:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->q:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->q:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->r:F

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->r:F

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->s:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->s:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->t:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->t:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->u:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->u:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->v:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->v:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->w:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->w:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->x:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->x:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->y:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->y:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->z:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->z:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->A:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->A:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->B:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->B:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->C:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->C:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->D:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->D:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->E:F

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->E:F

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->F:F

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->F:F

    iget-object v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->G:Ljava/lang/String;

    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->G:Ljava/lang/String;

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->H:F

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->H:F

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->I:F

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->I:F

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->J:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->J:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->K:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->K:I

    iget-boolean v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->W:Z

    iput-boolean v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->W:Z

    iget-boolean v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->X:Z

    iput-boolean v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->X:Z

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->L:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->L:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->M:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->M:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->N:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->N:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->P:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->P:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->O:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->O:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->Q:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->Q:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->R:F

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->R:F

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->S:F

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->S:F

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->T:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->T:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->U:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->U:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->V:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->V:I

    iget-boolean v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->a0:Z

    iput-boolean v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->a0:Z

    iget-boolean v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->b0:Z

    iput-boolean v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->b0:Z

    iget-boolean v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->c0:Z

    iput-boolean v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->c0:Z

    iget-boolean v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->d0:Z

    iput-boolean v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->d0:Z

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->g0:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->g0:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->h0:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->h0:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->i0:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->i0:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->j0:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->j0:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->k0:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->k0:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->l0:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->l0:I

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->m0:F

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->m0:F

    iget-object v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->Y:Ljava/lang/String;

    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->Y:Ljava/lang/String;

    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->Z:I

    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->Z:I

    iget-object p1, p1, Landroidx/constraintlayout/widget/ConstraintLayout$a;->q0:La0/h;

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->q0:La0/h;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 7

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->d0:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->a0:Z

    iput-boolean v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->b0:Z

    iget v2, p0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    const/4 v3, -0x2

    if-ne v2, v3, :cond_19

    iget-boolean v4, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->W:Z

    if-eqz v4, :cond_19

    iput-boolean v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->a0:Z

    iget v4, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->L:I

    if-nez v4, :cond_19

    iput v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->L:I

    :cond_19
    iget v4, p0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    if-ne v4, v3, :cond_29

    iget-boolean v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->X:Z

    if-eqz v5, :cond_29

    iput-boolean v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->b0:Z

    iget v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->M:I

    if-nez v5, :cond_29

    iput v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->M:I

    :cond_29
    const/4 v5, -0x1

    if-eqz v2, :cond_2e

    if-ne v2, v5, :cond_3a

    :cond_2e
    iput-boolean v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->a0:Z

    if-nez v2, :cond_3a

    iget v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->L:I

    if-ne v2, v1, :cond_3a

    iput v3, p0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    iput-boolean v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->W:Z

    :cond_3a
    if-eqz v4, :cond_3e

    if-ne v4, v5, :cond_4a

    :cond_3e
    iput-boolean v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->b0:Z

    if-nez v4, :cond_4a

    iget v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->M:I

    if-ne v0, v1, :cond_4a

    iput v3, p0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    iput-boolean v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->X:Z

    :cond_4a
    iget v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->c:F

    const/high16 v2, -0x40800000    # -1.0f

    cmpl-float v0, v0, v2

    if-nez v0, :cond_5c

    iget v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->a:I

    if-ne v0, v5, :cond_5c

    iget v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->b:I

    if-eq v0, v5, :cond_5b

    goto :goto_5c

    :cond_5b
    return-void

    :cond_5c
    :goto_5c
    iput-boolean v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->d0:Z

    iput-boolean v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->a0:Z

    iput-boolean v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->b0:Z

    iget-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->q0:La0/h;

    instance-of v0, v0, La0/k;

    if-nez v0, :cond_6f

    new-instance v0, La0/k;

    invoke-direct {v0}, La0/k;-><init>()V

    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->q0:La0/h;

    :cond_6f
    iget-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->q0:La0/h;

    check-cast v0, La0/k;

    iget v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->V:I

    invoke-virtual {v0, v1}, La0/k;->S(I)V

    return-void
.end method

.method public final resolveLayoutDirection(I)V
    .registers 12

    iget v0, p0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iget v1, p0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    invoke-super {p0, p1}, Landroid/view/ViewGroup$MarginLayoutParams;->resolveLayoutDirection(I)V

    invoke-virtual {p0}, Landroid/view/ViewGroup$MarginLayoutParams;->getLayoutDirection()I

    move-result p1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v3, p1, :cond_11

    const/4 p1, 0x1

    goto :goto_12

    :cond_11
    const/4 p1, 0x0

    :goto_12
    const/4 v4, -0x1

    iput v4, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->i0:I

    iput v4, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->j0:I

    iput v4, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->g0:I

    iput v4, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->h0:I

    iget v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->w:I

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->k0:I

    iget v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->y:I

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->l0:I

    iget v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->E:F

    iput v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->m0:F

    iget v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->a:I

    iput v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->n0:I

    iget v7, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->b:I

    iput v7, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->o0:I

    iget v8, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->c:F

    iput v8, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->p0:F

    const/high16 v9, -0x80000000

    if-eqz p1, :cond_94

    iget p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->s:I

    if-eq p1, v4, :cond_3f

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->i0:I

    :goto_3d
    const/4 v2, 0x1

    goto :goto_46

    :cond_3f
    iget p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->t:I

    if-eq p1, v4, :cond_46

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->j0:I

    goto :goto_3d

    :cond_46
    :goto_46
    iget p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->u:I

    if-eq p1, v4, :cond_4d

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->h0:I

    const/4 v2, 0x1

    :cond_4d
    iget p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->v:I

    if-eq p1, v4, :cond_54

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->g0:I

    const/4 v2, 0x1

    :cond_54
    iget p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->A:I

    if-eq p1, v9, :cond_5a

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->l0:I

    :cond_5a
    iget p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->B:I

    if-eq p1, v9, :cond_60

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->k0:I

    :cond_60
    const/high16 p1, 0x3f800000    # 1.0f

    if-eqz v2, :cond_68

    sub-float v2, p1, v5

    iput v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->m0:F

    :cond_68
    iget-boolean v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->d0:Z

    if-eqz v2, :cond_b8

    iget v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->V:I

    if-ne v2, v3, :cond_b8

    iget-boolean v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->d:Z

    if-eqz v2, :cond_b8

    const/high16 v2, -0x40800000    # -1.0f

    cmpl-float v3, v8, v2

    if-eqz v3, :cond_82

    sub-float/2addr p1, v8

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->p0:F

    iput v4, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->n0:I

    iput v4, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->o0:I

    goto :goto_b8

    :cond_82
    if-eq v6, v4, :cond_8b

    iput v6, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->o0:I

    iput v4, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->n0:I

    iput v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->p0:F

    goto :goto_b8

    :cond_8b
    if-eq v7, v4, :cond_b8

    iput v7, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->n0:I

    iput v4, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->o0:I

    iput v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->p0:F

    goto :goto_b8

    :cond_94
    iget p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->s:I

    if-eq p1, v4, :cond_9a

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->h0:I

    :cond_9a
    iget p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->t:I

    if-eq p1, v4, :cond_a0

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->g0:I

    :cond_a0
    iget p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->u:I

    if-eq p1, v4, :cond_a6

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->i0:I

    :cond_a6
    iget p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->v:I

    if-eq p1, v4, :cond_ac

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->j0:I

    :cond_ac
    iget p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->A:I

    if-eq p1, v9, :cond_b2

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->k0:I

    :cond_b2
    iget p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->B:I

    if-eq p1, v9, :cond_b8

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->l0:I

    :cond_b8
    :goto_b8
    iget p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->u:I

    if-ne p1, v4, :cond_102

    iget p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->v:I

    if-ne p1, v4, :cond_102

    iget p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->t:I

    if-ne p1, v4, :cond_102

    iget p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->s:I

    if-ne p1, v4, :cond_102

    iget p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->g:I

    if-eq p1, v4, :cond_d7

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->i0:I

    iget p1, p0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    if-gtz p1, :cond_e5

    if-lez v1, :cond_e5

    iput v1, p0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    goto :goto_e5

    :cond_d7
    iget p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->h:I

    if-eq p1, v4, :cond_e5

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->j0:I

    iget p1, p0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    if-gtz p1, :cond_e5

    if-lez v1, :cond_e5

    iput v1, p0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    :cond_e5
    :goto_e5
    iget p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->e:I

    if-eq p1, v4, :cond_f4

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->g0:I

    iget p1, p0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    if-gtz p1, :cond_102

    if-lez v0, :cond_102

    iput v0, p0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    return-void

    :cond_f4
    iget p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->f:I

    if-eq p1, v4, :cond_102

    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$a;->h0:I

    iget p1, p0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    if-gtz p1, :cond_102

    if-lez v0, :cond_102

    iput v0, p0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    :cond_102
    return-void
.end method

###### Class androidx.constraintlayout.widget.ConstraintLayout.a.C0016a (androidx.constraintlayout.widget.ConstraintLayout$a$a)
.class public final Landroidx/constraintlayout/widget/ConstraintLayout$a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field public static final a:Landroid/util/SparseIntArray;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Landroidx/constraintlayout/widget/ConstraintLayout$a$a;->a:Landroid/util/SparseIntArray;

    const/16 v1, 0x62

    const/16 v2, 0x40

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x4b

    const/16 v3, 0x41

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x54

    const/16 v4, 0x8

    invoke-virtual {v0, v1, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x55

    const/16 v4, 0x9

    invoke-virtual {v0, v1, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x57

    const/16 v4, 0xa

    invoke-virtual {v0, v1, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x58

    const/16 v4, 0xb

    invoke-virtual {v0, v1, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x5e

    const/16 v4, 0xc

    invoke-virtual {v0, v1, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x5d

    const/16 v4, 0xd

    invoke-virtual {v0, v1, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0xe

    invoke-virtual {v0, v3, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0xf

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x3c

    const/16 v2, 0x10

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x3e

    const/16 v2, 0x34

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x3d

    const/16 v2, 0x35

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v1, 0x2

    const/16 v2, 0x42

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x44

    const/4 v3, 0x3

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v1, 0x4

    const/16 v3, 0x43

    invoke-virtual {v0, v3, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x67

    const/16 v4, 0x31

    invoke-virtual {v0, v1, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x68

    const/16 v4, 0x32

    invoke-virtual {v0, v1, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x48

    const/4 v4, 0x5

    invoke-virtual {v0, v1, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x49

    const/4 v4, 0x6

    invoke-virtual {v0, v1, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x4a

    const/4 v4, 0x7

    invoke-virtual {v0, v1, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x37

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseIntArray;->append(II)V

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-virtual {v0, v3, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v3, 0x59

    const/16 v4, 0x11

    invoke-virtual {v0, v3, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v3, 0x5a

    const/16 v4, 0x12

    invoke-virtual {v0, v3, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v3, 0x47

    const/16 v4, 0x13

    invoke-virtual {v0, v3, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v3, 0x46

    const/16 v4, 0x14

    invoke-virtual {v0, v3, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v3, 0x6c

    const/16 v4, 0x15

    invoke-virtual {v0, v3, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v3, 0x6f

    const/16 v4, 0x16

    invoke-virtual {v0, v3, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v3, 0x6d

    const/16 v4, 0x17

    invoke-virtual {v0, v3, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v3, 0x6a

    const/16 v4, 0x18

    invoke-virtual {v0, v3, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v3, 0x6e

    const/16 v4, 0x19

    invoke-virtual {v0, v3, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v3, 0x6b

    const/16 v4, 0x1a

    invoke-virtual {v0, v3, v4}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v3, 0x69

    invoke-virtual {v0, v3, v1}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x70

    const/16 v3, 0x36

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x50

    const/16 v3, 0x1d

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x5f

    const/16 v3, 0x1e

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x45

    const/16 v3, 0x2c

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x52

    const/16 v3, 0x2d

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x61

    const/16 v3, 0x2e

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x51

    const/16 v3, 0x2f

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x60

    const/16 v3, 0x30

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x3a

    const/16 v3, 0x1b

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x39

    const/16 v3, 0x1c

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x63

    const/16 v3, 0x1f

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x4c

    const/16 v3, 0x20

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x65

    const/16 v3, 0x21

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x64

    const/16 v3, 0x22

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x66

    const/16 v3, 0x23

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x4e

    const/16 v3, 0x24

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x4d

    const/16 v3, 0x25

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x4f

    const/16 v3, 0x26

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x53

    const/16 v3, 0x27

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x5c

    const/16 v3, 0x28

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x56

    const/16 v3, 0x29

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x3f

    const/16 v3, 0x2a

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x3b

    const/16 v3, 0x2b

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x5b

    const/16 v3, 0x33

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseIntArray;->append(II)V

    const/16 v1, 0x72

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    return-void
.end method

###### Class androidx.constraintlayout.widget.ConstraintLayout.b (androidx.constraintlayout.widget.ConstraintLayout$b)
.class public final Landroidx/constraintlayout/widget/ConstraintLayout$b;
.super Ljava/lang/Object;

# interfaces
.implements Lb0/b$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field public final a:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public b:I

.field public c:I

.field public d:I

.field public e:I

.field public f:I

.field public g:I

.field public final synthetic h:Landroidx/constraintlayout/widget/ConstraintLayout;


# direct methods
.method public constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/ConstraintLayout;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout$b;->h:Landroidx/constraintlayout/widget/ConstraintLayout;

    iput-object p2, p0, Landroidx/constraintlayout/widget/ConstraintLayout$b;->a:Landroidx/constraintlayout/widget/ConstraintLayout;

    return-void
.end method

.method public static a(III)Z
    .registers 5

    if-ne p0, p1, :cond_3

    goto :goto_1b

    :cond_3
    invoke-static {p0}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p0

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    const/high16 v1, 0x40000000    # 2.0f

    if-ne v0, v1, :cond_1d

    const/high16 v0, -0x80000000

    if-eq p0, v0, :cond_19

    if-nez p0, :cond_1d

    :cond_19
    if-ne p2, p1, :cond_1d

    :goto_1b
    const/4 p0, 0x1

    return p0

    :cond_1d
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public final b(La0/h;Lb0/b$a;)V
    .registers 20
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "WrongCall"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    if-nez v1, :cond_a

    goto/16 :goto_1d0

    :cond_a
    iget-object v3, v1, La0/h;->L:La0/e;

    iget-object v4, v1, La0/h;->J:La0/e;

    iget v5, v1, La0/h;->i0:I

    const/16 v6, 0x8

    const/4 v7, 0x0

    if-ne v5, v6, :cond_20

    iget-boolean v5, v1, La0/h;->F:Z

    if-nez v5, :cond_20

    iput v7, v2, Lb0/b$a;->e:I

    iput v7, v2, Lb0/b$a;->f:I

    iput v7, v2, Lb0/b$a;->g:I

    return-void

    :cond_20
    iget-object v5, v1, La0/h;->V:La0/h;

    if-nez v5, :cond_26

    goto/16 :goto_1d0

    :cond_26
    sget-object v5, Landroidx/constraintlayout/widget/ConstraintLayout;->p:Landroidx/constraintlayout/widget/c;

    iget-object v5, v2, Lb0/b$a;->a:La0/h$a;

    iget-object v6, v2, Lb0/b$a;->b:La0/h$a;

    iget v8, v2, Lb0/b$a;->c:I

    iget v9, v2, Lb0/b$a;->d:I

    iget v10, v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;->b:I

    iget v11, v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;->c:I

    add-int/2addr v10, v11

    iget v11, v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;->d:I

    iget-object v12, v1, La0/h;->h0:Landroid/view/View;

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v13

    const/4 v14, 0x3

    const/4 v7, 0x2

    const/4 v15, 0x1

    if-eqz v13, :cond_a8

    if-eq v13, v15, :cond_9e

    if-eq v13, v7, :cond_5e

    if-eq v13, v14, :cond_4a

    const/4 v8, 0x0

    goto :goto_ae

    :cond_4a
    iget v8, v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;->f:I

    if-eqz v4, :cond_51

    iget v13, v4, La0/e;->g:I

    goto :goto_52

    :cond_51
    const/4 v13, 0x0

    :goto_52
    if-eqz v3, :cond_57

    iget v14, v3, La0/e;->g:I

    add-int/2addr v13, v14

    :cond_57
    add-int/2addr v11, v13

    const/4 v13, -0x1

    invoke-static {v8, v11, v13}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I

    move-result v8

    goto :goto_ae

    :cond_5e
    iget v8, v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;->f:I

    const/4 v13, -0x2

    invoke-static {v8, v11, v13}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I

    move-result v8

    iget v11, v1, La0/h;->r:I

    if-ne v11, v15, :cond_6b

    const/4 v11, 0x1

    goto :goto_6c

    :cond_6b
    const/4 v11, 0x0

    :goto_6c
    iget v13, v2, Lb0/b$a;->j:I

    if-eq v13, v15, :cond_72

    if-ne v13, v7, :cond_ae

    :cond_72
    invoke-virtual {v12}, Landroid/view/View;->getMeasuredHeight()I

    move-result v13

    invoke-virtual {v1}, La0/h;->k()I

    move-result v14

    if-ne v13, v14, :cond_7e

    const/4 v13, 0x1

    goto :goto_7f

    :cond_7e
    const/4 v13, 0x0

    :goto_7f
    iget v14, v2, Lb0/b$a;->j:I

    if-eq v14, v7, :cond_93

    if-eqz v11, :cond_93

    if-eqz v11, :cond_89

    if-nez v13, :cond_93

    :cond_89
    instance-of v11, v12, Landroidx/constraintlayout/widget/Placeholder;

    if-nez v11, :cond_93

    invoke-virtual {v1}, La0/h;->A()Z

    move-result v11

    if-eqz v11, :cond_ae

    :cond_93
    invoke-virtual {v1}, La0/h;->q()I

    move-result v8

    const/high16 v13, 0x40000000    # 2.0f

    invoke-static {v8, v13}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v8

    goto :goto_ae

    :cond_9e
    const/high16 v13, 0x40000000    # 2.0f

    iget v8, v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;->f:I

    const/4 v14, -0x2

    invoke-static {v8, v11, v14}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I

    move-result v8

    goto :goto_ae

    :cond_a8
    const/high16 v13, 0x40000000    # 2.0f

    invoke-static {v8, v13}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v8

    :cond_ae
    :goto_ae
    invoke-virtual {v6}, Ljava/lang/Enum;->ordinal()I

    move-result v11

    if-eqz v11, :cond_120

    if-eq v11, v15, :cond_116

    if-eq v11, v7, :cond_d6

    const/4 v9, 0x3

    if-eq v11, v9, :cond_be

    const/4 v3, 0x0

    goto/16 :goto_126

    :cond_be
    iget v9, v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;->g:I

    if-eqz v4, :cond_c7

    iget-object v4, v1, La0/h;->K:La0/e;

    iget v4, v4, La0/e;->g:I

    goto :goto_c8

    :cond_c7
    const/4 v4, 0x0

    :goto_c8
    if-eqz v3, :cond_cf

    iget-object v3, v1, La0/h;->M:La0/e;

    iget v3, v3, La0/e;->g:I

    add-int/2addr v4, v3

    :cond_cf
    add-int/2addr v10, v4

    const/4 v13, -0x1

    invoke-static {v9, v10, v13}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I

    move-result v3

    goto :goto_126

    :cond_d6
    iget v3, v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;->g:I

    const/4 v13, -0x2

    invoke-static {v3, v10, v13}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I

    move-result v3

    iget v4, v1, La0/h;->s:I

    if-ne v4, v15, :cond_e3

    const/4 v4, 0x1

    goto :goto_e4

    :cond_e3
    const/4 v4, 0x0

    :goto_e4
    iget v9, v2, Lb0/b$a;->j:I

    if-eq v9, v15, :cond_ea

    if-ne v9, v7, :cond_126

    :cond_ea
    invoke-virtual {v12}, Landroid/view/View;->getMeasuredWidth()I

    move-result v9

    invoke-virtual {v1}, La0/h;->q()I

    move-result v10

    if-ne v9, v10, :cond_f6

    const/4 v9, 0x1

    goto :goto_f7

    :cond_f6
    const/4 v9, 0x0

    :goto_f7
    iget v10, v2, Lb0/b$a;->j:I

    if-eq v10, v7, :cond_10b

    if-eqz v4, :cond_10b

    if-eqz v4, :cond_101

    if-nez v9, :cond_10b

    :cond_101
    instance-of v4, v12, Landroidx/constraintlayout/widget/Placeholder;

    if-nez v4, :cond_10b

    invoke-virtual {v1}, La0/h;->B()Z

    move-result v4

    if-eqz v4, :cond_126

    :cond_10b
    invoke-virtual {v1}, La0/h;->k()I

    move-result v3

    const/high16 v13, 0x40000000    # 2.0f

    invoke-static {v3, v13}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    goto :goto_126

    :cond_116
    const/high16 v13, 0x40000000    # 2.0f

    iget v3, v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;->g:I

    const/4 v14, -0x2

    invoke-static {v3, v10, v14}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I

    move-result v3

    goto :goto_126

    :cond_120
    const/high16 v13, 0x40000000    # 2.0f

    invoke-static {v9, v13}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    :cond_126
    :goto_126
    iget-object v4, v1, La0/h;->V:La0/h;

    check-cast v4, La0/i;

    iget-object v9, v0, Landroidx/constraintlayout/widget/ConstraintLayout$b;->h:Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz v4, :cond_197

    iget v10, v9, Landroidx/constraintlayout/widget/ConstraintLayout;->i:I

    const/16 v11, 0x100

    invoke-static {v10, v11}, La0/m;->b(II)Z

    move-result v10

    if-eqz v10, :cond_197

    invoke-virtual {v12}, Landroid/view/View;->getMeasuredWidth()I

    move-result v10

    invoke-virtual {v1}, La0/h;->q()I

    move-result v11

    if-ne v10, v11, :cond_197

    invoke-virtual {v12}, Landroid/view/View;->getMeasuredWidth()I

    move-result v10

    invoke-virtual {v4}, La0/h;->q()I

    move-result v11

    if-ge v10, v11, :cond_197

    invoke-virtual {v12}, Landroid/view/View;->getMeasuredHeight()I

    move-result v10

    invoke-virtual {v1}, La0/h;->k()I

    move-result v11

    if-ne v10, v11, :cond_197

    invoke-virtual {v12}, Landroid/view/View;->getMeasuredHeight()I

    move-result v10

    invoke-virtual {v4}, La0/h;->k()I

    move-result v4

    if-ge v10, v4, :cond_197

    invoke-virtual {v12}, Landroid/view/View;->getBaseline()I

    move-result v4

    iget v10, v1, La0/h;->c0:I

    if-ne v4, v10, :cond_197

    invoke-virtual {v1}, La0/h;->z()Z

    move-result v4

    if-nez v4, :cond_197

    iget v4, v1, La0/h;->H:I

    invoke-virtual {v1}, La0/h;->q()I

    move-result v10

    invoke-static {v4, v8, v10}, Landroidx/constraintlayout/widget/ConstraintLayout$b;->a(III)Z

    move-result v4

    if-eqz v4, :cond_197

    iget v4, v1, La0/h;->I:I

    invoke-virtual {v1}, La0/h;->k()I

    move-result v10

    invoke-static {v4, v3, v10}, Landroidx/constraintlayout/widget/ConstraintLayout$b;->a(III)Z

    move-result v4

    if-eqz v4, :cond_197

    invoke-virtual {v1}, La0/h;->q()I

    move-result v3

    iput v3, v2, Lb0/b$a;->e:I

    invoke-virtual {v1}, La0/h;->k()I

    move-result v3

    iput v3, v2, Lb0/b$a;->f:I

    iget v1, v1, La0/h;->c0:I

    iput v1, v2, Lb0/b$a;->g:I

    return-void

    :cond_197
    sget-object v4, La0/h$a;->c:La0/h$a;

    if-ne v5, v4, :cond_19d

    const/4 v10, 0x1

    goto :goto_19e

    :cond_19d
    const/4 v10, 0x0

    :goto_19e
    if-ne v6, v4, :cond_1a2

    const/4 v4, 0x1

    goto :goto_1a3

    :cond_1a2
    const/4 v4, 0x0

    :goto_1a3
    sget-object v11, La0/h$a;->a:La0/h$a;

    sget-object v13, La0/h$a;->d:La0/h$a;

    if-eq v6, v13, :cond_1ae

    if-ne v6, v11, :cond_1ac

    goto :goto_1ae

    :cond_1ac
    const/4 v6, 0x0

    goto :goto_1af

    :cond_1ae
    :goto_1ae
    const/4 v6, 0x1

    :goto_1af
    if-eq v5, v13, :cond_1b6

    if-ne v5, v11, :cond_1b4

    goto :goto_1b6

    :cond_1b4
    const/4 v5, 0x0

    goto :goto_1b7

    :cond_1b6
    :goto_1b6
    const/4 v5, 0x1

    :goto_1b7
    const/4 v11, 0x0

    if-eqz v10, :cond_1c2

    iget v13, v1, La0/h;->Y:F

    cmpl-float v13, v13, v11

    if-lez v13, :cond_1c2

    const/4 v13, 0x1

    goto :goto_1c3

    :cond_1c2
    const/4 v13, 0x0

    :goto_1c3
    if-eqz v4, :cond_1cd

    iget v14, v1, La0/h;->Y:F

    cmpl-float v11, v14, v11

    if-lez v11, :cond_1cd

    const/4 v11, 0x1

    goto :goto_1ce

    :cond_1cd
    const/4 v11, 0x0

    :goto_1ce
    if-nez v12, :cond_1d1

    :goto_1d0
    return-void

    :cond_1d1
    invoke-virtual {v12}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v14

    check-cast v14, Landroidx/constraintlayout/widget/ConstraintLayout$a;

    iget v0, v2, Lb0/b$a;->j:I

    if-eq v0, v15, :cond_1f1

    if-eq v0, v7, :cond_1f1

    if-eqz v10, :cond_1f1

    iget v0, v1, La0/h;->r:I

    if-nez v0, :cond_1f1

    if-eqz v4, :cond_1f1

    iget v0, v1, La0/h;->s:I

    if-eqz v0, :cond_1ea

    goto :goto_1f1

    :cond_1ea
    const/4 v0, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v13, -0x1

    const/4 v15, 0x0

    goto/16 :goto_296

    :cond_1f1
    :goto_1f1
    instance-of v0, v12, Landroidx/constraintlayout/widget/VirtualLayout;

    if-eqz v0, :cond_203

    instance-of v0, v1, La0/o;

    if-eqz v0, :cond_203

    move-object v0, v1

    check-cast v0, La0/o;

    move-object v4, v12

    check-cast v4, Landroidx/constraintlayout/widget/VirtualLayout;

    invoke-virtual {v4, v0, v8, v3}, Landroidx/constraintlayout/widget/VirtualLayout;->n(La0/o;II)V

    goto :goto_206

    :cond_203
    invoke-virtual {v12, v8, v3}, Landroid/view/View;->measure(II)V

    :goto_206
    iput v8, v1, La0/h;->H:I

    iput v3, v1, La0/h;->I:I

    const/4 v0, 0x0

    iput-boolean v0, v1, La0/h;->g:Z

    invoke-virtual {v12}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    invoke-virtual {v12}, Landroid/view/View;->getMeasuredHeight()I

    move-result v4

    invoke-virtual {v12}, Landroid/view/View;->getBaseline()I

    move-result v7

    iget v10, v1, La0/h;->u:I

    if-lez v10, :cond_222

    invoke-static {v10, v0}, Ljava/lang/Math;->max(II)I

    move-result v10

    goto :goto_223

    :cond_222
    move v10, v0

    :goto_223
    iget v15, v1, La0/h;->v:I

    if-lez v15, :cond_22b

    invoke-static {v15, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    :cond_22b
    iget v15, v1, La0/h;->x:I

    if-lez v15, :cond_236

    invoke-static {v15, v4}, Ljava/lang/Math;->max(II)I

    move-result v15

    :goto_233
    move/from16 v16, v3

    goto :goto_238

    :cond_236
    move v15, v4

    goto :goto_233

    :goto_238
    iget v3, v1, La0/h;->y:I

    if-lez v3, :cond_240

    invoke-static {v3, v15}, Ljava/lang/Math;->min(II)I

    move-result v15

    :cond_240
    iget v3, v9, Landroidx/constraintlayout/widget/ConstraintLayout;->i:I

    const/4 v9, 0x1

    invoke-static {v3, v9}, La0/m;->b(II)Z

    move-result v3

    if-nez v3, :cond_263

    const/high16 v3, 0x3f000000    # 0.5f

    if-eqz v13, :cond_258

    if-eqz v6, :cond_258

    iget v5, v1, La0/h;->Y:F

    int-to-float v6, v15

    mul-float v6, v6, v5

    add-float/2addr v6, v3

    float-to-int v3, v6

    move v10, v3

    goto :goto_263

    :cond_258
    if-eqz v11, :cond_263

    if-eqz v5, :cond_263

    iget v5, v1, La0/h;->Y:F

    int-to-float v6, v10

    div-float/2addr v6, v5

    add-float/2addr v6, v3

    float-to-int v3, v6

    move v15, v3

    :cond_263
    :goto_263
    if-ne v0, v10, :cond_26d

    if-eq v4, v15, :cond_268

    goto :goto_26d

    :cond_268
    move v5, v7

    move v3, v10

    const/4 v0, 0x0

    :goto_26b
    const/4 v13, -0x1

    goto :goto_296

    :cond_26d
    :goto_26d
    const/high16 v13, 0x40000000    # 2.0f

    if-eq v0, v10, :cond_275

    invoke-static {v10, v13}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v8

    :cond_275
    if-eq v4, v15, :cond_27c

    invoke-static {v15, v13}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    goto :goto_27e

    :cond_27c
    move/from16 v3, v16

    :goto_27e
    invoke-virtual {v12, v8, v3}, Landroid/view/View;->measure(II)V

    iput v8, v1, La0/h;->H:I

    iput v3, v1, La0/h;->I:I

    const/4 v0, 0x0

    iput-boolean v0, v1, La0/h;->g:Z

    invoke-virtual {v12}, Landroid/view/View;->getMeasuredWidth()I

    move-result v3

    invoke-virtual {v12}, Landroid/view/View;->getMeasuredHeight()I

    move-result v4

    invoke-virtual {v12}, Landroid/view/View;->getBaseline()I

    move-result v5

    move v15, v4

    goto :goto_26b

    :goto_296
    if-eq v5, v13, :cond_29a

    const/4 v4, 0x1

    goto :goto_29b

    :cond_29a
    const/4 v4, 0x0

    :goto_29b
    iget v6, v2, Lb0/b$a;->c:I

    if-ne v3, v6, :cond_2a6

    iget v6, v2, Lb0/b$a;->d:I

    if-eq v15, v6, :cond_2a4

    goto :goto_2a6

    :cond_2a4
    const/4 v7, 0x0

    goto :goto_2a7

    :cond_2a6
    :goto_2a6
    const/4 v7, 0x1

    :goto_2a7
    iput-boolean v7, v2, Lb0/b$a;->i:Z

    iget-boolean v0, v14, Landroidx/constraintlayout/widget/ConstraintLayout$a;->c0:Z

    if-eqz v0, :cond_2af

    const/4 v9, 0x1

    goto :goto_2b0

    :cond_2af
    move v9, v4

    :goto_2b0
    if-eqz v9, :cond_2bc

    const/4 v13, -0x1

    if-eq v5, v13, :cond_2bc

    iget v0, v1, La0/h;->c0:I

    if-eq v0, v5, :cond_2bc

    const/4 v0, 0x1

    iput-boolean v0, v2, Lb0/b$a;->i:Z

    :cond_2bc
    iput v3, v2, Lb0/b$a;->e:I

    iput v15, v2, Lb0/b$a;->f:I

    iput-boolean v9, v2, Lb0/b$a;->h:Z

    iput v5, v2, Lb0/b$a;->g:I

    return-void
.end method
