###### Class studio.scillarium.ottnavigator.c (studio.scillarium.ottnavigator.c)
.class public final Lstudio/scillarium/ottnavigator/c;
.super Llh/b;


# static fields
.field public static n0:J

.field public static o0:Lcc/j;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcc/j<",
            "Ljava/lang/Long;",
            "+",
            "Lpc/p<",
            "-",
            "Landroid/app/Activity;",
            "-",
            "Lstudio/scillarium/ottnavigator/c;",
            "Lcc/r;",
            ">;>;"
        }
    .end annotation
.end field


# instance fields
.field public V:Ljava/lang/String;

.field public W:Lcc/j;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcc/j<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public X:Ljava/lang/String;

.field public Y:Z

.field public Z:Llh/e;

.field public a0:Ljg/v;

.field public b0:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Loh/l1;",
            ">;"
        }
    .end annotation
.end field

.field public c0:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroidx/fragment/app/c;",
            ">;"
        }
    .end annotation
.end field

.field public d0:Z

.field public e0:Lyg/e;

.field public f0:Lstudio/scillarium/ottnavigator/c$d;

.field public final g0:Lcc/n;

.field public final h0:Lcc/n;

.field public i0:Lmh/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmh/p<",
            "Lstudio/scillarium/ottnavigator/c$b;",
            ">;"
        }
    .end annotation
.end field

.field public final j0:Ljava/util/EnumMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/EnumMap<",
            "Lstudio/scillarium/ottnavigator/c$b;",
            "Lpc/l<",
            "Landroid/app/Activity;",
            "Lcc/r;",
            ">;>;"
        }
    .end annotation
.end field

.field public final k0:Lcc/n;

.field public final l0:Lcc/n;

.field public final m0:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    sput-wide v0, Lstudio/scillarium/ottnavigator/c;->n0:J

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Llh/b;-><init>()V

    new-instance v0, Lah/f0;

    const/4 v1, 0x5

    invoke-direct {v0, p0, v1}, Lah/f0;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/c;->g0:Lcc/n;

    new-instance v0, Lah/m2;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Lah/m2;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/c;->h0:Lcc/n;

    new-instance v0, Ljava/util/EnumMap;

    const-class v1, Lstudio/scillarium/ottnavigator/c$b;

    invoke-direct {v0, v1}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/c;->j0:Ljava/util/EnumMap;

    new-instance v0, Lah/u3;

    const/4 v1, 0x4

    invoke-direct {v0, p0, v1}, Lah/u3;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/c;->k0:Lcc/n;

    new-instance v0, Lfh/e;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lfh/e;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/c;->l0:Lcc/n;

    const-string v0, "extern"

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/c;->m0:Ljava/lang/String;

    return-void
.end method

