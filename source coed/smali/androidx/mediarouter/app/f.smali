###### Class androidx.mediarouter.app.f (androidx.mediarouter.app.f)
.class public final Landroidx/mediarouter/app/f;
.super Landroidx/appcompat/app/g;


# static fields
.field public static final o0:I


# instance fields
.field public A:Landroid/widget/RelativeLayout;

.field public B:Landroid/widget/LinearLayout;

.field public C:Landroid/view/View;

.field public D:Landroidx/mediarouter/app/OverlayListView;

.field public E:Landroidx/mediarouter/app/f$m;

.field public F:Ljava/util/ArrayList;

.field public G:Ljava/util/HashSet;

.field public H:Ljava/util/HashSet;

.field public I:Ljava/util/HashSet;

.field public J:Landroid/widget/SeekBar;

.field public K:Landroidx/mediarouter/app/f$l;

.field public L:Landroidx/mediarouter/media/w$g;

.field public M:I

.field public N:I

.field public O:I

.field public final P:I

.field public Q:Ljava/util/HashMap;

.field public R:Landroid/support/v4/media/session/MediaControllerCompat;

.field public final S:Landroidx/mediarouter/app/f$j;

.field public T:Landroid/support/v4/media/session/PlaybackStateCompat;

.field public U:Landroid/support/v4/media/MediaDescriptionCompat;

.field public V:Landroidx/mediarouter/app/f$i;

.field public W:Landroid/graphics/Bitmap;

.field public X:Landroid/net/Uri;

.field public Y:Z

.field public Z:Landroid/graphics/Bitmap;

.field public a0:I

.field public b0:Z

.field public c0:Z

.field public d0:Z

.field public e0:Z

.field public f0:Z

.field public final g:Landroidx/mediarouter/media/w;

.field public g0:I

.field public final h:Landroidx/mediarouter/app/f$k;

.field public h0:I

.field public final i:Landroidx/mediarouter/media/w$g;

.field public i0:I

.field public final j:Landroid/content/Context;

.field public j0:Landroid/view/animation/Interpolator;

.field public k:Z

.field public final k0:Landroid/view/animation/Interpolator;

.field public l:Z

.field public final l0:Landroid/view/animation/Interpolator;

.field public m:I

.field public final m0:Landroid/view/accessibility/AccessibilityManager;

.field public n:Landroid/widget/Button;

.field public final n0:Landroidx/mediarouter/app/f$a;

.field public o:Landroid/widget/Button;

.field public p:Landroid/widget/ImageButton;

.field public q:Landroidx/mediarouter/app/MediaRouteExpandCollapseButton;

.field public r:Landroid/widget/FrameLayout;

.field public s:Landroid/widget/LinearLayout;

.field public t:Landroid/widget/FrameLayout;

.field public u:Landroid/widget/ImageView;

.field public v:Landroid/widget/TextView;

.field public w:Landroid/widget/TextView;

.field public x:Landroid/widget/TextView;

.field public final y:Z

.field public z:Landroid/widget/LinearLayout;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const-string v0, "MediaRouteCtrlDialog"

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x1e

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    long-to-int v1, v0

    sput v1, Landroidx/mediarouter/app/f;->o0:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    const/4 v0, 0x1

    invoke-static {p1, v0}, Landroidx/mediarouter/app/q;->a(Landroid/content/Context;Z)Landroid/view/ContextThemeWrapper;

    move-result-object p1

    const v1, 0x7f040442

    invoke-static {v1, p1}, Landroidx/mediarouter/app/q;->g(ILandroid/content/Context;)I

    move-result v1

    if-nez v1, :cond_12

    invoke-static {p1}, Landroidx/mediarouter/app/q;->e(Landroid/content/Context;)I

    move-result v1

    :cond_12
    invoke-direct {p0, p1, v1}, Landroidx/appcompat/app/g;-><init>(Landroid/view/ContextThemeWrapper;I)V

    iput-boolean v0, p0, Landroidx/mediarouter/app/f;->y:Z

    new-instance v0, Landroidx/mediarouter/app/f$a;

    invoke-direct {v0, p0}, Landroidx/mediarouter/app/f$a;-><init>(Landroidx/mediarouter/app/f;)V

    iput-object v0, p0, Landroidx/mediarouter/app/f;->n0:Landroidx/mediarouter/app/f$a;

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Landroidx/mediarouter/app/f;->j:Landroid/content/Context;

    new-instance v1, Landroidx/mediarouter/app/f$j;

    invoke-direct {v1, p0}, Landroidx/mediarouter/app/f$j;-><init>(Landroidx/mediarouter/app/f;)V

    iput-object v1, p0, Landroidx/mediarouter/app/f;->S:Landroidx/mediarouter/app/f$j;

    invoke-static {v0}, Landroidx/mediarouter/media/w;->c(Landroid/content/Context;)Landroidx/mediarouter/media/w;

    move-result-object v1

    iput-object v1, p0, Landroidx/mediarouter/app/f;->g:Landroidx/mediarouter/media/w;

    new-instance v1, Landroidx/mediarouter/app/f$k;

    invoke-direct {v1, p0}, Landroidx/mediarouter/app/f$k;-><init>(Landroidx/mediarouter/app/f;)V

    iput-object v1, p0, Landroidx/mediarouter/app/f;->h:Landroidx/mediarouter/app/f$k;

    invoke-static {}, Landroidx/mediarouter/media/w;->e()Landroidx/mediarouter/media/w$g;

    move-result-object v1

    iput-object v1, p0, Landroidx/mediarouter/app/f;->i:Landroidx/mediarouter/media/w$g;

    invoke-static {}, Landroidx/mediarouter/media/w;->d()Landroid/support/v4/media/session/MediaSessionCompat$Token;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroidx/mediarouter/app/f;->m(Landroid/support/v4/media/session/MediaSessionCompat$Token;)V

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f07045f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Landroidx/mediarouter/app/f;->P:I

    const-string v1, "accessibility"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityManager;

    iput-object v0, p0, Landroidx/mediarouter/app/f;->m0:Landroid/view/accessibility/AccessibilityManager;

    const v0, 0x7f0c000f

    invoke-static {p1, v0}, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;

    move-result-object v0

    iput-object v0, p0, Landroidx/mediarouter/app/f;->k0:Landroid/view/animation/Interpolator;

    const v0, 0x7f0c000e

    invoke-static {p1, v0}, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;

    move-result-object p1

    iput-object p1, p0, Landroidx/mediarouter/app/f;->l0:Landroid/view/animation/Interpolator;

    new-instance p1, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    return-void
.end method

.method public static l(ILandroid/view/View;)V
    .registers 3

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iput p0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method public final f(ILandroid/view/View;)V
    .registers 7

    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    new-instance v1, Landroidx/mediarouter/app/f$g;

    invoke-direct {v1, p2, v0, p1}, Landroidx/mediarouter/app/f$g;-><init>(Landroid/view/View;II)V

    iget p1, p0, Landroidx/mediarouter/app/f;->g0:I

    int-to-long v2, p1

    invoke-virtual {v1, v2, v3}, Landroid/view/animation/Animation;->setDuration(J)V

    iget-object p1, p0, Landroidx/mediarouter/app/f;->j0:Landroid/view/animation/Interpolator;

    invoke-virtual {v1, p1}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    invoke-virtual {p2, v1}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public final g()Z
    .registers 2

    iget-object v0, p0, Landroidx/mediarouter/app/f;->U:Landroid/support/v4/media/MediaDescriptionCompat;

    if-nez v0, :cond_b

    iget-object v0, p0, Landroidx/mediarouter/app/f;->T:Landroid/support/v4/media/session/PlaybackStateCompat;

    if-eqz v0, :cond_9

    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    return v0

    :cond_b
    :goto_b
    const/4 v0, 0x1

    return v0
.end method

.method public final h(Z)V
    .registers 12

    iget-object v0, p0, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    invoke-virtual {v0}, Landroid/widget/AdapterView;->getFirstVisiblePosition()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_8
    iget-object v3, p0, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    const/4 v4, 0x1

    if-ge v2, v3, :cond_66

    iget-object v3, p0, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    add-int v5, v0, v2

    iget-object v6, p0, Landroidx/mediarouter/app/f;->E:Landroidx/mediarouter/app/f$m;

    invoke-virtual {v6, v5}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/mediarouter/media/w$g;

    if-eqz p1, :cond_2e

    iget-object v6, p0, Landroidx/mediarouter/app/f;->G:Ljava/util/HashSet;

    if-eqz v6, :cond_2e

    invoke-virtual {v6, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2e

    goto :goto_63

    :cond_2e
    const v5, 0x7f0a135b

    invoke-virtual {v3, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout;

    invoke-virtual {v5, v1}, Landroid/view/View;->setVisibility(I)V

    new-instance v5, Landroid/view/animation/AnimationSet;

    invoke-direct {v5, v4}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    new-instance v6, Landroid/view/animation/AlphaAnimation;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v6, v7, v7}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    const-wide/16 v7, 0x0

    invoke-virtual {v6, v7, v8}, Landroid/view/animation/Animation;->setDuration(J)V

    invoke-virtual {v5, v6}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    new-instance v6, Landroid/view/animation/TranslateAnimation;

    const/4 v9, 0x0

    invoke-direct {v6, v9, v9, v9, v9}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    invoke-virtual {v6, v7, v8}, Landroid/view/animation/Animation;->setDuration(J)V

    invoke-virtual {v5, v4}, Landroid/view/animation/AnimationSet;->setFillAfter(Z)V

    invoke-virtual {v5, v4}, Landroid/view/animation/Animation;->setFillEnabled(Z)V

    invoke-virtual {v3}, Landroid/view/View;->clearAnimation()V

    invoke-virtual {v3, v5}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    :goto_63
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_66
    iget-object v0, p0, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    iget-object v0, v0, Landroidx/mediarouter/app/OverlayListView;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :cond_6f
    :goto_6f
    if-ge v3, v2, :cond_90

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v3, v3, 0x1

    check-cast v5, Landroidx/mediarouter/app/OverlayListView$a;

    iput-boolean v4, v5, Landroidx/mediarouter/app/OverlayListView$a;->j:Z

    iput-boolean v4, v5, Landroidx/mediarouter/app/OverlayListView$a;->k:Z

    iget-object v5, v5, Landroidx/mediarouter/app/OverlayListView$a;->l:Landroidx/mediarouter/app/c;

    if-eqz v5, :cond_6f

    iget-object v6, v5, Landroidx/mediarouter/app/c;->b:Landroidx/mediarouter/app/f;

    iget-object v7, v6, Landroidx/mediarouter/app/f;->I:Ljava/util/HashSet;

    iget-object v5, v5, Landroidx/mediarouter/app/c;->a:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v7, v5}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    iget-object v5, v6, Landroidx/mediarouter/app/f;->E:Landroidx/mediarouter/app/f$m;

    invoke-virtual {v5}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    goto :goto_6f

    :cond_90
    if-nez p1, :cond_95

    invoke-virtual {p0, v1}, Landroidx/mediarouter/app/f;->i(Z)V

    :cond_95
    return-void
.end method

.method public final i(Z)V
    .registers 4

    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/mediarouter/app/f;->G:Ljava/util/HashSet;

    iput-object v0, p0, Landroidx/mediarouter/app/f;->H:Ljava/util/HashSet;

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/mediarouter/app/f;->e0:Z

    iget-boolean v1, p0, Landroidx/mediarouter/app/f;->f0:Z

    if-eqz v1, :cond_11

    iput-boolean v0, p0, Landroidx/mediarouter/app/f;->f0:Z

    invoke-virtual {p0, p1}, Landroidx/mediarouter/app/f;->q(Z)V

    :cond_11
    iget-object p1, p0, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method

