###### Class androidx.appcompat.app.c0 (androidx.appcompat.app.c0)
.class public final Landroidx/appcompat/app/c0;
.super Landroidx/appcompat/app/a;

# interfaces
.implements Landroidx/appcompat/widget/ActionBarOverlayLayout$d;


# static fields
.field public static final y:Landroid/view/animation/AccelerateInterpolator;

.field public static final z:Landroid/view/animation/DecelerateInterpolator;


# instance fields
.field public a:Landroid/content/Context;

.field public b:Landroid/content/Context;

.field public c:Landroidx/appcompat/widget/ActionBarOverlayLayout;

.field public d:Landroidx/appcompat/widget/ActionBarContainer;

.field public e:Landroidx/appcompat/widget/w;

.field public f:Landroidx/appcompat/widget/ActionBarContextView;

.field public final g:Landroid/view/View;

.field public h:Z

.field public i:Landroidx/appcompat/app/c0$d;

.field public j:Landroidx/appcompat/app/c0$d;

.field public k:Landroidx/appcompat/app/AppCompatDelegateImpl$d;

.field public l:Z

.field public final m:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/appcompat/app/a$b;",
            ">;"
        }
    .end annotation
.end field

.field public n:I

.field public o:Z

.field public p:Z

.field public q:Z

.field public r:Z

.field public s:Ln/g;

.field public t:Z

.field public u:Z

.field public final v:Landroidx/appcompat/app/c0$a;

.field public final w:Landroidx/appcompat/app/c0$b;

.field public final x:Landroidx/appcompat/app/c0$c;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    sput-object v0, Landroidx/appcompat/app/c0;->y:Landroid/view/animation/AccelerateInterpolator;

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    sput-object v0, Landroidx/appcompat/app/c0;->z:Landroid/view/animation/DecelerateInterpolator;

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Z)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/appcompat/app/c0;->m:Ljava/util/ArrayList;

    const/4 v0, 0x0

    iput v0, p0, Landroidx/appcompat/app/c0;->n:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/appcompat/app/c0;->o:Z

    iput-boolean v0, p0, Landroidx/appcompat/app/c0;->r:Z

    new-instance v0, Landroidx/appcompat/app/c0$a;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/c0$a;-><init>(Landroidx/appcompat/app/c0;)V

    iput-object v0, p0, Landroidx/appcompat/app/c0;->v:Landroidx/appcompat/app/c0$a;

    new-instance v0, Landroidx/appcompat/app/c0$b;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/c0$b;-><init>(Landroidx/appcompat/app/c0;)V

    iput-object v0, p0, Landroidx/appcompat/app/c0;->w:Landroidx/appcompat/app/c0$b;

    new-instance v0, Landroidx/appcompat/app/c0$c;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/c0$c;-><init>(Landroidx/appcompat/app/c0;)V

    iput-object v0, p0, Landroidx/appcompat/app/c0;->x:Landroidx/appcompat/app/c0$c;

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/c0;->u(Landroid/view/View;)V

    if-nez p2, :cond_42

    const p2, 0x1020002

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Landroidx/appcompat/app/c0;->g:Landroid/view/View;

    :cond_42
    return-void
.end method

