###### Class studio.scillarium.ottnavigator.ui.views.ChannelInfoQuickSwitchView (studio.scillarium.ottnavigator.ui.views.ChannelInfoQuickSwitchView)
.class public final Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;
.super Landroid/widget/FrameLayout;


# static fields
.field public static final synthetic f:I


# instance fields
.field public a:Lnh/u;

.field public b:I

.field public c:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$b;

.field public final d:Lcc/n;

.field public e:J


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 5

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, -0x1

    iput p2, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->b:I

    new-instance p2, Lch/f;

    const/16 v1, 0xb

    invoke-direct {p2, p0, v1}, Lch/f;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, p2}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->d:Lcc/n;

    const p2, 0x7f0d0062

    invoke-static {p1, p2, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    sget-object p1, Lkg/g3;->d4:Lkg/g3;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lkg/g3;->l(Z)Z

    move-result p1

    if-eqz p1, :cond_2e

    const p1, 0x7f0a0474

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_2e
    return-void
.end method


# virtual methods
.method public final a(Z)V
    .registers 7

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->d()Z

    move-result v0

    if-eqz v0, :cond_24

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->c:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$b;

    if-eqz v0, :cond_d

    const/4 v1, 0x0

    iput-boolean v1, v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$b;->b:Z

    :cond_d
    const/4 v1, 0x0

    if-eqz v0, :cond_22

    iget-object v2, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->a:Lnh/u;

    if-nez v2, :cond_15

    move-object v2, v1

    :cond_15
    iget-object v2, v2, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v2, v2, Lstudio/scillarium/ottnavigator/PlayerActivity;->q:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Llh/e;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_22
    iput-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->c:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$b;

    :cond_24
    if-eqz p1, :cond_58

    sget-object p1, Lag/g0;->c:Lcc/n;

    const/4 p1, -0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    new-instance v2, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$d;

    invoke-direct {v2, p1, p0}, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$d;-><init>(Ljava/lang/ref/WeakReference;Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;)V

    const-wide/16 v3, 0x0

    cmp-long p1, v0, v3

    if-gtz p1, :cond_4d

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_4d
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_58
    return-void
.end method

.method public final b()Lng/c;
    .registers 6

    sget-object v0, Lah/p0;->a:Ljava/lang/Boolean;

    const/4 v1, 0x1

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_16

    :cond_a
    sget-object v0, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    sput-object v2, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_16
    if-nez v0, :cond_69

    sget-object v0, Lkg/g3;->L1:Lkg/g3;

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_21

    goto :goto_69

    :cond_21
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->a:Lnh/u;

    const/4 v2, 0x0

    if-nez v0, :cond_27

    move-object v0, v2

    :cond_27
    iget-object v0, v0, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v0, :cond_3c

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/Bread;->G()Lng/c;

    move-result-object v0

    if-eqz v0, :cond_3c

    iget-object v3, v0, Lng/c;->a:Log/i;

    sget-object v4, Log/i;->r:Log/i;

    if-eq v3, v4, :cond_38

    goto :goto_39

    :cond_38
    move-object v0, v2

    :goto_39
    if-eqz v0, :cond_3c

    return-object v0

    :cond_3c
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->a:Lnh/u;

    if-nez v0, :cond_41

    goto :goto_42

    :cond_41
    move-object v2, v0

    :goto_42
    iget-object v0, v2, Lnh/u;->b:Lng/e;

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->i:Lah/v1;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lah/v1;->h(Lng/e;)Z

    move-result v2

    if-eqz v2, :cond_66

    sget-object v2, Lkg/g3;->P0:Lkg/g3;

    invoke-virtual {v2, v1}, Lkg/g3;->t(Z)J

    move-result-wide v1

    long-to-int v2, v1

    if-ltz v2, :cond_66

    sget-object v0, Lng/b;->a:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/c;

    return-object v0

    :cond_66
    iget-object v0, v0, Lng/e;->f:Lng/c;

    return-object v0

    :cond_69
    :goto_69
    sget-object v0, Lng/b;->b:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/c;

    return-object v0
.end method

.method public final c(Z)Lcc/o;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Lcc/o<",
            "Lng/e;",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lng/e;",
            ">;>;"
        }
    .end annotation

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->b()Lng/c;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_9

    goto/16 :goto_73

    :cond_9
    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->e:Lah/i0;

    const/16 v3, 0x3e

    const/4 v4, 0x0

    invoke-static {v2, v0, v4, v3}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_23
    :goto_23
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_43

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lng/e;

    sget-object v8, Lah/e2;->a:Lah/e2;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lah/e2;->e:Lah/i0;

    iget-object v8, v8, Lah/i0;->f:Lnh/f;

    invoke-virtual {v8, v7}, Lnh/f;->a(Lng/e;)Z

    move-result v7

    if-nez v7, :cond_23

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_23

    :cond_43
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x2

    if-ge v5, v6, :cond_4b

    goto :goto_73

    :cond_4b
    iget v5, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->b:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, -0x1

    if-eq v5, v7, :cond_55

    goto :goto_56

    :cond_55
    move-object v6, v1

    :goto_56
    if-eqz v6, :cond_5d

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_68

    :cond_5d
    iget-object v5, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->a:Lnh/u;

    if-nez v5, :cond_62

    move-object v5, v1

    :cond_62
    iget-object v5, v5, Lnh/u;->b:Lng/e;

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v5

    :goto_68
    if-eq v5, v7, :cond_74

    if-ltz v5, :cond_73

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v5, v6, :cond_73

    goto :goto_74

    :cond_73
    :goto_73
    return-object v1

    :cond_74
    :goto_74
    if-eqz p1, :cond_d5

    if-ne v5, v7, :cond_ca

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->a:Lnh/u;

    if-nez p1, :cond_7d

    move-object p1, v1

    :cond_7d
    iget-object p1, p1, Lnh/u;->b:Lng/e;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-ne p1, v7, :cond_87

    goto/16 :goto_13c

    :cond_87
    add-int/lit8 v0, p1, 0x1

    invoke-static {v2, v0}, Ldc/s;->W(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-static {v2, p1}, Ldc/s;->s0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    invoke-static {p1, v0}, Ldc/s;->l0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x0

    :cond_9e
    if-ge v2, v0, :cond_be

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v2, v2, 0x1

    check-cast v5, Lng/e;

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-instance v8, Lcc/j;

    invoke-direct {v8, v5, v6}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v5

    if-eq v5, v7, :cond_9e

    move-object v1, v8

    :cond_be
    if-eqz v1, :cond_13c

    iget-object p1, v1, Lcc/j;->b:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result v4

    goto/16 :goto_13c

    :cond_ca
    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lt v5, p1, :cond_d3

    goto :goto_13c

    :cond_d3
    move v4, v5

    goto :goto_13c

    :cond_d5
    if-ne v5, v7, :cond_132

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->a:Lnh/u;

    if-nez p1, :cond_dc

    move-object p1, v1

    :cond_dc
    iget-object p1, p1, Lnh/u;->b:Lng/e;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-ne p1, v7, :cond_e5

    goto :goto_13c

    :cond_e5
    add-int/lit8 v0, p1, 0x1

    invoke-static {v2, v0}, Ldc/s;->W(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-static {v2, p1}, Ldc/s;->s0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    invoke-static {p1, v0}, Ldc/s;->l0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object p1

    new-instance v0, Ldc/e0;

    invoke-direct {v0, p1}, Ldc/e0;-><init>(Ljava/util/ArrayList;)V

    invoke-virtual {v0}, Ldc/e0;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_100
    move-object v0, p1

    check-cast v0, Ldc/e0$a;

    iget-object v0, v0, Ldc/e0$a;->a:Ljava/util/ListIterator;

    invoke-interface {v0}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v2

    if-eqz v2, :cond_127

    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/e;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v5, Lcc/j;

    invoke-direct {v5, v0, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-eq v0, v7, :cond_100

    move-object v1, v5

    :cond_127
    if-eqz v1, :cond_13c

    iget-object p1, v1, Lcc/j;->b:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result v4

    goto :goto_13c

    :cond_132
    add-int/lit8 v4, v5, -0x1

    if-gez v4, :cond_13c

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result p1

    add-int/lit8 v4, p1, -0x1

    :cond_13c
    :goto_13c
    new-instance p1, Lcc/o;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p1, v0, v1, v3}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1
.end method

.method public final d()Z
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->c:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$b;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

###### Class studio.scillarium.ottnavigator.ui.views.ChannelInfoQuickSwitchView.a (studio.scillarium.ottnavigator.ui.views.ChannelInfoQuickSwitchView$a)
.class public final Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# instance fields
.field public final a:Landroid/view/ViewGroup;

.field public final b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

.field public final c:Landroid/widget/TextView;

.field public final d:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;->a:Landroid/view/ViewGroup;

    const v0, 0x7f0a046f

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    const v1, 0x7f0a0475

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;->c:Landroid/widget/TextView;

    const v1, 0x7f0a05f4

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;->d:Landroid/widget/TextView;

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

###### Class studio.scillarium.ottnavigator.ui.views.ChannelInfoQuickSwitchView.b (studio.scillarium.ottnavigator.ui.views.ChannelInfoQuickSwitchView$b)
.class public final Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "b"
.end annotation


# instance fields
.field public final a:Lng/e;

.field public b:Z

.field public final synthetic c:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;Lng/e;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$b;->c:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$b;->a:Lng/e;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$b;->b:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 14

    iget-boolean v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$b;->b:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$b;->c:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->a:Lnh/u;

    const/4 v2, 0x0

    if-nez v1, :cond_d

    move-object v1, v2

    :cond_d
    iget-object v1, v1, Lnh/u;->b:Lng/e;

    iget-object v1, v1, Lng/e;->a:Ljava/lang/String;

    iget-object v6, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$b;->a:Lng/e;

    iget-object v3, v6, Lng/e;->a:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5a

    const-wide v3, 0xbd0f00000000L

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v1, v3}, Log/b0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->a:Lnh/u;

    if-nez v1, :cond_31

    move-object v1, v2

    :cond_31
    iget-object v3, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->b()Lng/c;

    move-result-object v1

    if-nez v1, :cond_3b

    iget-object v1, v6, Lng/e;->f:Lng/c;

    :cond_3b
    new-instance v7, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v1, :cond_42

    iget-object v1, v1, Lng/c;->c:Ljava/lang/String;

    goto :goto_4a

    :cond_42
    iget-object v1, v6, Lng/e;->f:Lng/c;

    if-eqz v1, :cond_49

    iget-object v1, v1, Lng/c;->c:Ljava/lang/String;

    goto :goto_4a

    :cond_49
    move-object v1, v2

    :goto_4a
    iget-object v4, v6, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v7, v1, v4}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v11, 0x0

    const/16 v12, 0x70

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    invoke-static/range {v3 .. v12}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    :cond_5a
    iput-object v2, v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->c:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$b;

    const/4 v1, -0x1

    iput v1, v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->b:I

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->a:Lnh/u;

    if-nez v0, :cond_64

    move-object v0, v2

    :cond_64
    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->u:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

    if-eqz v0, :cond_6b

    move-object v2, v0

    :cond_6b
    const/4 v0, 0x1

    invoke-virtual {v2, v0}, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->a(Z)V

    return-void