.method public final j(II)I
    .registers 5

    const/high16 v0, 0x3f000000    # 0.5f

    if-lt p1, p2, :cond_f

    iget v1, p0, Landroidx/mediarouter/app/f;->m:I

    int-to-float v1, v1

    int-to-float p2, p2

    mul-float v1, v1, p2

    int-to-float p1, p1

    div-float/2addr v1, p1

    add-float/2addr v1, v0

    float-to-int p1, v1

    return p1

    :cond_f
    iget p1, p0, Landroidx/mediarouter/app/f;->m:I

    int-to-float p1, p1

    const/high16 p2, 0x41100000    # 9.0f

    mul-float p1, p1, p2

    const/high16 p2, 0x41800000    # 16.0f

    div-float/2addr p1, p2

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method public final k(Z)I
    .registers 4

    if-nez p1, :cond_d

    iget-object v0, p0, Landroidx/mediarouter/app/f;->B:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_b

    goto :goto_d

    :cond_b
    const/4 p1, 0x0

    return p1

    :cond_d
    :goto_d
    iget-object v0, p0, Landroidx/mediarouter/app/f;->z:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v0

    iget-object v1, p0, Landroidx/mediarouter/app/f;->z:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/view/View;->getPaddingBottom()I

    move-result v1

    add-int/2addr v1, v0

    if-eqz p1, :cond_23

    iget-object v0, p0, Landroidx/mediarouter/app/f;->A:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    add-int/2addr v1, v0

    :cond_23
    iget-object v0, p0, Landroidx/mediarouter/app/f;->B:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_32

    iget-object v0, p0, Landroidx/mediarouter/app/f;->B:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    add-int/2addr v1, v0

    :cond_32
    if-eqz p1, :cond_44

    iget-object p1, p0, Landroidx/mediarouter/app/f;->B:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_44

    iget-object p1, p0, Landroidx/mediarouter/app/f;->C:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    add-int/2addr p1, v1

    return p1

    :cond_44
    return v1
.end method

