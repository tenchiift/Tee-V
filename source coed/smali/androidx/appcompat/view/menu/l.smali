###### Class androidx.appcompat.view.menu.l (androidx.appcompat.view.menu.l)
.class public Landroidx/appcompat/view/menu/l;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Landroidx/appcompat/view/menu/h;

.field public final c:Z

.field public final d:I

.field public e:Landroid/view/View;

.field public f:I

.field public g:Z

.field public h:Landroidx/appcompat/view/menu/m$a;

.field public i:Landroidx/appcompat/view/menu/k;

.field public j:Landroid/widget/PopupWindow$OnDismissListener;

.field public final k:Landroidx/appcompat/view/menu/l$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroidx/appcompat/view/menu/h;Landroid/view/View;ZII)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const p6, 0x800003

    iput p6, p0, Landroidx/appcompat/view/menu/l;->f:I

    new-instance p6, Landroidx/appcompat/view/menu/l$a;

    invoke-direct {p6, p0}, Landroidx/appcompat/view/menu/l$a;-><init>(Landroidx/appcompat/view/menu/l;)V

    iput-object p6, p0, Landroidx/appcompat/view/menu/l;->k:Landroidx/appcompat/view/menu/l$a;

    iput-object p1, p0, Landroidx/appcompat/view/menu/l;->a:Landroid/content/Context;

    iput-object p2, p0, Landroidx/appcompat/view/menu/l;->b:Landroidx/appcompat/view/menu/h;

    iput-object p3, p0, Landroidx/appcompat/view/menu/l;->e:Landroid/view/View;

    iput-boolean p4, p0, Landroidx/appcompat/view/menu/l;->c:Z

    iput p5, p0, Landroidx/appcompat/view/menu/l;->d:I

    return-void
.end method


# virtual methods
.method public final a()Landroidx/appcompat/view/menu/k;
    .registers 12

    iget-object v0, p0, Landroidx/appcompat/view/menu/l;->i:Landroidx/appcompat/view/menu/k;

    if-nez v0, :cond_6b

    const-string v0, "window"

    iget-object v1, p0, Landroidx/appcompat/view/menu/l;->a:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2}, Landroid/graphics/Point;-><init>()V

    invoke-virtual {v0, v2}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    iget v0, v2, Landroid/graphics/Point;->x:I

    iget v2, v2, Landroid/graphics/Point;->y:I

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070016

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    if-lt v0, v2, :cond_3b

    new-instance v0, Landroidx/appcompat/view/menu/d;

    iget-object v2, p0, Landroidx/appcompat/view/menu/l;->e:Landroid/view/View;

    iget v3, p0, Landroidx/appcompat/view/menu/l;->d:I

    iget-boolean v4, p0, Landroidx/appcompat/view/menu/l;->c:Z

    invoke-direct {v0, v1, v2, v3, v4}, Landroidx/appcompat/view/menu/d;-><init>(Landroid/content/Context;Landroid/view/View;IZ)V

    goto :goto_4b

    :cond_3b
    new-instance v5, Landroidx/appcompat/view/menu/q;

    iget-object v8, p0, Landroidx/appcompat/view/menu/l;->e:Landroid/view/View;

    iget v9, p0, Landroidx/appcompat/view/menu/l;->d:I

    iget-boolean v10, p0, Landroidx/appcompat/view/menu/l;->c:Z

    iget-object v6, p0, Landroidx/appcompat/view/menu/l;->a:Landroid/content/Context;

    iget-object v7, p0, Landroidx/appcompat/view/menu/l;->b:Landroidx/appcompat/view/menu/h;

    invoke-direct/range {v5 .. v10}, Landroidx/appcompat/view/menu/q;-><init>(Landroid/content/Context;Landroidx/appcompat/view/menu/h;Landroid/view/View;IZ)V

    move-object v0, v5

    :goto_4b
    iget-object v1, p0, Landroidx/appcompat/view/menu/l;->b:Landroidx/appcompat/view/menu/h;

    invoke-virtual {v0, v1}, Landroidx/appcompat/view/menu/k;->j(Landroidx/appcompat/view/menu/h;)V

    iget-object v1, p0, Landroidx/appcompat/view/menu/l;->k:Landroidx/appcompat/view/menu/l$a;

    invoke-virtual {v0, v1}, Landroidx/appcompat/view/menu/k;->q(Landroid/widget/PopupWindow$OnDismissListener;)V

    iget-object v1, p0, Landroidx/appcompat/view/menu/l;->e:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroidx/appcompat/view/menu/k;->l(Landroid/view/View;)V

    iget-object v1, p0, Landroidx/appcompat/view/menu/l;->h:Landroidx/appcompat/view/menu/m$a;

    invoke-interface {v0, v1}, Landroidx/appcompat/view/menu/m;->c(Landroidx/appcompat/view/menu/m$a;)V

    iget-boolean v1, p0, Landroidx/appcompat/view/menu/l;->g:Z

    invoke-virtual {v0, v1}, Landroidx/appcompat/view/menu/k;->m(Z)V

    iget v1, p0, Landroidx/appcompat/view/menu/l;->f:I

    invoke-virtual {v0, v1}, Landroidx/appcompat/view/menu/k;->o(I)V

    iput-object v0, p0, Landroidx/appcompat/view/menu/l;->i:Landroidx/appcompat/view/menu/k;

    :cond_6b
    iget-object v0, p0, Landroidx/appcompat/view/menu/l;->i:Landroidx/appcompat/view/menu/k;

    return-object v0
