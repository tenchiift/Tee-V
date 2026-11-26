###### Class studio.scillarium.ottnavigator.MainActivity (studio.scillarium.ottnavigator.MainActivity)
.class public final Lstudio/scillarium/ottnavigator/MainActivity;
.super Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;


# static fields
.field public static p:Z

.field public static final q:Lcc/n;

.field public static r:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lstudio/scillarium/ottnavigator/MainActivity;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public m:J

.field public n:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lstudio/scillarium/ottnavigator/c;",
            ">;"
        }
    .end annotation
.end field

.field public o:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lah/x1;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lah/x1;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lstudio/scillarium/ottnavigator/MainActivity;->q:Lcc/n;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public final k()Ljava/lang/String;
    .registers 2

    sget-object v0, Lvh/f1;->y:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public final m()V
    .registers 9

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/MainActivity;->p()Lstudio/scillarium/ottnavigator/c;

    move-result-object v0

    if-eqz v0, :cond_97

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->b()Ldh/j;

    move-result-object v1

    iget-boolean v1, v1, Ldh/j;->a:Z

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    if-eqz v1, :cond_50

    sget-object v1, Lag/g0;->c:Lcc/n;

    const/16 v1, 0x1f4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez v1, :cond_24

    move-object v1, v4

    :cond_24
    iget-object v1, v1, Lstudio/scillarium/ottnavigator/c$d;->n:Landroid/view/View;

    if-eqz v1, :cond_2e

    new-instance v7, Ljava/lang/ref/WeakReference;

    invoke-direct {v7, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    goto :goto_2f

    :cond_2e
    move-object v7, v4

    :goto_2f
    new-instance v1, Ljg/z;

    invoke-direct {v1, v7, v0}, Ljg/z;-><init>(Ljava/lang/ref/WeakReference;Lstudio/scillarium/ottnavigator/c;)V

    cmp-long v7, v5, v2

    if-gtz v7, :cond_44

    sget-object v5, Lag/g0;->c:Lcc/n;

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/Handler;

    invoke-virtual {v5, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_5e

    :cond_44
    sget-object v7, Lag/g0;->c:Lcc/n;

    invoke-virtual {v7}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/os/Handler;

    invoke-virtual {v7, v1, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_5e

    :cond_50
    iget-object v1, v0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez v1, :cond_55

    move-object v1, v4

    :cond_55
    iget-object v1, v1, Lstudio/scillarium/ottnavigator/c$d;->n:Landroid/view/View;

    if-eqz v1, :cond_5e

    const/16 v5, 0x8

    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    :cond_5e
    :goto_5e
    sget-object v1, Lag/g0;->c:Lcc/n;

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez v1, :cond_65

    move-object v1, v4

    :cond_65
    iget-object v1, v1, Lstudio/scillarium/ottnavigator/c$d;->a:Landroid/view/View;

    const/4 v5, -0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    if-eqz v1, :cond_77

    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    :cond_77
    new-instance v1, Ljg/a0;

    invoke-direct {v1, v4, v0}, Ljg/a0;-><init>(Ljava/lang/ref/WeakReference;Lstudio/scillarium/ottnavigator/c;)V

    cmp-long v0, v5, v2

    if-gtz v0, :cond_8c

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_8c
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_97
    return-void
.end method

.method public final onBackPressed()V
    .registers 9
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "MissingSuperCall"
        }
    .end annotation

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/MainActivity;->p()Lstudio/scillarium/ottnavigator/c;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_12

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/c;->c0:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/c;

    goto :goto_13

    :cond_12
    move-object v0, v1

    :goto_13
    instance-of v2, v0, Llh/b;

    if-eqz v2, :cond_3e

    check-cast v0, Llh/b;

    invoke-virtual {v0}, Landroidx/fragment/app/c;->q()Z

    move-result v2

    if-eqz v2, :cond_3e

    invoke-virtual {v0}, Landroidx/fragment/app/c;->r()Z

    move-result v2

    if-nez v2, :cond_3e

    iget-object v2, v0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    if-eqz v2, :cond_3e

    invoke-virtual {v2}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v2

    if-eqz v2, :cond_3e

    iget-object v2, v0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_3e

    invoke-virtual {v0}, Llh/b;->S()Z

    move-result v0

    if-eqz v0, :cond_3e

    goto :goto_64

    :cond_3e
    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/MainActivity;->p()Lstudio/scillarium/ottnavigator/c;

    move-result-object v0

    const/4 v2, 0x1

    if-eqz v0, :cond_4c

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/c;->Y()Z

    move-result v0

    if-ne v0, v2, :cond_4c

    goto :goto_64

    :cond_4c
    sget-boolean v0, Lkg/a;->a:Z

    sget-boolean v0, Lkg/v0$a;->a:Z

    sget-object v0, Lkg/g3;->n1:Lkg/g3;

    invoke-virtual {v0, v2}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_65

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v0

    if-eqz v0, :cond_65

    :goto_64
    return-void

    :cond_65
    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-wide v2, p0, Lstudio/scillarium/ottnavigator/MainActivity;->m:J

    const/16 v0, 0x7d0

    int-to-long v4, v0

    add-long/2addr v2, v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v4, v6

    cmp-long v0, v2, v4

    if-gez v0, :cond_94

    sget-boolean v0, Lvh/m1;->a:Z

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v2, 0x7f130432

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lstudio/scillarium/ottnavigator/MainActivity;->m:J

    return-void

    :cond_94
    sget-object v0, Lkg/f3;->W:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->a()Z

    move-result v0

    if-eqz v0, :cond_aa

    invoke-virtual {p0}, Landroid/app/Activity;->finishAndRemoveTask()V

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Lstudio/scillarium/ottnavigator/b;->c(Landroid/content/Context;Z)V

    return-void

    :cond_aa
    invoke-virtual {p0}, Landroidx/activity/ComponentActivity;->getOnBackPressedDispatcher()Le/u;

    move-result-object v0

    invoke-virtual {v0}, Le/u;->c()V

    return-void
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 3

    invoke-super {p0, p1}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/MainActivity$a;->a()Z

    move-result v0

    if-eqz v0, :cond_1a

    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_18

    const/4 v0, 0x2

    if-eq p1, v0, :cond_14

    sget-object p1, Lag/g0;->c:Lcc/n;

    return-void

    :cond_14
    const/4 p1, 0x0

    sput-boolean p1, Lstudio/scillarium/ottnavigator/MainActivity;->p:Z

    return-void

    :cond_18
    sput-boolean v0, Lstudio/scillarium/ottnavigator/MainActivity;->p:Z

    :cond_1a
    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .registers 10

    invoke-super {p0, p1}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->onCreate(Landroid/os/Bundle;)V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lstudio/scillarium/ottnavigator/MainActivity;->r:Ljava/lang/ref/WeakReference;

    invoke-static {}, Lstudio/scillarium/ottnavigator/MainActivity$a;->a()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_17

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setRequestedOrientation(I)V

    sput-boolean v1, Lstudio/scillarium/ottnavigator/MainActivity;->p:Z

    :cond_17
    new-instance v0, Lstudio/scillarium/ottnavigator/c;

    invoke-direct {v0}, Lstudio/scillarium/ottnavigator/c;-><init>()V

    iget-boolean v2, p0, Lstudio/scillarium/ottnavigator/MainActivity;->o:Z

    if-nez v2, :cond_22

    if-nez p1, :cond_27

    :cond_22
    iput-boolean v1, v0, Lstudio/scillarium/ottnavigator/c;->d0:Z

    const/4 p1, 0x0

    iput-boolean p1, p0, Lstudio/scillarium/ottnavigator/MainActivity;->o:Z

    :cond_27
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_3a

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_3a

    const-string v2, "_auto_open_ch_id"

    invoke-virtual {p1, v2}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_3b

    :cond_3a
    const/4 p1, 0x0

    :goto_3b
    if-eqz p1, :cond_80

    iput-object p1, v0, Lstudio/scillarium/ottnavigator/c;->V:Ljava/lang/String;

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-wide/16 v2, 0x0

    if-eqz p1, :cond_54

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_54

    const-string v4, "_auto_open_vid_from"

    invoke-virtual {p1, v4}, Landroid/os/BaseBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v4

    goto :goto_55

    :cond_54
    move-wide v4, v2

    :goto_55
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_68

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_68

    const-string v6, "_auto_open_vid_pos"

    invoke-virtual {p1, v6}, Landroid/os/BaseBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v6

    goto :goto_69

    :cond_68
    move-wide v6, v2

    :goto_69
    cmp-long p1, v4, v2

    if-lez p1, :cond_80

    cmp-long p1, v6, v2

    if-lez p1, :cond_80

    new-instance p1, Lcc/j;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-direct {p1, v2, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object p1, v0, Lstudio/scillarium/ottnavigator/c;->W:Lcc/j;

    :cond_80
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_96

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_96

    const-string v2, "_auto_open_vod_id"

    invoke-virtual {p1, v2}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_96

    iput-object p1, v0, Lstudio/scillarium/ottnavigator/c;->X:Ljava/lang/String;

    :cond_96
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->g()Lj1/p;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Landroidx/fragment/app/a;

    invoke-direct {v2, p1}, Landroidx/fragment/app/a;-><init>(Landroidx/fragment/app/FragmentManager;)V

    const p1, 0x1020002

    invoke-virtual {v2, p1, v0}, Landroidx/fragment/app/g;->d(ILandroidx/fragment/app/c;)V

    invoke-virtual {v2, v1}, Landroidx/fragment/app/a;->f(Z)I

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/MainActivity;->n:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lstudio/scillarium/ottnavigator/MainActivity;->q(Landroid/content/Intent;)V

    return-void
.end method

.method public final onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 9

    const/16 v0, 0x54

    if-ne p1, v0, :cond_3a

    sget-object v0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->e()Z

    move-result v0

    if-eqz v0, :cond_3a

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result p1

    if-eqz p1, :cond_24

    new-instance v0, Lsh/r2;

    const/4 v4, 0x0

    const/16 v5, 0x6e

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lsh/r2;-><init>(Landroid/app/Activity;Ljava/util/List;Lpc/a;Lah/q;I)V

    goto :goto_38

    :cond_24
    move-object v1, p0

    sget-boolean p1, Lvh/m1;->a:Z

    const p1, 0x7f1301de

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_38
    const/4 p1, 0x1

    return p1

    :cond_3a
    move-object v1, p0

    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public final onNewIntent(Landroid/content/Intent;)V
    .registers 2

    invoke-super {p0, p1}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->onNewIntent(Landroid/content/Intent;)V

    invoke-virtual {p0, p1}, Lstudio/scillarium/ottnavigator/MainActivity;->q(Landroid/content/Intent;)V

    return-void
.end method

.method public final onResume()V
    .registers 3

    iget-boolean v0, p0, Lstudio/scillarium/ottnavigator/MainActivity;->o:Z

    if-eqz v0, :cond_10

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/MainActivity;->p()Lstudio/scillarium/ottnavigator/c;

    move-result-object v0

    if-eqz v0, :cond_d

    const/4 v1, 0x1

    iput-boolean v1, v0, Lstudio/scillarium/ottnavigator/c;->d0:Z

    :cond_d
    const/4 v0, 0x0

    iput-boolean v0, p0, Lstudio/scillarium/ottnavigator/MainActivity;->o:Z

    :cond_10
    invoke-super {p0}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->onResume()V

    return-void
.end method

.method public final p()Lstudio/scillarium/ottnavigator/c;
    .registers 5

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/MainActivity;->n:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/c;

    goto :goto_d

    :cond_c
    move-object v0, v1

    :goto_d
    if-eqz v0, :cond_25

    invoke-virtual {v0}, Landroidx/fragment/app/c;->q()Z

    move-result v2

    if-eqz v2, :cond_25

    invoke-virtual {v0}, Landroidx/fragment/app/c;->r()Z

    move-result v2

    if-nez v2, :cond_25

    iget v2, v0, Landroidx/fragment/app/c;->a:I

    const/4 v3, 0x7

    if-lt v2, v3, :cond_25

    iget-boolean v2, v0, Landroidx/fragment/app/c;->B:Z

    if-nez v2, :cond_25

    return-object v0

    :cond_25
    return-object v1
.end method

.method public final q(Landroid/content/Intent;)V
    .registers 18

    move-object/from16 v0, p1

    sget-object v1, Lkg/a;->o:La4/c;

    const-string v2, "ottnav"

    const-string v3, "android.intent.action.VIEW"

    const-string v4, "query"

    const-string v5, "android.intent.action.SEARCH"

    const v6, 0x7b497aad

    const v7, -0x45ed2f16

    const/4 v8, 0x0

    if-eqz v1, :cond_60

    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    goto :goto_1d

    :cond_1c
    move-object v1, v8

    :goto_1d
    if-eqz v1, :cond_60

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v9

    if-eq v9, v7, :cond_4c

    if-eq v9, v6, :cond_28

    goto :goto_60

    :cond_28
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2f

    goto :goto_60

    :cond_2f
    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_60

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_3c

    goto :goto_60

    :cond_3c
    new-instance v10, Lsh/r2;

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v12

    const/4 v14, 0x0

    const/16 v15, 0x7c

    const/4 v13, 0x0

    move-object/from16 v11, p0

    invoke-direct/range {v10 .. v15}, Lsh/r2;-><init>(Landroid/app/Activity;Ljava/util/List;Lpc/a;Lah/q;I)V

    return-void

    :cond_4c
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_53

    goto :goto_60

    :cond_53
    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :cond_60

    invoke-virtual {v1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    :cond_60
    :goto_60
    if-eqz v0, :cond_67

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    goto :goto_68

    :cond_67
    move-object v1, v8

    :goto_68
    if-eqz v1, :cond_135

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v9

    if-eq v9, v7, :cond_9b

    if-eq v9, v6, :cond_74

    goto/16 :goto_135

    :cond_74
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7c

    goto/16 :goto_135

    :cond_7c
    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_135

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_8a

    goto/16 :goto_135

    :cond_8a
    move-object v1, v0

    new-instance v0, Lsh/r2;

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    const/4 v4, 0x0

    const/16 v5, 0x7c

    const/4 v3, 0x0

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v5}, Lsh/r2;-><init>(Landroid/app/Activity;Ljava/util/List;Lpc/a;Lah/q;I)V

    return-void

    :cond_9b
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a3

    goto/16 :goto_135

    :cond_a3
    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :cond_135

    invoke-virtual {v1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_135

    invoke-virtual {v1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_135

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v3

    const v4, 0x1c8cb

    if-eq v3, v4, :cond_101

    const v4, 0x2c0b7d03

    if-eq v3, v4, :cond_c9

    goto/16 :goto_135

    :cond_c9
    const-string v3, "channel"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_d2

    goto :goto_135

    :cond_d2
    invoke-virtual {v1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_135

    invoke-virtual/range {p0 .. p0}, Lstudio/scillarium/ottnavigator/MainActivity;->p()Lstudio/scillarium/ottnavigator/c;

    move-result-object v2

    if-eqz v2, :cond_fb

    sget-object v0, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    iput-object v1, v2, Lstudio/scillarium/ottnavigator/c;->V:Ljava/lang/String;

    iput-object v8, v2, Lstudio/scillarium/ottnavigator/c;->W:Lcc/j;

    sget v0, Ljg/a;->b:I

    const/4 v1, 0x2

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_f8

    new-instance v0, Loh/l1;

    iget-object v1, v2, Lstudio/scillarium/ottnavigator/c;->Z:Llh/e;

    if-nez v1, :cond_f1

    goto :goto_f2

    :cond_f1
    move-object v8, v1

    :goto_f2
    invoke-direct {v0, v8, v2}, Loh/l1;-><init>(Llh/e;Lstudio/scillarium/ottnavigator/c;)V

    invoke-virtual {v0}, Loh/l1;->run()V

    :cond_f8
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-void

    :cond_fb
    const-string v2, "_auto_open_ch_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-void

    :cond_101
    const-string v3, "vod"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_10a

    goto :goto_135

    :cond_10a
    invoke-virtual {v1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_135

    invoke-virtual/range {p0 .. p0}, Lstudio/scillarium/ottnavigator/MainActivity;->p()Lstudio/scillarium/ottnavigator/c;

    move-result-object v2

    if-eqz v2, :cond_130

    iput-object v1, v2, Lstudio/scillarium/ottnavigator/c;->X:Ljava/lang/String;

    sget v0, Ljg/a;->b:I

    const/16 v1, 0x80

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_12d

    new-instance v0, Loh/l1;

    iget-object v1, v2, Lstudio/scillarium/ottnavigator/c;->Z:Llh/e;

    if-nez v1, :cond_126

    goto :goto_127

    :cond_126
    move-object v8, v1

    :goto_127
    invoke-direct {v0, v8, v2}, Loh/l1;-><init>(Llh/e;Lstudio/scillarium/ottnavigator/c;)V

    invoke-virtual {v0}, Loh/l1;->run()V

    :cond_12d
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-void

    :cond_130
    const-string v2, "_auto_open_vod_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_135
    :goto_135
    return-void
.end method

###### Class studio.scillarium.ottnavigator.MainActivity.a (studio.scillarium.ottnavigator.MainActivity$a)
.class public final Lstudio/scillarium/ottnavigator/MainActivity$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a()Z
    .registers 1

    sget-object v0, Lstudio/scillarium/ottnavigator/MainActivity;->q:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method
