###### Class studio.scillarium.ottnavigator.StudioActivity (studio.scillarium.ottnavigator.StudioActivity)
.class public final Lstudio/scillarium/ottnavigator/StudioActivity;
.super Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;


# static fields
.field public static final synthetic u:I


# instance fields
.field public final m:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;",
            ">;"
        }
    .end annotation
.end field

.field public n:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

.field public o:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

.field public p:I

.field public q:I

.field public final r:Ljava/util/concurrent/atomic/AtomicInteger;

.field public s:Landroid/widget/FrameLayout;

.field public t:Landroid/widget/FrameLayout;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;-><init>()V

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->r:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method public static A(Lstudio/scillarium/ottnavigator/StudioActivity;Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;Lng/e;Lfg/c;I)V
    .registers 6

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_5

    const/4 p3, 0x0

    :cond_5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p4, Lah/b5;

    const/4 v0, 0x1

    invoke-direct {p4, v0, p0, p1}, Lah/b5;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p1, p2, p3, p4}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->a(Lng/e;Lfg/c;Lah/b5;)V

    return-void
.end method

.method public static p(Lstudio/scillarium/ottnavigator/StudioActivity;Lng/e;Lfg/c;I)V
    .registers 10

    and-int/lit8 p3, p3, 0x2

    const/4 v0, 0x0

    if-eqz p3, :cond_6

    move-object p2, v0

    :cond_6
    iget-object p3, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p3}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_11
    :goto_11
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_27

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->getChannel()Lng/e;

    move-result-object v3

    if-eqz v3, :cond_11

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11

    :cond_27
    invoke-static {p0, p1, v1}, Lfh/i;->a(Landroid/app/Activity;Lng/e;Ljava/util/List;)Lng/e;

    move-result-object p1

    if-eqz p1, :cond_73

    if-nez p2, :cond_33

    invoke-static {}, Log/b0;->g()V

    goto :goto_36

    :cond_33
    invoke-static {}, Log/b0;->d()V

    :goto_36
    const-wide v1, 0x10200000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Log/b0;->j(Ljava/lang/String;)V

    const/4 v1, 0x6

    invoke-static {v1, v0, p1}, Lah/d1;->e(ILng/c;Lng/e;)V

    new-instance v1, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-direct {v1, p0}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;-><init>(Lstudio/scillarium/ottnavigator/StudioActivity;)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, 0x0

    invoke-direct {v2, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->s:Landroid/widget/FrameLayout;

    if-nez v2, :cond_63

    const-wide v4, 0x10600000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_64

    :cond_63
    move-object v0, v2

    :goto_64
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {p3, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    new-instance p3, Lah/b5;

    const/4 v0, 0x1

    invoke-direct {p3, v0, p0, v1}, Lah/b5;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, p1, p2, p3}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->a(Lng/e;Lfg/c;Lah/b5;)V

    :cond_73
    return-void
.end method

.method public static u(Lstudio/scillarium/ottnavigator/StudioActivity;Ljava/lang/String;)V
    .registers 10

    const/4 v0, 0x0

    const/4 v1, 0x6

    const/4 v2, 0x1

    if-eqz p1, :cond_37

    new-array v3, v2, [C

    const/16 v4, 0x2c

    aput-char v4, v3, v0

    invoke-static {p1, v3, v1}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1a
    :goto_1a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_39

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    sget-object v5, Lah/e2;->a:Lah/e2;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lah/e2;->e:Lah/i0;

    invoke-static {v5, v4}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v4

    if-eqz v4, :cond_1a

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1a

    :cond_37
    sget-object v3, Ldc/u;->a:Ldc/u;

    :cond_39
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result p1

    const/4 v4, 0x2

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    const/4 v6, 0x0

    if-lt p1, v4, :cond_b3

    new-instance p1, Ljava/util/ArrayList;

    iget-object v4, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p1, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v4

    :goto_4e
    if-ge v0, v4, :cond_5c

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v0, v0, 0x1

    check-cast v7, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-virtual {p0, v7, v2}, Lstudio/scillarium/ottnavigator/StudioActivity;->s(Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;Z)V

    goto :goto_4e

    :cond_5c
    check-cast v3, Ljava/lang/Iterable;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_62
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_72

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/e;

    invoke-static {p0, v0, v6, v1}, Lstudio/scillarium/ottnavigator/StudioActivity;->p(Lstudio/scillarium/ottnavigator/StudioActivity;Lng/e;Lfg/c;I)V

    goto :goto_62

    :cond_72
    sget-object p1, Lag/g0;->c:Lcc/n;

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->s:Landroid/widget/FrameLayout;

    if-nez p1, :cond_81

    const-wide v0, 0x1c100000000L

    invoke-static {v0, v1, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_82

    :cond_81
    move-object v6, p1

    :goto_82
    const/4 p1, -0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, v6}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    new-instance v2, Ljg/a1;

    invoke-direct {v2, p1, p0}, Ljg/a1;-><init>(Ljava/lang/ref/WeakReference;Lstudio/scillarium/ottnavigator/StudioActivity;)V

    const-wide/16 p0, 0x0

    cmp-long v3, v0, p0

    if-gtz v3, :cond_a7

    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_a7
    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_b3
    sget-boolean p1, Lvh/m1;->a:Z

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130197

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x1c900000000L

    invoke-static {v0, v1, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p0, p1, v6}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    return-void
.end method


# virtual methods
.method public final k()Ljava/lang/String;
    .registers 4

    const-wide v0, 0xf400000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final l()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .registers 15

    invoke-super {p0, p1}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0d01bf

    invoke-virtual {p0, p1}, Landroidx/activity/ComponentActivity;->setContentView(I)V

    const p1, 0x7f0a114e

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-wide v0, 0xa100000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->s:Landroid/widget/FrameLayout;

    const p1, 0x7f0a0fbf

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-wide v0, 0xb300000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->t:Landroid/widget/FrameLayout;

    sget-boolean p1, Lvh/m1;->a:Z

    invoke-static {p0}, Lvh/m1;->v(Landroid/app/Activity;)Lcc/j;

    move-result-object p1

    iget-object v0, p1, Lcc/j;->a:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    iget-object p1, p1, Lcc/j;->b:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->s:Landroid/widget/FrameLayout;

    const/4 v3, 0x0

    if-nez v1, :cond_55

    const-wide v4, 0xc500000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v1, v3

    :cond_55
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    int-to-double v4, v0

    int-to-double v6, p1

    div-double v8, v4, v6

    const-wide v10, 0x3ffc71c71c71c71cL    # 1.7777777777777777

    cmpl-double v12, v8, v10

    if-lez v12, :cond_6e

    mul-double v6, v6, v10

    double-to-int v0, v6

    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    iput p1, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    goto :goto_7d

    :cond_6e
    cmpg-double v6, v8, v10

    if-gez v6, :cond_79

    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    div-double/2addr v4, v10

    double-to-int p1, v4

    iput p1, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    goto :goto_7d

    :cond_79
    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    iput p1, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    :goto_7d
    iget p1, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    iput p1, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->p:I

    iget p1, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    iput p1, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->q:I

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->s:Landroid/widget/FrameLayout;

    if-nez p1, :cond_92

    const-wide v4, 0xcc00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object p1, v3

    :cond_92
    invoke-virtual {p1, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->s:Landroid/widget/FrameLayout;

    if-nez p1, :cond_a2

    const-wide v0, 0xd300000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object p1, v3

    :cond_a2
    new-instance v0, Lcom/applovin/impl/mediation/debugger/ui/testmode/d;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Lcom/applovin/impl/mediation/debugger/ui/testmode/d;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_e5

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    const-wide v4, 0xda00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v1

    const/4 v4, 0x6

    if-eqz v1, :cond_cf

    invoke-static {p0, v1, v3, v4}, Lstudio/scillarium/ottnavigator/StudioActivity;->p(Lstudio/scillarium/ottnavigator/StudioActivity;Lng/e;Lfg/c;I)V

    :cond_cf
    const-wide v5, 0xe200000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object p1

    if-eqz p1, :cond_e5

    invoke-static {p0, p1, v3, v4}, Lstudio/scillarium/ottnavigator/StudioActivity;->p(Lstudio/scillarium/ottnavigator/StudioActivity;Lng/e;Lfg/c;I)V

    :cond_e5
    iget-object p1, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_127

    sget-object p1, Lcg/l;->j:Lcg/l;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v3}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object p1

    if-eqz p1, :cond_113

    iget-object v1, p1, Lcg/w;->c:Ljava/util/Map;

    if-eqz v1, :cond_113

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v2

    if-ne v2, v0, :cond_113

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    invoke-static {p1}, Ldc/s;->a0(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p0, p1}, Lstudio/scillarium/ottnavigator/StudioActivity;->u(Lstudio/scillarium/ottnavigator/StudioActivity;Ljava/lang/String;)V

    goto :goto_127

    :cond_113
    if-eqz p1, :cond_124

    iget-object p1, p1, Lcg/w;->c:Ljava/util/Map;

    if-eqz p1, :cond_124

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    xor-int/2addr p1, v0

    if-ne p1, v0, :cond_124

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/StudioActivity;->y()V

    goto :goto_127

    :cond_124
    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/StudioActivity;->x()V

    :cond_127
    :goto_127
    sget-object p1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result p1

    if-nez p1, :cond_138

    new-instance p1, Ldh/c;

    const/4 v1, 0x3

    invoke-direct {p1, v1}, Ldh/c;-><init>(I)V

    invoke-static {p0, v0, v3, p1}, Lcd/q0;->k(Landroidx/fragment/app/FragmentActivity;ILoh/e2;Lpc/a;)V

    :cond_138
    return-void
.end method

.method public final onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 6

    const-wide v0, 0x34700000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->g:Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentSkipListSet;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_17

    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :cond_17
    sget-object v0, Lag/g0;->c:Lcc/n;

    const-wide v0, 0x34d00000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    :try_start_21
    sget-object v0, Lvh/k0;->a:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_34

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/StudioActivity;->x()V

    return v1

    :catch_32
    move-exception v0

    goto :goto_54

    :cond_34
    sget-object v0, Lvh/k0;->b:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_44

    invoke-virtual {p2}, Landroid/view/KeyEvent;->startTracking()V

    return v1

    :cond_44
    sget-object v0, Lvh/k0;->c:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_58

    invoke-virtual {p2}, Landroid/view/KeyEvent;->startTracking()V
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_53} :catch_32

    return v1

    :goto_54
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_58
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public final onKeyLongPress(ILandroid/view/KeyEvent;)Z
    .registers 10

    const-wide v0, 0x36400000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lag/g0;->c:Lcc/n;

    const-wide v0, 0x36a00000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    const/4 v0, 0x1

    const/16 v1, 0x15

    if-eq p1, v1, :cond_1d

    const/16 v2, 0x16

    if-ne p1, v2, :cond_1f

    :cond_1d
    move-object v2, p0

    goto :goto_4b

    :cond_1f
    const/16 v1, 0x13

    if-ne p1, v1, :cond_35

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->o:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    new-instance v1, Lsh/r2;

    new-instance v5, Lah/q;

    invoke-direct {v5, v0, p0, p1}, Lah/q;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const/16 v6, 0x36

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lsh/r2;-><init>(Landroid/app/Activity;Ljava/util/List;Lpc/a;Lah/q;I)V

    return v0

    :cond_35
    move-object v2, p0

    sget-object v1, Lvh/k0;->c:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_46

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/StudioActivity;->r()V

    return v0

    :cond_46
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyLongPress(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :goto_4b
    iget-object p2, v2, Lstudio/scillarium/ottnavigator/StudioActivity;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p2}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v3

    if-le v3, v0, :cond_8a

    iget-object v3, v2, Lstudio/scillarium/ottnavigator/StudioActivity;->n:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    if-eqz v3, :cond_7c

    invoke-virtual {p2, v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_7c

    if-ne p1, v1, :cond_6b

    if-lez v3, :cond_64

    sub-int/2addr v3, v0

    goto :goto_75

    :cond_64
    invoke-virtual {p2}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result p1

    add-int/lit8 v3, p1, -0x1

    goto :goto_75

    :cond_6b
    invoke-virtual {p2}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result p1

    sub-int/2addr p1, v0

    if-ge v3, p1, :cond_74

    add-int/2addr v3, v0

    goto :goto_75

    :cond_74
    const/4 v3, 0x0

    :goto_75
    invoke-virtual {p2, v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    goto :goto_7d

    :cond_7c
    const/4 p1, 0x0

    :goto_7d
    if-nez p1, :cond_85

    invoke-static {p2}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    :cond_85
    if-eqz p1, :cond_8a

    invoke-virtual {p0, p1}, Lstudio/scillarium/ottnavigator/StudioActivity;->v(Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;)V

    :cond_8a
    return v0
.end method

.method public final onKeyUp(ILandroid/view/KeyEvent;)Z
    .registers 10

    const-wide v0, 0x35100000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lag/g0;->c:Lcc/n;

    const-wide v0, 0x35700000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    invoke-virtual {p2}, Landroid/view/KeyEvent;->isCanceled()Z

    move-result v0

    if-nez v0, :cond_dc

    const/16 v0, 0x8

    const/4 v1, 0x0

    const/4 v3, 0x1

    iget-object v4, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-gt v0, p1, :cond_47

    const/16 v0, 0x11

    if-ge p1, v0, :cond_47

    add-int/lit8 v0, p1, -0x8

    :try_start_28
    invoke-virtual {v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v5

    if-le v5, v0, :cond_43

    invoke-virtual {v4, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    const-wide v5, 0x35b00000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v4, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-virtual {p0, v0, v4}, Lstudio/scillarium/ottnavigator/StudioActivity;->z(ILstudio/scillarium/ottnavigator/ui/views/StudioVideoView;)V

    return v3

    :catch_40
    move-exception v0

    goto/16 :goto_d9

    :cond_43
    invoke-virtual {p0, v1}, Lstudio/scillarium/ottnavigator/StudioActivity;->q(Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;)V

    return v3

    :cond_47
    const/16 v0, 0x15

    if-eq p1, v0, :cond_77

    const/16 v5, 0x16

    if-ne p1, v5, :cond_50

    goto :goto_77

    :cond_50
    const/16 v0, 0x14

    if-ne p1, v0, :cond_6d

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->o:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    if-eqz v0, :cond_d8

    const-wide v4, 0x24800000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Log/b0;->j(Ljava/lang/String;)V

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->o:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/StudioActivity;->t()V

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/StudioActivity;->w()V

    return v3

    :cond_6d
    const/16 v0, 0x13

    if-ne p1, v0, :cond_dc

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->o:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-virtual {p0, v0}, Lstudio/scillarium/ottnavigator/StudioActivity;->q(Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;)V

    return v3

    :cond_77
    :goto_77
    invoke-virtual {v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v5

    if-le v5, v3, :cond_d8

    iget-object v5, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->o:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    if-eqz v5, :cond_a8

    invoke-virtual {v4, v5}, Ljava/util/concurrent/CopyOnWriteArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_a6

    if-ne p1, v0, :cond_95

    if-lez v5, :cond_8e

    sub-int/2addr v5, v3

    goto :goto_9f

    :cond_8e
    invoke-virtual {v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v0

    add-int/lit8 v5, v0, -0x1

    goto :goto_9f

    :cond_95
    invoke-virtual {v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v3

    if-ge v5, v0, :cond_9e

    add-int/2addr v5, v3

    goto :goto_9f

    :cond_9e
    const/4 v5, 0x0

    :goto_9f
    invoke-virtual {v4, v5}, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    goto :goto_b6

    :cond_a6
    move-object v0, v1

    goto :goto_b6

    :cond_a8
    if-ne p1, v0, :cond_b1

    invoke-static {v4}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    :goto_ae
    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    goto :goto_b6

    :cond_b1
    invoke-static {v4}, Ldc/s;->j0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_ae

    :goto_b6
    if-nez v0, :cond_be

    invoke-static {v4}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    :cond_be
    if-nez v0, :cond_c1

    goto :goto_d8

    :cond_c1
    const-wide v4, 0x25000000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Log/b0;->j(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lstudio/scillarium/ottnavigator/StudioActivity;->v(Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;)V

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->o:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/StudioActivity;->t()V

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/StudioActivity;->w()V
    :try_end_d8
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_d8} :catch_40

    :cond_d8
    :goto_d8
    return v3

    :goto_d9
    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_dc
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public final onPause()V
    .registers 3

    invoke-super {p0}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->onPause()V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->h:Ltg/h;

    invoke-virtual {v1}, Ltg/h;->e()V

    goto :goto_9

    :cond_1b
    return-void
.end method

.method public final onResume()V
    .registers 6

    invoke-super {p0}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->onResume()V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->t:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    if-nez v0, :cond_13

    const-wide v2, 0xeb00000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v1

    :cond_13
    sget-object v2, Llh/q;->c:Ljava/lang/Float;

    if-eqz v2, :cond_2c

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    iput v2, v3, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :cond_2c
    sget-object v2, Llh/q;->b:Ljava/lang/Float;

    if-eqz v2, :cond_3e

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v3, v2, v3

    if-ltz v3, :cond_3b

    goto :goto_3e

    :cond_3b
    invoke-static {p0, v0, v2}, Llh/q;->b(Landroid/app/Activity;Landroid/widget/FrameLayout;F)V

    :cond_3e
    :goto_3e
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_44
    :goto_44
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_67

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    iget-boolean v3, v2, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->k:Z

    if-eqz v3, :cond_61

    const/4 v3, 0x0

    iput-boolean v3, v2, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->k:Z

    iget-object v3, v2, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->i:Lng/e;

    if-eqz v3, :cond_44

    iget-object v4, v2, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->j:Lfg/c;

    invoke-virtual {v2, v3, v4, v1}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->a(Lng/e;Lfg/c;Lah/b5;)V

    goto :goto_44

    :cond_61
    iget-object v2, v2, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->h:Ltg/h;

    invoke-virtual {v2}, Ltg/h;->f()V

    goto :goto_44

    :cond_67
    return-void
.end method

.method public final onStop()V
    .registers 5

    invoke-super {p0}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->onStop()V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    iget-object v2, v1, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->h:Ltg/h;

    invoke-virtual {v2}, Ltg/h;->d()V

    const/4 v3, 0x1

    iput-boolean v3, v1, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->k:Z

    invoke-virtual {v2}, Ltg/h;->b()V

    goto :goto_9

    :cond_21
    return-void
.end method

.method public final q(Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;)V
    .registers 12

    if-nez p1, :cond_1d

    new-instance v0, Lsh/c4;

    new-instance v4, Lch/l;

    const/4 p1, 0x1

    invoke-direct {v4, p0, p1}, Lch/l;-><init>(Ljava/lang/Object;I)V

    new-instance v5, Ljg/s0;

    invoke-direct {v5, p0}, Ljg/s0;-><init>(Lstudio/scillarium/ottnavigator/StudioActivity;)V

    const/4 v7, 0x0

    const/16 v8, 0xcf

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v0 .. v8}, Lsh/c4;-><init>(Lng/c;Lng/e;Ljava/lang/Object;Lpc/p;Lpc/q;Lsh/n0;ZI)V

    invoke-virtual {v0, p0}, Lsh/c4;->m(Landroid/app/Activity;)V

    return-void

    :cond_1d
    new-instance v1, Lsh/c4;

    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->getChannel()Lng/e;

    move-result-object v0

    if-eqz v0, :cond_29

    iget-object v0, v0, Lng/e;->f:Lng/c;

    :goto_27
    move-object v2, v0

    goto :goto_2b

    :cond_29
    const/4 v0, 0x0

    goto :goto_27

    :goto_2b
    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->getChannel()Lng/e;

    move-result-object v4

    new-instance v5, Ljg/t0;

    invoke-direct {v5, p0, p1}, Ljg/t0;-><init>(Lstudio/scillarium/ottnavigator/StudioActivity;Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;)V

    new-instance v6, Ljg/u0;

    invoke-direct {v6, p0, p1}, Ljg/u0;-><init>(Lstudio/scillarium/ottnavigator/StudioActivity;Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;)V

    const/4 v8, 0x0

    const/16 v9, 0xc6

    const/4 v3, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v1 .. v9}, Lsh/c4;-><init>(Lng/c;Lng/e;Ljava/lang/Object;Lpc/p;Lpc/q;Lsh/n0;ZI)V

    invoke-virtual {v1, p0}, Lsh/c4;->m(Landroid/app/Activity;)V

    return-void
.end method

.method public final r()V
    .registers 6

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v0}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->getChannel()Lng/e;

    move-result-object v0

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    if-eqz v0, :cond_3c

    new-instance v1, Landroid/content/Intent;

    const-class v2, Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-wide v2, 0x1a400000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-wide v2, 0x1a900000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v0, v0, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_3c
    return-void
.end method

.method public final s(Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;Z)V
    .registers 7

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    return-void

    :cond_9
    const-wide v1, 0x10d00000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Log/b0;->j(Ljava/lang/String;)V

    iget-object v1, p1, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->h:Ltg/h;

    invoke-virtual {v1}, Ltg/h;->d()V

    const/4 v2, 0x1

    iput-boolean v2, p1, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->k:Z

    invoke-virtual {v1}, Ltg/h;->b()V

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->n:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_5c

    iput-object v2, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->n:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_5c

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_38
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-static {v3, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_38

    goto :goto_4d

    :cond_4c
    move-object v1, v2

    :goto_4d
    check-cast v1, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    if-eqz v1, :cond_5c

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->getPlayer()Ltg/h;

    move-result-object v0

    if-eqz v0, :cond_5c

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Ltg/h;->m(F)V

    :cond_5c
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->o:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_66

    iput-object v2, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->o:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    :cond_66
    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Lstudio/scillarium/ottnavigator/StudioActivity$a;

    invoke-direct {v2, p0, p1, p2}, Lstudio/scillarium/ottnavigator/StudioActivity$a;-><init>(Lstudio/scillarium/ottnavigator/StudioActivity;Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;Z)V

    const-wide/16 p1, 0x0

    cmp-long v3, v0, p1

    if-gtz v3, :cond_88

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_88
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final t()V
    .registers 18

    move-object/from16 v0, p0

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-boolean v1, Lah/e2;->k:Z

    if-eqz v1, :cond_d

    goto/16 :goto_362

    :cond_d
    iget-object v1, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v2

    iget-object v3, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->o:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    sget-object v4, Lkg/g3;->B3:Lkg/g3;

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Lkg/g3;->t(Z)J

    move-result-wide v6

    long-to-int v4, v6

    rsub-int/lit8 v6, v4, 0x64

    if-gt v5, v2, :cond_362

    const/16 v7, 0x15

    if-ge v2, v7, :cond_362

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_29
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_3d

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-static {v10, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_29

    goto :goto_3e

    :cond_3d
    const/4 v9, 0x0

    :goto_3e
    check-cast v9, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    sget-object v12, Lxa/k;->a:[Ljava/lang/String;

    const/4 v14, 0x2

    const/4 v15, 0x0

    if-eqz v9, :cond_122

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4f
    :goto_4f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_66

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    move-object v8, v13

    check-cast v8, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-static {v8, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4f

    invoke-virtual {v7, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4f

    :cond_66
    invoke-virtual {v9}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    const-wide v10, 0x25900000000L

    invoke-static {v10, v11, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v1, v15, v15, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    if-ne v2, v5, :cond_8e

    iget v2, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->p:I

    mul-int/lit8 v2, v2, 0x5f

    div-int/lit8 v2, v2, 0x64

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iget v2, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->q:I

    mul-int/lit8 v2, v2, 0x5f

    div-int/lit8 v2, v2, 0x64

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    const/16 v8, 0x11

    iput v8, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_a3

    :cond_8e
    iget v2, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->p:I

    mul-int v2, v2, v4

    div-int/lit8 v2, v2, 0x64

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iget v2, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->q:I

    mul-int v2, v2, v4

    div-int/lit8 v2, v2, 0x64

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    const v3, 0x800013

    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    :goto_a3
    invoke-virtual {v9, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :goto_ab
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_362

    add-int/lit8 v3, v2, 0x1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    const-wide v9, 0x2a600000000L

    invoke-static {v9, v10, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v8, v15, v15, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    iget v9, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->p:I

    mul-int v9, v9, v6

    div-int/lit8 v9, v9, 0x64

    iput v9, v8, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iget v9, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->q:I

    mul-int v9, v9, v6

    div-int/lit8 v9, v9, 0x64

    iput v9, v8, Landroid/widget/FrameLayout$LayoutParams;->height:I

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-eq v9, v5, :cond_115

    if-eq v9, v14, :cond_f7

    const v9, 0x800035

    iput v9, v8, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    rem-int/lit8 v2, v2, 0x5

    iget v10, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->q:I

    mul-int v2, v2, v10

    mul-int v2, v2, v6

    div-int/lit8 v2, v2, 0x64

    iput v2, v8, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    :goto_f3
    const v10, 0x800015

    goto :goto_11d

    :cond_f7
    const v9, 0x800035

    const v10, 0x800015

    iput v10, v8, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    if-nez v2, :cond_10b

    iget v2, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->q:I

    mul-int v2, v2, v6

    div-int/lit8 v2, v2, 0x64

    div-int/2addr v2, v14

    iput v2, v8, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    goto :goto_f3

    :cond_10b
    iget v2, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->q:I

    mul-int v2, v2, v6

    div-int/lit8 v2, v2, 0x64

    div-int/2addr v2, v14

    iput v2, v8, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    goto :goto_f3

    :cond_115
    const v9, 0x800035

    const v10, 0x800015

    iput v10, v8, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    :goto_11d
    invoke-virtual {v4, v8}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    move v2, v3

    goto :goto_ab

    :cond_122
    const v3, 0x800013

    const v9, 0x800035

    const v10, 0x800015

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v4, 0x0

    :goto_130
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_362

    add-int/lit8 v6, v4, 0x1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-virtual {v11}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v13

    const-wide v8, 0x2f300000000L

    invoke-static {v8, v9, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v13, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v13, v15, v15, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    if-ne v2, v5, :cond_167

    const/16 v8, 0x11

    iput v8, v13, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    iget v4, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->p:I

    mul-int/lit8 v4, v4, 0x5f

    div-int/lit8 v4, v4, 0x64

    iput v4, v13, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iget v4, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->q:I

    mul-int/lit8 v4, v4, 0x5f

    div-int/lit8 v4, v4, 0x64

    iput v4, v13, Landroid/widget/FrameLayout$LayoutParams;->height:I

    goto/16 :goto_355

    :cond_167
    const/16 v8, 0x11

    if-ne v2, v14, :cond_186

    if-eqz v4, :cond_175

    if-eq v4, v5, :cond_171

    const/4 v4, 0x0

    goto :goto_178

    :cond_171
    const v4, 0x800015

    goto :goto_178

    :cond_175
    const v4, 0x800013

    :goto_178
    iput v4, v13, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    iget v4, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->p:I

    div-int/2addr v4, v14

    iput v4, v13, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iget v4, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->q:I

    div-int/2addr v4, v14

    iput v4, v13, Landroid/widget/FrameLayout$LayoutParams;->height:I

    goto/16 :goto_355

    :cond_186
    const v16, 0x800055

    const v3, 0x800033

    const/4 v8, 0x5

    const/4 v9, 0x3

    if-gt v9, v2, :cond_1b9

    if-ge v2, v8, :cond_1b9

    if-eqz v4, :cond_1a8

    if-eq v4, v5, :cond_1a4

    if-eq v4, v14, :cond_1a0

    if-eq v4, v9, :cond_19c

    const/4 v9, 0x0

    goto :goto_1ab

    :cond_19c
    const v9, 0x800055

    goto :goto_1ab

    :cond_1a0
    const v9, 0x800053

    goto :goto_1ab

    :cond_1a4
    const v9, 0x800035

    goto :goto_1ab

    :cond_1a8
    const v9, 0x800033

    :goto_1ab
    iput v9, v13, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    iget v3, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->p:I

    div-int/2addr v3, v14

    iput v3, v13, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iget v3, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->q:I

    div-int/2addr v3, v14

    iput v3, v13, Landroid/widget/FrameLayout$LayoutParams;->height:I

    goto/16 :goto_355

    :cond_1b9
    const/16 v5, 0xa

    if-gt v8, v2, :cond_1f2

    if-ge v2, v5, :cond_1f2

    packed-switch v4, :pswitch_data_364

    const/4 v8, 0x0

    goto :goto_1e4

    :pswitch_1c4
    const v8, 0x800055

    goto :goto_1e4

    :pswitch_1c8
    const/16 v8, 0x51

    goto :goto_1e4

    :pswitch_1cb
    const v8, 0x800053

    goto :goto_1e4

    :pswitch_1cf
    const v8, 0x800015

    goto :goto_1e4

    :pswitch_1d3
    const/16 v8, 0x11

    goto :goto_1e4

    :pswitch_1d6
    const v8, 0x800013

    goto :goto_1e4

    :pswitch_1da
    const v8, 0x800035

    goto :goto_1e4

    :pswitch_1de
    const/16 v8, 0x31

    goto :goto_1e4

    :pswitch_1e1
    const v8, 0x800033

    :goto_1e4
    iput v8, v13, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    iget v3, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->p:I

    div-int/2addr v3, v9

    iput v3, v13, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iget v3, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->q:I

    div-int/2addr v3, v9

    iput v3, v13, Landroid/widget/FrameLayout$LayoutParams;->height:I

    goto/16 :goto_355

    :cond_1f2
    const/16 v16, 0x5

    const/16 v8, 0xd

    if-gt v5, v2, :cond_250

    if-ge v2, v8, :cond_250

    iget v5, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->p:I

    div-int/lit8 v5, v5, 0x4

    iget v8, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->q:I

    div-int/2addr v8, v9

    iput v3, v13, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    packed-switch v4, :pswitch_data_37a

    goto :goto_24a

    :pswitch_207
    mul-int/lit8 v3, v5, 0x3

    mul-int/lit8 v4, v8, 0x2

    invoke-virtual {v13, v3, v4, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_24a

    :pswitch_20f
    mul-int/lit8 v3, v5, 0x2

    mul-int/lit8 v4, v8, 0x2

    invoke-virtual {v13, v3, v4, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_24a

    :pswitch_217
    mul-int/lit8 v3, v8, 0x2

    invoke-virtual {v13, v5, v3, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_24a

    :pswitch_21d
    mul-int/lit8 v3, v8, 0x2

    invoke-virtual {v13, v15, v3, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_24a

    :pswitch_223
    mul-int/lit8 v3, v5, 0x3

    invoke-virtual {v13, v3, v8, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_24a

    :pswitch_229
    mul-int/lit8 v3, v5, 0x2

    invoke-virtual {v13, v3, v8, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_24a

    :pswitch_22f
    invoke-virtual {v13, v5, v8, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_24a

    :pswitch_233
    invoke-virtual {v13, v15, v8, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_24a

    :pswitch_237
    mul-int/lit8 v3, v5, 0x3

    invoke-virtual {v13, v3, v15, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_24a

    :pswitch_23d
    mul-int/lit8 v3, v5, 0x2

    invoke-virtual {v13, v3, v15, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_24a

    :pswitch_243
    invoke-virtual {v13, v5, v15, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_24a

    :pswitch_247
    invoke-virtual {v13, v15, v15, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    :goto_24a
    iput v5, v13, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iput v8, v13, Landroid/widget/FrameLayout$LayoutParams;->height:I

    goto/16 :goto_355

    :cond_250
    const/16 v5, 0x10

    if-gt v8, v2, :cond_2c0

    if-ge v2, v5, :cond_2c0

    iget v5, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->p:I

    div-int/lit8 v5, v5, 0x5

    iget v8, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->q:I

    div-int/2addr v8, v9

    iput v3, v13, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    packed-switch v4, :pswitch_data_396

    goto :goto_2ba

    :pswitch_263
    mul-int/lit8 v3, v5, 0x4

    mul-int/lit8 v4, v8, 0x2

    invoke-virtual {v13, v3, v4, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_2ba

    :pswitch_26b
    mul-int/lit8 v3, v5, 0x3

    mul-int/lit8 v4, v8, 0x2

    invoke-virtual {v13, v3, v4, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_2ba

    :pswitch_273
    mul-int/lit8 v3, v5, 0x2

    mul-int/lit8 v4, v8, 0x2

    invoke-virtual {v13, v3, v4, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_2ba

    :pswitch_27b
    mul-int/lit8 v3, v8, 0x2

    invoke-virtual {v13, v5, v3, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_2ba

    :pswitch_281
    mul-int/lit8 v3, v8, 0x2

    invoke-virtual {v13, v15, v3, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_2ba

    :pswitch_287
    mul-int/lit8 v3, v5, 0x4

    invoke-virtual {v13, v3, v8, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_2ba

    :pswitch_28d
    mul-int/lit8 v3, v5, 0x3

    invoke-virtual {v13, v3, v8, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_2ba

    :pswitch_293
    mul-int/lit8 v3, v5, 0x2

    invoke-virtual {v13, v3, v8, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_2ba

    :pswitch_299
    invoke-virtual {v13, v5, v8, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_2ba

    :pswitch_29d
    invoke-virtual {v13, v15, v8, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_2ba

    :pswitch_2a1
    mul-int/lit8 v3, v5, 0x4

    invoke-virtual {v13, v3, v15, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_2ba

    :pswitch_2a7
    mul-int/lit8 v3, v5, 0x3

    invoke-virtual {v13, v3, v15, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_2ba

    :pswitch_2ad
    mul-int/lit8 v3, v5, 0x2

    invoke-virtual {v13, v3, v15, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_2ba

    :pswitch_2b3
    invoke-virtual {v13, v5, v15, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_2ba

    :pswitch_2b7
    invoke-virtual {v13, v15, v15, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    :goto_2ba
    iput v5, v13, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iput v8, v13, Landroid/widget/FrameLayout$LayoutParams;->height:I

    goto/16 :goto_355

    :cond_2c0
    if-gt v5, v2, :cond_355

    if-ge v2, v7, :cond_355

    iget v5, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->p:I

    div-int/lit8 v5, v5, 0x5

    iget v8, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->q:I

    div-int/lit8 v8, v8, 0x4

    iput v3, v13, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    packed-switch v4, :pswitch_data_3b8

    goto/16 :goto_351

    :pswitch_2d3
    mul-int/lit8 v3, v5, 0x4

    mul-int/lit8 v4, v8, 0x3

    invoke-virtual {v13, v3, v4, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto/16 :goto_351

    :pswitch_2dc
    mul-int/lit8 v3, v5, 0x3

    mul-int/lit8 v4, v8, 0x3

    invoke-virtual {v13, v3, v4, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto/16 :goto_351

    :pswitch_2e5
    mul-int/lit8 v3, v5, 0x2

    mul-int/lit8 v4, v8, 0x3

    invoke-virtual {v13, v3, v4, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto/16 :goto_351

    :pswitch_2ee
    mul-int/lit8 v3, v8, 0x3

    invoke-virtual {v13, v5, v3, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_351

    :pswitch_2f4
    mul-int/lit8 v3, v8, 0x3

    invoke-virtual {v13, v15, v3, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_351

    :pswitch_2fa
    mul-int/lit8 v3, v5, 0x4

    mul-int/lit8 v4, v8, 0x2

    invoke-virtual {v13, v3, v4, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_351

    :pswitch_302
    mul-int/lit8 v3, v5, 0x3

    mul-int/lit8 v4, v8, 0x2

    invoke-virtual {v13, v3, v4, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_351

    :pswitch_30a
    mul-int/lit8 v3, v5, 0x2

    mul-int/lit8 v4, v8, 0x2

    invoke-virtual {v13, v3, v4, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_351

    :pswitch_312
    mul-int/lit8 v3, v8, 0x2

    invoke-virtual {v13, v5, v3, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_351

    :pswitch_318
    mul-int/lit8 v3, v8, 0x2

    invoke-virtual {v13, v15, v3, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_351

    :pswitch_31e
    mul-int/lit8 v3, v5, 0x4

    invoke-virtual {v13, v3, v8, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_351

    :pswitch_324
    mul-int/lit8 v3, v5, 0x3

    invoke-virtual {v13, v3, v8, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_351

    :pswitch_32a
    mul-int/lit8 v3, v5, 0x2

    invoke-virtual {v13, v3, v8, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_351

    :pswitch_330
    invoke-virtual {v13, v5, v8, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_351

    :pswitch_334
    invoke-virtual {v13, v15, v8, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_351

    :pswitch_338
    mul-int/lit8 v3, v5, 0x4

    invoke-virtual {v13, v3, v15, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_351

    :pswitch_33e
    mul-int/lit8 v3, v5, 0x3

    invoke-virtual {v13, v3, v15, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_351

    :pswitch_344
    mul-int/lit8 v3, v5, 0x2

    invoke-virtual {v13, v3, v15, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_351

    :pswitch_34a
    invoke-virtual {v13, v5, v15, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_351

    :pswitch_34e
    invoke-virtual {v13, v15, v15, v15, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    :goto_351
    iput v5, v13, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iput v8, v13, Landroid/widget/FrameLayout$LayoutParams;->height:I

    :cond_355
    :goto_355
    invoke-virtual {v11, v13}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    move v4, v6

    const v3, 0x800013

    const/4 v5, 0x1

    const v9, 0x800035

    goto/16 :goto_130

    :cond_362
    :goto_362
    return-void

    nop

    :pswitch_data_364
    .packed-switch 0x0
        :pswitch_1e1
        :pswitch_1de
        :pswitch_1da
        :pswitch_1d6
        :pswitch_1d3
        :pswitch_1cf
        :pswitch_1cb
        :pswitch_1c8
        :pswitch_1c4
    .end packed-switch

    :pswitch_data_37a
    .packed-switch 0x0
        :pswitch_247
        :pswitch_243
        :pswitch_23d
        :pswitch_237
        :pswitch_233
        :pswitch_22f
        :pswitch_229
        :pswitch_223
        :pswitch_21d
        :pswitch_217
        :pswitch_20f
        :pswitch_207
    .end packed-switch

    :pswitch_data_396
    .packed-switch 0x0
        :pswitch_2b7
        :pswitch_2b3
        :pswitch_2ad
        :pswitch_2a7
        :pswitch_2a1
        :pswitch_29d
        :pswitch_299
        :pswitch_293
        :pswitch_28d
        :pswitch_287
        :pswitch_281
        :pswitch_27b
        :pswitch_273
        :pswitch_26b
        :pswitch_263
    .end packed-switch

    :pswitch_data_3b8
    .packed-switch 0x0
        :pswitch_34e
        :pswitch_34a
        :pswitch_344
        :pswitch_33e
        :pswitch_338
        :pswitch_334
        :pswitch_330
        :pswitch_32a
        :pswitch_324
        :pswitch_31e
        :pswitch_318
        :pswitch_312
        :pswitch_30a
        :pswitch_302
        :pswitch_2fa
        :pswitch_2f4
        :pswitch_2ee
        :pswitch_2e5
        :pswitch_2dc
        :pswitch_2d3
    .end packed-switch
.end method

.method public final v(Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;)V
    .registers 4

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->n:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    :cond_9
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->n:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    if-eqz v0, :cond_17

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->getPlayer()Ltg/h;

    move-result-object v0

    if-eqz v0, :cond_17

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ltg/h;->m(F)V

    :cond_17
    iput-object p1, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->n:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->getPlayer()Ltg/h;

    move-result-object p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Ltg/h;->m(F)V

    return-void
.end method

.method public final w()V
    .registers 14
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SetTextI18n"
        }
    .end annotation

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->r:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_7d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v6, v3, 0x1

    if-ltz v3, :cond_79

    check-cast v4, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->getTextIndex()Landroid/widget/TextView;

    move-result-object v3

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->getTextIndex()Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->getChannel()Lng/e;

    move-result-object v8

    if-eqz v8, :cond_77

    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->getTextHolder()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->getChannelIcon()Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    move-result-object v3

    invoke-virtual {v3, v8}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->c(Lng/e;)V

    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->getChannelTitle()Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v8}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->getShowTitle()Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->getEpg()Lfg/c;

    move-result-object v4

    if-eqz v4, :cond_61

    invoke-virtual {v4}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_61

    goto :goto_74

    :cond_61
    sget-object v4, Lah/e2;->a:Lah/e2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lah/e2;->e:Lah/i0;

    const-wide/16 v10, 0x0

    const/4 v12, 0x6

    const/4 v9, 0x0

    invoke-static/range {v7 .. v12}, Lah/i0;->u(Lah/i0;Lng/e;ZJI)Lng/h;

    move-result-object v4

    invoke-virtual {v4}, Lng/h;->r()Ljava/lang/String;

    move-result-object v4

    :goto_74
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_77
    move v3, v6

    goto :goto_e

    :cond_79
    invoke-static {}, Ldc/l;->N()V

    throw v5

    :cond_7d
    sget-object v1, Lag/g0;->c:Lcc/n;

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/StudioActivity;->s:Landroid/widget/FrameLayout;

    if-nez v1, :cond_8e

    const-wide v1, 0x34000000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_8f

    :cond_8e
    move-object v5, v1

    :goto_8f
    sget-object v1, Lkg/g3;->t3:Lkg/g3;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lkg/g3;->t(Z)J

    move-result-wide v1

    long-to-int v2, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    long-to-double v3, v3

    mul-double v1, v1, v3

    double-to-long v1, v1

    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, v5}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    new-instance v4, Lstudio/scillarium/ottnavigator/StudioActivity$c;

    invoke-direct {v4, v3, v0, p0}, Lstudio/scillarium/ottnavigator/StudioActivity$c;-><init>(Ljava/lang/ref/WeakReference;ILstudio/scillarium/ottnavigator/StudioActivity;)V

    const-wide/16 v5, 0x0

    cmp-long v0, v1, v5

    if-gtz v0, :cond_c1

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_c1
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v4, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final x()V
    .registers 25

    move-object/from16 v0, p0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/StudioActivity;->w()V

    new-instance v1, Lsh/h;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f1304e5

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x11500000000L

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v3, Lah/m2;

    const/4 v4, 0x3

    invoke-direct {v3, v0, v4}, Lah/m2;-><init>(Ljava/lang/Object;I)V

    const/4 v6, 0x4

    invoke-direct {v1, v2, v3, v6}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v19

    const/4 v3, 0x0

    :goto_2f
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_93

    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v8, v3, 0x1

    if-ltz v3, :cond_8f

    check-cast v6, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-virtual {v6}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->getChannel()Lng/e;

    move-result-object v9

    if-eqz v9, :cond_4a

    invoke-virtual {v9}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v7

    :cond_4a
    const-string v9, ". "

    invoke-static {v8, v9, v7}, Landroidx/appcompat/widget/z;->e(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    move-object v9, v2

    move-object v2, v7

    new-instance v7, Lgg/a;

    const/16 v10, 0xf

    invoke-direct {v7, v10}, Lgg/a;-><init>(I)V

    new-instance v10, Ljg/z0;

    invoke-direct {v10, v0, v3, v6}, Ljg/z0;-><init>(Lstudio/scillarium/ottnavigator/StudioActivity;ILstudio/scillarium/ottnavigator/ui/views/StudioVideoView;)V

    const v18, 0xffde

    const/4 v3, 0x0

    const/4 v6, 0x3

    const/4 v4, 0x0

    move-object v11, v5

    const/4 v5, 0x0

    const/4 v12, 0x3

    const/4 v6, 0x0

    move v13, v8

    const/4 v8, 0x0

    move-object v14, v9

    const/4 v9, 0x0

    move-object/from16 v17, v10

    const/4 v10, 0x0

    move-object v15, v11

    const/4 v11, 0x0

    const/16 v16, 0x3

    const/4 v12, 0x0

    move/from16 v20, v13

    const/4 v13, 0x0

    move-object/from16 v21, v14

    const/4 v14, 0x0

    move-object/from16 v22, v15

    const/4 v15, 0x0

    const/16 v23, 0x3

    const/16 v16, 0x0

    move-object/from16 v0, v22

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const/4 v4, 0x3

    move-object v5, v0

    move/from16 v3, v20

    move-object/from16 v2, v21

    move-object/from16 v0, p0

    goto :goto_2f

    :cond_8f
    invoke-static {}, Ldc/l;->N()V

    throw v7

    :cond_93
    move-object/from16 v21, v2

    move-object v0, v5

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f1304df

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v4, 0x12500000000L

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const v4, 0x7f13006d

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x13500000000L

    invoke-static {v5, v6, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-string v5, " ("

    const-string v6, ")"

    invoke-static {v2, v5, v4, v6}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x348

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v4, Lah/c5;

    const/4 v5, 0x2

    move-object/from16 v6, p0

    invoke-direct {v4, v6, v5}, Lah/c5;-><init>(Ljava/lang/Object;I)V

    const v18, 0xffbe

    const v9, 0x7f1304df

    const/4 v3, 0x0

    move-object/from16 v17, v4

    const/4 v4, 0x0

    const/4 v10, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v11, v7

    const/4 v7, 0x0

    const v12, 0x7f1304df

    const/4 v9, 0x0

    const/4 v13, 0x2

    const/4 v10, 0x0

    move-object v14, v11

    const/4 v11, 0x0

    const v15, 0x7f1304df

    const/4 v12, 0x0

    const/16 v16, 0x2

    const/4 v13, 0x0

    move-object/from16 v19, v14

    const/4 v14, 0x0

    const v20, 0x7f1304df

    const/4 v15, 0x0

    const/16 v22, 0x2

    const/16 v16, 0x0

    move-object/from16 v22, v0

    const v0, 0x7f1304df

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x14500000000L

    move-object/from16 v0, v22

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v3, 0x4f2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v3, Ljg/o0;

    const/4 v4, 0x1

    move-object/from16 v5, p0

    invoke-direct {v3, v4, v5}, Ljg/o0;-><init>(ILstudio/scillarium/ottnavigator/StudioActivity;)V

    move-object/from16 v17, v3

    const/4 v3, 0x0

    const/4 v6, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x1

    const/4 v6, 0x0

    const/4 v9, 0x1

    const/4 v7, 0x0

    const/4 v10, 0x1

    const/4 v9, 0x0

    const/4 v11, 0x1

    const/4 v10, 0x0

    const/4 v12, 0x1

    const/4 v11, 0x0

    const/4 v13, 0x1

    const/4 v12, 0x0

    const/4 v14, 0x1

    const/4 v13, 0x0

    const/4 v15, 0x1

    const/4 v14, 0x0

    const/16 v16, 0x1

    const/4 v15, 0x0

    const/16 v19, 0x1

    const/16 v16, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v2, 0x7f130491

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x15500000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v1, v2}, Lsh/h;->i(Ljava/lang/String;)V

    sget-object v2, Lcg/l;->j:Lcg/l;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v11, 0x0

    invoke-static {v2, v11}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v2

    if-eqz v2, :cond_16b

    iget-object v7, v2, Lcg/w;->c:Ljava/util/Map;

    move-object v2, v7

    goto :goto_16c

    :cond_16b
    move-object v2, v11

    :goto_16c
    invoke-virtual/range {v21 .. v21}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v3

    const/4 v4, 0x1

    if-le v3, v4, :cond_1be

    const v3, 0x7f13046d

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v5, 0x16500000000L

    invoke-static {v5, v6, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v5, 0x192

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v5, Lah/m4;

    const/4 v7, 0x2

    move-object/from16 v6, p0

    invoke-direct {v5, v7, v6, v2}, Lah/m4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v18, 0xffbe

    move-object v11, v2

    move-object v2, v3

    const/4 v3, 0x0

    const/4 v9, 0x1

    const/4 v4, 0x0

    move-object/from16 v17, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v16, 0x2

    const/4 v7, 0x0

    const/4 v10, 0x1

    const/4 v9, 0x0

    const/4 v12, 0x1

    const/4 v10, 0x0

    move-object v13, v11

    const/4 v11, 0x0

    const/4 v14, 0x1

    const/4 v12, 0x0

    move-object v15, v13

    const/4 v13, 0x0

    const/16 v19, 0x1

    const/4 v14, 0x0

    move-object/from16 v20, v15

    const/4 v15, 0x0

    const/16 v22, 0x2

    const/16 v16, 0x0

    move-object/from16 v22, v0

    const/4 v0, 0x1

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_1c3

    :cond_1be
    move-object/from16 v22, v0

    move-object/from16 v20, v2

    const/4 v0, 0x1

    :goto_1c3
    if-eqz v20, :cond_206

    invoke-interface/range {v20 .. v20}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    xor-int/2addr v2, v0

    if-ne v2, v0, :cond_206

    const v0, 0x7f130465

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x17500000000L

    move-object/from16 v0, v22

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v3, 0xd7

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v3, Ldh/g;

    const/4 v6, 0x3

    move-object/from16 v4, p0

    invoke-direct {v3, v4, v6}, Ldh/g;-><init>(Ljava/lang/Object;I)V

    const v18, 0xffbe

    move-object/from16 v17, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_208

    :cond_206
    move-object/from16 v0, v22

    :goto_208
    const v2, 0x7f130336

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x18500000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v3, 0x754

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v3, Ldh/h;

    const/4 v5, 0x2

    move-object/from16 v4, p0

    invoke-direct {v3, v4, v5}, Ldh/h;-><init>(Ljava/lang/Object;I)V

    const v18, 0xffbe

    move-object/from16 v17, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v16, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v22, 0x2

    const/16 v16, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v2, 0x7f13032e

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x19500000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v0, 0x205

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v0, Ldh/i;

    const/4 v5, 0x2

    move-object/from16 v3, p0

    invoke-direct {v0, v3, v5}, Ldh/i;-><init>(Ljava/lang/Object;I)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v17, v0

    move-object/from16 v0, p0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-virtual {v1, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public final y()V
    .registers 24

    move-object/from16 v0, p0

    sget-object v1, Lcg/l;->j:Lcg/l;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v1

    if-eqz v1, :cond_e0

    iget-object v1, v1, Lcg/w;->c:Ljava/util/Map;

    if-eqz v1, :cond_e0

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_19

    goto :goto_1a

    :cond_19
    move-object v1, v2

    :goto_1a
    if-nez v1, :cond_1e

    goto/16 :goto_e0

    :cond_1e
    new-instance v3, Lsh/h;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f130465

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x1b200000000L

    sget-object v7, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v5, v6, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v5, 0x6

    invoke-direct {v3, v4, v2, v5}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const/4 v2, 0x1

    const/4 v4, 0x1

    :goto_3d
    const/16 v6, 0xa

    if-ge v4, v6, :cond_dd

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-nez v6, :cond_53

    :cond_4d
    move/from16 v21, v4

    const/16 v22, 0x6

    goto/16 :goto_d8

    :cond_53
    new-array v7, v2, [C

    const/16 v8, 0x2c

    const/4 v9, 0x0

    aput-char v8, v7, v9

    invoke-static {v6, v7, v5}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v7

    check-cast v7, Ljava/lang/Iterable;

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_69
    :goto_69
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_86

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    sget-object v11, Lah/e2;->a:Lah/e2;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v11, Lah/e2;->e:Lah/i0;

    invoke-static {v11, v8}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v8

    if-eqz v8, :cond_69

    invoke-virtual {v10, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_69

    :cond_86
    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_4d

    new-instance v14, Lah/o5;

    const/4 v7, 0x5

    invoke-direct {v14, v7}, Lah/o5;-><init>(I)V

    const/16 v15, 0x1f

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v10 .. v15}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v7

    sget-boolean v8, Lvh/m1;->a:Z

    add-int/lit8 v8, v4, -0x1

    invoke-static {v8}, Lvh/m1;->s(I)I

    move-result v8

    new-instance v10, Lgg/a;

    invoke-direct {v10, v8}, Lgg/a;-><init>(I)V

    new-instance v8, Ljg/y0;

    invoke-direct {v8, v9, v0, v6}, Ljg/y0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v20, 0xffde

    const/4 v6, 0x6

    const/4 v5, 0x0

    const/4 v9, 0x6

    const/4 v6, 0x0

    move v11, v4

    move-object v4, v7

    const/4 v7, 0x0

    move-object/from16 v19, v8

    const/4 v8, 0x0

    move-object v9, v10

    const/4 v12, 0x6

    const/4 v10, 0x0

    move v13, v11

    const/4 v11, 0x0

    const/4 v14, 0x6

    const/4 v12, 0x0

    move v15, v13

    const/4 v13, 0x0

    const/16 v16, 0x6

    const/4 v14, 0x0

    move/from16 v17, v15

    const/4 v15, 0x0

    const/16 v18, 0x6

    const/16 v16, 0x0

    move/from16 v21, v17

    const/16 v17, 0x0

    const/16 v22, 0x6

    const/16 v18, 0x0

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :goto_d8
    add-int/lit8 v4, v21, 0x1

    const/4 v5, 0x6

    goto/16 :goto_3d

    :cond_dd
    invoke-virtual {v3, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    :cond_e0
    :goto_e0
    return-void
.end method

.method public final z(ILstudio/scillarium/ottnavigator/ui/views/StudioVideoView;)V
    .registers 27

    move-object/from16 v0, p0

    move-object/from16 v2, p2

    new-instance v3, Lsh/h;

    add-int/lit8 v4, p1, 0x1

    invoke-virtual {v2}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->getChannel()Lng/e;

    move-result-object v5

    if-eqz v5, :cond_13

    invoke-virtual {v5}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v5

    goto :goto_14

    :cond_13
    const/4 v5, 0x0

    :goto_14
    const-string v6, ". "

    invoke-static {v4, v6, v5}, Landroidx/appcompat/widget/z;->e(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljg/o0;

    const/4 v6, 0x0

    invoke-direct {v5, v6, v0}, Ljg/o0;-><init>(ILstudio/scillarium/ottnavigator/StudioActivity;)V

    const/4 v7, 0x4

    invoke-direct {v3, v4, v5, v7}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iget-object v4, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->o:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-static {v4, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    if-eqz v4, :cond_7b

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v7, 0x7f1304e1

    invoke-virtual {v4, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-wide v7, 0x1d900000000L

    invoke-static {v7, v8, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v7, 0x5b1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v7, Lch/f;

    const/4 v8, 0x3

    invoke-direct {v7, v0, v8}, Lch/f;-><init>(Ljava/lang/Object;I)V

    const v20, 0xffbe

    move-object v8, v5

    const/4 v5, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x0

    move-object/from16 v19, v7

    const/4 v7, 0x0

    move-object v11, v8

    const/4 v8, 0x0

    const/4 v12, 0x0

    const/4 v9, 0x0

    move-object v13, v11

    const/4 v11, 0x0

    const/4 v14, 0x0

    const/4 v12, 0x0

    move-object v15, v13

    const/4 v13, 0x0

    const/16 v16, 0x0

    const/4 v14, 0x0

    move-object/from16 v17, v15

    const/4 v15, 0x0

    const/16 v18, 0x0

    const/16 v16, 0x0

    move-object/from16 v21, v17

    const/16 v17, 0x0

    const/16 v22, 0x0

    const/16 v18, 0x0

    move-object/from16 v1, v21

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_7c

    :cond_7b
    move-object v1, v5

    :goto_7c
    iget-object v4, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->o:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-static {v4, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    iget-object v5, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    const/4 v6, 0x1

    if-nez v4, :cond_d7

    invoke-virtual {v5}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v4

    if-le v4, v6, :cond_d7

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v7, 0x7f1304e0

    invoke-virtual {v4, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-wide v7, 0x1e900000000L

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v7, 0x5ae

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v7, Lig/a;

    invoke-direct {v7, v6, v0, v2}, Lig/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v20, 0xffbe

    move-object v8, v5

    const/4 v5, 0x0

    const/4 v9, 0x1

    const/4 v6, 0x0

    move-object/from16 v19, v7

    const/4 v7, 0x0

    move-object v11, v8

    const/4 v8, 0x0

    const/4 v12, 0x1

    const/4 v9, 0x0

    move-object v13, v11

    const/4 v11, 0x0

    const/4 v14, 0x1

    const/4 v12, 0x0

    move-object v15, v13

    const/4 v13, 0x0

    const/16 v16, 0x1

    const/4 v14, 0x0

    move-object/from16 v17, v15

    const/4 v15, 0x0

    const/16 v18, 0x1

    const/16 v16, 0x0

    move-object/from16 v21, v17

    const/16 v17, 0x0

    const/16 v23, 0x1

    const/16 v18, 0x0

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_d9

    :cond_d7
    move-object/from16 v21, v5

    :goto_d9
    iget-object v4, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->n:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-static {v4, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_11a

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f1304e4

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x1f900000000L

    invoke-static {v5, v6, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v5, 0x57d

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v5, Ljg/p0;

    const/4 v14, 0x0

    invoke-direct {v5, v14, v0, v2}, Ljg/p0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v20, 0xffbe

    move-object/from16 v19, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_11a
    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f130413

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x20900000000L

    invoke-static {v5, v6, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v5, 0x4e0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v5, Ljg/q0;

    const/4 v14, 0x0

    invoke-direct {v5, v14, v0, v2}, Ljg/q0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v20, 0xffbe

    move-object/from16 v19, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v4, 0x7f1304e3

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x21900000000L

    invoke-static {v5, v6, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v5, 0x838

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v5, Lag/h;

    const/4 v6, 0x2

    invoke-direct {v5, v6, v0, v2}, Lag/h;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    move-object/from16 v19, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-virtual {v2}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->getChannel()Lng/e;

    move-result-object v4

    if-eqz v4, :cond_1c0

    const v4, 0x7f130463

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x22900000000L

    invoke-static {v5, v6, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v9, Lgg/a;

    const/16 v5, 0x4f

    invoke-direct {v9, v5}, Lgg/a;-><init>(I)V

    new-instance v5, Lah/z3;

    const/4 v6, 0x1

    invoke-direct {v5, v6, v0, v2}, Lah/z3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v20, 0xffde

    move-object/from16 v19, v5

    const/4 v5, 0x0

    const/4 v14, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v16, 0x1

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v18, 0x1

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v23, 0x1

    const/16 v18, 0x0

    const/4 v0, 0x1

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_1c1

    :cond_1c0
    const/4 v0, 0x1

    :goto_1c1
    invoke-virtual/range {v21 .. v21}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v4

    if-le v4, v0, :cond_205

    const v0, 0x7f130142

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v4, 0x23900000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v1, 0x655

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v1, Ljg/r0;

    move-object/from16 v4, p0

    move/from16 v5, p1

    invoke-direct {v1, v4, v5, v2}, Ljg/r0;-><init>(Lstudio/scillarium/ottnavigator/StudioActivity;ILstudio/scillarium/ottnavigator/ui/views/StudioVideoView;)V

    const v18, 0xffbe

    move-object/from16 v17, v1

    move-object v1, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    move-object v2, v0

    move-object/from16 v0, p0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v3, v1

    goto :goto_207

    :cond_205
    move-object/from16 v0, p0

    :goto_207
    invoke-virtual {v3, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

###### Class studio.scillarium.ottnavigator.StudioActivity.a (studio.scillarium.ottnavigator.StudioActivity$a)
.class public final Lstudio/scillarium/ottnavigator/StudioActivity$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/StudioActivity;

.field public final synthetic b:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

.field public final synthetic c:Z


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/StudioActivity;Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;Z)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/StudioActivity$a;->a:Lstudio/scillarium/ottnavigator/StudioActivity;

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/StudioActivity$a;->b:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    iput-boolean p3, p0, Lstudio/scillarium/ottnavigator/StudioActivity$a;->c:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/StudioActivity$a;->a:Lstudio/scillarium/ottnavigator/StudioActivity;

    const/4 v1, 0x0

    :try_start_3
    iget-object v2, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->s:Landroid/widget/FrameLayout;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_5} :catch_13

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    if-nez v2, :cond_15

    const-wide v4, 0x4c300000000L

    :try_start_e
    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v2, v1

    goto :goto_15

    :catch_13
    move-exception v0

    goto :goto_62

    :cond_15
    :goto_15
    iget-object v4, p0, Lstudio/scillarium/ottnavigator/StudioActivity$a;->b:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-boolean v2, p0, Lstudio/scillarium/ottnavigator/StudioActivity$a;->c:Z

    if-nez v2, :cond_61

    sget-object v2, Lag/g0;->c:Lcc/n;

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->s:Landroid/widget/FrameLayout;

    if-nez v2, :cond_2d

    const-wide v4, 0x4ca00000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v2, v1

    :cond_2d
    const/4 v3, -0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    if-eqz v2, :cond_3e

    new-instance v5, Ljava/lang/ref/WeakReference;

    invoke-direct {v5, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    goto :goto_3f

    :cond_3e
    move-object v5, v1

    :goto_3f
    new-instance v2, Lstudio/scillarium/ottnavigator/StudioActivity$b;

    invoke-direct {v2, v5, v0}, Lstudio/scillarium/ottnavigator/StudioActivity$b;-><init>(Ljava/lang/ref/WeakReference;Lstudio/scillarium/ottnavigator/StudioActivity;)V

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-gtz v0, :cond_56

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_56
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_61
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_61} :catch_13

    :cond_61
    return-void

    :goto_62
    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class studio.scillarium.ottnavigator.StudioActivity.b (studio.scillarium.ottnavigator.StudioActivity$b)
.class public final Lstudio/scillarium/ottnavigator/StudioActivity$b;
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

.field public final synthetic b:Lstudio/scillarium/ottnavigator/StudioActivity;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Lstudio/scillarium/ottnavigator/StudioActivity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/StudioActivity$b;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/StudioActivity$b;->b:Lstudio/scillarium/ottnavigator/StudioActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/StudioActivity$b;->b:Lstudio/scillarium/ottnavigator/StudioActivity;

    :try_start_2
    iget-object v1, p0, Lstudio/scillarium/ottnavigator/StudioActivity$b;->a:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_18

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-nez v1, :cond_f

    goto :goto_15

    :cond_f
    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_18

    :goto_15
    return-void

    :catch_16
    move-exception v0

    goto :goto_1f

    :cond_18
    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/StudioActivity;->t()V

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/StudioActivity;->w()V
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_1e} :catch_16

    return-void

    :goto_1f
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class studio.scillarium.ottnavigator.StudioActivity.c (studio.scillarium.ottnavigator.StudioActivity$c)
.class public final Lstudio/scillarium/ottnavigator/StudioActivity$c;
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

.field public final synthetic b:I

.field public final synthetic c:Lstudio/scillarium/ottnavigator/StudioActivity;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;ILstudio/scillarium/ottnavigator/StudioActivity;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/StudioActivity$c;->a:Ljava/lang/ref/WeakReference;

    iput p2, p0, Lstudio/scillarium/ottnavigator/StudioActivity$c;->b:I

    iput-object p3, p0, Lstudio/scillarium/ottnavigator/StudioActivity$c;->c:Lstudio/scillarium/ottnavigator/StudioActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/StudioActivity$c;->c:Lstudio/scillarium/ottnavigator/StudioActivity;

    :try_start_2
    iget-object v1, p0, Lstudio/scillarium/ottnavigator/StudioActivity$c;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-nez v1, :cond_d

    goto :goto_43

    :cond_d
    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_14

    goto :goto_43

    :cond_14
    iget v1, p0, Lstudio/scillarium/ottnavigator/StudioActivity$c;->b:I

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->r:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    if-ne v1, v2, :cond_43

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_24
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_43

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->getTextIndex()Landroid/widget/TextView;

    move-result-object v2

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->getTextHolder()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V
    :try_end_40
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_40} :catch_41

    goto :goto_24

    :catch_41
    move-exception v0

    goto :goto_44

    :cond_43
    :goto_43
    return-void

    :goto_44
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class jg.r0 (jg.r0)
.class public final synthetic Ljg/r0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/StudioActivity;

.field public final synthetic b:I

.field public final synthetic c:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/StudioActivity;ILstudio/scillarium/ottnavigator/ui/views/StudioVideoView;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/r0;->a:Lstudio/scillarium/ottnavigator/StudioActivity;

    iput p2, p0, Ljg/r0;->b:I

    iput-object p3, p0, Ljg/r0;->c:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 25

    move-object/from16 v0, p0

    sget v1, Lstudio/scillarium/ottnavigator/StudioActivity;->u:I

    iget-object v1, v0, Ljg/r0;->a:Lstudio/scillarium/ottnavigator/StudioActivity;

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/StudioActivity;->w()V

    new-instance v2, Lsh/h;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f130142

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x46d00000000L

    sget-object v6, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v4, v5, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v4, Ljg/v0;

    iget v5, v0, Ljg/r0;->b:I

    iget-object v6, v0, Ljg/r0;->c:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-direct {v4, v1, v5, v6}, Ljg/v0;-><init>(Lstudio/scillarium/ottnavigator/StudioActivity;ILstudio/scillarium/ottnavigator/ui/views/StudioVideoView;)V

    const/4 v6, 0x4

    invoke-direct {v2, v3, v4, v6}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iget-object v3, v1, Lstudio/scillarium/ottnavigator/StudioActivity;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v3

    const/16 v20, 0x0

    const/4 v4, 0x0

    :goto_38
    if-ge v4, v3, :cond_7c

    add-int/lit8 v21, v4, 0x1

    move v6, v3

    invoke-static/range {v21 .. v21}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    if-ne v5, v4, :cond_45

    const/4 v7, 0x1

    goto :goto_46

    :cond_45
    const/4 v7, 0x0

    :goto_46
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    new-instance v7, Ljg/w0;

    invoke-direct {v7, v1, v5, v4}, Ljg/w0;-><init>(Lstudio/scillarium/ottnavigator/StudioActivity;II)V

    const v19, 0xfbfe

    const/4 v4, 0x0

    move v8, v5

    const/4 v5, 0x0

    move v9, v6

    const/4 v6, 0x0

    move-object/from16 v18, v7

    const/4 v7, 0x0

    move v10, v8

    const/4 v8, 0x0

    move v11, v9

    const/4 v9, 0x0

    move v12, v10

    const/4 v10, 0x0

    move v14, v11

    const/4 v11, 0x0

    move v15, v12

    const/4 v12, 0x0

    move/from16 v16, v14

    const/4 v14, 0x0

    move/from16 v17, v15

    const/4 v15, 0x0

    move/from16 v22, v16

    const/16 v16, 0x0

    move/from16 v23, v17

    const/16 v17, 0x0

    invoke-static/range {v2 .. v19}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move/from16 v4, v21

    move/from16 v3, v22

    move/from16 v5, v23

    goto :goto_38

    :cond_7c
    invoke-virtual {v2, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1
.end method

###### Class jg.v0 (jg.v0)
.class public final synthetic Ljg/v0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/StudioActivity;

.field public final synthetic b:I

.field public final synthetic c:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/StudioActivity;ILstudio/scillarium/ottnavigator/ui/views/StudioVideoView;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/v0;->a:Lstudio/scillarium/ottnavigator/StudioActivity;

    iput p2, p0, Ljg/v0;->b:I

    iput-object p3, p0, Ljg/v0;->c:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    sget v0, Lstudio/scillarium/ottnavigator/StudioActivity;->u:I

    iget-object v0, p0, Ljg/v0;->a:Lstudio/scillarium/ottnavigator/StudioActivity;

    iget v1, p0, Ljg/v0;->b:I

    iget-object v2, p0, Ljg/v0;->c:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-virtual {v0, v1, v2}, Lstudio/scillarium/ottnavigator/StudioActivity;->z(ILstudio/scillarium/ottnavigator/ui/views/StudioVideoView;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class jg.w0 (jg.w0)
.class public final synthetic Ljg/w0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/StudioActivity;

.field public final synthetic b:I

.field public final synthetic c:I


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/StudioActivity;II)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/w0;->a:Lstudio/scillarium/ottnavigator/StudioActivity;

    iput p2, p0, Ljg/w0;->b:I

    iput p3, p0, Ljg/w0;->c:I

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 5

    iget v0, p0, Ljg/w0;->c:I

    iget-object v1, p0, Ljg/w0;->a:Lstudio/scillarium/ottnavigator/StudioActivity;

    iget-object v2, v1, Lstudio/scillarium/ottnavigator/StudioActivity;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget v3, p0, Ljg/w0;->b:I

    invoke-static {v2, v3, v0}, Ljava/util/Collections;->swap(Ljava/util/List;II)V

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/StudioActivity;->t()V

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/StudioActivity;->w()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class jg.s0 (jg.s0)
.class public final synthetic Ljg/s0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/q;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/StudioActivity;


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/StudioActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/s0;->a:Lstudio/scillarium/ottnavigator/StudioActivity;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    check-cast p1, Lng/c;

    check-cast p2, Lng/e;

    check-cast p3, Lng/h;

    sget p1, Lstudio/scillarium/ottnavigator/StudioActivity;->u:I

    const-wide v0, 0x48400000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x48c00000000L    # 2.4700031006836E-311

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p3}, Lng/h;->A()Lfg/c;

    move-result-object p1

    const/4 p3, 0x4

    iget-object v0, p0, Ljg/s0;->a:Lstudio/scillarium/ottnavigator/StudioActivity;

    invoke-static {v0, p2, p1, p3}, Lstudio/scillarium/ottnavigator/StudioActivity;->p(Lstudio/scillarium/ottnavigator/StudioActivity;Lng/e;Lfg/c;I)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class jg.t0 (jg.t0)
.class public final synthetic Ljg/t0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/StudioActivity;

.field public final synthetic b:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/StudioActivity;Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/t0;->a:Lstudio/scillarium/ottnavigator/StudioActivity;

    iput-object p2, p0, Ljg/t0;->b:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    check-cast p1, Lng/c;

    check-cast p2, Lng/e;

    sget p1, Lstudio/scillarium/ottnavigator/StudioActivity;->u:I

    const-wide v0, 0x49100000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {}, Log/b0;->g()V

    const-wide v0, 0x49900000000L

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Log/b0;->j(Ljava/lang/String;)V

    const/4 p1, 0x6

    const/4 v0, 0x0

    invoke-static {p1, v0, p2}, Lah/d1;->e(ILng/c;Lng/e;)V

    const/16 p1, 0xc

    iget-object v1, p0, Ljg/t0;->a:Lstudio/scillarium/ottnavigator/StudioActivity;

    iget-object v2, p0, Ljg/t0;->b:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-static {v1, v2, p2, v0, p1}, Lstudio/scillarium/ottnavigator/StudioActivity;->A(Lstudio/scillarium/ottnavigator/StudioActivity;Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;Lng/e;Lfg/c;I)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class jg.u0 (jg.u0)
.class public final synthetic Ljg/u0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/q;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/StudioActivity;

.field public final synthetic b:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/StudioActivity;Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/u0;->a:Lstudio/scillarium/ottnavigator/StudioActivity;

    iput-object p2, p0, Ljg/u0;->b:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    check-cast p1, Lng/c;

    check-cast p2, Lng/e;

    check-cast p3, Lng/h;

    sget p1, Lstudio/scillarium/ottnavigator/StudioActivity;->u:I

    const-wide v0, 0x4a100000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x4a900000000L

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {}, Log/b0;->d()V

    const-wide v0, 0x4ae00000000L

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Log/b0;->j(Ljava/lang/String;)V

    const/4 p1, 0x0

    const/4 v0, 0x6

    invoke-static {v0, p1, p2}, Lah/d1;->e(ILng/c;Lng/e;)V

    invoke-virtual {p3}, Lng/h;->A()Lfg/c;

    move-result-object p1

    const/16 p3, 0x8

    iget-object v0, p0, Ljg/u0;->a:Lstudio/scillarium/ottnavigator/StudioActivity;

    iget-object v1, p0, Ljg/u0;->b:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-static {v0, v1, p2, p1, p3}, Lstudio/scillarium/ottnavigator/StudioActivity;->A(Lstudio/scillarium/ottnavigator/StudioActivity;Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;Lng/e;Lfg/c;I)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
