###### Class sh.h2 (sh.h2)
.class public final Lsh/h2;
.super Lsh/d;


# instance fields
.field public final e:Ljava/util/ArrayList;

.field public final f:Ljava/util/LinkedHashMap;

.field public g:Lsh/h2$a;

.field public h:Ltg/b;


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lng/e;",
            ">;)V"
        }
    .end annotation

    const-wide v0, 0x7f0200000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v0, 0x19

    invoke-direct {p0, v0}, Lsh/d;-><init>(I)V

    check-cast p1, Ljava/lang/Iterable;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1a
    :goto_1a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-eqz v3, :cond_53

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Lng/e;

    iget-object v7, v6, Lng/e;->f:Lng/c;

    if-eqz v7, :cond_4f

    iget-object v7, v7, Lng/c;->b:Ljava/lang/String;

    invoke-static {v6}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object v6

    if-eqz v6, :cond_40

    iget-object v6, v6, Log/m;->a:Log/a0$a;

    if-eqz v6, :cond_3a

    move-object v5, v6

    :cond_3a
    if-eqz v5, :cond_40

    iget-object v5, v5, Log/a0$a;->d:Ljava/lang/String;

    if-nez v5, :cond_49

    :cond_40
    const-wide v5, 0x7f0b00000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :cond_49
    invoke-static {v7, v5, v4}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_1a

    :cond_4f
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1a

    :cond_53
    iput-object v0, p0, Lsh/h2;->e:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5e
    :goto_5e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_77

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lng/e;

    iget-object v3, p0, Lsh/h2;->e:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5e

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5e

    :cond_77
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    :goto_80
    if-ge v4, v1, :cond_a7

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v4, v4, 0x1

    move-object v3, v2

    check-cast v3, Lng/e;

    iget-object v3, v3, Lng/e;->f:Lng/c;

    if-eqz v3, :cond_92

    iget-object v3, v3, Lng/c;->b:Ljava/lang/String;

    goto :goto_93

    :cond_92
    move-object v3, v5

    :goto_93
    invoke-virtual {p1, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-nez v6, :cond_a1

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1, v3, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_a1
    check-cast v6, Ljava/util/List;

    invoke-interface {v6, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_80

    :cond_a7
    iput-object p1, p0, Lsh/h2;->f:Ljava/util/LinkedHashMap;

    return-void
.end method


# virtual methods
.method public final h()I
    .registers 2

    const v0, 0x7f0d01ac

    return v0
.end method

.method public final i()V
    .registers 5

    iget-object v0, p0, Lsh/h2;->h:Ltg/b;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ltg/b;->j()V

    :cond_7
    iget-object v0, p0, Lsh/h2;->h:Ltg/b;

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    iput-object v1, v0, Ltg/b;->i:Lc5/n1;

    :cond_e
    iput-object v1, p0, Lsh/h2;->h:Ltg/b;

    iget-object v0, p0, Lsh/h2;->g:Lsh/h2$a;

    if-nez v0, :cond_1f

    const-wide v2, 0x7f1f00000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v1

    :cond_1f
    iget-object v0, v0, Lsh/h2$a;->a:Landroidx/fragment/app/FragmentActivity;

    instance-of v2, v0, Lstudio/scillarium/ottnavigator/MainActivity;

    if-eqz v2, :cond_28

    move-object v1, v0

    check-cast v1, Lstudio/scillarium/ottnavigator/MainActivity;

    :cond_28
    if-eqz v1, :cond_36

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/MainActivity;->p()Lstudio/scillarium/ottnavigator/c;

    move-result-object v0

    if-eqz v0, :cond_36

    const/4 v1, 0x1

    const/4 v2, 0x5

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v2}, Lstudio/scillarium/ottnavigator/c;->k0(Lstudio/scillarium/ottnavigator/c;ZZI)V

    :cond_36
    return-void
.end method

.method public final m(Landroid/app/Activity;)V
    .registers 9

    const-wide v0, 0x7f0f00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-super {p0, p1}, Lsh/d;->m(Landroid/app/Activity;)V

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/16 v0, 0x32

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v3, Lsh/h2$c;

    invoke-direct {v3, p0}, Lsh/h2$c;-><init>(Lsh/h2;)V

    const-wide/16 v4, 0x0

    cmp-long v6, v0, v4

    if-gtz v6, :cond_30

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_3b

    :cond_30
    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Handler;

    invoke-virtual {v4, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_3b
    new-instance v0, Lsh/h2$a;

    iget-object v1, p0, Lsh/d;->b:Lsh/w4;

    const/4 v3, 0x0

    if-eqz v1, :cond_43

    goto :goto_44

    :cond_43
    move-object v1, v3

    :goto_44
    move-object v4, p1

    check-cast v4, Landroidx/fragment/app/FragmentActivity;

    invoke-direct {v0, v4, v1}, Lsh/h2$a;-><init>(Landroidx/fragment/app/FragmentActivity;Lsh/w4;)V

    iput-object v0, p0, Lsh/h2;->g:Lsh/h2$a;

    sget-boolean v0, Llh/b0;->c:Z

    if-eqz v0, :cond_53

    invoke-virtual {p0}, Lsh/h2;->p()V

    :cond_53
    iget-object v0, p0, Lsh/h2;->g:Lsh/h2$a;

    if-nez v0, :cond_60

    const-wide v0, 0x7f1300000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v3

    :cond_60
    iget-object v0, v0, Lsh/h2$a;->e:Landroid/view/View;

    new-instance v1, Lcom/google/android/material/datepicker/o;

    const/4 v4, 0x4

    invoke-direct {v1, p0, v4}, Lcom/google/android/material/datepicker/o;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lsh/h2;->g:Lsh/h2$a;

    if-nez v0, :cond_78

    const-wide v0, 0x7f1500000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v3

    :cond_78
    iget-object v0, v0, Lsh/h2$a;->e:Landroid/view/View;

    sget-object v1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v1

    if-nez v1, :cond_93

    sget-object v1, Lvh/p;->j:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_91

    goto :goto_93

    :cond_91
    const/4 v1, 0x4

    goto :goto_94

    :cond_93
    :goto_93
    const/4 v1, 0x0

    :goto_94
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lsh/h2;->g:Lsh/h2$a;

    if-nez v0, :cond_a4

    const-wide v0, 0x7f1700000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v3

    :cond_a4
    iget-object v0, v0, Lsh/h2$a;->f:Landroid/view/View;

    new-instance v1, Lcom/google/android/material/datepicker/p;

    const/4 v5, 0x3

    invoke-direct {v1, p0, v5}, Lcom/google/android/material/datepicker/p;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lsh/h2;->g:Lsh/h2$a;

    if-nez v0, :cond_bc

    const-wide v0, 0x7f1900000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v3

    :cond_bc
    iget-object v0, v0, Lsh/h2$a;->d:Landroid/view/View;

    new-instance v1, Lcom/google/android/material/datepicker/q;

    invoke-direct {v1, p0, v4}, Lcom/google/android/material/datepicker/q;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lsh/h2;->g:Lsh/h2$a;

    if-nez v0, :cond_d3

    const-wide v0, 0x7f1b00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v3

    :cond_d3
    iget-object v0, v0, Lsh/h2$a;->i:Landroid/widget/FrameLayout;

    new-instance v1, Landroid/view/SurfaceView;

    invoke-direct {v1, p1}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    iget-object p1, p0, Lsh/h2;->g:Lsh/h2$a;

    if-nez p1, :cond_e7

    const-wide v4, 0x7f1d00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object p1, v3

    :cond_e7
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v4, 0x823200000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iput-object v1, p1, Lsh/h2$a;->j:Landroid/view/SurfaceView;

    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x11

    const/4 v4, -0x1

    invoke-direct {p1, v4, v4, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lsh/d;->d:Landroid/os/PowerManager$WakeLock;

    if-eqz p1, :cond_104

    goto :goto_13b

    :cond_104
    iget-object p1, p0, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_109

    goto :goto_10a

    :cond_109
    move-object p1, v3

    :goto_10a
    iget-object p1, p1, Lsh/w4;->a:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_113

    goto :goto_114

    :cond_113
    move-object p1, v3

    :goto_114
    if-nez p1, :cond_117

    goto :goto_13b

    :cond_117
    const-string v0, "power"

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    :try_start_11f
    const-string v1, "app::dialog::lock"

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    iput-object v0, p0, Lsh/d;->d:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_132

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V
    :try_end_12d
    .catch Ljava/lang/Exception; {:try_start_11f .. :try_end_12d} :catch_12e

    goto :goto_132

    :catch_12e
    move-exception v0

    invoke-static {v0, v3}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_132
    :goto_132
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    :goto_13b
    iget-object p1, p0, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_140

    move-object v3, p1

    :cond_140
    invoke-virtual {v3}, Lsh/w4;->show()V

    return-void
.end method

.method public final n()I
    .registers 2

    const v0, 0x7f0d01ad

    return v0
.end method

.method public final o()V
    .registers 6

    iget-object v0, p0, Lsh/h2;->f:Ljava/util/LinkedHashMap;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    if-eqz v0, :cond_21

    iget-object v0, p0, Lsh/h2;->g:Lsh/h2$a;

    if-nez v0, :cond_18

    const-wide v3, 0x7f2100000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_19

    :cond_18
    move-object v1, v0

    :goto_19
    iget-object v0, v1, Lsh/h2$a;->a:Landroidx/fragment/app/FragmentActivity;

    iget-object v1, p0, Lsh/h2;->e:Ljava/util/ArrayList;

    invoke-virtual {p0, v0, v1}, Lsh/h2;->q(Landroid/app/Activity;Ljava/util/List;)V

    return-void

    :cond_21
    iget-object v0, p0, Lsh/h2;->g:Lsh/h2$a;

    if-nez v0, :cond_2e

    const-wide v3, 0x7f2300000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_2f

    :cond_2e
    move-object v1, v0

    :goto_2f
    iget-object v0, v1, Lsh/h2$a;->a:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {p0, v0}, Lsh/h2;->r(Landroid/app/Activity;)V

    return-void
.end method

.method public final p()V
    .registers 12

    invoke-static {}, Llh/b0;->b()Landroid/net/Uri;

    move-result-object v2

    if-nez v2, :cond_7

    return-void

    :cond_7
    iget-object v0, p0, Lsh/h2;->g:Lsh/h2$a;

    sget-object v7, Lxa/k;->a:[Ljava/lang/String;

    const/4 v8, 0x0

    if-nez v0, :cond_17

    const-wide v0, 0x7f2500000000L    # 6.90688410001286E-310

    invoke-static {v0, v1, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v8

    :cond_17
    iget-object v0, v0, Lsh/h2$a;->b:Landroid/widget/ImageView;

    iget-object v1, p0, Lsh/h2;->g:Lsh/h2$a;

    if-nez v1, :cond_26

    const-wide v3, 0x7f2700000000L

    invoke-static {v3, v4, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v1, v8

    :cond_26
    iget-object v1, v1, Lsh/h2$a;->c:Landroid/widget/ImageView;

    const/4 v3, 0x5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    long-to-double v9, v5

    mul-double v3, v3, v9

    double-to-long v3, v3

    move-wide v4, v3

    new-instance v3, Lag/a0;

    invoke-direct {v3, v4, v5}, Lag/a0;-><init>(J)V

    const/4 v5, 0x0

    const/16 v6, 0x30

    const/4 v4, 0x0

    invoke-static/range {v0 .. v6}, Lvh/e;->e(Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/net/Uri;Lag/a0;Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$c;Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$d;I)V

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/16 v0, 0xa

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    mul-double v0, v0, v9

    double-to-long v0, v0

    iget-object v2, p0, Lsh/h2;->g:Lsh/h2$a;

    if-nez v2, :cond_60

    const-wide v2, 0x7f2900000000L

    invoke-static {v2, v3, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v2, v8

    :cond_60
    iget-object v2, v2, Lsh/h2$a;->g:Landroid/widget/TextView;

    iget-object v3, p0, Lsh/h2;->g:Lsh/h2$a;

    if-nez v3, :cond_6f

    const-wide v3, 0x7f2b00000000L

    invoke-static {v3, v4, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v3, v8

    :cond_6f
    iget-object v3, v3, Lsh/h2$a;->a:Landroidx/fragment/app/FragmentActivity;

    if-eqz v2, :cond_79

    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    goto :goto_7a

    :cond_79
    move-object v4, v8

    :goto_7a
    if-eqz v3, :cond_81

    new-instance v8, Ljava/lang/ref/WeakReference;

    invoke-direct {v8, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    :cond_81
    new-instance v2, Lsh/h2$b;

    invoke-direct {v2, v4, v8, p0}, Lsh/h2$b;-><init>(Ljava/lang/ref/WeakReference;Ljava/lang/ref/WeakReference;Lsh/h2;)V

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-gtz v5, :cond_98

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_98
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final q(Landroid/app/Activity;Ljava/util/List;)V
    .registers 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Lng/e;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f130453

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x7f3e00000000L

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v6, Lsh/h;

    new-instance v3, Lah/w4;

    const/4 v4, 0x5

    invoke-direct {v3, v4, v0, v1}, Lah/w4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const/4 v4, 0x1

    invoke-direct {v6, v2, v4, v3}, Lsh/h;-><init>(Ljava/lang/String;ZLpc/a;)V

    move-object/from16 v2, p2

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lng/e;

    iget-object v7, v3, Lng/e;->c:Ljava/lang/String;

    invoke-virtual {v3}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v4

    iget-object v8, v0, Lsh/h2;->g:Lsh/h2$a;

    if-nez v8, :cond_4e

    const-wide v8, 0x7f4d00000000L

    invoke-static {v8, v9, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v8, 0x0

    :cond_4e
    iget-object v8, v8, Lsh/h2$a;->g:Landroid/widget/TextView;

    invoke-virtual {v8}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v8

    invoke-static {v4, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v18

    new-instance v4, Lah/b1;

    const/16 v8, 0x8

    invoke-direct {v4, v8, v0, v3}, Lah/b1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v23, 0xf7fe

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v22, v4

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_2f

    :cond_7a
    invoke-virtual {v6, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public final r(Landroid/app/Activity;)V
    .registers 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Lsh/h;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f130453

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x7f2e00000000L

    sget-object v6, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v4, v5, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v4, 0x0

    const/4 v5, 0x2

    invoke-direct {v2, v3, v4, v5}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iget-object v3, v0, Lsh/h2;->e:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    const-string v5, "]"

    if-nez v4, :cond_68

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    const-string v4, "? ["

    invoke-static {v3, v4, v5}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Llh/r;

    const/16 v6, 0x9

    invoke-direct {v4, v6, v0, v1}, Llh/r;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v19, 0xfffe

    move-object/from16 v18, v4

    const/4 v4, 0x0

    move-object v6, v5

    const/4 v5, 0x0

    move-object v7, v6

    const/4 v6, 0x0

    move-object v8, v7

    const/4 v7, 0x0

    move-object v9, v8

    const/4 v8, 0x0

    move-object v10, v9

    const/4 v9, 0x0

    move-object v11, v10

    const/4 v10, 0x0

    move-object v12, v11

    const/4 v11, 0x0

    move-object v13, v12

    const/4 v12, 0x0

    move-object v14, v13

    const/4 v13, 0x0

    move-object v15, v14

    const/4 v14, 0x0

    move-object/from16 v16, v15

    const/4 v15, 0x0

    move-object/from16 v17, v16

    const/16 v16, 0x0

    move-object/from16 v20, v17

    const/16 v17, 0x0

    move-object/from16 v1, v20

    invoke-static/range {v2 .. v19}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_69

    :cond_68
    move-object v1, v5

    :goto_69
    iget-object v3, v0, Lsh/h2;->f:Ljava/util/LinkedHashMap;

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :goto_73
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_cc

    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " ["

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljg/q1;

    const/4 v6, 0x4

    move-object/from16 v7, p1

    invoke-direct {v5, v0, v7, v3, v6}, Ljg/q1;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v19, 0xfffe

    move-object v3, v4

    const/4 v4, 0x0

    move-object/from16 v18, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object/from16 v0, p1

    invoke-static/range {v2 .. v19}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object/from16 v0, p0

    goto :goto_73

    :cond_cc
    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

###### Class sh.h2.a (sh.h2$a)
.class public final Lsh/h2$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Landroidx/fragment/app/FragmentActivity;

.field public final b:Landroid/widget/ImageView;

.field public final c:Landroid/widget/ImageView;

.field public final d:Landroid/view/View;

.field public final e:Landroid/view/View;

.field public final f:Landroid/view/View;

.field public final g:Landroid/widget/TextView;

.field public final h:Landroid/widget/TextView;

.field public final i:Landroid/widget/FrameLayout;

.field public j:Landroid/view/SurfaceView;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/FragmentActivity;Lsh/w4;)V
    .registers 6

    const-wide v0, 0x818d00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x819100000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/h2$a;->a:Landroidx/fragment/app/FragmentActivity;

    const p1, 0x7f0a0232

    invoke-virtual {p2, p1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-wide v0, 0x819600000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lsh/h2$a;->b:Landroid/widget/ImageView;

    const p1, 0x7f0a0233

    invoke-virtual {p2, p1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-wide v0, 0x81a800000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lsh/h2$a;->c:Landroid/widget/ImageView;

    const p1, 0x7f0a1004

    invoke-virtual {p2, p1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-wide v0, 0x81ba00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iput-object p1, p0, Lsh/h2$a;->d:Landroid/view/View;

    const p1, 0x7f0a090c

    invoke-virtual {p2, p1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-wide v0, 0x81cc00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iput-object p1, p0, Lsh/h2$a;->e:Landroid/view/View;

    const p1, 0x7f0a04ec

    invoke-virtual {p2, p1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-wide v0, 0x81de00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iput-object p1, p0, Lsh/h2$a;->f:Landroid/view/View;

    const p1, 0x7f0a121d

    invoke-virtual {p2, p1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-wide v0, 0x81f000000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lsh/h2$a;->g:Landroid/widget/TextView;

    const p1, 0x7f0a121c

    invoke-virtual {p2, p1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-wide v0, 0x820200000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lsh/h2$a;->h:Landroid/widget/TextView;

    const p1, 0x7f0a0c29

    invoke-virtual {p2, p1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-wide v0, 0x821400000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lsh/h2$a;->i:Landroid/widget/FrameLayout;

    return-void
.end method

###### Class sh.h2.b (sh.h2$b)
.class public final Lsh/h2$b;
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

.field public final synthetic b:Ljava/lang/ref/WeakReference;

.field public final synthetic c:Lsh/h2;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Ljava/lang/ref/WeakReference;Lsh/h2;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/h2$b;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lsh/h2$b;->b:Ljava/lang/ref/WeakReference;

    iput-object p3, p0, Lsh/h2$b;->c:Lsh/h2;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lsh/h2$b;->a:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_d

    goto :goto_29

    :cond_d
    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_16

    goto :goto_29

    :catch_14
    move-exception v0

    goto :goto_30

    :cond_16
    iget-object v0, p0, Lsh/h2$b;->b:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_2a

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-eqz v0, :cond_29

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_29

    goto :goto_2a

    :cond_29
    :goto_29
    return-void

    :cond_2a
    :goto_2a
    iget-object v0, p0, Lsh/h2$b;->c:Lsh/h2;

    invoke-virtual {v0}, Lsh/h2;->p()V
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_2f} :catch_14

    return-void

    :goto_30
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.h2.c (sh.h2$c)
.class public final Lsh/h2$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lsh/h2;


# direct methods
.method public constructor <init>(Lsh/h2;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/h2$c;->a:Lsh/h2;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lsh/h2$c;->a:Lsh/h2;

    invoke-virtual {v0}, Lsh/h2;->o()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