.method public final m(Landroid/support/v4/media/session/MediaSessionCompat$Token;)V
    .registers 6

    iget-object v0, p0, Landroidx/mediarouter/app/f;->R:Landroid/support/v4/media/session/MediaControllerCompat;

    const/4 v1, 0x0

    iget-object v2, p0, Landroidx/mediarouter/app/f;->S:Landroidx/mediarouter/app/f$j;

    if-eqz v0, :cond_c

    invoke-virtual {v0, v2}, Landroid/support/v4/media/session/MediaControllerCompat;->c(Landroid/support/v4/media/session/MediaControllerCompat$a;)V

    iput-object v1, p0, Landroidx/mediarouter/app/f;->R:Landroid/support/v4/media/session/MediaControllerCompat;

    :cond_c
    if-nez p1, :cond_f

    goto :goto_13

    :cond_f
    iget-boolean v0, p0, Landroidx/mediarouter/app/f;->l:Z

    if-nez v0, :cond_14

    :goto_13
    return-void

    :cond_14
    new-instance v0, Landroid/support/v4/media/session/MediaControllerCompat;

    iget-object v3, p0, Landroidx/mediarouter/app/f;->j:Landroid/content/Context;

    invoke-direct {v0, v3, p1}, Landroid/support/v4/media/session/MediaControllerCompat;-><init>(Landroid/content/Context;Landroid/support/v4/media/session/MediaSessionCompat$Token;)V

    iput-object v0, p0, Landroidx/mediarouter/app/f;->R:Landroid/support/v4/media/session/MediaControllerCompat;

    invoke-virtual {v0, v2}, Landroid/support/v4/media/session/MediaControllerCompat;->b(Landroid/support/v4/media/session/MediaControllerCompat$a;)V

    iget-object p1, p0, Landroidx/mediarouter/app/f;->R:Landroid/support/v4/media/session/MediaControllerCompat;

    iget-object p1, p1, Landroid/support/v4/media/session/MediaControllerCompat;->a:Landroid/support/v4/media/session/MediaControllerCompat$MediaControllerImplApi21;

    iget-object p1, p1, Landroid/support/v4/media/session/MediaControllerCompat$MediaControllerImplApi21;->a:Landroid/media/session/MediaController;

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_47

    sget-object v2, Landroid/support/v4/media/MediaMetadataCompat;->d:Lv/a;

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    invoke-virtual {p1, v2, v0}, Landroid/media/MediaMetadata;->writeToParcel(Landroid/os/Parcel;I)V

    invoke-virtual {v2, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sget-object v3, Landroid/support/v4/media/MediaMetadataCompat;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v3, v2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/support/v4/media/MediaMetadataCompat;

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    iput-object p1, v3, Landroid/support/v4/media/MediaMetadataCompat;->b:Landroid/media/MediaMetadata;

    goto :goto_48

    :cond_47
    move-object v3, v1

    :goto_48
    if-nez v3, :cond_4b

    goto :goto_4f

    :cond_4b
    invoke-virtual {v3}, Landroid/support/v4/media/MediaMetadataCompat;->a()Landroid/support/v4/media/MediaDescriptionCompat;

    move-result-object v1

    :goto_4f
    iput-object v1, p0, Landroidx/mediarouter/app/f;->U:Landroid/support/v4/media/MediaDescriptionCompat;

    iget-object p1, p0, Landroidx/mediarouter/app/f;->R:Landroid/support/v4/media/session/MediaControllerCompat;

    invoke-virtual {p1}, Landroid/support/v4/media/session/MediaControllerCompat;->a()Landroid/support/v4/media/session/PlaybackStateCompat;

    move-result-object p1

    iput-object p1, p0, Landroidx/mediarouter/app/f;->T:Landroid/support/v4/media/session/PlaybackStateCompat;

    invoke-virtual {p0}, Landroidx/mediarouter/app/f;->o()V

    invoke-virtual {p0, v0}, Landroidx/mediarouter/app/f;->n(Z)V

    return-void
.end method

.method public final n(Z)V
    .registers 14

    iget-object v0, p0, Landroidx/mediarouter/app/f;->L:Landroidx/mediarouter/media/w$g;

    const/4 v1, 0x1

    if-eqz v0, :cond_d

    iput-boolean v1, p0, Landroidx/mediarouter/app/f;->b0:Z

    iget-boolean v0, p0, Landroidx/mediarouter/app/f;->c0:Z

    or-int/2addr p1, v0

    iput-boolean p1, p0, Landroidx/mediarouter/app/f;->c0:Z

    return-void

    :cond_d
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/mediarouter/app/f;->b0:Z

    iput-boolean v0, p0, Landroidx/mediarouter/app/f;->c0:Z

    iget-object v2, p0, Landroidx/mediarouter/app/f;->i:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v2}, Landroidx/mediarouter/media/w$g;->f()Z

    move-result v3

    if-eqz v3, :cond_1a0

    invoke-virtual {v2}, Landroidx/mediarouter/media/w$g;->c()Z

    move-result v3

    if-eqz v3, :cond_22

    goto/16 :goto_1a0

    :cond_22
    iget-boolean v3, p0, Landroidx/mediarouter/app/f;->k:Z

    if-nez v3, :cond_27

    return-void

    :cond_27
    iget-object v3, p0, Landroidx/mediarouter/app/f;->x:Landroid/widget/TextView;

    iget-object v4, v2, Landroidx/mediarouter/media/w$g;->d:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v3, p0, Landroidx/mediarouter/app/f;->n:Landroid/widget/Button;

    iget-boolean v4, v2, Landroidx/mediarouter/media/w$g;->i:Z

    const/16 v5, 0x8

    if-eqz v4, :cond_38

    const/4 v4, 0x0

    goto :goto_3a

    :cond_38
    const/16 v4, 0x8

    :goto_3a
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    iget-boolean v3, p0, Landroidx/mediarouter/app/f;->Y:Z

    const/4 v4, 0x0

    if-eqz v3, :cond_76

    iget-object v3, p0, Landroidx/mediarouter/app/f;->Z:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_62

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v3

    if-eqz v3, :cond_62

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "Can\'t set artwork image with recycled bitmap: "

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Landroidx/mediarouter/app/f;->Z:Landroid/graphics/Bitmap;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v6, "MediaRouteCtrlDialog"

    invoke-static {v6, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_70

    :cond_62
    iget-object v3, p0, Landroidx/mediarouter/app/f;->u:Landroid/widget/ImageView;

    iget-object v6, p0, Landroidx/mediarouter/app/f;->Z:Landroid/graphics/Bitmap;

    invoke-virtual {v3, v6}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object v3, p0, Landroidx/mediarouter/app/f;->u:Landroid/widget/ImageView;

    iget v6, p0, Landroidx/mediarouter/app/f;->a0:I

    invoke-virtual {v3, v6}, Landroid/view/View;->setBackgroundColor(I)V

    :goto_70
    iput-boolean v0, p0, Landroidx/mediarouter/app/f;->Y:Z

    iput-object v4, p0, Landroidx/mediarouter/app/f;->Z:Landroid/graphics/Bitmap;

    iput v0, p0, Landroidx/mediarouter/app/f;->a0:I

    :cond_76
    iget-boolean v3, p0, Landroidx/mediarouter/app/f;->y:Z

    if-eqz v3, :cond_a9

    iget v3, v2, Landroidx/mediarouter/media/w$g;->n:I

    if-ne v3, v1, :cond_a9

    iget-object v3, p0, Landroidx/mediarouter/app/f;->B:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-ne v3, v5, :cond_ae

    iget-object v3, p0, Landroidx/mediarouter/app/f;->B:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object v3, p0, Landroidx/mediarouter/app/f;->J:Landroid/widget/SeekBar;

    iget v6, v2, Landroidx/mediarouter/media/w$g;->p:I

    invoke-virtual {v3, v6}, Landroid/widget/ProgressBar;->setMax(I)V

    iget-object v3, p0, Landroidx/mediarouter/app/f;->J:Landroid/widget/SeekBar;

    iget v6, v2, Landroidx/mediarouter/media/w$g;->o:I

    invoke-virtual {v3, v6}, Landroid/widget/ProgressBar;->setProgress(I)V

    iget-object v3, p0, Landroidx/mediarouter/app/f;->q:Landroidx/mediarouter/app/MediaRouteExpandCollapseButton;

    invoke-virtual {v2}, Landroidx/mediarouter/media/w$g;->d()Z

    move-result v6

    if-eqz v6, :cond_a3

    const/4 v6, 0x0

    goto :goto_a5

    :cond_a3
    const/16 v6, 0x8

    :goto_a5
    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    goto :goto_ae

    :cond_a9
    iget-object v3, p0, Landroidx/mediarouter/app/f;->B:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    :cond_ae
    :goto_ae
    invoke-virtual {p0}, Landroidx/mediarouter/app/f;->g()Z

    move-result v3

    if-eqz v3, :cond_19c

    iget-object v3, p0, Landroidx/mediarouter/app/f;->U:Landroid/support/v4/media/MediaDescriptionCompat;

    if-nez v3, :cond_ba

    move-object v3, v4

    goto :goto_bc

    :cond_ba
    iget-object v3, v3, Landroid/support/v4/media/MediaDescriptionCompat;->b:Ljava/lang/CharSequence;

    :goto_bc
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    iget-object v7, p0, Landroidx/mediarouter/app/f;->U:Landroid/support/v4/media/MediaDescriptionCompat;

    if-nez v7, :cond_c5

    goto :goto_c7

    :cond_c5
    iget-object v4, v7, Landroid/support/v4/media/MediaDescriptionCompat;->c:Ljava/lang/CharSequence;

    :goto_c7
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    iget v2, v2, Landroidx/mediarouter/media/w$g;->q:I

    const/4 v8, -0x1

    if-eq v2, v8, :cond_db

    iget-object v2, p0, Landroidx/mediarouter/app/f;->v:Landroid/widget/TextView;

    const v3, 0x7f130346

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(I)V

    :goto_d8
    const/4 v2, 0x1

    :cond_d9
    const/4 v3, 0x0

    goto :goto_10d

    :cond_db
    iget-object v2, p0, Landroidx/mediarouter/app/f;->T:Landroid/support/v4/media/session/PlaybackStateCompat;

    if-eqz v2, :cond_104

    iget v2, v2, Landroid/support/v4/media/session/PlaybackStateCompat;->a:I

    if-nez v2, :cond_e4

    goto :goto_104

    :cond_e4
    if-eqz v6, :cond_f1

    if-eqz v7, :cond_f1

    iget-object v2, p0, Landroidx/mediarouter/app/f;->v:Landroid/widget/TextView;

    const v3, 0x7f13034b

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(I)V

    goto :goto_d8

    :cond_f1
    if-nez v6, :cond_fa

    iget-object v2, p0, Landroidx/mediarouter/app/f;->v:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x1

    goto :goto_fb

    :cond_fa
    const/4 v2, 0x0

    :goto_fb
    if-nez v7, :cond_d9

    iget-object v3, p0, Landroidx/mediarouter/app/f;->w:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x1

    goto :goto_10d

    :cond_104
    :goto_104
    iget-object v2, p0, Landroidx/mediarouter/app/f;->v:Landroid/widget/TextView;

    const v3, 0x7f13034c

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(I)V

    goto :goto_d8

    :goto_10d
    iget-object v4, p0, Landroidx/mediarouter/app/f;->v:Landroid/widget/TextView;

    if-eqz v2, :cond_113

    const/4 v2, 0x0

    goto :goto_115

    :cond_113
    const/16 v2, 0x8

    :goto_115
    invoke-virtual {v4, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v2, p0, Landroidx/mediarouter/app/f;->w:Landroid/widget/TextView;

    if-eqz v3, :cond_11e

    const/4 v3, 0x0

    goto :goto_120

    :cond_11e
    const/16 v3, 0x8

    :goto_120
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v2, p0, Landroidx/mediarouter/app/f;->T:Landroid/support/v4/media/session/PlaybackStateCompat;

    if-eqz v2, :cond_19c

    iget v2, v2, Landroid/support/v4/media/session/PlaybackStateCompat;->a:I

    const/4 v3, 0x6

    if-eq v2, v3, :cond_132

    const/4 v3, 0x3

    if-ne v2, v3, :cond_130

    goto :goto_132

    :cond_130
    const/4 v2, 0x0

    goto :goto_133

    :cond_132
    :goto_132
    const/4 v2, 0x1

    :goto_133
    iget-object v3, p0, Landroidx/mediarouter/app/f;->p:Landroid/widget/ImageButton;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const-wide/16 v6, 0x0

    if-eqz v2, :cond_14f

    iget-object v4, p0, Landroidx/mediarouter/app/f;->T:Landroid/support/v4/media/session/PlaybackStateCompat;

    iget-wide v8, v4, Landroid/support/v4/media/session/PlaybackStateCompat;->e:J

    const-wide/16 v10, 0x202

    and-long/2addr v8, v10

    cmp-long v4, v8, v6

    if-eqz v4, :cond_14f

    const v2, 0x7f04043d

    const v4, 0x7f13034d

    goto :goto_17a

    :cond_14f
    if-eqz v2, :cond_163

    iget-object v4, p0, Landroidx/mediarouter/app/f;->T:Landroid/support/v4/media/session/PlaybackStateCompat;

    iget-wide v8, v4, Landroid/support/v4/media/session/PlaybackStateCompat;->e:J

    const-wide/16 v10, 0x1

    and-long/2addr v8, v10

    cmp-long v4, v8, v6

    if-eqz v4, :cond_163

    const v2, 0x7f040441

    const v4, 0x7f13034f

    goto :goto_17a

    :cond_163
    if-nez v2, :cond_177

    iget-object v2, p0, Landroidx/mediarouter/app/f;->T:Landroid/support/v4/media/session/PlaybackStateCompat;

    iget-wide v8, v2, Landroid/support/v4/media/session/PlaybackStateCompat;->e:J

    const-wide/16 v10, 0x204

    and-long/2addr v8, v10

    cmp-long v2, v8, v6

    if-eqz v2, :cond_177

    const v2, 0x7f04043e

    const v4, 0x7f13034e

    goto :goto_17a

    :cond_177
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    :goto_17a
    iget-object v6, p0, Landroidx/mediarouter/app/f;->p:Landroid/widget/ImageButton;

    if-eqz v1, :cond_17f

    goto :goto_181

    :cond_17f
    const/16 v0, 0x8

    :goto_181
    invoke-virtual {v6, v0}, Landroid/view/View;->setVisibility(I)V

    if-eqz v1, :cond_19c

    iget-object v0, p0, Landroidx/mediarouter/app/f;->p:Landroid/widget/ImageButton;

    invoke-static {v2, v3}, Landroidx/mediarouter/app/q;->g(ILandroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p0, Landroidx/mediarouter/app/f;->p:Landroid/widget/ImageButton;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_19c
    invoke-virtual {p0, p1}, Landroidx/mediarouter/app/f;->q(Z)V

    return-void

    :cond_1a0
    :goto_1a0
    invoke-virtual {p0}, Landroidx/appcompat/app/w;->dismiss()V

    return-void
.end method

.method public final o()V
    .registers 5

    iget-object v0, p0, Landroidx/mediarouter/app/f;->U:Landroid/support/v4/media/MediaDescriptionCompat;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move-object v2, v1

    goto :goto_9

    :cond_7
    iget-object v2, v0, Landroid/support/v4/media/MediaDescriptionCompat;->e:Landroid/graphics/Bitmap;

    :goto_9
    if-nez v0, :cond_c

    goto :goto_e

    :cond_c
    iget-object v1, v0, Landroid/support/v4/media/MediaDescriptionCompat;->f:Landroid/net/Uri;

    :goto_e
    iget-object v0, p0, Landroidx/mediarouter/app/f;->V:Landroidx/mediarouter/app/f$i;

    if-nez v0, :cond_15

    iget-object v3, p0, Landroidx/mediarouter/app/f;->W:Landroid/graphics/Bitmap;

    goto :goto_17

    :cond_15
    iget-object v3, v0, Landroidx/mediarouter/app/f$i;->a:Landroid/graphics/Bitmap;

    :goto_17
    if-nez v0, :cond_1c

    iget-object v0, p0, Landroidx/mediarouter/app/f;->X:Landroid/net/Uri;

    goto :goto_1e

    :cond_1c
    iget-object v0, v0, Landroidx/mediarouter/app/f$i;->b:Landroid/net/Uri;

    :goto_1e
    if-eq v3, v2, :cond_21

    goto :goto_31

    :cond_21
    if-nez v3, :cond_46

    if-eqz v0, :cond_2c

    invoke-virtual {v0, v1}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2c

    goto :goto_46

    :cond_2c
    if-nez v0, :cond_31

    if-nez v1, :cond_31

    goto :goto_46

    :cond_31
    :goto_31
    iget-object v0, p0, Landroidx/mediarouter/app/f;->V:Landroidx/mediarouter/app/f$i;

    if-eqz v0, :cond_39

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->cancel(Z)Z

    :cond_39
    new-instance v0, Landroidx/mediarouter/app/f$i;

    invoke-direct {v0, p0}, Landroidx/mediarouter/app/f$i;-><init>(Landroidx/mediarouter/app/f;)V

    iput-object v0, p0, Landroidx/mediarouter/app/f;->V:Landroidx/mediarouter/app/f$i;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_46
    :goto_46
    return-void
.end method

.method public final onAttachedToWindow()V
    .registers 5

    invoke-super {p0}, Landroid/app/Dialog;->onAttachedToWindow()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/mediarouter/app/f;->l:Z

    sget-object v0, Landroidx/mediarouter/media/v;->c:Landroidx/mediarouter/media/v;

    iget-object v1, p0, Landroidx/mediarouter/app/f;->h:Landroidx/mediarouter/app/f$k;

    const/4 v2, 0x2

    iget-object v3, p0, Landroidx/mediarouter/app/f;->g:Landroidx/mediarouter/media/w;

    invoke-virtual {v3, v0, v1, v2}, Landroidx/mediarouter/media/w;->a(Landroidx/mediarouter/media/v;Landroidx/mediarouter/media/w$a;I)V

    invoke-static {}, Landroidx/mediarouter/media/w;->d()Landroid/support/v4/media/session/MediaSessionCompat$Token;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/mediarouter/app/f;->m(Landroid/support/v4/media/session/MediaSessionCompat$Token;)V

    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .registers 11

    invoke-super {p0, p1}, Landroidx/appcompat/app/g;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const v0, 0x106000d

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    const p1, 0x7f0d013f

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/w;->setContentView(I)V

    const p1, 0x102001b

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    new-instance p1, Landroidx/mediarouter/app/f$h;

    invoke-direct {p1, p0}, Landroidx/mediarouter/app/f$h;-><init>(Landroidx/mediarouter/app/f;)V

    const v1, 0x7f0a0cbb

    invoke-virtual {p0, v1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    iput-object v1, p0, Landroidx/mediarouter/app/f;->r:Landroid/widget/FrameLayout;

    new-instance v2, Landroidx/mediarouter/app/f$b;

    invoke-direct {v2, p0}, Landroidx/mediarouter/app/f$b;-><init>(Landroidx/mediarouter/app/f;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0a0cba

    invoke-virtual {p0, v1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Landroidx/mediarouter/app/f;->s:Landroid/widget/LinearLayout;

    new-instance v2, Landroidx/mediarouter/app/f$c;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f040166

    iget-object v2, p0, Landroidx/mediarouter/app/f;->j:Landroid/content/Context;

    invoke-static {v1, v2}, Landroidx/mediarouter/app/q;->f(ILandroid/content/Context;)I

    move-result v3

    const v4, 0x1010031

    invoke-static {v4, v2}, Landroidx/mediarouter/app/q;->f(ILandroid/content/Context;)I

    move-result v4

    invoke-static {v3, v4}, Ll0/a;->d(II)D

    move-result-wide v4

    const-wide/high16 v6, 0x4008000000000000L    # 3.0

    cmpg-double v8, v4, v6

    if-gez v8, :cond_6b

    const v3, 0x7f040143

    invoke-static {v3, v2}, Landroidx/mediarouter/app/q;->f(ILandroid/content/Context;)I

    move-result v3

    :cond_6b
    const v4, 0x102001a

    invoke-virtual {p0, v4}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    iput-object v4, p0, Landroidx/mediarouter/app/f;->n:Landroid/widget/Button;

    const v5, 0x7f130349

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(I)V

    iget-object v4, p0, Landroidx/mediarouter/app/f;->n:Landroid/widget/Button;

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v4, p0, Landroidx/mediarouter/app/f;->n:Landroid/widget/Button;

    invoke-virtual {v4, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v4, 0x1020019

    invoke-virtual {p0, v4}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    iput-object v4, p0, Landroidx/mediarouter/app/f;->o:Landroid/widget/Button;

    const v5, 0x7f130350

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(I)V

    iget-object v4, p0, Landroidx/mediarouter/app/f;->o:Landroid/widget/Button;

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v3, p0, Landroidx/mediarouter/app/f;->o:Landroid/widget/Button;

    invoke-virtual {v3, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v3, 0x7f0a0cbf

    invoke-virtual {p0, v3}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, p0, Landroidx/mediarouter/app/f;->x:Landroid/widget/TextView;

    const v3, 0x7f0a0cb2

    invoke-virtual {p0, v3}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageButton;

    invoke-virtual {v3, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v3, 0x7f0a0cb8

    invoke-virtual {p0, v3}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout;

    const v3, 0x7f0a0cb9

    invoke-virtual {p0, v3}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout;

    iput-object v3, p0, Landroidx/mediarouter/app/f;->t:Landroid/widget/FrameLayout;

    new-instance v3, Landroidx/mediarouter/app/f$d;

    invoke-direct {v3, p0}, Landroidx/mediarouter/app/f$d;-><init>(Landroidx/mediarouter/app/f;)V

    const v4, 0x7f0a0c97

    invoke-virtual {p0, v4}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    iput-object v4, p0, Landroidx/mediarouter/app/f;->u:Landroid/widget/ImageView;

    invoke-virtual {v4, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v4, 0x7f0a0cb7

    invoke-virtual {p0, v4}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v3, 0x7f0a0cbe

    invoke-virtual {p0, v3}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    iput-object v3, p0, Landroidx/mediarouter/app/f;->z:Landroid/widget/LinearLayout;

    const v3, 0x7f0a0cb3

    invoke-virtual {p0, v3}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iput-object v3, p0, Landroidx/mediarouter/app/f;->C:Landroid/view/View;

    const v3, 0x7f0a0cc6

    invoke-virtual {p0, v3}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/RelativeLayout;

    iput-object v3, p0, Landroidx/mediarouter/app/f;->A:Landroid/widget/RelativeLayout;

    const v3, 0x7f0a0cb6

    invoke-virtual {p0, v3}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, p0, Landroidx/mediarouter/app/f;->v:Landroid/widget/TextView;

    const v3, 0x7f0a0cb5

    invoke-virtual {p0, v3}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, p0, Landroidx/mediarouter/app/f;->w:Landroid/widget/TextView;

    const v3, 0x7f0a0cb4

    invoke-virtual {p0, v3}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageButton;

    iput-object v3, p0, Landroidx/mediarouter/app/f;->p:Landroid/widget/ImageButton;

    invoke-virtual {v3, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0a0cc8

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Landroidx/mediarouter/app/f;->B:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    const p1, 0x7f0a0ccb

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/SeekBar;

    iput-object p1, p0, Landroidx/mediarouter/app/f;->J:Landroid/widget/SeekBar;

    iget-object v0, p0, Landroidx/mediarouter/app/f;->i:Landroidx/mediarouter/media/w$g;

    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    new-instance p1, Landroidx/mediarouter/app/f$l;

    invoke-direct {p1, p0}, Landroidx/mediarouter/app/f$l;-><init>(Landroidx/mediarouter/app/f;)V

    iput-object p1, p0, Landroidx/mediarouter/app/f;->K:Landroidx/mediarouter/app/f$l;

    iget-object v3, p0, Landroidx/mediarouter/app/f;->J:Landroid/widget/SeekBar;

    invoke-virtual {v3, p1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const p1, 0x7f0a0cc9

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/mediarouter/app/OverlayListView;

    iput-object p1, p0, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/f;->F:Ljava/util/ArrayList;

    new-instance p1, Landroidx/mediarouter/app/f$m;

    iget-object v3, p0, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Landroidx/mediarouter/app/f;->F:Ljava/util/ArrayList;

    invoke-direct {p1, p0, v3, v4}, Landroidx/mediarouter/app/f$m;-><init>(Landroidx/mediarouter/app/f;Landroid/content/Context;Ljava/util/ArrayList;)V

    iput-object p1, p0, Landroidx/mediarouter/app/f;->E:Landroidx/mediarouter/app/f$m;

    iget-object v3, p0, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    invoke-virtual {v3, p1}, Landroid/widget/AbsListView;->setAdapter(Landroid/widget/ListAdapter;)V

    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/f;->I:Ljava/util/HashSet;

    iget-object p1, p0, Landroidx/mediarouter/app/f;->z:Landroid/widget/LinearLayout;

    iget-object v3, p0, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    invoke-virtual {v0}, Landroidx/mediarouter/media/w$g;->d()Z

    move-result v4

    invoke-static {v1, v2}, Landroidx/mediarouter/app/q;->f(ILandroid/content/Context;)I

    move-result v1

    const v5, 0x7f040168

    invoke-static {v5, v2}, Landroidx/mediarouter/app/q;->f(ILandroid/content/Context;)I

    move-result v5

    if-eqz v4, :cond_1a3

    invoke-static {v2}, Landroidx/mediarouter/app/q;->b(Landroid/content/Context;)I

    move-result v4

    const/high16 v6, -0x22000000

    if-ne v4, v6, :cond_1a3

    const/4 v4, -0x1

    move v5, v1

    const/4 v1, -0x1

    :cond_1a3
    invoke-virtual {p1, v1}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-virtual {v3, v5}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Landroidx/mediarouter/app/f;->J:Landroid/widget/SeekBar;

    check-cast p1, Landroidx/mediarouter/app/MediaRouteVolumeSlider;

    iget-object v1, p0, Landroidx/mediarouter/app/f;->z:Landroid/widget/LinearLayout;

    invoke-static {v2}, Landroidx/mediarouter/app/q;->b(Landroid/content/Context;)I

    move-result v3

    invoke-static {v3}, Landroid/graphics/Color;->alpha(I)I

    move-result v4

    const/16 v5, 0xff

    if-eq v4, v5, :cond_1d7

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v3, v1}, Ll0/a;->g(II)I

    move-result v3

    :cond_1d7
    invoke-virtual {p1, v3, v3}, Landroidx/mediarouter/app/MediaRouteVolumeSlider;->a(II)V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/f;->Q:Ljava/util/HashMap;

    iget-object v1, p0, Landroidx/mediarouter/app/f;->J:Landroid/widget/SeekBar;

    invoke-virtual {p1, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const p1, 0x7f0a0cbc

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/mediarouter/app/MediaRouteExpandCollapseButton;

    iput-object p1, p0, Landroidx/mediarouter/app/f;->q:Landroidx/mediarouter/app/MediaRouteExpandCollapseButton;

    new-instance v0, Landroidx/mediarouter/app/f$e;

    invoke-direct {v0, p0}, Landroidx/mediarouter/app/f$e;-><init>(Landroidx/mediarouter/app/f;)V

    iput-object v0, p1, Landroidx/mediarouter/app/MediaRouteExpandCollapseButton;->i:Landroid/view/View$OnClickListener;

    iget-boolean p1, p0, Landroidx/mediarouter/app/f;->d0:Z

    if-eqz p1, :cond_1ff

    iget-object p1, p0, Landroidx/mediarouter/app/f;->k0:Landroid/view/animation/Interpolator;

    goto :goto_201

    :cond_1ff
    iget-object p1, p0, Landroidx/mediarouter/app/f;->l0:Landroid/view/animation/Interpolator;

    :goto_201
    iput-object p1, p0, Landroidx/mediarouter/app/f;->j0:Landroid/view/animation/Interpolator;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0b0037

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    iput p1, p0, Landroidx/mediarouter/app/f;->g0:I

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0b0038

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    iput p1, p0, Landroidx/mediarouter/app/f;->h0:I

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0b0039

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    iput p1, p0, Landroidx/mediarouter/app/f;->i0:I

    const/4 p1, 0x1

    iput-boolean p1, p0, Landroidx/mediarouter/app/f;->k:Z

    invoke-virtual {p0}, Landroidx/mediarouter/app/f;->p()V

    return-void
.end method

.method public final onDetachedFromWindow()V
    .registers 3

    iget-object v0, p0, Landroidx/mediarouter/app/f;->g:Landroidx/mediarouter/media/w;

    iget-object v1, p0, Landroidx/mediarouter/app/f;->h:Landroidx/mediarouter/app/f$k;

    invoke-virtual {v0, v1}, Landroidx/mediarouter/media/w;->g(Landroidx/mediarouter/media/w$a;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/mediarouter/app/f;->m(Landroid/support/v4/media/session/MediaSessionCompat$Token;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/mediarouter/app/f;->l:Z

    invoke-super {p0}, Landroid/app/Dialog;->onDetachedFromWindow()V

    return-void
.end method

.method public final onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 5

    const/16 v0, 0x19

    if-eq p1, v0, :cond_e

    const/16 v1, 0x18

    if-ne p1, v1, :cond_9

    goto :goto_e

    :cond_9
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/g;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :cond_e
    :goto_e
    const/4 p2, 0x1

    if-ne p1, v0, :cond_13

    const/4 p1, -0x1

    goto :goto_14

    :cond_13
    const/4 p1, 0x1

    :goto_14
    iget-object v0, p0, Landroidx/mediarouter/app/f;->i:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v0, p1}, Landroidx/mediarouter/media/w$g;->j(I)V

    return p2
.end method

.method public final onKeyUp(ILandroid/view/KeyEvent;)Z
    .registers 4

    const/16 v0, 0x19

    if-eq p1, v0, :cond_e

    const/16 v0, 0x18

    if-ne p1, v0, :cond_9

    goto :goto_e

    :cond_9
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/g;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :cond_e
    :goto_e
    const/4 p1, 0x1

    return p1
.end method

.method public final p()V
    .registers 5

    iget-object v0, p0, Landroidx/mediarouter/app/f;->j:Landroid/content/Context;

    invoke-static {v0}, Landroidx/mediarouter/app/k;->a(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    const/4 v3, -0x2

    invoke-virtual {v2, v1, v3}, Landroid/view/Window;->setLayout(II)V

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getPaddingLeft()I

    move-result v3

    sub-int/2addr v1, v3

    invoke-virtual {v2}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    iput v1, p0, Landroidx/mediarouter/app/f;->m:I

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07045d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Landroidx/mediarouter/app/f;->M:I

    const v1, 0x7f07045c

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Landroidx/mediarouter/app/f;->N:I

    const v1, 0x7f07045e

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Landroidx/mediarouter/app/f;->O:I

    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/mediarouter/app/f;->W:Landroid/graphics/Bitmap;

    iput-object v0, p0, Landroidx/mediarouter/app/f;->X:Landroid/net/Uri;

    invoke-virtual {p0}, Landroidx/mediarouter/app/f;->o()V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/mediarouter/app/f;->n(Z)V

    return-void
.end method

.method public final q(Z)V
    .registers 4

    iget-object v0, p0, Landroidx/mediarouter/app/f;->t:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    iget-object v0, p0, Landroidx/mediarouter/app/f;->t:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Landroidx/mediarouter/app/f$f;

    invoke-direct {v1, p0, p1}, Landroidx/mediarouter/app/f$f;-><init>(Landroidx/mediarouter/app/f;Z)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method public final r(Z)V
    .registers 6

    iget-object v0, p0, Landroidx/mediarouter/app/f;->C:Landroid/view/View;

    iget-object v1, p0, Landroidx/mediarouter/app/f;->B:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    const/4 v2, 0x0

    const/16 v3, 0x8

    if-nez v1, :cond_11

    if-eqz p1, :cond_11

    const/4 v1, 0x0

    goto :goto_13

    :cond_11
    const/16 v1, 0x8

    :goto_13
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Landroidx/mediarouter/app/f;->z:Landroid/widget/LinearLayout;

    iget-object v1, p0, Landroidx/mediarouter/app/f;->B:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-ne v1, v3, :cond_24

    if-nez p1, :cond_24

    const/16 v2, 0x8

    :cond_24
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

###### Class androidx.mediarouter.app.f.a (androidx.mediarouter.app.f$a)
.class public final Landroidx/mediarouter/app/f$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/app/f;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/f;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/f$a;->a:Landroidx/mediarouter/app/f;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    const/4 v0, 0x1

    iget-object v1, p0, Landroidx/mediarouter/app/f$a;->a:Landroidx/mediarouter/app/f;

    invoke-virtual {v1, v0}, Landroidx/mediarouter/app/f;->h(Z)V

    iget-object v0, v1, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    iget-object v0, v1, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v2, Landroidx/mediarouter/app/d;

    invoke-direct {v2, v1}, Landroidx/mediarouter/app/d;-><init>(Landroidx/mediarouter/app/f;)V

    invoke-virtual {v0, v2}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

###### Class androidx.mediarouter.app.f.b (androidx.mediarouter.app.f$b)
.class public final Landroidx/mediarouter/app/f$b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/app/f;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/f;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/f$b;->a:Landroidx/mediarouter/app/f;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 2

    iget-object p1, p0, Landroidx/mediarouter/app/f$b;->a:Landroidx/mediarouter/app/f;

    invoke-virtual {p1}, Landroidx/appcompat/app/w;->dismiss()V

    return-void
.end method

###### Class androidx.mediarouter.app.f.c (androidx.mediarouter.app.f$c)
.class public final Landroidx/mediarouter/app/f$c;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 2

    return-void
.end method

###### Class androidx.mediarouter.app.f.d (androidx.mediarouter.app.f$d)
.class public final Landroidx/mediarouter/app/f$d;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/app/f;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/f;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/f$d;->a:Landroidx/mediarouter/app/f;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, Landroidx/mediarouter/app/f$d;->a:Landroidx/mediarouter/app/f;

    iget-object v0, p1, Landroidx/mediarouter/app/f;->R:Landroid/support/v4/media/session/MediaControllerCompat;

    if-eqz v0, :cond_2d

    iget-object v0, v0, Landroid/support/v4/media/session/MediaControllerCompat;->a:Landroid/support/v4/media/session/MediaControllerCompat$MediaControllerImplApi21;

    iget-object v0, v0, Landroid/support/v4/media/session/MediaControllerCompat$MediaControllerImplApi21;->a:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getSessionActivity()Landroid/app/PendingIntent;

    move-result-object v0

    if-eqz v0, :cond_2d

    :try_start_10
    invoke-virtual {v0}, Landroid/app/PendingIntent;->send()V

    invoke-virtual {p1}, Landroidx/appcompat/app/w;->dismiss()V
    :try_end_16
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_10 .. :try_end_16} :catch_17

    return-void

    :catch_17
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " was not sent, it had been canceled."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MediaRouteCtrlDialog"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2d
    return-void
.end method

###### Class androidx.mediarouter.app.f.e (androidx.mediarouter.app.f$e)
.class public final Landroidx/mediarouter/app/f$e;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/app/f;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/f;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/f$e;->a:Landroidx/mediarouter/app/f;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget-object p1, p0, Landroidx/mediarouter/app/f$e;->a:Landroidx/mediarouter/app/f;

    iget-boolean v0, p1, Landroidx/mediarouter/app/f;->d0:Z

    xor-int/lit8 v1, v0, 0x1

    iput-boolean v1, p1, Landroidx/mediarouter/app/f;->d0:Z

    if-nez v0, :cond_10

    iget-object v0, p1, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_10
    iget-boolean v0, p1, Landroidx/mediarouter/app/f;->d0:Z

    if-eqz v0, :cond_17

    iget-object v0, p1, Landroidx/mediarouter/app/f;->k0:Landroid/view/animation/Interpolator;

    goto :goto_19

    :cond_17
    iget-object v0, p1, Landroidx/mediarouter/app/f;->l0:Landroid/view/animation/Interpolator;

    :goto_19
    iput-object v0, p1, Landroidx/mediarouter/app/f;->j0:Landroid/view/animation/Interpolator;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroidx/mediarouter/app/f;->q(Z)V

    return-void
.end method

###### Class androidx.mediarouter.app.f.ViewTreeObserverOnGlobalLayoutListenerC0028f (androidx.mediarouter.app.f$f)
.class public final Landroidx/mediarouter/app/f$f;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:Landroidx/mediarouter/app/f;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/f;Z)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/f$f;->b:Landroidx/mediarouter/app/f;

    iput-boolean p2, p0, Landroidx/mediarouter/app/f$f;->a:Z

    return-void
.end method


# virtual methods
.method public final onGlobalLayout()V
    .registers 17

    move-object/from16 v0, p0

    iget-object v1, v0, Landroidx/mediarouter/app/f$f;->b:Landroidx/mediarouter/app/f;

    iget-object v2, v1, Landroidx/mediarouter/app/f;->t:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/ViewTreeObserver;->removeGlobalOnLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    iget-boolean v2, v1, Landroidx/mediarouter/app/f;->e0:Z

    const/4 v3, 0x1

    if-eqz v2, :cond_15

    iput-boolean v3, v1, Landroidx/mediarouter/app/f;->f0:Z

    return-void

    :cond_15
    iget-object v2, v1, Landroidx/mediarouter/app/f;->i:Landroidx/mediarouter/media/w$g;

    iget-object v4, v1, Landroidx/mediarouter/app/f;->z:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    iget v4, v4, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v5, v1, Landroidx/mediarouter/app/f;->z:Landroid/widget/LinearLayout;

    const/4 v6, -0x1

    invoke-static {v6, v5}, Landroidx/mediarouter/app/f;->l(ILandroid/view/View;)V

    invoke-virtual {v1}, Landroidx/mediarouter/app/f;->g()Z

    move-result v5

    invoke-virtual {v1, v5}, Landroidx/mediarouter/app/f;->r(Z)V

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v5

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v6

    iget v6, v6, Landroid/view/WindowManager$LayoutParams;->width:I

    const/high16 v7, 0x40000000    # 2.0f

    invoke-static {v6, v7}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v5, v6, v7}, Landroid/view/View;->measure(II)V

    iget-object v6, v1, Landroidx/mediarouter/app/f;->z:Landroid/widget/LinearLayout;

    invoke-static {v4, v6}, Landroidx/mediarouter/app/f;->l(ILandroid/view/View;)V

    iget-object v4, v1, Landroidx/mediarouter/app/f;->u:Landroid/widget/ImageView;

    invoke-virtual {v4}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    instance-of v4, v4, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v4, :cond_86

    iget-object v4, v1, Landroidx/mediarouter/app/f;->u:Landroid/widget/ImageView;

    invoke-virtual {v4}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    check-cast v4, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v4}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v4

    if-eqz v4, :cond_86

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    invoke-virtual {v1, v6, v8}, Landroidx/mediarouter/app/f;->j(II)I

    move-result v6

    iget-object v8, v1, Landroidx/mediarouter/app/f;->u:Landroid/widget/ImageView;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    if-lt v9, v4, :cond_80

    sget-object v4, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    goto :goto_82

    :cond_80
    sget-object v4, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    :goto_82
    invoke-virtual {v8, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    goto :goto_87

    :cond_86
    const/4 v6, 0x0

    :goto_87
    invoke-virtual {v1}, Landroidx/mediarouter/app/f;->g()Z

    move-result v4

    invoke-virtual {v1, v4}, Landroidx/mediarouter/app/f;->k(Z)I

    move-result v4

    iget-object v8, v1, Landroidx/mediarouter/app/f;->F:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    invoke-virtual {v2}, Landroidx/mediarouter/media/w$g;->d()Z

    move-result v9

    if-eqz v9, :cond_aa

    iget v9, v1, Landroidx/mediarouter/app/f;->N:I

    iget-object v10, v2, Landroidx/mediarouter/media/w$g;->u:Ljava/util/ArrayList;

    invoke-static {v10}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    mul-int v10, v10, v9

    goto :goto_ab

    :cond_aa
    const/4 v10, 0x0

    :goto_ab
    if-lez v8, :cond_b0

    iget v8, v1, Landroidx/mediarouter/app/f;->P:I

    add-int/2addr v10, v8

    :cond_b0
    iget v8, v1, Landroidx/mediarouter/app/f;->O:I

    invoke-static {v10, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    iget-boolean v9, v1, Landroidx/mediarouter/app/f;->d0:Z

    if-eqz v9, :cond_bb

    goto :goto_bc

    :cond_bb
    const/4 v8, 0x0

    :goto_bc
    invoke-static {v6, v8}, Ljava/lang/Math;->max(II)I

    move-result v9

    add-int/2addr v9, v4

    new-instance v10, Landroid/graphics/Rect;

    invoke-direct {v10}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v5, v10}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    iget-object v5, v1, Landroidx/mediarouter/app/f;->s:Landroid/widget/LinearLayout;

    invoke-virtual {v5}, Landroid/view/View;->getMeasuredHeight()I

    move-result v5

    iget-object v11, v1, Landroidx/mediarouter/app/f;->t:Landroid/widget/FrameLayout;

    invoke-virtual {v11}, Landroid/view/View;->getMeasuredHeight()I

    move-result v11

    sub-int/2addr v5, v11

    invoke-virtual {v10}, Landroid/graphics/Rect;->height()I

    move-result v11

    sub-int/2addr v11, v5

    const/16 v5, 0x8

    if-lez v6, :cond_ec

    if-gt v9, v11, :cond_ec

    iget-object v4, v1, Landroidx/mediarouter/app/f;->u:Landroid/widget/ImageView;

    invoke-virtual {v4, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v4, v1, Landroidx/mediarouter/app/f;->u:Landroid/widget/ImageView;

    invoke-static {v6, v4}, Landroidx/mediarouter/app/f;->l(ILandroid/view/View;)V

    goto :goto_10b

    :cond_ec
    iget-object v6, v1, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    iget v6, v6, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v9, v1, Landroidx/mediarouter/app/f;->z:Landroid/widget/LinearLayout;

    invoke-virtual {v9}, Landroid/view/View;->getMeasuredHeight()I

    move-result v9

    add-int/2addr v9, v6

    iget-object v6, v1, Landroidx/mediarouter/app/f;->t:Landroid/widget/FrameLayout;

    invoke-virtual {v6}, Landroid/view/View;->getMeasuredHeight()I

    move-result v6

    if-lt v9, v6, :cond_108

    iget-object v6, v1, Landroidx/mediarouter/app/f;->u:Landroid/widget/ImageView;

    invoke-virtual {v6, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_108
    add-int v9, v8, v4

    const/4 v6, 0x0

    :goto_10b
    invoke-virtual {v1}, Landroidx/mediarouter/app/f;->g()Z

    move-result v4

    if-eqz v4, :cond_119

    if-gt v9, v11, :cond_119

    iget-object v4, v1, Landroidx/mediarouter/app/f;->A:Landroid/widget/RelativeLayout;

    invoke-virtual {v4, v7}, Landroid/view/View;->setVisibility(I)V

    goto :goto_11e

    :cond_119
    iget-object v4, v1, Landroidx/mediarouter/app/f;->A:Landroid/widget/RelativeLayout;

    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    :goto_11e
    iget-object v4, v1, Landroidx/mediarouter/app/f;->A:Landroid/widget/RelativeLayout;

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_128

    const/4 v4, 0x1

    goto :goto_129

    :cond_128
    const/4 v4, 0x0

    :goto_129
    invoke-virtual {v1, v4}, Landroidx/mediarouter/app/f;->r(Z)V

    iget-object v4, v1, Landroidx/mediarouter/app/f;->A:Landroid/widget/RelativeLayout;

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_136

    const/4 v4, 0x1

    goto :goto_137

    :cond_136
    const/4 v4, 0x0

    :goto_137
    invoke-virtual {v1, v4}, Landroidx/mediarouter/app/f;->k(Z)I

    move-result v4

    invoke-static {v6, v8}, Ljava/lang/Math;->max(II)I

    move-result v5

    add-int/2addr v5, v4

    if-le v5, v11, :cond_145

    sub-int/2addr v5, v11

    sub-int/2addr v8, v5

    goto :goto_146

    :cond_145
    move v11, v5

    :goto_146
    iget-object v5, v1, Landroidx/mediarouter/app/f;->z:Landroid/widget/LinearLayout;

    invoke-virtual {v5}, Landroid/view/View;->clearAnimation()V

    iget-object v5, v1, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    invoke-virtual {v5}, Landroid/view/View;->clearAnimation()V

    iget-object v5, v1, Landroidx/mediarouter/app/f;->t:Landroid/widget/FrameLayout;

    invoke-virtual {v5}, Landroid/view/View;->clearAnimation()V

    iget-boolean v5, v0, Landroidx/mediarouter/app/f$f;->a:Z

    if-eqz v5, :cond_169

    iget-object v6, v1, Landroidx/mediarouter/app/f;->z:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v4, v6}, Landroidx/mediarouter/app/f;->f(ILandroid/view/View;)V

    iget-object v4, v1, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    invoke-virtual {v1, v8, v4}, Landroidx/mediarouter/app/f;->f(ILandroid/view/View;)V

    iget-object v4, v1, Landroidx/mediarouter/app/f;->t:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v11, v4}, Landroidx/mediarouter/app/f;->f(ILandroid/view/View;)V

    goto :goto_178

    :cond_169
    iget-object v6, v1, Landroidx/mediarouter/app/f;->z:Landroid/widget/LinearLayout;

    invoke-static {v4, v6}, Landroidx/mediarouter/app/f;->l(ILandroid/view/View;)V

    iget-object v4, v1, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    invoke-static {v8, v4}, Landroidx/mediarouter/app/f;->l(ILandroid/view/View;)V

    iget-object v4, v1, Landroidx/mediarouter/app/f;->t:Landroid/widget/FrameLayout;

    invoke-static {v11, v4}, Landroidx/mediarouter/app/f;->l(ILandroid/view/View;)V

    :goto_178
    iget-object v4, v1, Landroidx/mediarouter/app/f;->r:Landroid/widget/FrameLayout;

    invoke-virtual {v10}, Landroid/graphics/Rect;->height()I

    move-result v6

    invoke-static {v6, v4}, Landroidx/mediarouter/app/f;->l(ILandroid/view/View;)V

    iget-object v2, v2, Landroidx/mediarouter/media/w$g;->u:Ljava/util/ArrayList;

    invoke-static {v2}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_198

    iget-object v2, v1, Landroidx/mediarouter/app/f;->F:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    iget-object v1, v1, Landroidx/mediarouter/app/f;->E:Landroidx/mediarouter/app/f$m;

    invoke-virtual {v1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    return-void

    :cond_198
    iget-object v4, v1, Landroidx/mediarouter/app/f;->F:Ljava/util/ArrayList;

    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6, v4}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v6, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1b0

    iget-object v1, v1, Landroidx/mediarouter/app/f;->E:Landroidx/mediarouter/app/f$m;

    invoke-virtual {v1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    return-void

    :cond_1b0
    if-eqz v5, :cond_1ec

    iget-object v6, v1, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    iget-object v8, v1, Landroidx/mediarouter/app/f;->E:Landroidx/mediarouter/app/f$m;

    new-instance v9, Ljava/util/HashMap;

    invoke-direct {v9}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {v6}, Landroid/widget/AdapterView;->getFirstVisiblePosition()I

    move-result v10

    const/4 v11, 0x0

    :goto_1c0
    invoke-virtual {v6}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v12

    if-ge v11, v12, :cond_1ed

    add-int v12, v10, v11

    invoke-virtual {v8, v12}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v6, v11}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v13

    new-instance v14, Landroid/graphics/Rect;

    invoke-virtual {v13}, Landroid/view/View;->getLeft()I

    move-result v15

    invoke-virtual {v13}, Landroid/view/View;->getTop()I

    move-result v4

    invoke-virtual {v13}, Landroid/view/View;->getRight()I

    move-result v3

    invoke-virtual {v13}, Landroid/view/View;->getBottom()I

    move-result v13

    invoke-direct {v14, v15, v4, v3, v13}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v9, v12, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v11, v11, 0x1

    const/4 v3, 0x1

    goto :goto_1c0

    :cond_1ec
    const/4 v9, 0x0

    :cond_1ed
    if-eqz v5, :cond_235

    iget-object v3, v1, Landroidx/mediarouter/app/f;->j:Landroid/content/Context;

    iget-object v4, v1, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    iget-object v6, v1, Landroidx/mediarouter/app/f;->E:Landroidx/mediarouter/app/f$m;

    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {v4}, Landroid/widget/AdapterView;->getFirstVisiblePosition()I

    move-result v10

    const/4 v11, 0x0

    :goto_1ff
    invoke-virtual {v4}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v12

    if-ge v11, v12, :cond_236

    add-int v12, v10, v11

    invoke-virtual {v6, v12}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v4, v11}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v13

    invoke-virtual {v13}, Landroid/view/View;->getWidth()I

    move-result v14

    invoke-virtual {v13}, Landroid/view/View;->getHeight()I

    move-result v15

    sget-object v7, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v14, v15, v7}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v7

    new-instance v14, Landroid/graphics/Canvas;

    invoke-direct {v14, v7}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v13, v14}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    new-instance v13, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v14

    invoke-direct {v13, v14, v7}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-virtual {v8, v12, v13}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v11, v11, 0x1

    const/4 v7, 0x0

    goto :goto_1ff

    :cond_235
    const/4 v8, 0x0

    :cond_236
    iget-object v3, v1, Landroidx/mediarouter/app/f;->F:Ljava/util/ArrayList;

    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v4, v3}, Ljava/util/AbstractCollection;->removeAll(Ljava/util/Collection;)Z

    iput-object v4, v1, Landroidx/mediarouter/app/f;->G:Ljava/util/HashSet;

    iget-object v3, v1, Landroidx/mediarouter/app/f;->F:Ljava/util/ArrayList;

    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4, v3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v4, v2}, Ljava/util/AbstractCollection;->removeAll(Ljava/util/Collection;)Z

    iput-object v4, v1, Landroidx/mediarouter/app/f;->H:Ljava/util/HashSet;

    iget-object v2, v1, Landroidx/mediarouter/app/f;->F:Ljava/util/ArrayList;

    iget-object v3, v1, Landroidx/mediarouter/app/f;->G:Ljava/util/HashSet;

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Ljava/util/ArrayList;->addAll(ILjava/util/Collection;)Z

    iget-object v2, v1, Landroidx/mediarouter/app/f;->F:Ljava/util/ArrayList;

    iget-object v3, v1, Landroidx/mediarouter/app/f;->H:Ljava/util/HashSet;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    iget-object v2, v1, Landroidx/mediarouter/app/f;->E:Landroidx/mediarouter/app/f$m;

    invoke-virtual {v2}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    if-eqz v5, :cond_294

    iget-boolean v2, v1, Landroidx/mediarouter/app/f;->d0:Z

    if-eqz v2, :cond_294

    iget-object v2, v1, Landroidx/mediarouter/app/f;->G:Ljava/util/HashSet;

    invoke-virtual {v2}, Ljava/util/HashSet;->size()I

    move-result v2

    iget-object v3, v1, Landroidx/mediarouter/app/f;->H:Ljava/util/HashSet;

    invoke-virtual {v3}, Ljava/util/HashSet;->size()I

    move-result v3

    add-int/2addr v3, v2

    if-lez v3, :cond_294

    iget-object v2, v1, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/view/View;->setEnabled(Z)V

    iget-object v2, v1, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    invoke-virtual {v2}, Landroid/view/View;->requestLayout()V

    const/4 v2, 0x1

    iput-boolean v2, v1, Landroidx/mediarouter/app/f;->e0:Z

    iget-object v2, v1, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    invoke-virtual {v2}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v2

    new-instance v3, Landroidx/mediarouter/app/g;

    invoke-direct {v3, v1, v9, v8}, Landroidx/mediarouter/app/g;-><init>(Landroidx/mediarouter/app/f;Ljava/util/HashMap;Ljava/util/HashMap;)V

    invoke-virtual {v2, v3}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void

    :cond_294
    const/4 v2, 0x0

    iput-object v2, v1, Landroidx/mediarouter/app/f;->G:Ljava/util/HashSet;

    iput-object v2, v1, Landroidx/mediarouter/app/f;->H:Ljava/util/HashSet;

    return-void
.end method

###### Class androidx.mediarouter.app.f.g (androidx.mediarouter.app.f$g)
.class public final Landroidx/mediarouter/app/f$g;
.super Landroid/view/animation/Animation;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:I

.field public final synthetic b:I

.field public final synthetic c:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;II)V
    .registers 4

    iput p2, p0, Landroidx/mediarouter/app/f$g;->a:I

    iput p3, p0, Landroidx/mediarouter/app/f$g;->b:I

    iput-object p1, p0, Landroidx/mediarouter/app/f$g;->c:Landroid/view/View;

    invoke-direct {p0}, Landroid/view/animation/Animation;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyTransformation(FLandroid/view/animation/Transformation;)V
    .registers 4

    iget p2, p0, Landroidx/mediarouter/app/f$g;->b:I

    iget v0, p0, Landroidx/mediarouter/app/f$g;->a:I

    sub-int p2, v0, p2

    int-to-float p2, p2

    mul-float p2, p2, p1

    float-to-int p1, p2

    sub-int/2addr v0, p1

    iget-object p1, p0, Landroidx/mediarouter/app/f$g;->c:Landroid/view/View;

    invoke-static {v0, p1}, Landroidx/mediarouter/app/f;->l(ILandroid/view/View;)V

    return-void
.end method

###### Class androidx.mediarouter.app.f.h (androidx.mediarouter.app.f$h)
.class public final Landroidx/mediarouter/app/f$h;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "h"
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/app/f;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/f;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/f$h;->a:Landroidx/mediarouter/app/f;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 13

    iget-object v0, p0, Landroidx/mediarouter/app/f$h;->a:Landroidx/mediarouter/app/f;

    iget-object v1, v0, Landroidx/mediarouter/app/f;->j:Landroid/content/Context;

    iget-object v2, v0, Landroidx/mediarouter/app/f;->m0:Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const/4 v3, 0x1

    const v4, 0x1020019

    if-eq p1, v4, :cond_b9

    const v5, 0x102001a

    if-ne p1, v5, :cond_17

    goto/16 :goto_b9

    :cond_17
    const v4, 0x7f0a0cb4

    if-ne p1, v4, :cond_b0

    iget-object p1, v0, Landroidx/mediarouter/app/f;->R:Landroid/support/v4/media/session/MediaControllerCompat;

    if-eqz p1, :cond_b8

    iget-object v0, v0, Landroidx/mediarouter/app/f;->T:Landroid/support/v4/media/session/PlaybackStateCompat;

    if-eqz v0, :cond_b8

    iget v4, v0, Landroid/support/v4/media/session/PlaybackStateCompat;->a:I

    const/4 v5, 0x3

    const/4 v6, 0x0

    if-ne v4, v5, :cond_2b

    goto :goto_2c

    :cond_2b
    const/4 v3, 0x0

    :goto_2c
    const-wide/16 v4, 0x0

    if-eqz v3, :cond_4a

    iget-wide v7, v0, Landroid/support/v4/media/session/PlaybackStateCompat;->e:J

    const-wide/16 v9, 0x202

    and-long/2addr v7, v9

    cmp-long v9, v7, v4

    if-eqz v9, :cond_4a

    iget-object p1, p1, Landroid/support/v4/media/session/MediaControllerCompat;->a:Landroid/support/v4/media/session/MediaControllerCompat$MediaControllerImplApi21;

    invoke-virtual {p1}, Landroid/support/v4/media/session/MediaControllerCompat$MediaControllerImplApi21;->a()Landroid/support/v4/media/session/MediaControllerCompat$c;

    move-result-object p1

    check-cast p1, Landroid/support/v4/media/session/MediaControllerCompat$d;

    iget-object p1, p1, Landroid/support/v4/media/session/MediaControllerCompat$d;->a:Landroid/media/session/MediaController$TransportControls;

    invoke-virtual {p1}, Landroid/media/session/MediaController$TransportControls;->pause()V

    const v6, 0x7f13034d

    goto :goto_81

    :cond_4a
    if-eqz v3, :cond_66

    iget-wide v7, v0, Landroid/support/v4/media/session/PlaybackStateCompat;->e:J

    const-wide/16 v9, 0x1

    and-long/2addr v7, v9

    cmp-long v9, v7, v4

    if-eqz v9, :cond_66

    iget-object p1, p1, Landroid/support/v4/media/session/MediaControllerCompat;->a:Landroid/support/v4/media/session/MediaControllerCompat$MediaControllerImplApi21;

    invoke-virtual {p1}, Landroid/support/v4/media/session/MediaControllerCompat$MediaControllerImplApi21;->a()Landroid/support/v4/media/session/MediaControllerCompat$c;

    move-result-object p1

    check-cast p1, Landroid/support/v4/media/session/MediaControllerCompat$d;

    iget-object p1, p1, Landroid/support/v4/media/session/MediaControllerCompat$d;->a:Landroid/media/session/MediaController$TransportControls;

    invoke-virtual {p1}, Landroid/media/session/MediaController$TransportControls;->stop()V

    const v6, 0x7f13034f

    goto :goto_81

    :cond_66
    if-nez v3, :cond_81

    iget-wide v7, v0, Landroid/support/v4/media/session/PlaybackStateCompat;->e:J

    const-wide/16 v9, 0x204

    and-long/2addr v7, v9

    cmp-long v0, v7, v4

    if-eqz v0, :cond_81

    iget-object p1, p1, Landroid/support/v4/media/session/MediaControllerCompat;->a:Landroid/support/v4/media/session/MediaControllerCompat$MediaControllerImplApi21;

    invoke-virtual {p1}, Landroid/support/v4/media/session/MediaControllerCompat$MediaControllerImplApi21;->a()Landroid/support/v4/media/session/MediaControllerCompat$c;

    move-result-object p1

    check-cast p1, Landroid/support/v4/media/session/MediaControllerCompat$d;

    iget-object p1, p1, Landroid/support/v4/media/session/MediaControllerCompat$d;->a:Landroid/media/session/MediaController$TransportControls;

    invoke-virtual {p1}, Landroid/media/session/MediaController$TransportControls;->play()V

    const v6, 0x7f13034e

    :cond_81
    :goto_81
    if-eqz v2, :cond_b8

    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_b8

    if-eqz v6, :cond_b8

    const/16 p1, 0x4000

    invoke-static {p1}, Landroid/view/accessibility/AccessibilityEvent;->obtain(I)Landroid/view/accessibility/AccessibilityEvent;

    move-result-object p1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityEvent;->setPackageName(Ljava/lang/CharSequence;)V

    const-class v0, Landroidx/mediarouter/app/f$h;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityRecord;->setClassName(Ljava/lang/CharSequence;)V

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityRecord;->getText()Ljava/util/List;

    move-result-object v0

    invoke-virtual {v1, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v2, p1}, Landroid/view/accessibility/AccessibilityManager;->sendAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V

    return-void

    :cond_b0
    const v1, 0x7f0a0cb2

    if-ne p1, v1, :cond_b8

    invoke-virtual {v0}, Landroidx/appcompat/app/w;->dismiss()V

    :cond_b8
    return-void

    :cond_b9
    :goto_b9
    iget-object v1, v0, Landroidx/mediarouter/app/f;->i:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v1}, Landroidx/mediarouter/media/w$g;->f()Z

    move-result v1

    if-eqz v1, :cond_cc

    iget-object v1, v0, Landroidx/mediarouter/app/f;->g:Landroidx/mediarouter/media/w;

    if-ne p1, v4, :cond_c6

    const/4 v3, 0x2

    :cond_c6
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Landroidx/mediarouter/media/w;->h(I)V

    :cond_cc
    invoke-virtual {v0}, Landroidx/appcompat/app/w;->dismiss()V

    return-void
.end method

###### Class androidx.mediarouter.app.f.i (androidx.mediarouter.app.f$i)
.class public final Landroidx/mediarouter/app/f$i;
.super Landroid/os/AsyncTask;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "i"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field public final a:Landroid/graphics/Bitmap;

.field public final b:Landroid/net/Uri;

.field public c:I

.field public d:J

.field public final synthetic e:Landroidx/mediarouter/app/f;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/f;)V
    .registers 5

    iput-object p1, p0, Landroidx/mediarouter/app/f$i;->e:Landroidx/mediarouter/app/f;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    iget-object v0, p1, Landroidx/mediarouter/app/f;->U:Landroid/support/v4/media/MediaDescriptionCompat;

    const/4 v1, 0x0

    if-nez v0, :cond_c

    move-object v0, v1

    goto :goto_e

    :cond_c
    iget-object v0, v0, Landroid/support/v4/media/MediaDescriptionCompat;->e:Landroid/graphics/Bitmap;

    :goto_e
    if-eqz v0, :cond_1e

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-eqz v2, :cond_1e

    const-string v0, "MediaRouteCtrlDialog"

    const-string v2, "Can\'t fetch the given art bitmap because it\'s already recycled."

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-object v0, v1

    :cond_1e
    iput-object v0, p0, Landroidx/mediarouter/app/f$i;->a:Landroid/graphics/Bitmap;

    iget-object p1, p1, Landroidx/mediarouter/app/f;->U:Landroid/support/v4/media/MediaDescriptionCompat;

    if-nez p1, :cond_25

    goto :goto_27

    :cond_25
    iget-object v1, p1, Landroid/support/v4/media/MediaDescriptionCompat;->f:Landroid/net/Uri;

    :goto_27
    iput-object v1, p0, Landroidx/mediarouter/app/f$i;->b:Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method public final a(Landroid/net/Uri;)Ljava/io/BufferedInputStream;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.resource"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3b

    const-string v1, "content"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3b

    const-string v1, "file"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    goto :goto_3b

    :cond_21
    new-instance v0, Ljava/net/URL;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    sget v0, Landroidx/mediarouter/app/f;->o0:I

    invoke-virtual {p1, v0}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    invoke-virtual {p1, v0}, Ljava/net/URLConnection;->setReadTimeout(I)V

    invoke-virtual {p1}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    goto :goto_47

    :cond_3b
    :goto_3b
    iget-object v0, p0, Landroidx/mediarouter/app/f$i;->e:Landroidx/mediarouter/app/f;

    iget-object v0, v0, Landroidx/mediarouter/app/f;->j:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    :goto_47
    if-nez p1, :cond_4b

    const/4 p1, 0x0

    return-object p1

    :cond_4b
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-direct {v0, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    return-object v0
.end method

.method public final doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    check-cast p1, [Ljava/lang/Void;

    const-string p1, "Unable to open: "

    const/4 v0, 0x0

    const/4 v1, 0x1

    const-string v2, "MediaRouteCtrlDialog"

    const/4 v3, 0x0

    iget-object v4, p0, Landroidx/mediarouter/app/f$i;->a:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_f

    goto/16 :goto_b6

    :cond_f
    iget-object v4, p0, Landroidx/mediarouter/app/f$i;->b:Landroid/net/Uri;

    if-eqz v4, :cond_b5

    :try_start_13
    invoke-virtual {p0, v4}, Landroidx/mediarouter/app/f$i;->a(Landroid/net/Uri;)Ljava/io/BufferedInputStream;

    move-result-object v5
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_17} :catch_96
    .catchall {:try_start_13 .. :try_end_17} :catchall_94

    if-nez v5, :cond_34

    :try_start_19
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_28
    .catch Ljava/io/IOException; {:try_start_19 .. :try_end_28} :catch_32
    .catchall {:try_start_19 .. :try_end_28} :catchall_2e

    if-eqz v5, :cond_2d

    :cond_2a
    :goto_2a
    :try_start_2a
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_2d
    .catch Ljava/io/IOException; {:try_start_2a .. :try_end_2d} :catch_103

    :cond_2d
    return-object v3

    :catchall_2e
    move-exception p1

    move-object v3, v5

    goto/16 :goto_af

    :catch_32
    move-exception v6

    goto :goto_98

    :cond_34
    :try_start_34
    new-instance v6, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v6}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iput-boolean v1, v6, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    invoke-static {v5, v3, v6}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    iget v7, v6, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-eqz v7, :cond_2a

    iget v7, v6, Landroid/graphics/BitmapFactory$Options;->outHeight:I
    :try_end_44
    .catch Ljava/io/IOException; {:try_start_34 .. :try_end_44} :catch_32
    .catchall {:try_start_34 .. :try_end_44} :catchall_2e

    if-nez v7, :cond_47

    goto :goto_2a

    :cond_47
    :try_start_47
    invoke-virtual {v5}, Ljava/io/InputStream;->reset()V
    :try_end_4a
    .catch Ljava/io/IOException; {:try_start_47 .. :try_end_4a} :catch_4b
    .catchall {:try_start_47 .. :try_end_4a} :catchall_2e

    goto :goto_6a

    :catch_4b
    :try_start_4b
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    invoke-virtual {p0, v4}, Landroidx/mediarouter/app/f$i;->a(Landroid/net/Uri;)Ljava/io/BufferedInputStream;

    move-result-object v5

    if-nez v5, :cond_6a

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_63
    .catch Ljava/io/IOException; {:try_start_4b .. :try_end_63} :catch_32
    .catchall {:try_start_4b .. :try_end_63} :catchall_2e

    if-eqz v5, :cond_103

    :goto_65
    :try_start_65
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_68
    .catch Ljava/io/IOException; {:try_start_65 .. :try_end_68} :catch_103

    goto/16 :goto_103

    :cond_6a
    :goto_6a
    :try_start_6a
    iput-boolean v0, v6, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    iget-object v7, p0, Landroidx/mediarouter/app/f$i;->e:Landroidx/mediarouter/app/f;

    iget v8, v6, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v9, v6, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-virtual {v7, v8, v9}, Landroidx/mediarouter/app/f;->j(II)I

    move-result v7

    iget v8, v6, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    div-int/2addr v8, v7

    invoke-static {v8}, Ljava/lang/Integer;->highestOneBit(I)I

    move-result v7

    invoke-static {v1, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    iput v7, v6, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    invoke-virtual {p0}, Landroid/os/AsyncTask;->isCancelled()Z

    move-result v7

    if-eqz v7, :cond_8a

    goto :goto_65

    :cond_8a
    invoke-static {v5, v3, v6}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v4
    :try_end_8e
    .catch Ljava/io/IOException; {:try_start_6a .. :try_end_8e} :catch_32
    .catchall {:try_start_6a .. :try_end_8e} :catchall_2e

    :try_start_8e
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_91
    .catch Ljava/io/IOException; {:try_start_8e .. :try_end_91} :catch_92

    goto :goto_b6

    :catch_92
    nop

    goto :goto_b6

    :catchall_94
    move-exception p1

    goto :goto_af

    :catch_96
    move-exception v6

    move-object v5, v3

    :goto_98
    :try_start_98
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_a7
    .catchall {:try_start_98 .. :try_end_a7} :catchall_2e

    if-eqz v5, :cond_b5

    :try_start_a9
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_ac
    .catch Ljava/io/IOException; {:try_start_a9 .. :try_end_ac} :catch_ad

    goto :goto_b5

    :catch_ad
    nop

    goto :goto_b5

    :goto_af
    if-eqz v3, :cond_b4

    :try_start_b1
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_b4
    .catch Ljava/io/IOException; {:try_start_b1 .. :try_end_b4} :catch_b4

    :catch_b4
    :cond_b4
    throw p1

    :cond_b5
    :goto_b5
    move-object v4, v3

    :goto_b6
    if-eqz v4, :cond_d0

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-eqz p1, :cond_d0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Can\'t use recycled bitmap: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_103

    :cond_d0
    if-eqz v4, :cond_102

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-ge p1, v2, :cond_102

    new-instance p1, Lr1/b$b;

    invoke-direct {p1, v4}, Lr1/b$b;-><init>(Landroid/graphics/Bitmap;)V

    iput v1, p1, Lr1/b$b;->c:I

    invoke-virtual {p1}, Lr1/b$b;->a()Lr1/b;

    move-result-object p1

    iget-object p1, p1, Lr1/b;->a:Ljava/util/List;

    invoke-static {p1}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_f4

    goto :goto_100

    :cond_f4
    invoke-static {p1}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lr1/b$d;

    iget v0, p1, Lr1/b$d;->d:I

    :goto_100
    iput v0, p0, Landroidx/mediarouter/app/f$i;->c:I

    :cond_102
    move-object v3, v4

    :catch_103
    :cond_103
    :goto_103
    return-object v3
.end method

.method public final onPostExecute(Ljava/lang/Object;)V
    .registers 8

    check-cast p1, Landroid/graphics/Bitmap;

    const/4 v0, 0x0

    iget-object v1, p0, Landroidx/mediarouter/app/f$i;->e:Landroidx/mediarouter/app/f;

    iput-object v0, v1, Landroidx/mediarouter/app/f;->V:Landroidx/mediarouter/app/f$i;

    iget-object v0, v1, Landroidx/mediarouter/app/f;->W:Landroid/graphics/Bitmap;

    iget-object v2, p0, Landroidx/mediarouter/app/f$i;->a:Landroid/graphics/Bitmap;

    invoke-static {v0, v2}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    iget-object v3, p0, Landroidx/mediarouter/app/f$i;->b:Landroid/net/Uri;

    if-eqz v0, :cond_1d

    iget-object v0, v1, Landroidx/mediarouter/app/f;->X:Landroid/net/Uri;

    invoke-static {v0, v3}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1c

    goto :goto_1d

    :cond_1c
    return-void

    :cond_1d
    :goto_1d
    iput-object v2, v1, Landroidx/mediarouter/app/f;->W:Landroid/graphics/Bitmap;

    iput-object p1, v1, Landroidx/mediarouter/app/f;->Z:Landroid/graphics/Bitmap;

    iput-object v3, v1, Landroidx/mediarouter/app/f;->X:Landroid/net/Uri;

    iget p1, p0, Landroidx/mediarouter/app/f$i;->c:I

    iput p1, v1, Landroidx/mediarouter/app/f;->a0:I

    const/4 p1, 0x1

    iput-boolean p1, v1, Landroidx/mediarouter/app/f;->Y:Z

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Landroidx/mediarouter/app/f$i;->d:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x78

    cmp-long v0, v2, v4

    if-lez v0, :cond_38

    goto :goto_39

    :cond_38
    const/4 p1, 0x0

    :goto_39
    invoke-virtual {v1, p1}, Landroidx/mediarouter/app/f;->n(Z)V

    return-void
.end method

.method public final onPreExecute()V
    .registers 4

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Landroidx/mediarouter/app/f$i;->d:J

    iget-object v0, p0, Landroidx/mediarouter/app/f$i;->e:Landroidx/mediarouter/app/f;

    const/4 v1, 0x0

    iput-boolean v1, v0, Landroidx/mediarouter/app/f;->Y:Z

    const/4 v2, 0x0

    iput-object v2, v0, Landroidx/mediarouter/app/f;->Z:Landroid/graphics/Bitmap;

    iput v1, v0, Landroidx/mediarouter/app/f;->a0:I

    return-void
.end method

###### Class androidx.mediarouter.app.f.j (androidx.mediarouter.app.f$j)
.class public final Landroidx/mediarouter/app/f$j;
.super Landroid/support/v4/media/session/MediaControllerCompat$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "j"
.end annotation


# instance fields
.field public final synthetic d:Landroidx/mediarouter/app/f;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/f;)V
    .registers 2

    iput-object p1, p0, Landroidx/mediarouter/app/f$j;->d:Landroidx/mediarouter/app/f;

    invoke-direct {p0}, Landroid/support/v4/media/session/MediaControllerCompat$a;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroid/support/v4/media/MediaMetadataCompat;)V
    .registers 3

    if-nez p1, :cond_4

    const/4 p1, 0x0

    goto :goto_8

    :cond_4
    invoke-virtual {p1}, Landroid/support/v4/media/MediaMetadataCompat;->a()Landroid/support/v4/media/MediaDescriptionCompat;

    move-result-object p1

    :goto_8
    iget-object v0, p0, Landroidx/mediarouter/app/f$j;->d:Landroidx/mediarouter/app/f;

    iput-object p1, v0, Landroidx/mediarouter/app/f;->U:Landroid/support/v4/media/MediaDescriptionCompat;

    invoke-virtual {v0}, Landroidx/mediarouter/app/f;->o()V

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroidx/mediarouter/app/f;->n(Z)V

    return-void
.end method

.method public final b(Landroid/support/v4/media/session/PlaybackStateCompat;)V
    .registers 3

    iget-object v0, p0, Landroidx/mediarouter/app/f$j;->d:Landroidx/mediarouter/app/f;

    iput-object p1, v0, Landroidx/mediarouter/app/f;->T:Landroid/support/v4/media/session/PlaybackStateCompat;

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroidx/mediarouter/app/f;->n(Z)V

    return-void
.end method

.method public final c()V
    .registers 4

    iget-object v0, p0, Landroidx/mediarouter/app/f$j;->d:Landroidx/mediarouter/app/f;

    iget-object v1, v0, Landroidx/mediarouter/app/f;->R:Landroid/support/v4/media/session/MediaControllerCompat;

    if-eqz v1, :cond_e

    iget-object v2, v0, Landroidx/mediarouter/app/f;->S:Landroidx/mediarouter/app/f$j;

    invoke-virtual {v1, v2}, Landroid/support/v4/media/session/MediaControllerCompat;->c(Landroid/support/v4/media/session/MediaControllerCompat$a;)V

    const/4 v1, 0x0

    iput-object v1, v0, Landroidx/mediarouter/app/f;->R:Landroid/support/v4/media/session/MediaControllerCompat;

    :cond_e
    return-void
.end method

###### Class androidx.mediarouter.app.f.k (androidx.mediarouter.app.f$k)
.class public final Landroidx/mediarouter/app/f$k;
.super Landroidx/mediarouter/media/w$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "k"
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/app/f;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/f;)V
    .registers 2

    iput-object p1, p0, Landroidx/mediarouter/app/f$k;->a:Landroidx/mediarouter/app/f;

    invoke-direct {p0}, Landroidx/mediarouter/media/w$a;-><init>()V

    return-void
.end method


# virtual methods
.method public final e(Landroidx/mediarouter/media/w;Landroidx/mediarouter/media/w$g;)V
    .registers 3

    iget-object p1, p0, Landroidx/mediarouter/app/f$k;->a:Landroidx/mediarouter/app/f;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroidx/mediarouter/app/f;->n(Z)V

    return-void
.end method

.method public final i()V
    .registers 3

    iget-object v0, p0, Landroidx/mediarouter/app/f$k;->a:Landroidx/mediarouter/app/f;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/mediarouter/app/f;->n(Z)V

    return-void
.end method

.method public final k(Landroidx/mediarouter/media/w$g;)V
    .registers 6

    iget-object v0, p0, Landroidx/mediarouter/app/f$k;->a:Landroidx/mediarouter/app/f;

    iget-object v1, v0, Landroidx/mediarouter/app/f;->Q:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/SeekBar;

    iget v2, p1, Landroidx/mediarouter/media/w$g;->o:I

    sget v3, Landroidx/mediarouter/app/f;->o0:I

    if-eqz v1, :cond_17

    iget-object v0, v0, Landroidx/mediarouter/app/f;->L:Landroidx/mediarouter/media/w$g;

    if-eq v0, p1, :cond_17

    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_17
    return-void
.end method

###### Class androidx.mediarouter.app.f.l (androidx.mediarouter.app.f$l)
.class public final Landroidx/mediarouter/app/f$l;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "l"
.end annotation


# instance fields
.field public final a:Landroidx/mediarouter/app/f$l$a;

.field public final synthetic b:Landroidx/mediarouter/app/f;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/f;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/f$l;->b:Landroidx/mediarouter/app/f;

    new-instance p1, Landroidx/mediarouter/app/f$l$a;

    invoke-direct {p1, p0}, Landroidx/mediarouter/app/f$l$a;-><init>(Landroidx/mediarouter/app/f$l;)V

    iput-object p1, p0, Landroidx/mediarouter/app/f$l;->a:Landroidx/mediarouter/app/f$l$a;

    return-void
.end method


# virtual methods
.method public final onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 4

    if-eqz p3, :cond_d

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/mediarouter/media/w$g;

    sget p3, Landroidx/mediarouter/app/f;->o0:I

    invoke-virtual {p1, p2}, Landroidx/mediarouter/media/w$g;->i(I)V

    :cond_d
    return-void
.end method

.method public final onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 5

    iget-object v0, p0, Landroidx/mediarouter/app/f$l;->b:Landroidx/mediarouter/app/f;

    iget-object v1, v0, Landroidx/mediarouter/app/f;->L:Landroidx/mediarouter/media/w$g;

    if-eqz v1, :cond_d

    iget-object v1, v0, Landroidx/mediarouter/app/f;->J:Landroid/widget/SeekBar;

    iget-object v2, p0, Landroidx/mediarouter/app/f$l;->a:Landroidx/mediarouter/app/f$l$a;

    invoke-virtual {v1, v2}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_d
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/mediarouter/media/w$g;

    iput-object p1, v0, Landroidx/mediarouter/app/f;->L:Landroidx/mediarouter/media/w$g;

    return-void
.end method

.method public final onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 5

    iget-object p1, p0, Landroidx/mediarouter/app/f$l;->b:Landroidx/mediarouter/app/f;

    iget-object p1, p1, Landroidx/mediarouter/app/f;->J:Landroid/widget/SeekBar;

    iget-object v0, p0, Landroidx/mediarouter/app/f$l;->a:Landroidx/mediarouter/app/f$l$a;

    const-wide/16 v1, 0x1f4

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

###### Class androidx.mediarouter.app.f.l.a (androidx.mediarouter.app.f$l$a)
.class public final Landroidx/mediarouter/app/f$l$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/mediarouter/app/f$l;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/f$l;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/f$l$a;->a:Landroidx/mediarouter/app/f$l;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Landroidx/mediarouter/app/f$l$a;->a:Landroidx/mediarouter/app/f$l;

    iget-object v0, v0, Landroidx/mediarouter/app/f$l;->b:Landroidx/mediarouter/app/f;

    iget-object v1, v0, Landroidx/mediarouter/app/f;->L:Landroidx/mediarouter/media/w$g;

    if-eqz v1, :cond_14

    const/4 v1, 0x0

    iput-object v1, v0, Landroidx/mediarouter/app/f;->L:Landroidx/mediarouter/media/w$g;

    iget-boolean v1, v0, Landroidx/mediarouter/app/f;->b0:Z

    if-eqz v1, :cond_14

    iget-boolean v1, v0, Landroidx/mediarouter/app/f;->c0:Z

    invoke-virtual {v0, v1}, Landroidx/mediarouter/app/f;->n(Z)V

    :cond_14
    return-void
.end method

###### Class androidx.mediarouter.app.f.m (androidx.mediarouter.app.f$m)
.class public final Landroidx/mediarouter/app/f$m;
.super Landroid/widget/ArrayAdapter;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "m"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Landroidx/mediarouter/media/w$g;",
        ">;"
    }