.end method

.method public final b()Z
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/view/menu/l;->i:Landroidx/appcompat/view/menu/k;

    if-eqz v0, :cond_c

    invoke-interface {v0}, Landroidx/appcompat/view/menu/p;->a()Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public c()V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/appcompat/view/menu/l;->i:Landroidx/appcompat/view/menu/k;

    iget-object v0, p0, Landroidx/appcompat/view/menu/l;->j:Landroid/widget/PopupWindow$OnDismissListener;

    if-eqz v0, :cond_a

    invoke-interface {v0}, Landroid/widget/PopupWindow$OnDismissListener;->onDismiss()V

    :cond_a
    return-void
.end method

.method public final d(IIZZ)V
    .registers 8

    invoke-virtual {p0}, Landroidx/appcompat/view/menu/l;->a()Landroidx/appcompat/view/menu/k;

    move-result-object v0

    invoke-virtual {v0, p4}, Landroidx/appcompat/view/menu/k;->r(Z)V

    if-eqz p3, :cond_48

    iget p3, p0, Landroidx/appcompat/view/menu/l;->f:I

    iget-object p4, p0, Landroidx/appcompat/view/menu/l;->e:Landroid/view/View;

    invoke-virtual {p4}, Landroid/view/View;->getLayoutDirection()I

    move-result p4

    invoke-static {p3, p4}, Landroid/view/Gravity;->getAbsoluteGravity(II)I

    move-result p3

    and-int/lit8 p3, p3, 0x7

    const/4 p4, 0x5

    if-ne p3, p4, :cond_21

    iget-object p3, p0, Landroidx/appcompat/view/menu/l;->e:Landroid/view/View;

    invoke-virtual {p3}, Landroid/view/View;->getWidth()I

    move-result p3

    sub-int/2addr p1, p3

    :cond_21
    invoke-virtual {v0, p1}, Landroidx/appcompat/view/menu/k;->p(I)V

    invoke-virtual {v0, p2}, Landroidx/appcompat/view/menu/k;->s(I)V

    iget-object p3, p0, Landroidx/appcompat/view/menu/l;->a:Landroid/content/Context;

    invoke-virtual {p3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p3

    iget p3, p3, Landroid/util/DisplayMetrics;->density:F

    const/high16 p4, 0x42400000    # 48.0f

    mul-float p3, p3, p4

    const/high16 p4, 0x40000000    # 2.0f

    div-float/2addr p3, p4

    float-to-int p3, p3

    new-instance p4, Landroid/graphics/Rect;

    sub-int v1, p1, p3

    sub-int v2, p2, p3

    add-int/2addr p1, p3

    add-int/2addr p2, p3

    invoke-direct {p4, v1, v2, p1, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object p4, v0, Landroidx/appcompat/view/menu/k;->a:Landroid/graphics/Rect;

    :cond_48
    invoke-interface {v0}, Landroidx/appcompat/view/menu/p;->show()V

    return-void
.end method

###### Class androidx.appcompat.view.menu.l.a (androidx.appcompat.view.menu.l$a)
.class public final Landroidx/appcompat/view/menu/l$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/PopupWindow$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/appcompat/view/menu/l;


# direct methods
.method public constructor <init>(Landroidx/appcompat/view/menu/l;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/view/menu/l$a;->a:Landroidx/appcompat/view/menu/l;

    return-void
.end method


# virtual methods
.method public final onDismiss()V
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/view/menu/l$a;->a:Landroidx/appcompat/view/menu/l;

    invoke-virtual {v0}, Landroidx/appcompat/view/menu/l;->c()V

    return-void
.end method
