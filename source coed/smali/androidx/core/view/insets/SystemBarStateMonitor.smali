###### Class androidx.core.view.insets.SystemBarStateMonitor (androidx.core.view.insets.SystemBarStateMonitor)
.class public final Landroidx/core/view/insets/SystemBarStateMonitor;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/view/View;

.field public final b:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/core/view/insets/SystemBarStateMonitor$b;",
            ">;"
        }
    .end annotation
.end field

.field public c:Ll0/b;

.field public d:Ll0/b;

.field public e:I


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/core/view/insets/SystemBarStateMonitor;->b:Ljava/util/ArrayList;

    sget-object v0, Ll0/b;->e:Ll0/b;

    iput-object v0, p0, Landroidx/core/view/insets/SystemBarStateMonitor;->c:Ll0/b;

    iput-object v0, p0, Landroidx/core/view/insets/SystemBarStateMonitor;->d:Ll0/b;

    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    instance-of v1, v0, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    if-eqz v1, :cond_20

    check-cast v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result v0

    goto :goto_21

    :cond_20
    const/4 v0, 0x0

    :goto_21
    iput v0, p0, Landroidx/core/view/insets/SystemBarStateMonitor;->e:I

    new-instance v0, Landroidx/core/view/insets/SystemBarStateMonitor$1;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1}, Landroidx/core/view/insets/SystemBarStateMonitor$1;-><init>(Landroidx/core/view/insets/SystemBarStateMonitor;Landroid/content/Context;Landroid/view/ViewGroup;)V

    iput-object v0, p0, Landroidx/core/view/insets/SystemBarStateMonitor;->a:Landroid/view/View;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setWillNotDraw(Z)V

    new-instance v1, Landroidx/core/view/insets/a;

    invoke-direct {v1, p0}, Landroidx/core/view/insets/a;-><init>(Ljava/lang/Object;)V

    sget-object v3, Lt0/i0;->a:Ljava/util/WeakHashMap;

    invoke-static {v0, v1}, Lt0/i0$d;->l(Landroid/view/View;Lt0/t;)V

    new-instance v1, Landroidx/core/view/insets/SystemBarStateMonitor$a;

    invoke-direct {v1, p0}, Landroidx/core/view/insets/SystemBarStateMonitor$a;-><init>(Landroidx/core/view/insets/SystemBarStateMonitor;)V

    invoke-static {v0, v1}, Lt0/i0;->u(Landroid/view/View;Lt0/t0$b;)V

    invoke-virtual {p1, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    return-void
.end method

###### Class androidx.core.view.insets.SystemBarStateMonitor.AnonymousClass1 (androidx.core.view.insets.SystemBarStateMonitor$1)
.class Landroidx/core/view/insets/SystemBarStateMonitor$1;
.super Landroid/view/View;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/view/ViewGroup;

.field public final synthetic b:Landroidx/core/view/insets/SystemBarStateMonitor;


# direct methods
.method public constructor <init>(Landroidx/core/view/insets/SystemBarStateMonitor;Landroid/content/Context;Landroid/view/ViewGroup;)V
    .registers 4

    iput-object p1, p0, Landroidx/core/view/insets/SystemBarStateMonitor$1;->b:Landroidx/core/view/insets/SystemBarStateMonitor;

    iput-object p3, p0, Landroidx/core/view/insets/SystemBarStateMonitor$1;->a:Landroid/view/ViewGroup;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 5

    iget-object p1, p0, Landroidx/core/view/insets/SystemBarStateMonitor$1;->b:Landroidx/core/view/insets/SystemBarStateMonitor;

    iget-object v0, p1, Landroidx/core/view/insets/SystemBarStateMonitor;->b:Ljava/util/ArrayList;

    iget-object v1, p0, Landroidx/core/view/insets/SystemBarStateMonitor$1;->a:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    instance-of v2, v1, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v2, :cond_15

    check-cast v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result v1

    goto :goto_16

    :cond_15
    const/4 v1, 0x0

    :goto_16
    iget v2, p1, Landroidx/core/view/insets/SystemBarStateMonitor;->e:I

    if-eq v2, v1, :cond_30

    iput v1, p1, Landroidx/core/view/insets/SystemBarStateMonitor;->e:I

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    :goto_22
    if-ltz p1, :cond_30

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/core/view/insets/SystemBarStateMonitor$b;

    invoke-interface {v1}, Landroidx/core/view/insets/SystemBarStateMonitor$b;->c()V

    add-int/lit8 p1, p1, -0x1

    goto :goto_22

    :cond_30
    return-void
.end method

###### Class androidx.core.view.insets.SystemBarStateMonitor.a (androidx.core.view.insets.SystemBarStateMonitor$a)
.class public final Landroidx/core/view/insets/SystemBarStateMonitor$a;
.super Lt0/t0$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final b:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lt0/t0;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic c:Landroidx/core/view/insets/SystemBarStateMonitor;


# direct methods
.method public constructor <init>(Landroidx/core/view/insets/SystemBarStateMonitor;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/core/view/insets/SystemBarStateMonitor$a;->c:Landroidx/core/view/insets/SystemBarStateMonitor;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Landroidx/core/view/insets/SystemBarStateMonitor$a;->b:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public final a(Lt0/t0;)V
    .registers 4

    iget-object v0, p0, Landroidx/core/view/insets/SystemBarStateMonitor$a;->c:Landroidx/core/view/insets/SystemBarStateMonitor;

    iget-object v0, v0, Landroidx/core/view/insets/SystemBarStateMonitor;->b:Ljava/util/ArrayList;

    iget-object v1, p1, Lt0/t0;->a:Lt0/t0$e;

    invoke-virtual {v1}, Lt0/t0$e;->d()I

    move-result v1

    and-int/lit16 v1, v1, 0x207

    if-eqz v1, :cond_27

    iget-object v1, p0, Landroidx/core/view/insets/SystemBarStateMonitor$a;->b:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    :goto_19
    if-ltz p1, :cond_27

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/core/view/insets/SystemBarStateMonitor$b;

    invoke-interface {v1}, Landroidx/core/view/insets/SystemBarStateMonitor$b;->b()V

    add-int/lit8 p1, p1, -0x1

    goto :goto_19

    :cond_27
    return-void
.end method

.method public final b(Lt0/t0;)V
    .registers 4

    iget-object v0, p0, Landroidx/core/view/insets/SystemBarStateMonitor$a;->c:Landroidx/core/view/insets/SystemBarStateMonitor;

    iget-object v0, v0, Landroidx/core/view/insets/SystemBarStateMonitor;->b:Ljava/util/ArrayList;

    iget-object p1, p1, Lt0/t0;->a:Lt0/t0$e;

    invoke-virtual {p1}, Lt0/t0$e;->d()I

    move-result p1

    and-int/lit16 p1, p1, 0x207

    if-eqz p1, :cond_22

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    :goto_14
    if-ltz p1, :cond_22

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/core/view/insets/SystemBarStateMonitor$b;

    invoke-interface {v1}, Landroidx/core/view/insets/SystemBarStateMonitor$b;->a()V

    add-int/lit8 p1, p1, -0x1

    goto :goto_14

    :cond_22
    return-void
.end method

.method public final c(Lt0/x0;Ljava/util/List;)Lt0/x0;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lt0/x0;",
            "Ljava/util/List<",
            "Lt0/t0;",
            ">;)",
            "Lt0/x0;"
        }
    .end annotation

    iget-object v0, p0, Landroidx/core/view/insets/SystemBarStateMonitor$a;->c:Landroidx/core/view/insets/SystemBarStateMonitor;

    iget-object v0, v0, Landroidx/core/view/insets/SystemBarStateMonitor;->b:Ljava/util/ArrayList;

    new-instance v1, Landroid/graphics/RectF;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v2, v2, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    :goto_11
    if-ltz v2, :cond_48

    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lt0/t0;

    iget-object v4, p0, Landroidx/core/view/insets/SystemBarStateMonitor$a;->b:Ljava/util/HashMap;

    invoke-virtual {v4, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    if-eqz v4, :cond_45

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget-object v3, v3, Lt0/t0;->a:Lt0/t0$e;

    invoke-virtual {v3}, Lt0/t0$e;->a()F

    move-result v3

    and-int/lit8 v5, v4, 0x1

    if-eqz v5, :cond_33

    iput v3, v1, Landroid/graphics/RectF;->left:F

    :cond_33
    and-int/lit8 v5, v4, 0x2

    if-eqz v5, :cond_39

    iput v3, v1, Landroid/graphics/RectF;->top:F

    :cond_39
    and-int/lit8 v5, v4, 0x4

    if-eqz v5, :cond_3f

    iput v3, v1, Landroid/graphics/RectF;->right:F

    :cond_3f
    and-int/lit8 v4, v4, 0x8

    if-eqz v4, :cond_45

    iput v3, v1, Landroid/graphics/RectF;->bottom:F

    :cond_45
    add-int/lit8 v2, v2, -0x1

    goto :goto_11

    :cond_48
    const/16 p2, 0x207

    iget-object v1, p1, Lt0/x0;->a:Lt0/x0$o;

    invoke-virtual {v1, p2}, Lt0/x0$o;->f(I)Ll0/b;

    move-result-object p2

    const/16 v1, 0x40

    iget-object v2, p1, Lt0/x0;->a:Lt0/x0$o;

    invoke-virtual {v2, v1}, Lt0/x0$o;->f(I)Ll0/b;

    move-result-object v1

    invoke-static {p2, v1}, Ll0/b;->b(Ll0/b;Ll0/b;)Ll0/b;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    :goto_61
    if-ltz p2, :cond_6f

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/core/view/insets/SystemBarStateMonitor$b;

    invoke-interface {v1}, Landroidx/core/view/insets/SystemBarStateMonitor$b;->e()V

    add-int/lit8 p2, p2, -0x1

    goto :goto_61

    :cond_6f
    return-object p1
.end method

.method public final d(Lt0/t0;Lt0/t0$a;)Lt0/t0$a;
    .registers 8

    iget-object v0, p1, Lt0/t0;->a:Lt0/t0$e;

    invoke-virtual {v0}, Lt0/t0$e;->d()I

    move-result v0

    and-int/lit16 v0, v0, 0x207

    if-eqz v0, :cond_38

    iget-object v0, p2, Lt0/t0$a;->b:Ll0/b;

    iget-object v1, p2, Lt0/t0$a;->a:Ll0/b;

    iget v2, v0, Ll0/b;->a:I

    iget v3, v1, Ll0/b;->a:I

    if-eq v2, v3, :cond_16

    const/4 v2, 0x1

    goto :goto_17

    :cond_16
    const/4 v2, 0x0

    :goto_17
    iget v3, v0, Ll0/b;->b:I

    iget v4, v1, Ll0/b;->b:I

    if-eq v3, v4, :cond_1f

    or-int/lit8 v2, v2, 0x2

    :cond_1f
    iget v3, v0, Ll0/b;->c:I

    iget v4, v1, Ll0/b;->c:I

    if-eq v3, v4, :cond_27

    or-int/lit8 v2, v2, 0x4

    :cond_27
    iget v0, v0, Ll0/b;->d:I

    iget v1, v1, Ll0/b;->d:I

    if-eq v0, v1, :cond_2f

    or-int/lit8 v2, v2, 0x8

    :cond_2f
    iget-object v0, p0, Landroidx/core/view/insets/SystemBarStateMonitor$a;->b:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_38
    return-object p2
.end method

###### Class androidx.core.view.insets.SystemBarStateMonitor.b (androidx.core.view.insets.SystemBarStateMonitor$b)
.class public interface abstract Landroidx/core/view/insets/SystemBarStateMonitor$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract a()V
.end method

.method public abstract b()V
.end method

.method public abstract c()V
.end method

.method public abstract d(Ll0/b;Ll0/b;)V
.end method

.method public abstract e()V
.end method