.end annotation


# instance fields
.field public final a:F

.field public final synthetic b:Landroidx/mediarouter/app/f;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/f;Landroid/content/Context;Ljava/util/ArrayList;)V
    .registers 4

    iput-object p1, p0, Landroidx/mediarouter/app/f$m;->b:Landroidx/mediarouter/app/f;

    const/4 p1, 0x0

    invoke-direct {p0, p2, p1, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    invoke-static {p2}, Landroidx/mediarouter/app/q;->c(Landroid/content/Context;)F

    move-result p1

    iput p1, p0, Landroidx/mediarouter/app/f$m;->a:F

    return-void
.end method


# virtual methods
.method public final getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 13

    const v0, 0x7f0a0cca

    const v1, 0x7f0a135b

    const/4 v2, 0x0

    iget-object v3, p0, Landroidx/mediarouter/app/f$m;->b:Landroidx/mediarouter/app/f;

    if-nez p2, :cond_1b

    invoke-virtual {p3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v4, 0x7f0d0140

    invoke-virtual {p2, v4, p3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    goto :goto_37

    :cond_1b
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout;

    iget v5, v3, Landroidx/mediarouter/app/f;->N:I

    invoke-static {v5, v4}, Landroidx/mediarouter/app/f;->l(ILandroid/view/View;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    iget v6, v3, Landroidx/mediarouter/app/f;->M:I

    iput v6, v5, Landroid/view/ViewGroup$LayoutParams;->width:I

    iput v6, v5, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v4, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :goto_37
    invoke-virtual {p0, p1}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/mediarouter/media/w$g;

    if-eqz p1, :cond_fa

    iget-boolean v4, p1, Landroidx/mediarouter/media/w$g;->g:Z

    const v5, 0x7f0a0cbf

    invoke-virtual {p2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object v6, p1, Landroidx/mediarouter/media/w$g;->d:Ljava/lang/String;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v5, 0x7f0a0ccb

    invoke-virtual {p2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroidx/mediarouter/app/MediaRouteVolumeSlider;

    invoke-virtual {p3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p3

    iget-object v6, v3, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    invoke-static {p3}, Landroidx/mediarouter/app/q;->b(Landroid/content/Context;)I

    move-result p3

    invoke-static {p3}, Landroid/graphics/Color;->alpha(I)I

    move-result v7

    const/16 v8, 0xff

    if-eq v7, v8, :cond_7b

    invoke-virtual {v6}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static {p3, v6}, Ll0/a;->g(II)I

    move-result p3

    :cond_7b
    invoke-virtual {v5, p3, p3}, Landroidx/mediarouter/app/MediaRouteVolumeSlider;->a(II)V

    invoke-virtual {v5, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p3, v3, Landroidx/mediarouter/app/f;->Q:Ljava/util/HashMap;

    invoke-virtual {p3, p1, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    xor-int/lit8 p3, v4, 0x1

    invoke-virtual {v5, p3}, Landroidx/mediarouter/app/MediaRouteVolumeSlider;->b(Z)V

    invoke-virtual {v5, v4}, Landroid/view/View;->setEnabled(Z)V

    const/4 p3, 0x1

    if-eqz v4, :cond_b4

    iget-boolean v6, v3, Landroidx/mediarouter/app/f;->y:Z

    if-eqz v6, :cond_a9

    iget v6, p1, Landroidx/mediarouter/media/w$g;->n:I

    if-ne v6, p3, :cond_a9

    iget v6, p1, Landroidx/mediarouter/media/w$g;->p:I

    invoke-virtual {v5, v6}, Landroid/widget/ProgressBar;->setMax(I)V

    iget v6, p1, Landroidx/mediarouter/media/w$g;->o:I

    invoke-virtual {v5, v6}, Landroid/widget/ProgressBar;->setProgress(I)V

    iget-object v6, v3, Landroidx/mediarouter/app/f;->K:Landroidx/mediarouter/app/f$l;

    invoke-virtual {v5, v6}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    goto :goto_b4

    :cond_a9
    const/16 v6, 0x64

    invoke-virtual {v5, v6}, Landroid/widget/ProgressBar;->setMax(I)V

    invoke-virtual {v5, v6}, Landroid/widget/ProgressBar;->setProgress(I)V

    invoke-virtual {v5, v2}, Landroid/view/View;->setEnabled(Z)V

    :cond_b4
    :goto_b4
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    if-eqz v4, :cond_bd

    goto :goto_c4

    :cond_bd
    const/high16 v4, 0x437f0000    # 255.0f

    iget v5, p0, Landroidx/mediarouter/app/f$m;->a:F

    mul-float v5, v5, v4

    float-to-int v8, v5

    :goto_c4
    invoke-virtual {v0, v8}, Landroid/widget/ImageView;->setAlpha(I)V

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iget-object v1, v3, Landroidx/mediarouter/app/f;->I:Ljava/util/HashSet;

    invoke-virtual {v1, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d6

    const/4 v2, 0x4

    :cond_d6
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v3, Landroidx/mediarouter/app/f;->G:Ljava/util/HashSet;

    if-eqz v0, :cond_fa

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_fa

    new-instance p1, Landroid/view/animation/AlphaAnimation;

    const/4 v0, 0x0

    invoke-direct {p1, v0, v0}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    const-wide/16 v0, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/animation/Animation;->setDuration(J)V

    invoke-virtual {p1, p3}, Landroid/view/animation/Animation;->setFillEnabled(Z)V

    invoke-virtual {p1, p3}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    invoke-virtual {p2}, Landroid/view/View;->clearAnimation()V

    invoke-virtual {p2, p1}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_fa
    return-object p2
.end method

.method public final isEnabled(I)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method
