###### Class studio.scillarium.ottnavigator.ui.views.ChannelIconView (studio.scillarium.ottnavigator.ui.views.ChannelIconView)
.class public final Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;
.super Landroid/widget/FrameLayout;


# static fields
.field public static final synthetic e:I


# instance fields
.field public final a:Landroid/widget/ImageView;

.field public final b:Lstudio/scillarium/icon/IconView;

.field public c:I

.field public d:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 7

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance p2, Landroid/widget/ImageView;

    invoke-direct {p2, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0x11

    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    sget-object v3, Lcc/r;->a:Lcc/r;

    invoke-virtual {p0, p2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->a:Landroid/widget/ImageView;

    new-instance p2, Lstudio/scillarium/icon/IconView;

    const/4 v1, 0x0

    const/4 v3, 0x6

    invoke-direct {p2, p1, v1, v3}, Lstudio/scillarium/icon/IconView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const v1, 0x3f4ccccd    # 0.8f

    invoke-virtual {p2, v1}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {p0}, Landroid/view/View;->isInEditMode()Z

    move-result v1

    if-eqz v1, :cond_42

    new-instance p1, Lgg/a;

    const/16 v0, 0x52

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    invoke-virtual {p2, p1}, Lstudio/scillarium/icon/IconView;->setIcon-gaSuzFI(Lgg/a;)V

    sget-object p1, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p2, v2, p1}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_64

    :cond_42
    sget-boolean v1, Lvh/m1;->a:Z

    const v1, 0x7f04027c

    invoke-static {v1, p1}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result p1

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p2, p1, v1}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/4 v1, 0x4

    invoke-static {v1}, Lvh/m1;->m(I)I

    move-result v2

    invoke-static {v1}, Lvh/m1;->m(I)I

    move-result v1

    invoke-virtual {p1, v0, v2, v0, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-virtual {p0, p2, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_64
    iput-object p2, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->b:Lstudio/scillarium/icon/IconView;

    return-void
.end method


# virtual methods
.method public final a(I)V
    .registers 4

    const/4 v0, 0x0

    iput v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->c:I

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->e()V

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->b:Lstudio/scillarium/icon/IconView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->d:Ljava/lang/Integer;

    if-nez v0, :cond_10

    goto :goto_16

    :cond_10
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eq p1, v0, :cond_21

    :goto_16
    sget-boolean v0, Lvh/m1;->a:Z

    invoke-static {v1, p1}, Lvh/m1;->w(Lstudio/scillarium/icon/IconView;I)V

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->d:Ljava/lang/Integer;

    :cond_21
    return-void
.end method

.method public final b(Ljava/lang/String;)V
    .registers 6

    const/4 v0, 0x0

    iput v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->c:I

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->e()V

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->a:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ly2/a;->a(Landroid/content/Context;)Ly2/d;

    move-result-object v0

    new-instance v2, Lh3/g$a;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Lh3/g$a;-><init>(Landroid/content/Context;)V

    iput-object p1, v2, Lh3/g$a;->c:Ljava/lang/Object;

    invoke-virtual {v2, v1}, Lh3/g$a;->d(Landroid/widget/ImageView;)V

    const/4 p1, 0x1

    invoke-virtual {v2, p1}, Lh3/g$a;->b(Z)V

    invoke-virtual {v2}, Lh3/g$a;->a()Lh3/g;

    move-result-object p1

    invoke-interface {v0, p1}, Ly2/d;->a(Lh3/g;)Lh3/d;

    return-void
.end method

.method public final c(Lng/e;)V
    .registers 7

    const/4 v0, 0x6

    invoke-static {v0, p1}, Lah/u;->c(ILng/e;)Lah/u$a;

    move-result-object p1

    iget-object v0, p1, Lah/u$a;->a:Landroid/net/Uri;

    iget-object v1, p1, Lah/u$a;->b:Ljava/io/File;

    invoke-virtual {p1}, Lah/u$a;->hashCode()I

    move-result p1

    iget v2, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->c:I

    if-eqz v2, :cond_14

    if-ne v2, p1, :cond_14

    return-void

    :cond_14
    iput p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->c:I

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->e()V

    const/4 p1, 0x1

    const/4 v2, 0x0

    iget-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->a:Landroid/widget/ImageView;

    if-eqz v1, :cond_4e

    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ly2/a;->a(Landroid/content/Context;)Ly2/d;

    move-result-object v0

    new-instance v2, Lh3/g$a;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v2, v4}, Lh3/g$a;-><init>(Landroid/content/Context;)V

    iput-object v1, v2, Lh3/g$a;->c:Ljava/lang/Object;

    invoke-virtual {v2, v3}, Lh3/g$a;->d(Landroid/widget/ImageView;)V

    invoke-virtual {v2, p1}, Lh3/g$a;->b(Z)V

    iput p1, v2, Lh3/g$a;->v:I

    iput p1, v2, Lh3/g$a;->w:I

    new-instance p1, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView$a;

    invoke-direct {p1, p0}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView$a;-><init>(Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;)V

    iput-object p1, v2, Lh3/g$a;->e:Lh3/g$b;

    invoke-virtual {v2}, Lh3/g$a;->a()Lh3/g;

    move-result-object p1

    invoke-interface {v0, p1}, Ly2/d;->a(Lh3/g;)Lh3/d;

    return-void

    :cond_4e
    if-eqz v0, :cond_7f

    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Ly2/a;->a(Landroid/content/Context;)Ly2/d;

    move-result-object v1

    new-instance v2, Lh3/g$a;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v2, v4}, Lh3/g$a;-><init>(Landroid/content/Context;)V

    iput-object v0, v2, Lh3/g$a;->c:Ljava/lang/Object;

    invoke-virtual {v2, v3}, Lh3/g$a;->d(Landroid/widget/ImageView;)V

    invoke-virtual {v2, p1}, Lh3/g$a;->b(Z)V

    iput p1, v2, Lh3/g$a;->v:I

    iput p1, v2, Lh3/g$a;->w:I

    new-instance p1, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView$b;

    invoke-direct {p1, p0}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView$b;-><init>(Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;)V

    iput-object p1, v2, Lh3/g$a;->e:Lh3/g$b;

    invoke-virtual {v2}, Lh3/g$a;->a()Lh3/g;

    move-result-object p1

    invoke-interface {v1, p1}, Ly2/d;->a(Lh3/g;)Lh3/d;

    return-void

    :cond_7f
    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->g()V

    return-void