.method public constructor <init>(Landroid/app/Dialog;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/appcompat/app/c0;->m:Ljava/util/ArrayList;

    const/4 v0, 0x0

    iput v0, p0, Landroidx/appcompat/app/c0;->n:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/appcompat/app/c0;->o:Z

    iput-boolean v0, p0, Landroidx/appcompat/app/c0;->r:Z

    new-instance v0, Landroidx/appcompat/app/c0$a;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/c0$a;-><init>(Landroidx/appcompat/app/c0;)V

    iput-object v0, p0, Landroidx/appcompat/app/c0;->v:Landroidx/appcompat/app/c0$a;

    new-instance v0, Landroidx/appcompat/app/c0$b;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/c0$b;-><init>(Landroidx/appcompat/app/c0;)V

    iput-object v0, p0, Landroidx/appcompat/app/c0;->w:Landroidx/appcompat/app/c0$b;

    new-instance v0, Landroidx/appcompat/app/c0$c;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/c0$c;-><init>(Landroidx/appcompat/app/c0;)V

    iput-object v0, p0, Landroidx/appcompat/app/c0;->x:Landroidx/appcompat/app/c0$c;

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/c0;->u(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public final b()Z
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/app/c0;->e:Landroidx/appcompat/widget/w;

    if-eqz v0, :cond_11

    invoke-interface {v0}, Landroidx/appcompat/widget/w;->h()Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Landroidx/appcompat/app/c0;->e:Landroidx/appcompat/widget/w;

    invoke-interface {v0}, Landroidx/appcompat/widget/w;->collapseActionView()V

    const/4 v0, 0x1

    return v0

    :cond_11
    const/4 v0, 0x0

    return v0
.end method

.method public final c(Z)V
    .registers 5

    iget-boolean v0, p0, Landroidx/appcompat/app/c0;->l:Z

    if-ne p1, v0, :cond_5

    goto :goto_1c

    :cond_5
    iput-boolean p1, p0, Landroidx/appcompat/app/c0;->l:Z

    iget-object p1, p0, Landroidx/appcompat/app/c0;->m:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_e
    if-ge v1, v0, :cond_1c

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/appcompat/app/a$b;

    invoke-interface {v2}, Landroidx/appcompat/app/a$b;->a()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    :cond_1c
    :goto_1c
    return-void
.end method

.method public final d()I
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/app/c0;->e:Landroidx/appcompat/widget/w;

    invoke-interface {v0}, Landroidx/appcompat/widget/w;->s()I

    move-result v0

    return v0
.end method

.method public final e()Landroid/content/Context;
    .registers 5

    iget-object v0, p0, Landroidx/appcompat/app/c0;->b:Landroid/content/Context;

    if-nez v0, :cond_28

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    iget-object v1, p0, Landroidx/appcompat/app/c0;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x7f04000c

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz v0, :cond_24

    new-instance v1, Landroid/view/ContextThemeWrapper;

    iget-object v2, p0, Landroidx/appcompat/app/c0;->a:Landroid/content/Context;

    invoke-direct {v1, v2, v0}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    iput-object v1, p0, Landroidx/appcompat/app/c0;->b:Landroid/content/Context;

    goto :goto_28

    :cond_24
    iget-object v0, p0, Landroidx/appcompat/app/c0;->a:Landroid/content/Context;

    iput-object v0, p0, Landroidx/appcompat/app/c0;->b:Landroid/content/Context;

    :cond_28
    :goto_28
    iget-object v0, p0, Landroidx/appcompat/app/c0;->b:Landroid/content/Context;

    return-object v0
.end method

.method public final g()V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/app/c0;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/high16 v1, 0x7f050000

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    invoke-virtual {p0, v0}, Landroidx/appcompat/app/c0;->v(Z)V

    return-void
.end method

.method public final i(ILandroid/view/KeyEvent;)Z
    .registers 7

    iget-object v0, p0, Landroidx/appcompat/app/c0;->i:Landroidx/appcompat/app/c0$d;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    goto :goto_23

    :cond_6
    iget-object v0, v0, Landroidx/appcompat/app/c0$d;->d:Landroidx/appcompat/view/menu/h;

    if-eqz v0, :cond_23

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getDeviceId()I

    move-result v2

    invoke-static {v2}, Landroid/view/KeyCharacterMap;->load(I)Landroid/view/KeyCharacterMap;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/KeyCharacterMap;->getKeyboardType()I

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_1a

    goto :goto_1b

    :cond_1a
    const/4 v3, 0x0

    :goto_1b
    invoke-virtual {v0, v3}, Landroidx/appcompat/view/menu/h;->setQwertyMode(Z)V

    invoke-virtual {v0, p1, p2, v1}, Landroidx/appcompat/view/menu/h;->performShortcut(ILandroid/view/KeyEvent;I)Z

    move-result p1

    return p1

    :cond_23
    :goto_23
    return v1
.end method

.method public final l(Z)V
    .registers 3

    iget-boolean v0, p0, Landroidx/appcompat/app/c0;->h:Z

    if-nez v0, :cond_7

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/c0;->m(Z)V

    :cond_7
    return-void
.end method

.method public final m(Z)V
    .registers 5

    const/4 v0, 0x4

    if-eqz p1, :cond_5

    const/4 p1, 0x4

    goto :goto_6

    :cond_5
    const/4 p1, 0x0

    :goto_6
    iget-object v1, p0, Landroidx/appcompat/app/c0;->e:Landroidx/appcompat/widget/w;

    invoke-interface {v1}, Landroidx/appcompat/widget/w;->s()I

    move-result v1

    const/4 v2, 0x1

    iput-boolean v2, p0, Landroidx/appcompat/app/c0;->h:Z

    iget-object v2, p0, Landroidx/appcompat/app/c0;->e:Landroidx/appcompat/widget/w;

    and-int/2addr p1, v0

    and-int/lit8 v0, v1, -0x5

    or-int/2addr p1, v0

    invoke-interface {v2, p1}, Landroidx/appcompat/widget/w;->i(I)V

    return-void
.end method

.method public final n()V
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/app/c0;->e:Landroidx/appcompat/widget/w;

    invoke-interface {v0}, Landroidx/appcompat/widget/w;->l()V

    return-void
.end method

.method public final o(Z)V
    .registers 2

    iput-boolean p1, p0, Landroidx/appcompat/app/c0;->t:Z

    if-nez p1, :cond_b

    iget-object p1, p0, Landroidx/appcompat/app/c0;->s:Ln/g;

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Ln/g;->a()V

    :cond_b
    return-void
.end method

.method public final p(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/app/c0;->e:Landroidx/appcompat/widget/w;

    invoke-interface {v0, p1}, Landroidx/appcompat/widget/w;->j(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final q(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/app/c0;->e:Landroidx/appcompat/widget/w;

    invoke-interface {v0, p1}, Landroidx/appcompat/widget/w;->setTitle(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final r(Ljava/lang/CharSequence;)V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/app/c0;->e:Landroidx/appcompat/widget/w;

    invoke-interface {v0, p1}, Landroidx/appcompat/widget/w;->setWindowTitle(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final s(Landroidx/appcompat/app/AppCompatDelegateImpl$d;)Ln/a;
    .registers 4

    iget-object v0, p0, Landroidx/appcompat/app/c0;->i:Landroidx/appcompat/app/c0$d;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroidx/appcompat/app/c0$d;->c()V

    :cond_7
    iget-object v0, p0, Landroidx/appcompat/app/c0;->c:Landroidx/appcompat/widget/ActionBarOverlayLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->setHideOnContentScrollEnabled(Z)V

    iget-object v0, p0, Landroidx/appcompat/app/c0;->f:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v0}, Landroidx/appcompat/widget/ActionBarContextView;->g()V

    new-instance v0, Landroidx/appcompat/app/c0$d;

    iget-object v1, p0, Landroidx/appcompat/app/c0;->f:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1}, Landroidx/appcompat/app/c0$d;-><init>(Landroidx/appcompat/app/c0;Landroid/content/Context;Landroidx/appcompat/app/AppCompatDelegateImpl$d;)V

    iget-object p1, v0, Landroidx/appcompat/app/c0$d;->d:Landroidx/appcompat/view/menu/h;

    invoke-virtual {p1}, Landroidx/appcompat/view/menu/h;->w()V

    :try_start_22
    iget-object v1, v0, Landroidx/appcompat/app/c0$d;->e:Landroidx/appcompat/app/AppCompatDelegateImpl$d;

    iget-object v1, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$d;->a:Ln/e$a;

    invoke-virtual {v1, v0, p1}, Ln/e$a;->c(Ln/a;Landroid/view/Menu;)Z

    move-result v1
    :try_end_2a
    .catchall {:try_start_22 .. :try_end_2a} :catchall_40

    invoke-virtual {p1}, Landroidx/appcompat/view/menu/h;->v()V

    if-eqz v1, :cond_3e

    iput-object v0, p0, Landroidx/appcompat/app/c0;->i:Landroidx/appcompat/app/c0$d;

    invoke-virtual {v0}, Landroidx/appcompat/app/c0$d;->i()V

    iget-object p1, p0, Landroidx/appcompat/app/c0;->f:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/ActionBarContextView;->e(Ln/a;)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/c0;->t(Z)V

    return-object v0

    :cond_3e
    const/4 p1, 0x0

    return-object p1

    :catchall_40
    move-exception v0

    invoke-virtual {p1}, Landroidx/appcompat/view/menu/h;->v()V

    throw v0
.end method

.method public final t(Z)V
    .registers 10

    const/4 v0, 0x0

    if-eqz p1, :cond_15

    iget-boolean v1, p0, Landroidx/appcompat/app/c0;->q:Z

    if-nez v1, :cond_25

    const/4 v1, 0x1

    iput-boolean v1, p0, Landroidx/appcompat/app/c0;->q:Z

    iget-object v2, p0, Landroidx/appcompat/app/c0;->c:Landroidx/appcompat/widget/ActionBarOverlayLayout;

    if-eqz v2, :cond_11

    invoke-virtual {v2, v1}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->setShowingForActionMode(Z)V

    :cond_11
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/c0;->w(Z)V

    goto :goto_25

    :cond_15
    iget-boolean v1, p0, Landroidx/appcompat/app/c0;->q:Z

    if-eqz v1, :cond_25

    iput-boolean v0, p0, Landroidx/appcompat/app/c0;->q:Z

    iget-object v1, p0, Landroidx/appcompat/app/c0;->c:Landroidx/appcompat/widget/ActionBarOverlayLayout;

    if-eqz v1, :cond_22

    invoke-virtual {v1, v0}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->setShowingForActionMode(Z)V

    :cond_22
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/c0;->w(Z)V

    :cond_25
    :goto_25
    iget-object v1, p0, Landroidx/appcompat/app/c0;->d:Landroidx/appcompat/widget/ActionBarContainer;

    invoke-virtual {v1}, Landroid/view/View;->isLaidOut()Z

    move-result v1

    const/16 v2, 0x8

    const/4 v3, 0x4

    if-eqz v1, :cond_86

    const-wide/16 v4, 0xc8

    const-wide/16 v6, 0x64

    if-eqz p1, :cond_43

    iget-object p1, p0, Landroidx/appcompat/app/c0;->e:Landroidx/appcompat/widget/w;

    invoke-interface {p1, v3, v6, v7}, Landroidx/appcompat/widget/w;->k(IJ)Lt0/p0;

    move-result-object p1

    iget-object v1, p0, Landroidx/appcompat/app/c0;->f:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v1, v0, v4, v5}, Landroidx/appcompat/widget/ActionBarContextView;->h(IJ)Lt0/p0;

    move-result-object v0

    goto :goto_4f

    :cond_43
    iget-object p1, p0, Landroidx/appcompat/app/c0;->e:Landroidx/appcompat/widget/w;

    invoke-interface {p1, v0, v4, v5}, Landroidx/appcompat/widget/w;->k(IJ)Lt0/p0;

    move-result-object v0

    iget-object p1, p0, Landroidx/appcompat/app/c0;->f:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p1, v2, v6, v7}, Landroidx/appcompat/widget/ActionBarContextView;->h(IJ)Lt0/p0;

    move-result-object p1

    :goto_4f
    new-instance v1, Ln/g;

    invoke-direct {v1}, Ln/g;-><init>()V

    iget-object v2, v1, Ln/g;->a:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p1, p1, Lt0/p0;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    if-eqz p1, :cond_6c

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->getDuration()J

    move-result-wide v3

    goto :goto_6e

    :cond_6c
    const-wide/16 v3, 0x0

    :goto_6e
    iget-object p1, v0, Lt0/p0;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    if-eqz p1, :cond_7f

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v3, v4}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    :cond_7f
    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1}, Ln/g;->b()V

    return-void

    :cond_86
    if-eqz p1, :cond_93

    iget-object p1, p0, Landroidx/appcompat/app/c0;->e:Landroidx/appcompat/widget/w;

    invoke-interface {p1, v3}, Landroidx/appcompat/widget/w;->r(I)V

    iget-object p1, p0, Landroidx/appcompat/app/c0;->f:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/ActionBarContextView;->setVisibility(I)V

    return-void

    :cond_93
    iget-object p1, p0, Landroidx/appcompat/app/c0;->e:Landroidx/appcompat/widget/w;

    invoke-interface {p1, v0}, Landroidx/appcompat/widget/w;->r(I)V

    iget-object p1, p0, Landroidx/appcompat/app/c0;->f:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p1, v2}, Landroidx/appcompat/widget/ActionBarContextView;->setVisibility(I)V

    return-void
