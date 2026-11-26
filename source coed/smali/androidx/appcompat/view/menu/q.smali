###### Class androidx.appcompat.view.menu.q (androidx.appcompat.view.menu.q)
.class public final Landroidx/appcompat/view/menu/q;
.super Landroidx/appcompat/view/menu/k;

# interfaces
.implements Landroid/widget/PopupWindow$OnDismissListener;
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final b:Landroid/content/Context;

.field public final c:Landroidx/appcompat/view/menu/h;

.field public final d:Landroidx/appcompat/view/menu/g;

.field public final e:Z

.field public final f:I

.field public final g:I

.field public final h:Landroidx/appcompat/widget/MenuPopupWindow;

.field public final i:Landroidx/appcompat/view/menu/q$a;

.field public final j:Landroidx/appcompat/view/menu/q$b;

.field public k:Landroid/widget/PopupWindow$OnDismissListener;

.field public l:Landroid/view/View;

.field public m:Landroid/view/View;

.field public n:Landroidx/appcompat/view/menu/m$a;

.field public o:Landroid/view/ViewTreeObserver;

.field public p:Z

.field public q:Z

.field public r:I

.field public s:I

.field public t:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroidx/appcompat/view/menu/h;Landroid/view/View;IZ)V
    .registers 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroidx/appcompat/view/menu/q$a;

    invoke-direct {v0, p0}, Landroidx/appcompat/view/menu/q$a;-><init>(Landroidx/appcompat/view/menu/q;)V

    iput-object v0, p0, Landroidx/appcompat/view/menu/q;->i:Landroidx/appcompat/view/menu/q$a;

    new-instance v0, Landroidx/appcompat/view/menu/q$b;

    invoke-direct {v0, p0}, Landroidx/appcompat/view/menu/q$b;-><init>(Landroidx/appcompat/view/menu/q;)V

    iput-object v0, p0, Landroidx/appcompat/view/menu/q;->j:Landroidx/appcompat/view/menu/q$b;

    const/4 v0, 0x0

    iput v0, p0, Landroidx/appcompat/view/menu/q;->s:I

    iput-object p1, p0, Landroidx/appcompat/view/menu/q;->b:Landroid/content/Context;

    iput-object p2, p0, Landroidx/appcompat/view/menu/q;->c:Landroidx/appcompat/view/menu/h;

    iput-boolean p5, p0, Landroidx/appcompat/view/menu/q;->e:Z

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    new-instance v2, Landroidx/appcompat/view/menu/g;

    const v3, 0x7f0d0013

    invoke-direct {v2, p2, v1, p5, v3}, Landroidx/appcompat/view/menu/g;-><init>(Landroidx/appcompat/view/menu/h;Landroid/view/LayoutInflater;ZI)V

    iput-object v2, p0, Landroidx/appcompat/view/menu/q;->d:Landroidx/appcompat/view/menu/g;

    iput p4, p0, Landroidx/appcompat/view/menu/q;->g:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p5

    invoke-virtual {p5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    div-int/lit8 v1, v1, 0x2

    const v2, 0x7f070017

    invoke-virtual {p5, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p5

    invoke-static {v1, p5}, Ljava/lang/Math;->max(II)I

    move-result p5

    iput p5, p0, Landroidx/appcompat/view/menu/q;->f:I

    iput-object p3, p0, Landroidx/appcompat/view/menu/q;->l:Landroid/view/View;

    new-instance p3, Landroidx/appcompat/widget/MenuPopupWindow;

    const/4 p5, 0x0

    invoke-direct {p3, p1, p5, p4, v0}, Landroidx/appcompat/widget/f0;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    iput-object p3, p0, Landroidx/appcompat/view/menu/q;->h:Landroidx/appcompat/widget/MenuPopupWindow;

    invoke-virtual {p2, p0, p1}, Landroidx/appcompat/view/menu/h;->b(Landroidx/appcompat/view/menu/m;Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 2

    iget-boolean v0, p0, Landroidx/appcompat/view/menu/q;->p:Z

    if-nez v0, :cond_10

    iget-object v0, p0, Landroidx/appcompat/view/menu/q;->h:Landroidx/appcompat/widget/MenuPopupWindow;

    iget-object v0, v0, Landroidx/appcompat/widget/f0;->z:Landroidx/appcompat/widget/k;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    return v0

    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method public final b(Landroidx/appcompat/view/menu/h;Z)V
    .registers 4

    iget-object v0, p0, Landroidx/appcompat/view/menu/q;->c:Landroidx/appcompat/view/menu/h;

    if-eq p1, v0, :cond_5

    goto :goto_f

    :cond_5
    invoke-virtual {p0}, Landroidx/appcompat/view/menu/q;->dismiss()V

    iget-object v0, p0, Landroidx/appcompat/view/menu/q;->n:Landroidx/appcompat/view/menu/m$a;

    if-eqz v0, :cond_f

    invoke-interface {v0, p1, p2}, Landroidx/appcompat/view/menu/m$a;->b(Landroidx/appcompat/view/menu/h;Z)V

    :cond_f
    :goto_f
    return-void
.end method

.method public final c(Landroidx/appcompat/view/menu/m$a;)V
    .registers 2

    iput-object p1, p0, Landroidx/appcompat/view/menu/q;->n:Landroidx/appcompat/view/menu/m$a;

    return-void
.end method

.method public final dismiss()V
    .registers 2

    invoke-virtual {p0}, Landroidx/appcompat/view/menu/q;->a()Z

    move-result v0

    if-eqz v0, :cond_b

    iget-object v0, p0, Landroidx/appcompat/view/menu/q;->h:Landroidx/appcompat/widget/MenuPopupWindow;

    invoke-virtual {v0}, Landroidx/appcompat/widget/f0;->dismiss()V

    :cond_b
    return-void
.end method

.method public final e()V
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/appcompat/view/menu/q;->q:Z

    iget-object v0, p0, Landroidx/appcompat/view/menu/q;->d:Landroidx/appcompat/view/menu/g;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Landroidx/appcompat/view/menu/g;->notifyDataSetChanged()V

    :cond_a
    return-void
.end method

.method public final f(Landroidx/appcompat/view/menu/s;)Z
    .registers 11

    invoke-virtual {p1}, Landroidx/appcompat/view/menu/h;->hasVisibleItems()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8d

    new-instance v2, Landroidx/appcompat/view/menu/l;

    iget-object v5, p0, Landroidx/appcompat/view/menu/q;->m:Landroid/view/View;

    iget v7, p0, Landroidx/appcompat/view/menu/q;->g:I

    const/4 v8, 0x0

    iget-object v3, p0, Landroidx/appcompat/view/menu/q;->b:Landroid/content/Context;

    iget-boolean v6, p0, Landroidx/appcompat/view/menu/q;->e:Z

    move-object v4, p1

    invoke-direct/range {v2 .. v8}, Landroidx/appcompat/view/menu/l;-><init>(Landroid/content/Context;Landroidx/appcompat/view/menu/h;Landroid/view/View;ZII)V

    iget-object p1, p0, Landroidx/appcompat/view/menu/q;->n:Landroidx/appcompat/view/menu/m$a;

    iput-object p1, v2, Landroidx/appcompat/view/menu/l;->h:Landroidx/appcompat/view/menu/m$a;

    iget-object v0, v2, Landroidx/appcompat/view/menu/l;->i:Landroidx/appcompat/view/menu/k;

    if-eqz v0, :cond_21

    invoke-interface {v0, p1}, Landroidx/appcompat/view/menu/m;->c(Landroidx/appcompat/view/menu/m$a;)V

    :cond_21
    iget-object p1, v4, Landroidx/appcompat/view/menu/h;->f:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v0, 0x0

    :goto_28
    const/4 v3, 0x1

    if-ge v0, p1, :cond_40

    invoke-virtual {v4, v0}, Landroidx/appcompat/view/menu/h;->getItem(I)Landroid/view/MenuItem;

    move-result-object v5

    invoke-interface {v5}, Landroid/view/MenuItem;->isVisible()Z

    move-result v6

    if-eqz v6, :cond_3d

    invoke-interface {v5}, Landroid/view/MenuItem;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    if-eqz v5, :cond_3d

    const/4 p1, 0x1

    goto :goto_41

    :cond_3d
    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    :cond_40
    const/4 p1, 0x0

    :goto_41
    iput-boolean p1, v2, Landroidx/appcompat/view/menu/l;->g:Z

    iget-object v0, v2, Landroidx/appcompat/view/menu/l;->i:Landroidx/appcompat/view/menu/k;

    if-eqz v0, :cond_4a

    invoke-virtual {v0, p1}, Landroidx/appcompat/view/menu/k;->m(Z)V

    :cond_4a
    iget-object p1, p0, Landroidx/appcompat/view/menu/q;->k:Landroid/widget/PopupWindow$OnDismissListener;

    iput-object p1, v2, Landroidx/appcompat/view/menu/l;->j:Landroid/widget/PopupWindow$OnDismissListener;

    const/4 p1, 0x0

    iput-object p1, p0, Landroidx/appcompat/view/menu/q;->k:Landroid/widget/PopupWindow$OnDismissListener;

    iget-object p1, p0, Landroidx/appcompat/view/menu/q;->c:Landroidx/appcompat/view/menu/h;

    invoke-virtual {p1, v1}, Landroidx/appcompat/view/menu/h;->c(Z)V

    iget-object p1, p0, Landroidx/appcompat/view/menu/q;->h:Landroidx/appcompat/widget/MenuPopupWindow;

    iget v0, p1, Landroidx/appcompat/widget/f0;->f:I

    invoke-virtual {p1}, Landroidx/appcompat/widget/f0;->k()I

    move-result p1

    iget v5, p0, Landroidx/appcompat/view/menu/q;->s:I

    iget-object v6, p0, Landroidx/appcompat/view/menu/q;->l:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getLayoutDirection()I

    move-result v6

    invoke-static {v5, v6}, Landroid/view/Gravity;->getAbsoluteGravity(II)I

    move-result v5

    and-int/lit8 v5, v5, 0x7

    const/4 v6, 0x5

    if-ne v5, v6, :cond_76

    iget-object v5, p0, Landroidx/appcompat/view/menu/q;->l:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v5

    add-int/2addr v0, v5

    :cond_76
    invoke-virtual {v2}, Landroidx/appcompat/view/menu/l;->b()Z

    move-result v5

    if-eqz v5, :cond_7d

    goto :goto_85

    :cond_7d
    iget-object v5, v2, Landroidx/appcompat/view/menu/l;->e:Landroid/view/View;

    if-nez v5, :cond_82

    goto :goto_8d

    :cond_82
    invoke-virtual {v2, v0, p1, v3, v3}, Landroidx/appcompat/view/menu/l;->d(IIZZ)V

    :goto_85
    iget-object p1, p0, Landroidx/appcompat/view/menu/q;->n:Landroidx/appcompat/view/menu/m$a;

    if-eqz p1, :cond_8c

    invoke-interface {p1, v4}, Landroidx/appcompat/view/menu/m$a;->c(Landroidx/appcompat/view/menu/h;)Z

    :cond_8c
    return v3

    :cond_8d
    :goto_8d
    return v1
.end method

.method public final h()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final j(Landroidx/appcompat/view/menu/h;)V
    .registers 2

    return-void
.end method

.method public final l(Landroid/view/View;)V
    .registers 2

    iput-object p1, p0, Landroidx/appcompat/view/menu/q;->l:Landroid/view/View;

    return-void
.end method

.method public final m(Z)V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/view/menu/q;->d:Landroidx/appcompat/view/menu/g;

    iput-boolean p1, v0, Landroidx/appcompat/view/menu/g;->c:Z

    return-void
.end method

.method public final n()Landroid/widget/ListView;
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/view/menu/q;->h:Landroidx/appcompat/widget/MenuPopupWindow;

    iget-object v0, v0, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    return-object v0
.end method

.method public final o(I)V
    .registers 2

    iput p1, p0, Landroidx/appcompat/view/menu/q;->s:I

    return-void
.end method

.method public final onDismiss()V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/appcompat/view/menu/q;->p:Z

    iget-object v1, p0, Landroidx/appcompat/view/menu/q;->c:Landroidx/appcompat/view/menu/h;

    invoke-virtual {v1, v0}, Landroidx/appcompat/view/menu/h;->c(Z)V

    iget-object v0, p0, Landroidx/appcompat/view/menu/q;->o:Landroid/view/ViewTreeObserver;

    if-eqz v0, :cond_24

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v0

    if-nez v0, :cond_1a

    iget-object v0, p0, Landroidx/appcompat/view/menu/q;->m:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iput-object v0, p0, Landroidx/appcompat/view/menu/q;->o:Landroid/view/ViewTreeObserver;

    :cond_1a
    iget-object v0, p0, Landroidx/appcompat/view/menu/q;->o:Landroid/view/ViewTreeObserver;

    iget-object v1, p0, Landroidx/appcompat/view/menu/q;->i:Landroidx/appcompat/view/menu/q$a;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeGlobalOnLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/appcompat/view/menu/q;->o:Landroid/view/ViewTreeObserver;

    :cond_24
    iget-object v0, p0, Landroidx/appcompat/view/menu/q;->m:Landroid/view/View;

    iget-object v1, p0, Landroidx/appcompat/view/menu/q;->j:Landroidx/appcompat/view/menu/q$b;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    iget-object v0, p0, Landroidx/appcompat/view/menu/q;->k:Landroid/widget/PopupWindow$OnDismissListener;

    if-eqz v0, :cond_32

    invoke-interface {v0}, Landroid/widget/PopupWindow$OnDismissListener;->onDismiss()V

    :cond_32
    return-void
.end method

.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 4

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p3, 0x1

    if-ne p1, p3, :cond_f

    const/16 p1, 0x52

    if-ne p2, p1, :cond_f

    invoke-virtual {p0}, Landroidx/appcompat/view/menu/q;->dismiss()V

    return p3

    :cond_f
    const/4 p1, 0x0

    return p1
.end method

.method public final p(I)V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/view/menu/q;->h:Landroidx/appcompat/widget/MenuPopupWindow;

    iput p1, v0, Landroidx/appcompat/widget/f0;->f:I

    return-void
.end method

.method public final q(Landroid/widget/PopupWindow$OnDismissListener;)V
    .registers 2

    iput-object p1, p0, Landroidx/appcompat/view/menu/q;->k:Landroid/widget/PopupWindow$OnDismissListener;

    return-void
.end method

.method public final r(Z)V
    .registers 2

    iput-boolean p1, p0, Landroidx/appcompat/view/menu/q;->t:Z

    return-void
.end method

.method public final s(I)V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/view/menu/q;->h:Landroidx/appcompat/widget/MenuPopupWindow;

    invoke-virtual {v0, p1}, Landroidx/appcompat/widget/f0;->h(I)V

    return-void
.end method

.method public final show()V
    .registers 9

    invoke-virtual {p0}, Landroidx/appcompat/view/menu/q;->a()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    iget-boolean v0, p0, Landroidx/appcompat/view/menu/q;->p:Z

    if-nez v0, :cond_a9

    iget-object v0, p0, Landroidx/appcompat/view/menu/q;->l:Landroid/view/View;

    if-eqz v0, :cond_a9

    iput-object v0, p0, Landroidx/appcompat/view/menu/q;->m:Landroid/view/View;

    iget-object v0, p0, Landroidx/appcompat/view/menu/q;->h:Landroidx/appcompat/widget/MenuPopupWindow;

    iget-object v1, v0, Landroidx/appcompat/widget/f0;->z:Landroidx/appcompat/widget/k;

    iget-object v2, v0, Landroidx/appcompat/widget/f0;->z:Landroidx/appcompat/widget/k;

    invoke-virtual {v1, p0}, Landroid/widget/PopupWindow;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    iput-object p0, v0, Landroidx/appcompat/widget/f0;->p:Landroid/widget/AdapterView$OnItemClickListener;

    const/4 v1, 0x1

    iput-boolean v1, v0, Landroidx/appcompat/widget/f0;->y:Z

    invoke-virtual {v2, v1}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    iget-object v3, p0, Landroidx/appcompat/view/menu/q;->m:Landroid/view/View;

    iget-object v4, p0, Landroidx/appcompat/view/menu/q;->o:Landroid/view/ViewTreeObserver;

    const/4 v5, 0x0

    if-nez v4, :cond_2b

    const/4 v4, 0x1

    goto :goto_2c

    :cond_2b
    const/4 v4, 0x0

    :goto_2c
    invoke-virtual {v3}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v6

    iput-object v6, p0, Landroidx/appcompat/view/menu/q;->o:Landroid/view/ViewTreeObserver;

    if-eqz v4, :cond_39

    iget-object v4, p0, Landroidx/appcompat/view/menu/q;->i:Landroidx/appcompat/view/menu/q$a;

    invoke-virtual {v6, v4}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_39
    iget-object v4, p0, Landroidx/appcompat/view/menu/q;->j:Landroidx/appcompat/view/menu/q$b;

    invoke-virtual {v3, v4}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    iput-object v3, v0, Landroidx/appcompat/widget/f0;->o:Landroid/view/View;

    iget v3, p0, Landroidx/appcompat/view/menu/q;->s:I

    iput v3, v0, Landroidx/appcompat/widget/f0;->l:I

    iget-boolean v3, p0, Landroidx/appcompat/view/menu/q;->q:Z

    iget-object v4, p0, Landroidx/appcompat/view/menu/q;->b:Landroid/content/Context;

    iget-object v6, p0, Landroidx/appcompat/view/menu/q;->d:Landroidx/appcompat/view/menu/g;

    if-nez v3, :cond_56

    iget v3, p0, Landroidx/appcompat/view/menu/q;->f:I

    invoke-static {v6, v4, v3}, Landroidx/appcompat/view/menu/k;->k(Landroid/widget/ListAdapter;Landroid/content/Context;I)I

    move-result v3

    iput v3, p0, Landroidx/appcompat/view/menu/q;->r:I

    iput-boolean v1, p0, Landroidx/appcompat/view/menu/q;->q:Z

    :cond_56
    iget v1, p0, Landroidx/appcompat/view/menu/q;->r:I

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/f0;->q(I)V

    const/4 v1, 0x2

    invoke-virtual {v2, v1}, Landroid/widget/PopupWindow;->setInputMethodMode(I)V

    iget-object v1, p0, Landroidx/appcompat/view/menu/k;->a:Landroid/graphics/Rect;

    const/4 v2, 0x0

    if-eqz v1, :cond_6a

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    goto :goto_6b

    :cond_6a
    move-object v3, v2

    :goto_6b
    iput-object v3, v0, Landroidx/appcompat/widget/f0;->x:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroidx/appcompat/widget/f0;->show()V

    iget-object v1, v0, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    invoke-virtual {v1, p0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    iget-boolean v3, p0, Landroidx/appcompat/view/menu/q;->t:Z

    if-eqz v3, :cond_a2

    iget-object v3, p0, Landroidx/appcompat/view/menu/q;->c:Landroidx/appcompat/view/menu/h;

    iget-object v7, v3, Landroidx/appcompat/view/menu/h;->m:Ljava/lang/CharSequence;

    if-eqz v7, :cond_a2

    invoke-static {v4}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v4

    const v7, 0x7f0d0012

    invoke-virtual {v4, v7, v1, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/FrameLayout;

    const v7, 0x1020016

    invoke-virtual {v4, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    if-eqz v7, :cond_9c

    iget-object v3, v3, Landroidx/appcompat/view/menu/h;->m:Ljava/lang/CharSequence;

    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_9c
    invoke-virtual {v4, v5}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v1, v4, v2, v5}, Landroid/widget/ListView;->addHeaderView(Landroid/view/View;Ljava/lang/Object;Z)V

    :cond_a2
    invoke-virtual {v0, v6}, Landroidx/appcompat/widget/f0;->l(Landroid/widget/ListAdapter;)V

    invoke-virtual {v0}, Landroidx/appcompat/widget/f0;->show()V

    return-void

    :cond_a9
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "StandardMenuPopup cannot be used without an anchor"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class androidx.appcompat.view.menu.q.a (androidx.appcompat.view.menu.q$a)
.class public final Landroidx/appcompat/view/menu/q$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/appcompat/view/menu/q;


# direct methods
.method public constructor <init>(Landroidx/appcompat/view/menu/q;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/view/menu/q$a;->a:Landroidx/appcompat/view/menu/q;

    return-void
.end method


# virtual methods
.method public final onGlobalLayout()V
    .registers 4

    iget-object v0, p0, Landroidx/appcompat/view/menu/q$a;->a:Landroidx/appcompat/view/menu/q;

    iget-object v1, v0, Landroidx/appcompat/view/menu/q;->h:Landroidx/appcompat/widget/MenuPopupWindow;

    invoke-virtual {v0}, Landroidx/appcompat/view/menu/q;->a()Z

    move-result v2

    if-eqz v2, :cond_20

    iget-boolean v2, v1, Landroidx/appcompat/widget/f0;->y:Z

    if-nez v2, :cond_20

    iget-object v2, v0, Landroidx/appcompat/view/menu/q;->m:Landroid/view/View;

    if-eqz v2, :cond_1d

    invoke-virtual {v2}, Landroid/view/View;->isShown()Z

    move-result v2

    if-nez v2, :cond_19

    goto :goto_1d

    :cond_19
    invoke-virtual {v1}, Landroidx/appcompat/widget/f0;->show()V

    return-void

    :cond_1d
    :goto_1d
    invoke-virtual {v0}, Landroidx/appcompat/view/menu/q;->dismiss()V

    :cond_20
    return-void
.end method

###### Class androidx.appcompat.view.menu.q.b (androidx.appcompat.view.menu.q$b)
.class public final Landroidx/appcompat/view/menu/q$b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/appcompat/view/menu/q;


# direct methods
.method public constructor <init>(Landroidx/appcompat/view/menu/q;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/view/menu/q$b;->a:Landroidx/appcompat/view/menu/q;

    return-void
.end method


# virtual methods
.method public final onViewAttachedToWindow(Landroid/view/View;)V
    .registers 2

    return-void
.end method

.method public final onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Landroidx/appcompat/view/menu/q$b;->a:Landroidx/appcompat/view/menu/q;

    iget-object v1, v0, Landroidx/appcompat/view/menu/q;->o:Landroid/view/ViewTreeObserver;

    if-eqz v1, :cond_19

    invoke-virtual {v1}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v1

    if-nez v1, :cond_12

    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    iput-object v1, v0, Landroidx/appcompat/view/menu/q;->o:Landroid/view/ViewTreeObserver;

    :cond_12
    iget-object v1, v0, Landroidx/appcompat/view/menu/q;->o:Landroid/view/ViewTreeObserver;

    iget-object v0, v0, Landroidx/appcompat/view/menu/q;->i:Landroidx/appcompat/view/menu/q$a;

    invoke-virtual {v1, v0}, Landroid/view/ViewTreeObserver;->removeGlobalOnLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_19
    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    return-void
.end method
