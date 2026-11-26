###### Class jg.j1 (jg.j1)
.class public final Ljg/j1;
.super Llh/b;


# instance fields
.field public V:Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;

.field public W:Lsh/p3;

.field public X:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "+",
            "Lcc/j<",
            "+",
            "Lng/c;",
            "Lng/e;",
            ">;>;"
        }
    .end annotation
.end field

.field public Y:Landroid/view/ViewGroup;

.field public Z:Landroid/view/SurfaceView;

.field public a0:Ltg/h;

.field public b0:Lcc/j;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcc/j<",
            "+",
            "Lng/c;",
            "Lng/e;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Llh/b;-><init>()V

    return-void
.end method


# virtual methods
.method public final D()V
    .registers 18

    move-object/from16 v0, p0

    invoke-super {v0}, Llh/b;->D()V

    iget-object v1, v0, Ljg/j1;->W:Lsh/p3;

    const-string v2, "category"

    const-string v3, "channel"

    const/4 v4, 0x2

    const/4 v5, 0x0

    if-nez v1, :cond_115

    iget-object v6, v0, Ljg/j1;->X:Lpc/a;

    if-eqz v6, :cond_1b

    invoke-interface {v6}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcc/j;

    goto/16 :goto_e2

    :cond_1b
    if-eqz v1, :cond_3b

    iget-object v1, v1, Lsh/p3;->n:Lcc/j;

    if-eqz v1, :cond_3b

    iget-object v1, v1, Lcc/j;->a:Ljava/lang/Object;

    check-cast v1, Lng/c;

    if-eqz v1, :cond_3b

    iget-object v1, v1, Lng/c;->a:Log/i;

    sget-object v6, Log/i;->i:Log/i;

    if-ne v1, v6, :cond_3b

    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->k()Z

    move-result v1

    if-nez v1, :cond_3b

    :cond_38
    :goto_38
    move-object v1, v5

    goto/16 :goto_e2

    :cond_3b
    invoke-virtual {v0}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    if-eqz v1, :cond_50

    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    if-eqz v1, :cond_50

    const-string v6, "bread"

    invoke-virtual {v1, v6}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Lstudio/scillarium/ottnavigator/ui/Bread;

    goto :goto_51

    :cond_50
    move-object v1, v5

    :goto_51
    if-eqz v1, :cond_70

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/ui/Bread;->G()Lng/c;

    move-result-object v6

    sget-object v7, Lah/e2;->a:Lah/e2;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lah/e2;->e:Lah/i0;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/ui/Bread;->b:Ljava/lang/String;

    invoke-static {v7, v1}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v1

    if-eqz v6, :cond_70

    if-eqz v1, :cond_70

    new-instance v2, Lcc/j;

    invoke-direct {v2, v6, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_6d
    move-object v1, v2

    goto/16 :goto_e2

    :cond_70
    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->d:Lah/p2;

    const-string v6, "126"

    invoke-static {v1, v6}, Lah/p2;->j(Lah/p2;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v7, 0x1

    if-eqz v1, :cond_96

    sget-object v1, Lah/e2;->e:Lah/i0;

    invoke-static {v6}, Lah/p2;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v5, v6, v7}, Lah/i0;->g(Lah/i0;Ljava/lang/String;Ljava/lang/String;I)Lng/c;

    move-result-object v1

    if-eqz v1, :cond_96

    new-instance v2, Lcc/j;

    invoke-direct {v2, v1, v5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_6d

    :cond_96
    sget-object v1, Lcg/l;->f:Lcg/l;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v5}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v1

    sget-object v6, Lah/e2;->e:Lah/i0;

    if-eqz v1, :cond_ae

    iget-object v8, v1, Lcg/w;->c:Ljava/util/Map;

    if-eqz v8, :cond_ae

    invoke-interface {v8, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    goto :goto_af

    :cond_ae
    move-object v3, v5

    :goto_af
    invoke-static {v6, v3}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v3

    if-eqz v1, :cond_c0

    iget-object v1, v1, Lcg/w;->c:Ljava/util/Map;

    if-eqz v1, :cond_c0

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    goto :goto_c1

    :cond_c0
    move-object v1, v5

    :goto_c1
    invoke-static {v6, v1, v5, v4}, Lah/i0;->g(Lah/i0;Ljava/lang/String;Ljava/lang/String;I)Lng/c;

    move-result-object v1

    if-nez v1, :cond_cd

    if-eqz v3, :cond_cc

    iget-object v1, v3, Lng/e;->f:Lng/c;

    goto :goto_cd

    :cond_cc
    move-object v1, v5

    :cond_cd
    :goto_cd
    sget-object v2, Lkg/g3;->f3:Lkg/g3;

    invoke-virtual {v2, v7}, Lkg/g3;->t(Z)J

    move-result-wide v6

    long-to-int v2, v6

    if-gez v2, :cond_d8

    goto/16 :goto_38

    :cond_d8
    if-eqz v1, :cond_38

    if-eqz v3, :cond_38

    new-instance v2, Lcc/j;

    invoke-direct {v2, v1, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_6d

    :goto_e2
    invoke-virtual {v0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v7

    iget-object v2, v0, Ljg/j1;->V:Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;

    if-nez v2, :cond_ec

    move-object v8, v5

    goto :goto_ed

    :cond_ec
    move-object v8, v2

    :goto_ed
    if-eqz v1, :cond_f5

    iget-object v2, v1, Lcc/j;->a:Ljava/lang/Object;

    check-cast v2, Lng/c;

    move-object v10, v2

    goto :goto_f6

    :cond_f5
    move-object v10, v5

    :goto_f6
    if-eqz v1, :cond_fd

    iget-object v1, v1, Lcc/j;->b:Ljava/lang/Object;

    move-object v5, v1

    check-cast v5, Lng/e;

    :cond_fd
    move-object v12, v5

    new-instance v6, Lsh/p3;

    new-instance v13, Ljg/d1;

    invoke-direct {v13, v0, v7}, Ljg/d1;-><init>(Ljg/j1;Landroidx/fragment/app/FragmentActivity;)V

    new-instance v14, Ljg/e1;

    invoke-direct {v14, v7}, Ljg/e1;-><init>(Landroidx/fragment/app/FragmentActivity;)V

    const/16 v16, 0x1

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v15, 0x0

    invoke-direct/range {v6 .. v16}, Lsh/p3;-><init>(Landroid/app/Activity;Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;ZLng/c;Lng/e;Ljava/lang/Object;Lpc/p;Lpc/r;Lah/v2;Z)V

    iput-object v6, v0, Ljg/j1;->W:Lsh/p3;

    return-void

    :cond_115
    sget-object v1, Lcg/l;->f:Lcg/l;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v5}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v1

    sget-object v6, Lah/e2;->a:Lah/e2;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lah/e2;->e:Lah/i0;

    if-eqz v1, :cond_132

    iget-object v7, v1, Lcg/w;->c:Ljava/util/Map;

    if-eqz v7, :cond_132

    invoke-interface {v7, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    goto :goto_133

    :cond_132
    move-object v3, v5

    :goto_133
    invoke-static {v6, v3}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v3

    if-eqz v1, :cond_144

    iget-object v7, v1, Lcg/w;->c:Ljava/util/Map;

    if-eqz v7, :cond_144

    invoke-interface {v7, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    goto :goto_145

    :cond_144
    move-object v2, v5

    :goto_145
    invoke-static {v6, v2, v5, v4}, Lah/i0;->g(Lah/i0;Ljava/lang/String;Ljava/lang/String;I)Lng/c;

    move-result-object v2

    if-nez v2, :cond_151

    if-eqz v3, :cond_150

    iget-object v2, v3, Lng/e;->f:Lng/c;

    goto :goto_151

    :cond_150
    move-object v2, v5

    :cond_151
    :goto_151
    if-eqz v1, :cond_160

    iget-object v4, v1, Lcg/w;->c:Ljava/util/Map;

    if-eqz v4, :cond_160

    const-string v6, "type"

    invoke-interface {v4, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    goto :goto_161

    :cond_160
    move-object v4, v5

    :goto_161
    const-string v6, "archive"

    invoke-static {v4, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_16c

    iget-object v1, v1, Lcg/w;->b:Lfg/c;

    goto :goto_16d

    :cond_16c
    move-object v1, v5

    :goto_16d
    iget-object v6, v0, Ljg/j1;->W:Lsh/p3;

    if-eqz v6, :cond_1a5

    iput-object v5, v6, Lsh/p3;->m:Lng/e;

    if-nez v2, :cond_17d

    iget-object v4, v6, Lsh/p3;->n:Lcc/j;

    iget-object v4, v4, Lcc/j;->a:Ljava/lang/Object;

    check-cast v4, Lng/c;

    move-object v7, v4

    goto :goto_17e

    :cond_17d
    move-object v7, v2

    :goto_17e
    if-eqz v1, :cond_182

    move-object v8, v3

    goto :goto_18d

    :cond_182
    if-eqz v3, :cond_186

    move-object v8, v5

    goto :goto_18d

    :cond_186
    iget-object v4, v6, Lsh/p3;->n:Lcc/j;

    iget-object v4, v4, Lcc/j;->b:Ljava/lang/Object;

    check-cast v4, Lng/e;

    move-object v8, v4

    :goto_18d
    if-eqz v1, :cond_196

    new-instance v5, Lng/h;

    invoke-direct {v5, v1}, Lng/h;-><init>(Lfg/c;)V

    :goto_194
    move-object v9, v5

    goto :goto_19a

    :cond_196
    if-nez v3, :cond_199

    goto :goto_194

    :cond_199
    move-object v9, v3

    :goto_19a
    new-instance v10, Lsh/n3;

    const/4 v1, 0x0

    invoke-direct {v10, v6, v1}, Lsh/n3;-><init>(Lsh/p3;I)V

    const/16 v11, 0x8

    invoke-static/range {v6 .. v11}, Lsh/p3;->h(Lsh/p3;Lng/c;Lng/e;Ljava/lang/Object;Lsh/n3;I)V

    :cond_1a5
    if-eqz v3, :cond_1aa

    invoke-virtual {v0, v2, v3}, Ljg/j1;->T(Lng/c;Lng/e;)V

    :cond_1aa
    return-void
.end method

.method public final G()V
    .registers 2

    iget-object v0, p0, Ljg/j1;->a0:Ltg/h;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ltg/h;->j()V

    :cond_7
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/c;->E:Z

    return-void
.end method

.method public final P()Ljava/lang/String;
    .registers 2

    const-string v0, "live"

    return-object v0
.end method

.method public final R()I
    .registers 2

    sget-boolean v0, Lvh/m1;->a:Z

    invoke-virtual {p0}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lvh/m1;->y(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_10

    const v0, 0x7f0d0108

    return v0

    :cond_10
    const v0, 0x7f0d0107

    return v0
.end method

.method public final S()Z
    .registers 4

    sget-object v0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->k()Z

    move-result v0

    if-nez v0, :cond_15

    iget-object v0, p0, Ljg/j1;->W:Lsh/p3;

    if-eqz v0, :cond_15

    const/4 v1, 0x5

    const/4 v2, 0x1

    invoke-static {v0, v2, v1}, Lsh/p3;->g(Lsh/p3;ZI)Z

    move-result v0

    if-ne v0, v2, :cond_15

    return v2

    :cond_15
    const/4 v0, 0x0

    return v0
.end method

.method public final T(Lng/c;Lng/e;)V
    .registers 5

    iget-object v0, p0, Ljg/j1;->a0:Ltg/h;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ltg/h;->j()V

    :cond_7
    iget-object v0, p0, Ljg/j1;->Z:Landroid/view/SurfaceView;

    if-eqz v0, :cond_f

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/SurfaceView;->setAlpha(F)V

    :cond_f
    new-instance v0, Lhh/t;

    const/4 v1, 0x1

    invoke-direct {v0, p2, p0, p1, v1}, Lhh/t;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    return-void
.end method

.method public final x(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 7

    invoke-super {p0, p1, p2, p3}, Llh/b;->x(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f0a0ba4

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;

    iput-object p2, p0, Ljg/j1;->V:Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;

    sget-object p2, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->k()Z

    move-result p2

    if-nez p2, :cond_2b

    sget-object p2, Lkg/f3;->c0:Lcg/z;

    invoke-virtual {p2}, Lcg/z;->a()Z

    move-result p2

    if-eqz p2, :cond_2b

    const p2, 0x7f0a0c29

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup;

    iput-object p2, p0, Ljg/j1;->Y:Landroid/view/ViewGroup;

    goto :goto_2c

    :cond_2b
    const/4 p2, 0x0

    :goto_2c
    if-eqz p2, :cond_54

    new-instance p3, Landroid/view/SurfaceView;

    invoke-virtual {p0}, Landroidx/fragment/app/c;->j()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p3, v0}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    invoke-virtual {p3, v0}, Landroid/view/SurfaceView;->setZOrderMediaOverlay(Z)V

    iput-object p3, p0, Ljg/j1;->Z:Landroid/view/SurfaceView;

    invoke-virtual {p3, v0}, Landroid/view/View;->setClickable(Z)V

    new-instance v0, Ljg/f1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ljg/f1;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p3, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v1, 0x11

    const/4 v2, -0x1

    invoke-direct {v0, v2, v2, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p2, p3, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_54
    return-object p1
.end method

.method public final z()V
    .registers 2

    iget-object v0, p0, Ljg/j1;->a0:Ltg/h;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ltg/h;->b()V

    :cond_7
    const/4 v0, 0x0

    iput-object v0, p0, Ljg/j1;->a0:Ltg/h;

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/c;->E:Z

    return-void
.end method

###### Class jg.j1.a (jg.j1$a)
.class public final Ljg/j1$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljg/j1;

.field public final synthetic b:Lng/c;

.field public final synthetic c:Lng/e;

.field public final synthetic d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljg/j1;Lng/c;Lng/e;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/j1$a;->a:Ljg/j1;

    iput-object p2, p0, Ljg/j1$a;->b:Lng/c;

    iput-object p3, p0, Ljg/j1$a;->c:Lng/e;

    iput-object p4, p0, Ljg/j1$a;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    :try_start_0
    iget-object v0, p0, Ljg/j1$a;->a:Ljg/j1;

    iget-object v1, p0, Ljg/j1$a;->b:Lng/c;

    iget-object v2, p0, Ljg/j1$a;->c:Lng/e;

    new-instance v3, Lcc/j;

    invoke-direct {v3, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v3, v0, Ljg/j1;->b0:Lcc/j;

    iget-object v0, v0, Ljg/j1;->a0:Ltg/h;

    if-eqz v0, :cond_19

    iget-object v1, p0, Ljg/j1$a;->d:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ltg/h;->i(Ljava/lang/String;Lng/e;)V
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_16} :catch_17

    return-void

    :catch_17
    move-exception v0

    goto :goto_1a

    :cond_19
    return-void

    :goto_1a
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class jg.d1 (jg.d1)
.class public final synthetic Ljg/d1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:Ljg/j1;

.field public final synthetic b:Landroidx/fragment/app/FragmentActivity;


# direct methods
.method public synthetic constructor <init>(Ljg/j1;Landroidx/fragment/app/FragmentActivity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/d1;->a:Ljg/j1;

    iput-object p2, p0, Ljg/d1;->b:Landroidx/fragment/app/FragmentActivity;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 15

    check-cast p1, Lng/c;

    move-object v2, p2

    check-cast v2, Lng/e;

    iget-object p2, p0, Ljg/d1;->a:Ljg/j1;

    iget-object v0, p2, Ljg/j1;->Z:Landroid/view/SurfaceView;

    move-object v1, v0

    iget-object v0, p0, Ljg/d1;->b:Landroidx/fragment/app/FragmentActivity;

    if-nez v1, :cond_32

    new-instance v4, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz p1, :cond_15

    iget-object p1, p1, Lng/c;->c:Ljava/lang/String;

    goto :goto_1d

    :cond_15
    iget-object p1, v2, Lng/e;->f:Lng/c;

    if-eqz p1, :cond_1c

    iget-object p1, p1, Lng/c;->c:Ljava/lang/String;

    goto :goto_1d

    :cond_1c
    const/4 p1, 0x0

    :goto_1d
    iget-object p2, v2, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v4, p1, p2}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v10, 0x0

    const/16 v11, 0x3e0

    const/4 v1, 0x0

    const/4 v3, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v0 .. v11}, Lnh/u$a;->a(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JLjava/util/Map;ZZII)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_32
    sget-object v1, Lag/g0;->c:Lcc/n;

    const/16 v1, 0x10

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    new-instance v1, Ljg/i1;

    invoke-direct {v1, p2, v0, v2, p1}, Ljg/i1;-><init>(Ljg/j1;Landroidx/fragment/app/FragmentActivity;Lng/e;Lng/c;)V

    const-wide/16 p1, 0x0

    cmp-long v0, v3, p1

    if-gtz v0, :cond_55

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_60

    :cond_55
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v1, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_60
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class jg.e1 (jg.e1)
.class public final synthetic Ljg/e1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/r;


# instance fields
.field public final synthetic a:Landroidx/fragment/app/FragmentActivity;


# direct methods
.method public synthetic constructor <init>(Landroidx/fragment/app/FragmentActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/e1;->a:Landroidx/fragment/app/FragmentActivity;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 17

    check-cast p1, Lng/c;

    move-object v2, p2

    check-cast v2, Lng/e;

    move-object v3, p3

    check-cast v3, Lng/h;

    move-object/from16 p2, p4

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    new-instance v4, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz p1, :cond_17

    iget-object p1, p1, Lng/c;->c:Ljava/lang/String;

    goto :goto_1f

    :cond_17
    iget-object p1, v2, Lng/e;->f:Lng/c;

    if-eqz p1, :cond_1e

    iget-object p1, p1, Lng/c;->c:Ljava/lang/String;

    goto :goto_1f

    :cond_1e
    const/4 p1, 0x0

    :goto_1f
    iget-object p2, v2, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v4, p1, p2}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v10, 0x0

    const/16 v11, 0x3c0

    iget-object v0, p0, Ljg/e1;->a:Landroidx/fragment/app/FragmentActivity;

    const/4 v1, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v0 .. v11}, Lnh/u$a;->a(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JLjava/util/Map;ZZII)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