.method public static final T(Lstudio/scillarium/ottnavigator/c;Ljava/util/List;)V
    .registers 11

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    move-object v0, v1

    :cond_6
    iget-object v0, v0, Lstudio/scillarium/ottnavigator/c$d;->l:Landroid/widget/GridLayout;

    new-instance v2, Lt0/l0;

    invoke-direct {v2, v0}, Lt0/l0;-><init>(Landroid/view/ViewGroup;)V

    new-instance v0, Lah/c0;

    const/4 v3, 0x1

    invoke-direct {v0, p0, v3}, Lah/c0;-><init>(Ljava/lang/Object;I)V

    invoke-static {v2, v0}, Lwc/q;->B(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object v0

    invoke-static {v0}, Lwc/q;->F(Lwc/h;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_21
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_38

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    iget-object v3, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez v3, :cond_32

    move-object v3, v1

    :cond_32
    iget-object v3, v3, Lstudio/scillarium/ottnavigator/c$d;->l:Landroid/widget/GridLayout;

    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    goto :goto_21

    :cond_38
    invoke-virtual {p0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_46
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const/4 v3, 0x0

    :try_start_53
    invoke-virtual {v0, v2, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/content/pm/PackageItemInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    if-nez v4, :cond_66

    invoke-virtual {v3, v0}, Landroid/content/pm/PackageItemInfo;->loadBanner(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    if-nez v4, :cond_66

    goto :goto_46

    :catch_64
    nop

    goto :goto_46

    :cond_66
    new-instance v5, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;

    invoke-virtual {p0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v6

    iget-object v7, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez v7, :cond_71

    move-object v7, v1

    :cond_71
    iget-object v7, v7, Lstudio/scillarium/ottnavigator/c$d;->l:Landroid/widget/GridLayout;

    const v8, 0x7f0d0101

    invoke-direct {v5, v6, v7, v8}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;-><init>(Landroidx/fragment/app/FragmentActivity;Landroid/view/ViewGroup;I)V

    iget-object v6, p0, Lstudio/scillarium/ottnavigator/c;->m0:Ljava/lang/String;

    invoke-virtual {v5, v6}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v5}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getTitle()Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v3, v0}, Landroid/content/pm/PackageItemInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v5}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getImage()Landroid/widget/ImageView;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v5}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getIcon()Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    move-result-object v3

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v5}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getHolder()Landroid/view/View;

    move-result-object v3

    new-instance v4, Ljg/n;

    const/4 v6, 0x0

    invoke-direct {v4, v0, v2, p0, v6}, Ljg/n;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v5}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getHolder()Landroid/view/View;

    move-result-object v2

    new-instance v3, Ljg/o;

    invoke-direct {v3, p0}, Ljg/o;-><init>(Lstudio/scillarium/ottnavigator/c;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    invoke-virtual {v5}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getHolder()Landroid/view/View;

    move-result-object v2

    new-instance v3, Ljg/p;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Ljg/p;-><init>(Llh/b;I)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V
    :try_end_c3
    .catch Ljava/lang/Exception; {:try_start_53 .. :try_end_c3} :catch_64

    goto :goto_46

    :cond_c4
    return-void
.end method

.method public static V(Lstudio/scillarium/ottnavigator/c;)V
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez v0, :cond_5

    const/4 v0, 0x0

    :cond_5
    iget-object v0, v0, Lstudio/scillarium/ottnavigator/c$d;->o:Landroid/widget/ImageView;

    invoke-virtual {p0, v0}, Lstudio/scillarium/ottnavigator/c;->U(Landroid/widget/ImageView;)V

    return-void
.end method

.method public static b0(Lstudio/scillarium/ottnavigator/c;I)V
    .registers 6

    and-int/lit8 v0, p1, 0x1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    goto :goto_9

    :cond_8
    const/4 v0, 0x1

    :goto_9
    and-int/lit8 p1, p1, 0x2

    if-eqz p1, :cond_f

    const/4 p1, 0x0

    goto :goto_10

    :cond_f
    const/4 p1, 0x1

    :goto_10
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v3, "is_series"

    if-eqz v0, :cond_28

    new-instance p1, Loh/p1;

    invoke-direct {p1}, Loh/p1;-><init>()V

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-virtual {p1, v0}, Landroidx/fragment/app/c;->O(Landroid/os/Bundle;)V

    goto :goto_40

    :cond_28
    if-eqz p1, :cond_3b

    new-instance p1, Loh/p1;

    invoke-direct {p1}, Loh/p1;-><init>()V

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {v0, v3, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-virtual {p1, v0}, Landroidx/fragment/app/c;->O(Landroid/os/Bundle;)V

    goto :goto_40

    :cond_3b
    new-instance p1, Loh/d4;

    invoke-direct {p1}, Loh/d4;-><init>()V

    :goto_40
    new-instance v0, Ljd/a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const-string v1, "vod"

    invoke-virtual {p0, v1, p1, v2, v0}, Lstudio/scillarium/ottnavigator/c;->l0(Ljava/lang/String;Llh/b;ZLjg/n0;)V

    return-void
.end method

.method public static d0(Lstudio/scillarium/ottnavigator/c;)V
    .registers 9

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/c;->W()V

    const/4 v0, 0x0

    const/4 v1, 0x7

    invoke-static {p0, v0, v0, v1}, Lstudio/scillarium/ottnavigator/c;->k0(Lstudio/scillarium/ottnavigator/c;ZZI)V

    const-string v0, "menu"

    const-string v1, "search"

    invoke-static {v0, v1}, Log/b0;->k(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    new-instance v2, Lsh/r2;

    const/4 v6, 0x0

    const/16 v7, 0x78

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v7}, Lsh/r2;-><init>(Landroid/app/Activity;Ljava/util/List;Lpc/a;Lah/q;I)V

    return-void
.end method

.method public static k0(Lstudio/scillarium/ottnavigator/c;ZZI)V
    .registers 12

    and-int/lit8 v0, p3, 0x1

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    const/4 p1, 0x1

    :cond_6
    and-int/lit8 v0, p3, 0x2

    const/4 v2, 0x0

    if-eqz v0, :cond_c

    const/4 p2, 0x0

    :cond_c
    const/4 v0, 0x4

    and-int/2addr p3, v0

    if-eqz p3, :cond_12

    const/4 p3, 0x0

    goto :goto_13

    :cond_12
    const/4 p3, 0x1

    :goto_13
    iget-object v3, p0, Lstudio/scillarium/ottnavigator/c;->g0:Lcc/n;

    invoke-virtual {p0}, Landroidx/fragment/app/c;->q()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_3e

    new-instance v4, Ljg/e;

    invoke-direct {v4}, Ljg/e;-><init>()V

    :try_start_21
    invoke-virtual {p0}, Landroidx/fragment/app/c;->i()Landroidx/fragment/app/FragmentManager;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v7, Landroidx/fragment/app/a;

    invoke-direct {v7, v6}, Landroidx/fragment/app/a;-><init>(Landroidx/fragment/app/FragmentManager;)V

    const v6, 0x7f0a0591

    invoke-virtual {v7, v6, v4}, Landroidx/fragment/app/g;->d(ILandroidx/fragment/app/c;)V

    invoke-virtual {v7, v1}, Landroidx/fragment/app/a;->f(Z)I
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_36} :catch_37

    goto :goto_3b

    :catch_37
    move-exception v6

    invoke-static {v6, v5}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_3b
    invoke-virtual {p0, v4}, Lstudio/scillarium/ottnavigator/c;->n0(Landroidx/fragment/app/c;)V

    :cond_3e
    const/16 v4, 0x8

    if-eqz p1, :cond_14a

    sget-object p1, Lkg/f3;->u:Lcg/z;

    invoke-virtual {p1}, Lcg/z;->d()I

    move-result p1

    if-eqz p1, :cond_4d

    if-eq p1, v1, :cond_4d

    goto :goto_58

    :cond_4d
    iget-object v6, p0, Lstudio/scillarium/ottnavigator/c;->i0:Lmh/p;

    if-eqz v6, :cond_52

    goto :goto_53

    :cond_52
    move-object v6, v5

    :goto_53
    iget-object v6, v6, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v6, v4}, Landroid/view/View;->setVisibility(I)V

    :goto_58
    if-eqz p3, :cond_83

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;

    invoke-virtual {p3}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->a()V

    sget-boolean p3, Lkg/v0$a;->n:Z

    if-eqz p3, :cond_7a

    sget-object p3, Lstudio/scillarium/ottnavigator/a;->d:Landroidx/lifecycle/x;

    invoke-virtual {p0}, Landroidx/fragment/app/c;->n()Lj1/t;

    move-result-object v6

    new-instance v7, Ljg/i;

    invoke-direct {v7, p0, v1}, Ljg/i;-><init>(Lstudio/scillarium/ottnavigator/c;I)V

    new-instance v1, Lstudio/scillarium/ottnavigator/c$k;

    invoke-direct {v1, v7}, Lstudio/scillarium/ottnavigator/c$k;-><init>(Lpc/l;)V

    invoke-virtual {p3, v6, v1}, Landroidx/lifecycle/w;->e(Lj1/t;Lstudio/scillarium/ottnavigator/c$k;)V

    :cond_7a
    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;

    invoke-virtual {p3}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->c()V

    :cond_83
    iput-object v5, p0, Lstudio/scillarium/ottnavigator/c;->c0:Ljava/lang/ref/WeakReference;

    iget-object p3, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez p3, :cond_8a

    move-object p3, v5

    :cond_8a
    iget-object p3, p3, Lstudio/scillarium/ottnavigator/c$d;->e:Landroid/view/View;

    invoke-virtual {p3, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object p3, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez p3, :cond_94

    move-object p3, v5

    :cond_94
    iget-object p3, p3, Lstudio/scillarium/ottnavigator/c$d;->a:Landroid/view/View;

    invoke-virtual {p3, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object p3, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez p3, :cond_9e

    move-object p3, v5

    :cond_9e
    iget-object p3, p3, Lstudio/scillarium/ottnavigator/c$d;->b:Landroid/widget/TextView;

    invoke-virtual {p3, v2}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0, v2, v2}, Lstudio/scillarium/ottnavigator/c;->m0(ZZ)V

    iget-object p3, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez p3, :cond_ab

    move-object p3, v5

    :cond_ab
    iget-object p3, p3, Lstudio/scillarium/ottnavigator/c$d;->i:Landroid/widget/TextView;

    if-eqz p3, :cond_b2

    invoke-virtual {p3, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_b2
    if-nez p1, :cond_cd

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez p1, :cond_b9

    move-object p1, v5

    :cond_b9
    iget-object p1, p1, Lstudio/scillarium/ottnavigator/c$d;->c:Landroid/view/View;

    if-eqz p1, :cond_c0

    invoke-virtual {p1, v4}, Landroid/view/View;->setVisibility(I)V

    :cond_c0
    iget-object p1, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez p1, :cond_c5

    move-object p1, v5

    :cond_c5
    iget-object p1, p1, Lstudio/scillarium/ottnavigator/c$d;->d:Landroid/widget/TextView;

    if-eqz p1, :cond_e5

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_e5

    :cond_cd
    iget-object p1, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez p1, :cond_d2

    move-object p1, v5

    :cond_d2
    iget-object p1, p1, Lstudio/scillarium/ottnavigator/c$d;->c:Landroid/view/View;

    if-eqz p1, :cond_d9

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_d9
    iget-object p1, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez p1, :cond_de

    move-object p1, v5

    :cond_de
    iget-object p1, p1, Lstudio/scillarium/ottnavigator/c$d;->d:Landroid/widget/TextView;

    if-eqz p1, :cond_e5

    invoke-virtual {p1, v4}, Landroid/view/View;->setVisibility(I)V

    :cond_e5
    :goto_e5
    if-eqz p2, :cond_16d

    sget-object p1, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->e()Z

    move-result p1

    if-nez p1, :cond_13e

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide p1, 0x657a00000000L

    sget-object p3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {p1, p2, p3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object p0, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->e:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Iterable;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_10a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_130

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    move-object p2, p1

    check-cast p2, Lcc/j;

    iget-object p3, p2, Lcc/j;->b:Ljava/lang/Object;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    const-class v0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$m;

    invoke-virtual {v0, p3}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p3

    if-eqz p3, :cond_10a

    iget-object p2, p2, Lcc/j;->a:Ljava/lang/Object;

    check-cast p2, Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result p2

    if-nez p2, :cond_10a

    move-object v5, p1

    :cond_130
    check-cast v5, Lcc/j;

    if-eqz v5, :cond_16d

    iget-object p0, v5, Lcc/j;->a:Ljava/lang/Object;

    check-cast p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;

    if-eqz p0, :cond_16d

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    goto :goto_16d

    :cond_13e
    iget-object p0, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez p0, :cond_143

    goto :goto_144

    :cond_143
    move-object v5, p0

    :goto_144
    iget-object p0, v5, Lstudio/scillarium/ottnavigator/c$d;->l:Landroid/widget/GridLayout;

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    goto :goto_16d

    :cond_14a
    iget-object p1, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez p1, :cond_14f

    move-object p1, v5

    :cond_14f
    iget-object p1, p1, Lstudio/scillarium/ottnavigator/c$d;->a:Landroid/view/View;

    invoke-virtual {p1, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez p1, :cond_159

    move-object p1, v5

    :cond_159
    iget-object p1, p1, Lstudio/scillarium/ottnavigator/c$d;->b:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez p1, :cond_163

    move-object p1, v5

    :cond_163
    iget-object p1, p1, Lstudio/scillarium/ottnavigator/c$d;->i:Landroid/widget/TextView;

    if-eqz p1, :cond_16a

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_16a
    invoke-virtual {p0, v5}, Lstudio/scillarium/ottnavigator/c;->n0(Landroidx/fragment/app/c;)V

    :cond_16d
    :goto_16d
    return-void
.end method


# virtual methods
.method public final C()V
    .registers 4

    sget-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c;->h0:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lah/d1$a;

    sget-object v1, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c;->e0:Lyg/e;

    const/4 v1, 0x0

    if-eqz v0, :cond_20

    invoke-virtual {p0}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    if-nez v2, :cond_1b

    goto :goto_1e

    :cond_1b
    invoke-virtual {v0, v2}, Lyg/b;->c(Landroid/content/Context;)V

    :goto_1e
    iput-object v1, p0, Lstudio/scillarium/ottnavigator/c;->e0:Lyg/e;

    :cond_20
    invoke-super {p0}, Llh/b;->C()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lstudio/scillarium/ottnavigator/c;->Y:Z

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c;->Z:Llh/e;

    if-nez v0, :cond_2b

    move-object v0, v1

    :cond_2b
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Llh/e;->b(Z)V

    :try_start_2f
    sget-object v0, Lvf/a;->a:Lag/w;

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez v0, :cond_36

    goto :goto_37

    :cond_36
    move-object v1, v0

    :goto_37
    iget-object v0, v1, Lstudio/scillarium/ottnavigator/c$d;->n:Landroid/view/View;

    invoke-virtual {p0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    sget-object v0, Lvf/a;->a:Lag/w;

    invoke-virtual {v0}, Lag/w;->j()V
    :try_end_41
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_41} :catch_41

    :catch_41
    return-void
.end method

.method public final D()V
    .registers 18

    move-object/from16 v0, p0

    invoke-super {v0}, Llh/b;->D()V

    new-instance v1, Lyg/e;

    invoke-direct {v1, v0}, Lyg/e;-><init>(Lstudio/scillarium/ottnavigator/c;)V

    invoke-virtual {v0}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {v1, v2}, Lyg/b;->b(Landroid/content/Context;)V

    iput-object v1, v0, Lstudio/scillarium/ottnavigator/c;->e0:Lyg/e;

    sget-object v1, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/c;->h0:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lah/d1$a;

    invoke-static {v1}, Lah/d1;->a(Lah/d1$a;)V

    sget-object v1, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {}, Lah/b3;->a()Z

    move-result v1

    if-eqz v1, :cond_3b

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/c;->g0:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->k()Z

    move-result v1

    if-eqz v1, :cond_3b

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/c;->g0:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->b()V

    :cond_3b
    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/c;->o0()V

    const/4 v1, 0x1

    iput-boolean v1, v0, Lstudio/scillarium/ottnavigator/c;->Y:Z

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/c;->Z:Llh/e;

    const/4 v3, 0x0

    if-nez v2, :cond_47

    move-object v2, v3

    :cond_47
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Llh/e;->b(Z)V

    iget-boolean v2, v0, Lstudio/scillarium/ottnavigator/c;->d0:Z

    const/4 v5, 0x5

    if-nez v2, :cond_12d

    invoke-virtual {v0}, Landroidx/fragment/app/c;->i()Landroidx/fragment/app/FragmentManager;

    move-result-object v6

    const v7, 0x7f0a0591

    invoke-virtual {v6, v7}, Landroidx/fragment/app/FragmentManager;->D(I)Landroidx/fragment/app/c;

    move-result-object v6

    if-eqz v6, :cond_62

    instance-of v6, v6, Ljg/e;

    if-nez v6, :cond_62

    goto :goto_6f

    :cond_62
    iget-object v6, v0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez v6, :cond_67

    move-object v6, v3

    :cond_67
    iget-object v6, v6, Lstudio/scillarium/ottnavigator/c$d;->a:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    move-result v6

    if-nez v6, :cond_12d

    :goto_6f
    sget-object v6, Lkg/x2;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v6

    invoke-static {v6}, Lkg/x2;->b(Landroid/app/Activity;)V

    invoke-virtual {v0}, Landroidx/fragment/app/c;->i()Landroidx/fragment/app/FragmentManager;

    move-result-object v6

    invoke-virtual {v6, v7}, Landroidx/fragment/app/FragmentManager;->D(I)Landroidx/fragment/app/c;

    move-result-object v6

    if-eqz v6, :cond_88

    instance-of v6, v6, Ljg/e;

    if-nez v6, :cond_88

    const/4 v6, 0x1

    goto :goto_89

    :cond_88
    const/4 v6, 0x0

    :goto_89
    invoke-virtual {v0}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object v7

    instance-of v8, v7, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;

    if-eqz v8, :cond_94

    check-cast v7, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;

    goto :goto_95

    :cond_94
    move-object v7, v3

    :goto_95
    if-eqz v7, :cond_a4

    iget-object v7, v7, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->g:Ljava/util/concurrent/ConcurrentSkipListSet;

    if-eqz v7, :cond_a4

    invoke-virtual {v7}, Ljava/util/concurrent/ConcurrentSkipListSet;->isEmpty()Z

    move-result v7

    xor-int/2addr v7, v1

    if-ne v7, v1, :cond_a4

    const/4 v7, 0x1

    goto :goto_a5

    :cond_a4
    const/4 v7, 0x0

    :goto_a5
    if-nez v6, :cond_ac

    if-nez v7, :cond_ac

    invoke-static {v0, v4, v4, v5}, Lstudio/scillarium/ottnavigator/c;->k0(Lstudio/scillarium/ottnavigator/c;ZZI)V

    :cond_ac
    sget-boolean v6, Llh/b0;->c:Z

    if-eqz v6, :cond_12a

    sget-object v6, Lkg/f3;->C:Lcg/z;

    invoke-virtual {v6}, Lcg/z;->d()I

    move-result v6

    const/16 v7, -0x63

    if-ne v6, v7, :cond_12a

    sget-object v6, Lkg/f3;->E:Lcg/z;

    invoke-virtual {v6}, Lcg/z;->d()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    if-lez v6, :cond_c7

    goto :goto_c8

    :cond_c7
    move-object v7, v3

    :goto_c8
    if-eqz v7, :cond_12a

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v6

    sget-object v7, Lag/g0;->c:Lcc/n;

    sget-wide v7, Lstudio/scillarium/ottnavigator/c;->n0:J

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v6}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v9

    add-long/2addr v9, v7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sget-wide v11, Lag/g0;->a:J

    add-long/2addr v6, v11

    cmp-long v8, v9, v6

    if-gez v8, :cond_12a

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sget-wide v8, Lag/g0;->a:J

    add-long/2addr v6, v8

    sput-wide v6, Lstudio/scillarium/ottnavigator/c;->n0:J

    iget-object v6, v0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez v6, :cond_f4

    move-object v6, v3

    :cond_f4
    iget-object v6, v6, Lstudio/scillarium/ottnavigator/c$d;->o:Landroid/widget/ImageView;

    const/4 v7, -0x1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    if-eqz v6, :cond_107

    new-instance v9, Ljava/lang/ref/WeakReference;

    invoke-direct {v9, v6}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    goto :goto_108

    :cond_107
    move-object v9, v3

    :goto_108
    new-instance v6, Ljg/b0;

    invoke-direct {v6, v9, v0}, Ljg/b0;-><init>(Ljava/lang/ref/WeakReference;Lstudio/scillarium/ottnavigator/c;)V

    const-wide/16 v9, 0x0

    cmp-long v11, v7, v9

    if-gtz v11, :cond_11f

    sget-object v7, Lag/g0;->c:Lcc/n;

    invoke-virtual {v7}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/os/Handler;

    invoke-virtual {v7, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_12a

    :cond_11f
    sget-object v9, Lag/g0;->c:Lcc/n;

    invoke-virtual {v9}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/os/Handler;

    invoke-virtual {v9, v6, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_12a
    :goto_12a
    sget-boolean v6, Lkg/a;->a:Z

    goto :goto_14f

    :cond_12d
    iput-boolean v4, v0, Lstudio/scillarium/ottnavigator/c;->d0:Z

    invoke-static {v0, v4, v1, v5}, Lstudio/scillarium/ottnavigator/c;->k0(Lstudio/scillarium/ottnavigator/c;ZZI)V

    sget-boolean v6, Lkg/a;->a:Z

    new-instance v6, Loh/l1;

    iget-object v7, v0, Lstudio/scillarium/ottnavigator/c;->Z:Llh/e;

    if-nez v7, :cond_13b

    move-object v7, v3

    :cond_13b
    invoke-direct {v6, v7, v0}, Loh/l1;-><init>(Llh/e;Lstudio/scillarium/ottnavigator/c;)V

    new-instance v7, Ljava/lang/ref/WeakReference;

    invoke-direct {v7, v6}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v7, v0, Lstudio/scillarium/ottnavigator/c;->b0:Ljava/lang/ref/WeakReference;

    iget-object v7, v0, Lstudio/scillarium/ottnavigator/c;->Z:Llh/e;

    if-nez v7, :cond_14a

    move-object v7, v3

    :cond_14a
    const-wide/16 v8, 0x64

    invoke-virtual {v7, v6, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_14f
    :try_start_14f
    sget-object v6, Lvf/a;->a:Lag/w;

    iget-object v6, v0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez v6, :cond_156

    move-object v6, v3

    :cond_156
    iget-object v6, v6, Lstudio/scillarium/ottnavigator/c$d;->n:Landroid/view/View;

    invoke-virtual {v0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v7

    sget-object v8, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->b()Ldh/j;

    move-result-object v8

    iget-boolean v8, v8, Ldh/j;->a:Z

    if-eqz v8, :cond_173

    sget-object v4, Lvf/a;->d:Lvf/a$a;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lvf/a;->a:Lag/w;

    invoke-virtual {v4, v6, v7, v1}, Lag/w;->k(Landroid/view/View;Landroidx/fragment/app/FragmentActivity;Z)V

    sget-object v4, Lcc/r;->a:Lcc/r;

    goto :goto_17a

    :cond_173
    sget-object v8, Lvf/a;->a:Lag/w;

    invoke-virtual {v8, v6, v7, v4}, Lag/w;->k(Landroid/view/View;Landroidx/fragment/app/FragmentActivity;Z)V
    :try_end_178
    .catch Ljava/lang/Exception; {:try_start_14f .. :try_end_178} :catch_179

    goto :goto_17a

    :catch_179
    nop

    :goto_17a
    sget-object v4, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    const/4 v6, 0x2

    const-wide/16 v7, 0x3e8

    if-eqz v4, :cond_1bb

    sget-object v9, Lag/g0;->c:Lcc/n;

    iget-object v9, v4, Lcc/j;->a:Ljava/lang/Object;

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->longValue()J

    move-result-wide v9

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v11

    long-to-double v13, v7

    mul-double v11, v11, v13

    double-to-long v11, v11

    add-long/2addr v9, v11

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    sget-wide v13, Lag/g0;->a:J

    add-long/2addr v11, v13

    cmp-long v13, v9, v11

    if-gez v13, :cond_1a4

    move-object v4, v3

    :cond_1a4
    if-eqz v4, :cond_1bb

    sget-object v1, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    if-eqz v1, :cond_1b7

    iget-object v1, v1, Lcc/j;->b:Ljava/lang/Object;

    check-cast v1, Lpc/p;

    if-eqz v1, :cond_1b7

    invoke-virtual {v0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1b7
    sput-object v3, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    goto/16 :goto_310

    :cond_1bb
    if-eqz v2, :cond_20e

    sget-boolean v4, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-nez v4, :cond_2cd

    iget-object v4, v0, Lstudio/scillarium/ottnavigator/c;->a0:Ljg/v;

    if-nez v4, :cond_2cd

    sget-object v4, Lag/g0;->c:Lcc/n;

    sget-object v4, Lkg/f3;->c:Lcg/z;

    invoke-virtual {v4}, Lcg/z;->d()I

    move-result v4

    int-to-long v4, v4

    mul-long v4, v4, v7

    const/4 v7, 0x7

    invoke-static {v7, v4, v5}, Landroidx/appcompat/app/q;->b(IJ)J

    move-result-wide v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sget-wide v9, Lag/g0;->a:J

    add-long/2addr v7, v9

    cmp-long v9, v4, v7

    if-gez v9, :cond_2cd

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/b;->j()Ljava/lang/String;

    move-result-object v4

    const-string v5, "pm"

    const-string v7, "hwi"

    filled-new-array {v5, v7}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lwc/m;->y([Ljava/lang/Object;)Lwc/h;

    move-result-object v5

    invoke-static {v5, v4}, Lwc/q;->z(Lwc/h;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2cd

    iget-object v5, v0, Lstudio/scillarium/ottnavigator/c;->Z:Llh/e;

    if-nez v5, :cond_201

    goto :goto_202

    :cond_201
    move-object v3, v5

    :goto_202
    new-instance v5, Lstudio/scillarium/ottnavigator/d;

    invoke-direct {v5, v0, v4}, Lstudio/scillarium/ottnavigator/d;-><init>(Lstudio/scillarium/ottnavigator/c;Ljava/lang/String;)V

    const-wide/16 v7, 0x7d0

    invoke-virtual {v3, v5, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_2cd

    :cond_20e
    sget v4, Ljg/a;->b:I

    const/16 v9, 0x8

    and-int/2addr v4, v9

    if-ne v4, v9, :cond_2cd

    sget-boolean v4, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-nez v4, :cond_2cd

    sget-boolean v4, Lkg/a;->a:Z

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->b()Ldh/j;

    move-result-object v4

    iget-boolean v4, v4, Ldh/j;->f:Z

    if-eqz v4, :cond_2cd

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v4

    if-nez v4, :cond_2cd

    sget-object v4, Lag/g0;->c:Lcc/n;

    sget-object v4, Lkg/f3;->c:Lcg/z;

    invoke-virtual {v4}, Lcg/z;->d()I

    move-result v4

    int-to-long v9, v4

    mul-long v9, v9, v7

    invoke-static {v5, v9, v10}, Landroidx/appcompat/app/q;->b(IJ)J

    move-result-wide v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    sget-wide v11, Lag/g0;->a:J

    add-long/2addr v9, v11

    cmp-long v11, v4, v9

    if-gez v11, :cond_2cd

    sget-object v4, Lah/e2;->a:Lah/e2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->d:Lah/p2;

    const-string v5, "118"

    invoke-static {v4, v5}, Lah/p2;->h(Lah/p2;Ljava/lang/String;)J

    move-result-wide v9

    const/16 v4, 0x32

    invoke-static {v4, v9, v10}, Landroidx/appcompat/app/q;->b(IJ)J

    move-result-wide v9

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    sget-wide v13, Lag/g0;->a:J

    add-long/2addr v11, v13

    cmp-long v4, v9, v11

    if-gez v4, :cond_2cd

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    sget-wide v11, Lag/g0;->a:J

    add-long/2addr v9, v11

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lcg/k;->l(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v4, Lkg/v0;->c:Lpc/a;

    invoke-interface {v4}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lkg/z0;

    if-eqz v4, :cond_2cd

    iget-object v5, v4, Lkg/z0;->m:Lpc/l;

    new-instance v9, Lkg/k;

    invoke-virtual {v0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v10

    invoke-direct {v9, v10}, Lkg/k;-><init>(Landroid/app/Activity;)V

    invoke-interface {v5, v9}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_29b

    move-object v3, v4

    :cond_29b
    if-eqz v3, :cond_2cd

    invoke-virtual {v0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v9

    const v2, 0x7f130337

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    const/16 v2, 0xa

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v4

    long-to-double v6, v7

    mul-double v4, v4, v6

    double-to-long v4, v4

    new-instance v13, Lag/a0;

    invoke-direct {v13, v4, v5}, Lag/a0;-><init>(J)V

    new-instance v15, Lah/x0;

    invoke-direct {v15, v1, v3, v0}, Lah/x0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const/16 v16, 0x2c

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    invoke-static/range {v9 .. v16}, Lsh/h$a;->a(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lag/a0;Lag/a0;Lpc/a;Lpc/a;I)V

    goto :goto_310

    :cond_2cd
    :goto_2cd
    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Log/h;->d:Lah/n1;

    if-eqz v3, :cond_310

    sget-object v3, Log/h;->f:Ljg/b;

    if-eqz v3, :cond_310

    if-eqz v2, :cond_2eb

    new-instance v1, Log/h;

    invoke-virtual {v0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const/4 v3, 0x6

    invoke-direct {v1, v2, v3}, Log/h;-><init>(Landroid/app/Activity;I)V

    goto :goto_310

    :cond_2eb
    sget-object v2, Lkg/f3;->b:Lcg/z;

    invoke-virtual {v2}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v2

    const-string v3, "on"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_310

    const/16 v2, 0x17

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v2

    new-instance v4, Ljg/k;

    invoke-direct {v4, v0, v1}, Ljg/k;-><init>(Lstudio/scillarium/ottnavigator/c;I)V

    new-instance v1, Lfh/o;

    invoke-direct {v1, v6, v2, v3, v4}, Lfh/o;-><init>(IJLpc/l;)V

    invoke-static {v1}, Lag/g0;->d(Lpc/a;)V

    :cond_310
    :goto_310
    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/c;->h0()V

    return-void
.end method

.method public final H(Landroid/view/View;)V
    .registers 3

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1d

    if-lt p1, v0, :cond_9

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/c;->X()V

    :cond_9
    return-void
.end method

.method public final P()Ljava/lang/String;
    .registers 2

    sget-object v0, Lvh/f1;->y:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public final R()I
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c;->k0:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_12

    const v0, 0x7f0d0111

    return v0

    :cond_12
    const v0, 0x7f0d0110

    return v0
.end method

.method public final U(Landroid/widget/ImageView;)V
    .registers 8

    if-nez p1, :cond_3

    return-void

    :cond_3
    sget-object v0, Lkg/f3;->D:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Llh/b0;->a:Luc/f;

    sget-object v1, Lkg/f3;->C:Lcg/z;

    invoke-virtual {v1}, Lcg/z;->d()I

    move-result v1

    invoke-static {v1}, Llh/b0;->c(I)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_55

    invoke-static {v0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_20

    goto :goto_55

    :cond_20
    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Ly2/a;->a(Landroid/content/Context;)Ly2/d;

    move-result-object v3

    new-instance v4, Lh3/g$a;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Lh3/g$a;-><init>(Landroid/content/Context;)V

    iput-object v1, v4, Lh3/g$a;->c:Ljava/lang/Object;

    invoke-virtual {v4, p1}, Lh3/g$a;->d(Landroid/widget/ImageView;)V

    invoke-virtual {v4, v2}, Lh3/g$a;->b(Z)V

    const/16 p1, 0x3f

    invoke-static {v0, p1}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result p1

    if-eqz p1, :cond_4d

    const/4 p1, 0x4

    iput p1, v4, Lh3/g$a;->v:I

    iput p1, v4, Lh3/g$a;->w:I

    :cond_4d
    invoke-virtual {v4}, Lh3/g$a;->a()Lh3/g;

    move-result-object p1

    invoke-interface {v3, p1}, Ly2/d;->a(Lh3/g;)Lh3/d;

    return-void

    :cond_55
    :goto_55
    if-eqz v1, :cond_7b

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ly2/a;->a(Landroid/content/Context;)Ly2/d;

    move-result-object v0

    new-instance v3, Lh3/g$a;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Lh3/g$a;-><init>(Landroid/content/Context;)V

    iput-object v1, v3, Lh3/g$a;->c:Ljava/lang/Object;

    invoke-virtual {v3, p1}, Lh3/g$a;->d(Landroid/widget/ImageView;)V

    invoke-virtual {v3, v2}, Lh3/g$a;->b(Z)V

    invoke-virtual {v3}, Lh3/g$a;->a()Lh3/g;

    move-result-object p1

    invoke-interface {v0, p1}, Ly2/d;->a(Lh3/g;)Lh3/d;

    return-void

    :cond_7b
    sget-boolean v0, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-eqz v0, :cond_a1

    sget-object v0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v0

    if-eqz v0, :cond_a1

    sget-boolean v0, Lstudio/scillarium/ottnavigator/MainActivity;->p:Z

    invoke-static {}, Lstudio/scillarium/ottnavigator/MainActivity$a;->a()Z

    move-result v0

    if-eqz v0, :cond_a1

    invoke-virtual {p0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f0800b4

    invoke-static {v1, v0}, Lcc/f;->d(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    :cond_a1
    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public final W()V
    .registers 4

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c;->a0:Ljg/v;

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    iget-object v2, p0, Lstudio/scillarium/ottnavigator/c;->Z:Llh/e;

    if-nez v2, :cond_a

    move-object v2, v1

    :cond_a
    invoke-virtual {v2, v0}, Llh/e;->a(Ljava/lang/Runnable;)V

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/c;->a0:Ljg/v;

    :cond_f
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c;->b0:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_23

    iget-object v2, p0, Lstudio/scillarium/ottnavigator/c;->Z:Llh/e;

    if-nez v2, :cond_18

    move-object v2, v1

    :cond_18
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Loh/l1;

    invoke-virtual {v2, v0}, Llh/e;->a(Ljava/lang/Runnable;)V

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/c;->b0:Ljava/lang/ref/WeakReference;

    :cond_23
    return-void
.end method

.method public final X()V
    .registers 9

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_6b

    iget-object v0, p0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    if-nez v0, :cond_b

    goto :goto_6b

    :cond_b
    sget-boolean v1, Lvh/m1;->a:Z

    const/16 v1, 0x8

    invoke-static {v1}, Lvh/m1;->m(I)I

    move-result v1

    invoke-virtual {p0}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    if-eqz v2, :cond_6b

    invoke-static {v2}, Lvh/m1;->j(Landroid/app/Activity;)Landroid/view/Display;

    move-result-object v2

    if-eqz v2, :cond_6b

    invoke-virtual {v2}, Landroid/view/Display;->getCutout()Landroid/view/DisplayCutout;

    move-result-object v2

    if-eqz v2, :cond_6b

    invoke-virtual {v2}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result v3

    const/4 v4, 0x0

    if-le v3, v1, :cond_32

    invoke-virtual {v2}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result v3

    sub-int/2addr v3, v1

    goto :goto_33

    :cond_32
    const/4 v3, 0x0

    :goto_33
    invoke-virtual {v2}, Landroid/view/DisplayCutout;->getSafeInsetTop()I

    move-result v5

    if-le v5, v1, :cond_3f

    invoke-virtual {v2}, Landroid/view/DisplayCutout;->getSafeInsetTop()I

    move-result v5

    sub-int/2addr v5, v1

    goto :goto_40

    :cond_3f
    const/4 v5, 0x0

    :goto_40
    invoke-virtual {v2}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    move-result v6

    if-le v6, v1, :cond_4c

    invoke-virtual {v2}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    move-result v6

    sub-int/2addr v6, v1

    goto :goto_4d

    :cond_4c
    const/4 v6, 0x0

    :goto_4d
    invoke-virtual {v2}, Landroid/view/DisplayCutout;->getSafeInsetBottom()I

    move-result v7

    if-le v7, v1, :cond_59

    invoke-virtual {v2}, Landroid/view/DisplayCutout;->getSafeInsetBottom()I

    move-result v2

    sub-int v4, v2, v1

    :cond_59
    add-int v1, v3, v5

    add-int/2addr v1, v6

    add-int/2addr v1, v4

    if-lez v1, :cond_6b

    const v1, 0x7f0a0596

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_6b

    invoke-virtual {v0, v3, v5, v6, v4}, Landroid/view/View;->setPadding(IIII)V

    :cond_6b
    :goto_6b
    return-void
.end method

.method public final Y()Z
    .registers 6

    sget-boolean v0, Lkg/a;->a:Z

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    const/4 v1, 0x0

    if-nez v0, :cond_8

    move-object v0, v1

    :cond_8
    iget-object v0, v0, Lstudio/scillarium/ottnavigator/c$d;->e:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v2, 0x5

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v0, :cond_1a

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/c;->W()V

    invoke-static {p0, v3, v4, v2}, Lstudio/scillarium/ottnavigator/c;->k0(Lstudio/scillarium/ottnavigator/c;ZZI)V

    return v4

    :cond_1a
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez v0, :cond_1f

    goto :goto_20

    :cond_1f
    move-object v1, v0

    :goto_20
    iget-object v0, v1, Lstudio/scillarium/ottnavigator/c$d;->a:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_2e

    invoke-static {p0, v3, v4, v2}, Lstudio/scillarium/ottnavigator/c;->k0(Lstudio/scillarium/ottnavigator/c;ZZI)V

    return v4

    :cond_2e
    return v3
.end method

.method public final Z()V
    .registers 5

    new-instance v0, Ljg/c;

    invoke-direct {v0}, Ljg/c;-><init>()V

    new-instance v1, Landroidx/lifecycle/s;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    const-string v2, "archive"

    const/4 v3, 0x1

    invoke-virtual {p0, v2, v0, v3, v1}, Lstudio/scillarium/ottnavigator/c;->l0(Ljava/lang/String;Llh/b;ZLjg/n0;)V

    return-void
.end method

.method public final a0()V
    .registers 5

    new-instance v0, Ljg/j1;

    invoke-direct {v0}, Ljg/j1;-><init>()V

    new-instance v1, Landroidx/lifecycle/s;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    const-string v2, "live"

    const/4 v3, 0x1

    invoke-virtual {p0, v2, v0, v3, v1}, Lstudio/scillarium/ottnavigator/c;->l0(Ljava/lang/String;Llh/b;ZLjg/n0;)V

    return-void
.end method

.method public final c0()V
    .registers 4

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/c;->W()V

    const/4 v0, 0x0

    const/4 v1, 0x7

    invoke-static {p0, v0, v0, v1}, Lstudio/scillarium/ottnavigator/c;->k0(Lstudio/scillarium/ottnavigator/c;ZZI)V

    const-string v0, "menu"

    const-string v1, "radio"

    invoke-static {v0, v1}, Log/b0;->k(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lsh/x;

    invoke-virtual {p0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Lsh/x;-><init>(Landroid/app/Activity;)V

    new-instance v1, Lag/h;

    const/4 v2, 0x1

    invoke-direct {v1, v2, v0, p0}, Lag/h;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1}, Lag/g0;->d(Lpc/a;)V

    return-void
.end method

.method public final e0(Landroid/app/Activity;)V
    .registers 5

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/c;->W()V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c;->c0:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/c;

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    instance-of v0, v0, Loh/j1;

    const/4 v1, 0x0

    if-nez v0, :cond_18

    const/4 v0, 0x7

    invoke-static {p0, v1, v1, v0}, Lstudio/scillarium/ottnavigator/c;->k0(Lstudio/scillarium/ottnavigator/c;ZZI)V

    :cond_18
    const-string v0, "menu"

    const-string v2, "settings"

    invoke-static {v0, v2}, Log/b0;->k(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1, v1}, Lkg/v0;->g(Landroid/app/Activity;Z)V

    return-void
.end method

.method public final f0(Lng/c;Lng/e;)V
    .registers 12

    invoke-virtual {p0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x7

    invoke-static {p0, v1, v1, v2}, Lstudio/scillarium/ottnavigator/c;->k0(Lstudio/scillarium/ottnavigator/c;ZZI)V

    new-instance v3, Lsh/g4;

    new-instance v6, Ljg/l;

    invoke-direct {v6, v0, v1}, Ljg/l;-><init>(Ljava/lang/Object;I)V

    new-instance v7, Ljg/m;

    invoke-direct {v7, v0}, Ljg/m;-><init>(Landroidx/fragment/app/FragmentActivity;)V

    const/16 v8, 0x60

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v3 .. v8}, Lsh/g4;-><init>(Lng/c;Lng/e;Lpc/p;Lpc/q;I)V

    invoke-virtual {v3, v0}, Lsh/g4;->m(Landroid/app/Activity;)V

    return-void
.end method

.method public final g0()V
    .registers 3

    sget-object v0, Lkg/g3;->h4:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0}, Lstudio/scillarium/ottnavigator/c;->f0(Lng/c;Lng/e;)V

    return-void

    :cond_e
    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/c;->a0()V

    return-void
.end method

.method public final h0()V
    .registers 8

    sget-object v0, Lkg/g3;->y0:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->t(Z)J

    move-result-wide v2

    long-to-int v0, v2

    const-class v2, Lstudio/scillarium/ottnavigator/c$b;

    invoke-static {v2}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v2

    sget-object v3, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz v3, :cond_17

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    goto :goto_23

    :cond_17
    sget-object v3, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {v3, v1}, Lkg/g3;->l(Z)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    sput-object v4, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_23
    if-nez v3, :cond_30

    if-ltz v0, :cond_30

    sget-boolean v3, Lkg/v0$a;->q:Z

    if-eqz v3, :cond_30

    sget-object v3, Lstudio/scillarium/ottnavigator/c$b;->d:Lstudio/scillarium/ottnavigator/c$b;

    invoke-virtual {v2, v3}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    :cond_30
    sget-object v3, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->e()Z

    move-result v3

    if-eqz v3, :cond_60

    sget-object v3, Log/a0;->c:Ljava/util/List;

    check-cast v3, Ljava/lang/Iterable;

    instance-of v4, v3, Ljava/util/Collection;

    if-eqz v4, :cond_4a

    move-object v4, v3

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4a

    goto :goto_6d

    :cond_4a
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_4e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Log/a0$a;

    invoke-virtual {v4}, Log/a0$a;->c()Z

    move-result v4

    if-nez v4, :cond_4e

    :cond_60
    sget-object v3, Lkg/g3;->A1:Lkg/g3;

    invoke-virtual {v3, v1}, Lkg/g3;->l(Z)Z

    move-result v3

    if-eqz v3, :cond_6d

    sget-object v3, Lstudio/scillarium/ottnavigator/c$b;->e:Lstudio/scillarium/ottnavigator/c$b;

    invoke-virtual {v2, v3}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    :cond_6d
    :goto_6d
    sget v3, Ljg/a;->b:I

    const/4 v4, 0x2

    and-int/2addr v3, v4

    const/4 v5, 0x0

    if-ne v3, v4, :cond_76

    const/4 v3, 0x1

    goto :goto_77

    :cond_76
    const/4 v3, 0x0

    :goto_77
    if-eqz v3, :cond_a5

    sget-object v3, Lkg/g3;->e4:Lkg/g3;

    invoke-virtual {v3, v1}, Lkg/g3;->l(Z)Z

    move-result v3

    if-eqz v3, :cond_a5

    sget-object v3, Lkg/f3;->n0:Lcg/z;

    invoke-virtual {v3}, Lcg/z;->a()Z

    move-result v3

    if-eqz v3, :cond_a5

    sget-object v3, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz v3, :cond_92

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    goto :goto_9e

    :cond_92
    sget-object v3, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {v3, v1}, Lkg/g3;->l(Z)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    sput-object v6, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_9e
    if-nez v3, :cond_a5

    sget-object v3, Lstudio/scillarium/ottnavigator/c$b;->f:Lstudio/scillarium/ottnavigator/c$b;

    invoke-virtual {v2, v3}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    :cond_a5
    sget-object v3, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz v3, :cond_ae

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    goto :goto_ba

    :cond_ae
    sget-object v3, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {v3, v1}, Lkg/g3;->l(Z)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    sput-object v6, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_ba
    if-nez v3, :cond_e3

    sget-object v3, Lkg/g3;->B1:Lkg/g3;

    invoke-virtual {v3, v1}, Lkg/g3;->l(Z)Z

    move-result v3

    if-eqz v3, :cond_e3

    sget-object v3, Lkg/f3;->n0:Lcg/z;

    invoke-virtual {v3}, Lcg/z;->a()Z

    move-result v3

    if-eqz v3, :cond_e3

    sget-object v3, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->f()Z

    move-result v3

    if-eqz v3, :cond_e3

    sget v3, Ljg/a;->b:I

    and-int/2addr v3, v4

    if-ne v3, v4, :cond_db

    const/4 v3, 0x1

    goto :goto_dc

    :cond_db
    const/4 v3, 0x0

    :goto_dc
    if-eqz v3, :cond_e3

    sget-object v3, Lstudio/scillarium/ottnavigator/c$b;->g:Lstudio/scillarium/ottnavigator/c$b;

    invoke-virtual {v2, v3}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    :cond_e3
    sget-object v3, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz v3, :cond_ec

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    goto :goto_f8

    :cond_ec
    sget-object v3, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {v3, v1}, Lkg/g3;->l(Z)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    sput-object v4, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_f8
    if-nez v3, :cond_13c

    sget-object v3, Lkg/g3;->H1:Lkg/g3;

    invoke-virtual {v3, v1}, Lkg/g3;->l(Z)Z

    move-result v3

    if-eqz v3, :cond_13c

    sget v3, Ljg/a;->b:I

    const/16 v4, 0x80

    and-int/2addr v3, v4

    if-ne v3, v4, :cond_10b

    const/4 v3, 0x1

    goto :goto_10c

    :cond_10b
    const/4 v3, 0x0

    :goto_10c
    if-eqz v3, :cond_13c

    sget-boolean v3, Lkg/a;->j:Z

    if-eqz v3, :cond_137

    sget-object v3, Lkg/g3;->I1:Lkg/g3;

    invoke-virtual {v3, v1}, Lkg/g3;->l(Z)Z

    move-result v3

    if-eqz v3, :cond_137

    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->h:Lah/d5;

    invoke-virtual {v3}, Lah/d5;->u()Z

    move-result v4

    if-eqz v4, :cond_12c

    sget-object v4, Lstudio/scillarium/ottnavigator/c$b;->h:Lstudio/scillarium/ottnavigator/c$b;

    invoke-virtual {v2, v4}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    :cond_12c
    invoke-virtual {v3}, Lah/d5;->v()Z

    move-result v3

    if-eqz v3, :cond_137

    sget-object v3, Lstudio/scillarium/ottnavigator/c$b;->i:Lstudio/scillarium/ottnavigator/c$b;

    invoke-virtual {v2, v3}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    :cond_137
    sget-object v3, Lstudio/scillarium/ottnavigator/c$b;->j:Lstudio/scillarium/ottnavigator/c$b;

    invoke-virtual {v2, v3}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    :cond_13c
    sget-object v3, Lkg/g3;->F1:Lkg/g3;

    invoke-virtual {v3, v1}, Lkg/g3;->l(Z)Z

    move-result v3

    if-eqz v3, :cond_154

    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->e:Lah/i0;

    iget-boolean v3, v3, Lah/i0;->g:Z

    if-eqz v3, :cond_154

    sget-object v3, Lstudio/scillarium/ottnavigator/c$b;->k:Lstudio/scillarium/ottnavigator/c$b;

    invoke-virtual {v2, v3}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    :cond_154
    sget-boolean v3, Lstudio/scillarium/ottnavigator/MainActivity;->p:Z

    sget-boolean v3, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-nez v3, :cond_17d

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v3

    if-eqz v3, :cond_17d

    sget-object v3, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->h()Z

    move-result v3

    if-eqz v3, :cond_17d

    sget-object v3, Lkg/g3;->S2:Lkg/g3;

    invoke-virtual {v3, v1}, Lkg/g3;->l(Z)Z

    move-result v3

    if-eqz v3, :cond_17d

    if-ltz v0, :cond_17d

    sget-object v3, Lstudio/scillarium/ottnavigator/c$b;->m:Lstudio/scillarium/ottnavigator/c$b;

    invoke-virtual {v2, v3}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    :cond_17d
    sget-object v3, Lstudio/scillarium/ottnavigator/c$b;->n:Lstudio/scillarium/ottnavigator/c$b;

    invoke-virtual {v2, v3}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    sget-boolean v3, Lkg/v0$a;->a:Z

    sget-object v3, Lkg/g3;->n1:Lkg/g3;

    invoke-virtual {v3, v1}, Lkg/g3;->l(Z)Z

    move-result v1

    if-nez v1, :cond_195

    if-ltz v0, :cond_195

    sget-boolean v0, Lkg/a;->a:Z

    sget-object v0, Lstudio/scillarium/ottnavigator/c$b;->o:Lstudio/scillarium/ottnavigator/c$b;

    invoke-virtual {v2, v0}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    :cond_195
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_19e
    :goto_19e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1b3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lstudio/scillarium/ottnavigator/c$b;

    iget-boolean v3, v3, Lstudio/scillarium/ottnavigator/c$b;->c:Z

    if-eqz v3, :cond_19e

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_19e

    :cond_1b3
    iget-object v1, p0, Lstudio/scillarium/ottnavigator/c;->i0:Lmh/p;

    const/4 v2, 0x0

    if-eqz v1, :cond_1b9

    goto :goto_1ba

    :cond_1b9
    move-object v1, v2

    :goto_1ba
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    iget-object v1, v1, Lmh/p;->h:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-eq v3, v4, :cond_1ca

    goto :goto_1dc

    :cond_1ca
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    :cond_1ce
    if-ge v5, v3, :cond_227

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v5, v5, 0x1

    invoke-interface {v1, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1ce

    :goto_1dc
    iget-object v1, p0, Lstudio/scillarium/ottnavigator/c;->i0:Lmh/p;

    if-eqz v1, :cond_1e1

    goto :goto_1e2

    :cond_1e1
    move-object v1, v2

    :goto_1e2
    invoke-virtual {v1, v0}, Lmh/p;->d(Ljava/util/List;)V

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/c;->c0:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_1f0

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/c;

    goto :goto_1f1

    :cond_1f0
    move-object v1, v2

    :goto_1f1
    instance-of v3, v1, Loh/j1;

    if-eqz v3, :cond_1f8

    move-object v2, v1

    check-cast v2, Loh/j1;

    :cond_1f8
    if-eqz v2, :cond_227

    sget-object v1, Lag/g0;->c:Lcc/n;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    new-instance v1, Lstudio/scillarium/ottnavigator/c$j;

    invoke-direct {v1, v2, v0}, Lstudio/scillarium/ottnavigator/c$j;-><init>(Loh/j1;Ljava/util/ArrayList;)V

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-gtz v0, :cond_21c

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_227

    :cond_21c
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_227
    :goto_227
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c;->g0:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->c()V

    return-void
.end method

.method public final i0(Llh/b;ZLjg/n0;Lsh/x;)V
    .registers 14
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SetTextI18n"
        }
    .end annotation

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/c;->W()V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    const/4 v1, 0x0

    if-nez v0, :cond_9

    move-object v0, v1

    :cond_9
    iget-object v0, v0, Lstudio/scillarium/ottnavigator/c$d;->e:Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    new-instance v8, Lkotlin/jvm/internal/a0;

    invoke-direct {v8}, Lkotlin/jvm/internal/a0;-><init>()V

    iput-object p4, v8, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    const p4, 0x7f13032d

    const/16 v0, 0x8

    if-eqz p2, :cond_62

    iget-object v3, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez v3, :cond_22

    move-object v3, v1

    :cond_22
    iget-object v3, v3, Lstudio/scillarium/ottnavigator/c$d;->g:Landroid/widget/TextView;

    const v4, 0x7f13018e

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    iget-object v3, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez v3, :cond_2f

    move-object v3, v1

    :cond_2f
    iget-object v3, v3, Lstudio/scillarium/ottnavigator/c$d;->h:Landroid/widget/TextView;

    const v4, 0x7f13018f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-boolean v3, Lah/e2;->b:Z

    if-eqz v3, :cond_4c

    iget-object p4, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez p4, :cond_45

    move-object p4, v1

    :cond_45
    iget-object p4, p4, Lstudio/scillarium/ottnavigator/c$d;->f:Landroid/widget/Button;

    invoke-virtual {p4, v0}, Landroid/view/View;->setVisibility(I)V

    goto/16 :goto_16e

    :cond_4c
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez v0, :cond_51

    move-object v0, v1

    :cond_51
    iget-object v0, v0, Lstudio/scillarium/ottnavigator/c$d;->f:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez v0, :cond_5b

    move-object v0, v1

    :cond_5b
    iget-object v0, v0, Lstudio/scillarium/ottnavigator/c$d;->f:Landroid/widget/Button;

    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_16e

    :cond_62
    sget v3, Ljg/a;->b:I

    const/4 v4, 0x1

    and-int/2addr v3, v4

    const-string v5, ""

    const-string v6, "\u2026"

    const v7, 0x7f1302eb

    if-ne v3, v4, :cond_a3

    iget-object p4, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez p4, :cond_74

    move-object p4, v1

    :cond_74
    iget-object p4, p4, Lstudio/scillarium/ottnavigator/c$d;->g:Landroid/widget/TextView;

    invoke-interface {p3}, Ljg/n0;->b()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_86

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    :cond_86
    invoke-virtual {v2, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p4, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez p4, :cond_92

    move-object p4, v1

    :cond_92
    iget-object p4, p4, Lstudio/scillarium/ottnavigator/c$d;->h:Landroid/widget/TextView;

    invoke-virtual {p4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p4, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez p4, :cond_9c

    move-object p4, v1

    :cond_9c
    iget-object p4, p4, Lstudio/scillarium/ottnavigator/c$d;->f:Landroid/widget/Button;

    invoke-virtual {p4, v0}, Landroid/view/View;->setVisibility(I)V

    goto/16 :goto_16e

    :cond_a3
    sget v3, Ljg/a;->b:I

    const/4 v4, 0x2

    and-int/2addr v3, v4

    if-ne v3, v4, :cond_ab

    goto/16 :goto_12d

    :cond_ab
    sget v3, Ljg/a;->b:I

    const/16 v4, 0x100

    and-int/2addr v3, v4

    if-ne v3, v4, :cond_12d

    sget-object v3, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->e()Z

    move-result v3

    if-eqz v3, :cond_12d

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f13032c

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Log/a0;->c:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_cd
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_ed

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Log/a0$a;

    iget-object v5, v5, Log/a0$a;->j:Log/m;

    if-eqz v5, :cond_de

    goto :goto_df

    :cond_de
    move-object v5, v1

    :goto_df
    invoke-virtual {v5}, Log/m;->y()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_e6

    goto :goto_cd

    :cond_e6
    const-string v6, " "

    invoke-static {v3, v6, v5}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_cd

    :cond_ed
    iget-object v4, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez v4, :cond_f2

    move-object v4, v1

    :cond_f2
    iget-object v4, v4, Lstudio/scillarium/ottnavigator/c$d;->g:Landroid/widget/TextView;

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v3, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez v3, :cond_fc

    move-object v3, v1

    :cond_fc
    iget-object v3, v3, Lstudio/scillarium/ottnavigator/c$d;->h:Landroid/widget/TextView;

    const v4, 0x7f13032b

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-boolean v3, Lah/e2;->b:Z

    if-eqz v3, :cond_118

    iget-object p4, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez p4, :cond_112

    move-object p4, v1

    :cond_112
    iget-object p4, p4, Lstudio/scillarium/ottnavigator/c$d;->f:Landroid/widget/Button;

    invoke-virtual {p4, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_16e

    :cond_118
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez v0, :cond_11d

    move-object v0, v1

    :cond_11d
    iget-object v0, v0, Lstudio/scillarium/ottnavigator/c$d;->f:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez v0, :cond_127

    move-object v0, v1

    :cond_127
    iget-object v0, v0, Lstudio/scillarium/ottnavigator/c$d;->f:Landroid/widget/Button;

    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setText(I)V

    goto :goto_16e

    :cond_12d
    :goto_12d
    iget-object p4, v8, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    if-nez p4, :cond_13c

    new-instance p4, Lsh/x;

    invoke-virtual {p0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-direct {p4, v2}, Lsh/x;-><init>(Landroid/app/Activity;)V

    iput-object p4, v8, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    :cond_13c
    iget-object p4, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez p4, :cond_141

    move-object p4, v1

    :cond_141
    iget-object p4, p4, Lstudio/scillarium/ottnavigator/c$d;->g:Landroid/widget/TextView;

    invoke-interface {p3}, Ljg/n0;->b()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_153

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    :cond_153
    invoke-virtual {v2, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p4, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez p4, :cond_15f

    move-object p4, v1

    :cond_15f
    iget-object p4, p4, Lstudio/scillarium/ottnavigator/c$d;->h:Landroid/widget/TextView;

    invoke-virtual {p4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p4, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez p4, :cond_169

    move-object p4, v1

    :cond_169
    iget-object p4, p4, Lstudio/scillarium/ottnavigator/c$d;->f:Landroid/widget/Button;

    invoke-virtual {p4, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_16e
    new-instance v3, Ljg/v;

    move-object v5, p0

    move-object v6, p1

    move v4, p2

    move-object v7, p3

    invoke-direct/range {v3 .. v8}, Ljg/v;-><init>(ZLstudio/scillarium/ottnavigator/c;Llh/b;Ljg/n0;Lkotlin/jvm/internal/a0;)V

    iget-object p1, v5, Lstudio/scillarium/ottnavigator/c;->Z:Llh/e;

    if-nez p1, :cond_17c

    goto :goto_17d

    :cond_17c
    move-object v1, p1

    :goto_17d
    const-wide/16 p1, 0x64

    invoke-virtual {v1, v3, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    iput-object v3, v5, Lstudio/scillarium/ottnavigator/c;->a0:Ljg/v;

    return-void
.end method

.method public final j0(Llh/b;)V
    .registers 4

    const/4 v0, 0x0

    const/4 v1, 0x6

    invoke-static {p0, v0, v0, v1}, Lstudio/scillarium/ottnavigator/c;->k0(Lstudio/scillarium/ottnavigator/c;ZZI)V

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/c;->W()V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez v0, :cond_d

    const/4 v0, 0x0

    :cond_d
    iget-object v0, v0, Lstudio/scillarium/ottnavigator/c$d;->e:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0}, Landroidx/fragment/app/c;->q()Z

    move-result v0

    if-nez v0, :cond_1b

    return-void

    :cond_1b
    invoke-virtual {p0}, Landroidx/fragment/app/c;->i()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    new-instance v1, Landroidx/fragment/app/a;

    invoke-direct {v1, v0}, Landroidx/fragment/app/a;-><init>(Landroidx/fragment/app/FragmentManager;)V

    const v0, 0x7f0a0591

    invoke-virtual {v1, v0, p1}, Landroidx/fragment/app/g;->d(ILandroidx/fragment/app/c;)V

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroidx/fragment/app/a;->f(Z)I

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/c;->c0:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0, p1}, Lstudio/scillarium/ottnavigator/c;->n0(Landroidx/fragment/app/c;)V

    return-void
.end method

.method public final l0(Ljava/lang/String;Llh/b;ZLjg/n0;)V
    .registers 16

    const-string v0, "to "

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "main"

    invoke-static {v1, v0}, Log/b0;->m(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "menu"

    invoke-static {v0, p1}, Log/b0;->k(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz p3, :cond_46

    sget-object v3, Log/a0;->c:Ljava/util/List;

    check-cast v3, Ljava/lang/Iterable;

    instance-of v4, v3, Ljava/util/Collection;

    if-eqz v4, :cond_27

    move-object v4, v3

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_27

    goto :goto_44

    :cond_27
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_44

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Log/a0$a;

    iget-object v4, v4, Log/a0$a;->j:Log/m;

    if-eqz v4, :cond_3c

    goto :goto_3d

    :cond_3c
    move-object v4, v1

    :goto_3d
    invoke-virtual {v4}, Log/m;->t()Z

    move-result v4

    if-eqz v4, :cond_2b

    goto :goto_46

    :cond_44
    :goto_44
    const/4 v3, 0x1

    goto :goto_47

    :cond_46
    :goto_46
    const/4 v3, 0x0

    :goto_47
    if-nez v3, :cond_51

    invoke-interface {p4}, Ljg/n0;->a()Z

    move-result v4

    if-nez v4, :cond_51

    const/4 p3, 0x0

    const/4 v3, 0x1

    :cond_51
    if-eqz v3, :cond_ae

    invoke-interface {p4}, Ljg/n0;->a()Z

    move-result v3

    xor-int/2addr v3, v0

    const-wide v4, 0xbc4e00000000L

    sget-object v6, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v4, v5, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide v7, 0xbc6000000000L

    invoke-static {v7, v8, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-wide v7, 0xbc6a00000000L

    invoke-static {v7, v8, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const-wide v9, 0xbc7900000000L

    invoke-static {v9, v10, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v9, 0x6

    new-array v10, v9, [Ljava/lang/Object;

    aput-object v5, v10, v2

    aput-object p1, v10, v0

    const/4 p1, 0x2

    aput-object v7, v10, p1

    const/4 p1, 0x3

    aput-object v8, v10, p1

    const/4 p1, 0x4

    aput-object v6, v10, p1

    const/4 p1, 0x5

    aput-object v3, v10, p1

    invoke-static {v4, v10}, Log/b0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p0, v2, v2, v9}, Lstudio/scillarium/ottnavigator/c;->k0(Lstudio/scillarium/ottnavigator/c;ZZI)V

    invoke-virtual {p0, p2, p3, p4, v1}, Lstudio/scillarium/ottnavigator/c;->i0(Llh/b;ZLjg/n0;Lsh/x;)V

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez p1, :cond_a7

    goto :goto_a8

    :cond_a7
    move-object v1, p1

    :goto_a8
    iget-object p1, v1, Lstudio/scillarium/ottnavigator/c$d;->e:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    return-void

    :cond_ae
    invoke-virtual {p0, p2}, Lstudio/scillarium/ottnavigator/c;->j0(Llh/b;)V

    return-void
.end method

.method public final m0(ZZ)V
    .registers 7

    new-instance v0, Ljg/q;

    invoke-direct {v0, p2, p0}, Ljg/q;-><init>(ZLstudio/scillarium/ottnavigator/c;)V

    if-eqz p1, :cond_37

    :try_start_7
    sget-object p1, Lag/g0;->c:Lcc/n;

    const/4 p1, -0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p1

    new-instance v1, Lstudio/scillarium/ottnavigator/c$l;

    invoke-direct {v1, v0}, Lstudio/scillarium/ottnavigator/c$l;-><init>(Ljg/q;)V

    const-wide/16 v2, 0x0

    cmp-long v0, p1, v2

    if-gtz v0, :cond_2b

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :catch_29
    move-exception p1

    goto :goto_3b

    :cond_2b
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_37
    invoke-virtual {v0}, Ljg/q;->invoke()Ljava/lang/Object;
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_3a} :catch_29

    return-void

    :goto_3b
    const/4 p2, 0x0

    invoke-static {p1, p2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

.method public final n0(Landroidx/fragment/app/c;)V
    .registers 4

    instance-of p1, p1, Loh/j1;

    const/16 v0, 0x8

    const/4 v1, 0x0

    if-eqz p1, :cond_12

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/c;->i0:Lmh/p;

    if-eqz p1, :cond_c

    move-object v1, p1

    :cond_c
    iget-object p1, v1, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_12
    iget-object p1, p0, Lstudio/scillarium/ottnavigator/c;->i0:Lmh/p;

    if-eqz p1, :cond_17

    move-object v1, p1

    :cond_17
    iget-object p1, v1, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/c;->l0:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_28

    const/4 v0, 0x0

    :cond_28
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public final o0()V
    .registers 6
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SetTextI18n"
        }
    .end annotation

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    sget-boolean v2, Lvh/j1;->a:Z

    invoke-static {v0, v1, v2}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lvh/n;->a:Lag/x;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v3, Lag/g0;->a:J

    add-long/2addr v1, v3

    sub-long/2addr v1, v3

    sget-wide v3, Lag/g0;->b:J

    add-long/2addr v1, v3

    sget-object v3, Lvh/n;->a:Lag/x;

    iget-object v3, v3, Lag/x;->b:Lag/x$a;

    invoke-virtual {v3}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/text/SimpleDateFormat;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/text/Format;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    const/4 v3, 0x0

    if-nez v2, :cond_34

    move-object v2, v3

    :cond_34
    iget-object v2, v2, Lstudio/scillarium/ottnavigator/c$d;->j:Landroid/widget/TextView;

    if-eqz v2, :cond_3b

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3b
    iget-object v2, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez v2, :cond_40

    move-object v2, v3

    :cond_40
    iget-object v2, v2, Lstudio/scillarium/ottnavigator/c$d;->k:Landroid/widget/TextView;

    if-eqz v2, :cond_47

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_47
    iget-object v2, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez v2, :cond_4c

    move-object v2, v3

    :cond_4c
    iget-object v2, v2, Lstudio/scillarium/ottnavigator/c$d;->i:Landroid/widget/TextView;

    if-eqz v2, :cond_53

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_53
    iget-object v2, p0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez v2, :cond_58

    goto :goto_59

    :cond_58
    move-object v3, v2

    :goto_59
    iget-object v2, v3, Lstudio/scillarium/ottnavigator/c$d;->d:Landroid/widget/TextView;

    if-eqz v2, :cond_74

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  \u00b7  "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_74
    return-void
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 5

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/c;->E:Z

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v1, v2, :cond_15

    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    if-eq p1, v0, :cond_12

    const/4 v0, 0x2

    if-ne p1, v0, :cond_11

    goto :goto_12

    :cond_11
    return-void

    :cond_12
    :goto_12
    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/c;->X()V

    :cond_15
    return-void
.end method

.method public final x(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 21

    move-object/from16 v0, p0

    invoke-super/range {p0 .. p3}, Llh/b;->x(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return-object v2

    :cond_a
    new-instance v3, Llh/e;

    invoke-virtual {v0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    invoke-direct {v3, v4}, Llh/e;-><init>(Landroid/app/Activity;)V

    iput-object v3, v0, Lstudio/scillarium/ottnavigator/c;->Z:Llh/e;

    new-instance v3, Lstudio/scillarium/ottnavigator/c$d;

    invoke-virtual {v0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    move-object v5, v1

    check-cast v5, Landroid/view/ViewGroup;

    invoke-direct {v3, v5, v4}, Lstudio/scillarium/ottnavigator/c$d;-><init>(Landroid/view/ViewGroup;Landroidx/fragment/app/FragmentActivity;)V

    iput-object v3, v0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    new-instance v6, Lmh/p;

    const v3, 0x7f0a1071

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Landroidx/recyclerview/widget/RecyclerView;

    new-instance v8, Lstudio/scillarium/ottnavigator/c$a;

    invoke-direct {v8, v0, v2}, Lstudio/scillarium/ottnavigator/c$a;-><init>(Lstudio/scillarium/ottnavigator/c;Ljava/lang/Integer;)V

    new-instance v13, Lah/v4;

    const/4 v3, 0x2

    invoke-direct {v13, v3}, Lah/v4;-><init>(I)V

    const/4 v15, 0x0

    const/16 v16, 0x67c

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    invoke-direct/range {v6 .. v16}, Lmh/p;-><init>(Landroidx/recyclerview/widget/RecyclerView;Lmh/b;Lmh/s;Landroid/view/View$OnKeyListener;Lpc/l;Lpc/p;Lpc/l;III)V

    iput-object v6, v0, Lstudio/scillarium/ottnavigator/c;->i0:Lmh/p;

    iget-object v4, v0, Lstudio/scillarium/ottnavigator/c;->l0:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_58

    const/4 v4, 0x0

    goto :goto_5a

    :cond_58
    const/16 v4, 0x8

    :goto_5a
    iget-object v6, v6, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v6, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object v4, v0, Lstudio/scillarium/ottnavigator/c;->i0:Lmh/p;

    if-eqz v4, :cond_64

    goto :goto_65

    :cond_64
    move-object v4, v2

    :goto_65
    const/4 v6, 0x4

    invoke-virtual {v4, v6, v5}, Lmh/p;->j(IZ)V

    iget-object v4, v0, Lstudio/scillarium/ottnavigator/c;->i0:Lmh/p;

    if-eqz v4, :cond_6e

    goto :goto_6f

    :cond_6e
    move-object v4, v2

    :goto_6f
    invoke-static {}, Lstudio/scillarium/ottnavigator/c$b;->values()[Lstudio/scillarium/ottnavigator/c$b;

    move-result-object v6

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    array-length v8, v6

    const/4 v9, 0x0

    :goto_7a
    if-ge v9, v8, :cond_8c

    aget-object v10, v6, v9

    iget-object v11, v10, Lstudio/scillarium/ottnavigator/c$b;->a:Lpc/a;

    invoke-interface {v11}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v11

    if-eqz v11, :cond_89

    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_89
    add-int/lit8 v9, v9, 0x1

    goto :goto_7a

    :cond_8c
    invoke-virtual {v4, v7}, Lmh/p;->i(Ljava/util/List;)V

    new-instance v4, Lch/g;

    invoke-direct {v4, v0, v3}, Lch/g;-><init>(Ljava/lang/Object;I)V

    iget-object v6, v0, Lstudio/scillarium/ottnavigator/c;->j0:Ljava/util/EnumMap;

    sget-object v7, Lstudio/scillarium/ottnavigator/c$b;->d:Lstudio/scillarium/ottnavigator/c$b;

    invoke-virtual {v6, v7, v4}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lch/h;

    const/4 v7, 0x1

    invoke-direct {v4, v0, v7}, Lch/h;-><init>(Ljava/lang/Object;I)V

    sget-object v8, Lstudio/scillarium/ottnavigator/c$b;->e:Lstudio/scillarium/ottnavigator/c$b;

    invoke-virtual {v6, v8, v4}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Ljg/f;

    invoke-direct {v4, v0, v7}, Ljg/f;-><init>(Ljava/lang/Object;I)V

    sget-object v8, Lstudio/scillarium/ottnavigator/c$b;->f:Lstudio/scillarium/ottnavigator/c$b;

    invoke-virtual {v6, v8, v4}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lch/j;

    invoke-direct {v4, v0, v7}, Lch/j;-><init>(Ljava/lang/Object;I)V

    sget-object v8, Lstudio/scillarium/ottnavigator/c$b;->g:Lstudio/scillarium/ottnavigator/c$b;

    invoke-virtual {v6, v8, v4}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lah/r4;

    invoke-direct {v4, v0, v3}, Lah/r4;-><init>(Ljava/lang/Object;I)V

    sget-object v8, Lstudio/scillarium/ottnavigator/c$b;->h:Lstudio/scillarium/ottnavigator/c$b;

    invoke-virtual {v6, v8, v4}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Ljg/i;

    invoke-direct {v4, v0, v5}, Ljg/i;-><init>(Lstudio/scillarium/ottnavigator/c;I)V

    sget-object v8, Lstudio/scillarium/ottnavigator/c$b;->i:Lstudio/scillarium/ottnavigator/c$b;

    invoke-virtual {v6, v8, v4}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Ljg/j;

    invoke-direct {v4, v0, v5}, Ljg/j;-><init>(Lstudio/scillarium/ottnavigator/c;I)V

    sget-object v8, Lstudio/scillarium/ottnavigator/c$b;->j:Lstudio/scillarium/ottnavigator/c$b;

    invoke-virtual {v6, v8, v4}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Ljg/k;

    invoke-direct {v4, v0, v5}, Ljg/k;-><init>(Lstudio/scillarium/ottnavigator/c;I)V

    sget-object v8, Lstudio/scillarium/ottnavigator/c$b;->k:Lstudio/scillarium/ottnavigator/c$b;

    invoke-virtual {v6, v8, v4}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lah/e4;

    invoke-direct {v4, v0, v7}, Lah/e4;-><init>(Ljava/lang/Object;I)V

    sget-object v8, Lstudio/scillarium/ottnavigator/c$b;->l:Lstudio/scillarium/ottnavigator/c$b;

    invoke-virtual {v6, v8, v4}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Ljg/w;

    invoke-direct {v4, v0, v5}, Ljg/w;-><init>(Ljava/lang/Object;I)V

    sget-object v8, Lstudio/scillarium/ottnavigator/c$b;->m:Lstudio/scillarium/ottnavigator/c$b;

    invoke-virtual {v6, v8, v4}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lah/b0;

    const/4 v8, 0x3

    invoke-direct {v4, v0, v8}, Lah/b0;-><init>(Ljava/lang/Object;I)V

    sget-object v8, Lstudio/scillarium/ottnavigator/c$b;->n:Lstudio/scillarium/ottnavigator/c$b;

    invoke-virtual {v6, v8, v4}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lah/k4;

    invoke-direct {v4, v0, v3}, Lah/k4;-><init>(Ljava/lang/Object;I)V

    sget-object v8, Lstudio/scillarium/ottnavigator/c$b;->o:Lstudio/scillarium/ottnavigator/c$b;

    invoke-virtual {v6, v8, v4}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v4, v0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez v4, :cond_110

    move-object v4, v2

    :cond_110
    iget-object v4, v4, Lstudio/scillarium/ottnavigator/c$d;->f:Landroid/widget/Button;

    new-instance v6, Lcom/applovin/impl/mediation/debugger/ui/testmode/e;

    invoke-direct {v6, v0, v7}, Lcom/applovin/impl/mediation/debugger/ui/testmode/e;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v4, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v4, v0, Lstudio/scillarium/ottnavigator/c;->g0:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;

    invoke-virtual {v6}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->a()V

    sget-boolean v6, Lstudio/scillarium/ottnavigator/MainActivity;->p:Z

    iget-object v6, v0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez v6, :cond_12c

    move-object v6, v2

    :cond_12c
    iget-object v6, v6, Lstudio/scillarium/ottnavigator/c$d;->l:Landroid/widget/GridLayout;

    invoke-virtual {v6}, Landroid/view/View;->requestFocus()Z

    iget-object v6, v0, Lstudio/scillarium/ottnavigator/c;->Z:Llh/e;

    if-nez v6, :cond_136

    move-object v6, v2

    :cond_136
    new-instance v8, Lstudio/scillarium/ottnavigator/c$f;

    invoke-direct {v8, v0}, Lstudio/scillarium/ottnavigator/c$f;-><init>(Lstudio/scillarium/ottnavigator/c;)V

    invoke-virtual {v6, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    iget-object v6, v0, Lstudio/scillarium/ottnavigator/c;->Z:Llh/e;

    if-nez v6, :cond_143

    move-object v6, v2

    :cond_143
    new-instance v8, Lstudio/scillarium/ottnavigator/c$g;

    invoke-direct {v8, v0}, Lstudio/scillarium/ottnavigator/c$g;-><init>(Lstudio/scillarium/ottnavigator/c;)V

    const-wide/16 v9, 0x4e20

    invoke-virtual {v6, v8, v9, v10}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    sget-boolean v6, Lkg/v0$a;->n:Z

    if-eqz v6, :cond_164

    sget-object v6, Lstudio/scillarium/ottnavigator/a;->d:Landroidx/lifecycle/x;

    invoke-virtual {v0}, Landroidx/fragment/app/c;->n()Lj1/t;

    move-result-object v8

    new-instance v9, Lhh/e0;

    invoke-direct {v9, v0, v7}, Lhh/e0;-><init>(Ljava/lang/Object;I)V

    new-instance v10, Lstudio/scillarium/ottnavigator/c$k;

    invoke-direct {v10, v9}, Lstudio/scillarium/ottnavigator/c$k;-><init>(Lpc/l;)V

    invoke-virtual {v6, v8, v10}, Landroidx/lifecycle/w;->e(Lj1/t;Lstudio/scillarium/ottnavigator/c$k;)V

    :cond_164
    iget-object v6, v0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez v6, :cond_169

    move-object v6, v2

    :cond_169
    iget-object v6, v6, Lstudio/scillarium/ottnavigator/c$d;->o:Landroid/widget/ImageView;

    invoke-virtual {v0, v6}, Lstudio/scillarium/ottnavigator/c;->U(Landroid/widget/ImageView;)V

    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x1c

    if-lt v6, v8, :cond_1ae

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v8, 0x657400000000L

    sget-object v6, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v8, v9, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v4, v4, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->e:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Iterable;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_18f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1ae

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcc/j;

    iget-object v6, v6, Lcc/j;->a:Ljava/lang/Object;

    check-cast v6, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;

    invoke-virtual {v6}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getHolder()Landroid/view/View;

    move-result-object v6

    new-instance v8, Ljg/r;

    invoke-direct {v8, v0}, Ljg/r;-><init>(Lstudio/scillarium/ottnavigator/c;)V

    invoke-virtual {v6, v8}, Landroid/view/View;->addOnUnhandledKeyEventListener(Landroid/view/View$OnUnhandledKeyEventListener;)V

    sget-object v6, Lcc/r;->a:Lcc/r;

    goto :goto_18f

    :cond_1ae
    const v4, 0x7f0a0ab8

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;

    if-eqz v4, :cond_204

    sget-boolean v6, Lvh/m1;->a:Z

    const/16 v6, 0x20

    invoke-static {v6}, Lvh/m1;->m(I)I

    move-result v6

    invoke-virtual {v4, v6}, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->setItemSizePx(I)V

    sget-object v6, Lstudio/scillarium/ottnavigator/a;->c:Landroidx/lifecycle/x;

    invoke-virtual {v0}, Landroidx/fragment/app/c;->n()Lj1/t;

    move-result-object v8

    new-instance v9, Ljg/h;

    invoke-direct {v9, v5, v4, v0}, Ljg/h;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v5, Lstudio/scillarium/ottnavigator/c$k;

    invoke-direct {v5, v9}, Lstudio/scillarium/ottnavigator/c$k;-><init>(Lpc/l;)V

    invoke-virtual {v6, v8, v5}, Landroidx/lifecycle/w;->e(Lj1/t;Lstudio/scillarium/ottnavigator/c$k;)V

    const/4 v5, 0x5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    const-wide/16 v8, 0x3e8

    long-to-double v8, v8

    mul-double v5, v5, v8

    double-to-long v5, v5

    new-instance v10, Ldh/g;

    invoke-direct {v10, v4, v3}, Ldh/g;-><init>(Ljava/lang/Object;I)V

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    mul-double v3, v3, v8

    double-to-long v3, v3

    iget-object v7, v0, Lstudio/scillarium/ottnavigator/c;->Z:Llh/e;

    if-nez v7, :cond_1fb

    goto :goto_1fc

    :cond_1fb
    move-object v2, v7

    :goto_1fc
    new-instance v7, Ljg/c0;

    invoke-direct {v7, v10, v0, v5, v6}, Ljg/c0;-><init>(Ldh/g;Lstudio/scillarium/ottnavigator/c;J)V

    invoke-virtual {v2, v7, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_204
    return-object v1
.end method

###### Class studio.scillarium.ottnavigator.c.a (studio.scillarium.ottnavigator.c$a)
.class public final Lstudio/scillarium/ottnavigator/c$a;
.super Ljava/lang/Object;

# interfaces
.implements Lmh/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lmh/b<",
        "Lstudio/scillarium/ottnavigator/c$c;",
        "Lstudio/scillarium/ottnavigator/c$b;",
        ">;"
    }
.end annotation


# instance fields
.field public final a:Lstudio/scillarium/ottnavigator/c;

.field public final b:I


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/c;Ljava/lang/Integer;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/c$a;->a:Lstudio/scillarium/ottnavigator/c;

    if-eqz p2, :cond_c

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_23

    :cond_c
    sget-object p2, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/c;->k0:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_20

    const p1, 0x7f0d0135

    goto :goto_23

    :cond_20
    const p1, 0x7f0d0134

    :goto_23
    iput p1, p0, Lstudio/scillarium/ottnavigator/c$a;->b:I

    return-void
.end method


# virtual methods
.method public final a(Landroidx/recyclerview/widget/RecyclerView$d0;Ljava/lang/Object;)V
    .registers 8

    check-cast p1, Lstudio/scillarium/ottnavigator/c$c;

    check-cast p2, Lstudio/scillarium/ottnavigator/c$b;

    iget-object v0, p2, Lstudio/scillarium/ottnavigator/c$b;->a:Lpc/a;

    iget-object v1, p2, Lstudio/scillarium/ottnavigator/c$b;->b:Lpc/a;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    instance-of v2, v0, Ljava/lang/Integer;

    if-eqz v2, :cond_1e

    sget-boolean v2, Lvh/m1;->a:Z

    iget-object v2, p1, Lstudio/scillarium/ottnavigator/c$c;->b:Lstudio/scillarium/icon/IconView;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-static {v2, v0}, Lvh/m1;->w(Lstudio/scillarium/icon/IconView;I)V

    goto :goto_29

    :cond_1e
    instance-of v2, v0, Lgg/a;

    if-eqz v2, :cond_29

    iget-object v2, p1, Lstudio/scillarium/ottnavigator/c$c;->b:Lstudio/scillarium/icon/IconView;

    check-cast v0, Lgg/a;

    invoke-virtual {v2, v0}, Lstudio/scillarium/icon/IconView;->setIcon-gaSuzFI(Lgg/a;)V

    :cond_29
    :goto_29
    iget-object v0, p1, Lstudio/scillarium/ottnavigator/c$c;->c:Landroid/widget/TextView;

    if-eqz v0, :cond_37

    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4c

    :cond_37
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v0, v2, :cond_4c

    iget-object v3, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    sget-object v4, Lt0/i0;->a:Ljava/util/WeakHashMap;

    if-lt v0, v2, :cond_4c

    invoke-static {v3, v1}, Lt0/i0$g;->c(Landroid/view/View;Ljava/lang/CharSequence;)V

    :cond_4c
    :goto_4c
    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance v1, Ljg/x;

    invoke-direct {v1, p0, p1, p2}, Ljg/x;-><init>(Lstudio/scillarium/ottnavigator/c$a;Lstudio/scillarium/ottnavigator/c$c;Lstudio/scillarium/ottnavigator/c$b;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public final b()I
    .registers 2

    iget v0, p0, Lstudio/scillarium/ottnavigator/c$a;->b:I

    return v0
.end method

.method public final c(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;
    .registers 4

    sget-object v0, Lyg/c;->d:Lyg/c$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lyg/c$a;->a()Lyg/c;

    move-result-object v0

    iget-boolean v0, v0, Lyg/c;->b:Z

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c$a;->a:Lstudio/scillarium/ottnavigator/c;

    invoke-virtual {v0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f0803da

    invoke-static {v1, v0}, Lcc/f;->d(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_1d
    new-instance v0, Lstudio/scillarium/ottnavigator/c$c;

    invoke-direct {v0, p1}, Lstudio/scillarium/ottnavigator/c$c;-><init>(Landroid/view/View;)V

    return-object v0
.end method

.method public final bridge synthetic d(Landroidx/recyclerview/widget/RecyclerView$d0;)V
    .registers 2

    check-cast p1, Lstudio/scillarium/ottnavigator/c$c;

    return-void
.end method

###### Class jg.x (jg.x)
.class public final synthetic Ljg/x;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/c$a;

.field public final synthetic b:Lstudio/scillarium/ottnavigator/c$c;

.field public final synthetic c:Lstudio/scillarium/ottnavigator/c$b;


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/c$a;Lstudio/scillarium/ottnavigator/c$c;Lstudio/scillarium/ottnavigator/c$b;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/x;->a:Lstudio/scillarium/ottnavigator/c$a;

    iput-object p2, p0, Ljg/x;->b:Lstudio/scillarium/ottnavigator/c$c;

    iput-object p3, p0, Ljg/x;->c:Lstudio/scillarium/ottnavigator/c$b;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 8

    iget-object v2, p0, Ljg/x;->a:Lstudio/scillarium/ottnavigator/c$a;

    iget-object p1, v2, Lstudio/scillarium/ottnavigator/c$a;->a:Lstudio/scillarium/ottnavigator/c;

    invoke-virtual {p1}, Landroidx/fragment/app/c;->n()Lj1/t;

    move-result-object v0

    invoke-virtual {v0}, Lj1/t;->b()V

    iget-object v0, v0, Lj1/t;->d:Landroidx/lifecycle/t;

    iget-object v0, v0, Landroidx/lifecycle/t;->d:Landroidx/lifecycle/k$b;

    sget-object v1, Landroidx/lifecycle/k$b;->e:Landroidx/lifecycle/k$b;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/k$b;->a(Landroidx/lifecycle/k$b;)Z

    move-result v0

    if-nez v0, :cond_18

    goto :goto_4b

    :cond_18
    invoke-virtual {p1}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    if-eqz v4, :cond_4b

    invoke-virtual {v4}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-eqz p1, :cond_25

    goto :goto_4b

    :cond_25
    new-instance v0, Ljg/y;

    const/4 v5, 0x0

    iget-object v1, p0, Ljg/x;->b:Lstudio/scillarium/ottnavigator/c$c;

    iget-object v3, p0, Ljg/x;->c:Lstudio/scillarium/ottnavigator/c$b;

    invoke-direct/range {v0 .. v5}, Ljg/y;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    sget-object p1, Lah/x3;->a:Lcc/n;

    invoke-static {}, Lah/x3;->a()Z

    move-result p1

    if-nez p1, :cond_48

    new-instance p1, Lah/i4;

    const/4 v1, 0x3

    invoke-direct {p1, v0, v1}, Lah/i4;-><init>(Ljava/lang/Object;I)V

    new-instance v0, Lah/f0;

    const/4 v1, 0x2

    invoke-direct {v0, p1, v1}, Lah/f0;-><init>(Ljava/lang/Object;I)V

    const/4 p1, 0x0

    invoke-static {v4, v1, p1, v0}, Lah/x3;->d(Landroid/app/Activity;IZLpc/a;)V

    return-void

    :cond_48
    invoke-virtual {v0}, Ljg/y;->invoke()Ljava/lang/Object;

    :cond_4b
    :goto_4b
    return-void
.end method

###### Class studio.scillarium.ottnavigator.c.b (studio.scillarium.ottnavigator.c$b)
.class public final enum Lstudio/scillarium/ottnavigator/c$b;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lstudio/scillarium/ottnavigator/c$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum d:Lstudio/scillarium/ottnavigator/c$b;

.field public static final enum e:Lstudio/scillarium/ottnavigator/c$b;

.field public static final enum f:Lstudio/scillarium/ottnavigator/c$b;

.field public static final enum g:Lstudio/scillarium/ottnavigator/c$b;

.field public static final enum h:Lstudio/scillarium/ottnavigator/c$b;

.field public static final enum i:Lstudio/scillarium/ottnavigator/c$b;

.field public static final enum j:Lstudio/scillarium/ottnavigator/c$b;

.field public static final enum k:Lstudio/scillarium/ottnavigator/c$b;

.field public static final enum l:Lstudio/scillarium/ottnavigator/c$b;

.field public static final enum m:Lstudio/scillarium/ottnavigator/c$b;

.field public static final enum n:Lstudio/scillarium/ottnavigator/c$b;

.field public static final enum o:Lstudio/scillarium/ottnavigator/c$b;

.field public static final synthetic p:[Lstudio/scillarium/ottnavigator/c$b;


# instance fields
.field public final a:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Z


# direct methods
.method static constructor <clinit>()V
    .registers 27

    new-instance v0, Lstudio/scillarium/ottnavigator/c$b;

    new-instance v1, Lah/r1;

    const/4 v2, 0x4

    invoke-direct {v1, v2}, Lah/r1;-><init>(I)V

    new-instance v3, Ldh/c;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Ldh/c;-><init>(I)V

    const-string v5, "Search"

    const/4 v6, 0x0

    invoke-direct {v0, v5, v6, v1, v3}, Lstudio/scillarium/ottnavigator/c$b;-><init>(Ljava/lang/String;ILpc/a;Lpc/a;)V

    sput-object v0, Lstudio/scillarium/ottnavigator/c$b;->d:Lstudio/scillarium/ottnavigator/c$b;

    new-instance v1, Lstudio/scillarium/ottnavigator/c$b;

    new-instance v3, Lah/q0;

    const/4 v5, 0x5

    invoke-direct {v3, v5}, Lah/q0;-><init>(I)V

    new-instance v7, Lah/a3;

    invoke-direct {v7, v5}, Lah/a3;-><init>(I)V

    const-string v8, "Live"

    invoke-direct {v1, v8, v4, v3, v7}, Lstudio/scillarium/ottnavigator/c$b;-><init>(Ljava/lang/String;ILpc/a;Lpc/a;)V

    sput-object v1, Lstudio/scillarium/ottnavigator/c$b;->e:Lstudio/scillarium/ottnavigator/c$b;

    new-instance v3, Lstudio/scillarium/ottnavigator/c$b;

    new-instance v7, Lah/s;

    invoke-direct {v7, v5}, Lah/s;-><init>(I)V

    new-instance v8, Lfh/e;

    const/4 v9, 0x2

    invoke-direct {v8, v9}, Lfh/e;-><init>(I)V

    const-string v10, "TvGuide"

    invoke-direct {v3, v10, v9, v7, v8}, Lstudio/scillarium/ottnavigator/c$b;-><init>(Ljava/lang/String;ILpc/a;Lpc/a;)V

    sput-object v3, Lstudio/scillarium/ottnavigator/c$b;->f:Lstudio/scillarium/ottnavigator/c$b;

    new-instance v7, Lstudio/scillarium/ottnavigator/c$b;

    new-instance v8, Lah/w;

    const/4 v10, 0x3

    invoke-direct {v8, v10}, Lah/w;-><init>(I)V

    new-instance v11, Lag/d0;

    invoke-direct {v11, v2}, Lag/d0;-><init>(I)V

    const-string v12, "Archive"

    invoke-direct {v7, v12, v10, v8, v11}, Lstudio/scillarium/ottnavigator/c$b;-><init>(Ljava/lang/String;ILpc/a;Lpc/a;)V

    sput-object v7, Lstudio/scillarium/ottnavigator/c$b;->g:Lstudio/scillarium/ottnavigator/c$b;

    new-instance v8, Lstudio/scillarium/ottnavigator/c$b;

    new-instance v11, Lag/e0;

    invoke-direct {v11, v5}, Lag/e0;-><init>(I)V

    new-instance v12, Lah/z;

    invoke-direct {v12, v10}, Lah/z;-><init>(I)V

    const-string v13, "Movies"

    invoke-direct {v8, v13, v2, v11, v12}, Lstudio/scillarium/ottnavigator/c$b;-><init>(Ljava/lang/String;ILpc/a;Lpc/a;)V

    sput-object v8, Lstudio/scillarium/ottnavigator/c$b;->h:Lstudio/scillarium/ottnavigator/c$b;

    new-instance v11, Lstudio/scillarium/ottnavigator/c$b;

    new-instance v12, Lah/q2;

    const/4 v13, 0x6

    invoke-direct {v12, v13}, Lah/q2;-><init>(I)V

    new-instance v14, Lah/x1;

    invoke-direct {v14, v2}, Lah/x1;-><init>(I)V

    const-string v15, "Series"

    invoke-direct {v11, v15, v5, v12, v14}, Lstudio/scillarium/ottnavigator/c$b;-><init>(Ljava/lang/String;ILpc/a;Lpc/a;)V

    sput-object v11, Lstudio/scillarium/ottnavigator/c$b;->i:Lstudio/scillarium/ottnavigator/c$b;

    new-instance v12, Lstudio/scillarium/ottnavigator/c$b;

    new-instance v14, Lah/s3;

    invoke-direct {v14, v5}, Lah/s3;-><init>(I)V

    new-instance v15, Lah/e;

    invoke-direct {v15, v13}, Lah/e;-><init>(I)V

    const/16 v16, 0x4

    const-string v2, "VOD"

    invoke-direct {v12, v2, v13, v14, v15}, Lstudio/scillarium/ottnavigator/c$b;-><init>(Ljava/lang/String;ILpc/a;Lpc/a;)V

    sput-object v12, Lstudio/scillarium/ottnavigator/c$b;->j:Lstudio/scillarium/ottnavigator/c$b;

    new-instance v2, Lstudio/scillarium/ottnavigator/c$b;

    new-instance v14, Lcg/y;

    invoke-direct {v14, v10}, Lcg/y;-><init>(I)V

    new-instance v15, Lbg/b;

    invoke-direct {v15, v10}, Lbg/b;-><init>(I)V

    const/16 v17, 0x5

    const-string v5, "Radio"

    const/16 v18, 0x0

    const/4 v6, 0x7

    invoke-direct {v2, v5, v6, v14, v15}, Lstudio/scillarium/ottnavigator/c$b;-><init>(Ljava/lang/String;ILpc/a;Lpc/a;)V

    sput-object v2, Lstudio/scillarium/ottnavigator/c$b;->k:Lstudio/scillarium/ottnavigator/c$b;

    new-instance v5, Lstudio/scillarium/ottnavigator/c$b;

    new-instance v14, Lbg/c;

    invoke-direct {v14, v9}, Lbg/c;-><init>(I)V

    new-instance v15, Ldh/c;

    invoke-direct {v15, v9}, Ldh/c;-><init>(I)V

    const-string v6, "Custom"

    const/16 v10, 0x8

    invoke-direct {v5, v6, v10, v14, v15}, Lstudio/scillarium/ottnavigator/c$b;-><init>(Ljava/lang/String;ILpc/a;Lpc/a;)V

    sput-object v5, Lstudio/scillarium/ottnavigator/c$b;->l:Lstudio/scillarium/ottnavigator/c$b;

    new-instance v6, Lstudio/scillarium/ottnavigator/c$b;

    new-instance v14, Lbg/b;

    invoke-direct {v14, v9}, Lbg/b;-><init>(I)V

    new-instance v15, Lbg/c;

    invoke-direct {v15, v4}, Lbg/c;-><init>(I)V

    const/16 v21, 0x1

    const-string v4, "QuickSwitch"

    const/16 v22, 0x8

    const/16 v10, 0x9

    invoke-direct {v6, v4, v10, v14, v15}, Lstudio/scillarium/ottnavigator/c$b;-><init>(Ljava/lang/String;ILpc/a;Lpc/a;)V

    sput-object v6, Lstudio/scillarium/ottnavigator/c$b;->m:Lstudio/scillarium/ottnavigator/c$b;

    new-instance v4, Lstudio/scillarium/ottnavigator/c$b;

    new-instance v14, Lgh/j;

    invoke-direct {v14, v9}, Lgh/j;-><init>(I)V

    new-instance v15, Lag/d;

    invoke-direct {v15, v13}, Lag/d;-><init>(I)V

    const/16 v23, 0x2

    const-string v9, "Settings"

    const/16 v24, 0x9

    const/16 v10, 0xa

    invoke-direct {v4, v9, v10, v14, v15}, Lstudio/scillarium/ottnavigator/c$b;-><init>(Ljava/lang/String;ILpc/a;Lpc/a;)V

    sput-object v4, Lstudio/scillarium/ottnavigator/c$b;->n:Lstudio/scillarium/ottnavigator/c$b;

    new-instance v9, Lstudio/scillarium/ottnavigator/c$b;

    new-instance v14, Lah/l;

    const/4 v15, 0x3

    invoke-direct {v14, v15}, Lah/l;-><init>(I)V

    new-instance v15, Lah/m0;

    const/4 v10, 0x7

    const/16 v25, 0xa

    invoke-direct {v15, v10}, Lah/m0;-><init>(I)V

    const-string v10, "Exit"

    const/16 v26, 0x6

    const/16 v13, 0xb

    invoke-direct {v9, v10, v13, v14, v15}, Lstudio/scillarium/ottnavigator/c$b;-><init>(Ljava/lang/String;ILpc/a;Lpc/a;)V

    sput-object v9, Lstudio/scillarium/ottnavigator/c$b;->o:Lstudio/scillarium/ottnavigator/c$b;

    const/16 v10, 0xc

    new-array v10, v10, [Lstudio/scillarium/ottnavigator/c$b;

    aput-object v0, v10, v18

    aput-object v1, v10, v21

    aput-object v3, v10, v23

    const/16 v20, 0x3

    aput-object v7, v10, v20

    aput-object v8, v10, v16

    aput-object v11, v10, v17

    aput-object v12, v10, v26

    const/16 v19, 0x7

    aput-object v2, v10, v19

    aput-object v5, v10, v22

    aput-object v6, v10, v24

    aput-object v4, v10, v25

    aput-object v9, v10, v13

    sput-object v10, Lstudio/scillarium/ottnavigator/c$b;->p:[Lstudio/scillarium/ottnavigator/c$b;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public constructor <init>(Ljava/lang/String;ILpc/a;Lpc/a;)V
    .registers 5

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lstudio/scillarium/ottnavigator/c$b;->a:Lpc/a;

    iput-object p4, p0, Lstudio/scillarium/ottnavigator/c$b;->b:Lpc/a;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lstudio/scillarium/ottnavigator/c$b;->c:Z

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lstudio/scillarium/ottnavigator/c$b;
    .registers 2

    const-class v0, Lstudio/scillarium/ottnavigator/c$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lstudio/scillarium/ottnavigator/c$b;

    return-object p0
.end method

.method public static values()[Lstudio/scillarium/ottnavigator/c$b;
    .registers 1

    sget-object v0, Lstudio/scillarium/ottnavigator/c$b;->p:[Lstudio/scillarium/ottnavigator/c$b;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lstudio/scillarium/ottnavigator/c$b;

    return-object v0
.end method

###### Class studio.scillarium.ottnavigator.c.C0349c (studio.scillarium.ottnavigator.c$c)
.class public final Lstudio/scillarium/ottnavigator/c$c;
.super Landroidx/recyclerview/widget/RecyclerView$d0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final b:Lstudio/scillarium/icon/IconView;

.field public final c:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$d0;-><init>(Landroid/view/View;)V

    const v0, 0x7f0a0c2f

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/icon/IconView;

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/c$c;->b:Lstudio/scillarium/icon/IconView;

    const v0, 0x7f0a0c30

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/c$c;->c:Landroid/widget/TextView;

    return-void
.end method

###### Class studio.scillarium.ottnavigator.c.d (studio.scillarium.ottnavigator.c$d)
.class public final Lstudio/scillarium/ottnavigator/c$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# instance fields
.field public final a:Landroid/view/View;

.field public final b:Landroid/widget/TextView;

.field public final c:Landroid/view/View;

.field public final d:Landroid/widget/TextView;

.field public final e:Landroid/view/View;

.field public final f:Landroid/widget/Button;

.field public final g:Landroid/widget/TextView;

.field public final h:Landroid/widget/TextView;

.field public final i:Landroid/widget/TextView;

.field public final j:Landroid/widget/TextView;

.field public final k:Landroid/widget/TextView;

.field public final l:Landroid/widget/GridLayout;

.field public final m:Landroid/widget/LinearLayout;

.field public final n:Landroid/view/View;

.field public final o:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;Landroidx/fragment/app/FragmentActivity;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x7f0a0b53

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/c$d;->a:Landroid/view/View;

    const v0, 0x7f0a0b54

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/c$d;->b:Landroid/widget/TextView;

    const v0, 0x7f0a0617

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/c$d;->c:Landroid/view/View;

    const v0, 0x7f0a0b55

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/c$d;->d:Landroid/widget/TextView;

    const v0, 0x7f0a1367

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/c$d;->e:Landroid/view/View;

    const v0, 0x7f0a1368

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/c$d;->f:Landroid/widget/Button;

    const v0, 0x7f0a136a

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/c$d;->g:Landroid/widget/TextView;

    const v0, 0x7f0a1369

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/c$d;->h:Landroid/widget/TextView;

    const v0, 0x7f0a05fa

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/c$d;->i:Landroid/widget/TextView;

    const v0, 0x7f0a0a53

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/c$d;->j:Landroid/widget/TextView;

    const v0, 0x7f0a0a3e

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/c$d;->k:Landroid/widget/TextView;

    const v0, 0x7f0a0a48

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/GridLayout;

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/c$d;->l:Landroid/widget/GridLayout;

    const v0, 0x7f0a0a39

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/c$d;->m:Landroid/widget/LinearLayout;

    sget-boolean v0, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-nez v0, :cond_9a

    sget-object v0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->k()Z

    move-result v0

    if-eqz v0, :cond_9a

    const/4 p2, 0x0

    goto :goto_ab

    :cond_9a
    sget-object v0, Lvf/a;->a:Lag/w;

    const v0, 0x7f0a0be2

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    sget-object v1, Lvf/a;->a:Lag/w;

    invoke-virtual {v1, v0, p2}, Lag/w;->o(Landroid/view/ViewGroup;Landroidx/fragment/app/FragmentActivity;)Landroid/view/View;

    move-result-object p2

    :goto_ab
    iput-object p2, p0, Lstudio/scillarium/ottnavigator/c$d;->n:Landroid/view/View;

    const p2, 0x7f0a016d

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/c$d;->o:Landroid/widget/ImageView;

    return-void
.end method

###### Class studio.scillarium.ottnavigator.c.e (studio.scillarium.ottnavigator.c$e)
.class public final Lstudio/scillarium/ottnavigator/c$e;
.super Ljava/lang/Object;

# interfaces
.implements Lah/d1$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/c;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/c;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/c$e;->a:Lstudio/scillarium/ottnavigator/c;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 1

    return-void
.end method

.method public final b(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public final c()V
    .registers 1

    return-void
.end method

.method public final d()V
    .registers 1

    return-void
.end method

.method public final e()V
    .registers 8

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Lstudio/scillarium/ottnavigator/c$e$a;

    iget-object v3, p0, Lstudio/scillarium/ottnavigator/c$e;->a:Lstudio/scillarium/ottnavigator/c;

    invoke-direct {v2, v3}, Lstudio/scillarium/ottnavigator/c$e$a;-><init>(Lstudio/scillarium/ottnavigator/c;)V

    const-wide/16 v4, 0x0

    cmp-long v6, v0, v4

    if-gtz v6, :cond_24

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_2f

    :cond_24
    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Handler;

    invoke-virtual {v4, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_2f
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    const-wide/16 v4, 0x3e8

    long-to-double v4, v4

    mul-double v1, v1, v4

    double-to-long v1, v1

    new-instance v4, Ldh/h;

    invoke-direct {v4, v3, v0}, Ldh/h;-><init>(Ljava/lang/Object;I)V

    invoke-static {v1, v2, v4}, Lag/g0;->c(JLpc/a;)V

    return-void
.end method

.method public final f()V
    .registers 1

    return-void
.end method

.method public final g()V
    .registers 7

    new-instance v0, Lsh/x;

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/c$e;->a:Lstudio/scillarium/ottnavigator/c;

    invoke-virtual {v1}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    invoke-direct {v0, v2, v4, v5}, Lsh/x;-><init>(Landroid/app/Activity;J)V

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    long-to-double v4, v4

    mul-double v2, v2, v4

    double-to-long v2, v2

    new-instance v4, Lstudio/scillarium/ottnavigator/c$e$b;

    invoke-direct {v4, v0, v1}, Lstudio/scillarium/ottnavigator/c$e$b;-><init>(Lsh/x;Lstudio/scillarium/ottnavigator/c;)V

    const-wide/16 v0, 0x0

    cmp-long v5, v2, v0

    if-gtz v5, :cond_37

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_37
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v4, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final h()V
    .registers 6

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    long-to-double v3, v3

    mul-double v1, v1, v3

    double-to-long v1, v1

    new-instance v3, Ljg/u;

    iget-object v4, p0, Lstudio/scillarium/ottnavigator/c$e;->a:Lstudio/scillarium/ottnavigator/c;

    invoke-direct {v3, v4, v0}, Ljg/u;-><init>(Lstudio/scillarium/ottnavigator/c;I)V

    invoke-static {v1, v2, v3}, Lag/g0;->c(JLpc/a;)V

    return-void
.end method

.method public final i()V
    .registers 6

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    long-to-double v3, v3

    mul-double v1, v1, v3

    double-to-long v1, v1

    new-instance v3, Ljg/s;

    iget-object v4, p0, Lstudio/scillarium/ottnavigator/c$e;->a:Lstudio/scillarium/ottnavigator/c;

    invoke-direct {v3, v4, v0}, Ljg/s;-><init>(Lstudio/scillarium/ottnavigator/c;I)V

    invoke-static {v1, v2, v3}, Lag/g0;->c(JLpc/a;)V

    return-void
.end method

.method public final j()V
    .registers 6

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    long-to-double v3, v3

    mul-double v1, v1, v3

    double-to-long v1, v1

    new-instance v3, Lah/p1;

    iget-object v4, p0, Lstudio/scillarium/ottnavigator/c$e;->a:Lstudio/scillarium/ottnavigator/c;

    invoke-direct {v3, v4, v0}, Lah/p1;-><init>(Ljava/lang/Object;I)V

    invoke-static {v1, v2, v3}, Lag/g0;->c(JLpc/a;)V

    return-void
.end method

.method public final k(Lng/h;)V
    .registers 2

    return-void
.end method

.method public final l(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    return-void
.end method

.method public final m()V
    .registers 7

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c$e;->a:Lstudio/scillarium/ottnavigator/c;

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/c;->g0:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->k()Z

    move-result v1

    if-eqz v1, :cond_37

    sget-object v1, Lag/g0;->c:Lcc/n;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Lstudio/scillarium/ottnavigator/c$e$c;

    invoke-direct {v3, v0}, Lstudio/scillarium/ottnavigator/c$e$c;-><init>(Lstudio/scillarium/ottnavigator/c;)V

    const-wide/16 v4, 0x0

    cmp-long v0, v1, v4

    if-gtz v0, :cond_2c

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_2c
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_37
    return-void
.end method

.method public final n(Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;)V
    .registers 2

    return-void
.end method

.method public final o()V
    .registers 6

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    long-to-double v2, v2

    mul-double v0, v0, v2

    double-to-long v0, v0

    new-instance v2, Lch/f;

    const/4 v3, 0x2

    iget-object v4, p0, Lstudio/scillarium/ottnavigator/c$e;->a:Lstudio/scillarium/ottnavigator/c;

    invoke-direct {v2, v4, v3}, Lch/f;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0, v1, v2}, Lag/g0;->c(JLpc/a;)V

    return-void
.end method

.method public final p()V
    .registers 1

    return-void
.end method

###### Class studio.scillarium.ottnavigator.c.e.a (studio.scillarium.ottnavigator.c$e$a)
.class public final Lstudio/scillarium/ottnavigator/c$e$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/c;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/c;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/c$e$a;->a:Lstudio/scillarium/ottnavigator/c;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c$e$a;->a:Lstudio/scillarium/ottnavigator/c;

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/c;->h0()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class studio.scillarium.ottnavigator.c.e.b (studio.scillarium.ottnavigator.c$e$b)
.class public final Lstudio/scillarium/ottnavigator/c$e$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lsh/x;

.field public final synthetic b:Lstudio/scillarium/ottnavigator/c;


# direct methods
.method public constructor <init>(Lsh/x;Lstudio/scillarium/ottnavigator/c;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/c$e$b;->a:Lsh/x;

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/c$e$b;->b:Lstudio/scillarium/ottnavigator/c;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c$e$b;->b:Lstudio/scillarium/ottnavigator/c;

    const/4 v1, 0x0

    :try_start_3
    iget-object v2, p0, Lstudio/scillarium/ottnavigator/c$e$b;->a:Lsh/x;

    invoke-virtual {v2}, Lsh/x;->b()V

    const/4 v2, 0x3

    const/4 v3, 0x0

    invoke-static {v0, v3, v3, v2}, Lstudio/scillarium/ottnavigator/c;->k0(Lstudio/scillarium/ottnavigator/c;ZZI)V

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez v2, :cond_12

    move-object v2, v1

    :cond_12
    iget-object v2, v2, Lstudio/scillarium/ottnavigator/c$d;->o:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Lstudio/scillarium/ottnavigator/c;->U(Landroid/widget/ImageView;)V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_17} :catch_18

    return-void

    :catch_18
    move-exception v0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class studio.scillarium.ottnavigator.c.e.RunnableC0350c (studio.scillarium.ottnavigator.c$e$c)
.class public final Lstudio/scillarium/ottnavigator/c$e$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/c;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/c;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/c$e$c;->a:Lstudio/scillarium/ottnavigator/c;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c$e$c;->a:Lstudio/scillarium/ottnavigator/c;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/c;->g0:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->b()V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_d} :catch_e

    return-void

    :catch_e
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class studio.scillarium.ottnavigator.c.f (studio.scillarium.ottnavigator.c$f)
.class public final Lstudio/scillarium/ottnavigator/c$f;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/c;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/c;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/c$f;->a:Lstudio/scillarium/ottnavigator/c;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c$f;->a:Lstudio/scillarium/ottnavigator/c;

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/c;->h0()V

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/c;->Z:Llh/e;

    if-nez v0, :cond_a

    const/4 v0, 0x0

    :cond_a
    const/16 v1, 0xa

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    long-to-double v3, v3

    mul-double v1, v1, v3

    double-to-long v1, v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

###### Class studio.scillarium.ottnavigator.c.g (studio.scillarium.ottnavigator.c$g)
.class public final Lstudio/scillarium/ottnavigator/c$g;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/c;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/c;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/c$g;->a:Lstudio/scillarium/ottnavigator/c;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 15

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c$g;->a:Lstudio/scillarium/ottnavigator/c;

    invoke-virtual {v0}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    if-eqz v1, :cond_7e

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-eqz v2, :cond_10

    goto/16 :goto_7e

    :cond_10
    iget-boolean v2, v0, Lstudio/scillarium/ottnavigator/c;->Y:Z

    const/4 v13, 0x0

    if-eqz v2, :cond_72

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->g:Lah/q5;

    invoke-virtual {v2}, Lah/q5;->g()Lcc/j;

    move-result-object v2

    if-eqz v2, :cond_72

    iget-object v3, v2, Lcc/j;->a:Ljava/lang/Object;

    check-cast v3, Lah/q5$a;

    iget-object v2, v2, Lcc/j;->b:Ljava/lang/Object;

    check-cast v2, Lng/e;

    sget-object v4, Lah/e2;->i:Lah/v1;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2}, Lah/v1;->h(Lng/e;)Z

    move-result v4

    if-eqz v4, :cond_3e

    sget-object v4, Lng/b;->a:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lng/c;

    goto :goto_40

    :cond_3e
    iget-object v4, v2, Lng/e;->f:Lng/c;

    :goto_40
    iget-boolean v5, v3, Lah/q5$a;->b:Z

    if-nez v5, :cond_67

    new-instance v5, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v4, :cond_4b

    iget-object v3, v4, Lng/c;->c:Ljava/lang/String;

    goto :goto_53

    :cond_4b
    iget-object v3, v2, Lng/e;->f:Lng/c;

    if-eqz v3, :cond_52

    iget-object v3, v3, Lng/c;->c:Ljava/lang/String;

    goto :goto_53

    :cond_52
    move-object v3, v13

    :goto_53
    iget-object v4, v2, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v5, v3, v4}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v11, 0x0

    const/16 v12, 0x3e0

    move-object v3, v2

    const/4 v2, 0x0

    const/4 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v1 .. v12}, Lnh/u$a;->a(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JLjava/util/Map;ZZII)V

    goto :goto_72

    :cond_67
    sget-object v5, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    new-instance v5, Lhh/p;

    const/4 v6, 0x1

    invoke-direct {v5, v6, v1, v4}, Lhh/p;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1, v2, v3, v5}, Lvh/h0;->f(Landroid/app/Activity;Lng/e;Lah/q5$a;Lpc/l;)V

    :cond_72
    :goto_72
    iget-object v0, v0, Lstudio/scillarium/ottnavigator/c;->Z:Llh/e;

    if-nez v0, :cond_77

    goto :goto_78

    :cond_77
    move-object v13, v0

    :goto_78
    const-wide/32 v0, 0xea60

    invoke-virtual {v13, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_7e
    :goto_7e
    return-void
.end method

###### Class studio.scillarium.ottnavigator.c.h (studio.scillarium.ottnavigator.c$h)
.class public final Lstudio/scillarium/ottnavigator/c$h;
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

.field public final synthetic b:Lstudio/scillarium/ottnavigator/c;

.field public final synthetic c:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Lstudio/scillarium/ottnavigator/c;Ljava/util/List;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/c$h;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/c$h;->b:Lstudio/scillarium/ottnavigator/c;

    iput-object p3, p0, Lstudio/scillarium/ottnavigator/c$h;->c:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c$h;->a:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_25

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/lifecycle/r;

    if-eqz v0, :cond_24

    invoke-interface {v0}, Landroidx/lifecycle/r;->getLifecycle()Landroidx/lifecycle/k;

    move-result-object v0

    if-eqz v0, :cond_24

    invoke-virtual {v0}, Landroidx/lifecycle/k;->b()Landroidx/lifecycle/k$b;

    move-result-object v0

    if-eqz v0, :cond_24

    sget-object v1, Landroidx/lifecycle/k$b;->e:Landroidx/lifecycle/k$b;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/k$b;->a(Landroidx/lifecycle/k$b;)Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_24

    goto :goto_25

    :catch_22
    move-exception v0

    goto :goto_2d

    :cond_24
    return-void

    :cond_25
    :goto_25
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c$h;->b:Lstudio/scillarium/ottnavigator/c;

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/c$h;->c:Ljava/util/List;

    invoke-static {v0, v1}, Lstudio/scillarium/ottnavigator/c;->T(Lstudio/scillarium/ottnavigator/c;Ljava/util/List;)V
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_2c} :catch_22

    return-void

    :goto_2d
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class studio.scillarium.ottnavigator.c.i (studio.scillarium.ottnavigator.c$i)
.class public final Lstudio/scillarium/ottnavigator/c$i;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lsh/x;

.field public final synthetic b:Ljava/util/List;

.field public final synthetic c:Lstudio/scillarium/ottnavigator/c;


# direct methods
.method public constructor <init>(Lsh/x;Ljava/util/List;Lstudio/scillarium/ottnavigator/c;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/c$i;->a:Lsh/x;

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/c$i;->b:Ljava/util/List;

    iput-object p3, p0, Lstudio/scillarium/ottnavigator/c$i;->c:Lstudio/scillarium/ottnavigator/c;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c$i;->b:Ljava/util/List;

    const/4 v1, 0x0

    :try_start_3
    iget-object v2, p0, Lstudio/scillarium/ottnavigator/c$i;->a:Lsh/x;

    invoke-virtual {v2}, Lsh/x;->b()V

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_c} :catch_31

    iget-object v3, p0, Lstudio/scillarium/ottnavigator/c$i;->c:Lstudio/scillarium/ottnavigator/c;

    if-eqz v2, :cond_33

    :try_start_10
    sget-boolean v0, Lvh/m1;->a:Z

    invoke-virtual {v3}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f130195

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v1}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    const/4 v2, 0x0

    iput-boolean v2, v0, Lah/i0;->g:Z

    return-void

    :catch_31
    move-exception v0

    goto :goto_40

    :cond_33
    new-instance v2, Lsh/h2;

    invoke-direct {v2, v0}, Lsh/h2;-><init>(Ljava/util/List;)V

    invoke-virtual {v3}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v2, v0}, Lsh/h2;->m(Landroid/app/Activity;)V
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_3f} :catch_31

    return-void

    :goto_40
    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class studio.scillarium.ottnavigator.c.j (studio.scillarium.ottnavigator.c$j)
.class public final Lstudio/scillarium/ottnavigator/c$j;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Loh/j1;

.field public final synthetic b:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Loh/j1;Ljava/util/ArrayList;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/c$j;->a:Loh/j1;

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/c$j;->b:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c$j;->a:Loh/j1;

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/c$j;->b:Ljava/util/ArrayList;

    invoke-interface {v0, v1}, Loh/j1;->a(Ljava/util/List;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class studio.scillarium.ottnavigator.c.k (studio.scillarium.ottnavigator.c$k)
.class public final synthetic Lstudio/scillarium/ottnavigator/c$k;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/lifecycle/y;
.implements Lkotlin/jvm/internal/h;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lpc/l;


# direct methods
.method public constructor <init>(Lpc/l;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/c$k;->a:Lpc/l;

    return-void
.end method


# virtual methods
.method public final synthetic a(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c$k;->a:Lpc/l;

    invoke-interface {v0, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    instance-of v0, p1, Landroidx/lifecycle/y;

    const/4 v1, 0x0

    if-eqz v0, :cond_18

    instance-of v0, p1, Lkotlin/jvm/internal/h;

    if-eqz v0, :cond_18

    invoke-interface {p0}, Lkotlin/jvm/internal/h;->getFunctionDelegate()Lcc/a;

    move-result-object v0

    check-cast p1, Lkotlin/jvm/internal/h;

    invoke-interface {p1}, Lkotlin/jvm/internal/h;->getFunctionDelegate()Lcc/a;

    move-result-object p1

    invoke-static {v0, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_18
    return v1
.end method

.method public final getFunctionDelegate()Lcc/a;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcc/a<",
            "*>;"
        }
    .end annotation

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c$k;->a:Lpc/l;

    return-object v0
.end method

.method public final hashCode()I
    .registers 2

    invoke-interface {p0}, Lkotlin/jvm/internal/h;->getFunctionDelegate()Lcc/a;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

###### Class studio.scillarium.ottnavigator.c.l (studio.scillarium.ottnavigator.c$l)
.class public final Lstudio/scillarium/ottnavigator/c$l;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljg/q;


# direct methods
.method public constructor <init>(Ljg/q;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/c$l;->a:Ljg/q;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/c$l;->a:Ljg/q;

    invoke-virtual {v0}, Ljg/q;->invoke()Ljava/lang/Object;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class jg.m (jg.m)
.class public final synthetic Ljg/m;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/q;


# instance fields
.field public final synthetic a:Landroidx/fragment/app/FragmentActivity;


# direct methods
.method public synthetic constructor <init>(Landroidx/fragment/app/FragmentActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/m;->a:Landroidx/fragment/app/FragmentActivity;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 16

    move-object v3, p1

    check-cast v3, Lng/h;

    move-object v2, p2

    check-cast v2, Lng/e;

    check-cast p3, Lng/c;

    sget-object p1, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    new-instance v4, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz p3, :cond_11

    iget-object p1, p3, Lng/c;->c:Ljava/lang/String;

    goto :goto_19

    :cond_11
    iget-object p1, v2, Lng/e;->f:Lng/c;

    if-eqz p1, :cond_18

    iget-object p1, p1, Lng/c;->c:Ljava/lang/String;

    goto :goto_19

    :cond_18
    const/4 p1, 0x0

    :goto_19
    iget-object p2, v2, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v4, p1, p2}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v10, 0x0

    const/16 v11, 0x3e0

    iget-object v0, p0, Ljg/m;->a:Landroidx/fragment/app/FragmentActivity;

    const/4 v1, 0x1

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v0 .. v11}, Lnh/u$a;->a(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JLjava/util/Map;ZZII)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class jg.o (jg.o)
.class public final synthetic Ljg/o;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/c;


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/c;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/o;->a:Lstudio/scillarium/ottnavigator/c;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .registers 5

    sget-object p1, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    sget-object p1, Lah/x3;->a:Lcc/n;

    iget-object p1, p0, Ljg/o;->a:Lstudio/scillarium/ottnavigator/c;

    invoke-virtual {p1}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    new-instance v1, Lgh/k;

    const/4 v2, 0x1

    invoke-direct {v1, p1, v2}, Lgh/k;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0, v1}, Lah/x3;->f(Landroid/app/Activity;Lpc/a;)V

    return v2
.end method

###### Class jg.r (jg.r)
.class public final synthetic Ljg/r;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnUnhandledKeyEventListener;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/c;


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/c;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/r;->a:Lstudio/scillarium/ottnavigator/c;

    return-void
.end method


# virtual methods
.method public final onUnhandledKeyEvent(Landroid/view/View;Landroid/view/KeyEvent;)Z
    .registers 4

    iget-object p1, p0, Ljg/r;->a:Lstudio/scillarium/ottnavigator/c;

    sget-object v0, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_26

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-nez v0, :cond_26

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p2

    const/16 v0, 0x4c

    if-eq p2, v0, :cond_1d

    const/16 v0, 0x52

    if-eq p2, v0, :cond_1d

    goto :goto_26

    :cond_1d
    invoke-virtual {p1}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p1, p2}, Lstudio/scillarium/ottnavigator/c;->e0(Landroid/app/Activity;)V

    const/4 p1, 0x1

    return p1

    :cond_26
    :goto_26
    const/4 p1, 0x0

    return p1
.end method

###### Class jg.v (jg.v)
.class public final synthetic Ljg/v;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:Lstudio/scillarium/ottnavigator/c;

.field public final synthetic c:Llh/b;

.field public final synthetic d:Ljg/n0;

.field public final synthetic e:Lkotlin/jvm/internal/a0;


# direct methods
.method public synthetic constructor <init>(ZLstudio/scillarium/ottnavigator/c;Llh/b;Ljg/n0;Lkotlin/jvm/internal/a0;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Ljg/v;->a:Z

    iput-object p2, p0, Ljg/v;->b:Lstudio/scillarium/ottnavigator/c;

    iput-object p3, p0, Ljg/v;->c:Llh/b;

    iput-object p4, p0, Ljg/v;->d:Ljg/n0;

    iput-object p5, p0, Ljg/v;->e:Lkotlin/jvm/internal/a0;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    sget-object v0, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    iget-boolean v0, p0, Ljg/v;->a:Z

    iget-object v1, p0, Ljg/v;->b:Lstudio/scillarium/ottnavigator/c;

    iget-object v2, p0, Ljg/v;->c:Llh/b;

    iget-object v3, p0, Ljg/v;->d:Ljg/n0;

    iget-object v4, p0, Ljg/v;->e:Lkotlin/jvm/internal/a0;

    if-eqz v0, :cond_46

    sget-object v0, Log/a0;->c:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    instance-of v5, v0, Ljava/util/Collection;

    if-eqz v5, :cond_20

    move-object v5, v0

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_20

    goto :goto_3d

    :cond_20
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_24
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Log/a0$a;

    iget-object v5, v5, Log/a0$a;->j:Log/m;

    if-eqz v5, :cond_35

    goto :goto_36

    :cond_35
    const/4 v5, 0x0

    :goto_36
    invoke-virtual {v5}, Log/m;->t()Z

    move-result v5

    if-eqz v5, :cond_24

    goto :goto_46

    :cond_3d
    :goto_3d
    iget-object v0, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v0, Lsh/x;

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v4, v3, v0}, Lstudio/scillarium/ottnavigator/c;->i0(Llh/b;ZLjg/n0;Lsh/x;)V

    return-void

    :cond_46
    :goto_46
    invoke-interface {v3}, Ljg/n0;->a()Z

    move-result v0

    if-nez v0, :cond_55

    iget-object v0, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v0, Lsh/x;

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3, v0}, Lstudio/scillarium/ottnavigator/c;->i0(Llh/b;ZLjg/n0;Lsh/x;)V

    return-void

    :cond_55
    iget-object v0, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v0, Lsh/x;

    if-eqz v0, :cond_5e

    invoke-virtual {v0}, Lsh/x;->b()V

    :cond_5e
    invoke-virtual {v1, v2}, Lstudio/scillarium/ottnavigator/c;->j0(Llh/b;)V

    return-void
.end method
