###### Class z0.a (z0.a)
.class public abstract Lz0/a;
.super Lt0/a;


# static fields
.field public static final n:Landroid/graphics/Rect;

.field public static final o:Lz0/a$a;

.field public static final p:Lz0/a$b;


# instance fields
.field public final d:Landroid/graphics/Rect;

.field public final e:Landroid/graphics/Rect;

.field public final f:Landroid/graphics/Rect;

.field public final g:[I

.field public final h:Landroid/view/accessibility/AccessibilityManager;

.field public final i:Lcom/google/android/material/chip/Chip;

.field public j:Lz0/a$c;

.field public k:I

.field public l:I

.field public m:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Landroid/graphics/Rect;

    const v1, 0x7fffffff

    const/high16 v2, -0x80000000

    invoke-direct {v0, v1, v1, v2, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    sput-object v0, Lz0/a;->n:Landroid/graphics/Rect;

    new-instance v0, Lz0/a$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lz0/a;->o:Lz0/a$a;

    new-instance v0, Lz0/a$b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lz0/a;->p:Lz0/a$b;

    return-void
.end method

.method public constructor <init>(Lcom/google/android/material/chip/Chip;)V
    .registers 4

    invoke-direct {p0}, Lt0/a;-><init>()V

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lz0/a;->d:Landroid/graphics/Rect;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lz0/a;->e:Landroid/graphics/Rect;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lz0/a;->f:Landroid/graphics/Rect;

    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Lz0/a;->g:[I

    const/high16 v0, -0x80000000

    iput v0, p0, Lz0/a;->k:I

    iput v0, p0, Lz0/a;->l:I

    iput v0, p0, Lz0/a;->m:I

    iput-object p1, p0, Lz0/a;->i:Lcom/google/android/material/chip/Chip;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "accessibility"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityManager;

    iput-object v0, p0, Lz0/a;->h:Landroid/view/accessibility/AccessibilityManager;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->setFocusable(Z)V

    sget-object v1, Lt0/i0;->a:Ljava/util/WeakHashMap;

    invoke-virtual {p1}, Landroid/view/View;->getImportantForAccessibility()I

    move-result v1

    if-nez v1, :cond_44

    invoke-virtual {p1, v0}, Landroid/view/View;->setImportantForAccessibility(I)V

    :cond_44
    return-void
.end method


# virtual methods
.method public final b(Landroid/view/View;)Lu0/c;
    .registers 2

    iget-object p1, p0, Lz0/a;->j:Lz0/a$c;

    if-nez p1, :cond_b

    new-instance p1, Lz0/a$c;

    invoke-direct {p1, p0}, Lz0/a$c;-><init>(Lz0/a;)V

    iput-object p1, p0, Lz0/a;->j:Lz0/a$c;

    :cond_b
    iget-object p1, p0, Lz0/a;->j:Lz0/a$c;

    return-object p1
.end method

.method public final d(Landroid/view/View;Lu0/b;)V
    .registers 6

    iget-object v0, p2, Lu0/b;->a:Landroid/view/accessibility/AccessibilityNodeInfo;

    iget-object v1, p0, Lt0/a;->a:Landroid/view/View$AccessibilityDelegate;

    invoke-virtual {v1, p1, v0}, Landroid/view/View$AccessibilityDelegate;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V

    move-object p1, p0

    check-cast p1, Lcom/google/android/material/chip/Chip$b;

    iget-object p1, p1, Lcom/google/android/material/chip/Chip$b;->q:Lcom/google/android/material/chip/Chip;

    iget-object v1, p1, Lcom/google/android/material/chip/Chip;->e:Lcom/google/android/material/chip/a;

    if-eqz v1, :cond_16

    iget-boolean v1, v1, Lcom/google/android/material/chip/a;->a0:Z

    if-eqz v1, :cond_16

    const/4 v1, 0x1

    goto :goto_17

    :cond_16
    const/4 v1, 0x0

    :goto_17
    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCheckable(Z)V

    invoke-virtual {p1}, Landroid/view/View;->isClickable()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClickable(Z)V

    invoke-virtual {p1}, Lcom/google/android/material/chip/Chip;->getAccessibilityClassName()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {p2, v1}, Lu0/b;->j(Ljava/lang/CharSequence;)V

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v1, v2, :cond_36

    invoke-virtual {p2, p1}, Lu0/b;->s(Ljava/lang/CharSequence;)V

    return-void

    :cond_36
    invoke-virtual {v0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final j(I)Z
    .registers 4

    iget v0, p0, Lz0/a;->l:I

    const/4 v1, 0x0

    if-eq v0, p1, :cond_6

    return v1

    :cond_6
    const/high16 v0, -0x80000000

    iput v0, p0, Lz0/a;->l:I

    invoke-virtual {p0, p1, v1}, Lz0/a;->p(IZ)V

    const/16 v0, 0x8

    invoke-virtual {p0, p1, v0}, Lz0/a;->r(II)V

    const/4 p1, 0x1

    return p1
.end method

.method public final k(I)Lu0/b;
    .registers 11

    invoke-static {}, Landroid/view/accessibility/AccessibilityNodeInfo;->obtain()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    new-instance v1, Lu0/b;

    invoke-direct {v1, v0}, Lu0/b;-><init>(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setEnabled(Z)V

    invoke-virtual {v0, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setFocusable(Z)V

    const-string v3, "android.view.View"

    invoke-virtual {v1, v3}, Lu0/b;->j(Ljava/lang/CharSequence;)V

    sget-object v3, Lz0/a;->n:Landroid/graphics/Rect;

    invoke-virtual {v0, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setBoundsInParent(Landroid/graphics/Rect;)V

    invoke-virtual {v0, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setBoundsInScreen(Landroid/graphics/Rect;)V

    iget-object v4, p0, Lz0/a;->i:Lcom/google/android/material/chip/Chip;

    invoke-virtual {v0, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->setParent(Landroid/view/View;)V

    invoke-virtual {p0, p1, v1}, Lz0/a;->o(ILu0/b;)V

    invoke-virtual {v1}, Lu0/b;->g()Ljava/lang/CharSequence;

    move-result-object v5

    if-nez v5, :cond_3a

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v5

    if-eqz v5, :cond_32

    goto :goto_3a

    :cond_32
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Callbacks must add text or a content description in populateNodeForVirtualViewId()"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3a
    :goto_3a
    iget-object v5, p0, Lz0/a;->e:Landroid/graphics/Rect;

    invoke-virtual {v1, v5}, Lu0/b;->f(Landroid/graphics/Rect;)V

    invoke-virtual {v5, v3}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_11b

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getActions()I

    move-result v5

    and-int/lit8 v6, v5, 0x40

    if-nez v6, :cond_113

    const/16 v6, 0x80

    and-int/2addr v5, v6

    if-nez v5, :cond_10b

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setPackageName(Ljava/lang/CharSequence;)V

    iput p1, v1, Lu0/b;->b:I

    invoke-virtual {v0, v4, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setSource(Landroid/view/View;I)V

    iget v5, p0, Lz0/a;->k:I

    const/4 v7, 0x0

    if-ne v5, p1, :cond_6e

    invoke-virtual {v0, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setAccessibilityFocused(Z)V

    invoke-virtual {v1, v6}, Lu0/b;->a(I)V

    goto :goto_76

    :cond_6e
    invoke-virtual {v0, v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->setAccessibilityFocused(Z)V

    const/16 v5, 0x40

    invoke-virtual {v1, v5}, Lu0/b;->a(I)V

    :goto_76
    iget v5, p0, Lz0/a;->l:I

    if-ne v5, p1, :cond_7c

    const/4 p1, 0x1

    goto :goto_7d

    :cond_7c
    const/4 p1, 0x0

    :goto_7d
    if-eqz p1, :cond_84

    const/4 v5, 0x2

    invoke-virtual {v1, v5}, Lu0/b;->a(I)V

    goto :goto_8d

    :cond_84
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isFocusable()Z

    move-result v5

    if-eqz v5, :cond_8d

    invoke-virtual {v1, v2}, Lu0/b;->a(I)V

    :cond_8d
    :goto_8d
    invoke-virtual {v0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setFocused(Z)V

    iget-object p1, p0, Lz0/a;->g:[I

    invoke-virtual {v4, p1}, Landroid/view/View;->getLocationOnScreen([I)V

    iget-object v5, p0, Lz0/a;->d:Landroid/graphics/Rect;

    invoke-virtual {v0, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    invoke-virtual {v5, v3}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b4

    invoke-virtual {v1, v5}, Lu0/b;->f(Landroid/graphics/Rect;)V

    aget v3, p1, v7

    invoke-virtual {v4}, Landroid/view/View;->getScrollX()I

    move-result v6

    sub-int/2addr v3, v6

    aget v6, p1, v2

    invoke-virtual {v4}, Landroid/view/View;->getScrollY()I

    move-result v8

    sub-int/2addr v6, v8

    invoke-virtual {v5, v3, v6}, Landroid/graphics/Rect;->offset(II)V

    :cond_b4
    iget-object v3, p0, Lz0/a;->f:Landroid/graphics/Rect;

    invoke-virtual {v4, v3}, Landroid/view/View;->getLocalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v6

    if-eqz v6, :cond_10a

    aget v6, p1, v7

    invoke-virtual {v4}, Landroid/view/View;->getScrollX()I

    move-result v7

    sub-int/2addr v6, v7

    aget p1, p1, v2

    invoke-virtual {v4}, Landroid/view/View;->getScrollY()I

    move-result v7

    sub-int/2addr p1, v7

    invoke-virtual {v3, v6, p1}, Landroid/graphics/Rect;->offset(II)V

    invoke-virtual {v5, v3}, Landroid/graphics/Rect;->intersect(Landroid/graphics/Rect;)Z

    move-result p1

    if-eqz p1, :cond_10a

    invoke-virtual {v0, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setBoundsInScreen(Landroid/graphics/Rect;)V

    invoke-virtual {v5}, Landroid/graphics/Rect;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_dd

    goto :goto_10a

    :cond_dd
    invoke-virtual {v4}, Landroid/view/View;->getWindowVisibility()I

    move-result p1

    if-eqz p1, :cond_e4

    goto :goto_10a

    :cond_e4
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    :goto_e8
    instance-of v0, p1, Landroid/view/View;

    if-eqz v0, :cond_103

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getAlpha()F

    move-result v0

    const/4 v3, 0x0

    cmpg-float v0, v0, v3

    if-lez v0, :cond_10a

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_fe

    goto :goto_10a

    :cond_fe
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    goto :goto_e8

    :cond_103
    if-eqz p1, :cond_10a

    iget-object p1, v1, Lu0/b;->a:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {p1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setVisibleToUser(Z)V

    :cond_10a
    :goto_10a
    return-object v1

    :cond_10b
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Callbacks must not add ACTION_CLEAR_ACCESSIBILITY_FOCUS in populateNodeForVirtualViewId()"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_113
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Callbacks must not add ACTION_ACCESSIBILITY_FOCUS in populateNodeForVirtualViewId()"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_11b
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Callbacks must set parent bounds in populateNodeForVirtualViewId()"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public abstract l(Ljava/util/ArrayList;)V
.end method

.method public final m(ILandroid/graphics/Rect;)Z
    .registers 21

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, v3}, Lz0/a;->l(Ljava/util/ArrayList;)V

    new-instance v4, Lv/h;

    invoke-direct {v4}, Lv/h;-><init>()V

    const/4 v6, 0x0

    :goto_14
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v6, v7, :cond_38

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-virtual {v0, v7}, Lz0/a;->k(I)Lu0/b;

    move-result-object v7

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-virtual {v4, v8, v7}, Lv/h;->e(ILjava/lang/Object;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_14

    :cond_38
    iget v3, v0, Lz0/a;->l:I

    const/high16 v7, -0x80000000

    if-ne v3, v7, :cond_40

    const/4 v3, 0x0

    goto :goto_46

    :cond_40
    invoke-virtual {v4, v3}, Lv/h;->c(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lu0/b;

    :goto_46
    sget-object v8, Lz0/a;->o:Lz0/a$a;

    sget-object v9, Lz0/a;->p:Lz0/a$b;

    iget-object v10, v0, Lz0/a;->i:Lcom/google/android/material/chip/Chip;

    const/4 v11, 0x2

    const/4 v13, 0x1

    if-eq v1, v13, :cond_15e

    if-eq v1, v11, :cond_15e

    const/16 v11, 0x82

    const/16 v14, 0x42

    const/16 v15, 0x21

    const/16 v6, 0x11

    if-eq v1, v6, :cond_62

    if-eq v1, v15, :cond_62

    if-eq v1, v14, :cond_62

    if-ne v1, v11, :cond_65

    :cond_62
    const/16 v17, 0x1

    goto :goto_6d

    :cond_65
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "direction must be one of {FOCUS_FORWARD, FOCUS_BACKWARD, FOCUS_UP, FOCUS_DOWN, FOCUS_LEFT, FOCUS_RIGHT}."

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :goto_6d
    new-instance v13, Landroid/graphics/Rect;

    invoke-direct {v13}, Landroid/graphics/Rect;-><init>()V

    iget v5, v0, Lz0/a;->l:I

    const-string v12, "direction must be one of {FOCUS_UP, FOCUS_DOWN, FOCUS_LEFT, FOCUS_RIGHT}."

    if-eq v5, v7, :cond_81

    invoke-virtual {v0, v5}, Lz0/a;->n(I)Lu0/b;

    move-result-object v2

    invoke-virtual {v2, v13}, Lu0/b;->f(Landroid/graphics/Rect;)V

    :goto_7f
    const/4 v10, -0x1

    goto :goto_b4

    :cond_81
    if-eqz v2, :cond_87

    invoke-virtual {v13, v2}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    goto :goto_7f

    :cond_87
    invoke-virtual {v10}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual {v10}, Landroid/view/View;->getHeight()I

    move-result v5

    if-eq v1, v6, :cond_af

    if-eq v1, v15, :cond_a9

    if-eq v1, v14, :cond_a3

    if-ne v1, v11, :cond_9d

    const/4 v5, 0x0

    const/4 v10, -0x1

    invoke-virtual {v13, v5, v10, v2, v10}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_b4

    :cond_9d
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1, v12}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_a3
    const/4 v2, 0x0

    const/4 v10, -0x1

    invoke-virtual {v13, v10, v2, v10, v5}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_b4

    :cond_a9
    const/4 v7, 0x0

    const/4 v10, -0x1

    invoke-virtual {v13, v7, v5, v2, v5}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_b4

    :cond_af
    const/4 v7, 0x0

    const/4 v10, -0x1

    invoke-virtual {v13, v2, v7, v2, v5}, Landroid/graphics/Rect;->set(IIII)V

    :goto_b4
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2, v13}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    if-eq v1, v6, :cond_ea

    if-eq v1, v15, :cond_df

    if-eq v1, v14, :cond_d3

    if-ne v1, v11, :cond_cd

    invoke-virtual {v13}, Landroid/graphics/Rect;->height()I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    neg-int v5, v5

    const/4 v7, 0x0

    invoke-virtual {v2, v7, v5}, Landroid/graphics/Rect;->offset(II)V

    goto :goto_f4

    :cond_cd
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1, v12}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_d3
    const/4 v7, 0x0

    invoke-virtual {v13}, Landroid/graphics/Rect;->width()I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    neg-int v5, v5

    invoke-virtual {v2, v5, v7}, Landroid/graphics/Rect;->offset(II)V

    goto :goto_f4

    :cond_df
    const/4 v7, 0x0

    invoke-virtual {v13}, Landroid/graphics/Rect;->height()I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v2, v7, v5}, Landroid/graphics/Rect;->offset(II)V

    goto :goto_f4

    :cond_ea
    const/4 v7, 0x0

    invoke-virtual {v13}, Landroid/graphics/Rect;->width()I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v2, v5, v7}, Landroid/graphics/Rect;->offset(II)V

    :goto_f4
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v4}, Lv/h;->f()I

    move-result v5

    new-instance v6, Landroid/graphics/Rect;

    invoke-direct {v6}, Landroid/graphics/Rect;-><init>()V

    const/4 v9, 0x0

    const/16 v16, 0x0

    :goto_103
    if-ge v9, v5, :cond_159

    invoke-virtual {v4, v9}, Lv/h;->g(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lu0/b;

    if-ne v11, v3, :cond_10e

    goto :goto_156

    :cond_10e
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v11, v6}, Lu0/b;->f(Landroid/graphics/Rect;)V

    invoke-static {v1, v13, v6}, Lz0/b;->c(ILandroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v12

    if-nez v12, :cond_11b

    goto :goto_156

    :cond_11b
    invoke-static {v1, v13, v2}, Lz0/b;->c(ILandroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v12

    if-nez v12, :cond_122

    goto :goto_151

    :cond_122
    invoke-static {v1, v13, v6, v2}, Lz0/b;->a(ILandroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v12

    if-eqz v12, :cond_129

    goto :goto_151

    :cond_129
    invoke-static {v1, v13, v2, v6}, Lz0/b;->a(ILandroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v12

    if-eqz v12, :cond_130

    goto :goto_156

    :cond_130
    invoke-static {v1, v13, v6}, Lz0/b;->d(ILandroid/graphics/Rect;Landroid/graphics/Rect;)I

    move-result v12

    invoke-static {v1, v13, v6}, Lz0/b;->e(ILandroid/graphics/Rect;Landroid/graphics/Rect;)I

    move-result v14

    mul-int/lit8 v15, v12, 0xd

    mul-int v15, v15, v12

    mul-int v14, v14, v14

    add-int/2addr v14, v15

    invoke-static {v1, v13, v2}, Lz0/b;->d(ILandroid/graphics/Rect;Landroid/graphics/Rect;)I

    move-result v12

    invoke-static {v1, v13, v2}, Lz0/b;->e(ILandroid/graphics/Rect;Landroid/graphics/Rect;)I

    move-result v15

    mul-int/lit8 v17, v12, 0xd

    mul-int v17, v17, v12

    mul-int v15, v15, v15

    add-int v15, v15, v17

    if-ge v14, v15, :cond_156

    :goto_151
    invoke-virtual {v2, v6}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    move-object/from16 v16, v11

    :cond_156
    :goto_156
    add-int/lit8 v9, v9, 0x1

    goto :goto_103

    :cond_159
    const/4 v2, -0x1

    :goto_15a
    move-object/from16 v1, v16

    goto/16 :goto_1cf

    :cond_15e
    const/4 v2, -0x1

    const/4 v7, 0x0

    const/16 v17, 0x1

    sget-object v5, Lt0/i0;->a:Ljava/util/WeakHashMap;

    invoke-virtual {v10}, Landroid/view/View;->getLayoutDirection()I

    move-result v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_16d

    const/4 v5, 0x1

    goto :goto_16e

    :cond_16d
    const/4 v5, 0x0

    :goto_16e
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v4}, Lv/h;->f()I

    move-result v6

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9, v6}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v10, 0x0

    :goto_17b
    if-ge v10, v6, :cond_189

    invoke-virtual {v4, v10}, Lv/h;->g(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lu0/b;

    invoke-virtual {v9, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v10, v10, 0x1

    goto :goto_17b

    :cond_189
    new-instance v6, Lz0/b$b;

    invoke-direct {v6, v5, v8}, Lz0/b$b;-><init>(ZLz0/b$a;)V

    invoke-static {v9, v6}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    const/4 v6, 0x1

    if-eq v1, v6, :cond_1b4

    if-ne v1, v11, :cond_1ac

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-nez v3, :cond_19e

    const/4 v10, -0x1

    goto :goto_1a2

    :cond_19e
    invoke-virtual {v9, v3}, Ljava/util/ArrayList;->lastIndexOf(Ljava/lang/Object;)I

    move-result v10

    :goto_1a2
    add-int/2addr v10, v6

    if-ge v10, v1, :cond_1aa

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    goto :goto_1ca

    :cond_1aa
    const/4 v6, 0x0

    goto :goto_1ca

    :cond_1ac
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "direction must be one of {FOCUS_FORWARD, FOCUS_BACKWARD}."

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1b4
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-nez v3, :cond_1bd

    :goto_1ba
    const/16 v17, 0x1

    goto :goto_1c2

    :cond_1bd
    invoke-virtual {v9, v3}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v1

    goto :goto_1ba

    :goto_1c2
    add-int/lit8 v1, v1, -0x1

    if-ltz v1, :cond_1aa

    invoke-virtual {v9, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    :goto_1ca
    move-object/from16 v16, v6

    check-cast v16, Lu0/b;

    goto :goto_15a

    :goto_1cf
    if-nez v1, :cond_1d4

    const/high16 v7, -0x80000000

    goto :goto_1f0

    :cond_1d4
    iget-boolean v3, v4, Lv/h;->a:Z

    if-eqz v3, :cond_1db

    invoke-static {v4}, Lv/i;->a(Lv/h;)V

    :cond_1db
    iget v3, v4, Lv/h;->d:I

    const/4 v5, 0x0

    :goto_1de
    if-ge v5, v3, :cond_1eb

    iget-object v6, v4, Lv/h;->c:[Ljava/lang/Object;

    aget-object v6, v6, v5

    if-ne v6, v1, :cond_1e8

    move v12, v5

    goto :goto_1ec

    :cond_1e8
    add-int/lit8 v5, v5, 0x1

    goto :goto_1de

    :cond_1eb
    const/4 v12, -0x1

    :goto_1ec
    invoke-virtual {v4, v12}, Lv/h;->d(I)I

    move-result v7

    :goto_1f0
    invoke-virtual {v0, v7}, Lz0/a;->q(I)Z

    move-result v1

    return v1
.end method

.method public final n(I)Lu0/b;
    .registers 8

    const/4 v0, -0x1

    if-ne p1, v0, :cond_4a

    iget-object p1, p0, Lz0/a;->i:Lcom/google/android/material/chip/Chip;

    invoke-static {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->obtain(Landroid/view/View;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    new-instance v1, Lu0/b;

    invoke-direct {v1, v0}, Lu0/b;-><init>(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    sget-object v2, Lt0/i0;->a:Ljava/util/WeakHashMap;

    invoke-virtual {p1, v0}, Lcom/google/android/material/chip/Chip;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0, v2}, Lz0/a;->l(Ljava/util/ArrayList;)V

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v0

    if-lez v0, :cond_30

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-gtz v0, :cond_28

    goto :goto_30

    :cond_28
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Views cannot have both real and virtual children"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_30
    :goto_30
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v3, 0x0

    :goto_35
    if-ge v3, v0, :cond_49

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget-object v5, v1, Lu0/b;->a:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {v5, p1, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->addChild(Landroid/view/View;I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_35

    :cond_49
    return-object v1

    :cond_4a
    invoke-virtual {p0, p1}, Lz0/a;->k(I)Lu0/b;

    move-result-object p1

    return-object p1
.end method

.method public abstract o(ILu0/b;)V
.end method

.method public abstract p(IZ)V
.end method

.method public final q(I)Z
    .registers 4

    iget-object v0, p0, Lz0/a;->i:Lcom/google/android/material/chip/Chip;

    invoke-virtual {v0}, Landroid/view/View;->isFocused()Z

    move-result v1

    if-nez v1, :cond_f

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_1d

    :cond_f
    iget v0, p0, Lz0/a;->l:I

    if-ne v0, p1, :cond_14

    goto :goto_1d

    :cond_14
    const/high16 v1, -0x80000000

    if-eq v0, v1, :cond_1b

    invoke-virtual {p0, v0}, Lz0/a;->j(I)Z

    :cond_1b
    if-ne p1, v1, :cond_1f

    :goto_1d
    const/4 p1, 0x0

    return p1

    :cond_1f
    iput p1, p0, Lz0/a;->l:I

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lz0/a;->p(IZ)V

    const/16 v1, 0x8

    invoke-virtual {p0, p1, v1}, Lz0/a;->r(II)V

    return v0
.end method

.method public final r(II)V
    .registers 8

    const/high16 v0, -0x80000000

    if-eq p1, v0, :cond_8b

    iget-object v0, p0, Lz0/a;->h:Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_e

    goto/16 :goto_8b

    :cond_e
    iget-object v0, p0, Lz0/a;->i:Lcom/google/android/material/chip/Chip;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-nez v1, :cond_17

    goto :goto_8b

    :cond_17
    const/4 v2, -0x1

    if-eq p1, v2, :cond_81

    invoke-static {p2}, Landroid/view/accessibility/AccessibilityEvent;->obtain(I)Landroid/view/accessibility/AccessibilityEvent;

    move-result-object p2

    invoke-virtual {p0, p1}, Lz0/a;->n(I)Lu0/b;

    move-result-object v2

    invoke-virtual {p2}, Landroid/view/accessibility/AccessibilityRecord;->getText()Ljava/util/List;

    move-result-object v3

    invoke-virtual {v2}, Lu0/b;->g()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v2, v2, Lu0/b;->a:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {p2, v3}, Landroid/view/accessibility/AccessibilityRecord;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->isScrollable()Z

    move-result v3

    invoke-virtual {p2, v3}, Landroid/view/accessibility/AccessibilityRecord;->setScrollable(Z)V

    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->isPassword()Z

    move-result v3

    invoke-virtual {p2, v3}, Landroid/view/accessibility/AccessibilityRecord;->setPassword(Z)V

    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEnabled()Z

    move-result v3

    invoke-virtual {p2, v3}, Landroid/view/accessibility/AccessibilityRecord;->setEnabled(Z)V

    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->isChecked()Z

    move-result v3

    invoke-virtual {p2, v3}, Landroid/view/accessibility/AccessibilityRecord;->setChecked(Z)V

    invoke-virtual {p2}, Landroid/view/accessibility/AccessibilityRecord;->getText()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_6b

    invoke-virtual {p2}, Landroid/view/accessibility/AccessibilityRecord;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v3

    if-eqz v3, :cond_63

    goto :goto_6b

    :cond_63
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Callbacks must add text or a content description in populateEventForVirtualViewId()"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6b
    :goto_6b
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {p2, v2}, Landroid/view/accessibility/AccessibilityRecord;->setClassName(Ljava/lang/CharSequence;)V

    invoke-virtual {p2, v0, p1}, Landroid/view/accessibility/AccessibilityRecord;->setSource(Landroid/view/View;I)V

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/view/accessibility/AccessibilityEvent;->setPackageName(Ljava/lang/CharSequence;)V

    goto :goto_88

    :cond_81
    invoke-static {p2}, Landroid/view/accessibility/AccessibilityEvent;->obtain(I)Landroid/view/accessibility/AccessibilityEvent;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/view/View;->onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V

    :goto_88
    invoke-interface {v1, v0, p2}, Landroid/view/ViewParent;->requestSendAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z

    :cond_8b
    :goto_8b
    return-void
.end method

###### Class z0.a.C0399a (z0.a$a)
.class public final Lz0/a$a;
.super Ljava/lang/Object;

# interfaces
.implements Lz0/b$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lz0/b$a<",
        "Lu0/b;",
        ">;"
    }
.end annotation

###### Class z0.a.b (z0.a$b)
.class public final Lz0/a$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

###### Class z0.a.c (z0.a$c)
.class public final Lz0/a$c;
.super Lu0/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "c"
.end annotation


# instance fields
.field public final synthetic b:Lz0/a;


# direct methods
.method public constructor <init>(Lz0/a;)V
    .registers 2

    iput-object p1, p0, Lz0/a$c;->b:Lz0/a;

    invoke-direct {p0}, Lu0/c;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(I)Lu0/b;
    .registers 3

    iget-object v0, p0, Lz0/a$c;->b:Lz0/a;

    invoke-virtual {v0, p1}, Lz0/a;->n(I)Lu0/b;

    move-result-object p1

    iget-object p1, p1, Lu0/b;->a:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-static {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->obtain(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    new-instance v0, Lu0/b;

    invoke-direct {v0, p1}, Lu0/b;-><init>(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    return-object v0
.end method

.method public final b(I)Lu0/b;
    .registers 4

    const/4 v0, 0x2

    iget-object v1, p0, Lz0/a$c;->b:Lz0/a;

    if-ne p1, v0, :cond_8

    iget p1, v1, Lz0/a;->k:I

    goto :goto_a

    :cond_8
    iget p1, v1, Lz0/a;->l:I

    :goto_a
    const/high16 v0, -0x80000000

    if-ne p1, v0, :cond_10

    const/4 p1, 0x0

    return-object p1

    :cond_10
    invoke-virtual {p0, p1}, Lz0/a$c;->a(I)Lu0/b;

    move-result-object p1

    return-object p1
.end method

.method public final c(IILandroid/os/Bundle;)Z
    .registers 10

    iget-object v0, p0, Lz0/a$c;->b:Lz0/a;

    iget-object v1, v0, Lz0/a;->i:Lcom/google/android/material/chip/Chip;

    const/4 v2, -0x1

    if-eq p1, v2, :cond_82

    const/4 p3, 0x1

    if-eq p2, p3, :cond_7d

    const/4 v2, 0x2

    if-eq p2, v2, :cond_78

    const/16 v2, 0x40

    const/high16 v3, 0x10000

    const/high16 v4, -0x80000000

    const/4 v5, 0x0

    if-eq p2, v2, :cond_4e

    const/16 v2, 0x80

    if-eq p2, v2, :cond_40

    check-cast v0, Lcom/google/android/material/chip/Chip$b;

    iget-object v0, v0, Lcom/google/android/material/chip/Chip$b;->q:Lcom/google/android/material/chip/Chip;

    const/16 v1, 0x10

    if-ne p2, v1, :cond_3f

    if-nez p1, :cond_29

    invoke-virtual {v0}, Landroid/view/View;->performClick()Z

    move-result p1

    return p1

    :cond_29
    if-ne p1, p3, :cond_3f

    invoke-virtual {v0, v5}, Landroid/view/View;->playSoundEffect(I)V

    iget-object p1, v0, Lcom/google/android/material/chip/Chip;->h:Landroid/view/View$OnClickListener;

    if-eqz p1, :cond_36

    invoke-interface {p1, v0}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    const/4 v5, 0x1

    :cond_36
    iget-boolean p1, v0, Lcom/google/android/material/chip/Chip;->s:Z

    if-eqz p1, :cond_3f

    iget-object p1, v0, Lcom/google/android/material/chip/Chip;->r:Lcom/google/android/material/chip/Chip$b;

    invoke-virtual {p1, p3, p3}, Lz0/a;->r(II)V

    :cond_3f
    return v5

    :cond_40
    iget p2, v0, Lz0/a;->k:I

    if-ne p2, p1, :cond_4d

    iput v4, v0, Lz0/a;->k:I

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    invoke-virtual {v0, p1, v3}, Lz0/a;->r(II)V

    return p3

    :cond_4d
    return v5

    :cond_4e
    iget-object p2, v0, Lz0/a;->h:Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {p2}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_77

    invoke-virtual {p2}, Landroid/view/accessibility/AccessibilityManager;->isTouchExplorationEnabled()Z

    move-result p2

    if-nez p2, :cond_5d

    goto :goto_77

    :cond_5d
    iget p2, v0, Lz0/a;->k:I

    if-eq p2, p1, :cond_77

    if-eq p2, v4, :cond_6b

    iput v4, v0, Lz0/a;->k:I

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    invoke-virtual {v0, p2, v3}, Lz0/a;->r(II)V

    :cond_6b
    iput p1, v0, Lz0/a;->k:I

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    const p2, 0x8000

    invoke-virtual {v0, p1, p2}, Lz0/a;->r(II)V

    return p3

    :cond_77
    :goto_77
    return v5

    :cond_78
    invoke-virtual {v0, p1}, Lz0/a;->j(I)Z

    move-result p1

    return p1

    :cond_7d
    invoke-virtual {v0, p1}, Lz0/a;->q(I)Z

    move-result p1

    return p1

    :cond_82
    sget-object p1, Lt0/i0;->a:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p2, p3}, Landroid/view/View;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    move-result p1

    return p1
.end method