.end method

.method public final d(I)V
    .registers 4

    const/4 v0, 0x0

    iput v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->c:I

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->e()V

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->b:Lstudio/scillarium/icon/IconView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    new-instance v0, Lgg/a;

    invoke-direct {v0, p1}, Lgg/a;-><init>(I)V

    invoke-virtual {v1, v0}, Lstudio/scillarium/icon/IconView;->setIcon-gaSuzFI(Lgg/a;)V

    return-void
.end method

.method public final e()V
    .registers 4

    const/4 v0, 0x2

    new-array v0, v0, [Landroid/widget/ImageView;

    const/4 v1, 0x0

    iget-object v2, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->a:Landroid/widget/ImageView;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    iget-object v2, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->b:Lstudio/scillarium/icon/IconView;

    aput-object v2, v0, v1

    invoke-static {v0}, Lwc/m;->y([Ljava/lang/Object;)Lwc/h;

    move-result-object v0

    invoke-interface {v0}, Lwc/h;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_27

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_15

    :cond_27
    return-void
.end method

.method public final f(Lng/c;)V
    .registers 4

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->a:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const/4 v0, 0x0

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->b:Lstudio/scillarium/icon/IconView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p1, Lng/c;->a:Log/i;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-boolean v0, Lvh/m1;->a:Z

    iget p1, p1, Log/i;->b:I

    invoke-static {v1, p1}, Lvh/m1;->w(Lstudio/scillarium/icon/IconView;I)V

    return-void
.end method

.method public final g()V
    .registers 4

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->a:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const/4 v0, 0x0

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->b:Lstudio/scillarium/icon/IconView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    new-instance v0, Lgg/a;

    const/16 v2, 0xf

    invoke-direct {v0, v2}, Lgg/a;-><init>(I)V

    invoke-virtual {v1, v0}, Lstudio/scillarium/icon/IconView;->setIcon-gaSuzFI(Lgg/a;)V

    return-void
.end method

###### Class studio.scillarium.ottnavigator.ui.views.ChannelIconView.a (studio.scillarium.ottnavigator.ui.views.ChannelIconView$a)
.class public final Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView$a;
.super Ljava/lang/Object;

# interfaces
.implements Lh3/g$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView$a;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 2

    sget v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->e:I

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView$a;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->g()V

    return-void
.end method

.method public final onSuccess()V
    .registers 1

    return-void
.end method

###### Class studio.scillarium.ottnavigator.ui.views.ChannelIconView.b (studio.scillarium.ottnavigator.ui.views.ChannelIconView$b)
.class public final Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView$b;
.super Ljava/lang/Object;

# interfaces
.implements Lh3/g$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView$b;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 2

    sget v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->e:I

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView$b;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->g()V

    return-void
.end method

.method public final onSuccess()V
    .registers 1

    return-void
.end method
