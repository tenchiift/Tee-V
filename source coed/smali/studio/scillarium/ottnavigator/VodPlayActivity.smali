###### Class studio.scillarium.ottnavigator.VodPlayActivity (studio.scillarium.ottnavigator.VodPlayActivity)
.class public final Lstudio/scillarium/ottnavigator/VodPlayActivity;
.super Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;


# instance fields
.field public m:Lstudio/scillarium/ottnavigator/f;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public final k()Ljava/lang/String;
    .registers 2

    sget-object v0, Lvh/f1;->w:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public final l()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final onBackPressed()V
    .registers 5
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "MissingSuperCall"
        }
    .end annotation

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/VodPlayActivity;->m:Lstudio/scillarium/ottnavigator/f;

    if-eqz v0, :cond_39

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    const/4 v2, 0x0

    if-eqz v1, :cond_a

    goto :goto_b

    :cond_a
    move-object v1, v2

    :goto_b
    iget-object v1, v1, Lstudio/scillarium/ottnavigator/f$d;->g:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    const/16 v3, 0x8

    if-nez v1, :cond_20

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz v0, :cond_1a

    move-object v2, v0

    :cond_1a
    iget-object v0, v2, Lstudio/scillarium/ottnavigator/f$d;->g:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_38

    :cond_20
    iget-object v1, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz v1, :cond_25

    goto :goto_26

    :cond_25
    move-object v1, v2

    :goto_26
    iget-object v1, v1, Lstudio/scillarium/ottnavigator/f$d;->d:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_39

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz v0, :cond_33

    move-object v2, v0

    :cond_33
    iget-object v0, v2, Lstudio/scillarium/ottnavigator/f$d;->d:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    :goto_38
    return-void

    :cond_39
    invoke-virtual {p0}, Landroidx/activity/ComponentActivity;->getOnBackPressedDispatcher()Le/u;

    move-result-object v0

    invoke-virtual {v0}, Le/u;->c()V

    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .registers 6

    invoke-super {p0, p1}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0d01d1

    invoke-virtual {p0, p1}, Landroidx/activity/ComponentActivity;->setContentView(I)V

    new-instance p1, Lstudio/scillarium/ottnavigator/f;

    invoke-direct {p1, p0}, Lstudio/scillarium/ottnavigator/f;-><init>(Lstudio/scillarium/ottnavigator/VodPlayActivity;)V

    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    new-instance v0, Llh/e;

    invoke-direct {v0, p0}, Llh/e;-><init>(Landroid/app/Activity;)V

    iput-object v0, p1, Lstudio/scillarium/ottnavigator/f;->d:Llh/e;

    new-instance v0, Lstudio/scillarium/ottnavigator/f$a;

    invoke-direct {v0, p1}, Lstudio/scillarium/ottnavigator/f$a;-><init>(Lstudio/scillarium/ottnavigator/f;)V

    iput-object v0, p1, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    new-instance v0, Lstudio/scillarium/ottnavigator/f$d;

    invoke-direct {v0, p1}, Lstudio/scillarium/ottnavigator/f$d;-><init>(Lstudio/scillarium/ottnavigator/f;)V

    iput-object v0, p1, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    iget-object v0, p1, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_2c

    goto :goto_2d

    :cond_2c
    move-object v0, v1

    :goto_2d
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v2, Log/j;->d:Ljava/lang/ref/WeakReference;

    iget-object v0, p1, Lstudio/scillarium/ottnavigator/f;->d:Llh/e;

    if-nez v0, :cond_39

    goto :goto_3a

    :cond_39
    move-object v1, v0

    :goto_3a
    new-instance v0, Lstudio/scillarium/ottnavigator/f$c;

    invoke-direct {v0, p1}, Lstudio/scillarium/ottnavigator/f$c;-><init>(Lstudio/scillarium/ottnavigator/f;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/VodPlayActivity;->m:Lstudio/scillarium/ottnavigator/f;

    return-void
.end method

.method public final onGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .registers 8

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/VodPlayActivity;->m:Lstudio/scillarium/ottnavigator/f;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_34

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getSource()I

    move-result v3

    and-int/lit16 v3, v3, 0x2002

    if-eqz v3, :cond_30

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    const/16 v4, 0x9

    if-ne v3, v4, :cond_30

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v3

    const/4 v4, 0x0

    cmpg-float v5, v3, v4

    if-gez v5, :cond_25

    const/4 v3, -0x1

    invoke-virtual {v0, v3}, Lstudio/scillarium/ottnavigator/f;->a(I)Z

    move-result v0

    goto :goto_31

    :cond_25
    cmpl-float v3, v3, v4

    if-lez v3, :cond_2e

    invoke-virtual {v0, v2}, Lstudio/scillarium/ottnavigator/f;->a(I)Z

    move-result v0

    goto :goto_31

    :cond_2e
    const/4 v0, 0x1

    goto :goto_31

    :cond_30
    const/4 v0, 0x0

    :goto_31
    if-ne v0, v2, :cond_34

    const/4 v1, 0x1

    :cond_34
    if-eqz v1, :cond_37

    return v2

    :cond_37
    invoke-super {p0, p1}, Landroid/app/Activity;->onGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public final onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 11

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/VodPlayActivity;->m:Lstudio/scillarium/ottnavigator/f;

    if-eqz v0, :cond_104

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    const/4 v2, 0x0

    if-eqz v1, :cond_a

    goto :goto_b

    :cond_a
    move-object v1, v2

    :goto_b
    iget-object v1, v1, Lstudio/scillarium/ottnavigator/f$d;->g:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_15

    goto/16 :goto_104

    :cond_15
    sget-object v1, Lvh/k0;->a:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    const/16 v3, 0x15

    const/16 v4, 0x16

    const/4 v5, 0x1

    if-nez v1, :cond_45

    const/16 v1, 0x13

    if-eq p1, v1, :cond_45

    const/16 v1, 0x14

    if-eq p1, v1, :cond_45

    const/16 v1, 0x52

    if-ne p1, v1, :cond_33

    goto :goto_45

    :cond_33
    if-eq p1, v3, :cond_3d

    if-ne p1, v4, :cond_38

    goto :goto_3d

    :cond_38
    iget-boolean v1, v0, Lstudio/scillarium/ottnavigator/f;->v:Z

    if-eqz v1, :cond_4d

    goto :goto_85

    :cond_3d
    :goto_3d
    invoke-virtual {p2}, Landroid/view/KeyEvent;->startTracking()V

    iget-boolean v1, v0, Lstudio/scillarium/ottnavigator/f;->v:Z

    if-eqz v1, :cond_4d

    goto :goto_85

    :cond_45
    :goto_45
    invoke-virtual {p2}, Landroid/view/KeyEvent;->startTracking()V

    iget-boolean v1, v0, Lstudio/scillarium/ottnavigator/f;->v:Z

    if-eqz v1, :cond_4d

    goto :goto_85

    :cond_4d
    if-eq p1, v3, :cond_5d

    if-eq p1, v4, :cond_56

    invoke-static {p1, v2}, Lvh/h0;->d(ILnh/u;)Lkg/e3;

    move-result-object v1

    goto :goto_63

    :cond_56
    sget-object v1, Lkg/g3;->u2:Lkg/g3;

    invoke-virtual {v1}, Lkg/g3;->u()Lkg/e3;

    move-result-object v1

    goto :goto_63

    :cond_5d
    sget-object v1, Lkg/g3;->f2:Lkg/g3;

    invoke-virtual {v1}, Lkg/g3;->u()Lkg/e3;

    move-result-object v1

    :goto_63
    sget-object v2, Lkg/e3;->h:Lkg/e3;

    if-eq v1, v2, :cond_7b

    iget-object v6, v1, Lkg/e3;->d:Lpc/a;

    if-eqz v6, :cond_7b

    invoke-interface {v6}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-ne v6, v5, :cond_7b

    invoke-virtual {v0, v1}, Lstudio/scillarium/ottnavigator/f;->d(Lkg/e3;)Z

    return v5

    :cond_7b
    if-eq v1, v2, :cond_7e

    goto :goto_85

    :cond_7e
    const/4 v1, 0x7

    if-gt v1, p1, :cond_86

    const/16 v1, 0x11

    if-ge p1, v1, :cond_86

    :goto_85
    return v5

    :cond_86
    const/16 v1, 0xf

    if-eq p1, v3, :cond_dd

    if-eq p1, v4, :cond_ad

    const/16 v2, 0x59

    if-eq p1, v2, :cond_dd

    const/16 v2, 0x5a

    if-eq p1, v2, :cond_ad

    const/16 v2, 0x68

    if-eq p1, v2, :cond_dd

    const/16 v2, 0x69

    if-eq p1, v2, :cond_ad

    const/16 v2, 0x89

    if-eq p1, v2, :cond_dd

    const/16 v2, 0x8b

    if-eq p1, v2, :cond_ad

    const/16 v2, 0x112

    if-eq p1, v2, :cond_ad

    const/16 v2, 0x113

    if-eq p1, v2, :cond_dd

    goto :goto_104

    :cond_ad
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v2, v6

    iput-wide v2, v0, Lstudio/scillarium/ottnavigator/f;->A:J

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-ge p1, v1, :cond_c0

    const/4 p1, 0x1

    goto :goto_cb

    :cond_c0
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    const/16 p2, 0x28

    if-ge p1, p2, :cond_ca

    const/4 p1, 0x3

    goto :goto_cb

    :cond_ca
    const/4 p1, 0x5

    :goto_cb
    iget-object p2, v0, Lstudio/scillarium/ottnavigator/f;->i:Lng/f;

    invoke-static {p2, p1}, Lng/f$a;->a(Lng/f;I)Lng/f;

    move-result-object p1

    iput-object p1, v0, Lstudio/scillarium/ottnavigator/f;->i:Lng/f;

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/f;->l()V

    invoke-virtual {v0, v5}, Lstudio/scillarium/ottnavigator/f;->g(Z)V

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/f;->f()V

    return v5

    :cond_dd
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v2, v6

    iput-wide v2, v0, Lstudio/scillarium/ottnavigator/f;->A:J

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-ge p1, v1, :cond_f0

    const/4 p1, 0x1

    goto :goto_f1

    :cond_f0
    const/4 p1, 0x2

    :goto_f1
    iget-object p2, v0, Lstudio/scillarium/ottnavigator/f;->i:Lng/f;

    neg-int p1, p1

    invoke-static {p2, p1}, Lng/f$a;->a(Lng/f;I)Lng/f;

    move-result-object p1

    iput-object p1, v0, Lstudio/scillarium/ottnavigator/f;->i:Lng/f;

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/f;->l()V

    invoke-virtual {v0, v5}, Lstudio/scillarium/ottnavigator/f;->g(Z)V

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/f;->f()V

    return v5

    :cond_104
    :goto_104
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public final onKeyLongPress(ILandroid/view/KeyEvent;)Z
    .registers 9

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/VodPlayActivity;->m:Lstudio/scillarium/ottnavigator/f;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_6a

    iget-object v3, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    const/4 v4, 0x0

    if-eqz v3, :cond_c

    goto :goto_d

    :cond_c
    move-object v3, v4

    :goto_d
    iget-object v3, v3, Lstudio/scillarium/ottnavigator/f$d;->g:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_17

    :goto_15
    const/4 v0, 0x0

    goto :goto_67

    :cond_17
    sget-object v3, Lvh/k0;->a:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2a

    sget-object v3, Lkg/g3;->l2:Lkg/g3;

    invoke-virtual {v3}, Lkg/g3;->u()Lkg/e3;

    move-result-object v4

    goto :goto_60

    :cond_2a
    const/16 v3, 0x15

    if-ne p1, v3, :cond_35

    sget-object v3, Lkg/g3;->g2:Lkg/g3;

    invoke-virtual {v3}, Lkg/g3;->u()Lkg/e3;

    move-result-object v4

    goto :goto_60

    :cond_35
    const/16 v3, 0x16

    if-ne p1, v3, :cond_40

    sget-object v3, Lkg/g3;->v2:Lkg/g3;

    invoke-virtual {v3}, Lkg/g3;->u()Lkg/e3;

    move-result-object v4

    goto :goto_60

    :cond_40
    const/16 v3, 0x13

    if-ne p1, v3, :cond_4b

    sget-object v3, Lkg/g3;->C2:Lkg/g3;

    invoke-virtual {v3}, Lkg/g3;->u()Lkg/e3;

    move-result-object v4

    goto :goto_60

    :cond_4b
    const/16 v3, 0x14

    if-ne p1, v3, :cond_56

    sget-object v3, Lkg/g3;->d2:Lkg/g3;

    invoke-virtual {v3}, Lkg/g3;->u()Lkg/e3;

    move-result-object v4

    goto :goto_60

    :cond_56
    const/16 v3, 0x52

    if-ne p1, v3, :cond_60

    sget-object v3, Lkg/g3;->i2:Lkg/g3;

    invoke-virtual {v3}, Lkg/g3;->u()Lkg/e3;

    move-result-object v4

    :cond_60
    :goto_60
    if-nez v4, :cond_63

    goto :goto_15

    :cond_63
    invoke-virtual {v0, v4}, Lstudio/scillarium/ottnavigator/f;->d(Lkg/e3;)Z

    move-result v0

    :goto_67
    if-ne v0, v1, :cond_6a

    const/4 v2, 0x1

    :cond_6a
    if-eqz v2, :cond_6d

    return v1

    :cond_6d
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyLongPress(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public final onKeyUp(ILandroid/view/KeyEvent;)Z
    .registers 8

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/VodPlayActivity;->m:Lstudio/scillarium/ottnavigator/f;

    if-eqz v0, :cond_85

    iget-boolean v1, v0, Lstudio/scillarium/ottnavigator/f;->v:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_a

    goto :goto_50

    :cond_a
    iget-object v1, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    const/4 v3, 0x0

    if-eqz v1, :cond_10

    goto :goto_11

    :cond_10
    move-object v1, v3

    :goto_11
    iget-object v1, v1, Lstudio/scillarium/ottnavigator/f$d;->g:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_1b

    goto/16 :goto_85

    :cond_1b
    const/16 v1, 0x15

    if-eq p1, v1, :cond_2f

    const/16 v1, 0x16

    if-eq p1, v1, :cond_28

    invoke-static {p1, v3}, Lvh/h0;->d(ILnh/u;)Lkg/e3;

    move-result-object v1

    goto :goto_35

    :cond_28
    sget-object v1, Lkg/g3;->u2:Lkg/g3;

    invoke-virtual {v1}, Lkg/g3;->u()Lkg/e3;

    move-result-object v1

    goto :goto_35

    :cond_2f
    sget-object v1, Lkg/g3;->f2:Lkg/g3;

    invoke-virtual {v1}, Lkg/g3;->u()Lkg/e3;

    move-result-object v1

    :goto_35
    sget-object v4, Lkg/e3;->h:Lkg/e3;

    if-eq v1, v4, :cond_51

    iget-object v4, v1, Lkg/e3;->d:Lpc/a;

    if-eqz v4, :cond_4a

    invoke-interface {v4}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-ne v4, v2, :cond_4a

    goto :goto_50

    :cond_4a
    invoke-virtual {v0, v1}, Lstudio/scillarium/ottnavigator/f;->d(Lkg/e3;)Z

    move-result v1

    if-eqz v1, :cond_51

    :goto_50
    return v2

    :cond_51
    const/16 v1, 0x13

    if-eq p1, v1, :cond_80

    const/16 v1, 0x14

    if-eq p1, v1, :cond_5a

    goto :goto_85

    :cond_5a
    iget-object v1, v0, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz v1, :cond_5f

    move-object v3, v1

    :cond_5f
    iget-object v1, v3, Lstudio/scillarium/ottnavigator/f$a;->f:Ljh/j;

    if-eqz v1, :cond_85

    iget-object v1, v1, Ljh/j;->c:Lfg/c;

    if-eqz v1, :cond_85

    invoke-virtual {v1}, Lfg/c;->n()Z

    move-result v1

    if-nez v1, :cond_85

    iget-object p1, v0, Lstudio/scillarium/ottnavigator/f;->x:Lstudio/scillarium/ottnavigator/i;

    new-instance p2, Lsh/x;

    iget-object v0, p1, Lstudio/scillarium/ottnavigator/i;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    invoke-direct {p2, v0}, Lsh/x;-><init>(Landroid/app/Activity;)V

    new-instance v0, Ljg/y0;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p1, p2}, Ljg/y0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    return v2

    :cond_80
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Lstudio/scillarium/ottnavigator/f;->g(Z)V

    return v2

    :cond_85
    :goto_85
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public final onPause()V
    .registers 4

    invoke-super {p0}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->onPause()V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/VodPlayActivity;->m:Lstudio/scillarium/ottnavigator/f;

    if-eqz v0, :cond_1b

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/f;->d:Llh/e;

    if-nez v1, :cond_c

    const/4 v1, 0x0

    :cond_c
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Llh/e;->b(Z)V

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    if-eqz v1, :cond_18

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lc5/n1;->m(Z)V

    :cond_18
    invoke-static {v0}, Lstudio/scillarium/ottnavigator/f;->e(Lstudio/scillarium/ottnavigator/f;)V

    :cond_1b
    return-void
.end method

.method public final onResume()V
    .registers 11

    invoke-super {p0}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->onResume()V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/VodPlayActivity;->m:Lstudio/scillarium/ottnavigator/f;

    if-eqz v0, :cond_92

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/f;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/f;->d:Llh/e;

    const/4 v7, 0x0

    if-nez v2, :cond_f

    move-object v2, v7

    :cond_f
    const/4 v8, 0x0

    invoke-virtual {v2, v8}, Llh/e;->b(Z)V

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    const/4 v9, 0x1

    if-nez v2, :cond_8c

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz v2, :cond_1d

    goto :goto_1e

    :cond_1d
    move-object v2, v7

    :goto_1e
    iget-object v2, v2, Lstudio/scillarium/ottnavigator/f$d;->i:Landroid/widget/FrameLayout;

    sget-object v3, Llh/q;->c:Ljava/lang/Float;

    if-eqz v3, :cond_39

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v4

    iput v3, v4, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :cond_39
    sget-object v3, Llh/q;->b:Ljava/lang/Float;

    if-eqz v3, :cond_4b

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    cmpl-float v4, v3, v4

    if-ltz v4, :cond_48

    goto :goto_4b

    :cond_48
    invoke-static {v1, v2, v3}, Llh/q;->b(Landroid/app/Activity;Landroid/widget/FrameLayout;F)V

    :cond_4b
    :goto_4b
    iget-object v2, v0, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz v2, :cond_50

    goto :goto_51

    :cond_50
    move-object v2, v7

    :goto_51
    iget-object v4, v2, Lstudio/scillarium/ottnavigator/f$a;->a:Ljava/lang/String;

    const/4 v5, 0x0

    const/16 v6, 0x2c

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lpg/e;->a(Landroid/content/Context;Lng/e;ZLjava/lang/String;ZI)Lpg/e$a;

    move-result-object v1

    iget-object v2, v1, Lpg/e$a;->a:Lc5/n1;

    iput-object v2, v0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    iget-object v1, v1, Lpg/e$a;->b:Lpg/d;

    iput-object v1, v0, Lstudio/scillarium/ottnavigator/f;->f:Lpg/d;

    new-instance v1, Lstudio/scillarium/ottnavigator/g;

    invoke-direct {v1, v0}, Lstudio/scillarium/ottnavigator/g;-><init>(Lstudio/scillarium/ottnavigator/f;)V

    iget-object v2, v2, Lc5/n1;->d:Lc5/i0;

    invoke-virtual {v2, v1}, Lc5/i0;->T(Lc5/g1$b;)V

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    if-eqz v1, :cond_7a

    new-instance v2, Lstudio/scillarium/ottnavigator/h;

    invoke-direct {v2, v0}, Lstudio/scillarium/ottnavigator/h;-><init>(Lstudio/scillarium/ottnavigator/f;)V

    invoke-virtual {v1, v2}, Lc5/n1;->d(Lc5/g1$d;)V

    :cond_7a
    iget-object v1, v0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    if-eqz v1, :cond_88

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz v2, :cond_83

    move-object v7, v2

    :cond_83
    iget-object v2, v7, Lstudio/scillarium/ottnavigator/f$d;->b:Landroid/view/SurfaceView;

    invoke-virtual {v1, v2}, Lc5/n1;->f0(Landroid/view/SurfaceView;)V

    :cond_88
    invoke-virtual {v0, v9}, Lstudio/scillarium/ottnavigator/f;->j(Z)V

    goto :goto_8f

    :cond_8c
    invoke-virtual {v2, v9}, Lc5/n1;->m(Z)V

    :goto_8f
    invoke-virtual {v0, v8}, Lstudio/scillarium/ottnavigator/f;->g(Z)V

    :cond_92
    return-void
.end method

.method public final onStop()V
    .registers 4

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/VodPlayActivity;->m:Lstudio/scillarium/ottnavigator/f;

    if-eqz v0, :cond_16

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    if-eqz v1, :cond_c

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lc5/n1;->D(Z)V

    :cond_c
    iget-object v1, v0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    if-eqz v1, :cond_13

    invoke-virtual {v1}, Lc5/n1;->X()V

    :cond_13
    const/4 v1, 0x0

    iput-object v1, v0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    :cond_16
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_1f

    invoke-static {p0}, Lnh/e;->d(Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;)V

    :cond_1f
    invoke-super {p0}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->onStop()V

    return-void
.end method

.method public final p()V
    .registers 6

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_5a

    invoke-virtual {p0}, Landroid/app/Activity;->isInPictureInPictureMode()Z

    move-result v1

    if-eqz v1, :cond_d

    goto :goto_5a

    :cond_d
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v2, "android.software.picture_in_picture"

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1a

    goto :goto_5a

    :cond_1a
    :try_start_1a
    iget-object v1, p0, Lstudio/scillarium/ottnavigator/VodPlayActivity;->m:Lstudio/scillarium/ottnavigator/f;

    const/4 v2, 0x0

    if-eqz v1, :cond_24

    iget v3, v1, Lstudio/scillarium/ottnavigator/f;->k:I

    goto :goto_25

    :catch_22
    move-exception v0

    goto :goto_56

    :cond_24
    const/4 v3, 0x0

    :goto_25
    if-eqz v1, :cond_29

    iget v2, v1, Lstudio/scillarium/ottnavigator/f;->l:I

    :cond_29
    new-instance v1, Landroid/app/PictureInPictureParams$Builder;

    new-instance v1, Landroid/app/PictureInPictureParams$Builder;

    invoke-direct {v1}, Landroid/app/PictureInPictureParams$Builder;-><init>()V

    if-lez v3, :cond_3a

    if-lez v2, :cond_3a

    new-instance v4, Landroid/util/Rational;

    invoke-direct {v4, v3, v2}, Landroid/util/Rational;-><init>(II)V

    goto :goto_43

    :cond_3a
    new-instance v4, Landroid/util/Rational;

    const/16 v2, 0x10

    const/16 v3, 0x9

    invoke-direct {v4, v2, v3}, Landroid/util/Rational;-><init>(II)V

    :goto_43
    invoke-virtual {v1, v4}, Landroid/app/PictureInPictureParams$Builder;->setAspectRatio(Landroid/util/Rational;)Landroid/app/PictureInPictureParams$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/PictureInPictureParams$Builder;->build()Landroid/app/PictureInPictureParams;

    move-result-object v1

    const/16 v2, 0x1f

    if-lt v0, v2, :cond_52

    invoke-virtual {p0, v1}, Landroid/app/Activity;->setPictureInPictureParams(Landroid/app/PictureInPictureParams;)V

    :cond_52
    invoke-virtual {p0, v1}, Landroid/app/Activity;->enterPictureInPictureMode(Landroid/app/PictureInPictureParams;)Z
    :try_end_55
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_55} :catch_22

    return-void

    :goto_56
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_5a
    :goto_5a
    return-void
.end method
