###### Class androidx.appcompat.view.menu.d (androidx.appcompat.view.menu.d)
.class public final Landroidx/appcompat/view/menu/d;
.super Landroidx/appcompat/view/menu/k;

# interfaces
.implements Landroid/view/View$OnKeyListener;
.implements Landroid/widget/PopupWindow$OnDismissListener;


# instance fields
.field public final b:Landroid/content/Context;

.field public final c:I

.field public final d:I

.field public final e:Z

.field public final f:Landroid/os/Handler;

.field public final g:Ljava/util/ArrayList;

.field public final h:Ljava/util/ArrayList;

.field public final i:Landroidx/appcompat/view/menu/d$a;

.field public final j:Landroidx/appcompat/view/menu/d$b;

.field public final k:Landroidx/appcompat/view/menu/d$c;

.field public l:I

.field public m:I

.field public n:Landroid/view/View;

.field public o:Landroid/view/View;

.field public p:I

.field public q:Z

.field public r:Z

.field public s:I

.field public t:I

.field public u:Z

.field public v:Z

.field public w:Landroidx/appcompat/view/menu/m$a;

.field public x:Landroid/view/ViewTreeObserver;

.field public y:Landroid/widget/PopupWindow$OnDismissListener;

.field public z:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/View;IZ)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/appcompat/view/menu/d;->g:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/appcompat/view/menu/d;->h:Ljava/util/ArrayList;

    new-instance v0, Landroidx/appcompat/view/menu/d$a;

    invoke-direct {v0, p0}, Landroidx/appcompat/view/menu/d$a;-><init>(Landroidx/appcompat/view/menu/d;)V

    iput-object v0, p0, Landroidx/appcompat/view/menu/d;->i:Landroidx/appcompat/view/menu/d$a;

    new-instance v0, Landroidx/appcompat/view/menu/d$b;

    invoke-direct {v0, p0}, Landroidx/appcompat/view/menu/d$b;-><init>(Landroidx/appcompat/view/menu/d;)V

    iput-object v0, p0, Landroidx/appcompat/view/menu/d;->j:Landroidx/appcompat/view/menu/d$b;

    new-instance v0, Landroidx/appcompat/view/menu/d$c;

    invoke-direct {v0, p0}, Landroidx/appcompat/view/menu/d$c;-><init>(Landroidx/appcompat/view/menu/d;)V

    iput-object v0, p0, Landroidx/appcompat/view/menu/d;->k:Landroidx/appcompat/view/menu/d$c;

    const/4 v0, 0x0

    iput v0, p0, Landroidx/appcompat/view/menu/d;->l:I

    iput v0, p0, Landroidx/appcompat/view/menu/d;->m:I

    iput-object p1, p0, Landroidx/appcompat/view/menu/d;->b:Landroid/content/Context;

    iput-object p2, p0, Landroidx/appcompat/view/menu/d;->n:Landroid/view/View;

    iput p3, p0, Landroidx/appcompat/view/menu/d;->d:I

    iput-boolean p4, p0, Landroidx/appcompat/view/menu/d;->e:Z

    iput-boolean v0, p0, Landroidx/appcompat/view/menu/d;->u:Z

    invoke-virtual {p2}, Landroid/view/View;->getLayoutDirection()I

    move-result p2

    const/4 p3, 0x1

    if-ne p2, p3, :cond_3d

    goto :goto_3e

    :cond_3d
    const/4 v0, 0x1

    :goto_3e
    iput v0, p0, Landroidx/appcompat/view/menu/d;->p:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    div-int/lit8 p2, p2, 0x2

    const p3, 0x7f070017

    invoke-virtual {p1, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Landroidx/appcompat/view/menu/d;->c:I

    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/view/menu/d;->f:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 4

    iget-object v0, p0, Landroidx/appcompat/view/menu/d;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_1b

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/view/menu/d$d;

    iget-object v0, v0, Landroidx/appcompat/view/menu/d$d;->a:Landroidx/appcompat/widget/MenuPopupWindow;

    iget-object v0, v0, Landroidx/appcompat/widget/f0;->z:Landroidx/appcompat/widget/k;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1b

    const/4 v0, 0x1

    return v0

    :cond_1b
    return v2
.end method

.method public final b(Landroidx/appcompat/view/menu/h;Z)V
    .registers 10

    iget-object v0, p0, Landroidx/appcompat/view/menu/d;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_8
    if-ge v3, v1, :cond_18

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/appcompat/view/menu/d$d;

    iget-object v4, v4, Landroidx/appcompat/view/menu/d$d;->b:Landroidx/appcompat/view/menu/h;

    if-ne p1, v4, :cond_15

    goto :goto_19

    :cond_15
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_18
    const/4 v3, -0x1

    :goto_19
    if-gez v3, :cond_1d

    goto/16 :goto_ad

    :cond_1d
    add-int/lit8 v1, v3, 0x1

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v1, v4, :cond_30

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/appcompat/view/menu/d$d;

    iget-object v1, v1, Landroidx/appcompat/view/menu/d$d;->b:Landroidx/appcompat/view/menu/h;

    invoke-virtual {v1, v2}, Landroidx/appcompat/view/menu/h;->c(Z)V

    :cond_30
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/appcompat/view/menu/d$d;

    iget-object v3, v1, Landroidx/appcompat/view/menu/d$d;->b:Landroidx/appcompat/view/menu/h;

    iget-object v1, v1, Landroidx/appcompat/view/menu/d$d;->a:Landroidx/appcompat/widget/MenuPopupWindow;

    iget-object v4, v1, Landroidx/appcompat/widget/f0;->z:Landroidx/appcompat/widget/k;

    invoke-virtual {v3, p0}, Landroidx/appcompat/view/menu/h;->r(Landroidx/appcompat/view/menu/m;)V

    iget-boolean v3, p0, Landroidx/appcompat/view/menu/d;->z:Z

    const/4 v5, 0x0

    if-eqz v3, :cond_50

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x17

    if-lt v3, v6, :cond_4d

    invoke-static {v4, v5}, Landroidx/appcompat/widget/MenuPopupWindow$a;->b(Landroid/widget/PopupWindow;Landroid/transition/Transition;)V

    :cond_4d
    invoke-virtual {v4, v2}, Landroid/widget/PopupWindow;->setAnimationStyle(I)V

    :cond_50
    invoke-virtual {v1}, Landroidx/appcompat/widget/f0;->dismiss()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x1

    if-lez v1, :cond_67

    add-int/lit8 v4, v1, -0x1

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/appcompat/view/menu/d$d;

    iget v4, v4, Landroidx/appcompat/view/menu/d$d;->c:I

    iput v4, p0, Landroidx/appcompat/view/menu/d;->p:I

    goto :goto_74

    :cond_67
    iget-object v4, p0, Landroidx/appcompat/view/menu/d;->n:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getLayoutDirection()I

    move-result v4

    if-ne v4, v3, :cond_71

    const/4 v4, 0x0

    goto :goto_72

    :cond_71
    const/4 v4, 0x1

    :goto_72
    iput v4, p0, Landroidx/appcompat/view/menu/d;->p:I

    :goto_74
    if-nez v1, :cond_a0

    invoke-virtual {p0}, Landroidx/appcompat/view/menu/d;->dismiss()V

    iget-object p2, p0, Landroidx/appcompat/view/menu/d;->w:Landroidx/appcompat/view/menu/m$a;

    if-eqz p2, :cond_80

    invoke-interface {p2, p1, v3}, Landroidx/appcompat/view/menu/m$a;->b(Landroidx/appcompat/view/menu/h;Z)V

    :cond_80
    iget-object p1, p0, Landroidx/appcompat/view/menu/d;->x:Landroid/view/ViewTreeObserver;

    if-eqz p1, :cond_93

    invoke-virtual {p1}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result p1

    if-eqz p1, :cond_91

    iget-object p1, p0, Landroidx/appcompat/view/menu/d;->x:Landroid/view/ViewTreeObserver;

    iget-object p2, p0, Landroidx/appcompat/view/menu/d;->i:Landroidx/appcompat/view/menu/d$a;

    invoke-virtual {p1, p2}, Landroid/view/ViewTreeObserver;->removeGlobalOnLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_91
    iput-object v5, p0, Landroidx/appcompat/view/menu/d;->x:Landroid/view/ViewTreeObserver;

    :cond_93
    iget-object p1, p0, Landroidx/appcompat/view/menu/d;->o:Landroid/view/View;

    iget-object p2, p0, Landroidx/appcompat/view/menu/d;->j:Landroidx/appcompat/view/menu/d$b;

    invoke-virtual {p1, p2}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    iget-object p1, p0, Landroidx/appcompat/view/menu/d;->y:Landroid/widget/PopupWindow$OnDismissListener;

    invoke-interface {p1}, Landroid/widget/PopupWindow$OnDismissListener;->onDismiss()V

    return-void

    :cond_a0
    if-eqz p2, :cond_ad

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/view/menu/d$d;

    iget-object p1, p1, Landroidx/appcompat/view/menu/d$d;->b:Landroidx/appcompat/view/menu/h;

    invoke-virtual {p1, v2}, Landroidx/appcompat/view/menu/h;->c(Z)V

    :cond_ad
    :goto_ad
    return-void
.end method

.method public final c(Landroidx/appcompat/view/menu/m$a;)V
    .registers 2

    iput-object p1, p0, Landroidx/appcompat/view/menu/d;->w:Landroidx/appcompat/view/menu/m$a;

    return-void
.end method

.method public final dismiss()V
    .registers 5

    iget-object v0, p0, Landroidx/appcompat/view/menu/d;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_28

    new-array v2, v1, [Landroidx/appcompat/view/menu/d$d;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroidx/appcompat/view/menu/d$d;

    add-int/lit8 v1, v1, -0x1

    :goto_12
    if-ltz v1, :cond_28

    aget-object v2, v0, v1

    iget-object v3, v2, Landroidx/appcompat/view/menu/d$d;->a:Landroidx/appcompat/widget/MenuPopupWindow;

    iget-object v3, v3, Landroidx/appcompat/widget/f0;->z:Landroidx/appcompat/widget/k;

    invoke-virtual {v3}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v3

    if-eqz v3, :cond_25

    iget-object v2, v2, Landroidx/appcompat/view/menu/d$d;->a:Landroidx/appcompat/widget/MenuPopupWindow;

    invoke-virtual {v2}, Landroidx/appcompat/widget/f0;->dismiss()V

    :cond_25
    add-int/lit8 v1, v1, -0x1

    goto :goto_12

    :cond_28
    return-void
.end method

.method public final e()V
    .registers 6

    iget-object v0, p0, Landroidx/appcompat/view/menu/d;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_2c

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Landroidx/appcompat/view/menu/d$d;

    iget-object v3, v3, Landroidx/appcompat/view/menu/d$d;->a:Landroidx/appcompat/widget/MenuPopupWindow;

    iget-object v3, v3, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    invoke-virtual {v3}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v3

    instance-of v4, v3, Landroid/widget/HeaderViewListAdapter;

    if-eqz v4, :cond_26

    check-cast v3, Landroid/widget/HeaderViewListAdapter;

    invoke-virtual {v3}, Landroid/widget/HeaderViewListAdapter;->getWrappedAdapter()Landroid/widget/ListAdapter;

    move-result-object v3

    check-cast v3, Landroidx/appcompat/view/menu/g;

    goto :goto_28

    :cond_26
    check-cast v3, Landroidx/appcompat/view/menu/g;

    :goto_28
    invoke-virtual {v3}, Landroidx/appcompat/view/menu/g;->notifyDataSetChanged()V

    goto :goto_7

    :cond_2c
    return-void
.end method

.method public final f(Landroidx/appcompat/view/menu/s;)Z
    .registers 9

    iget-object v0, p0, Landroidx/appcompat/view/menu/d;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :cond_8
    const/4 v4, 0x1

    if-ge v3, v1, :cond_1f

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v3, v3, 0x1

    check-cast v5, Landroidx/appcompat/view/menu/d$d;

    iget-object v6, v5, Landroidx/appcompat/view/menu/d$d;->b:Landroidx/appcompat/view/menu/h;

    if-ne p1, v6, :cond_8

    iget-object p1, v5, Landroidx/appcompat/view/menu/d$d;->a:Landroidx/appcompat/widget/MenuPopupWindow;

    iget-object p1, p1, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    return v4

    :cond_1f
    invoke-virtual {p1}, Landroidx/appcompat/view/menu/h;->hasVisibleItems()Z

    move-result v0

    if-eqz v0, :cond_30

    invoke-virtual {p0, p1}, Landroidx/appcompat/view/menu/d;->j(Landroidx/appcompat/view/menu/h;)V

    iget-object v0, p0, Landroidx/appcompat/view/menu/d;->w:Landroidx/appcompat/view/menu/m$a;

    if-eqz v0, :cond_2f

    invoke-interface {v0, p1}, Landroidx/appcompat/view/menu/m$a;->c(Landroidx/appcompat/view/menu/h;)Z

    :cond_2f
    return v4

    :cond_30
    return v2
.end method

.method public final h()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final j(Landroidx/appcompat/view/menu/h;)V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/view/menu/d;->b:Landroid/content/Context;

    invoke-virtual {p1, p0, v0}, Landroidx/appcompat/view/menu/h;->b(Landroidx/appcompat/view/menu/m;Landroid/content/Context;)V

    invoke-virtual {p0}, Landroidx/appcompat/view/menu/d;->a()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-virtual {p0, p1}, Landroidx/appcompat/view/menu/d;->t(Landroidx/appcompat/view/menu/h;)V

    return-void

    :cond_f
    iget-object v0, p0, Landroidx/appcompat/view/menu/d;->g:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final l(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/view/menu/d;->n:Landroid/view/View;

    if-eq v0, p1, :cond_12

    iput-object p1, p0, Landroidx/appcompat/view/menu/d;->n:Landroid/view/View;

    iget v0, p0, Landroidx/appcompat/view/menu/d;->l:I

    invoke-virtual {p1}, Landroid/view/View;->getLayoutDirection()I

    move-result p1

    invoke-static {v0, p1}, Landroid/view/Gravity;->getAbsoluteGravity(II)I

    move-result p1

    iput p1, p0, Landroidx/appcompat/view/menu/d;->m:I

    :cond_12
    return-void
.end method

.method public final m(Z)V
    .registers 2

    iput-boolean p1, p0, Landroidx/appcompat/view/menu/d;->u:Z

    return-void
.end method

.method public final n()Landroid/widget/ListView;
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/view/menu/d;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    const/4 v0, 0x0

    return-object v0

    :cond_a
    const/4 v1, 0x1

    invoke-static {v1, v0}, La9/b;->b(ILjava/util/ArrayList;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/view/menu/d$d;

    iget-object v0, v0, Landroidx/appcompat/view/menu/d$d;->a:Landroidx/appcompat/widget/MenuPopupWindow;

    iget-object v0, v0, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    return-object v0
.end method

.method public final o(I)V
    .registers 3

    iget v0, p0, Landroidx/appcompat/view/menu/d;->l:I

    if-eq v0, p1, :cond_12

    iput p1, p0, Landroidx/appcompat/view/menu/d;->l:I

    iget-object v0, p0, Landroidx/appcompat/view/menu/d;->n:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutDirection()I

    move-result v0

    invoke-static {p1, v0}, Landroid/view/Gravity;->getAbsoluteGravity(II)I

    move-result p1

    iput p1, p0, Landroidx/appcompat/view/menu/d;->m:I

    :cond_12
    return-void
.end method

.method public final onDismiss()V
    .registers 7

    iget-object v0, p0, Landroidx/appcompat/view/menu/d;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_8
    if-ge v3, v1, :cond_1e

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/appcompat/view/menu/d$d;

    iget-object v5, v4, Landroidx/appcompat/view/menu/d$d;->a:Landroidx/appcompat/widget/MenuPopupWindow;

    iget-object v5, v5, Landroidx/appcompat/widget/f0;->z:Landroidx/appcompat/widget/k;

    invoke-virtual {v5}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v5

    if-nez v5, :cond_1b

    goto :goto_1f

    :cond_1b
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_1e
    const/4 v4, 0x0

    :goto_1f
    if-eqz v4, :cond_26

    iget-object v0, v4, Landroidx/appcompat/view/menu/d$d;->b:Landroidx/appcompat/view/menu/h;

    invoke-virtual {v0, v2}, Landroidx/appcompat/view/menu/h;->c(Z)V

    :cond_26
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

    invoke-virtual {p0}, Landroidx/appcompat/view/menu/d;->dismiss()V

    return p3

    :cond_f
    const/4 p1, 0x0

    return p1
.end method

.method public final p(I)V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/appcompat/view/menu/d;->q:Z

    iput p1, p0, Landroidx/appcompat/view/menu/d;->s:I

    return-void
.end method

.method public final q(Landroid/widget/PopupWindow$OnDismissListener;)V
    .registers 2

    iput-object p1, p0, Landroidx/appcompat/view/menu/d;->y:Landroid/widget/PopupWindow$OnDismissListener;

    return-void
.end method

.method public final r(Z)V
    .registers 2

    iput-boolean p1, p0, Landroidx/appcompat/view/menu/d;->v:Z

    return-void
.end method

.method public final s(I)V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/appcompat/view/menu/d;->r:Z

    iput p1, p0, Landroidx/appcompat/view/menu/d;->t:I

    return-void
.end method

.method public final show()V
    .registers 6

    invoke-virtual {p0}, Landroidx/appcompat/view/menu/d;->a()Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_3f

    :cond_7
    iget-object v0, p0, Landroidx/appcompat/view/menu/d;->g:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_f
    if-ge v3, v1, :cond_1d

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Landroidx/appcompat/view/menu/h;

    invoke-virtual {p0, v4}, Landroidx/appcompat/view/menu/d;->t(Landroidx/appcompat/view/menu/h;)V

    goto :goto_f

    :cond_1d
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Landroidx/appcompat/view/menu/d;->n:Landroid/view/View;

    iput-object v0, p0, Landroidx/appcompat/view/menu/d;->o:Landroid/view/View;

    if-eqz v0, :cond_3f

    iget-object v1, p0, Landroidx/appcompat/view/menu/d;->x:Landroid/view/ViewTreeObserver;

    if-nez v1, :cond_2b

    const/4 v2, 0x1

    :cond_2b
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iput-object v0, p0, Landroidx/appcompat/view/menu/d;->x:Landroid/view/ViewTreeObserver;

    if-eqz v2, :cond_38

    iget-object v1, p0, Landroidx/appcompat/view/menu/d;->i:Landroidx/appcompat/view/menu/d$a;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_38
    iget-object v0, p0, Landroidx/appcompat/view/menu/d;->o:Landroid/view/View;

    iget-object v1, p0, Landroidx/appcompat/view/menu/d;->j:Landroidx/appcompat/view/menu/d$b;

    invoke-virtual {v0, v1}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    :cond_3f
    :goto_3f
    return-void
.end method

.method public final t(Landroidx/appcompat/view/menu/h;)V
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Landroidx/appcompat/view/menu/d;->b:Landroid/content/Context;

    invoke-static {v2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v3

    new-instance v4, Landroidx/appcompat/view/menu/g;

    iget-boolean v5, v0, Landroidx/appcompat/view/menu/d;->e:Z

    const v6, 0x7f0d000b

    invoke-direct {v4, v1, v3, v5, v6}, Landroidx/appcompat/view/menu/g;-><init>(Landroidx/appcompat/view/menu/h;Landroid/view/LayoutInflater;ZI)V

    invoke-virtual {v0}, Landroidx/appcompat/view/menu/d;->a()Z

    move-result v5

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-nez v5, :cond_23

    iget-boolean v5, v0, Landroidx/appcompat/view/menu/d;->u:Z

    if-eqz v5, :cond_23

    iput-boolean v6, v4, Landroidx/appcompat/view/menu/g;->c:Z

    goto :goto_4a

    :cond_23
    invoke-virtual {v0}, Landroidx/appcompat/view/menu/d;->a()Z

    move-result v5

    if-eqz v5, :cond_4a

    iget-object v5, v1, Landroidx/appcompat/view/menu/h;->f:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v8, 0x0

    :goto_30
    if-ge v8, v5, :cond_47

    invoke-virtual {v1, v8}, Landroidx/appcompat/view/menu/h;->getItem(I)Landroid/view/MenuItem;

    move-result-object v9

    invoke-interface {v9}, Landroid/view/MenuItem;->isVisible()Z

    move-result v10

    if-eqz v10, :cond_44

    invoke-interface {v9}, Landroid/view/MenuItem;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v9

    if-eqz v9, :cond_44

    const/4 v5, 0x1

    goto :goto_48

    :cond_44
    add-int/lit8 v8, v8, 0x1

    goto :goto_30

    :cond_47
    const/4 v5, 0x0

    :goto_48
    iput-boolean v5, v4, Landroidx/appcompat/view/menu/g;->c:Z

    :cond_4a
    :goto_4a
    iget v5, v0, Landroidx/appcompat/view/menu/d;->c:I

    invoke-static {v4, v2, v5}, Landroidx/appcompat/view/menu/k;->k(Landroid/widget/ListAdapter;Landroid/content/Context;I)I

    move-result v5

    new-instance v8, Landroidx/appcompat/widget/MenuPopupWindow;

    iget v9, v0, Landroidx/appcompat/view/menu/d;->d:I

    const/4 v10, 0x0

    invoke-direct {v8, v2, v10, v9, v7}, Landroidx/appcompat/widget/f0;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    iget-object v2, v0, Landroidx/appcompat/view/menu/d;->k:Landroidx/appcompat/view/menu/d$c;

    iput-object v2, v8, Landroidx/appcompat/widget/MenuPopupWindow;->D:Landroidx/appcompat/view/menu/d$c;

    iput-object v0, v8, Landroidx/appcompat/widget/f0;->p:Landroid/widget/AdapterView$OnItemClickListener;

    iget-object v2, v8, Landroidx/appcompat/widget/f0;->z:Landroidx/appcompat/widget/k;

    invoke-virtual {v2, v0}, Landroid/widget/PopupWindow;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    iget-object v9, v0, Landroidx/appcompat/view/menu/d;->n:Landroid/view/View;

    iput-object v9, v8, Landroidx/appcompat/widget/f0;->o:Landroid/view/View;

    iget v9, v0, Landroidx/appcompat/view/menu/d;->m:I

    iput v9, v8, Landroidx/appcompat/widget/f0;->l:I

    iput-boolean v6, v8, Landroidx/appcompat/widget/f0;->y:Z

    invoke-virtual {v2, v6}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    const/4 v9, 0x2

    invoke-virtual {v2, v9}, Landroid/widget/PopupWindow;->setInputMethodMode(I)V

    invoke-virtual {v8, v4}, Landroidx/appcompat/widget/f0;->l(Landroid/widget/ListAdapter;)V

    invoke-virtual {v8, v5}, Landroidx/appcompat/widget/f0;->q(I)V

    iget v4, v0, Landroidx/appcompat/view/menu/d;->m:I

    iput v4, v8, Landroidx/appcompat/widget/f0;->l:I

    iget-object v4, v0, Landroidx/appcompat/view/menu/d;->h:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v11

    if-lez v11, :cond_fd

    invoke-static {v6, v4}, La9/b;->b(ILjava/util/ArrayList;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroidx/appcompat/view/menu/d$d;

    iget-object v12, v11, Landroidx/appcompat/view/menu/d$d;->b:Landroidx/appcompat/view/menu/h;

    iget-object v13, v12, Landroidx/appcompat/view/menu/h;->f:Ljava/util/ArrayList;

    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v13

    const/4 v14, 0x0

    :goto_95
    if-ge v14, v13, :cond_ac

    invoke-virtual {v12, v14}, Landroidx/appcompat/view/menu/h;->getItem(I)Landroid/view/MenuItem;

    move-result-object v15

    invoke-interface {v15}, Landroid/view/MenuItem;->hasSubMenu()Z

    move-result v16

    if-eqz v16, :cond_a8

    invoke-interface {v15}, Landroid/view/MenuItem;->getSubMenu()Landroid/view/SubMenu;

    move-result-object v9

    if-ne v1, v9, :cond_a8

    goto :goto_ad

    :cond_a8
    add-int/lit8 v14, v14, 0x1

    const/4 v9, 0x2

    goto :goto_95

    :cond_ac
    move-object v15, v10

    :goto_ad
    if-nez v15, :cond_b3

    move-object v6, v10

    const/16 v17, 0x0

    goto :goto_101

    :cond_b3
    iget-object v9, v11, Landroidx/appcompat/view/menu/d$d;->a:Landroidx/appcompat/widget/MenuPopupWindow;

    iget-object v9, v9, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    invoke-virtual {v9}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v12

    instance-of v13, v12, Landroid/widget/HeaderViewListAdapter;

    if-eqz v13, :cond_cc

    check-cast v12, Landroid/widget/HeaderViewListAdapter;

    invoke-virtual {v12}, Landroid/widget/HeaderViewListAdapter;->getHeadersCount()I

    move-result v13

    invoke-virtual {v12}, Landroid/widget/HeaderViewListAdapter;->getWrappedAdapter()Landroid/widget/ListAdapter;

    move-result-object v12

    check-cast v12, Landroidx/appcompat/view/menu/g;

    goto :goto_cf

    :cond_cc
    check-cast v12, Landroidx/appcompat/view/menu/g;

    const/4 v13, 0x0

    :goto_cf
    invoke-virtual {v12}, Landroidx/appcompat/view/menu/g;->getCount()I

    move-result v14

    const/4 v10, 0x0

    const/16 v17, 0x0

    :goto_d6
    const/4 v7, -0x1

    if-ge v10, v14, :cond_e4

    invoke-virtual {v12, v10}, Landroidx/appcompat/view/menu/g;->b(I)Landroidx/appcompat/view/menu/j;

    move-result-object v6

    if-ne v15, v6, :cond_e0

    goto :goto_e5

    :cond_e0
    add-int/lit8 v10, v10, 0x1

    const/4 v6, 0x1

    goto :goto_d6

    :cond_e4
    const/4 v10, -0x1

    :goto_e5
    if-ne v10, v7, :cond_e9

    :cond_e7
    :goto_e7
    const/4 v6, 0x0

    goto :goto_101

    :cond_e9
    add-int/2addr v10, v13

    invoke-virtual {v9}, Landroid/widget/AdapterView;->getFirstVisiblePosition()I

    move-result v6

    sub-int/2addr v10, v6

    if-ltz v10, :cond_e7

    invoke-virtual {v9}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    if-lt v10, v6, :cond_f8

    goto :goto_e7

    :cond_f8
    invoke-virtual {v9, v10}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    goto :goto_101

    :cond_fd
    const/16 v17, 0x0

    const/4 v6, 0x0

    const/4 v11, 0x0

    :goto_101
    if-eqz v6, :cond_1d2

    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v9, 0x1c

    if-gt v7, v9, :cond_120

    sget-object v7, Landroidx/appcompat/widget/MenuPopupWindow;->E:Ljava/lang/reflect/Method;

    if-eqz v7, :cond_124

    const/4 v9, 0x1

    :try_start_10e
    new-array v10, v9, [Ljava/lang/Object;

    sget-object v9, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v9, v10, v17

    invoke-virtual {v7, v2, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_117
    .catch Ljava/lang/Exception; {:try_start_10e .. :try_end_117} :catch_118

    goto :goto_124

    :catch_118
    const-string v7, "MenuPopupWindow"

    const-string v9, "Could not invoke setTouchModal() on PopupWindow. Oh well."

    invoke-static {v7, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_124

    :cond_120
    const/4 v7, 0x0

    invoke-static {v2, v7}, Landroidx/appcompat/widget/MenuPopupWindow$b;->a(Landroid/widget/PopupWindow;Z)V

    :cond_124
    :goto_124
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v9, 0x17

    if-lt v7, v9, :cond_12e

    const/4 v9, 0x0

    invoke-static {v2, v9}, Landroidx/appcompat/widget/MenuPopupWindow$a;->a(Landroid/widget/PopupWindow;Landroid/transition/Transition;)V

    :cond_12e
    const/4 v9, 0x1

    invoke-static {v9, v4}, La9/b;->b(ILjava/util/ArrayList;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/appcompat/view/menu/d$d;

    iget-object v2, v2, Landroidx/appcompat/view/menu/d$d;->a:Landroidx/appcompat/widget/MenuPopupWindow;

    iget-object v2, v2, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    const/4 v10, 0x2

    new-array v12, v10, [I

    invoke-virtual {v2, v12}, Landroid/view/View;->getLocationOnScreen([I)V

    new-instance v10, Landroid/graphics/Rect;

    invoke-direct {v10}, Landroid/graphics/Rect;-><init>()V

    iget-object v13, v0, Landroidx/appcompat/view/menu/d;->o:Landroid/view/View;

    invoke-virtual {v13, v10}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    iget v13, v0, Landroidx/appcompat/view/menu/d;->p:I

    if-ne v13, v9, :cond_160

    const/16 v17, 0x0

    aget v9, v12, v17

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    add-int/2addr v2, v9

    add-int/2addr v2, v5

    iget v9, v10, Landroid/graphics/Rect;->right:I

    if-le v2, v9, :cond_15e

    :cond_15b
    const/4 v2, 0x0

    :goto_15c
    const/4 v9, 0x1

    goto :goto_168

    :cond_15e
    :goto_15e
    const/4 v2, 0x1

    goto :goto_15c

    :cond_160
    const/16 v17, 0x0

    aget v2, v12, v17

    sub-int/2addr v2, v5

    if-gez v2, :cond_15b

    goto :goto_15e

    :goto_168
    if-ne v2, v9, :cond_16c

    const/4 v9, 0x1

    goto :goto_16d

    :cond_16c
    const/4 v9, 0x0

    :goto_16d
    iput v2, v0, Landroidx/appcompat/view/menu/d;->p:I

    const/16 v2, 0x1a

    const/4 v10, 0x5

    if-lt v7, v2, :cond_179

    iput-object v6, v8, Landroidx/appcompat/widget/f0;->o:Landroid/view/View;

    const/4 v2, 0x0

    const/4 v7, 0x0

    goto :goto_1b1

    :cond_179
    const/4 v2, 0x2

    new-array v7, v2, [I

    iget-object v12, v0, Landroidx/appcompat/view/menu/d;->n:Landroid/view/View;

    invoke-virtual {v12, v7}, Landroid/view/View;->getLocationOnScreen([I)V

    new-array v2, v2, [I

    invoke-virtual {v6, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    iget v12, v0, Landroidx/appcompat/view/menu/d;->m:I

    and-int/lit8 v12, v12, 0x7

    const/16 v17, 0x0

    if-ne v12, v10, :cond_1a2

    aget v12, v7, v17

    iget-object v13, v0, Landroidx/appcompat/view/menu/d;->n:Landroid/view/View;

    invoke-virtual {v13}, Landroid/view/View;->getWidth()I

    move-result v13

    add-int/2addr v13, v12

    aput v13, v7, v17

    aget v12, v2, v17

    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v13

    add-int/2addr v13, v12

    aput v13, v2, v17

    :cond_1a2
    aget v12, v2, v17

    aget v13, v7, v17

    sub-int/2addr v12, v13

    const/16 v18, 0x1

    aget v2, v2, v18

    aget v7, v7, v18

    sub-int v7, v2, v7

    move v2, v7

    move v7, v12

    :goto_1b1
    iget v12, v0, Landroidx/appcompat/view/menu/d;->m:I

    and-int/2addr v12, v10

    if-ne v12, v10, :cond_1c0

    if-eqz v9, :cond_1ba

    add-int/2addr v7, v5

    goto :goto_1c7

    :cond_1ba
    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v5

    :cond_1be
    sub-int/2addr v7, v5

    goto :goto_1c7

    :cond_1c0
    if-eqz v9, :cond_1be

    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v5

    add-int/2addr v7, v5

    :goto_1c7
    iput v7, v8, Landroidx/appcompat/widget/f0;->f:I

    const/4 v9, 0x1

    iput-boolean v9, v8, Landroidx/appcompat/widget/f0;->k:Z

    iput-boolean v9, v8, Landroidx/appcompat/widget/f0;->j:Z

    invoke-virtual {v8, v2}, Landroidx/appcompat/widget/f0;->h(I)V

    goto :goto_1f0

    :cond_1d2
    iget-boolean v2, v0, Landroidx/appcompat/view/menu/d;->q:Z

    if-eqz v2, :cond_1da

    iget v2, v0, Landroidx/appcompat/view/menu/d;->s:I

    iput v2, v8, Landroidx/appcompat/widget/f0;->f:I

    :cond_1da
    iget-boolean v2, v0, Landroidx/appcompat/view/menu/d;->r:Z

    if-eqz v2, :cond_1e3

    iget v2, v0, Landroidx/appcompat/view/menu/d;->t:I

    invoke-virtual {v8, v2}, Landroidx/appcompat/widget/f0;->h(I)V

    :cond_1e3
    iget-object v2, v0, Landroidx/appcompat/view/menu/k;->a:Landroid/graphics/Rect;

    if-eqz v2, :cond_1ed

    new-instance v9, Landroid/graphics/Rect;

    invoke-direct {v9, v2}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    goto :goto_1ee

    :cond_1ed
    const/4 v9, 0x0

    :goto_1ee
    iput-object v9, v8, Landroidx/appcompat/widget/f0;->x:Landroid/graphics/Rect;

    :goto_1f0
    new-instance v2, Landroidx/appcompat/view/menu/d$d;

    iget v5, v0, Landroidx/appcompat/view/menu/d;->p:I

    invoke-direct {v2, v8, v1, v5}, Landroidx/appcompat/view/menu/d$d;-><init>(Landroidx/appcompat/widget/MenuPopupWindow;Landroidx/appcompat/view/menu/h;I)V

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v8}, Landroidx/appcompat/widget/f0;->show()V

    iget-object v2, v8, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    if-nez v11, :cond_22e

    iget-boolean v4, v0, Landroidx/appcompat/view/menu/d;->v:Z

    if-eqz v4, :cond_22e

    iget-object v4, v1, Landroidx/appcompat/view/menu/h;->m:Ljava/lang/CharSequence;

    if-eqz v4, :cond_22e

    const v4, 0x7f0d0012

    const/4 v7, 0x0

    invoke-virtual {v3, v4, v2, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout;

    const v4, 0x1020016

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    invoke-virtual {v3, v7}, Landroid/view/View;->setEnabled(Z)V

    iget-object v1, v1, Landroidx/appcompat/view/menu/h;->m:Ljava/lang/CharSequence;

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v9, 0x0

    invoke-virtual {v2, v3, v9, v7}, Landroid/widget/ListView;->addHeaderView(Landroid/view/View;Ljava/lang/Object;Z)V

    invoke-virtual {v8}, Landroidx/appcompat/widget/f0;->show()V

    :cond_22e
    return-void
.end method

###### Class androidx.appcompat.view.menu.d.a (androidx.appcompat.view.menu.d$a)
.class public final Landroidx/appcompat/view/menu/d$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/appcompat/view/menu/d;


# direct methods
.method public constructor <init>(Landroidx/appcompat/view/menu/d;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/view/menu/d$a;->a:Landroidx/appcompat/view/menu/d;

    return-void
.end method


# virtual methods
.method public final onGlobalLayout()V
    .registers 5

    iget-object v0, p0, Landroidx/appcompat/view/menu/d$a;->a:Landroidx/appcompat/view/menu/d;

    iget-object v1, v0, Landroidx/appcompat/view/menu/d;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Landroidx/appcompat/view/menu/d;->a()Z

    move-result v2

    if-eqz v2, :cond_3f

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_3f

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/appcompat/view/menu/d$d;

    iget-object v3, v3, Landroidx/appcompat/view/menu/d$d;->a:Landroidx/appcompat/widget/MenuPopupWindow;

    iget-boolean v3, v3, Landroidx/appcompat/widget/f0;->y:Z

    if-nez v3, :cond_3f

    iget-object v3, v0, Landroidx/appcompat/view/menu/d;->o:Landroid/view/View;

    if-eqz v3, :cond_3c

    invoke-virtual {v3}, Landroid/view/View;->isShown()Z

    move-result v3

    if-nez v3, :cond_28

    goto :goto_3c

    :cond_28
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_2c
    if-ge v2, v0, :cond_3f

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Landroidx/appcompat/view/menu/d$d;

    iget-object v3, v3, Landroidx/appcompat/view/menu/d$d;->a:Landroidx/appcompat/widget/MenuPopupWindow;

    invoke-virtual {v3}, Landroidx/appcompat/widget/f0;->show()V

    goto :goto_2c

    :cond_3c
    :goto_3c
    invoke-virtual {v0}, Landroidx/appcompat/view/menu/d;->dismiss()V

    :cond_3f
    return-void
.end method

###### Class androidx.appcompat.view.menu.d.b (androidx.appcompat.view.menu.d$b)
.class public final Landroidx/appcompat/view/menu/d$b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/appcompat/view/menu/d;


# direct methods
.method public constructor <init>(Landroidx/appcompat/view/menu/d;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/view/menu/d$b;->a:Landroidx/appcompat/view/menu/d;

    return-void
.end method


# virtual methods
.method public final onViewAttachedToWindow(Landroid/view/View;)V
    .registers 2

    return-void
.end method

.method public final onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Landroidx/appcompat/view/menu/d$b;->a:Landroidx/appcompat/view/menu/d;

    iget-object v1, v0, Landroidx/appcompat/view/menu/d;->x:Landroid/view/ViewTreeObserver;

    if-eqz v1, :cond_19

    invoke-virtual {v1}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v1

    if-nez v1, :cond_12

    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    iput-object v1, v0, Landroidx/appcompat/view/menu/d;->x:Landroid/view/ViewTreeObserver;

    :cond_12
    iget-object v1, v0, Landroidx/appcompat/view/menu/d;->x:Landroid/view/ViewTreeObserver;

    iget-object v0, v0, Landroidx/appcompat/view/menu/d;->i:Landroidx/appcompat/view/menu/d$a;

    invoke-virtual {v1, v0}, Landroid/view/ViewTreeObserver;->removeGlobalOnLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_19
    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    return-void
.end method

###### Class androidx.appcompat.view.menu.d.c (androidx.appcompat.view.menu.d$c)
.class public final Landroidx/appcompat/view/menu/d$c;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/appcompat/widget/g0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/appcompat/view/menu/d;


# direct methods
.method public constructor <init>(Landroidx/appcompat/view/menu/d;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/view/menu/d$c;->a:Landroidx/appcompat/view/menu/d;

    return-void
.end method


# virtual methods
.method public final c(Landroidx/appcompat/view/menu/h;Landroidx/appcompat/view/menu/j;)V
    .registers 10

    iget-object v0, p0, Landroidx/appcompat/view/menu/d$c;->a:Landroidx/appcompat/view/menu/d;

    iget-object v1, v0, Landroidx/appcompat/view/menu/d;->f:Landroid/os/Handler;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, v0, Landroidx/appcompat/view/menu/d;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_f
    const/4 v5, -0x1

    if-ge v4, v3, :cond_20

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/appcompat/view/menu/d$d;

    iget-object v6, v6, Landroidx/appcompat/view/menu/d$d;->b:Landroidx/appcompat/view/menu/h;

    if-ne p1, v6, :cond_1d

    goto :goto_21

    :cond_1d
    add-int/lit8 v4, v4, 0x1

    goto :goto_f

    :cond_20
    const/4 v4, -0x1

    :goto_21
    if-ne v4, v5, :cond_24

    return-void

    :cond_24
    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v4, v3, :cond_33

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroidx/appcompat/view/menu/d$d;

    :cond_33
    new-instance v0, Landroidx/appcompat/view/menu/e;

    invoke-direct {v0, p0, v2, p2, p1}, Landroidx/appcompat/view/menu/e;-><init>(Landroidx/appcompat/view/menu/d$c;Landroidx/appcompat/view/menu/d$d;Landroidx/appcompat/view/menu/j;Landroidx/appcompat/view/menu/h;)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0xc8

    add-long/2addr v2, v4

    invoke-virtual {v1, v0, p1, v2, v3}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;Ljava/lang/Object;J)Z

    return-void
.end method

.method public final m(Landroidx/appcompat/view/menu/h;Landroid/view/MenuItem;)V
    .registers 3

    iget-object p2, p0, Landroidx/appcompat/view/menu/d$c;->a:Landroidx/appcompat/view/menu/d;

    iget-object p2, p2, Landroidx/appcompat/view/menu/d;->f:Landroid/os/Handler;

    invoke-virtual {p2, p1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

###### Class androidx.appcompat.view.menu.d.C0014d (androidx.appcompat.view.menu.d$d)
.class public final Landroidx/appcompat/view/menu/d$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# instance fields
.field public final a:Landroidx/appcompat/widget/MenuPopupWindow;

.field public final b:Landroidx/appcompat/view/menu/h;

.field public final c:I


# direct methods
.method public constructor <init>(Landroidx/appcompat/widget/MenuPopupWindow;Landroidx/appcompat/view/menu/h;I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/view/menu/d$d;->a:Landroidx/appcompat/widget/MenuPopupWindow;

    iput-object p2, p0, Landroidx/appcompat/view/menu/d$d;->b:Landroidx/appcompat/view/menu/h;

    iput p3, p0, Landroidx/appcompat/view/menu/d$d;->c:I

    return-void
.end method
