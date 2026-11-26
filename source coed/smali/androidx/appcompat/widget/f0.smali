###### Class androidx.appcompat.widget.f0 (androidx.appcompat.widget.f0)
.class public Landroidx/appcompat/widget/f0;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/appcompat/view/menu/p;


# static fields
.field public static final A:Ljava/lang/reflect/Method;

.field public static final B:Ljava/lang/reflect/Method;

.field public static final C:Ljava/lang/reflect/Method;


# instance fields
.field public final a:Landroid/content/Context;

.field public b:Landroid/widget/ListAdapter;

.field public c:Landroidx/appcompat/widget/DropDownListView;

.field public final d:I

.field public e:I

.field public f:I

.field public g:I

.field public final h:I

.field public i:Z

.field public j:Z

.field public k:Z

.field public l:I

.field public final m:I

.field public n:Landroidx/appcompat/widget/f0$d;

.field public o:Landroid/view/View;

.field public p:Landroid/widget/AdapterView$OnItemClickListener;

.field public q:Landroid/widget/AdapterView$OnItemSelectedListener;

.field public final r:Landroidx/appcompat/widget/f0$g;

.field public final s:Landroidx/appcompat/widget/f0$f;

.field public final t:Landroidx/appcompat/widget/f0$e;

.field public final u:Landroidx/appcompat/widget/f0$c;

.field public final v:Landroid/os/Handler;

.field public final w:Landroid/graphics/Rect;

.field public x:Landroid/graphics/Rect;

.field public y:Z

