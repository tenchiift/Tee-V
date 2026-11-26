###### Class androidx.mediarouter.app.MediaRouteActionProvider (androidx.mediarouter.app.MediaRouteActionProvider)
.class public Landroidx/mediarouter/app/MediaRouteActionProvider;
.super Lt0/b;


# instance fields
.field public final c:Landroidx/mediarouter/media/w;

.field public final d:Landroidx/mediarouter/media/v;

.field public final e:Landroidx/mediarouter/app/j;

.field public f:Landroidx/mediarouter/app/MediaRouteButton;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1}, Lt0/b;-><init>(Landroid/content/Context;)V

    sget-object v0, Landroidx/mediarouter/media/v;->c:Landroidx/mediarouter/media/v;

    iput-object v0, p0, Landroidx/mediarouter/app/MediaRouteActionProvider;->d:Landroidx/mediarouter/media/v;

    sget-object v0, Landroidx/mediarouter/app/j;->a:Landroidx/mediarouter/app/j;

    iput-object v0, p0, Landroidx/mediarouter/app/MediaRouteActionProvider;->e:Landroidx/mediarouter/app/j;

    invoke-static {p1}, Landroidx/mediarouter/media/w;->c(Landroid/content/Context;)Landroidx/mediarouter/media/w;

    move-result-object p1

    iput-object p1, p0, Landroidx/mediarouter/app/MediaRouteActionProvider;->c:Landroidx/mediarouter/media/w;

    new-instance p1, Landroidx/mediarouter/app/MediaRouteActionProvider$a;

    invoke-direct {p1, p0}, Landroidx/mediarouter/app/MediaRouteActionProvider$a;-><init>(Landroidx/mediarouter/app/MediaRouteActionProvider;)V

    return-void
.end method


# virtual methods
.method public final b()Z
    .registers 3

    iget-object v0, p0, Landroidx/mediarouter/app/MediaRouteActionProvider;->c:Landroidx/mediarouter/media/w;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Landroidx/mediarouter/app/MediaRouteActionProvider;->d:Landroidx/mediarouter/media/v;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroidx/mediarouter/media/w;->f(Landroidx/mediarouter/media/v;I)Z

    move-result v0

    if-eqz v0, :cond_f

    return v1

    :cond_f
    const/4 v0, 0x0

    return v0
.end method

.method public final c()Landroid/view/View;
    .registers 5

    iget-object v0, p0, Landroidx/mediarouter/app/MediaRouteActionProvider;->f:Landroidx/mediarouter/app/MediaRouteButton;

    if-eqz v0, :cond_b

    const-string v0, "MRActionProvider"

    const-string v1, "onCreateActionView: this ActionProvider is already associated with a menu item. Don\'t reuse MediaRouteActionProvider instances! Abandoning the old menu item..."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b
    new-instance v0, Landroidx/mediarouter/app/MediaRouteButton;

    iget-object v1, p0, Lt0/b;->a:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroidx/mediarouter/app/MediaRouteButton;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Landroidx/mediarouter/app/MediaRouteActionProvider;->f:Landroidx/mediarouter/app/MediaRouteButton;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/mediarouter/app/MediaRouteButton;->setCheatSheetEnabled(Z)V

    iget-object v0, p0, Landroidx/mediarouter/app/MediaRouteActionProvider;->f:Landroidx/mediarouter/app/MediaRouteButton;

    iget-object v1, p0, Landroidx/mediarouter/app/MediaRouteActionProvider;->d:Landroidx/mediarouter/media/v;

    invoke-virtual {v0, v1}, Landroidx/mediarouter/app/MediaRouteButton;->setRouteSelector(Landroidx/mediarouter/media/v;)V

    iget-object v0, p0, Landroidx/mediarouter/app/MediaRouteActionProvider;->f:Landroidx/mediarouter/app/MediaRouteButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/mediarouter/app/MediaRouteButton;->setAlwaysVisible(Z)V

    iget-object v0, p0, Landroidx/mediarouter/app/MediaRouteActionProvider;->f:Landroidx/mediarouter/app/MediaRouteButton;

    iget-object v1, p0, Landroidx/mediarouter/app/MediaRouteActionProvider;->e:Landroidx/mediarouter/app/j;

    invoke-virtual {v0, v1}, Landroidx/mediarouter/app/MediaRouteButton;->setDialogFactory(Landroidx/mediarouter/app/j;)V

    iget-object v0, p0, Landroidx/mediarouter/app/MediaRouteActionProvider;->f:Landroidx/mediarouter/app/MediaRouteButton;

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x2

    const/4 v3, -0x1

    invoke-direct {v1, v2, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Landroidx/mediarouter/app/MediaRouteActionProvider;->f:Landroidx/mediarouter/app/MediaRouteButton;

    return-object v0
.end method

.method public final e()Z
    .registers 2

    iget-object v0, p0, Landroidx/mediarouter/app/MediaRouteActionProvider;->f:Landroidx/mediarouter/app/MediaRouteButton;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroidx/mediarouter/app/MediaRouteButton;->d()Z

    move-result v0

    return v0

    :cond_9
    const/4 v0, 0x0

    return v0
.end method

###### Class androidx.mediarouter.app.MediaRouteActionProvider.a (androidx.mediarouter.app.MediaRouteActionProvider$a)
.class public final Landroidx/mediarouter/app/MediaRouteActionProvider$a;
.super Landroidx/mediarouter/media/w$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroidx/mediarouter/app/MediaRouteActionProvider;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/MediaRouteActionProvider;)V
    .registers 3

    invoke-direct {p0}, Landroidx/mediarouter/media/w$a;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Landroidx/mediarouter/app/MediaRouteActionProvider$a;->a:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/mediarouter/media/w;)V
    .registers 2

    invoke-virtual {p0, p1}, Landroidx/mediarouter/app/MediaRouteActionProvider$a;->l(Landroidx/mediarouter/media/w;)V

    return-void