.end method

###### Class studio.scillarium.ottnavigator.ui.views.ChannelInfoQuickSwitchView.c (studio.scillarium.ottnavigator.ui.views.ChannelInfoQuickSwitchView$c)
.class public final Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "c"
.end annotation


# instance fields
.field public final a:Landroid/widget/ImageView;

.field public final b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

.field public final c:Landroid/view/View;

.field public final d:Landroid/widget/TextView;

.field public final e:Landroid/widget/TextView;

.field public final f:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;

.field public final g:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;

.field public final h:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;

.field public final i:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x7f0a0eb5

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->a:Landroid/widget/ImageView;

    const v0, 0x7f0a0472

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    const v0, 0x7f0a100c

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->c:Landroid/view/View;

    const v0, 0x7f0a0473

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->d:Landroid/widget/TextView;

    const v0, 0x7f0a0471

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->e:Landroid/widget/TextView;

    new-instance v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;

    const v1, 0x7f0a0ed4

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-direct {v0, v1}, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;-><init>(Landroid/view/ViewGroup;)V

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->f:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;

    new-instance v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;

    const v1, 0x7f0a0ed3

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-direct {v0, v1}, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;-><init>(Landroid/view/ViewGroup;)V

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->g:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;

    new-instance v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;

    const v1, 0x7f0a0d28

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-direct {v0, v1}, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;-><init>(Landroid/view/ViewGroup;)V

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->h:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;

    new-instance v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;

    const v1, 0x7f0a0d29

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    invoke-direct {v0, p1}, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;-><init>(Landroid/view/ViewGroup;)V

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->i:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;

    return-void
.end method

###### Class studio.scillarium.ottnavigator.ui.views.ChannelInfoQuickSwitchView.d (studio.scillarium.ottnavigator.ui.views.ChannelInfoQuickSwitchView$d)
.class public final Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$d;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$d;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$d;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_b

    goto :goto_11

    :cond_b
    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_12

    :goto_11
    return-void

    :cond_12
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$d;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_19} :catch_1a

    return-void

    :catch_1a
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