.field public final z:Landroidx/appcompat/widget/k;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    const/4 v2, 0x0

    const/4 v3, 0x1

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-string v5, "ListPopupWindow"

    const-class v6, Landroid/widget/PopupWindow;

    if-gt v0, v1, :cond_34

    :try_start_e
    const-string v0, "setClipToScreenEnabled"

    new-array v1, v3, [Ljava/lang/Class;

    aput-object v4, v1, v2

    invoke-virtual {v6, v0, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Landroidx/appcompat/widget/f0;->A:Ljava/lang/reflect/Method;
    :try_end_1a
    .catch Ljava/lang/NoSuchMethodException; {:try_start_e .. :try_end_1a} :catch_1b

    goto :goto_20

    :catch_1b
    const-string v0, "Could not find method setClipToScreenEnabled() on PopupWindow. Oh well."

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_20
    :try_start_20
    const-string v0, "setEpicenterBounds"

    new-array v1, v3, [Ljava/lang/Class;

    const-class v7, Landroid/graphics/Rect;

    aput-object v7, v1, v2

    invoke-virtual {v6, v0, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Landroidx/appcompat/widget/f0;->C:Ljava/lang/reflect/Method;
    :try_end_2e
    .catch Ljava/lang/NoSuchMethodException; {:try_start_20 .. :try_end_2e} :catch_2f

    goto :goto_34

    :catch_2f
    const-string v0, "Could not find method setEpicenterBounds(Rect) on PopupWindow. Oh well."

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_34
    :goto_34
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-gt v0, v1, :cond_56

    :try_start_3a
    const-string v0, "getMaxAvailableHeight"

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Class;

    const-class v7, Landroid/view/View;

    aput-object v7, v1, v2

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v3

    const/4 v2, 0x2

    aput-object v4, v1, v2

    invoke-virtual {v6, v0, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Landroidx/appcompat/widget/f0;->B:Ljava/lang/reflect/Method;
    :try_end_50
    .catch Ljava/lang/NoSuchMethodException; {:try_start_3a .. :try_end_50} :catch_51

    goto :goto_56

    :catch_51
    const-string v0, "Could not find method getMaxAvailableHeight(View, int, boolean) on PopupWindow. Oh well."

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_56
    :goto_56
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p4, -0x2

    iput p4, p0, Landroidx/appcompat/widget/f0;->d:I

    iput p4, p0, Landroidx/appcompat/widget/f0;->e:I

    const/16 p4, 0x3ea

    iput p4, p0, Landroidx/appcompat/widget/f0;->h:I

    const/4 p4, 0x0

    iput p4, p0, Landroidx/appcompat/widget/f0;->l:I

    const v0, 0x7fffffff

    iput v0, p0, Landroidx/appcompat/widget/f0;->m:I

    new-instance v0, Landroidx/appcompat/widget/f0$g;

    invoke-direct {v0, p0}, Landroidx/appcompat/widget/f0$g;-><init>(Landroidx/appcompat/widget/f0;)V

    iput-object v0, p0, Landroidx/appcompat/widget/f0;->r:Landroidx/appcompat/widget/f0$g;

    new-instance v0, Landroidx/appcompat/widget/f0$f;

    invoke-direct {v0, p0}, Landroidx/appcompat/widget/f0$f;-><init>(Landroidx/appcompat/widget/f0;)V

    iput-object v0, p0, Landroidx/appcompat/widget/f0;->s:Landroidx/appcompat/widget/f0$f;

    new-instance v0, Landroidx/appcompat/widget/f0$e;

    invoke-direct {v0, p0}, Landroidx/appcompat/widget/f0$e;-><init>(Landroidx/appcompat/widget/f0;)V

    iput-object v0, p0, Landroidx/appcompat/widget/f0;->t:Landroidx/appcompat/widget/f0$e;

    new-instance v0, Landroidx/appcompat/widget/f0$c;

    invoke-direct {v0, p0}, Landroidx/appcompat/widget/f0$c;-><init>(Landroidx/appcompat/widget/f0;)V

    iput-object v0, p0, Landroidx/appcompat/widget/f0;->u:Landroidx/appcompat/widget/f0$c;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Landroidx/appcompat/widget/f0;->w:Landroid/graphics/Rect;

    iput-object p1, p0, Landroidx/appcompat/widget/f0;->a:Landroid/content/Context;

    new-instance v0, Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Landroidx/appcompat/widget/f0;->v:Landroid/os/Handler;

    sget-object v0, Li/a;->o:[I

    invoke-virtual {p1, p2, v0, p3, p4}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v0

    invoke-virtual {v0, p4, p4}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v1

    iput v1, p0, Landroidx/appcompat/widget/f0;->f:I

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p4}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v2

    iput v2, p0, Landroidx/appcompat/widget/f0;->g:I

    if-eqz v2, :cond_5b

    iput-boolean v1, p0, Landroidx/appcompat/widget/f0;->i:Z

    :cond_5b
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    new-instance v0, Landroidx/appcompat/widget/k;

    invoke-direct {v0, p1, p2, p3, p4}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    sget-object v2, Li/a;->s:[I

    invoke-virtual {p1, p2, v2, p3, p4}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p2

    const/4 p3, 0x2

    invoke-virtual {p2, p3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v2

    if-eqz v2, :cond_77

    invoke-virtual {p2, p3, p4}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p3

    invoke-static {v0, p3}, Lw0/e;->a(Landroidx/appcompat/widget/k;Z)V

    :cond_77
    invoke-virtual {p2, p4}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p3

    if-eqz p3, :cond_88

    invoke-virtual {p2, p4, p4}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p3

    if-eqz p3, :cond_88

    invoke-static {p3, p1}, Lcc/f;->d(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_8c

    :cond_88
    invoke-virtual {p2, p4}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    :goto_8c
    invoke-virtual {v0, p1}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    iput-object v0, p0, Landroidx/appcompat/widget/f0;->z:Landroidx/appcompat/widget/k;

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setInputMethodMode(I)V

    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/widget/f0;->z:Landroidx/appcompat/widget/k;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v0

    return v0
.end method

.method public final b()I
    .registers 2

    iget v0, p0, Landroidx/appcompat/widget/f0;->f:I

    return v0
.end method

.method public final d(I)V
    .registers 2

    iput p1, p0, Landroidx/appcompat/widget/f0;->f:I

    return-void
.end method

.method public final dismiss()V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/widget/f0;->z:Landroidx/appcompat/widget/k;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    iput-object v1, p0, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    iget-object v0, p0, Landroidx/appcompat/widget/f0;->v:Landroid/os/Handler;

    iget-object v1, p0, Landroidx/appcompat/widget/f0;->r:Landroidx/appcompat/widget/f0$g;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final f()Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/widget/f0;->z:Landroidx/appcompat/widget/k;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method public final h(I)V
    .registers 2

    iput p1, p0, Landroidx/appcompat/widget/f0;->g:I

    const/4 p1, 0x1

    iput-boolean p1, p0, Landroidx/appcompat/widget/f0;->i:Z

    return-void
.end method

.method public final k()I
    .registers 2

    iget-boolean v0, p0, Landroidx/appcompat/widget/f0;->i:Z

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    iget v0, p0, Landroidx/appcompat/widget/f0;->g:I

    return v0
.end method

.method public l(Landroid/widget/ListAdapter;)V
    .registers 4

    iget-object v0, p0, Landroidx/appcompat/widget/f0;->n:Landroidx/appcompat/widget/f0$d;

    if-nez v0, :cond_c

    new-instance v0, Landroidx/appcompat/widget/f0$d;

    invoke-direct {v0, p0}, Landroidx/appcompat/widget/f0$d;-><init>(Landroidx/appcompat/widget/f0;)V

    iput-object v0, p0, Landroidx/appcompat/widget/f0;->n:Landroidx/appcompat/widget/f0$d;

    goto :goto_13

    :cond_c
    iget-object v1, p0, Landroidx/appcompat/widget/f0;->b:Landroid/widget/ListAdapter;

    if-eqz v1, :cond_13

    invoke-interface {v1, v0}, Landroid/widget/Adapter;->unregisterDataSetObserver(Landroid/database/DataSetObserver;)V

    :cond_13
    :goto_13
    iput-object p1, p0, Landroidx/appcompat/widget/f0;->b:Landroid/widget/ListAdapter;

    if-eqz p1, :cond_1c

    iget-object v0, p0, Landroidx/appcompat/widget/f0;->n:Landroidx/appcompat/widget/f0$d;

    invoke-interface {p1, v0}, Landroid/widget/Adapter;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    :cond_1c
    iget-object p1, p0, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    if-eqz p1, :cond_25

    iget-object v0, p0, Landroidx/appcompat/widget/f0;->b:Landroid/widget/ListAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/AbsListView;->setAdapter(Landroid/widget/ListAdapter;)V

    :cond_25
    return-void
.end method

.method public final n()Landroid/widget/ListView;
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    return-object v0
.end method

.method public final o(Landroid/graphics/drawable/Drawable;)V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/widget/f0;->z:Landroidx/appcompat/widget/k;

    invoke-virtual {v0, p1}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public p(Landroid/content/Context;Z)Landroidx/appcompat/widget/DropDownListView;
    .registers 4

    new-instance v0, Landroidx/appcompat/widget/DropDownListView;

    invoke-direct {v0, p1, p2}, Landroidx/appcompat/widget/DropDownListView;-><init>(Landroid/content/Context;Z)V

    return-object v0
.end method

.method public final q(I)V
    .registers 4

    iget-object v0, p0, Landroidx/appcompat/widget/f0;->z:Landroidx/appcompat/widget/k;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_16

    iget-object v1, p0, Landroidx/appcompat/widget/f0;->w:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z

    iget v0, v1, Landroid/graphics/Rect;->left:I

    iget v1, v1, Landroid/graphics/Rect;->right:I

    add-int/2addr v0, v1

    add-int/2addr v0, p1

    iput v0, p0, Landroidx/appcompat/widget/f0;->e:I

    return-void

    :cond_16
    iput p1, p0, Landroidx/appcompat/widget/f0;->e:I

    return-void
.end method

.method public final show()V
    .registers 15

    iget-object v0, p0, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    iget-object v1, p0, Landroidx/appcompat/widget/f0;->a:Landroid/content/Context;

    const/4 v2, 0x1

    iget-object v3, p0, Landroidx/appcompat/widget/f0;->z:Landroidx/appcompat/widget/k;

    if-nez v0, :cond_48

    iget-boolean v0, p0, Landroidx/appcompat/widget/f0;->y:Z

    xor-int/2addr v0, v2

    invoke-virtual {p0, v1, v0}, Landroidx/appcompat/widget/f0;->p(Landroid/content/Context;Z)Landroidx/appcompat/widget/DropDownListView;

    move-result-object v0

    iput-object v0, p0, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    iget-object v4, p0, Landroidx/appcompat/widget/f0;->b:Landroid/widget/ListAdapter;

    invoke-virtual {v0, v4}, Landroid/widget/AbsListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    iget-object v4, p0, Landroidx/appcompat/widget/f0;->p:Landroid/widget/AdapterView$OnItemClickListener;

    invoke-virtual {v0, v4}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setFocusable(Z)V

    iget-object v0, p0, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    iget-object v0, p0, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    new-instance v4, Landroidx/appcompat/widget/e0;

    invoke-direct {v4, p0}, Landroidx/appcompat/widget/e0;-><init>(Landroidx/appcompat/widget/f0;)V

    invoke-virtual {v0, v4}, Landroid/widget/AdapterView;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    iget-object v0, p0, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    iget-object v4, p0, Landroidx/appcompat/widget/f0;->t:Landroidx/appcompat/widget/f0$e;

    invoke-virtual {v0, v4}, Landroid/widget/AbsListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    iget-object v0, p0, Landroidx/appcompat/widget/f0;->q:Landroid/widget/AdapterView$OnItemSelectedListener;

    if-eqz v0, :cond_42

    iget-object v4, p0, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    invoke-virtual {v4, v0}, Landroid/widget/AdapterView;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    :cond_42
    iget-object v0, p0, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    invoke-virtual {v3, v0}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    goto :goto_4e

    :cond_48
    invoke-virtual {v3}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    :goto_4e
    invoke-virtual {v3}, Landroid/widget/PopupWindow;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iget-object v4, p0, Landroidx/appcompat/widget/f0;->w:Landroid/graphics/Rect;

    const/4 v5, 0x0

    if-eqz v0, :cond_67

    invoke-virtual {v0, v4}, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z

    iget v0, v4, Landroid/graphics/Rect;->top:I

    iget v6, v4, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v6, v0

    iget-boolean v7, p0, Landroidx/appcompat/widget/f0;->i:Z

    if-nez v7, :cond_6b

    neg-int v0, v0

    iput v0, p0, Landroidx/appcompat/widget/f0;->g:I

    goto :goto_6b

    :cond_67
    invoke-virtual {v4}, Landroid/graphics/Rect;->setEmpty()V

    const/4 v6, 0x0

    :cond_6b
    :goto_6b
    invoke-virtual {v3}, Landroid/widget/PopupWindow;->getInputMethodMode()I

    move-result v0

    const/4 v7, 0x2

    if-ne v0, v7, :cond_74

    const/4 v0, 0x1

    goto :goto_75

    :cond_74
    const/4 v0, 0x0

    :goto_75
    iget-object v8, p0, Landroidx/appcompat/widget/f0;->o:Landroid/view/View;

    iget v9, p0, Landroidx/appcompat/widget/f0;->g:I

    sget v10, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v11, 0x17

    const-string v12, "ListPopupWindow"

    if-gt v10, v11, :cond_ab

    sget-object v10, Landroidx/appcompat/widget/f0;->B:Ljava/lang/reflect/Method;

    if-eqz v10, :cond_a6

    :try_start_85
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v13, 0x3

    new-array v13, v13, [Ljava/lang/Object;

    aput-object v8, v13, v5

    aput-object v11, v13, v2

    aput-object v0, v13, v7

    invoke-virtual {v10, v3, v13}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_a0
    .catch Ljava/lang/Exception; {:try_start_85 .. :try_end_a0} :catch_a1

    goto :goto_af

    :catch_a1
    const-string v0, "Could not call getMaxAvailableHeightMethod(View, int, boolean) on PopupWindow. Using the public version."

    invoke-static {v12, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a6
    invoke-virtual {v3, v8, v9}, Landroid/widget/PopupWindow;->getMaxAvailableHeight(Landroid/view/View;I)I

    move-result v0

    goto :goto_af

    :cond_ab
    invoke-static {v3, v8, v9, v0}, Landroidx/appcompat/widget/f0$a;->a(Landroid/widget/PopupWindow;Landroid/view/View;IZ)I

    move-result v0

    :goto_af
    iget v8, p0, Landroidx/appcompat/widget/f0;->d:I

    const/4 v9, -0x2

    const/4 v10, -0x1

    if-ne v8, v10, :cond_b7

    add-int/2addr v0, v6

    goto :goto_108

    :cond_b7
    iget v11, p0, Landroidx/appcompat/widget/f0;->e:I

    if-eq v11, v9, :cond_d9

    const/high16 v13, 0x40000000    # 2.0f

    if-eq v11, v10, :cond_c4

    invoke-static {v11, v13}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    goto :goto_ef

    :cond_c4
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v11, v4, Landroid/graphics/Rect;->left:I

    iget v4, v4, Landroid/graphics/Rect;->right:I

    add-int/2addr v11, v4

    sub-int/2addr v1, v11

    invoke-static {v1, v13}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    goto :goto_ef

    :cond_d9
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v11, v4, Landroid/graphics/Rect;->left:I

    iget v4, v4, Landroid/graphics/Rect;->right:I

    add-int/2addr v11, v4

    sub-int/2addr v1, v11

    const/high16 v4, -0x80000000

    invoke-static {v1, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    :goto_ef
    iget-object v4, p0, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    invoke-virtual {v4, v1, v0}, Landroidx/appcompat/widget/DropDownListView;->a(II)I

    move-result v0

    if-lez v0, :cond_106

    iget-object v1, p0, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    invoke-virtual {v1}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    iget-object v4, p0, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    invoke-virtual {v4}, Landroid/view/View;->getPaddingBottom()I

    move-result v4

    add-int/2addr v4, v1

    add-int/2addr v4, v6

    goto :goto_107

    :cond_106
    const/4 v4, 0x0

    :goto_107
    add-int/2addr v0, v4

    :goto_108
    invoke-virtual {v3}, Landroid/widget/PopupWindow;->getInputMethodMode()I

    move-result v1

    if-ne v1, v7, :cond_110

    const/4 v1, 0x1

    goto :goto_111

    :cond_110
    const/4 v1, 0x0

    :goto_111
    iget v4, p0, Landroidx/appcompat/widget/f0;->h:I

    invoke-static {v3, v4}, Lw0/e;->b(Landroid/widget/PopupWindow;I)V

    invoke-virtual {v3}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v4

    if-eqz v4, :cond_171

    iget-object v4, p0, Landroidx/appcompat/widget/f0;->o:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v4

    if-nez v4, :cond_126

    goto/16 :goto_209

    :cond_126
    iget v4, p0, Landroidx/appcompat/widget/f0;->e:I

    if-ne v4, v10, :cond_12c

    const/4 v4, -0x1

    goto :goto_134

    :cond_12c
    if-ne v4, v9, :cond_134

    iget-object v4, p0, Landroidx/appcompat/widget/f0;->o:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v4

    :cond_134
    :goto_134
    if-ne v8, v10, :cond_157

    if-eqz v1, :cond_13a

    move v8, v0

    goto :goto_13b

    :cond_13a
    const/4 v8, -0x1

    :goto_13b
    if-eqz v1, :cond_14b

    iget v0, p0, Landroidx/appcompat/widget/f0;->e:I

    if-ne v0, v10, :cond_143

    const/4 v0, -0x1

    goto :goto_144

    :cond_143
    const/4 v0, 0x0

    :goto_144
    invoke-virtual {v3, v0}, Landroid/widget/PopupWindow;->setWidth(I)V

    invoke-virtual {v3, v5}, Landroid/widget/PopupWindow;->setHeight(I)V

    goto :goto_15a

    :cond_14b
    iget v0, p0, Landroidx/appcompat/widget/f0;->e:I

    if-ne v0, v10, :cond_150

    const/4 v5, -0x1

    :cond_150
    invoke-virtual {v3, v5}, Landroid/widget/PopupWindow;->setWidth(I)V

    invoke-virtual {v3, v10}, Landroid/widget/PopupWindow;->setHeight(I)V

    goto :goto_15a

    :cond_157
    if-ne v8, v9, :cond_15a

    move v8, v0

    :cond_15a
    :goto_15a
    invoke-virtual {v3, v2}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    move v0, v4

    iget-object v4, p0, Landroidx/appcompat/widget/f0;->o:Landroid/view/View;

    iget v5, p0, Landroidx/appcompat/widget/f0;->f:I

    iget v6, p0, Landroidx/appcompat/widget/f0;->g:I

    if-gez v0, :cond_168

    const/4 v7, -0x1

    goto :goto_169

    :cond_168
    move v7, v0

    :goto_169
    if-gez v8, :cond_16c

    const/4 v8, -0x1

    :cond_16c
    invoke-virtual/range {v3 .. v8}, Landroid/widget/PopupWindow;->update(Landroid/view/View;IIII)V

    goto/16 :goto_209

    :cond_171
    iget v1, p0, Landroidx/appcompat/widget/f0;->e:I

    if-ne v1, v10, :cond_177

    const/4 v1, -0x1

    goto :goto_17f

    :cond_177
    if-ne v1, v9, :cond_17f

    iget-object v1, p0, Landroidx/appcompat/widget/f0;->o:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    :cond_17f
    :goto_17f
    if-ne v8, v10, :cond_183

    const/4 v8, -0x1

    goto :goto_186

    :cond_183
    if-ne v8, v9, :cond_186

    move v8, v0

    :cond_186
    :goto_186
    invoke-virtual {v3, v1}, Landroid/widget/PopupWindow;->setWidth(I)V

    invoke-virtual {v3, v8}, Landroid/widget/PopupWindow;->setHeight(I)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-gt v0, v1, :cond_1a6

    sget-object v0, Landroidx/appcompat/widget/f0;->A:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_1a9

    :try_start_196
    new-array v4, v2, [Ljava/lang/Object;

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v6, v4, v5

    invoke-virtual {v0, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_19f
    .catch Ljava/lang/Exception; {:try_start_196 .. :try_end_19f} :catch_1a0

    goto :goto_1a9

    :catch_1a0
    const-string v0, "Could not call setClipToScreenEnabled() on PopupWindow. Oh well."

    invoke-static {v12, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1a9

    :cond_1a6
    invoke-static {v3, v2}, Landroidx/appcompat/widget/f0$b;->b(Landroid/widget/PopupWindow;Z)V

    :cond_1a9
    :goto_1a9
    invoke-virtual {v3, v2}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    iget-object v0, p0, Landroidx/appcompat/widget/f0;->s:Landroidx/appcompat/widget/f0$f;

    invoke-virtual {v3, v0}, Landroid/widget/PopupWindow;->setTouchInterceptor(Landroid/view/View$OnTouchListener;)V

    iget-boolean v0, p0, Landroidx/appcompat/widget/f0;->k:Z

    if-eqz v0, :cond_1ba

    iget-boolean v0, p0, Landroidx/appcompat/widget/f0;->j:Z

    invoke-static {v3, v0}, Lw0/e;->a(Landroidx/appcompat/widget/k;Z)V

    :cond_1ba
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-gt v0, v1, :cond_1d3

    sget-object v0, Landroidx/appcompat/widget/f0;->C:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_1d8

    :try_start_1c2
    iget-object v1, p0, Landroidx/appcompat/widget/f0;->x:Landroid/graphics/Rect;

    new-array v4, v2, [Ljava/lang/Object;

    aput-object v1, v4, v5

    invoke-virtual {v0, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1cb
    .catch Ljava/lang/Exception; {:try_start_1c2 .. :try_end_1cb} :catch_1cc

    goto :goto_1d8

    :catch_1cc
    move-exception v0

    const-string v1, "Could not invoke setEpicenterBounds on PopupWindow"

    invoke-static {v12, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1d8

    :cond_1d3
    iget-object v0, p0, Landroidx/appcompat/widget/f0;->x:Landroid/graphics/Rect;

    invoke-static {v3, v0}, Landroidx/appcompat/widget/f0$b;->a(Landroid/widget/PopupWindow;Landroid/graphics/Rect;)V

    :cond_1d8
    :goto_1d8
    iget-object v0, p0, Landroidx/appcompat/widget/f0;->o:Landroid/view/View;

    iget v1, p0, Landroidx/appcompat/widget/f0;->f:I

    iget v4, p0, Landroidx/appcompat/widget/f0;->g:I

    iget v5, p0, Landroidx/appcompat/widget/f0;->l:I

    invoke-virtual {v3, v0, v1, v4, v5}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;III)V

    iget-object v0, p0, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    invoke-virtual {v0, v10}, Landroid/widget/AdapterView;->setSelection(I)V

    iget-boolean v0, p0, Landroidx/appcompat/widget/f0;->y:Z

    if-eqz v0, :cond_1f4

    iget-object v0, p0, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    invoke-virtual {v0}, Landroidx/appcompat/widget/DropDownListView;->isInTouchMode()Z

    move-result v0

    if-eqz v0, :cond_1fe

    :cond_1f4
    iget-object v0, p0, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    if-eqz v0, :cond_1fe

    invoke-virtual {v0, v2}, Landroidx/appcompat/widget/DropDownListView;->setListSelectionHidden(Z)V

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    :cond_1fe
    iget-boolean v0, p0, Landroidx/appcompat/widget/f0;->y:Z

    if-nez v0, :cond_209

    iget-object v0, p0, Landroidx/appcompat/widget/f0;->v:Landroid/os/Handler;

    iget-object v1, p0, Landroidx/appcompat/widget/f0;->u:Landroidx/appcompat/widget/f0$c;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_209
    :goto_209
    return-void
.end method

###### Class androidx.appcompat.widget.f0.a (androidx.appcompat.widget.f0$a)
.class public final Landroidx/appcompat/widget/f0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method public static a(Landroid/widget/PopupWindow;Landroid/view/View;IZ)I
    .registers 4

    invoke-virtual {p0, p1, p2, p3}, Landroid/widget/PopupWindow;->getMaxAvailableHeight(Landroid/view/View;IZ)I

    move-result p0

    return p0
.end method

###### Class androidx.appcompat.widget.f0.b (androidx.appcompat.widget.f0$b)
.class public final Landroidx/appcompat/widget/f0$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# direct methods
.method public static a(Landroid/widget/PopupWindow;Landroid/graphics/Rect;)V
    .registers 2

    invoke-virtual {p0, p1}, Landroid/widget/PopupWindow;->setEpicenterBounds(Landroid/graphics/Rect;)V

    return-void
.end method

.method public static b(Landroid/widget/PopupWindow;Z)V
    .registers 2

    invoke-virtual {p0, p1}, Landroid/widget/PopupWindow;->setIsClippedToScreen(Z)V

    return-void
.end method

###### Class androidx.appcompat.widget.f0.c (androidx.appcompat.widget.f0$c)
.class public final Landroidx/appcompat/widget/f0$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "c"
.end annotation


# instance fields
.field public final synthetic a:Landroidx/appcompat/widget/f0;


# direct methods
.method public constructor <init>(Landroidx/appcompat/widget/f0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/widget/f0$c;->a:Landroidx/appcompat/widget/f0;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/widget/f0$c;->a:Landroidx/appcompat/widget/f0;

    iget-object v0, v0, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    if-eqz v0, :cond_d

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/DropDownListView;->setListSelectionHidden(Z)V

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    :cond_d
    return-void
.end method

###### Class androidx.appcompat.widget.f0.d (androidx.appcompat.widget.f0$d)
.class public final Landroidx/appcompat/widget/f0$d;
.super Landroid/database/DataSetObserver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "d"
.end annotation


# instance fields
.field public final synthetic a:Landroidx/appcompat/widget/f0;


# direct methods
.method public constructor <init>(Landroidx/appcompat/widget/f0;)V
    .registers 2

    iput-object p1, p0, Landroidx/appcompat/widget/f0$d;->a:Landroidx/appcompat/widget/f0;

    invoke-direct {p0}, Landroid/database/DataSetObserver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onChanged()V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/widget/f0$d;->a:Landroidx/appcompat/widget/f0;

    iget-object v1, v0, Landroidx/appcompat/widget/f0;->z:Landroidx/appcompat/widget/k;

    invoke-virtual {v1}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-virtual {v0}, Landroidx/appcompat/widget/f0;->show()V

    :cond_d
    return-void
.end method

.method public final onInvalidated()V
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/widget/f0$d;->a:Landroidx/appcompat/widget/f0;

    invoke-virtual {v0}, Landroidx/appcompat/widget/f0;->dismiss()V

    return-void
.end method

###### Class androidx.appcompat.widget.f0.e (androidx.appcompat.widget.f0$e)
.class public final Landroidx/appcompat/widget/f0$e;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AbsListView$OnScrollListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "e"
.end annotation


# instance fields
.field public final synthetic a:Landroidx/appcompat/widget/f0;


# direct methods
.method public constructor <init>(Landroidx/appcompat/widget/f0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/widget/f0$e;->a:Landroidx/appcompat/widget/f0;

    return-void
.end method


# virtual methods
.method public final onScroll(Landroid/widget/AbsListView;III)V
    .registers 5

    return-void
.end method

.method public final onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .registers 6

    iget-object p1, p0, Landroidx/appcompat/widget/f0$e;->a:Landroidx/appcompat/widget/f0;

    iget-object v0, p1, Landroidx/appcompat/widget/f0;->r:Landroidx/appcompat/widget/f0$g;

    iget-object v1, p1, Landroidx/appcompat/widget/f0;->z:Landroidx/appcompat/widget/k;

    const/4 v2, 0x1

    if-ne p2, v2, :cond_1f

    invoke-virtual {v1}, Landroid/widget/PopupWindow;->getInputMethodMode()I

    move-result p2

    const/4 v2, 0x2

    if-ne p2, v2, :cond_11

    return-void

    :cond_11
    invoke-virtual {v1}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_1f

    iget-object p1, p1, Landroidx/appcompat/widget/f0;->v:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Landroidx/appcompat/widget/f0$g;->run()V

    :cond_1f
    return-void
.end method

###### Class androidx.appcompat.widget.f0.f (androidx.appcompat.widget.f0$f)
.class public final Landroidx/appcompat/widget/f0$f;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "f"
.end annotation


# instance fields
.field public final synthetic a:Landroidx/appcompat/widget/f0;


# direct methods
.method public constructor <init>(Landroidx/appcompat/widget/f0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/widget/f0$f;->a:Landroidx/appcompat/widget/f0;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 8

    iget-object p1, p0, Landroidx/appcompat/widget/f0$f;->a:Landroidx/appcompat/widget/f0;

    iget-object v0, p1, Landroidx/appcompat/widget/f0;->r:Landroidx/appcompat/widget/f0$g;

    iget-object v1, p1, Landroidx/appcompat/widget/f0;->v:Landroid/os/Handler;

    iget-object p1, p1, Landroidx/appcompat/widget/f0;->z:Landroidx/appcompat/widget/k;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    float-to-int v3, v3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    float-to-int p2, p2

    if-nez v2, :cond_36

    if-eqz p1, :cond_36

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v4

    if-eqz v4, :cond_36

    if-ltz v3, :cond_36

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->getWidth()I

    move-result v4

    if-ge v3, v4, :cond_36

    if-ltz p2, :cond_36

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->getHeight()I

    move-result p1

    if-ge p2, p1, :cond_36

    const-wide/16 p1, 0xfa

    invoke-virtual {v1, v0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_3c

    :cond_36
    const/4 p1, 0x1

    if-ne v2, p1, :cond_3c

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_3c
    :goto_3c
    const/4 p1, 0x0

    return p1
.end method

###### Class androidx.appcompat.widget.f0.g (androidx.appcompat.widget.f0$g)
.class public final Landroidx/appcompat/widget/f0$g;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "g"
.end annotation


# instance fields
.field public final synthetic a:Landroidx/appcompat/widget/f0;


# direct methods
.method public constructor <init>(Landroidx/appcompat/widget/f0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/widget/f0$g;->a:Landroidx/appcompat/widget/f0;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Landroidx/appcompat/widget/f0$g;->a:Landroidx/appcompat/widget/f0;

    iget-object v1, v0, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    if-eqz v1, :cond_2d

    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_2d

    iget-object v1, v0, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    invoke-virtual {v1}, Landroid/widget/AdapterView;->getCount()I

    move-result v1

    iget-object v2, v0, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-le v1, v2, :cond_2d

    iget-object v1, v0, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    iget v2, v0, Landroidx/appcompat/widget/f0;->m:I

    if-gt v1, v2, :cond_2d

    iget-object v1, v0, Landroidx/appcompat/widget/f0;->z:Landroidx/appcompat/widget/k;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/widget/PopupWindow;->setInputMethodMode(I)V

    invoke-virtual {v0}, Landroidx/appcompat/widget/f0;->show()V

    :cond_2d
    return-void
.end method
