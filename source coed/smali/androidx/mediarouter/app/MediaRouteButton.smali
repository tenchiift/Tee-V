###### Class androidx.mediarouter.app.MediaRouteButton (androidx.mediarouter.app.MediaRouteButton)
.class public Landroidx/mediarouter/app/MediaRouteButton;
.super Landroid/view/View;


# static fields
.field public static p:Landroidx/mediarouter/app/MediaRouteButton$a;

.field public static final q:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/graphics/drawable/Drawable$ConstantState;",
            ">;"
        }
    .end annotation
.end field

.field public static final r:[I

.field public static final s:[I


# instance fields
.field public final a:Landroidx/mediarouter/media/w;

.field public final b:Landroidx/mediarouter/app/MediaRouteButton$b;

.field public c:Landroidx/mediarouter/media/v;

.field public d:Landroidx/mediarouter/app/j;

.field public e:Z

.field public f:I

.field public g:Landroidx/mediarouter/app/MediaRouteButton$c;

.field public h:Landroid/graphics/drawable/Drawable;

.field public i:I

.field public j:I

.field public final k:Landroid/content/res/ColorStateList;

.field public final l:I

.field public final m:I

.field public n:Z

.field public o:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Landroid/util/SparseArray;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    sput-object v0, Landroidx/mediarouter/app/MediaRouteButton;->q:Landroid/util/SparseArray;

    const v0, 0x10100a0

    filled-new-array {v0}, [I

    move-result-object v0

    sput-object v0, Landroidx/mediarouter/app/MediaRouteButton;->r:[I

    const v0, 0x101009f

    filled-new-array {v0}, [I

    move-result-object v0

    sput-object v0, Landroidx/mediarouter/app/MediaRouteButton;->s:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 9

    new-instance v0, Landroid/view/ContextThemeWrapper;

    invoke-static {p1}, Landroidx/mediarouter/app/q;->e(Landroid/content/Context;)I

    move-result v1

    invoke-direct {v0, p1, v1}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    const p1, 0x7f040442

    invoke-static {p1, v0}, Landroidx/mediarouter/app/q;->g(ILandroid/content/Context;)I

    move-result p1

    if-eqz p1, :cond_18

    new-instance v1, Landroid/view/ContextThemeWrapper;

    invoke-direct {v1, v0, p1}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    move-object v0, v1

    :cond_18
    const/4 v4, 0x0

    const v6, 0x7f040436

    invoke-direct {p0, v0, v4, v6}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    sget-object p1, Landroidx/mediarouter/media/v;->c:Landroidx/mediarouter/media/v;

    iput-object p1, p0, Landroidx/mediarouter/app/MediaRouteButton;->c:Landroidx/mediarouter/media/v;

    sget-object p1, Landroidx/mediarouter/app/j;->a:Landroidx/mediarouter/app/j;

    iput-object p1, p0, Landroidx/mediarouter/app/MediaRouteButton;->d:Landroidx/mediarouter/app/j;

    const/4 p1, 0x0

    iput p1, p0, Landroidx/mediarouter/app/MediaRouteButton;->f:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    sget-object v3, Lq1/a;->a:[I

    invoke-virtual {v2, v4, v3, v6, p1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v5

    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lt0/i0;->p(Landroid/view/View;Landroid/content/Context;[ILandroid/util/AttributeSet;Landroid/content/res/TypedArray;I)V

    invoke-virtual {p0}, Landroid/view/View;->isInEditMode()Z

    move-result v0

    const/4 v3, 0x3

    if-eqz v0, :cond_53

    const/4 v0, 0x0

    iput-object v0, v1, Landroidx/mediarouter/app/MediaRouteButton;->a:Landroidx/mediarouter/media/w;

    iput-object v0, v1, Landroidx/mediarouter/app/MediaRouteButton;->b:Landroidx/mediarouter/app/MediaRouteButton$b;

    invoke-virtual {v5, v3, p1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, v1, Landroidx/mediarouter/app/MediaRouteButton;->h:Landroid/graphics/drawable/Drawable;

    return-void

    :cond_53
    invoke-static {v2}, Landroidx/mediarouter/media/w;->c(Landroid/content/Context;)Landroidx/mediarouter/media/w;

    move-result-object v0

    iput-object v0, v1, Landroidx/mediarouter/app/MediaRouteButton;->a:Landroidx/mediarouter/media/w;

    new-instance v0, Landroidx/mediarouter/app/MediaRouteButton$b;

    invoke-direct {v0, p0}, Landroidx/mediarouter/app/MediaRouteButton$b;-><init>(Landroidx/mediarouter/app/MediaRouteButton;)V

    iput-object v0, v1, Landroidx/mediarouter/app/MediaRouteButton;->b:Landroidx/mediarouter/app/MediaRouteButton$b;

    sget-object v0, Landroidx/mediarouter/app/MediaRouteButton;->p:Landroidx/mediarouter/app/MediaRouteButton$a;

    if-nez v0, :cond_6f

    new-instance v0, Landroidx/mediarouter/app/MediaRouteButton$a;

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroidx/mediarouter/app/MediaRouteButton$a;-><init>(Landroid/content/Context;)V

    sput-object v0, Landroidx/mediarouter/app/MediaRouteButton;->p:Landroidx/mediarouter/app/MediaRouteButton$a;

    :cond_6f
    const/4 v0, 0x4

    invoke-virtual {v5, v0}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    iput-object v0, v1, Landroidx/mediarouter/app/MediaRouteButton;->k:Landroid/content/res/ColorStateList;

    invoke-virtual {v5, p1, p1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, v1, Landroidx/mediarouter/app/MediaRouteButton;->l:I

    const/4 v0, 0x1

    invoke-virtual {v5, v0, p1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    iput v2, v1, Landroidx/mediarouter/app/MediaRouteButton;->m:I

    invoke-virtual {v5, v3, p1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    const/4 v3, 0x2

    invoke-virtual {v5, v3, p1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    iput v3, v1, Landroidx/mediarouter/app/MediaRouteButton;->i:I

    invoke-virtual {v5}, Landroid/content/res/TypedArray;->recycle()V

    iget v3, v1, Landroidx/mediarouter/app/MediaRouteButton;->i:I

    sget-object v4, Landroidx/mediarouter/app/MediaRouteButton;->q:Landroid/util/SparseArray;

    if-eqz v3, :cond_a6

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/drawable/Drawable$ConstantState;

    if-eqz v3, :cond_a6

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {p0, v3}, Landroidx/mediarouter/app/MediaRouteButton;->setRemoteIndicatorDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_a6
    iget-object v3, v1, Landroidx/mediarouter/app/MediaRouteButton;->h:Landroid/graphics/drawable/Drawable;

    if-nez v3, :cond_d2

    if-eqz v2, :cond_cf

    invoke-virtual {v4, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/drawable/Drawable$ConstantState;

    if-eqz v3, :cond_bc

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/mediarouter/app/MediaRouteButton;->setRemoteIndicatorDrawableInternal(Landroid/graphics/drawable/Drawable;)V

    goto :goto_d2

    :cond_bc
    new-instance v3, Landroidx/mediarouter/app/MediaRouteButton$c;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, p0, v2, v4}, Landroidx/mediarouter/app/MediaRouteButton$c;-><init>(Landroidx/mediarouter/app/MediaRouteButton;ILandroid/content/Context;)V

    iput-object v3, v1, Landroidx/mediarouter/app/MediaRouteButton;->g:Landroidx/mediarouter/app/MediaRouteButton$c;

    sget-object v2, Landroid/os/AsyncTask;->SERIAL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-array p1, p1, [Ljava/lang/Void;

    invoke-virtual {v3, v2, p1}, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_d2

    :cond_cf
    invoke-virtual {p0}, Landroidx/mediarouter/app/MediaRouteButton;->a()V

    :cond_d2
    :goto_d2
    invoke-virtual {p0}, Landroidx/mediarouter/app/MediaRouteButton;->f()V

    invoke-virtual {p0, v0}, Landroid/view/View;->setClickable(Z)V

    return-void
.end method

.method private getActivity()Landroid/app/Activity;
    .registers 3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    :goto_4
    instance-of v1, v0, Landroid/content/ContextWrapper;

    if-eqz v1, :cond_16

    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_f

    check-cast v0, Landroid/app/Activity;

    return-object v0

    :cond_f
    check-cast v0, Landroid/content/ContextWrapper;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_4

    :cond_16
    const/4 v0, 0x0

    return-object v0
.end method

.method private getFragmentManager()Landroidx/fragment/app/FragmentManager;
    .registers 3

    invoke-direct {p0}, Landroidx/mediarouter/app/MediaRouteButton;->getActivity()Landroid/app/Activity;

    move-result-object v0

    instance-of v1, v0, Landroidx/fragment/app/FragmentActivity;

    if-eqz v1, :cond_f

    check-cast v0, Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->g()Lj1/p;

    move-result-object v0

    return-object v0

    :cond_f
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public final a()V
    .registers 5

    iget v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->i:I

    if-lez v0, :cond_22

    iget-object v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->g:Landroidx/mediarouter/app/MediaRouteButton$c;

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->cancel(Z)Z

    :cond_c
    new-instance v0, Landroidx/mediarouter/app/MediaRouteButton$c;

    iget v2, p0, Landroidx/mediarouter/app/MediaRouteButton;->i:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v0, p0, v2, v3}, Landroidx/mediarouter/app/MediaRouteButton$c;-><init>(Landroidx/mediarouter/app/MediaRouteButton;ILandroid/content/Context;)V

    iput-object v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->g:Landroidx/mediarouter/app/MediaRouteButton$c;

    iput v1, p0, Landroidx/mediarouter/app/MediaRouteButton;->i:I

    sget-object v2, Landroid/os/AsyncTask;->SERIAL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v2, v1}, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_22
    return-void
.end method

.method public final b()V
    .registers 6

    iget-object v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->a:Landroidx/mediarouter/media/w;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroidx/mediarouter/media/w;->e()Landroidx/mediarouter/media/w$g;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/mediarouter/media/w$g;->c()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1b

    iget-object v1, p0, Landroidx/mediarouter/app/MediaRouteButton;->c:Landroidx/mediarouter/media/v;

    invoke-virtual {v0, v1}, Landroidx/mediarouter/media/w$g;->g(Landroidx/mediarouter/media/v;)Z

    move-result v1

    if-eqz v1, :cond_1b

    iget v0, v0, Landroidx/mediarouter/media/w$g;->h:I

    goto :goto_1c

    :cond_1b
    const/4 v0, 0x0

    :goto_1c
    iget v1, p0, Landroidx/mediarouter/app/MediaRouteButton;->j:I

    const/4 v3, 0x1

    if-eq v1, v0, :cond_25

    iput v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->j:I

    const/4 v1, 0x1

    goto :goto_26

    :cond_25
    const/4 v1, 0x0

    :goto_26
    if-eqz v1, :cond_2e

    invoke-virtual {p0}, Landroidx/mediarouter/app/MediaRouteButton;->f()V

    invoke-virtual {p0}, Landroid/view/View;->refreshDrawableState()V

    :cond_2e
    if-ne v0, v3, :cond_33

    invoke-virtual {p0}, Landroidx/mediarouter/app/MediaRouteButton;->a()V

    :cond_33
    iget-boolean v4, p0, Landroidx/mediarouter/app/MediaRouteButton;->e:Z

    if-eqz v4, :cond_47

    iget-boolean v4, p0, Landroidx/mediarouter/app/MediaRouteButton;->n:Z

    if-nez v4, :cond_43

    iget-object v4, p0, Landroidx/mediarouter/app/MediaRouteButton;->c:Landroidx/mediarouter/media/v;

    invoke-static {v4, v3}, Landroidx/mediarouter/media/w;->f(Landroidx/mediarouter/media/v;I)Z

    move-result v4

    if-eqz v4, :cond_44

    :cond_43
    const/4 v2, 0x1

    :cond_44
    invoke-virtual {p0, v2}, Landroid/view/View;->setEnabled(Z)V

    :cond_47
    iget-object v2, p0, Landroidx/mediarouter/app/MediaRouteButton;->h:Landroid/graphics/drawable/Drawable;

    if-eqz v2, :cond_81

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    instance-of v2, v2, Landroid/graphics/drawable/AnimationDrawable;

    if-eqz v2, :cond_81

    iget-object v2, p0, Landroidx/mediarouter/app/MediaRouteButton;->h:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    check-cast v2, Landroid/graphics/drawable/AnimationDrawable;

    iget-boolean v4, p0, Landroidx/mediarouter/app/MediaRouteButton;->e:Z

    if-eqz v4, :cond_6d

    if-nez v1, :cond_63

    if-ne v0, v3, :cond_81

    :cond_63
    invoke-virtual {v2}, Landroid/graphics/drawable/AnimationDrawable;->isRunning()Z

    move-result v0

    if-nez v0, :cond_81

    invoke-virtual {v2}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    return-void

    :cond_6d
    const/4 v1, 0x2

    if-ne v0, v1, :cond_81

    invoke-virtual {v2}, Landroid/graphics/drawable/AnimationDrawable;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_79

    invoke-virtual {v2}, Landroid/graphics/drawable/AnimationDrawable;->stop()V

    :cond_79
    invoke-virtual {v2}, Landroid/graphics/drawable/AnimationDrawable;->getNumberOfFrames()I

    move-result v0

    sub-int/2addr v0, v3

    invoke-virtual {v2, v0}, Landroid/graphics/drawable/DrawableContainer;->selectDrawable(I)Z

    :cond_81
    return-void
.end method

.method public final c()V
    .registers 4

    iget v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->f:I

    if-nez v0, :cond_f

    iget-boolean v1, p0, Landroidx/mediarouter/app/MediaRouteButton;->n:Z

    if-nez v1, :cond_f

    sget-object v1, Landroidx/mediarouter/app/MediaRouteButton;->p:Landroidx/mediarouter/app/MediaRouteButton$a;

    iget-boolean v1, v1, Landroidx/mediarouter/app/MediaRouteButton$a;->b:Z

    if-nez v1, :cond_f

    const/4 v0, 0x4

    :cond_f
    invoke-super {p0, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->h:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_23

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1f

    const/4 v1, 0x1

    goto :goto_20

    :cond_1f
    const/4 v1, 0x0

    :goto_20
    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    :cond_23
    return-void
.end method

.method public final d()Z
    .registers 6

    iget-boolean v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->e:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    iget-object v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->a:Landroidx/mediarouter/media/w;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    sget-object v0, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    iget-object v2, v0, Landroidx/mediarouter/media/w$d;->n:Landroidx/mediarouter/media/n0;

    if-eqz v2, :cond_74

    iget-boolean v2, v2, Landroidx/mediarouter/media/n0;->a:Z

    if-eqz v2, :cond_6f

    if-nez v0, :cond_1c

    const/4 v0, 0x0

    goto :goto_1e

    :cond_1c
    iget-boolean v0, v0, Landroidx/mediarouter/media/w$d;->b:Z

    :goto_1e
    if-eqz v0, :cond_6f

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    const-string v3, "com.android.settings.panel.action.MEDIA_OUTPUT"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    const-string v3, "com.android.settings.panel.extra.PACKAGE_NAME"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    const-string v3, "key_media_session_token"

    invoke-static {}, Landroidx/mediarouter/media/w;->d()Landroid/support/v4/media/session/MediaSessionCompat$Token;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {v3, v2, v1}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4f
    :goto_4f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ResolveInfo;

    iget-object v3, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz v3, :cond_4f

    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-nez v3, :cond_64

    goto :goto_4f

    :cond_64
    iget v3, v3, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit16 v3, v3, 0x81

    if-eqz v3, :cond_4f

    invoke-virtual {v0, v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    const/4 v0, 0x1

    return v0

    :cond_6f
    invoke-virtual {p0}, Landroidx/mediarouter/app/MediaRouteButton;->e()Z

    move-result v0

    return v0

    :cond_74
    invoke-virtual {p0}, Landroidx/mediarouter/app/MediaRouteButton;->e()Z

    move-result v0

    return v0
.end method

.method public final drawableStateChanged()V
    .registers 3

    invoke-super {p0}, Landroid/view/View;->drawableStateChanged()V

    iget-object v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->h:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_13

    invoke-virtual {p0}, Landroid/view/View;->getDrawableState()[I

    move-result-object v0

    iget-object v1, p0, Landroidx/mediarouter/app/MediaRouteButton;->h:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_13
    return-void
.end method

.method public final e()Z
    .registers 10

    invoke-direct {p0}, Landroidx/mediarouter/app/MediaRouteButton;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    if-eqz v0, :cond_f5

    iget-object v1, p0, Landroidx/mediarouter/app/MediaRouteButton;->a:Landroidx/mediarouter/media/w;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroidx/mediarouter/media/w;->e()Landroidx/mediarouter/media/w$g;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/mediarouter/media/w$g;->c()Z

    move-result v2

    const-string v3, "selector must not be null"

    const-string v4, "selector"

    const-string v5, "MediaRouteButton"

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-nez v2, :cond_96

    iget-object v2, p0, Landroidx/mediarouter/app/MediaRouteButton;->c:Landroidx/mediarouter/media/v;

    invoke-virtual {v1, v2}, Landroidx/mediarouter/media/w$g;->g(Landroidx/mediarouter/media/v;)Z

    move-result v1

    if-nez v1, :cond_26

    goto :goto_96

    :cond_26
    const-string v1, "android.support.v7.mediarouter:MediaRouteControllerDialogFragment"

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentManager;->E(Ljava/lang/String;)Landroidx/fragment/app/c;

    move-result-object v2

    if-eqz v2, :cond_34

    const-string v0, "showDialog(): Route controller dialog already showing!"

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v6

    :cond_34
    iget-object v2, p0, Landroidx/mediarouter/app/MediaRouteButton;->d:Landroidx/mediarouter/app/j;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Landroidx/mediarouter/app/i;

    invoke-direct {v2}, Landroidx/mediarouter/app/i;-><init>()V

    iget-object v5, p0, Landroidx/mediarouter/app/MediaRouteButton;->c:Landroidx/mediarouter/media/v;

    if-eqz v5, :cond_90

    iget-object v3, v2, Landroidx/mediarouter/app/i;->n0:Landroidx/mediarouter/media/v;

    if-nez v3, :cond_5c

    iget-object v3, v2, Landroidx/fragment/app/c;->f:Landroid/os/Bundle;

    if-eqz v3, :cond_54

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v3

    invoke-static {v3}, Landroidx/mediarouter/media/v;->b(Landroid/os/Bundle;)Landroidx/mediarouter/media/v;

    move-result-object v3

    iput-object v3, v2, Landroidx/mediarouter/app/i;->n0:Landroidx/mediarouter/media/v;

    :cond_54
    iget-object v3, v2, Landroidx/mediarouter/app/i;->n0:Landroidx/mediarouter/media/v;

    if-nez v3, :cond_5c

    sget-object v3, Landroidx/mediarouter/media/v;->c:Landroidx/mediarouter/media/v;

    iput-object v3, v2, Landroidx/mediarouter/app/i;->n0:Landroidx/mediarouter/media/v;

    :cond_5c
    iget-object v3, v2, Landroidx/mediarouter/app/i;->n0:Landroidx/mediarouter/media/v;

    invoke-virtual {v3, v5}, Landroidx/mediarouter/media/v;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_84

    iput-object v5, v2, Landroidx/mediarouter/app/i;->n0:Landroidx/mediarouter/media/v;

    iget-object v3, v2, Landroidx/fragment/app/c;->f:Landroid/os/Bundle;

    if-nez v3, :cond_6f

    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    :cond_6f
    iget-object v8, v5, Landroidx/mediarouter/media/v;->a:Landroid/os/Bundle;

    invoke-virtual {v3, v4, v8}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    invoke-virtual {v2, v3}, Landroidx/fragment/app/c;->O(Landroid/os/Bundle;)V

    iget-object v3, v2, Landroidx/mediarouter/app/i;->m0:Landroidx/appcompat/app/w;

    if-eqz v3, :cond_84

    iget-boolean v4, v2, Landroidx/mediarouter/app/i;->l0:Z

    if-eqz v4, :cond_84

    check-cast v3, Landroidx/mediarouter/app/n;

    invoke-virtual {v3, v5}, Landroidx/mediarouter/app/n;->h(Landroidx/mediarouter/media/v;)V

    :cond_84
    new-instance v3, Landroidx/fragment/app/a;

    invoke-direct {v3, v0}, Landroidx/fragment/app/a;-><init>(Landroidx/fragment/app/FragmentManager;)V

    invoke-virtual {v3, v6, v2, v1, v7}, Landroidx/fragment/app/a;->c(ILandroidx/fragment/app/c;Ljava/lang/String;I)V

    invoke-virtual {v3, v7}, Landroidx/fragment/app/a;->f(Z)I

    return v7

    :cond_90
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_96
    :goto_96
    const-string v1, "android.support.v7.mediarouter:MediaRouteChooserDialogFragment"

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentManager;->E(Ljava/lang/String;)Landroidx/fragment/app/c;

    move-result-object v2

    if-eqz v2, :cond_a4

    const-string v0, "showDialog(): Route chooser dialog already showing!"

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v6

    :cond_a4
    iget-object v2, p0, Landroidx/mediarouter/app/MediaRouteButton;->d:Landroidx/mediarouter/app/j;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Landroidx/mediarouter/app/b;

    invoke-direct {v2}, Landroidx/mediarouter/app/b;-><init>()V

    iget-object v5, p0, Landroidx/mediarouter/app/MediaRouteButton;->c:Landroidx/mediarouter/media/v;

    if-eqz v5, :cond_ef

    invoke-virtual {v2}, Landroidx/mediarouter/app/b;->R()V

    iget-object v3, v2, Landroidx/mediarouter/app/b;->n0:Landroidx/mediarouter/media/v;

    invoke-virtual {v3, v5}, Landroidx/mediarouter/media/v;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_e3

    iput-object v5, v2, Landroidx/mediarouter/app/b;->n0:Landroidx/mediarouter/media/v;

    iget-object v3, v2, Landroidx/fragment/app/c;->f:Landroid/os/Bundle;

    if-nez v3, :cond_c8

    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    :cond_c8
    iget-object v8, v5, Landroidx/mediarouter/media/v;->a:Landroid/os/Bundle;

    invoke-virtual {v3, v4, v8}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    invoke-virtual {v2, v3}, Landroidx/fragment/app/c;->O(Landroid/os/Bundle;)V

    iget-object v3, v2, Landroidx/mediarouter/app/b;->m0:Landroidx/appcompat/app/w;

    if-eqz v3, :cond_e3

    iget-boolean v4, v2, Landroidx/mediarouter/app/b;->l0:Z

    if-eqz v4, :cond_de

    check-cast v3, Landroidx/mediarouter/app/l;

    invoke-virtual {v3, v5}, Landroidx/mediarouter/app/l;->f(Landroidx/mediarouter/media/v;)V

    goto :goto_e3

    :cond_de
    check-cast v3, Landroidx/mediarouter/app/a;

    invoke-virtual {v3, v5}, Landroidx/mediarouter/app/a;->f(Landroidx/mediarouter/media/v;)V

    :cond_e3
    :goto_e3
    new-instance v3, Landroidx/fragment/app/a;

    invoke-direct {v3, v0}, Landroidx/fragment/app/a;-><init>(Landroidx/fragment/app/FragmentManager;)V

    invoke-virtual {v3, v6, v2, v1, v7}, Landroidx/fragment/app/a;->c(ILandroidx/fragment/app/c;Ljava/lang/String;I)V

    invoke-virtual {v3, v7}, Landroidx/fragment/app/a;->f(Z)I

    return v7

    :cond_ef
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_f5
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "The activity must be a subclass of FragmentActivity"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final f()V
    .registers 3

    iget v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->j:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_10

    const/4 v1, 0x2

    if-eq v0, v1, :cond_c

    const v0, 0x7f130341

    goto :goto_13

    :cond_c
    const v0, 0x7f13033f

    goto :goto_13

    :cond_10
    const v0, 0x7f130340

    :goto_13
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-boolean v1, p0, Landroidx/mediarouter/app/MediaRouteButton;->o:Z

    if-eqz v1, :cond_29

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_29

    goto :goto_2a

    :cond_29
    const/4 v0, 0x0

    :goto_2a
    invoke-static {p0, v0}, Landroidx/appcompat/widget/w0;->a(Landroid/view/View;Ljava/lang/CharSequence;)V

    return-void
.end method

.method public getDialogFactory()Landroidx/mediarouter/app/j;
    .registers 2

    iget-object v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->d:Landroidx/mediarouter/app/j;

    return-object v0
.end method

.method public getRouteSelector()Landroidx/mediarouter/media/v;
    .registers 2

    iget-object v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->c:Landroidx/mediarouter/media/v;

    return-object v0
.end method

.method public final jumpDrawablesToCurrentState()V
    .registers 2

    invoke-super {p0}, Landroid/view/View;->jumpDrawablesToCurrentState()V

    iget-object v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->h:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->jumpToCurrentState()V

    :cond_a
    return-void
.end method

.method public final onAttachedToWindow()V
    .registers 5

    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    invoke-virtual {p0}, Landroid/view/View;->isInEditMode()Z

    move-result v0

    if-eqz v0, :cond_a

    return-void

    :cond_a
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->e:Z

    iget-object v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->c:Landroidx/mediarouter/media/v;

    invoke-virtual {v0}, Landroidx/mediarouter/media/v;->c()Z

    move-result v0

    if-nez v0, :cond_1f

    iget-object v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->c:Landroidx/mediarouter/media/v;

    iget-object v1, p0, Landroidx/mediarouter/app/MediaRouteButton;->b:Landroidx/mediarouter/app/MediaRouteButton$b;

    const/4 v2, 0x0

    iget-object v3, p0, Landroidx/mediarouter/app/MediaRouteButton;->a:Landroidx/mediarouter/media/w;

    invoke-virtual {v3, v0, v1, v2}, Landroidx/mediarouter/media/w;->a(Landroidx/mediarouter/media/v;Landroidx/mediarouter/media/w$a;I)V

    :cond_1f
    invoke-virtual {p0}, Landroidx/mediarouter/app/MediaRouteButton;->b()V

    sget-object v0, Landroidx/mediarouter/app/MediaRouteButton;->p:Landroidx/mediarouter/app/MediaRouteButton$a;

    iget-object v1, v0, Landroidx/mediarouter/app/MediaRouteButton$a;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-nez v2, :cond_3b

    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    const-string v3, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v3, v0, Landroidx/mediarouter/app/MediaRouteButton$a;->a:Landroid/content/Context;

    invoke-virtual {v3, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    :cond_3b
    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final onCreateDrawableState(I)[I
    .registers 5

    const/4 v0, 0x1

    add-int/2addr p1, v0

    invoke-super {p0, p1}, Landroid/view/View;->onCreateDrawableState(I)[I

    move-result-object p1

    iget-object v1, p0, Landroidx/mediarouter/app/MediaRouteButton;->a:Landroidx/mediarouter/media/w;

    if-nez v1, :cond_b

    goto :goto_28

    :cond_b
    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    sget-object v1, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    iget-object v1, v1, Landroidx/mediarouter/media/w$d;->n:Landroidx/mediarouter/media/n0;

    if-eqz v1, :cond_1d

    iget-object v1, v1, Landroidx/mediarouter/media/n0;->c:Landroid/os/Bundle;

    const-string v2, "androidx.mediarouter.media.MediaRouterParams.FIXED_CAST_ICON"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    goto :goto_1e

    :cond_1d
    const/4 v1, 0x0

    :goto_1e
    if-eqz v1, :cond_21

    goto :goto_28

    :cond_21
    iget v1, p0, Landroidx/mediarouter/app/MediaRouteButton;->j:I

    if-eq v1, v0, :cond_2f

    const/4 v0, 0x2

    if-eq v1, v0, :cond_29

    :goto_28
    return-object p1

    :cond_29
    sget-object v0, Landroidx/mediarouter/app/MediaRouteButton;->r:[I

    invoke-static {p1, v0}, Landroid/view/View;->mergeDrawableStates([I[I)[I

    return-object p1

    :cond_2f
    sget-object v0, Landroidx/mediarouter/app/MediaRouteButton;->s:[I

    invoke-static {p1, v0}, Landroid/view/View;->mergeDrawableStates([I[I)[I

    return-object p1
.end method

.method public final onDetachedFromWindow()V
    .registers 3

    invoke-virtual {p0}, Landroid/view/View;->isInEditMode()Z

    move-result v0

    if-nez v0, :cond_2a

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->e:Z

    iget-object v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->c:Landroidx/mediarouter/media/v;

    invoke-virtual {v0}, Landroidx/mediarouter/media/v;->c()Z

    move-result v0

    if-nez v0, :cond_18

    iget-object v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->a:Landroidx/mediarouter/media/w;

    iget-object v1, p0, Landroidx/mediarouter/app/MediaRouteButton;->b:Landroidx/mediarouter/app/MediaRouteButton$b;

    invoke-virtual {v0, v1}, Landroidx/mediarouter/media/w;->g(Landroidx/mediarouter/media/w$a;)V

    :cond_18
    sget-object v0, Landroidx/mediarouter/app/MediaRouteButton;->p:Landroidx/mediarouter/app/MediaRouteButton$a;

    iget-object v1, v0, Landroidx/mediarouter/app/MediaRouteButton$a;->c:Ljava/util/ArrayList;

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-nez v1, :cond_2a

    iget-object v1, v0, Landroidx/mediarouter/app/MediaRouteButton$a;->a:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_2a
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .registers 8

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->h:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_43

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v4

    sub-int/2addr v3, v4

    iget-object v4, p0, Landroidx/mediarouter/app/MediaRouteButton;->h:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v4

    iget-object v5, p0, Landroidx/mediarouter/app/MediaRouteButton;->h:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v5

    sub-int/2addr v1, v0

    sub-int/2addr v1, v4

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v1, v0

    sub-int/2addr v3, v2

    sub-int/2addr v3, v5

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v3, v2

    iget-object v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->h:Landroid/graphics/drawable/Drawable;

    add-int/2addr v4, v1

    add-int/2addr v5, v3

    invoke-virtual {v0, v1, v3, v4, v5}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    iget-object v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->h:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_43
    return-void
.end method

.method public final onMeasure(II)V
    .registers 9

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p1

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p2

    iget-object v2, p0, Landroidx/mediarouter/app/MediaRouteButton;->h:Landroid/graphics/drawable/Drawable;

    const/4 v3, 0x0

    if-eqz v2, :cond_24

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v4

    add-int/2addr v4, v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    add-int/2addr v2, v4

    goto :goto_25

    :cond_24
    const/4 v2, 0x0

    :goto_25
    iget v4, p0, Landroidx/mediarouter/app/MediaRouteButton;->l:I

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget-object v4, p0, Landroidx/mediarouter/app/MediaRouteButton;->h:Landroid/graphics/drawable/Drawable;

    if-eqz v4, :cond_3d

    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v4

    add-int/2addr v4, v3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v3

    add-int/2addr v3, v4

    :cond_3d
    iget v4, p0, Landroidx/mediarouter/app/MediaRouteButton;->m:I

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    const/high16 v5, -0x80000000

    if-eq p1, v5, :cond_4d

    if-eq p1, v4, :cond_51

    move v0, v2

    goto :goto_51

    :cond_4d
    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    :cond_51
    :goto_51
    if-eq p2, v5, :cond_57

    if-eq p2, v4, :cond_5b

    move v1, v3

    goto :goto_5b

    :cond_57
    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    :cond_5b
    :goto_5b
    invoke-virtual {p0, v0, v1}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void
.end method

.method public final performClick()Z
    .registers 4

    invoke-super {p0}, Landroid/view/View;->performClick()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    invoke-virtual {p0, v1}, Landroid/view/View;->playSoundEffect(I)V

    :cond_a
    invoke-virtual {p0}, Landroidx/mediarouter/app/MediaRouteButton;->a()V

    invoke-virtual {p0}, Landroidx/mediarouter/app/MediaRouteButton;->d()Z

    move-result v2

    if-nez v2, :cond_17

    if-eqz v0, :cond_16

    goto :goto_17

    :cond_16
    return v1

    :cond_17
    :goto_17
    const/4 v0, 0x1

    return v0
.end method

.method public setAlwaysVisible(Z)V
    .registers 3

    iget-boolean v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->n:Z

    if-eq p1, v0, :cond_c

    iput-boolean p1, p0, Landroidx/mediarouter/app/MediaRouteButton;->n:Z

    invoke-virtual {p0}, Landroidx/mediarouter/app/MediaRouteButton;->c()V

    invoke-virtual {p0}, Landroidx/mediarouter/app/MediaRouteButton;->b()V

    :cond_c
    return-void
.end method

.method public setCheatSheetEnabled(Z)V
    .registers 3

    iget-boolean v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->o:Z

    if-eq p1, v0, :cond_9

    iput-boolean p1, p0, Landroidx/mediarouter/app/MediaRouteButton;->o:Z

    invoke-virtual {p0}, Landroidx/mediarouter/app/MediaRouteButton;->f()V

    :cond_9
    return-void
.end method

.method public setDialogFactory(Landroidx/mediarouter/app/j;)V
    .registers 3

    if-eqz p1, :cond_5

    iput-object p1, p0, Landroidx/mediarouter/app/MediaRouteButton;->d:Landroidx/mediarouter/app/j;

    return-void

    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "factory must not be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setRemoteIndicatorDrawable(Landroid/graphics/drawable/Drawable;)V
    .registers 3

    const/4 v0, 0x0

    iput v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->i:I

    invoke-virtual {p0, p1}, Landroidx/mediarouter/app/MediaRouteButton;->setRemoteIndicatorDrawableInternal(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setRemoteIndicatorDrawableInternal(Landroid/graphics/drawable/Drawable;)V
    .registers 5

    iget-object v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->g:Landroidx/mediarouter/app/MediaRouteButton$c;

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->cancel(Z)Z

    :cond_8
    iget-object v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->h:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_15

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    iget-object v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->h:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v0}, Landroid/view/View;->unscheduleDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_15
    const/4 v0, 0x1

    if-eqz p1, :cond_3d

    iget-object v2, p0, Landroidx/mediarouter/app/MediaRouteButton;->k:Landroid/content/res/ColorStateList;

    if-eqz v2, :cond_27

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-static {p1}, Lm0/a;->g(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V

    :cond_27
    invoke-virtual {p1, p0}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    invoke-virtual {p0}, Landroid/view/View;->getDrawableState()[I

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_39

    const/4 v2, 0x1

    goto :goto_3a

    :cond_39
    const/4 v2, 0x0

    :goto_3a
    invoke-virtual {p1, v2, v1}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    :cond_3d
    iput-object p1, p0, Landroidx/mediarouter/app/MediaRouteButton;->h:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Landroid/view/View;->refreshDrawableState()V

    iget-boolean p1, p0, Landroidx/mediarouter/app/MediaRouteButton;->e:Z

    if-eqz p1, :cond_7c

    iget-object p1, p0, Landroidx/mediarouter/app/MediaRouteButton;->h:Landroid/graphics/drawable/Drawable;

    if-eqz p1, :cond_7c

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    instance-of p1, p1, Landroid/graphics/drawable/AnimationDrawable;

    if-eqz p1, :cond_7c

    iget-object p1, p0, Landroidx/mediarouter/app/MediaRouteButton;->h:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/AnimationDrawable;

    iget v1, p0, Landroidx/mediarouter/app/MediaRouteButton;->j:I

    if-ne v1, v0, :cond_68

    invoke-virtual {p1}, Landroid/graphics/drawable/AnimationDrawable;->isRunning()Z

    move-result v0

    if-nez v0, :cond_7c

    invoke-virtual {p1}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    return-void

    :cond_68
    const/4 v2, 0x2

    if-ne v1, v2, :cond_7c

    invoke-virtual {p1}, Landroid/graphics/drawable/AnimationDrawable;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_74

    invoke-virtual {p1}, Landroid/graphics/drawable/AnimationDrawable;->stop()V

    :cond_74
    invoke-virtual {p1}, Landroid/graphics/drawable/AnimationDrawable;->getNumberOfFrames()I

    move-result v1

    sub-int/2addr v1, v0

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/DrawableContainer;->selectDrawable(I)Z

    :cond_7c
    return-void
.end method

.method public setRouteSelector(Landroidx/mediarouter/media/v;)V
    .registers 5

    if-eqz p1, :cond_2d

    iget-object v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->c:Landroidx/mediarouter/media/v;

    invoke-virtual {v0, p1}, Landroidx/mediarouter/media/v;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2c

    iget-boolean v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->e:Z

    if-eqz v0, :cond_27

    iget-object v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->c:Landroidx/mediarouter/media/v;

    invoke-virtual {v0}, Landroidx/mediarouter/media/v;->c()Z

    move-result v0

    iget-object v1, p0, Landroidx/mediarouter/app/MediaRouteButton;->b:Landroidx/mediarouter/app/MediaRouteButton$b;

    iget-object v2, p0, Landroidx/mediarouter/app/MediaRouteButton;->a:Landroidx/mediarouter/media/w;

    if-nez v0, :cond_1d

    invoke-virtual {v2, v1}, Landroidx/mediarouter/media/w;->g(Landroidx/mediarouter/media/w$a;)V

    :cond_1d
    invoke-virtual {p1}, Landroidx/mediarouter/media/v;->c()Z

    move-result v0

    if-nez v0, :cond_27

    const/4 v0, 0x0

    invoke-virtual {v2, p1, v1, v0}, Landroidx/mediarouter/media/w;->a(Landroidx/mediarouter/media/v;Landroidx/mediarouter/media/w$a;I)V

    :cond_27
    iput-object p1, p0, Landroidx/mediarouter/app/MediaRouteButton;->c:Landroidx/mediarouter/media/v;

    invoke-virtual {p0}, Landroidx/mediarouter/app/MediaRouteButton;->b()V

    :cond_2c
    return-void

    :cond_2d
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "selector must not be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setVisibility(I)V
    .registers 2

    iput p1, p0, Landroidx/mediarouter/app/MediaRouteButton;->f:I

    invoke-virtual {p0}, Landroidx/mediarouter/app/MediaRouteButton;->c()V

    return-void
.end method

.method public final verifyDrawable(Landroid/graphics/drawable/Drawable;)Z
    .registers 3

    invoke-super {p0, p1}, Landroid/view/View;->verifyDrawable(Landroid/graphics/drawable/Drawable;)Z

    move-result v0

    if-nez v0, :cond_d

    iget-object v0, p0, Landroidx/mediarouter/app/MediaRouteButton;->h:Landroid/graphics/drawable/Drawable;

    if-ne p1, v0, :cond_b

    goto :goto_d

    :cond_b
    const/4 p1, 0x0

    return p1

    :cond_d
    :goto_d
    const/4 p1, 0x1

    return p1
.end method

###### Class androidx.mediarouter.app.MediaRouteButton.a (androidx.mediarouter.app.MediaRouteButton$a)
.class public final Landroidx/mediarouter/app/MediaRouteButton$a;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Landroid/content/Context;

.field public b:Z

.field public final c:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/mediarouter/app/MediaRouteButton$a;->b:Z

    iput-object p1, p0, Landroidx/mediarouter/app/MediaRouteButton$a;->a:Landroid/content/Context;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/MediaRouteButton$a;->c:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2f

    const-string p1, "noConnectivity"

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    iget-boolean p2, p0, Landroidx/mediarouter/app/MediaRouteButton$a;->b:Z

    if-eq p2, p1, :cond_2f

    iput-boolean p1, p0, Landroidx/mediarouter/app/MediaRouteButton$a;->b:Z

    iget-object p1, p0, Landroidx/mediarouter/app/MediaRouteButton$a;->c:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    :goto_21
    if-ge v0, p2, :cond_2f

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    check-cast v1, Landroidx/mediarouter/app/MediaRouteButton;

    invoke-virtual {v1}, Landroidx/mediarouter/app/MediaRouteButton;->c()V

    goto :goto_21

    :cond_2f
    return-void
.end method

###### Class androidx.mediarouter.app.MediaRouteButton.b (androidx.mediarouter.app.MediaRouteButton$b)
.class public final Landroidx/mediarouter/app/MediaRouteButton$b;
.super Landroidx/mediarouter/media/w$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "b"
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/app/MediaRouteButton;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/MediaRouteButton;)V
    .registers 2

    iput-object p1, p0, Landroidx/mediarouter/app/MediaRouteButton$b;->a:Landroidx/mediarouter/app/MediaRouteButton;

    invoke-direct {p0}, Landroidx/mediarouter/media/w$a;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroidx/mediarouter/media/w;)V
    .registers 2

    iget-object p1, p0, Landroidx/mediarouter/app/MediaRouteButton$b;->a:Landroidx/mediarouter/app/MediaRouteButton;

    invoke-virtual {p1}, Landroidx/mediarouter/app/MediaRouteButton;->b()V

    return-void
.end method

.method public final b(Landroidx/mediarouter/media/w;)V
    .registers 2

    iget-object p1, p0, Landroidx/mediarouter/app/MediaRouteButton$b;->a:Landroidx/mediarouter/app/MediaRouteButton;

    invoke-virtual {p1}, Landroidx/mediarouter/app/MediaRouteButton;->b()V

    return-void
.end method

.method public final c(Landroidx/mediarouter/media/w;)V
    .registers 2

    iget-object p1, p0, Landroidx/mediarouter/app/MediaRouteButton$b;->a:Landroidx/mediarouter/app/MediaRouteButton;

    invoke-virtual {p1}, Landroidx/mediarouter/app/MediaRouteButton;->b()V

    return-void
.end method

.method public final d(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$g;)V
    .registers 3

    iget-object p1, p0, Landroidx/mediarouter/app/MediaRouteButton$b;->a:Landroidx/mediarouter/app/MediaRouteButton;

    invoke-virtual {p1}, Landroidx/mediarouter/app/MediaRouteButton;->b()V

    return-void
.end method

.method public final e(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$g;)V
    .registers 3

    iget-object p1, p0, Landroidx/mediarouter/app/MediaRouteButton$b;->a:Landroidx/mediarouter/app/MediaRouteButton;

    invoke-virtual {p1}, Landroidx/mediarouter/app/MediaRouteButton;->b()V

    return-void
.end method

.method public final f(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$g;)V
    .registers 3

    iget-object p1, p0, Landroidx/mediarouter/app/MediaRouteButton$b;->a:Landroidx/mediarouter/app/MediaRouteButton;

    invoke-virtual {p1}, Landroidx/mediarouter/app/MediaRouteButton;->b()V

    return-void
.end method

.method public final g(Landroidx/mediarouter/media/w$g;)V
    .registers 2

    iget-object p1, p0, Landroidx/mediarouter/app/MediaRouteButton$b;->a:Landroidx/mediarouter/app/MediaRouteButton;

    invoke-virtual {p1}, Landroidx/mediarouter/app/MediaRouteButton;->b()V

    return-void
.end method

.method public final i()V
    .registers 2

    iget-object v0, p0, Landroidx/mediarouter/app/MediaRouteButton$b;->a:Landroidx/mediarouter/app/MediaRouteButton;

    invoke-virtual {v0}, Landroidx/mediarouter/app/MediaRouteButton;->b()V

    return-void
.end method

###### Class androidx.mediarouter.app.MediaRouteButton.c (androidx.mediarouter.app.MediaRouteButton$c)
.class public final Landroidx/mediarouter/app/MediaRouteButton$c;
.super Landroid/os/AsyncTask;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Landroid/graphics/drawable/Drawable;",
        ">;"
    }
.end annotation


# instance fields
.field public final a:I

.field public final b:Landroid/content/Context;

.field public final synthetic c:Landroidx/mediarouter/app/MediaRouteButton;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/MediaRouteButton;ILandroid/content/Context;)V
    .registers 4

    iput-object p1, p0, Landroidx/mediarouter/app/MediaRouteButton$c;->c:Landroidx/mediarouter/app/MediaRouteButton;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    iput p2, p0, Landroidx/mediarouter/app/MediaRouteButton$c;->a:I

    iput-object p3, p0, Landroidx/mediarouter/app/MediaRouteButton$c;->b:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, [Ljava/lang/Void;

    sget-object p1, Landroidx/mediarouter/app/MediaRouteButton;->q:Landroid/util/SparseArray;

    iget v0, p0, Landroidx/mediarouter/app/MediaRouteButton$c;->a:I

    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/Drawable$ConstantState;

    if-nez p1, :cond_19

    iget-object p1, p0, Landroidx/mediarouter/app/MediaRouteButton$c;->b:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1

    :cond_19
    const/4 p1, 0x0

    return-object p1
.end method

.method public final onCancelled(Ljava/lang/Object;)V
    .registers 4

    check-cast p1, Landroid/graphics/drawable/Drawable;

    if-eqz p1, :cond_f

    sget-object v0, Landroidx/mediarouter/app/MediaRouteButton;->q:Landroid/util/SparseArray;

    iget v1, p0, Landroidx/mediarouter/app/MediaRouteButton$c;->a:I

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_f
    iget-object p1, p0, Landroidx/mediarouter/app/MediaRouteButton$c;->c:Landroidx/mediarouter/app/MediaRouteButton;

    const/4 v0, 0x0

    iput-object v0, p1, Landroidx/mediarouter/app/MediaRouteButton;->g:Landroidx/mediarouter/app/MediaRouteButton$c;

    return-void
.end method

.method public final onPostExecute(Ljava/lang/Object;)V
    .registers 7

    check-cast p1, Landroid/graphics/drawable/Drawable;

    const/4 v0, 0x0

    iget v1, p0, Landroidx/mediarouter/app/MediaRouteButton$c;->a:I

    iget-object v2, p0, Landroidx/mediarouter/app/MediaRouteButton$c;->c:Landroidx/mediarouter/app/MediaRouteButton;

    if-eqz p1, :cond_15

    sget-object v3, Landroidx/mediarouter/app/MediaRouteButton;->q:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    iput-object v0, v2, Landroidx/mediarouter/app/MediaRouteButton;->g:Landroidx/mediarouter/app/MediaRouteButton$c;

    goto :goto_25

    :cond_15
    sget-object v3, Landroidx/mediarouter/app/MediaRouteButton;->q:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable$ConstantState;

    if-eqz v1, :cond_23

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    :cond_23
    iput-object v0, v2, Landroidx/mediarouter/app/MediaRouteButton;->g:Landroidx/mediarouter/app/MediaRouteButton$c;

    :goto_25
    invoke-virtual {v2, p1}, Landroidx/mediarouter/app/MediaRouteButton;->setRemoteIndicatorDrawableInternal(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