.end method

.method public final u(Landroid/view/View;)V
    .registers 8

    const v0, 0x7f0a0627

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    iput-object v0, p0, Landroidx/appcompat/app/c0;->c:Landroidx/appcompat/widget/ActionBarOverlayLayout;

    if-eqz v0, :cond_10

    invoke-virtual {v0, p0}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->setActionBarVisibilityCallback(Landroidx/appcompat/widget/ActionBarOverlayLayout$d;)V

    :cond_10
    const v0, 0x7f0a0078

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroidx/appcompat/widget/w;

    if-eqz v1, :cond_1e

    check-cast v0, Landroidx/appcompat/widget/w;

    goto :goto_28

    :cond_1e
    instance-of v1, v0, Landroidx/appcompat/widget/Toolbar;

    if-eqz v1, :cond_cb

    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v0}, Landroidx/appcompat/widget/Toolbar;->getWrapper()Landroidx/appcompat/widget/w;

    move-result-object v0

    :goto_28
    iput-object v0, p0, Landroidx/appcompat/app/c0;->e:Landroidx/appcompat/widget/w;

    const v0, 0x7f0a0081

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/ActionBarContextView;

    iput-object v0, p0, Landroidx/appcompat/app/c0;->f:Landroidx/appcompat/widget/ActionBarContextView;

    const v0, 0x7f0a007a

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/ActionBarContainer;

    iput-object p1, p0, Landroidx/appcompat/app/c0;->d:Landroidx/appcompat/widget/ActionBarContainer;

    iget-object v0, p0, Landroidx/appcompat/app/c0;->e:Landroidx/appcompat/widget/w;

    if-eqz v0, :cond_b9

    iget-object v1, p0, Landroidx/appcompat/app/c0;->f:Landroidx/appcompat/widget/ActionBarContextView;

    if-eqz v1, :cond_b9

    if-eqz p1, :cond_b9

    invoke-interface {v0}, Landroidx/appcompat/widget/w;->getContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Landroidx/appcompat/app/c0;->a:Landroid/content/Context;

    iget-object p1, p0, Landroidx/appcompat/app/c0;->e:Landroidx/appcompat/widget/w;

    invoke-interface {p1}, Landroidx/appcompat/widget/w;->s()I

    move-result p1

    and-int/lit8 p1, p1, 0x4

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_5e

    const/4 p1, 0x1

    goto :goto_5f

    :cond_5e
    const/4 p1, 0x0

    :goto_5f
    if-eqz p1, :cond_63

    iput-boolean v0, p0, Landroidx/appcompat/app/c0;->h:Z

    :cond_63
    iget-object v2, p0, Landroidx/appcompat/app/c0;->a:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    iget v3, v3, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    const/16 v4, 0xe

    iget-object p1, p0, Landroidx/appcompat/app/c0;->e:Landroidx/appcompat/widget/w;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const/high16 v2, 0x7f050000

    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p1

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/c0;->v(Z)V

    iget-object p1, p0, Landroidx/appcompat/app/c0;->a:Landroid/content/Context;

    sget-object v2, Li/a;->a:[I

    const v3, 0x7f040007

    const/4 v5, 0x0

    invoke-virtual {p1, v5, v2, v3, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    invoke-virtual {p1, v4, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v2

    if-eqz v2, :cond_a5

    iget-object v2, p0, Landroidx/appcompat/app/c0;->c:Landroidx/appcompat/widget/ActionBarOverlayLayout;

    iget-boolean v3, v2, Landroidx/appcompat/widget/ActionBarOverlayLayout;->g:Z

    if-eqz v3, :cond_9d

    iput-boolean v0, p0, Landroidx/appcompat/app/c0;->u:Z

    invoke-virtual {v2, v0}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->setHideOnContentScrollEnabled(Z)V

    goto :goto_a5

    :cond_9d
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Action bar must be in overlay mode (Window.FEATURE_OVERLAY_ACTION_BAR) to enable hide on content scroll"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_a5
    :goto_a5
    const/16 v0, 0xc

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    if-eqz v0, :cond_b5

    int-to-float v0, v0

    iget-object v1, p0, Landroidx/appcompat/app/c0;->d:Landroidx/appcompat/widget/ActionBarContainer;

    sget-object v2, Lt0/i0;->a:Ljava/util/WeakHashMap;

    invoke-static {v1, v0}, Lt0/i0$d;->k(Landroid/view/View;F)V

    :cond_b5
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void

    :cond_b9
    new-instance p1, Ljava/lang/IllegalStateException;

    const-class v0, Landroidx/appcompat/app/c0;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, " can only be used with a compatible window decor layout"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_cb
    new-instance p1, Ljava/lang/IllegalStateException;

    if-eqz v0, :cond_d8

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    goto :goto_da

    :cond_d8
    const-string v0, "null"

    :goto_da
    const-string v1, "Can\'t make a decor toolbar out of "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final v(Z)V
    .registers 3

    const/4 v0, 0x0

    if-nez p1, :cond_e

    iget-object p1, p0, Landroidx/appcompat/app/c0;->e:Landroidx/appcompat/widget/w;

    invoke-interface {p1}, Landroidx/appcompat/widget/w;->p()V

    iget-object p1, p0, Landroidx/appcompat/app/c0;->d:Landroidx/appcompat/widget/ActionBarContainer;

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/ActionBarContainer;->setTabContainer(Landroidx/appcompat/widget/ScrollingTabContainerView;)V

    goto :goto_18

    :cond_e
    iget-object p1, p0, Landroidx/appcompat/app/c0;->d:Landroidx/appcompat/widget/ActionBarContainer;

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/ActionBarContainer;->setTabContainer(Landroidx/appcompat/widget/ScrollingTabContainerView;)V

    iget-object p1, p0, Landroidx/appcompat/app/c0;->e:Landroidx/appcompat/widget/w;

    invoke-interface {p1}, Landroidx/appcompat/widget/w;->p()V

    :goto_18
    iget-object p1, p0, Landroidx/appcompat/app/c0;->e:Landroidx/appcompat/widget/w;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p0, Landroidx/appcompat/app/c0;->e:Landroidx/appcompat/widget/w;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Landroidx/appcompat/widget/w;->n(Z)V

    iget-object p1, p0, Landroidx/appcompat/app/c0;->c:Landroidx/appcompat/widget/ActionBarOverlayLayout;

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->setHasNonEmbeddedTabs(Z)V

    return-void
.end method

.method public final w(Z)V
    .registers 13

    iget-boolean v0, p0, Landroidx/appcompat/app/c0;->p:Z

    iget-boolean v1, p0, Landroidx/appcompat/app/c0;->q:Z

    const-wide/16 v2, 0xfa

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    iget-object v6, p0, Landroidx/appcompat/app/c0;->x:Landroidx/appcompat/app/c0$c;

    iget-object v7, p0, Landroidx/appcompat/app/c0;->g:Landroid/view/View;

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-eqz v1, :cond_13

    goto/16 :goto_ac

    :cond_13
    if-eqz v0, :cond_ac

    iget-boolean v0, p0, Landroidx/appcompat/app/c0;->r:Z

    if-eqz v0, :cond_167

    iput-boolean v9, p0, Landroidx/appcompat/app/c0;->r:Z

    iget-object v0, p0, Landroidx/appcompat/app/c0;->s:Ln/g;

    if-eqz v0, :cond_22

    invoke-virtual {v0}, Ln/g;->a()V

    :cond_22
    iget v0, p0, Landroidx/appcompat/app/c0;->n:I

    iget-object v1, p0, Landroidx/appcompat/app/c0;->v:Landroidx/appcompat/app/c0$a;

    if-nez v0, :cond_a8

    iget-boolean v0, p0, Landroidx/appcompat/app/c0;->t:Z

    if-nez v0, :cond_2e

    if-eqz p1, :cond_a8

    :cond_2e
    iget-object v0, p0, Landroidx/appcompat/app/c0;->d:Landroidx/appcompat/widget/ActionBarContainer;

    invoke-virtual {v0, v5}, Landroid/view/View;->setAlpha(F)V

    iget-object v0, p0, Landroidx/appcompat/app/c0;->d:Landroidx/appcompat/widget/ActionBarContainer;

    invoke-virtual {v0, v8}, Landroidx/appcompat/widget/ActionBarContainer;->setTransitioning(Z)V

    new-instance v0, Ln/g;

    invoke-direct {v0}, Ln/g;-><init>()V

    iget-object v5, p0, Landroidx/appcompat/app/c0;->d:Landroidx/appcompat/widget/ActionBarContainer;

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v5

    neg-int v5, v5

    int-to-float v5, v5

    if-eqz p1, :cond_54

    filled-new-array {v9, v9}, [I

    move-result-object p1

    iget-object v9, p0, Landroidx/appcompat/app/c0;->d:Landroidx/appcompat/widget/ActionBarContainer;

    invoke-virtual {v9, p1}, Landroid/view/View;->getLocationInWindow([I)V

    aget p1, p1, v8

    int-to-float p1, p1

    sub-float/2addr v5, p1

    :cond_54
    iget-object p1, p0, Landroidx/appcompat/app/c0;->d:Landroidx/appcompat/widget/ActionBarContainer;

    invoke-static {p1}, Lt0/i0;->a(Landroid/view/View;)Lt0/p0;

    move-result-object p1

    invoke-virtual {p1, v5}, Lt0/p0;->e(F)V

    iget-object v8, p1, Lt0/p0;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v8}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/View;

    if-eqz v8, :cond_75

    if-eqz v6, :cond_6e

    new-instance v4, Lt0/o0;

    invoke-direct {v4, v6, v8}, Lt0/o0;-><init>(Lt0/r0;Landroid/view/View;)V

    :cond_6e
    invoke-virtual {v8}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    invoke-virtual {v6, v4}, Landroid/view/ViewPropertyAnimator;->setUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)Landroid/view/ViewPropertyAnimator;

    :cond_75
    iget-boolean v4, v0, Ln/g;->e:Z

    iget-object v6, v0, Ln/g;->a:Ljava/util/ArrayList;

    if-nez v4, :cond_7e

    invoke-virtual {v6, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_7e
    iget-boolean p1, p0, Landroidx/appcompat/app/c0;->o:Z

    if-eqz p1, :cond_92

    if-eqz v7, :cond_92

    invoke-static {v7}, Lt0/i0;->a(Landroid/view/View;)Lt0/p0;

    move-result-object p1

    invoke-virtual {p1, v5}, Lt0/p0;->e(F)V

    iget-boolean v4, v0, Ln/g;->e:Z

    if-nez v4, :cond_92

    invoke-virtual {v6, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_92
    iget-boolean p1, v0, Ln/g;->e:Z

    if-nez p1, :cond_9a

    sget-object v4, Landroidx/appcompat/app/c0;->y:Landroid/view/animation/AccelerateInterpolator;

    iput-object v4, v0, Ln/g;->c:Landroid/view/animation/Interpolator;

    :cond_9a
    if-nez p1, :cond_9e

    iput-wide v2, v0, Ln/g;->b:J

    :cond_9e
    if-nez p1, :cond_a2

    iput-object v1, v0, Ln/g;->d:Lt0/q0;

    :cond_a2
    iput-object v0, p0, Landroidx/appcompat/app/c0;->s:Ln/g;

    invoke-virtual {v0}, Ln/g;->b()V

    return-void

    :cond_a8
    invoke-virtual {v1}, Landroidx/appcompat/app/c0$a;->b()V

    return-void

    :cond_ac
    :goto_ac
    iget-boolean v0, p0, Landroidx/appcompat/app/c0;->r:Z

    if-nez v0, :cond_167

    iput-boolean v8, p0, Landroidx/appcompat/app/c0;->r:Z

    iget-object v0, p0, Landroidx/appcompat/app/c0;->s:Ln/g;

    if-eqz v0, :cond_b9

    invoke-virtual {v0}, Ln/g;->a()V

    :cond_b9
    iget-object v0, p0, Landroidx/appcompat/app/c0;->d:Landroidx/appcompat/widget/ActionBarContainer;

    invoke-virtual {v0, v9}, Landroidx/appcompat/widget/ActionBarContainer;->setVisibility(I)V

    iget v0, p0, Landroidx/appcompat/app/c0;->n:I

    iget-object v1, p0, Landroidx/appcompat/app/c0;->w:Landroidx/appcompat/app/c0$b;

    const/4 v10, 0x0

    if-nez v0, :cond_148

    iget-boolean v0, p0, Landroidx/appcompat/app/c0;->t:Z

    if-nez v0, :cond_cb

    if-eqz p1, :cond_148

    :cond_cb
    iget-object v0, p0, Landroidx/appcompat/app/c0;->d:Landroidx/appcompat/widget/ActionBarContainer;

    invoke-virtual {v0, v10}, Landroid/view/View;->setTranslationY(F)V

    iget-object v0, p0, Landroidx/appcompat/app/c0;->d:Landroidx/appcompat/widget/ActionBarContainer;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    if-eqz p1, :cond_e7

    filled-new-array {v9, v9}, [I

    move-result-object p1

    iget-object v5, p0, Landroidx/appcompat/app/c0;->d:Landroidx/appcompat/widget/ActionBarContainer;

    invoke-virtual {v5, p1}, Landroid/view/View;->getLocationInWindow([I)V

    aget p1, p1, v8

    int-to-float p1, p1

    sub-float/2addr v0, p1

    :cond_e7
    iget-object p1, p0, Landroidx/appcompat/app/c0;->d:Landroidx/appcompat/widget/ActionBarContainer;

    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationY(F)V

    new-instance p1, Ln/g;

    invoke-direct {p1}, Ln/g;-><init>()V

    iget-object v5, p0, Landroidx/appcompat/app/c0;->d:Landroidx/appcompat/widget/ActionBarContainer;

    invoke-static {v5}, Lt0/i0;->a(Landroid/view/View;)Lt0/p0;

    move-result-object v5

    invoke-virtual {v5, v10}, Lt0/p0;->e(F)V

    iget-object v8, v5, Lt0/p0;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v8}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/View;

    if-eqz v8, :cond_112

    if-eqz v6, :cond_10b

    new-instance v4, Lt0/o0;

    invoke-direct {v4, v6, v8}, Lt0/o0;-><init>(Lt0/r0;Landroid/view/View;)V

    :cond_10b
    invoke-virtual {v8}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    invoke-virtual {v6, v4}, Landroid/view/ViewPropertyAnimator;->setUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)Landroid/view/ViewPropertyAnimator;

    :cond_112
    iget-boolean v4, p1, Ln/g;->e:Z

    iget-object v6, p1, Ln/g;->a:Ljava/util/ArrayList;

    if-nez v4, :cond_11b

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_11b
    iget-boolean v4, p0, Landroidx/appcompat/app/c0;->o:Z

    if-eqz v4, :cond_132

    if-eqz v7, :cond_132

    invoke-virtual {v7, v0}, Landroid/view/View;->setTranslationY(F)V

    invoke-static {v7}, Lt0/i0;->a(Landroid/view/View;)Lt0/p0;

    move-result-object v0

    invoke-virtual {v0, v10}, Lt0/p0;->e(F)V

    iget-boolean v4, p1, Ln/g;->e:Z

    if-nez v4, :cond_132

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_132
    iget-boolean v0, p1, Ln/g;->e:Z

    if-nez v0, :cond_13a

    sget-object v4, Landroidx/appcompat/app/c0;->z:Landroid/view/animation/DecelerateInterpolator;

    iput-object v4, p1, Ln/g;->c:Landroid/view/animation/Interpolator;

    :cond_13a
    if-nez v0, :cond_13e

    iput-wide v2, p1, Ln/g;->b:J

    :cond_13e
    if-nez v0, :cond_142

    iput-object v1, p1, Ln/g;->d:Lt0/q0;

    :cond_142
    iput-object p1, p0, Landroidx/appcompat/app/c0;->s:Ln/g;

    invoke-virtual {p1}, Ln/g;->b()V

    goto :goto_15e

    :cond_148
    iget-object p1, p0, Landroidx/appcompat/app/c0;->d:Landroidx/appcompat/widget/ActionBarContainer;

    invoke-virtual {p1, v5}, Landroid/view/View;->setAlpha(F)V

    iget-object p1, p0, Landroidx/appcompat/app/c0;->d:Landroidx/appcompat/widget/ActionBarContainer;

    invoke-virtual {p1, v10}, Landroid/view/View;->setTranslationY(F)V

    iget-boolean p1, p0, Landroidx/appcompat/app/c0;->o:Z

    if-eqz p1, :cond_15b

    if-eqz v7, :cond_15b

    invoke-virtual {v7, v10}, Landroid/view/View;->setTranslationY(F)V

    :cond_15b
    invoke-virtual {v1}, Landroidx/appcompat/app/c0$b;->b()V

    :goto_15e
    iget-object p1, p0, Landroidx/appcompat/app/c0;->c:Landroidx/appcompat/widget/ActionBarOverlayLayout;

    if-eqz p1, :cond_167

    sget-object v0, Lt0/i0;->a:Ljava/util/WeakHashMap;

    invoke-static {p1}, Lt0/i0$c;->c(Landroid/view/View;)V

    :cond_167
    return-void
.end method

###### Class androidx.appcompat.app.c0.a (androidx.appcompat.app.c0$a)
.class public final Landroidx/appcompat/app/c0$a;
.super Lag/w;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/appcompat/app/c0;


# direct methods
.method public constructor <init>(Landroidx/appcompat/app/c0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/app/c0$a;->a:Landroidx/appcompat/app/c0;

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 5

    iget-object v0, p0, Landroidx/appcompat/app/c0$a;->a:Landroidx/appcompat/app/c0;

    iget-boolean v1, v0, Landroidx/appcompat/app/c0;->o:Z

    if-eqz v1, :cond_13

    iget-object v1, v0, Landroidx/appcompat/app/c0;->g:Landroid/view/View;

    if-eqz v1, :cond_13

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setTranslationY(F)V

    iget-object v1, v0, Landroidx/appcompat/app/c0;->d:Landroidx/appcompat/widget/ActionBarContainer;

    invoke-virtual {v1, v2}, Landroid/view/View;->setTranslationY(F)V

    :cond_13
    iget-object v1, v0, Landroidx/appcompat/app/c0;->d:Landroidx/appcompat/widget/ActionBarContainer;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroidx/appcompat/widget/ActionBarContainer;->setVisibility(I)V

    iget-object v1, v0, Landroidx/appcompat/app/c0;->d:Landroidx/appcompat/widget/ActionBarContainer;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroidx/appcompat/widget/ActionBarContainer;->setTransitioning(Z)V

    const/4 v1, 0x0

    iput-object v1, v0, Landroidx/appcompat/app/c0;->s:Ln/g;

    iget-object v2, v0, Landroidx/appcompat/app/c0;->k:Landroidx/appcompat/app/AppCompatDelegateImpl$d;

    if-eqz v2, :cond_30

    iget-object v3, v0, Landroidx/appcompat/app/c0;->j:Landroidx/appcompat/app/c0$d;

    invoke-virtual {v2, v3}, Landroidx/appcompat/app/AppCompatDelegateImpl$d;->a(Ln/a;)V

    iput-object v1, v0, Landroidx/appcompat/app/c0;->j:Landroidx/appcompat/app/c0$d;

    iput-object v1, v0, Landroidx/appcompat/app/c0;->k:Landroidx/appcompat/app/AppCompatDelegateImpl$d;

    :cond_30
    iget-object v0, v0, Landroidx/appcompat/app/c0;->c:Landroidx/appcompat/widget/ActionBarOverlayLayout;

    if-eqz v0, :cond_39

    sget-object v1, Lt0/i0;->a:Ljava/util/WeakHashMap;

    invoke-static {v0}, Lt0/i0$c;->c(Landroid/view/View;)V

    :cond_39
    return-void
.end method

###### Class androidx.appcompat.app.c0.b (androidx.appcompat.app.c0$b)
.class public final Landroidx/appcompat/app/c0$b;
.super Lag/w;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/appcompat/app/c0;


# direct methods
.method public constructor <init>(Landroidx/appcompat/app/c0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/app/c0$b;->a:Landroidx/appcompat/app/c0;

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 3

    const/4 v0, 0x0

    iget-object v1, p0, Landroidx/appcompat/app/c0$b;->a:Landroidx/appcompat/app/c0;

    iput-object v0, v1, Landroidx/appcompat/app/c0;->s:Ln/g;

    iget-object v0, v1, Landroidx/appcompat/app/c0;->d:Landroidx/appcompat/widget/ActionBarContainer;

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

###### Class androidx.appcompat.app.c0.c (androidx.appcompat.app.c0$c)
.class public final Landroidx/appcompat/app/c0$c;
.super Ljava/lang/Object;

# interfaces
.implements Lt0/r0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/appcompat/app/c0;


# direct methods
.method public constructor <init>(Landroidx/appcompat/app/c0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/app/c0$c;->a:Landroidx/appcompat/app/c0;

    return-void
.end method

###### Class androidx.appcompat.app.c0.d (androidx.appcompat.app.c0$d)
.class public final Landroidx/appcompat/app/c0$d;
.super Ln/a;

# interfaces
.implements Landroidx/appcompat/view/menu/h$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "d"
.end annotation


# instance fields
.field public final c:Landroid/content/Context;

.field public final d:Landroidx/appcompat/view/menu/h;

.field public e:Landroidx/appcompat/app/AppCompatDelegateImpl$d;

.field public f:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic g:Landroidx/appcompat/app/c0;


# direct methods
.method public constructor <init>(Landroidx/appcompat/app/c0;Landroid/content/Context;Landroidx/appcompat/app/AppCompatDelegateImpl$d;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/app/c0$d;->g:Landroidx/appcompat/app/c0;

    iput-object p2, p0, Landroidx/appcompat/app/c0$d;->c:Landroid/content/Context;

    iput-object p3, p0, Landroidx/appcompat/app/c0$d;->e:Landroidx/appcompat/app/AppCompatDelegateImpl$d;

    new-instance p1, Landroidx/appcompat/view/menu/h;

    invoke-direct {p1, p2}, Landroidx/appcompat/view/menu/h;-><init>(Landroid/content/Context;)V

    const/4 p2, 0x1

    iput p2, p1, Landroidx/appcompat/view/menu/h;->l:I

    iput-object p1, p0, Landroidx/appcompat/app/c0$d;->d:Landroidx/appcompat/view/menu/h;

    iput-object p0, p1, Landroidx/appcompat/view/menu/h;->e:Landroidx/appcompat/view/menu/h$a;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/appcompat/view/menu/h;Landroid/view/MenuItem;)Z
    .registers 3

    iget-object p1, p0, Landroidx/appcompat/app/c0$d;->e:Landroidx/appcompat/app/AppCompatDelegateImpl$d;

    if-eqz p1, :cond_b

    iget-object p1, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$d;->a:Ln/e$a;

    invoke-virtual {p1, p0, p2}, Ln/e$a;->b(Ln/a;Landroid/view/MenuItem;)Z

    move-result p1

    return p1

    :cond_b
    const/4 p1, 0x0

    return p1
.end method

.method public final b(Landroidx/appcompat/view/menu/h;)V
    .registers 2

    iget-object p1, p0, Landroidx/appcompat/app/c0$d;->e:Landroidx/appcompat/app/AppCompatDelegateImpl$d;

    if-nez p1, :cond_5

    return-void

    :cond_5
    invoke-virtual {p0}, Landroidx/appcompat/app/c0$d;->i()V

    iget-object p1, p0, Landroidx/appcompat/app/c0$d;->g:Landroidx/appcompat/app/c0;

    iget-object p1, p1, Landroidx/appcompat/app/c0;->f:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p1}, Landroidx/appcompat/widget/ActionBarContextView;->i()V

    return-void
.end method

.method public final c()V
    .registers 5

    iget-object v0, p0, Landroidx/appcompat/app/c0$d;->g:Landroidx/appcompat/app/c0;

    iget-object v1, v0, Landroidx/appcompat/app/c0;->i:Landroidx/appcompat/app/c0$d;

    if-eq v1, p0, :cond_7

    return-void

    :cond_7
    iget-boolean v1, v0, Landroidx/appcompat/app/c0;->p:Z

    if-eqz v1, :cond_12

    iput-object p0, v0, Landroidx/appcompat/app/c0;->j:Landroidx/appcompat/app/c0$d;

    iget-object v1, p0, Landroidx/appcompat/app/c0$d;->e:Landroidx/appcompat/app/AppCompatDelegateImpl$d;

    iput-object v1, v0, Landroidx/appcompat/app/c0;->k:Landroidx/appcompat/app/AppCompatDelegateImpl$d;

    goto :goto_17

    :cond_12
    iget-object v1, p0, Landroidx/appcompat/app/c0$d;->e:Landroidx/appcompat/app/AppCompatDelegateImpl$d;

    invoke-virtual {v1, p0}, Landroidx/appcompat/app/AppCompatDelegateImpl$d;->a(Ln/a;)V

    :goto_17
    const/4 v1, 0x0

    iput-object v1, p0, Landroidx/appcompat/app/c0$d;->e:Landroidx/appcompat/app/AppCompatDelegateImpl$d;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroidx/appcompat/app/c0;->t(Z)V

    iget-object v2, v0, Landroidx/appcompat/app/c0;->f:Landroidx/appcompat/widget/ActionBarContextView;

    iget-object v3, v2, Landroidx/appcompat/widget/ActionBarContextView;->k:Landroid/view/View;

    if-nez v3, :cond_27

    invoke-virtual {v2}, Landroidx/appcompat/widget/ActionBarContextView;->g()V

    :cond_27
    iget-object v2, v0, Landroidx/appcompat/app/c0;->c:Landroidx/appcompat/widget/ActionBarOverlayLayout;

    iget-boolean v3, v0, Landroidx/appcompat/app/c0;->u:Z

    invoke-virtual {v2, v3}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->setHideOnContentScrollEnabled(Z)V

    iput-object v1, v0, Landroidx/appcompat/app/c0;->i:Landroidx/appcompat/app/c0$d;

    return-void
.end method

.method public final d()Landroid/view/View;
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/app/c0$d;->f:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    return-object v0

    :cond_b
    const/4 v0, 0x0

    return-object v0
.end method

.method public final e()Landroidx/appcompat/view/menu/h;
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/app/c0$d;->d:Landroidx/appcompat/view/menu/h;

    return-object v0
.end method

.method public final f()Landroid/view/MenuInflater;
    .registers 3

    new-instance v0, Ln/f;

    iget-object v1, p0, Landroidx/appcompat/app/c0$d;->c:Landroid/content/Context;

    invoke-direct {v0, v1}, Ln/f;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public final g()Ljava/lang/CharSequence;
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/app/c0$d;->g:Landroidx/appcompat/app/c0;

    iget-object v0, v0, Landroidx/appcompat/app/c0;->f:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v0}, Landroidx/appcompat/widget/ActionBarContextView;->getSubtitle()Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method

.method public final h()Ljava/lang/CharSequence;
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/app/c0$d;->g:Landroidx/appcompat/app/c0;

    iget-object v0, v0, Landroidx/appcompat/app/c0;->f:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v0}, Landroidx/appcompat/widget/ActionBarContextView;->getTitle()Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method

.method public final i()V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/app/c0$d;->g:Landroidx/appcompat/app/c0;

    iget-object v0, v0, Landroidx/appcompat/app/c0;->i:Landroidx/appcompat/app/c0$d;

    if-eq v0, p0, :cond_7

    return-void

    :cond_7
    iget-object v0, p0, Landroidx/appcompat/app/c0$d;->d:Landroidx/appcompat/view/menu/h;

    invoke-virtual {v0}, Landroidx/appcompat/view/menu/h;->w()V

    :try_start_c
    iget-object v1, p0, Landroidx/appcompat/app/c0$d;->e:Landroidx/appcompat/app/AppCompatDelegateImpl$d;

    invoke-virtual {v1, p0, v0}, Landroidx/appcompat/app/AppCompatDelegateImpl$d;->b(Ln/a;Landroid/view/Menu;)Z
    :try_end_11
    .catchall {:try_start_c .. :try_end_11} :catchall_15

    invoke-virtual {v0}, Landroidx/appcompat/view/menu/h;->v()V

    return-void

    :catchall_15
    move-exception v1

    invoke-virtual {v0}, Landroidx/appcompat/view/menu/h;->v()V

    throw v1
.end method

.method public final j()Z
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/app/c0$d;->g:Landroidx/appcompat/app/c0;

    iget-object v0, v0, Landroidx/appcompat/app/c0;->f:Landroidx/appcompat/widget/ActionBarContextView;

    iget-boolean v0, v0, Landroidx/appcompat/widget/ActionBarContextView;->s:Z

    return v0
.end method

.method public final k(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/app/c0$d;->g:Landroidx/appcompat/app/c0;

    iget-object v0, v0, Landroidx/appcompat/app/c0;->f:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v0, p1}, Landroidx/appcompat/widget/ActionBarContextView;->setCustomView(Landroid/view/View;)V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Landroidx/appcompat/app/c0$d;->f:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public final l(I)V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/app/c0$d;->g:Landroidx/appcompat/app/c0;

    iget-object v0, v0, Landroidx/appcompat/app/c0;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/c0$d;->m(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final m(Ljava/lang/CharSequence;)V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/app/c0$d;->g:Landroidx/appcompat/app/c0;

    iget-object v0, v0, Landroidx/appcompat/app/c0;->f:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v0, p1}, Landroidx/appcompat/widget/ActionBarContextView;->setSubtitle(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final n(I)V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/app/c0$d;->g:Landroidx/appcompat/app/c0;

    iget-object v0, v0, Landroidx/appcompat/app/c0;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/c0$d;->o(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final o(Ljava/lang/CharSequence;)V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/app/c0$d;->g:Landroidx/appcompat/app/c0;

    iget-object v0, v0, Landroidx/appcompat/app/c0;->f:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v0, p1}, Landroidx/appcompat/widget/ActionBarContextView;->setTitle(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final p(Z)V
    .registers 3

    iput-boolean p1, p0, Ln/a;->b:Z

    iget-object v0, p0, Landroidx/appcompat/app/c0$d;->g:Landroidx/appcompat/app/c0;

    iget-object v0, v0, Landroidx/appcompat/app/c0;->f:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v0, p1}, Landroidx/appcompat/widget/ActionBarContextView;->setTitleOptional(Z)V

    return-void
.end method

###### Class t0.o0 (t0.o0)
.class public final synthetic Lt0/o0;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic a:Lt0/r0;

.field public final synthetic b:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Lt0/r0;Landroid/view/View;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt0/o0;->a:Lt0/r0;

    iput-object p2, p0, Lt0/o0;->b:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 2

    iget-object p1, p0, Lt0/o0;->a:Lt0/r0;

    check-cast p1, Landroidx/appcompat/app/c0$c;

    iget-object p1, p1, Landroidx/appcompat/app/c0$c;->a:Landroidx/appcompat/app/c0;

    iget-object p1, p1, Landroidx/appcompat/app/c0;->d:Landroidx/appcompat/widget/ActionBarContainer;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    return-void
.end method
