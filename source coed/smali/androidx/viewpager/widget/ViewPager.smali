###### Class androidx.viewpager.widget.ViewPager (androidx.viewpager.widget.ViewPager)
.class public Landroidx/viewpager/widget/ViewPager;
.super Landroid/view/ViewGroup;


# static fields
.field public static final y:[I


# instance fields
.field public a:I

.field public b:Lg2/a;

.field public c:I

.field public d:I

.field public e:Landroid/os/Parcelable;

.field public f:I

.field public g:Landroid/graphics/drawable/Drawable;

.field public h:I

.field public i:Z

.field public j:Z

.field public k:Z

.field public l:I

.field public m:Z

.field public n:Z

.field public o:I

.field public p:F

.field public q:F

.field public r:F

.field public s:F

.field public t:I

.field public u:Landroid/view/VelocityTracker;

.field public v:Z

.field public w:Landroidx/viewpager/widget/ViewPager$f;

.field public x:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const v0, 0x10100b3

    filled-new-array {v0}, [I

    move-result-object v0

    sput-object v0, Landroidx/viewpager/widget/ViewPager;->y:[I

    return-void
.end method

.method public static b(Landroid/view/View;ZIII)Z
    .registers 14

    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x1

    if-eqz v0, :cond_4b

    move-object v0, p0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v3

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    sub-int/2addr v4, v1

    :goto_15
    if-ltz v4, :cond_4b

    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    add-int v6, p3, v2

    invoke-virtual {v5}, Landroid/view/View;->getLeft()I

    move-result v7

    if-lt v6, v7, :cond_48

    invoke-virtual {v5}, Landroid/view/View;->getRight()I

    move-result v7

    if-ge v6, v7, :cond_48

    add-int v7, p4, v3

    invoke-virtual {v5}, Landroid/view/View;->getTop()I

    move-result v8

    if-lt v7, v8, :cond_48

    invoke-virtual {v5}, Landroid/view/View;->getBottom()I

    move-result v8

    if-ge v7, v8, :cond_48

    invoke-virtual {v5}, Landroid/view/View;->getLeft()I

    move-result v8

    sub-int/2addr v6, v8

    invoke-virtual {v5}, Landroid/view/View;->getTop()I

    move-result v8

    sub-int/2addr v7, v8

    invoke-static {v5, v1, p2, v6, v7}, Landroidx/viewpager/widget/ViewPager;->b(Landroid/view/View;ZIII)Z

    move-result v5

    if-eqz v5, :cond_48

    goto :goto_54

    :cond_48
    add-int/lit8 v4, v4, -0x1

    goto :goto_15

    :cond_4b
    if-eqz p1, :cond_55

    neg-int p1, p2

    invoke-virtual {p0, p1}, Landroid/view/View;->canScrollHorizontally(I)Z

    move-result p0

    if-eqz p0, :cond_55

    :goto_54
    return v1

    :cond_55
    const/4 p0, 0x0

    return p0
.end method

.method private getClientWidth()I
    .registers 3

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method private setScrollingCacheEnabled(Z)V
    .registers 3

    iget-boolean v0, p0, Landroidx/viewpager/widget/ViewPager;->j:Z

    if-eq v0, p1, :cond_6

    iput-boolean p1, p0, Landroidx/viewpager/widget/ViewPager;->j:Z

    :cond_6
    return-void
.end method


# virtual methods
.method public final a(I)Z
    .registers 8

    invoke-virtual {p0}, Landroid/view/View;->findFocus()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    if-ne v0, p0, :cond_9

    :goto_7
    move-object v0, v1

    goto :goto_60

    :cond_9
    if-eqz v0, :cond_60

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    :goto_f
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_1b

    if-ne v2, p0, :cond_16

    goto :goto_60

    :cond_16
    invoke-interface {v2}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    goto :goto_f

    :cond_1b
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    :goto_2f
    instance-of v3, v0, Landroid/view/ViewGroup;

    if-eqz v3, :cond_48

    const-string v3, " => "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    goto :goto_2f

    :cond_48
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "arrowScroll tried to find focus based on non-child current focused view "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "ViewPager"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7

    :cond_60
    :goto_60
    invoke-static {}, Landroid/view/FocusFinder;->getInstance()Landroid/view/FocusFinder;

    move-result-object v1

    invoke-virtual {v1, p0, v0, p1}, Landroid/view/FocusFinder;->findNextFocus(Landroid/view/ViewGroup;Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/16 v4, 0x42

    const/16 v5, 0x11

    if-eqz v1, :cond_b1

    if-eq v1, v0, :cond_b1

    if-ne p1, v5, :cond_95

    invoke-virtual {p0, v1}, Landroidx/viewpager/widget/ViewPager;->c(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Rect;->left:I

    invoke-virtual {p0, v0}, Landroidx/viewpager/widget/ViewPager;->c(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v5

    iget v5, v5, Landroid/graphics/Rect;->left:I

    if-eqz v0, :cond_8f

    if-lt v4, v5, :cond_8f

    iget v0, p0, Landroidx/viewpager/widget/ViewPager;->c:I

    if-lez v0, :cond_cb

    sub-int/2addr v0, v2

    iput-boolean v3, p0, Landroidx/viewpager/widget/ViewPager;->k:Z

    invoke-virtual {p0, v0, v3}, Landroidx/viewpager/widget/ViewPager;->g(IZ)V

    goto :goto_cc

    :cond_8f
    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z

    move-result v0

    :goto_93
    move v3, v0

    goto :goto_cd

    :cond_95
    if-ne p1, v4, :cond_cd

    invoke-virtual {p0, v1}, Landroidx/viewpager/widget/ViewPager;->c(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Rect;->left:I

    invoke-virtual {p0, v0}, Landroidx/viewpager/widget/ViewPager;->c(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Rect;->left:I

    if-eqz v0, :cond_ac

    if-gt v2, v3, :cond_ac

    invoke-virtual {p0}, Landroidx/viewpager/widget/ViewPager;->e()Z

    move-result v0

    goto :goto_93

    :cond_ac
    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z

    move-result v0

    goto :goto_93

    :cond_b1
    if-eq p1, v5, :cond_c0

    if-ne p1, v2, :cond_b6

    goto :goto_c0

    :cond_b6
    if-eq p1, v4, :cond_bb

    const/4 v0, 0x2

    if-ne p1, v0, :cond_cd

    :cond_bb
    invoke-virtual {p0}, Landroidx/viewpager/widget/ViewPager;->e()Z

    move-result v3

    goto :goto_cd

    :cond_c0
    :goto_c0
    iget v0, p0, Landroidx/viewpager/widget/ViewPager;->c:I

    if-lez v0, :cond_cb

    sub-int/2addr v0, v2

    iput-boolean v3, p0, Landroidx/viewpager/widget/ViewPager;->k:Z

    invoke-virtual {p0, v0, v3}, Landroidx/viewpager/widget/ViewPager;->g(IZ)V

    goto :goto_cc

    :cond_cb
    const/4 v2, 0x0

    :goto_cc
    move v3, v2

    :cond_cd
    :goto_cd
    if-eqz v3, :cond_d6

    invoke-static {p1}, Landroid/view/SoundEffectConstants;->getContantForFocusDirection(I)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/view/View;->playSoundEffect(I)V

    :cond_d6
    return v3
.end method

.method public final addFocusables(Ljava/util/ArrayList;II)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;II)V"
        }
    .end annotation

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getDescendantFocusability()I

    move-result v0

    const/high16 v1, 0x60000

    if-eq v0, v1, :cond_22

    const/4 v1, 0x0

    :goto_d
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_22

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-eqz v2, :cond_20

    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_20
    const/4 p1, 0x0

    throw p1

    :cond_22
    const/high16 v1, 0x40000

    if-ne v0, v1, :cond_2c

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ne p2, v0, :cond_43

    :cond_2c
    invoke-virtual {p0}, Landroid/view/View;->isFocusable()Z

    move-result p2

    if-nez p2, :cond_33

    goto :goto_43

    :cond_33
    const/4 p2, 0x1

    and-int/2addr p3, p2

    if-ne p3, p2, :cond_44

    invoke-virtual {p0}, Landroid/view/View;->isInTouchMode()Z

    move-result p2

    if-eqz p2, :cond_44

    invoke-virtual {p0}, Landroid/view/View;->isFocusableInTouchMode()Z

    move-result p2

    if-nez p2, :cond_44

    :cond_43
    :goto_43
    return-void

    :cond_44
    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final addTouchables(Ljava/util/ArrayList;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    const/4 p1, 0x0

    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge p1, v0, :cond_16

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_14

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_14
    const/4 p1, 0x0

    throw p1

    :cond_16
    return-void
.end method

.method public final addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .registers 8

    invoke-virtual {p0, p3}, Landroidx/viewpager/widget/ViewPager;->checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z

    move-result v0

    if-nez v0, :cond_b

    new-instance p3, Landroidx/viewpager/widget/ViewPager$d;

    invoke-direct {p3}, Landroidx/viewpager/widget/ViewPager$d;-><init>()V

    :cond_b
    move-object v0, p3

    check-cast v0, Landroidx/viewpager/widget/ViewPager$d;

    iget-boolean v1, v0, Landroidx/viewpager/widget/ViewPager$d;->a:Z

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Landroidx/viewpager/widget/ViewPager$b;

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v2

    if-eqz v2, :cond_1e

    const/4 v2, 0x1

    goto :goto_1f

    :cond_1e
    const/4 v2, 0x0

    :goto_1f
    or-int/2addr v1, v2

    iput-boolean v1, v0, Landroidx/viewpager/widget/ViewPager$d;->a:Z

    iget-boolean v0, p0, Landroidx/viewpager/widget/ViewPager;->i:Z

    if-eqz v0, :cond_34

    if-nez v1, :cond_2c

    invoke-virtual {p0, p1, p2, p3}, Landroid/view/ViewGroup;->addViewInLayout(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)Z

    return-void

    :cond_2c
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Cannot add pager decor view during layout"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_34
    invoke-super {p0, p1, p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public final c(Landroid/view/View;)Landroid/graphics/Rect;
    .registers 5

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    if-nez p1, :cond_c

    const/4 p1, 0x0

    invoke-virtual {v0, p1, p1, p1, p1}, Landroid/graphics/Rect;->set(IIII)V

    return-object v0

    :cond_c
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v1

    iput v1, v0, Landroid/graphics/Rect;->left:I

    invoke-virtual {p1}, Landroid/view/View;->getRight()I

    move-result v1

    iput v1, v0, Landroid/graphics/Rect;->right:I

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v1

    iput v1, v0, Landroid/graphics/Rect;->top:I

    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result v1

    iput v1, v0, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    :goto_28
    instance-of v1, p1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_59

    if-eq p1, p0, :cond_59

    check-cast p1, Landroid/view/ViewGroup;

    iget v1, v0, Landroid/graphics/Rect;->left:I

    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v2

    add-int/2addr v2, v1

    iput v2, v0, Landroid/graphics/Rect;->left:I

    iget v1, v0, Landroid/graphics/Rect;->right:I

    invoke-virtual {p1}, Landroid/view/View;->getRight()I

    move-result v2

    add-int/2addr v2, v1

    iput v2, v0, Landroid/graphics/Rect;->right:I

    iget v1, v0, Landroid/graphics/Rect;->top:I

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v2

    add-int/2addr v2, v1

    iput v2, v0, Landroid/graphics/Rect;->top:I

    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result v2

    add-int/2addr v2, v1

    iput v2, v0, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    goto :goto_28

    :cond_59
    return-object v0
.end method

.method public final canScrollHorizontally(I)Z
    .registers 7

    iget-object v0, p0, Landroidx/viewpager/widget/ViewPager;->b:Lg2/a;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    invoke-direct {p0}, Landroidx/viewpager/widget/ViewPager;->getClientWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-gez p1, :cond_1a

    int-to-float p1, v0

    mul-float p1, p1, v4

    float-to-int p1, p1

    if-le v2, p1, :cond_19

    return v3

    :cond_19
    return v1

    :cond_1a
    if-lez p1, :cond_23

    int-to-float p1, v0

    mul-float p1, p1, v4

    float-to-int p1, p1

    if-ge v2, p1, :cond_23

    return v3

    :cond_23
    return v1
.end method

.method public final checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z
    .registers 3

    instance-of v0, p1, Landroidx/viewpager/widget/ViewPager$d;

    if-eqz v0, :cond_c

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z

    move-result p1

    if-eqz p1, :cond_c

    const/4 p1, 0x1

    return p1

    :cond_c
    const/4 p1, 0x0

    return p1
.end method

.method public final computeScroll()V
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public final d(Landroid/view/MotionEvent;)V
    .registers 5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    iget v2, p0, Landroidx/viewpager/widget/ViewPager;->t:I

    if-ne v1, v2, :cond_24

    if-nez v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    iput v1, p0, Landroidx/viewpager/widget/ViewPager;->p:F

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Landroidx/viewpager/widget/ViewPager;->t:I

    iget-object p1, p0, Landroidx/viewpager/widget/ViewPager;->u:Landroid/view/VelocityTracker;

    if-eqz p1, :cond_24

    invoke-virtual {p1}, Landroid/view/VelocityTracker;->clear()V

    :cond_24
    return-void
.end method

.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .registers 7

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_66

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_61

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v3, 0x15

    const/4 v4, 0x2

    if-eq v0, v3, :cond_48

    const/16 v3, 0x16

    if-eq v0, v3, :cond_36

    const/16 v3, 0x3d

    if-eq v0, v3, :cond_20

    goto :goto_61

    :cond_20
    invoke-virtual {p1}, Landroid/view/KeyEvent;->hasNoModifiers()Z

    move-result v0

    if-eqz v0, :cond_2b

    invoke-virtual {p0, v4}, Landroidx/viewpager/widget/ViewPager;->a(I)Z

    move-result p1

    goto :goto_62

    :cond_2b
    invoke-virtual {p1, v1}, Landroid/view/KeyEvent;->hasModifiers(I)Z

    move-result p1

    if-eqz p1, :cond_61

    invoke-virtual {p0, v1}, Landroidx/viewpager/widget/ViewPager;->a(I)Z

    move-result p1

    goto :goto_62

    :cond_36
    invoke-virtual {p1, v4}, Landroid/view/KeyEvent;->hasModifiers(I)Z

    move-result p1

    if-eqz p1, :cond_41

    invoke-virtual {p0}, Landroidx/viewpager/widget/ViewPager;->e()Z

    move-result p1

    goto :goto_62

    :cond_41
    const/16 p1, 0x42

    invoke-virtual {p0, p1}, Landroidx/viewpager/widget/ViewPager;->a(I)Z

    move-result p1

    goto :goto_62

    :cond_48
    invoke-virtual {p1, v4}, Landroid/view/KeyEvent;->hasModifiers(I)Z

    move-result p1

    if-eqz p1, :cond_5a

    iget p1, p0, Landroidx/viewpager/widget/ViewPager;->c:I

    if-lez p1, :cond_61

    sub-int/2addr p1, v1

    iput-boolean v2, p0, Landroidx/viewpager/widget/ViewPager;->k:Z

    invoke-virtual {p0, p1, v2}, Landroidx/viewpager/widget/ViewPager;->g(IZ)V

    const/4 p1, 0x1

    goto :goto_62

    :cond_5a
    const/16 p1, 0x11

    invoke-virtual {p0, p1}, Landroidx/viewpager/widget/ViewPager;->a(I)Z

    move-result p1

    goto :goto_62

    :cond_61
    :goto_61
    const/4 p1, 0x0

    :goto_62
    if-eqz p1, :cond_65

    goto :goto_66

    :cond_65
    return v2

    :cond_66
    :goto_66
    return v1
.end method

.method public final dispatchPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z
    .registers 5

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v0

    const/16 v1, 0x1000

    if-ne v0, v1, :cond_d

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z

    move-result p1

    return p1

    :cond_d
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_13
    if-ge v1, p1, :cond_24

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-eqz v2, :cond_22

    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    :cond_22
    const/4 p1, 0x0

    throw p1

    :cond_24
    return v0
.end method

.method public final draw(Landroid/graphics/Canvas;)V
    .registers 4

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Landroid/view/View;->getOverScrollMode()I

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_19

    const/4 v1, 0x1

    if-ne p1, v1, :cond_18

    iget-object p1, p0, Landroidx/viewpager/widget/ViewPager;->b:Lg2/a;

    if-eqz p1, :cond_18

    invoke-virtual {p1}, Lg2/a;->a()I

    move-result p1

    if-le p1, v1, :cond_18

    goto :goto_19

    :cond_18
    throw v0

    :cond_19
    :goto_19
    throw v0
.end method

.method public final drawableStateChanged()V
    .registers 3

    invoke-super {p0}, Landroid/view/ViewGroup;->drawableStateChanged()V

    iget-object v0, p0, Landroidx/viewpager/widget/ViewPager;->g:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    move-result v1

    if-eqz v1, :cond_14

    invoke-virtual {p0}, Landroid/view/View;->getDrawableState()[I

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    :cond_14
    return-void
.end method

.method public final e()Z
    .registers 5

    iget-object v0, p0, Landroidx/viewpager/widget/ViewPager;->b:Lg2/a;

    const/4 v1, 0x0

    if-eqz v0, :cond_18

    iget v2, p0, Landroidx/viewpager/widget/ViewPager;->c:I

    invoke-virtual {v0}, Lg2/a;->a()I

    move-result v0

    const/4 v3, 0x1

    sub-int/2addr v0, v3

    if-ge v2, v0, :cond_18

    iget v0, p0, Landroidx/viewpager/widget/ViewPager;->c:I

    add-int/2addr v0, v3

    iput-boolean v1, p0, Landroidx/viewpager/widget/ViewPager;->k:Z

    invoke-virtual {p0, v0, v1}, Landroidx/viewpager/widget/ViewPager;->g(IZ)V

    return v3

    :cond_18
    return v1
.end method

.method public final f(I)V
    .registers 6

    iget v0, p0, Landroidx/viewpager/widget/ViewPager;->c:I

    const/4 v1, 0x0

    if-ne v0, p1, :cond_8c

    iget-object p1, p0, Landroidx/viewpager/widget/ViewPager;->b:Lg2/a;

    if-nez p1, :cond_a

    goto :goto_15

    :cond_a
    iget-boolean p1, p0, Landroidx/viewpager/widget/ViewPager;->k:Z

    if-eqz p1, :cond_f

    goto :goto_15

    :cond_f
    invoke-virtual {p0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    if-nez p1, :cond_16

    :goto_15
    return-void

    :cond_16
    iget-object p1, p0, Landroidx/viewpager/widget/ViewPager;->b:Lg2/a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, Landroidx/viewpager/widget/ViewPager;->l:I

    iget v0, p0, Landroidx/viewpager/widget/ViewPager;->c:I

    sub-int/2addr v0, p1

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    iget-object v0, p0, Landroidx/viewpager/widget/ViewPager;->b:Lg2/a;

    invoke-virtual {v0}, Lg2/a;->a()I

    move-result v0

    add-int/lit8 v2, v0, -0x1

    iget v3, p0, Landroidx/viewpager/widget/ViewPager;->c:I

    add-int/2addr v3, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    iget p1, p0, Landroidx/viewpager/widget/ViewPager;->a:I

    if-eq v0, p1, :cond_8b

    :try_start_36
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p1
    :try_end_42
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_36 .. :try_end_42} :catch_43

    goto :goto_4b

    :catch_43
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    :goto_4b
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "The application\'s PagerAdapter changed the adapter\'s contents without calling PagerAdapter#notifyDataSetChanged! Expected adapter item count: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Landroidx/viewpager/widget/ViewPager;->a:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", found: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " Pager id: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " Pager class: "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " Problematic adapter: "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Landroidx/viewpager/widget/ViewPager;->b:Lg2/a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_8b
    throw v1

    :cond_8c
    throw v1
.end method

.method public final g(IZ)V
    .registers 8

    iget-object v0, p0, Landroidx/viewpager/widget/ViewPager;->b:Lg2/a;

    const/4 v1, 0x0

    if-eqz v0, :cond_52

    invoke-virtual {v0}, Lg2/a;->a()I

    move-result v0

    if-gtz v0, :cond_c

    goto :goto_52

    :cond_c
    const/4 v0, 0x0

    if-nez p2, :cond_15

    iget p2, p0, Landroidx/viewpager/widget/ViewPager;->c:I

    if-eq p2, p1, :cond_14

    goto :goto_15

    :cond_14
    throw v0

    :cond_15
    :goto_15
    const/4 p2, 0x1

    if-gez p1, :cond_1a

    const/4 p1, 0x0

    goto :goto_29

    :cond_1a
    iget-object v2, p0, Landroidx/viewpager/widget/ViewPager;->b:Lg2/a;

    invoke-virtual {v2}, Lg2/a;->a()I

    move-result v2

    if-lt p1, v2, :cond_29

    iget-object p1, p0, Landroidx/viewpager/widget/ViewPager;->b:Lg2/a;

    invoke-virtual {p1}, Lg2/a;->a()I

    move-result p1

    sub-int/2addr p1, p2

    :cond_29
    :goto_29
    iget v2, p0, Landroidx/viewpager/widget/ViewPager;->l:I

    iget v3, p0, Landroidx/viewpager/widget/ViewPager;->c:I

    add-int v4, v3, v2

    if-gt p1, v4, :cond_51

    sub-int v2, v3, v2

    if-lt p1, v2, :cond_51

    if-eq v3, p1, :cond_38

    const/4 v1, 0x1

    :cond_38
    iget-boolean p2, p0, Landroidx/viewpager/widget/ViewPager;->v:Z

    if-eqz p2, :cond_4d

    iput p1, p0, Landroidx/viewpager/widget/ViewPager;->c:I

    if-eqz v1, :cond_49

    iget-object p2, p0, Landroidx/viewpager/widget/ViewPager;->w:Landroidx/viewpager/widget/ViewPager$f;

    if-eqz p2, :cond_47

    invoke-interface {p2, p1}, Landroidx/viewpager/widget/ViewPager$f;->b(I)V

    :cond_47
    const/4 p1, 0x0

    throw p1

    :cond_49
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void

    :cond_4d
    invoke-virtual {p0, p1}, Landroidx/viewpager/widget/ViewPager;->f(I)V

    throw v0

    :cond_51
    throw v0

    :cond_52
    :goto_52
    invoke-direct {p0, v1}, Landroidx/viewpager/widget/ViewPager;->setScrollingCacheEnabled(Z)V

    return-void
.end method

.method public final generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    new-instance v0, Landroidx/viewpager/widget/ViewPager$d;

    invoke-direct {v0}, Landroidx/viewpager/widget/ViewPager$d;-><init>()V

    return-object v0
.end method

.method public final generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 5

    new-instance v0, Landroidx/viewpager/widget/ViewPager$d;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Landroid/view/ViewGroup$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    sget-object v2, Landroidx/viewpager/widget/ViewPager;->y:[I

    invoke-virtual {v1, p1, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 v1, 0x0

    const/16 v2, 0x30

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v1

    iput v1, v0, Landroidx/viewpager/widget/ViewPager$d;->b:I

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-object v0
.end method

.method public final generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .registers 2

    new-instance p1, Landroidx/viewpager/widget/ViewPager$d;

    invoke-direct {p1}, Landroidx/viewpager/widget/ViewPager$d;-><init>()V

    return-object p1
.end method

.method public getAdapter()Lg2/a;
    .registers 2

    iget-object v0, p0, Landroidx/viewpager/widget/ViewPager;->b:Lg2/a;

    return-object v0
.end method

.method public final getChildDrawingOrder(II)I
    .registers 3

    const/4 p1, 0x0

    throw p1
.end method

.method public getCurrentItem()I
    .registers 2

    iget v0, p0, Landroidx/viewpager/widget/ViewPager;->c:I

    return v0
.end method

.method public getOffscreenPageLimit()I
    .registers 2

    iget v0, p0, Landroidx/viewpager/widget/ViewPager;->l:I

    return v0
.end method

.method public getPageMargin()I
    .registers 2

    iget v0, p0, Landroidx/viewpager/widget/ViewPager;->f:I

    return v0
.end method

.method public final onAttachedToWindow()V
    .registers 2

    invoke-super {p0}, Landroid/view/ViewGroup;->onAttachedToWindow()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/viewpager/widget/ViewPager;->v:Z

    return-void
.end method

.method public final onDetachedFromWindow()V
    .registers 2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    invoke-super {p0}, Landroid/view/ViewGroup;->onDetachedFromWindow()V

    return-void
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .registers 2

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onDraw(Landroid/graphics/Canvas;)V

    iget p1, p0, Landroidx/viewpager/widget/ViewPager;->f:I

    if-lez p1, :cond_e

    iget-object p1, p0, Landroidx/viewpager/widget/ViewPager;->g:Landroid/graphics/drawable/Drawable;

    if-nez p1, :cond_c

    goto :goto_e

    :cond_c
    const/4 p1, 0x0

    throw p1

    :cond_e
    :goto_e
    return-void
.end method

.method public final onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 15

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x3

    const/4 v2, -0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-eq v0, v1, :cond_e5

    const/4 v1, 0x1

    if-eq v0, v1, :cond_e5

    if-eqz v0, :cond_1b

    iget-boolean v5, p0, Landroidx/viewpager/widget/ViewPager;->m:Z

    if-eqz v5, :cond_16

    return v1

    :cond_16
    iget-boolean v5, p0, Landroidx/viewpager/widget/ViewPager;->n:Z

    if-eqz v5, :cond_1b

    return v4

    :cond_1b
    if-eqz v0, :cond_cc

    const/4 v5, 0x2

    if-eq v0, v5, :cond_2a

    const/4 v1, 0x6

    if-eq v0, v1, :cond_25

    goto/16 :goto_b1

    :cond_25
    invoke-virtual {p0, p1}, Landroidx/viewpager/widget/ViewPager;->d(Landroid/view/MotionEvent;)V

    goto/16 :goto_b1

    :cond_2a
    iget v0, p0, Landroidx/viewpager/widget/ViewPager;->t:I

    if-ne v0, v2, :cond_30

    goto/16 :goto_b1

    :cond_30
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    iget v5, p0, Landroidx/viewpager/widget/ViewPager;->p:F

    sub-float v5, v2, v5

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v6

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    iget v7, p0, Landroidx/viewpager/widget/ViewPager;->s:F

    sub-float v7, v0, v7

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    const/4 v8, 0x0

    cmpl-float v9, v5, v8

    if-eqz v9, :cond_7d

    iget v10, p0, Landroidx/viewpager/widget/ViewPager;->p:F

    iget v11, p0, Landroidx/viewpager/widget/ViewPager;->o:I

    int-to-float v11, v11

    cmpg-float v11, v10, v11

    if-gez v11, :cond_5c

    if-gtz v9, :cond_7d

    :cond_5c
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v11

    iget v12, p0, Landroidx/viewpager/widget/ViewPager;->o:I

    sub-int/2addr v11, v12

    int-to-float v11, v11

    cmpl-float v10, v10, v11

    if-lez v10, :cond_6d

    cmpg-float v8, v5, v8

    if-gez v8, :cond_6d

    goto :goto_7d

    :cond_6d
    float-to-int v5, v5

    float-to-int v8, v2

    float-to-int v10, v0

    invoke-static {p0, v4, v5, v8, v10}, Landroidx/viewpager/widget/ViewPager;->b(Landroid/view/View;ZIII)Z

    move-result v5

    if-eqz v5, :cond_7d

    iput v2, p0, Landroidx/viewpager/widget/ViewPager;->p:F

    iput v0, p0, Landroidx/viewpager/widget/ViewPager;->q:F

    iput-boolean v1, p0, Landroidx/viewpager/widget/ViewPager;->n:Z

    return v4

    :cond_7d
    :goto_7d
    int-to-float v4, v4

    cmpl-float v5, v6, v4

    if-lez v5, :cond_a7

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float v6, v6, v5

    cmpl-float v5, v6, v7

    if-lez v5, :cond_a7

    iput-boolean v1, p0, Landroidx/viewpager/widget/ViewPager;->m:Z

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    if-eqz v5, :cond_95

    invoke-interface {v5, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_95
    invoke-virtual {p0, v1}, Landroidx/viewpager/widget/ViewPager;->setScrollState(I)V

    iget v5, p0, Landroidx/viewpager/widget/ViewPager;->r:F

    if-lez v9, :cond_9e

    add-float/2addr v5, v4

    goto :goto_9f

    :cond_9e
    sub-float/2addr v5, v4

    :goto_9f
    iput v5, p0, Landroidx/viewpager/widget/ViewPager;->p:F

    iput v0, p0, Landroidx/viewpager/widget/ViewPager;->q:F

    invoke-direct {p0, v1}, Landroidx/viewpager/widget/ViewPager;->setScrollingCacheEnabled(Z)V

    goto :goto_ad

    :cond_a7
    cmpl-float v0, v7, v4

    if-lez v0, :cond_ad

    iput-boolean v1, p0, Landroidx/viewpager/widget/ViewPager;->n:Z

    :cond_ad
    :goto_ad
    iget-boolean v0, p0, Landroidx/viewpager/widget/ViewPager;->m:Z

    if-nez v0, :cond_c3

    :goto_b1
    iget-object v0, p0, Landroidx/viewpager/widget/ViewPager;->u:Landroid/view/VelocityTracker;

    if-nez v0, :cond_bb

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Landroidx/viewpager/widget/ViewPager;->u:Landroid/view/VelocityTracker;

    :cond_bb
    iget-object v0, p0, Landroidx/viewpager/widget/ViewPager;->u:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    iget-boolean p1, p0, Landroidx/viewpager/widget/ViewPager;->m:Z

    return p1

    :cond_c3
    iput v2, p0, Landroidx/viewpager/widget/ViewPager;->p:F

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    invoke-direct {p0}, Landroidx/viewpager/widget/ViewPager;->getClientWidth()I

    throw v3

    :cond_cc
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Landroidx/viewpager/widget/ViewPager;->r:F

    iput v0, p0, Landroidx/viewpager/widget/ViewPager;->p:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Landroidx/viewpager/widget/ViewPager;->s:F

    iput v0, p0, Landroidx/viewpager/widget/ViewPager;->q:F

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Landroidx/viewpager/widget/ViewPager;->t:I

    iput-boolean v4, p0, Landroidx/viewpager/widget/ViewPager;->n:Z

    throw v3

    :cond_e5
    iput v2, p0, Landroidx/viewpager/widget/ViewPager;->t:I

    iput-boolean v4, p0, Landroidx/viewpager/widget/ViewPager;->m:Z

    iput-boolean v4, p0, Landroidx/viewpager/widget/ViewPager;->n:Z

    iget-object p1, p0, Landroidx/viewpager/widget/ViewPager;->u:Landroid/view/VelocityTracker;

    if-eqz p1, :cond_f4

    invoke-virtual {p1}, Landroid/view/VelocityTracker;->recycle()V

    iput-object v3, p0, Landroidx/viewpager/widget/ViewPager;->u:Landroid/view/VelocityTracker;

    :cond_f4
    throw v3
.end method

.method public final onLayout(ZIIII)V
    .registers 23

    move-object/from16 v0, p0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    sub-int v2, p4, p2

    sub-int v3, p5, p3

    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v4

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v5

    invoke-virtual {v0}, Landroid/view/View;->getPaddingRight()I

    move-result v6

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v7

    invoke-virtual {v0}, Landroid/view/View;->getScrollX()I

    move-result v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_20
    const/16 v11, 0x8

    if-ge v10, v1, :cond_b5

    invoke-virtual {v0, v10}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    invoke-virtual {v12}, Landroid/view/View;->getVisibility()I

    move-result v13

    if-eq v13, v11, :cond_b1

    invoke-virtual {v12}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    check-cast v11, Landroidx/viewpager/widget/ViewPager$d;

    iget-boolean v13, v11, Landroidx/viewpager/widget/ViewPager$d;->a:Z

    if-eqz v13, :cond_b1

    iget v11, v11, Landroidx/viewpager/widget/ViewPager$d;->b:I

    and-int/lit8 v13, v11, 0x7

    and-int/lit8 v11, v11, 0x70

    const/4 v14, 0x1

    if-eq v13, v14, :cond_61

    const/4 v14, 0x3

    if-eq v13, v14, :cond_5b

    const/4 v14, 0x5

    if-eq v13, v14, :cond_49

    move v13, v4

    goto :goto_6e

    :cond_49
    sub-int v13, v2, v6

    invoke-virtual {v12}, Landroid/view/View;->getMeasuredWidth()I

    move-result v14

    sub-int/2addr v13, v14

    invoke-virtual {v12}, Landroid/view/View;->getMeasuredWidth()I

    move-result v14

    add-int/2addr v6, v14

    :goto_55
    move/from16 v16, v13

    move v13, v4

    move/from16 v4, v16

    goto :goto_6e

    :cond_5b
    invoke-virtual {v12}, Landroid/view/View;->getMeasuredWidth()I

    move-result v13

    add-int/2addr v13, v4

    goto :goto_6e

    :cond_61
    invoke-virtual {v12}, Landroid/view/View;->getMeasuredWidth()I

    move-result v13

    sub-int v13, v2, v13

    div-int/lit8 v13, v13, 0x2

    invoke-static {v13, v4}, Ljava/lang/Math;->max(II)I

    move-result v13

    goto :goto_55

    :goto_6e
    const/16 v14, 0x10

    if-eq v11, v14, :cond_94

    const/16 v14, 0x30

    if-eq v11, v14, :cond_8e

    const/16 v14, 0x50

    if-eq v11, v14, :cond_7c

    move v11, v5

    goto :goto_a1

    :cond_7c
    sub-int v11, v3, v7

    invoke-virtual {v12}, Landroid/view/View;->getMeasuredHeight()I

    move-result v14

    sub-int/2addr v11, v14

    invoke-virtual {v12}, Landroid/view/View;->getMeasuredHeight()I

    move-result v14

    add-int/2addr v7, v14

    :goto_88
    move/from16 v16, v11

    move v11, v5

    move/from16 v5, v16

    goto :goto_a1

    :cond_8e
    invoke-virtual {v12}, Landroid/view/View;->getMeasuredHeight()I

    move-result v11

    add-int/2addr v11, v5

    goto :goto_a1

    :cond_94
    invoke-virtual {v12}, Landroid/view/View;->getMeasuredHeight()I

    move-result v11

    sub-int v11, v3, v11

    div-int/lit8 v11, v11, 0x2

    invoke-static {v11, v5}, Ljava/lang/Math;->max(II)I

    move-result v11

    goto :goto_88

    :goto_a1
    add-int/2addr v4, v8

    invoke-virtual {v12}, Landroid/view/View;->getMeasuredWidth()I

    move-result v14

    add-int/2addr v14, v4

    invoke-virtual {v12}, Landroid/view/View;->getMeasuredHeight()I

    move-result v15

    add-int/2addr v15, v5

    invoke-virtual {v12, v4, v5, v14, v15}, Landroid/view/View;->layout(IIII)V

    move v5, v11

    move v4, v13

    :cond_b1
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_20

    :cond_b5
    const/4 v2, 0x0

    :goto_b6
    const/4 v3, 0x0

    if-ge v2, v1, :cond_d2

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-eq v5, v11, :cond_cf

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroidx/viewpager/widget/ViewPager$d;

    iget-boolean v4, v4, Landroidx/viewpager/widget/ViewPager$d;->a:Z

    if-eqz v4, :cond_ce

    goto :goto_cf

    :cond_ce
    throw v3

    :cond_cf
    :goto_cf
    add-int/lit8 v2, v2, 0x1

    goto :goto_b6

    :cond_d2
    iget-boolean v1, v0, Landroidx/viewpager/widget/ViewPager;->v:Z

    if-nez v1, :cond_d9

    iput-boolean v9, v0, Landroidx/viewpager/widget/ViewPager;->v:Z

    return-void

    :cond_d9
    throw v3
.end method

.method public final onMeasure(II)V
    .registers 16

    const/4 v0, 0x0

    invoke-static {v0, p1}, Landroid/view/View;->getDefaultSize(II)I

    move-result p1

    invoke-static {v0, p2}, Landroid/view/View;->getDefaultSize(II)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    div-int/lit8 p2, p1, 0xa

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    iput p2, p0, Landroidx/viewpager/widget/ViewPager;->o:I

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result p2

    sub-int/2addr p1, p2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result p2

    sub-int/2addr p1, p2

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    sub-int/2addr p2, v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v1

    sub-int/2addr p2, v1

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_35
    const/16 v3, 0x8

    const/4 v4, 0x1

    const/high16 v5, 0x40000000    # 2.0f

    if-ge v2, v1, :cond_af

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    move-result v7

    if-eq v7, v3, :cond_ac

    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroidx/viewpager/widget/ViewPager$d;

    if-eqz v3, :cond_ac

    iget-boolean v7, v3, Landroidx/viewpager/widget/ViewPager$d;->a:Z

    if-eqz v7, :cond_ac

    iget v7, v3, Landroidx/viewpager/widget/ViewPager$d;->b:I

    and-int/lit8 v8, v7, 0x7

    and-int/lit8 v7, v7, 0x70

    const/16 v9, 0x30

    if-eq v7, v9, :cond_63

    const/16 v9, 0x50

    if-ne v7, v9, :cond_61

    goto :goto_63

    :cond_61
    const/4 v7, 0x0

    goto :goto_64

    :cond_63
    :goto_63
    const/4 v7, 0x1

    :goto_64
    const/4 v9, 0x3

    if-eq v8, v9, :cond_6c

    const/4 v9, 0x5

    if-ne v8, v9, :cond_6b

    goto :goto_6c

    :cond_6b
    const/4 v4, 0x0

    :cond_6c
    :goto_6c
    const/high16 v8, -0x80000000

    if-eqz v7, :cond_75

    const/high16 v8, 0x40000000    # 2.0f

    :cond_72
    const/high16 v9, -0x80000000

    goto :goto_79

    :cond_75
    if-eqz v4, :cond_72

    const/high16 v9, 0x40000000    # 2.0f

    :goto_79
    iget v10, v3, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/4 v11, -0x1

    const/4 v12, -0x2

    if-eq v10, v12, :cond_86

    if-eq v10, v11, :cond_84

    :goto_81
    const/high16 v8, 0x40000000    # 2.0f

    goto :goto_87

    :cond_84
    move v10, p1

    goto :goto_81

    :cond_86
    move v10, p1

    :goto_87
    iget v3, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v3, v12, :cond_90

    if-eq v3, v11, :cond_8e

    goto :goto_92

    :cond_8e
    move v3, p2

    goto :goto_92

    :cond_90
    move v3, p2

    move v5, v9

    :goto_92
    invoke-static {v10, v8}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v8

    invoke-static {v3, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    invoke-virtual {v6, v8, v3}, Landroid/view/View;->measure(II)V

    if-eqz v7, :cond_a5

    invoke-virtual {v6}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    sub-int/2addr p2, v3

    goto :goto_ac

    :cond_a5
    if-eqz v4, :cond_ac

    invoke-virtual {v6}, Landroid/view/View;->getMeasuredWidth()I

    move-result v3

    sub-int/2addr p1, v3

    :cond_ac
    :goto_ac
    add-int/lit8 v2, v2, 0x1

    goto :goto_35

    :cond_af
    invoke-static {p1, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    invoke-static {p2, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    iput p2, p0, Landroidx/viewpager/widget/ViewPager;->h:I

    iput-boolean v4, p0, Landroidx/viewpager/widget/ViewPager;->i:Z

    iget p2, p0, Landroidx/viewpager/widget/ViewPager;->c:I

    invoke-virtual {p0, p2}, Landroidx/viewpager/widget/ViewPager;->f(I)V

    iput-boolean v0, p0, Landroidx/viewpager/widget/ViewPager;->i:Z

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p2

    :goto_c5
    if-ge v0, p2, :cond_f1

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-eq v2, v3, :cond_ee

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroidx/viewpager/widget/ViewPager$d;

    if-eqz v2, :cond_dd

    iget-boolean v4, v2, Landroidx/viewpager/widget/ViewPager$d;->a:Z

    if-nez v4, :cond_ee

    :cond_dd
    int-to-float v4, p1

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    mul-float v4, v4, v2

    float-to-int v2, v4

    invoke-static {v2, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    iget v4, p0, Landroidx/viewpager/widget/ViewPager;->h:I

    invoke-virtual {v1, v2, v4}, Landroid/view/View;->measure(II)V

    :cond_ee
    add-int/lit8 v0, v0, 0x1

    goto :goto_c5

    :cond_f1
    return-void
.end method

.method public final onRequestFocusInDescendants(ILandroid/graphics/Rect;)Z
    .registers 6

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p2

    and-int/lit8 p1, p1, 0x2

    const/4 v0, 0x0

    if-eqz p1, :cond_d

    const/4 p1, 0x1

    move v1, p2

    const/4 p2, 0x0

    goto :goto_11

    :cond_d
    add-int/lit8 p2, p2, -0x1

    const/4 p1, -0x1

    const/4 v1, -0x1

    :goto_11
    if-eq p2, v1, :cond_21

    invoke-virtual {p0, p2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-eqz v2, :cond_1f

    add-int/2addr p2, p1

    goto :goto_11

    :cond_1f
    const/4 p1, 0x0

    throw p1

    :cond_21
    return v0
.end method

.method public final onRestoreInstanceState(Landroid/os/Parcelable;)V
    .registers 3

    instance-of v0, p1, Landroidx/viewpager/widget/ViewPager$SavedState;

    if-nez v0, :cond_8

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void

    :cond_8
    check-cast p1, Landroidx/viewpager/widget/ViewPager$SavedState;

    iget-object v0, p1, Landroidx/customview/view/AbsSavedState;->a:Landroid/os/Parcelable;

    invoke-super {p0, v0}, Landroid/view/ViewGroup;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    iget-object v0, p0, Landroidx/viewpager/widget/ViewPager;->b:Lg2/a;

    if-eqz v0, :cond_1a

    iget p1, p1, Landroidx/viewpager/widget/ViewPager$SavedState;->c:I

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Landroidx/viewpager/widget/ViewPager;->g(IZ)V

    return-void

    :cond_1a
    iget v0, p1, Landroidx/viewpager/widget/ViewPager$SavedState;->c:I

    iput v0, p0, Landroidx/viewpager/widget/ViewPager;->d:I

    iget-object p1, p1, Landroidx/viewpager/widget/ViewPager$SavedState;->d:Landroid/os/Parcelable;

    iput-object p1, p0, Landroidx/viewpager/widget/ViewPager;->e:Landroid/os/Parcelable;

    return-void
.end method

.method public final onSaveInstanceState()Landroid/os/Parcelable;
    .registers 3

    invoke-super {p0}, Landroid/view/ViewGroup;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    new-instance v1, Landroidx/viewpager/widget/ViewPager$SavedState;

    invoke-direct {v1, v0}, Landroidx/customview/view/AbsSavedState;-><init>(Landroid/os/Parcelable;)V

    iget v0, p0, Landroidx/viewpager/widget/ViewPager;->c:I

    iput v0, v1, Landroidx/viewpager/widget/ViewPager$SavedState;->c:I

    iget-object v0, p0, Landroidx/viewpager/widget/ViewPager;->b:Lg2/a;

    if-eqz v0, :cond_17

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    iput-object v0, v1, Landroidx/viewpager/widget/ViewPager$SavedState;->d:Landroid/os/Parcelable;

    :cond_17
    return-object v1
.end method

.method public final onSizeChanged(IIII)V
    .registers 5

    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/ViewGroup;->onSizeChanged(IIII)V

    if-eq p1, p3, :cond_a

    const/4 p1, 0x0

    if-lez p3, :cond_9

    throw p1

    :cond_9
    throw p1

    :cond_a
    return-void
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 10

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_f

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEdgeFlags()I

    move-result v0

    if-eqz v0, :cond_f

    goto/16 :goto_111

    :cond_f
    iget-object v0, p0, Landroidx/viewpager/widget/ViewPager;->b:Lg2/a;

    if-eqz v0, :cond_111

    invoke-virtual {v0}, Lg2/a;->a()I

    move-result v0

    if-nez v0, :cond_1b

    goto/16 :goto_111

    :cond_1b
    iget-object v0, p0, Landroidx/viewpager/widget/ViewPager;->u:Landroid/view/VelocityTracker;

    if-nez v0, :cond_25

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Landroidx/viewpager/widget/ViewPager;->u:Landroid/view/VelocityTracker;

    :cond_25
    iget-object v0, p0, Landroidx/viewpager/widget/ViewPager;->u:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    const/4 v2, 0x0

    if-eqz v0, :cond_110

    const/4 v3, 0x1

    if-eq v0, v3, :cond_ec

    const/4 v4, 0x2

    if-eq v0, v4, :cond_6c

    const/4 v1, 0x3

    if-eq v0, v1, :cond_65

    const/4 v1, 0x5

    if-eq v0, v1, :cond_54

    const/4 v1, 0x6

    if-eq v0, v1, :cond_44

    goto/16 :goto_f0

    :cond_44
    invoke-virtual {p0, p1}, Landroidx/viewpager/widget/ViewPager;->d(Landroid/view/MotionEvent;)V

    iget v0, p0, Landroidx/viewpager/widget/ViewPager;->t:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result p1

    iput p1, p0, Landroidx/viewpager/widget/ViewPager;->p:F

    return v3

    :cond_54
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    iput v1, p0, Landroidx/viewpager/widget/ViewPager;->p:F

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Landroidx/viewpager/widget/ViewPager;->t:I

    return v3

    :cond_65
    iget-boolean p1, p0, Landroidx/viewpager/widget/ViewPager;->m:Z

    if-nez p1, :cond_6b

    goto/16 :goto_f0

    :cond_6b
    throw v2

    :cond_6c
    iget-boolean v0, p0, Landroidx/viewpager/widget/ViewPager;->m:Z

    if-nez v0, :cond_d4

    iget v0, p0, Landroidx/viewpager/widget/ViewPager;->t:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    const/4 v4, -0x1

    if-eq v0, v4, :cond_c4

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v4

    iget v5, p0, Landroidx/viewpager/widget/ViewPager;->p:F

    sub-float v5, v4, v5

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    iget v6, p0, Landroidx/viewpager/widget/ViewPager;->q:F

    sub-float v6, v0, v6

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    int-to-float v1, v1

    cmpl-float v7, v5, v1

    if-lez v7, :cond_d4

    cmpl-float v5, v5, v6

    if-lez v5, :cond_d4

    iput-boolean v3, p0, Landroidx/viewpager/widget/ViewPager;->m:Z

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    if-eqz v5, :cond_a5

    invoke-interface {v5, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_a5
    iget v5, p0, Landroidx/viewpager/widget/ViewPager;->r:F

    sub-float/2addr v4, v5

    const/4 v6, 0x0

    cmpl-float v4, v4, v6

    if-lez v4, :cond_af

    add-float/2addr v5, v1

    goto :goto_b0

    :cond_af
    sub-float/2addr v5, v1

    :goto_b0
    iput v5, p0, Landroidx/viewpager/widget/ViewPager;->p:F

    iput v0, p0, Landroidx/viewpager/widget/ViewPager;->q:F

    invoke-virtual {p0, v3}, Landroidx/viewpager/widget/ViewPager;->setScrollState(I)V

    invoke-direct {p0, v3}, Landroidx/viewpager/widget/ViewPager;->setScrollingCacheEnabled(Z)V

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_d4

    invoke-interface {v0, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto :goto_d4

    :cond_c4
    iput v4, p0, Landroidx/viewpager/widget/ViewPager;->t:I

    iput-boolean v1, p0, Landroidx/viewpager/widget/ViewPager;->m:Z

    iput-boolean v1, p0, Landroidx/viewpager/widget/ViewPager;->n:Z

    iget-object p1, p0, Landroidx/viewpager/widget/ViewPager;->u:Landroid/view/VelocityTracker;

    if-eqz p1, :cond_d3

    invoke-virtual {p1}, Landroid/view/VelocityTracker;->recycle()V

    iput-object v2, p0, Landroidx/viewpager/widget/ViewPager;->u:Landroid/view/VelocityTracker;

    :cond_d3
    throw v2

    :cond_d4
    :goto_d4
    iget-boolean v0, p0, Landroidx/viewpager/widget/ViewPager;->m:Z

    if-nez v0, :cond_d9

    goto :goto_f0

    :cond_d9
    iget v0, p0, Landroidx/viewpager/widget/ViewPager;->t:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result p1

    iput p1, p0, Landroidx/viewpager/widget/ViewPager;->p:F

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    invoke-direct {p0}, Landroidx/viewpager/widget/ViewPager;->getClientWidth()I

    throw v2

    :cond_ec
    iget-boolean p1, p0, Landroidx/viewpager/widget/ViewPager;->m:Z

    if-nez p1, :cond_f1

    :goto_f0
    return v3

    :cond_f1
    iget-object p1, p0, Landroidx/viewpager/widget/ViewPager;->u:Landroid/view/VelocityTracker;

    const/16 v0, 0x3e8

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    iget v0, p0, Landroidx/viewpager/widget/ViewPager;->t:I

    invoke-virtual {p1, v0}, Landroid/view/VelocityTracker;->getXVelocity(I)F

    iput-boolean v3, p0, Landroidx/viewpager/widget/ViewPager;->k:Z

    invoke-direct {p0}, Landroidx/viewpager/widget/ViewPager;->getClientWidth()I

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    invoke-direct {p0}, Landroidx/viewpager/widget/ViewPager;->getClientWidth()I

    move-result p1

    if-lez p1, :cond_10f

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    :cond_10f
    throw v2

    :cond_110
    throw v2

    :cond_111
    :goto_111
    return v1
.end method

.method public final removeView(Landroid/view/View;)V
    .registers 3

    iget-boolean v0, p0, Landroidx/viewpager/widget/ViewPager;->i:Z

    if-eqz v0, :cond_8

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->removeViewInLayout(Landroid/view/View;)V

    return-void

    :cond_8
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public setAdapter(Lg2/a;)V
    .registers 5

    iget-object v0, p0, Landroidx/viewpager/widget/ViewPager;->b:Lg2/a;

    const/4 v1, 0x0

    if-nez v0, :cond_42

    iput-object p1, p0, Landroidx/viewpager/widget/ViewPager;->b:Lg2/a;

    const/4 v0, 0x0

    iput v0, p0, Landroidx/viewpager/widget/ViewPager;->a:I

    if-eqz p1, :cond_40

    monitor-enter p1

    :try_start_d
    monitor-exit p1
    :try_end_e
    .catchall {:try_start_d .. :try_end_e} :catchall_3d

    iput-boolean v0, p0, Landroidx/viewpager/widget/ViewPager;->k:Z

    iget-boolean p1, p0, Landroidx/viewpager/widget/ViewPager;->v:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/viewpager/widget/ViewPager;->v:Z

    iget-object v2, p0, Landroidx/viewpager/widget/ViewPager;->b:Lg2/a;

    invoke-virtual {v2}, Lg2/a;->a()I

    move-result v2

    iput v2, p0, Landroidx/viewpager/widget/ViewPager;->a:I

    iget v2, p0, Landroidx/viewpager/widget/ViewPager;->d:I

    if-gez v2, :cond_2d

    if-nez p1, :cond_29

    iget p1, p0, Landroidx/viewpager/widget/ViewPager;->c:I

    invoke-virtual {p0, p1}, Landroidx/viewpager/widget/ViewPager;->f(I)V

    goto :goto_40

    :cond_29
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    goto :goto_40

    :cond_2d
    iget-object p1, p0, Landroidx/viewpager/widget/ViewPager;->b:Lg2/a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget p1, p0, Landroidx/viewpager/widget/ViewPager;->d:I

    invoke-virtual {p0, p1, v0}, Landroidx/viewpager/widget/ViewPager;->g(IZ)V

    const/4 p1, -0x1

    iput p1, p0, Landroidx/viewpager/widget/ViewPager;->d:I

    iput-object v1, p0, Landroidx/viewpager/widget/ViewPager;->e:Landroid/os/Parcelable;

    goto :goto_40

    :catchall_3d
    move-exception v0

    :try_start_3e
    monitor-exit p1
    :try_end_3f
    .catchall {:try_start_3e .. :try_end_3f} :catchall_3d

    throw v0

    :cond_40
    :goto_40
    const/4 p1, 0x0

    throw p1

    :cond_42
    invoke-virtual {v0}, Lg2/a;->b()V

    iget-object p1, p0, Landroidx/viewpager/widget/ViewPager;->b:Lg2/a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    throw v1
.end method

.method public setCurrentItem(I)V
    .registers 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/viewpager/widget/ViewPager;->k:Z

    invoke-virtual {p0, p1, v0}, Landroidx/viewpager/widget/ViewPager;->g(IZ)V

    return-void
.end method

.method public setOffscreenPageLimit(I)V
    .registers 5

    const/4 v0, 0x1

    if-ge p1, v0, :cond_1c

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Requested offscreen page limit "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " too small; defaulting to 1"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "ViewPager"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x1

    :cond_1c
    iget v0, p0, Landroidx/viewpager/widget/ViewPager;->l:I

    if-eq p1, v0, :cond_27

    iput p1, p0, Landroidx/viewpager/widget/ViewPager;->l:I

    iget p1, p0, Landroidx/viewpager/widget/ViewPager;->c:I

    invoke-virtual {p0, p1}, Landroidx/viewpager/widget/ViewPager;->f(I)V

    :cond_27
    return-void
.end method

.method public setOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$f;)V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iput-object p1, p0, Landroidx/viewpager/widget/ViewPager;->w:Landroidx/viewpager/widget/ViewPager$f;

    return-void
.end method

.method public setPageMargin(I)V
    .registers 3

    iput p1, p0, Landroidx/viewpager/widget/ViewPager;->f:I

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p1

    const/4 v0, 0x0

    if-lez p1, :cond_a

    throw v0

    :cond_a
    throw v0
.end method

.method public setPageMarginDrawable(I)V
    .registers 3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/viewpager/widget/ViewPager;->setPageMarginDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setPageMarginDrawable(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    iput-object p1, p0, Landroidx/viewpager/widget/ViewPager;->g:Landroid/graphics/drawable/Drawable;

    if-eqz p1, :cond_7

    invoke-virtual {p0}, Landroid/view/View;->refreshDrawableState()V

    :cond_7
    if-nez p1, :cond_b

    const/4 p1, 0x1

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    :goto_c
    invoke-virtual {p0, p1}, Landroid/view/View;->setWillNotDraw(Z)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setScrollState(I)V
    .registers 3

    iget v0, p0, Landroidx/viewpager/widget/ViewPager;->x:I

    if-ne v0, p1, :cond_5

    return-void

    :cond_5
    iput p1, p0, Landroidx/viewpager/widget/ViewPager;->x:I

    iget-object v0, p0, Landroidx/viewpager/widget/ViewPager;->w:Landroidx/viewpager/widget/ViewPager$f;

    if-eqz v0, :cond_e

    invoke-interface {v0, p1}, Landroidx/viewpager/widget/ViewPager$f;->a(I)V

    :cond_e
    const/4 p1, 0x0

    throw p1
.end method

.method public final verifyDrawable(Landroid/graphics/drawable/Drawable;)Z
    .registers 3

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->verifyDrawable(Landroid/graphics/drawable/Drawable;)Z

    move-result v0

    if-nez v0, :cond_d

    iget-object v0, p0, Landroidx/viewpager/widget/ViewPager;->g:Landroid/graphics/drawable/Drawable;

    if-ne p1, v0, :cond_b

    goto :goto_d

    :cond_b
    const/4 p1, 0x0

    return p1

    :cond_d
    :goto_d
    const/4 p1, 0x1

    return p1
.end method

###### Class androidx.viewpager.widget.ViewPager.SavedState (androidx.viewpager.widget.ViewPager$SavedState)
.class public Landroidx/viewpager/widget/ViewPager$SavedState;
.super Landroidx/customview/view/AbsSavedState;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SavedState"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroidx/viewpager/widget/ViewPager$SavedState;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public c:I

.field public d:Landroid/os/Parcelable;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Landroidx/viewpager/widget/ViewPager$SavedState$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroidx/viewpager/widget/ViewPager$SavedState;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Landroidx/customview/view/AbsSavedState;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    if-nez p2, :cond_d

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p2

    :cond_d
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroidx/viewpager/widget/ViewPager$SavedState;->c:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object p1

    iput-object p1, p0, Landroidx/viewpager/widget/ViewPager$SavedState;->d:Landroid/os/Parcelable;

    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FragmentPager.SavedState{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " position="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroidx/viewpager/widget/ViewPager$SavedState;->c:I

    const-string v2, "}"

    invoke-static {v0, v1, v2}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 4

    invoke-super {p0, p1, p2}, Landroidx/customview/view/AbsSavedState;->writeToParcel(Landroid/os/Parcel;I)V

    iget v0, p0, Landroidx/viewpager/widget/ViewPager$SavedState;->c:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget-object v0, p0, Landroidx/viewpager/widget/ViewPager$SavedState;->d:Landroid/os/Parcelable;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    return-void
.end method

###### Class androidx.viewpager.widget.ViewPager.SavedState.a (androidx.viewpager.widget.ViewPager$SavedState$a)
.class public final Landroidx/viewpager/widget/ViewPager$SavedState$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$ClassLoaderCreator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$ClassLoaderCreator<",
        "Landroidx/viewpager/widget/ViewPager$SavedState;",
        ">;"
    }
.end annotation


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 4

    new-instance v0, Landroidx/viewpager/widget/ViewPager$SavedState;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Landroidx/viewpager/widget/ViewPager$SavedState;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object v0
.end method

.method public final createFromParcel(Landroid/os/Parcel;Ljava/lang/ClassLoader;)Ljava/lang/Object;
    .registers 4

    new-instance v0, Landroidx/viewpager/widget/ViewPager$SavedState;

    invoke-direct {v0, p1, p2}, Landroidx/viewpager/widget/ViewPager$SavedState;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object v0
.end method

.method public final newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Landroidx/viewpager/widget/ViewPager$SavedState;

    return-object p1
.end method

###### Class androidx.viewpager.widget.ViewPager.a (androidx.viewpager.widget.ViewPager$a)
.class public final Landroidx/viewpager/widget/ViewPager$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Landroidx/viewpager/widget/ViewPager$c;",
        ">;"
    }
.end annotation


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Landroidx/viewpager/widget/ViewPager$c;

    check-cast p2, Landroidx/viewpager/widget/ViewPager$c;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p1, 0x0

    return p1
.end method

###### Class androidx.viewpager.widget.ViewPager.b (androidx.viewpager.widget.ViewPager$b)
.class public interface abstract annotation Landroidx/viewpager/widget/ViewPager$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "b"
.end annotation

.annotation runtime Ljava/lang/annotation/Inherited;
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->RUNTIME:Ljava/lang/annotation/RetentionPolicy;
.end annotation

.annotation runtime Ljava/lang/annotation/Target;
    value = {
        .enum Ljava/lang/annotation/ElementType;->TYPE:Ljava/lang/annotation/ElementType;
    }
.end annotation

###### Class androidx.viewpager.widget.ViewPager.c (androidx.viewpager.widget.ViewPager$c)
.class public final Landroidx/viewpager/widget/ViewPager$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class androidx.viewpager.widget.ViewPager.d (androidx.viewpager.widget.ViewPager$d)
.class public final Landroidx/viewpager/widget/ViewPager$d;
.super Landroid/view/ViewGroup$LayoutParams;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# instance fields
.field public a:Z

.field public b:I


# direct methods
.method public constructor <init>()V
    .registers 2

    const/4 v0, -0x1

    invoke-direct {p0, v0, v0}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    return-void
.end method

###### Class androidx.viewpager.widget.ViewPager.e (androidx.viewpager.widget.ViewPager$e)
.class public interface abstract Landroidx/viewpager/widget/ViewPager$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "e"
.end annotation


# virtual methods
.method public abstract a()V
.end method

###### Class androidx.viewpager.widget.ViewPager.f (androidx.viewpager.widget.ViewPager$f)
.class public interface abstract Landroidx/viewpager/widget/ViewPager$f;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "f"
.end annotation


# virtual methods
.method public abstract a(I)V
.end method

.method public abstract b(I)V
.end method
