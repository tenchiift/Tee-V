###### Class androidx.appcompat.app.z (androidx.appcompat.app.z)
.class public final Landroidx/appcompat/app/z;
.super Landroidx/appcompat/app/a;


# instance fields
.field public final a:Landroidx/appcompat/widget/v0;

.field public final b:Landroid/view/Window$Callback;

.field public final c:Landroidx/appcompat/app/z$e;

.field public d:Z

.field public e:Z

.field public f:Z

.field public final g:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/appcompat/app/a$b;",
            ">;"
        }
    .end annotation
.end field

.field public final h:Landroidx/appcompat/app/z$a;


# direct methods
.method public constructor <init>(Landroidx/appcompat/widget/Toolbar;Ljava/lang/CharSequence;Landroid/view/Window$Callback;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/appcompat/app/z;->g:Ljava/util/ArrayList;

    new-instance v0, Landroidx/appcompat/app/z$a;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/z$a;-><init>(Landroidx/appcompat/app/z;)V

    iput-object v0, p0, Landroidx/appcompat/app/z;->h:Landroidx/appcompat/app/z$a;

    new-instance v0, Landroidx/appcompat/app/z$b;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/z$b;-><init>(Landroidx/appcompat/app/z;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Landroidx/appcompat/widget/v0;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Landroidx/appcompat/widget/v0;-><init>(Landroidx/appcompat/widget/Toolbar;Z)V

    iput-object v1, p0, Landroidx/appcompat/app/z;->a:Landroidx/appcompat/widget/v0;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p3, p0, Landroidx/appcompat/app/z;->b:Landroid/view/Window$Callback;

    iput-object p3, v1, Landroidx/appcompat/widget/v0;->k:Landroid/view/Window$Callback;

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/Toolbar;->setOnMenuItemClickListener(Landroidx/appcompat/widget/Toolbar$h;)V

    invoke-virtual {v1, p2}, Landroidx/appcompat/widget/v0;->setWindowTitle(Ljava/lang/CharSequence;)V

    new-instance p1, Landroidx/appcompat/app/z$e;

    invoke-direct {p1, p0}, Landroidx/appcompat/app/z$e;-><init>(Landroidx/appcompat/app/z;)V

    iput-object p1, p0, Landroidx/appcompat/app/z;->c:Landroidx/appcompat/app/z$e;

    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/app/z;->a:Landroidx/appcompat/widget/v0;

    invoke-virtual {v0}, Landroidx/appcompat/widget/v0;->b()Z

    move-result v0

    return v0
.end method

.method public final b()Z
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/app/z;->a:Landroidx/appcompat/widget/v0;

    iget-object v1, v0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    iget-object v1, v1, Landroidx/appcompat/widget/Toolbar;->M:Landroidx/appcompat/widget/Toolbar$f;

    if-eqz v1, :cond_11

    iget-object v1, v1, Landroidx/appcompat/widget/Toolbar$f;->b:Landroidx/appcompat/view/menu/j;

    if-eqz v1, :cond_11

    invoke-virtual {v0}, Landroidx/appcompat/widget/v0;->collapseActionView()V

    const/4 v0, 0x1

    return v0

    :cond_11
    const/4 v0, 0x0

    return v0
.end method

.method public final c(Z)V
    .registers 5

    iget-boolean v0, p0, Landroidx/appcompat/app/z;->f:Z

    if-ne p1, v0, :cond_5

    goto :goto_1c

    :cond_5
    iput-boolean p1, p0, Landroidx/appcompat/app/z;->f:Z

    iget-object p1, p0, Landroidx/appcompat/app/z;->g:Ljava/util/ArrayList;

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

    iget-object v0, p0, Landroidx/appcompat/app/z;->a:Landroidx/appcompat/widget/v0;

    iget v0, v0, Landroidx/appcompat/widget/v0;->b:I

    return v0
.end method

.method public final e()Landroid/content/Context;
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/app/z;->a:Landroidx/appcompat/widget/v0;

    iget-object v0, v0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method public final f()Z
    .registers 4

    iget-object v0, p0, Landroidx/appcompat/app/z;->a:Landroidx/appcompat/widget/v0;

    iget-object v1, v0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    iget-object v2, p0, Landroidx/appcompat/app/z;->h:Landroidx/appcompat/app/z$a;

    invoke-virtual {v1, v2}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget-object v0, v0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    sget-object v1, Lt0/i0;->a:Ljava/util/WeakHashMap;

    invoke-virtual {v0, v2}, Landroid/view/View;->postOnAnimation(Ljava/lang/Runnable;)V

    const/4 v0, 0x1

    return v0
.end method

.method public final g()V
    .registers 1

    return-void
.end method

.method public final h()V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/app/z;->a:Landroidx/appcompat/widget/v0;

    iget-object v0, v0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    iget-object v1, p0, Landroidx/appcompat/app/z;->h:Landroidx/appcompat/app/z$a;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final i(ILandroid/view/KeyEvent;)Z
    .registers 7

    invoke-virtual {p0}, Landroidx/appcompat/app/z;->t()Landroid/view/Menu;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_20

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getDeviceId()I

    move-result v2

    invoke-static {v2}, Landroid/view/KeyCharacterMap;->load(I)Landroid/view/KeyCharacterMap;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/KeyCharacterMap;->getKeyboardType()I

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_17

    goto :goto_18

    :cond_17
    const/4 v3, 0x0

    :goto_18
    invoke-interface {v0, v3}, Landroid/view/Menu;->setQwertyMode(Z)V

    invoke-interface {v0, p1, p2, v1}, Landroid/view/Menu;->performShortcut(ILandroid/view/KeyEvent;I)Z

    move-result p1

    return p1

    :cond_20
    return v1
.end method

.method public final j(Landroid/view/KeyEvent;)Z
    .registers 3

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_a

    invoke-virtual {p0}, Landroidx/appcompat/app/z;->k()Z

    :cond_a
    return v0
.end method

.method public final k()Z
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/app/z;->a:Landroidx/appcompat/widget/v0;

    iget-object v0, v0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v0}, Landroidx/appcompat/widget/Toolbar;->u()Z

    move-result v0

    return v0
.end method

.method public final l(Z)V
    .registers 2

    return-void
.end method

.method public final m(Z)V
    .registers 4

    iget-object p1, p0, Landroidx/appcompat/app/z;->a:Landroidx/appcompat/widget/v0;

    iget v0, p1, Landroidx/appcompat/widget/v0;->b:I

    and-int/lit8 v0, v0, -0x5

    const/4 v1, 0x4

    or-int/2addr v0, v1

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/v0;->i(I)V

    return-void
.end method

.method public final n()V
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/app/z;->a:Landroidx/appcompat/widget/v0;

    invoke-virtual {v0}, Landroidx/appcompat/widget/v0;->l()V

    return-void
.end method

.method public final o(Z)V
    .registers 2

    return-void
.end method

.method public final p(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/app/z;->a:Landroidx/appcompat/widget/v0;

    invoke-virtual {v0, p1}, Landroidx/appcompat/widget/v0;->j(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final q(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/app/z;->a:Landroidx/appcompat/widget/v0;

    invoke-virtual {v0, p1}, Landroidx/appcompat/widget/v0;->setTitle(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final r(Ljava/lang/CharSequence;)V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/app/z;->a:Landroidx/appcompat/widget/v0;

    invoke-virtual {v0, p1}, Landroidx/appcompat/widget/v0;->setWindowTitle(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final t()Landroid/view/Menu;
    .registers 5

    iget-boolean v0, p0, Landroidx/appcompat/app/z;->e:Z

    iget-object v1, p0, Landroidx/appcompat/app/z;->a:Landroidx/appcompat/widget/v0;

    if-nez v0, :cond_21

    new-instance v0, Landroidx/appcompat/app/z$c;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/z$c;-><init>(Landroidx/appcompat/app/z;)V

    new-instance v2, Landroidx/appcompat/app/z$d;

    invoke-direct {v2, p0}, Landroidx/appcompat/app/z$d;-><init>(Landroidx/appcompat/app/z;)V

    iget-object v3, v1, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    iput-object v0, v3, Landroidx/appcompat/widget/Toolbar;->N:Landroidx/appcompat/app/z$c;

    iput-object v2, v3, Landroidx/appcompat/widget/Toolbar;->O:Landroidx/appcompat/app/z$d;

    iget-object v3, v3, Landroidx/appcompat/widget/Toolbar;->a:Landroidx/appcompat/widget/ActionMenuView;

    if-eqz v3, :cond_1e

    iput-object v0, v3, Landroidx/appcompat/widget/ActionMenuView;->u:Landroidx/appcompat/app/z$c;

    iput-object v2, v3, Landroidx/appcompat/widget/ActionMenuView;->v:Landroidx/appcompat/view/menu/h$a;

    :cond_1e
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/appcompat/app/z;->e:Z

    :cond_21
    iget-object v0, v1, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v0}, Landroidx/appcompat/widget/Toolbar;->getMenu()Landroid/view/Menu;

    move-result-object v0

    return-object v0
.end method

###### Class androidx.appcompat.app.z.a (androidx.appcompat.app.z$a)
.class public final Landroidx/appcompat/app/z$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/appcompat/app/z;


# direct methods
.method public constructor <init>(Landroidx/appcompat/app/z;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/app/z$a;->a:Landroidx/appcompat/app/z;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    iget-object v0, p0, Landroidx/appcompat/app/z$a;->a:Landroidx/appcompat/app/z;

    iget-object v1, v0, Landroidx/appcompat/app/z;->b:Landroid/view/Window$Callback;

    invoke-virtual {v0}, Landroidx/appcompat/app/z;->t()Landroid/view/Menu;

    move-result-object v0

    instance-of v2, v0, Landroidx/appcompat/view/menu/h;

    const/4 v3, 0x0

    if-eqz v2, :cond_11

    move-object v2, v0

    check-cast v2, Landroidx/appcompat/view/menu/h;

    goto :goto_12

    :cond_11
    move-object v2, v3

    :goto_12
    if-eqz v2, :cond_17

    invoke-virtual {v2}, Landroidx/appcompat/view/menu/h;->w()V

    :cond_17
    :try_start_17
    invoke-interface {v0}, Landroid/view/Menu;->clear()V

    const/4 v4, 0x0

    invoke-interface {v1, v4, v0}, Landroid/view/Window$Callback;->onCreatePanelMenu(ILandroid/view/Menu;)Z

    move-result v5

    if-eqz v5, :cond_2a

    invoke-interface {v1, v4, v3, v0}, Landroid/view/Window$Callback;->onPreparePanel(ILandroid/view/View;Landroid/view/Menu;)Z

    move-result v1

    if-nez v1, :cond_2d

    goto :goto_2a

    :catchall_28
    move-exception v0

    goto :goto_33

    :cond_2a
    :goto_2a
    invoke-interface {v0}, Landroid/view/Menu;->clear()V
    :try_end_2d
    .catchall {:try_start_17 .. :try_end_2d} :catchall_28

    :cond_2d
    if-eqz v2, :cond_32

    invoke-virtual {v2}, Landroidx/appcompat/view/menu/h;->v()V

    :cond_32
    return-void

    :goto_33
    if-eqz v2, :cond_38

    invoke-virtual {v2}, Landroidx/appcompat/view/menu/h;->v()V

    :cond_38
    throw v0
.end method

###### Class androidx.appcompat.app.z.b (androidx.appcompat.app.z$b)
.class public final Landroidx/appcompat/app/z$b;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/appcompat/widget/Toolbar$h;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/appcompat/app/z;


# direct methods
.method public constructor <init>(Landroidx/appcompat/app/z;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/app/z$b;->a:Landroidx/appcompat/app/z;

    return-void
.end method

###### Class androidx.appcompat.app.z.c (androidx.appcompat.app.z$c)
.class public final Landroidx/appcompat/app/z$c;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/appcompat/view/menu/m$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "c"
.end annotation


# instance fields
.field public a:Z

.field public final synthetic b:Landroidx/appcompat/app/z;


# direct methods
.method public constructor <init>(Landroidx/appcompat/app/z;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/app/z$c;->b:Landroidx/appcompat/app/z;

    return-void
.end method


# virtual methods
.method public final b(Landroidx/appcompat/view/menu/h;Z)V
    .registers 4

    iget-boolean p2, p0, Landroidx/appcompat/app/z$c;->a:Z

    if-eqz p2, :cond_5

    return-void

    :cond_5
    const/4 p2, 0x1

    iput-boolean p2, p0, Landroidx/appcompat/app/z$c;->a:Z

    iget-object p2, p0, Landroidx/appcompat/app/z$c;->b:Landroidx/appcompat/app/z;

    iget-object v0, p2, Landroidx/appcompat/app/z;->a:Landroidx/appcompat/widget/v0;

    invoke-virtual {v0}, Landroidx/appcompat/widget/v0;->o()V

    iget-object p2, p2, Landroidx/appcompat/app/z;->b:Landroid/view/Window$Callback;

    const/16 v0, 0x6c

    invoke-interface {p2, v0, p1}, Landroid/view/Window$Callback;->onPanelClosed(ILandroid/view/Menu;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Landroidx/appcompat/app/z$c;->a:Z

    return-void
.end method

.method public final c(Landroidx/appcompat/view/menu/h;)Z
    .registers 4

    iget-object v0, p0, Landroidx/appcompat/app/z$c;->b:Landroidx/appcompat/app/z;

    iget-object v0, v0, Landroidx/appcompat/app/z;->b:Landroid/view/Window$Callback;

    const/16 v1, 0x6c

    invoke-interface {v0, v1, p1}, Landroid/view/Window$Callback;->onMenuOpened(ILandroid/view/Menu;)Z

    const/4 p1, 0x1

    return p1
.end method

###### Class androidx.appcompat.app.z.d (androidx.appcompat.app.z$d)
.class public final Landroidx/appcompat/app/z$d;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/appcompat/view/menu/h$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "d"
.end annotation


# instance fields
.field public final synthetic a:Landroidx/appcompat/app/z;


# direct methods
.method public constructor <init>(Landroidx/appcompat/app/z;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/app/z$d;->a:Landroidx/appcompat/app/z;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/appcompat/view/menu/h;Landroid/view/MenuItem;)Z
    .registers 3

    const/4 p1, 0x0

    return p1
.end method

.method public final b(Landroidx/appcompat/view/menu/h;)V
    .registers 6

    iget-object v0, p0, Landroidx/appcompat/app/z$d;->a:Landroidx/appcompat/app/z;

    iget-object v1, v0, Landroidx/appcompat/app/z;->b:Landroid/view/Window$Callback;

    iget-object v0, v0, Landroidx/appcompat/app/z;->a:Landroidx/appcompat/widget/v0;

    iget-object v0, v0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    iget-object v0, v0, Landroidx/appcompat/widget/Toolbar;->a:Landroidx/appcompat/widget/ActionMenuView;

    const/16 v2, 0x6c

    if-eqz v0, :cond_1c

    iget-object v0, v0, Landroidx/appcompat/widget/ActionMenuView;->t:Landroidx/appcompat/widget/ActionMenuPresenter;

    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Landroidx/appcompat/widget/ActionMenuPresenter;->k()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-interface {v1, v2, p1}, Landroid/view/Window$Callback;->onPanelClosed(ILandroid/view/Menu;)V

    return-void

    :cond_1c
    const/4 v0, 0x0

    const/4 v3, 0x0

    invoke-interface {v1, v0, v3, p1}, Landroid/view/Window$Callback;->onPreparePanel(ILandroid/view/View;Landroid/view/Menu;)Z

    move-result v0

    if-eqz v0, :cond_27

    invoke-interface {v1, v2, p1}, Landroid/view/Window$Callback;->onMenuOpened(ILandroid/view/Menu;)Z

    :cond_27
    return-void
.end method

###### Class androidx.appcompat.app.z.e (androidx.appcompat.app.z$e)
.class public final Landroidx/appcompat/app/z$e;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/appcompat/app/AppCompatDelegateImpl$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "e"
.end annotation


# instance fields
.field public final synthetic a:Landroidx/appcompat/app/z;


# direct methods
.method public constructor <init>(Landroidx/appcompat/app/z;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/app/z$e;->a:Landroidx/appcompat/app/z;

    return-void
.end method
