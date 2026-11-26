###### Class androidx.transition.c (androidx.transition.c)
.class public final Landroidx/transition/c;
.super Landroidx/transition/g;


# static fields
.field public static final D:[Ljava/lang/String;

.field public static final E:Landroidx/transition/c$a;

.field public static final F:Landroidx/transition/c$b;

.field public static final G:Landroidx/transition/c$c;

.field public static final H:Landroidx/transition/c$d;

.field public static final I:Landroidx/transition/c$e;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    const-string v0, "android:changeBounds:windowX"

    const-string v1, "android:changeBounds:windowY"

    const-string v2, "android:changeBounds:bounds"

    const-string v3, "android:changeBounds:clip"

    const-string v4, "android:changeBounds:parent"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroidx/transition/c;->D:[Ljava/lang/String;

    new-instance v0, Landroidx/transition/c$a;

    const-class v1, Landroid/graphics/PointF;

    const-string v2, "topLeft"

    invoke-direct {v0, v1, v2}, Landroid/util/Property;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    sput-object v0, Landroidx/transition/c;->E:Landroidx/transition/c$a;

    new-instance v0, Landroidx/transition/c$b;

    const-string v3, "bottomRight"

    invoke-direct {v0, v1, v3}, Landroid/util/Property;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    sput-object v0, Landroidx/transition/c;->F:Landroidx/transition/c$b;

    new-instance v0, Landroidx/transition/c$c;

    invoke-direct {v0, v1, v3}, Landroid/util/Property;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    sput-object v0, Landroidx/transition/c;->G:Landroidx/transition/c$c;

    new-instance v0, Landroidx/transition/c$d;

    invoke-direct {v0, v1, v2}, Landroid/util/Property;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    sput-object v0, Landroidx/transition/c;->H:Landroidx/transition/c$d;

    new-instance v0, Landroidx/transition/c$e;

    const-string v2, "position"

    invoke-direct {v0, v1, v2}, Landroid/util/Property;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    sput-object v0, Landroidx/transition/c;->I:Landroidx/transition/c$e;

    return-void
.end method

.method public static L(Landroidx/transition/o;)V
    .registers 7

    iget-object v0, p0, Landroidx/transition/o;->b:Landroid/view/View;

    iget-object p0, p0, Landroidx/transition/o;->a:Ljava/util/HashMap;

    invoke-virtual {v0}, Landroid/view/View;->isLaidOut()Z

    move-result v1

    if-nez v1, :cond_18

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    if-nez v1, :cond_18

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    if-eqz v1, :cond_17

    goto :goto_18

    :cond_17
    return-void

    :cond_18
    :goto_18
    new-instance v1, Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v3

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v4

    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v5

    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    const-string v2, "android:changeBounds:bounds"

    invoke-virtual {p0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "android:changeBounds:parent"

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final d(Landroidx/transition/o;)V
    .registers 2

    invoke-static {p1}, Landroidx/transition/c;->L(Landroidx/transition/o;)V

    return-void
.end method

.method public final g(Landroidx/transition/o;)V
    .registers 2

    invoke-static {p1}, Landroidx/transition/c;->L(Landroidx/transition/o;)V

    return-void
.end method

.method public final k(Landroid/view/ViewGroup;Landroidx/transition/o;Landroidx/transition/o;)Landroid/animation/Animator;
    .registers 22

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    if-eqz v1, :cond_a

    iget-object v1, v1, Landroidx/transition/o;->a:Ljava/util/HashMap;

    if-nez v2, :cond_e

    :cond_a
    :goto_a
    move-object/from16 v0, p0

    goto/16 :goto_12b

    :cond_e
    iget-object v3, v2, Landroidx/transition/o;->a:Ljava/util/HashMap;

    const-string v4, "android:changeBounds:parent"

    invoke-virtual {v1, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/ViewGroup;

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    if-eqz v5, :cond_a

    if-nez v4, :cond_23

    goto :goto_a

    :cond_23
    iget-object v2, v2, Landroidx/transition/o;->b:Landroid/view/View;

    const-string v4, "android:changeBounds:bounds"

    invoke-virtual {v1, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Rect;

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/Rect;

    iget v6, v5, Landroid/graphics/Rect;->left:I

    iget v7, v4, Landroid/graphics/Rect;->left:I

    iget v8, v5, Landroid/graphics/Rect;->top:I

    iget v9, v4, Landroid/graphics/Rect;->top:I

    iget v10, v5, Landroid/graphics/Rect;->right:I

    iget v11, v4, Landroid/graphics/Rect;->right:I

    iget v5, v5, Landroid/graphics/Rect;->bottom:I

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    sub-int v12, v10, v6

    sub-int v13, v5, v8

    sub-int v14, v11, v7

    sub-int v15, v4, v9

    const-string v0, "android:changeBounds:clip"

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Rect;

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Rect;

    const/16 p1, 0x0

    const/4 v3, 0x1

    if-eqz v12, :cond_60

    if-nez v13, :cond_64

    :cond_60
    if-eqz v14, :cond_75

    if-eqz v15, :cond_75

    :cond_64
    if-ne v6, v7, :cond_6c

    if-eq v8, v9, :cond_69

    goto :goto_6c

    :cond_69
    const/16 v16, 0x0

    goto :goto_6e

    :cond_6c
    :goto_6c
    const/16 v16, 0x1

    :goto_6e
    if-ne v10, v11, :cond_72

    if-eq v5, v4, :cond_77

    :cond_72
    add-int/lit8 v16, v16, 0x1

    goto :goto_77

    :cond_75
    const/16 v16, 0x0

    :cond_77
    :goto_77
    if-eqz v1, :cond_7f

    invoke-virtual {v1, v0}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_83

    :cond_7f
    if-nez v1, :cond_85

    if-eqz v0, :cond_85

    :cond_83
    add-int/lit8 v16, v16, 0x1

    :cond_85
    move/from16 v0, v16

    if-lez v0, :cond_a

    invoke-static {v2, v6, v8, v10, v5}, Landroidx/transition/r;->a(Landroid/view/View;IIII)V

    const/4 v1, 0x2

    if-ne v0, v1, :cond_e5

    if-ne v12, v14, :cond_a6

    if-ne v13, v15, :cond_a6

    move-object/from16 v0, p0

    iget-object v1, v0, Landroidx/transition/g;->w:Lk7/c;

    int-to-float v4, v6

    int-to-float v5, v8

    int-to-float v6, v7

    int-to-float v7, v9

    invoke-virtual {v1, v4, v5, v6, v7}, Lk7/c;->k(FFFF)Landroid/graphics/Path;

    move-result-object v1

    sget-object v4, Landroidx/transition/c;->I:Landroidx/transition/c$e;

    invoke-static {v2, v4, v1}, Landroidx/transition/e;->a(Ljava/lang/Object;Landroid/util/Property;Landroid/graphics/Path;)Landroid/animation/ObjectAnimator;

    move-result-object v1

    goto :goto_10d

    :cond_a6
    move-object/from16 v0, p0

    new-instance v12, Landroidx/transition/c$h;

    invoke-direct {v12, v2}, Landroidx/transition/c$h;-><init>(Landroid/view/View;)V

    iget-object v13, v0, Landroidx/transition/g;->w:Lk7/c;

    int-to-float v6, v6

    int-to-float v8, v8

    int-to-float v7, v7

    int-to-float v9, v9

    invoke-virtual {v13, v6, v8, v7, v9}, Lk7/c;->k(FFFF)Landroid/graphics/Path;

    move-result-object v6

    sget-object v7, Landroidx/transition/c;->E:Landroidx/transition/c$a;

    invoke-static {v12, v7, v6}, Landroidx/transition/e;->a(Ljava/lang/Object;Landroid/util/Property;Landroid/graphics/Path;)Landroid/animation/ObjectAnimator;

    move-result-object v6

    iget-object v7, v0, Landroidx/transition/g;->w:Lk7/c;

    int-to-float v8, v10

    int-to-float v5, v5

    int-to-float v9, v11

    int-to-float v4, v4

    invoke-virtual {v7, v8, v5, v9, v4}, Lk7/c;->k(FFFF)Landroid/graphics/Path;

    move-result-object v4

    sget-object v5, Landroidx/transition/c;->F:Landroidx/transition/c$b;

    invoke-static {v12, v5, v4}, Landroidx/transition/e;->a(Ljava/lang/Object;Landroid/util/Property;Landroid/graphics/Path;)Landroid/animation/ObjectAnimator;

    move-result-object v4

    new-instance v5, Landroid/animation/AnimatorSet;

    invoke-direct {v5}, Landroid/animation/AnimatorSet;-><init>()V

    new-array v1, v1, [Landroid/animation/Animator;

    aput-object v6, v1, p1

    aput-object v4, v1, v3

    invoke-virtual {v5, v1}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    new-instance v1, Landroidx/transition/c$f;

    invoke-direct {v1, v12}, Landroidx/transition/c$f;-><init>(Landroidx/transition/c$h;)V

    invoke-virtual {v5, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    move-object v1, v5

    goto :goto_10d

    :cond_e5
    move-object/from16 v0, p0

    if-ne v6, v7, :cond_fd

    if-eq v8, v9, :cond_ec

    goto :goto_fd

    :cond_ec
    iget-object v1, v0, Landroidx/transition/g;->w:Lk7/c;

    int-to-float v6, v10

    int-to-float v5, v5

    int-to-float v7, v11

    int-to-float v4, v4

    invoke-virtual {v1, v6, v5, v7, v4}, Lk7/c;->k(FFFF)Landroid/graphics/Path;

    move-result-object v1

    sget-object v4, Landroidx/transition/c;->G:Landroidx/transition/c$c;

    invoke-static {v2, v4, v1}, Landroidx/transition/e;->a(Ljava/lang/Object;Landroid/util/Property;Landroid/graphics/Path;)Landroid/animation/ObjectAnimator;

    move-result-object v1

    goto :goto_10d

    :cond_fd
    :goto_fd
    iget-object v1, v0, Landroidx/transition/g;->w:Lk7/c;

    int-to-float v4, v6

    int-to-float v5, v8

    int-to-float v6, v7

    int-to-float v7, v9

    invoke-virtual {v1, v4, v5, v6, v7}, Lk7/c;->k(FFFF)Landroid/graphics/Path;

    move-result-object v1

    sget-object v4, Landroidx/transition/c;->H:Landroidx/transition/c$d;

    invoke-static {v2, v4, v1}, Landroidx/transition/e;->a(Ljava/lang/Object;Landroid/util/Property;Landroid/graphics/Path;)Landroid/animation/ObjectAnimator;

    move-result-object v1

    :goto_10d
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    instance-of v4, v4, Landroid/view/ViewGroup;

    if-eqz v4, :cond_12a

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    invoke-static {v2, v3}, Landroidx/transition/q;->a(Landroid/view/ViewGroup;Z)V

    invoke-virtual {v0}, Landroidx/transition/g;->p()Landroidx/transition/g;

    move-result-object v3

    new-instance v4, Landroidx/transition/c$g;

    invoke-direct {v4, v2}, Landroidx/transition/c$g;-><init>(Landroid/view/ViewGroup;)V

    invoke-virtual {v3, v4}, Landroidx/transition/g;->a(Landroidx/transition/g$f;)V

    :cond_12a
    return-object v1

    :goto_12b
    const/4 v1, 0x0

    return-object v1
.end method

.method public final r()[Ljava/lang/String;
    .registers 2

    sget-object v0, Landroidx/transition/c;->D:[Ljava/lang/String;

    return-object v0
.end method

###### Class androidx.transition.c.a (androidx.transition.c$a)
.class public final Landroidx/transition/c$a;
.super Landroid/util/Property;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/util/Property<",
        "Landroidx/transition/c$h;",
        "Landroid/graphics/PointF;",
        ">;"
    }
.end annotation


# virtual methods
.method public final bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Landroidx/transition/c$h;

    const/4 p1, 0x0

    return-object p1
.end method

.method public final set(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 7

    check-cast p1, Landroidx/transition/c$h;

    check-cast p2, Landroid/graphics/PointF;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v0, p2, Landroid/graphics/PointF;->x:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, p1, Landroidx/transition/c$h;->a:I

    iget p2, p2, Landroid/graphics/PointF;->y:F

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    iput p2, p1, Landroidx/transition/c$h;->b:I

    iget v0, p1, Landroidx/transition/c$h;->f:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, Landroidx/transition/c$h;->f:I

    iget v1, p1, Landroidx/transition/c$h;->g:I

    if-ne v0, v1, :cond_31

    iget-object v0, p1, Landroidx/transition/c$h;->e:Landroid/view/View;

    iget v1, p1, Landroidx/transition/c$h;->a:I

    iget v2, p1, Landroidx/transition/c$h;->c:I

    iget v3, p1, Landroidx/transition/c$h;->d:I

    invoke-static {v0, v1, p2, v2, v3}, Landroidx/transition/r;->a(Landroid/view/View;IIII)V

    const/4 p2, 0x0

    iput p2, p1, Landroidx/transition/c$h;->f:I

    iput p2, p1, Landroidx/transition/c$h;->g:I

    :cond_31
    return-void
.end method

###### Class androidx.transition.c.b (androidx.transition.c$b)
.class public final Landroidx/transition/c$b;
.super Landroid/util/Property;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/util/Property<",
        "Landroidx/transition/c$h;",
        "Landroid/graphics/PointF;",
        ">;"
    }
.end annotation


# virtual methods
.method public final bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Landroidx/transition/c$h;

    const/4 p1, 0x0

    return-object p1
.end method

.method public final set(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 7

    check-cast p1, Landroidx/transition/c$h;

    check-cast p2, Landroid/graphics/PointF;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v0, p2, Landroid/graphics/PointF;->x:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, p1, Landroidx/transition/c$h;->c:I

    iget p2, p2, Landroid/graphics/PointF;->y:F

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    iput p2, p1, Landroidx/transition/c$h;->d:I

    iget v0, p1, Landroidx/transition/c$h;->g:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, Landroidx/transition/c$h;->g:I

    iget v1, p1, Landroidx/transition/c$h;->f:I

    if-ne v1, v0, :cond_31

    iget-object v0, p1, Landroidx/transition/c$h;->e:Landroid/view/View;

    iget v1, p1, Landroidx/transition/c$h;->a:I

    iget v2, p1, Landroidx/transition/c$h;->b:I

    iget v3, p1, Landroidx/transition/c$h;->c:I

    invoke-static {v0, v1, v2, v3, p2}, Landroidx/transition/r;->a(Landroid/view/View;IIII)V

    const/4 p2, 0x0

    iput p2, p1, Landroidx/transition/c$h;->f:I

    iput p2, p1, Landroidx/transition/c$h;->g:I

    :cond_31
    return-void
.end method

###### Class androidx.transition.c.C0039c (androidx.transition.c$c)
.class public final Landroidx/transition/c$c;
.super Landroid/util/Property;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/util/Property<",
        "Landroid/view/View;",
        "Landroid/graphics/PointF;",
        ">;"
    }
.end annotation


# virtual methods
.method public final bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Landroid/view/View;

    const/4 p1, 0x0

    return-object p1
.end method

.method public final set(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 6

    check-cast p1, Landroid/view/View;

    check-cast p2, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v1

    iget v2, p2, Landroid/graphics/PointF;->x:F

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iget p2, p2, Landroid/graphics/PointF;->y:F

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-static {p1, v0, v1, v2, p2}, Landroidx/transition/r;->a(Landroid/view/View;IIII)V

    return-void
.end method

###### Class androidx.transition.c.d (androidx.transition.c$d)
.class public final Landroidx/transition/c$d;
.super Landroid/util/Property;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/util/Property<",
        "Landroid/view/View;",
        "Landroid/graphics/PointF;",
        ">;"
    }
.end annotation


# virtual methods
.method public final bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Landroid/view/View;

    const/4 p1, 0x0

    return-object p1
.end method

.method public final set(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 6

    check-cast p1, Landroid/view/View;

    check-cast p2, Landroid/graphics/PointF;

    iget v0, p2, Landroid/graphics/PointF;->x:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iget p2, p2, Landroid/graphics/PointF;->y:F

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p1}, Landroid/view/View;->getRight()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result v2

    invoke-static {p1, v0, p2, v1, v2}, Landroidx/transition/r;->a(Landroid/view/View;IIII)V

    return-void
.end method

###### Class androidx.transition.c.e (androidx.transition.c$e)
.class public final Landroidx/transition/c$e;
.super Landroid/util/Property;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/util/Property<",
        "Landroid/view/View;",
        "Landroid/graphics/PointF;",
        ">;"
    }
.end annotation


# virtual methods
.method public final bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Landroid/view/View;

    const/4 p1, 0x0

    return-object p1
.end method

.method public final set(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 6

    check-cast p1, Landroid/view/View;

    check-cast p2, Landroid/graphics/PointF;

    iget v0, p2, Landroid/graphics/PointF;->x:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iget p2, p2, Landroid/graphics/PointF;->y:F

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v2

    add-int/2addr v2, p2

    invoke-static {p1, v0, p2, v1, v2}, Landroidx/transition/r;->a(Landroid/view/View;IIII)V

    return-void
.end method

###### Class androidx.transition.c.f (androidx.transition.c$f)
.class public final Landroidx/transition/c$f;
.super Landroid/animation/AnimatorListenerAdapter;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field private final mViewBounds:Landroidx/transition/c$h;


# direct methods
.method public constructor <init>(Landroidx/transition/c$h;)V
    .registers 2

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    iput-object p1, p0, Landroidx/transition/c$f;->mViewBounds:Landroidx/transition/c$h;

    return-void
.end method

###### Class androidx.transition.c.g (androidx.transition.c$g)
.class public final Landroidx/transition/c$g;
.super Landroidx/transition/k;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "g"
.end annotation


# instance fields
.field public a:Z

.field public final b:Landroid/view/ViewGroup;


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/transition/c$g;->a:Z

    iput-object p1, p0, Landroidx/transition/c$g;->b:Landroid/view/ViewGroup;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-object v0, p0, Landroidx/transition/c$g;->b:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroidx/transition/q;->a(Landroid/view/ViewGroup;Z)V

    return-void
.end method

.method public final d()V
    .registers 3

    iget-object v0, p0, Landroidx/transition/c$g;->b:Landroid/view/ViewGroup;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroidx/transition/q;->a(Landroid/view/ViewGroup;Z)V

    return-void
.end method

.method public final f(Landroidx/transition/g;)V
    .registers 4

    iget-boolean v0, p0, Landroidx/transition/c$g;->a:Z

    if-nez v0, :cond_a

    iget-object v0, p0, Landroidx/transition/c$g;->b:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroidx/transition/q;->a(Landroid/view/ViewGroup;Z)V

    :cond_a
    invoke-virtual {p1, p0}, Landroidx/transition/g;->z(Landroidx/transition/g$f;)Landroidx/transition/g;

    return-void
.end method

.method public final g(Landroidx/transition/g;)V
    .registers 3

    iget-object p1, p0, Landroidx/transition/c$g;->b:Landroid/view/ViewGroup;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Landroidx/transition/q;->a(Landroid/view/ViewGroup;Z)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Landroidx/transition/c$g;->a:Z

    return-void
.end method

###### Class androidx.transition.c.h (androidx.transition.c$h)
.class public final Landroidx/transition/c$h;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "h"
.end annotation


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field public d:I

.field public final e:Landroid/view/View;

.field public f:I

.field public g:I


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/transition/c$h;->e:Landroid/view/View;

    return-void
.end method