.end method

.method public final b(Landroidx/mediarouter/media/w;)V
    .registers 2

    invoke-virtual {p0, p1}, Landroidx/mediarouter/app/MediaRouteActionProvider$a;->l(Landroidx/mediarouter/media/w;)V

    return-void
.end method

.method public final c(Landroidx/mediarouter/media/w;)V
    .registers 2

    invoke-virtual {p0, p1}, Landroidx/mediarouter/app/MediaRouteActionProvider$a;->l(Landroidx/mediarouter/media/w;)V

    return-void
.end method

.method public final d(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$g;)V
    .registers 3

    invoke-virtual {p0, p1}, Landroidx/mediarouter/app/MediaRouteActionProvider$a;->l(Landroidx/mediarouter/media/w;)V

    return-void
.end method

.method public final e(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$g;)V
    .registers 3

    invoke-virtual {p0, p1}, Landroidx/mediarouter/app/MediaRouteActionProvider$a;->l(Landroidx/mediarouter/media/w;)V

    return-void
.end method

.method public final f(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$g;)V
    .registers 3

    invoke-virtual {p0, p1}, Landroidx/mediarouter/app/MediaRouteActionProvider$a;->l(Landroidx/mediarouter/media/w;)V

    return-void
.end method

.method public final l(Landroidx/mediarouter/media/w;)V
    .registers 3

    iget-object v0, p0, Landroidx/mediarouter/app/MediaRouteActionProvider$a;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/mediarouter/app/MediaRouteActionProvider;

    if-eqz v0, :cond_1c

    iget-object p1, v0, Lt0/b;->b:Landroidx/appcompat/view/menu/j$a;

    if-eqz p1, :cond_1b

    invoke-virtual {v0}, Landroidx/mediarouter/app/MediaRouteActionProvider;->b()Z

    iget-object p1, p1, Landroidx/appcompat/view/menu/j$a;->a:Landroidx/appcompat/view/menu/j;

    iget-object p1, p1, Landroidx/appcompat/view/menu/j;->n:Landroidx/appcompat/view/menu/h;

    const/4 v0, 0x1

    iput-boolean v0, p1, Landroidx/appcompat/view/menu/h;->h:Z

    invoke-virtual {p1, v0}, Landroidx/appcompat/view/menu/h;->p(Z)V

    :cond_1b
    return-void

    :cond_1c
    invoke-virtual {p1, p0}, Landroidx/mediarouter/media/w;->g(Landroidx/mediarouter/media/w$a;)V

    return-void
.end method
