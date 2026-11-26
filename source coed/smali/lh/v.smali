###### Class lh.v (lh.v)
.class public final Llh/v;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lstudio/scillarium/ottnavigator/PlayerActivity;

.field public final b:Lnh/u;

.field public final c:Landroid/widget/FrameLayout;

.field public d:Z

.field public e:Ltg/h;

.field public f:Landroid/view/SurfaceView;

.field public g:Z

.field public h:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lng/e;",
            ">;"
        }
    .end annotation
.end field

.field public i:Z


# direct methods
.method public constructor <init>(Lnh/u;Lstudio/scillarium/ottnavigator/PlayerActivity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Llh/v;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iput-object p1, p0, Llh/v;->b:Lnh/u;

    const p1, 0x7f0a0e82

    invoke-virtual {p2, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    iput-object p1, p0, Llh/v;->c:Landroid/widget/FrameLayout;

    return-void
.end method

.method public static final a(Llh/v;)V
    .registers 9

    iget-object v0, p0, Llh/v;->c:Landroid/widget/FrameLayout;

    iget-object v1, p0, Llh/v;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {p0}, Llh/v;->c()Z

    move-result v2

    if-eqz v2, :cond_b

    return-void

    :cond_b
    sget-object v2, Lkg/g3;->S1:Lkg/g3;

    invoke-virtual {v2}, Lkg/g3;->p()I

    move-result v2

    if-nez v2, :cond_19

    sget-object v2, Lkg/g3;->k0:Lkg/g3;

    invoke-virtual {v2}, Lkg/g3;->p()I

    move-result v2

    :cond_19
    const/4 v3, 0x1

    if-nez v2, :cond_23

    sget-object v2, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->k()Z

    move-result v2

    xor-int/2addr v2, v3

    :cond_23
    const/4 v4, 0x3

    if-ne v2, v4, :cond_2d

    invoke-static {}, Lhg/b;->b()Z

    move-result v5

    if-nez v5, :cond_2d

    const/4 v2, 0x1

    :cond_2d
    const/4 v5, 0x6

    const/4 v6, 0x0

    if-eq v2, v3, :cond_58

    if-eq v2, v4, :cond_50

    const/4 v4, 0x5

    if-eq v2, v4, :cond_48

    if-eq v2, v5, :cond_40

    iput-boolean v3, p0, Llh/v;->g:Z

    new-instance v2, Ltg/e;

    invoke-direct {v2, v1}, Ltg/h;-><init>(Landroid/content/Context;)V

    goto :goto_5e

    :cond_40
    iput-boolean v6, p0, Llh/v;->g:Z

    new-instance v2, Ltg/a;

    invoke-direct {v2, v1}, Ltg/h;-><init>(Landroid/content/Context;)V

    goto :goto_5e

    :cond_48
    iput-boolean v3, p0, Llh/v;->g:Z

    new-instance v2, Ltg/e;

    invoke-direct {v2, v1}, Ltg/h;-><init>(Landroid/content/Context;)V

    goto :goto_5e

    :cond_50
    iput-boolean v6, p0, Llh/v;->g:Z

    new-instance v2, Ltg/f;

    invoke-direct {v2, v1}, Ltg/h;-><init>(Landroid/content/Context;)V

    goto :goto_5e

    :cond_58
    iput-boolean v6, p0, Llh/v;->g:Z

    invoke-static {v1}, Ltg/h$a;->a(Landroid/content/Context;)Ltg/b;

    move-result-object v2

    :goto_5e
    invoke-virtual {v2}, Ltg/h;->a()V

    iget-boolean v4, p0, Llh/v;->g:Z

    if-eqz v4, :cond_6c

    new-instance v4, Lstudio/scillarium/ottnavigator/ui/views/SafeVideoView;

    const/4 v7, 0x0

    invoke-direct {v4, v1, v7, v5}, Lstudio/scillarium/ottnavigator/ui/views/SafeVideoView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    goto :goto_71

    :cond_6c
    new-instance v4, Landroid/view/SurfaceView;

    invoke-direct {v4, v1}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    :goto_71
    iput-object v2, p0, Llh/v;->e:Ltg/h;

    iput-object v4, p0, Llh/v;->f:Landroid/view/SurfaceView;

    invoke-virtual {p0}, Llh/v;->f()V

    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v4, v6}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v4, v6}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {v4, v6}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v4, v3}, Landroid/view/SurfaceView;->setZOrderMediaOverlay(Z)V

    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-boolean p0, p0, Llh/v;->g:Z

    if-eqz p0, :cond_93

    check-cast v4, Landroid/widget/VideoView;

    iput-object v4, v2, Ltg/h;->d:Landroid/widget/VideoView;

    return-void

    :cond_93
    iput-object v4, v2, Ltg/h;->c:Landroid/view/SurfaceView;

    return-void
.end method


# virtual methods
.method public final b()Lng/e;
    .registers 3

    invoke-virtual {p0}, Llh/v;->c()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    :cond_8
    iget-object v0, p0, Llh/v;->h:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/e;

    return-object v0

    :cond_13
    return-object v1
.end method

.method public final c()Z
    .registers 2

    iget-object v0, p0, Llh/v;->c:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public final d(Lsh/z0;)V
    .registers 24

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-object v2, Lkg/g3;->T1:Lkg/g3;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lsh/h;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f130142

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ldh/h;

    const/4 v6, 0x5

    invoke-direct {v5, v1, v6}, Ldh/h;-><init>(Ljava/lang/Object;I)V

    const/4 v6, 0x4

    invoke-direct {v3, v4, v5, v6}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    sget-object v4, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lkg/g3;->n:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v21

    :goto_39
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_90

    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    if-nez v5, :cond_54

    const-string v5, ""

    goto :goto_5e

    :cond_54
    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    :goto_5e
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v2, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v14

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v2, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v15

    new-instance v6, Llh/u;

    const/4 v7, 0x0

    invoke-direct {v6, v4, v0, v1, v7}, Llh/u;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v20, 0xf3fe

    move-object v4, v5

    const/4 v5, 0x0

    move-object/from16 v19, v6

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_39

    :cond_90
    iget-object v1, v0, Llh/v;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v3, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public final e(Lsh/x0;)V
    .registers 24

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-object v2, Lkg/g3;->U1:Lkg/g3;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lsh/h;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f130143

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lch/f;

    const/4 v6, 0x6

    invoke-direct {v5, v1, v6}, Lch/f;-><init>(Ljava/lang/Object;I)V

    const/4 v6, 0x4

    invoke-direct {v3, v4, v5, v6}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    sget-object v4, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lkg/g3;->o:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v21

    :goto_39
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7e

    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v2, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v14

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v2, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v15

    new-instance v6, Lah/x2;

    const/4 v7, 0x2

    invoke-direct {v6, v4, v0, v1, v7}, Lah/x2;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v20, 0xf3fe

    move-object v4, v5

    const/4 v5, 0x0

    move-object/from16 v19, v6

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_39

    :cond_7e
    iget-object v1, v0, Llh/v;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v3, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public final f()V
    .registers 8

    iget-object v0, p0, Llh/v;->c:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    sget-object v1, Lkg/g3;->T1:Lkg/g3;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x31

    const v4, 0x800035

    if-eqz v1, :cond_9b

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v5

    const/16 v6, 0xc41

    if-eq v5, v6, :cond_90

    const/16 v6, 0xc4a

    if-eq v5, v6, :cond_83

    const/16 v6, 0xc50

    if-eq v5, v6, :cond_76

    const/16 v6, 0xc69

    if-eq v5, v6, :cond_69

    const/16 v6, 0xc6f

    if-eq v5, v6, :cond_5c

    const/16 v6, 0xe6f

    if-eq v5, v6, :cond_50

    const/16 v6, 0xe78

    if-eq v5, v6, :cond_43

    const/16 v6, 0xe7e

    if-eq v5, v6, :cond_3c

    goto/16 :goto_9b

    :cond_3c
    const-string v5, "tr"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    goto :goto_9b

    :cond_43
    const-string v5, "tl"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4c

    goto :goto_9b

    :cond_4c
    const v4, 0x800033

    goto :goto_9b

    :cond_50
    const-string v5, "tc"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_59

    goto :goto_9b

    :cond_59
    const/16 v4, 0x31

    goto :goto_9b

    :cond_5c
    const-string v5, "cr"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_65

    goto :goto_9b

    :cond_65
    const v4, 0x800015

    goto :goto_9b

    :cond_69
    const-string v5, "cl"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_72

    goto :goto_9b

    :cond_72
    const v4, 0x800013

    goto :goto_9b

    :cond_76
    const-string v5, "br"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7f

    goto :goto_9b

    :cond_7f
    const v4, 0x800055

    goto :goto_9b

    :cond_83
    const-string v5, "bl"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8c

    goto :goto_9b

    :cond_8c
    const v4, 0x800053

    goto :goto_9b

    :cond_90
    const-string v5, "bc"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_99

    goto :goto_9b

    :cond_99
    const/16 v4, 0x51

    :cond_9b
    :goto_9b
    iput v4, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    sget-object v1, Lkg/g3;->U1:Lkg/g3;

    invoke-virtual {v1, v2}, Lkg/g3;->t(Z)J

    move-result-wide v1

    long-to-int v2, v1

    int-to-double v1, v2

    const-wide v4, 0x3f847ae147ae147bL    # 0.01

    mul-double v1, v1, v4

    sget-boolean v4, Lvh/m1;->a:Z

    iget-object v4, p0, Llh/v;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-static {v4}, Lvh/m1;->v(Landroid/app/Activity;)Lcc/j;

    move-result-object v4

    iget-object v5, v4, Lcc/j;->a:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    iget-object v4, v4, Lcc/j;->b:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    int-to-double v5, v5

    mul-double v5, v5, v1

    double-to-int v5, v5

    iput v5, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    int-to-double v4, v4

    mul-double v4, v4, v1

    double-to-int v1, v4

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    iget-object v1, p0, Llh/v;->f:Landroid/view/SurfaceView;

    if-eqz v1, :cond_e2

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    iget v4, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iget v0, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    invoke-direct {v2, v4, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_e2
    return-void
.end method

.method public final g(Lng/e;)V
    .registers 7

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Llh/v$a;

    invoke-direct {v2, p0, p1}, Llh/v$a;-><init>(Llh/v;Lng/e;)V

    const-wide/16 v3, 0x0

    cmp-long p1, v0, v3

    if-gtz p1, :cond_22

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_22
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final h()V
    .registers 4

    invoke-virtual {p0}, Llh/v;->c()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    iget-object v0, p0, Llh/v;->e:Ltg/h;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Ltg/h;->j()V

    :cond_e
    iget-object v0, p0, Llh/v;->f:Landroid/view/SurfaceView;

    iget-object v1, p0, Llh/v;->c:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Llh/v;->e:Ltg/h;

    const/4 v2, 0x0

    if-eqz v0, :cond_1c

    iput-object v2, v0, Ltg/h;->c:Landroid/view/SurfaceView;

    :cond_1c
    const/16 v0, 0x8

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->d:Lah/p2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "136"

    const-string v1, ""

    invoke-static {v0, v1}, Lcg/k;->l(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Llh/v;->e:Ltg/h;

    if-eqz v0, :cond_39

    invoke-virtual {v0}, Ltg/h;->b()V

    :cond_39
    iput-object v2, p0, Llh/v;->e:Ltg/h;

    iput-object v2, p0, Llh/v;->f:Landroid/view/SurfaceView;

    return-void
.end method

.method public final i()V
    .registers 12

    invoke-virtual {p0}, Llh/v;->c()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_46

    :cond_7
    iget-object v0, p0, Llh/v;->h:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_46

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lng/e;

    if-nez v4, :cond_15

    goto :goto_46

    :cond_15
    iget-object v0, p0, Llh/v;->b:Lnh/u;

    invoke-virtual {v0}, Lnh/u;->g()Z

    move-result v1

    if-eqz v1, :cond_46

    iget-object v1, v0, Lnh/u;->b:Lng/e;

    invoke-virtual {v4, v1}, Lng/e;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_46

    iget-object v1, p0, Llh/v;->e:Ltg/h;

    if-eqz v1, :cond_33

    invoke-virtual {v1}, Ltg/h;->k()Z

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_33

    invoke-virtual {p0}, Llh/v;->h()V

    :cond_33
    iget-object v0, v0, Lnh/u;->b:Lng/e;

    invoke-virtual {p0, v0}, Llh/v;->g(Lng/e;)V

    const/4 v9, 0x0

    const/16 v10, 0x70

    iget-object v1, p0, Llh/v;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    invoke-static/range {v1 .. v10}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    :cond_46
    :goto_46
    return-void
.end method

.method public final j()V
    .registers 2

    invoke-virtual {p0}, Llh/v;->c()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_1f

    :cond_7
    iget-boolean v0, p0, Llh/v;->i:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Llh/v;->i:Z

    iget-object v0, p0, Llh/v;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v0, :cond_14

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    invoke-virtual {v0}, Log/i0;->J()V

    iget-object v0, p0, Llh/v;->e:Ltg/h;

    if-eqz v0, :cond_1f

    invoke-virtual {v0}, Ltg/h;->l()V

    :cond_1f
    :goto_1f
    return-void
.end method

###### Class lh.v.a (lh.v$a)
.class public final Llh/v$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Llh/v;

.field public final synthetic b:Lng/e;


# direct methods
.method public constructor <init>(Llh/v;Lng/e;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llh/v$a;->a:Llh/v;

    iput-object p2, p0, Llh/v$a;->b:Lng/e;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    iget-object v0, p0, Llh/v$a;->a:Llh/v;

    iget-object v1, p0, Llh/v$a;->b:Lng/e;

    :try_start_4
    invoke-static {v0}, Llh/v;->a(Llh/v;)V

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v2, v0, Llh/v;->h:Ljava/lang/ref/WeakReference;

    sget-object v2, Lstudio/scillarium/ottnavigator/a;->b:Ljava/util/HashMap;

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v2, Lstudio/scillarium/ottnavigator/a;->h:Ljava/lang/ref/WeakReference;

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    const-wide v3, 0xbdaa00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0xbdb600000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    const-string v2, "start"

    const/4 v6, 0x1

    aput-object v2, v4, v6

    invoke-static {v3, v4}, Log/b0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v2, v0, Llh/v;->e:Ltg/h;

    if-eqz v2, :cond_4a

    new-instance v3, Llh/v$b;

    invoke-direct {v3, v0, v1}, Llh/v$b;-><init>(Llh/v;Lng/e;)V

    iput-object v3, v2, Ltg/h;->f:Lpc/a;

    invoke-virtual {v2, v5}, Ltg/h;->h(Z)V

    goto :goto_4a

    :catch_48
    move-exception v0

    goto :goto_5c

    :cond_4a
    :goto_4a
    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->d:Lah/p2;

    const-string v2, "136"

    iget-object v1, v1, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v1}, Lcg/k;->l(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5b
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_5b} :catch_48

    return-void

    :goto_5c
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class lh.v.b (lh.v$b)
.class public final Llh/v$b;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/o<",
        "+",
        "Ljava/lang/String;",
        "+",
        "Lng/e;",
        "+",
        "Lfg/c;",
        ">;>;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lng/e;

.field public final synthetic b:Llh/v;


# direct methods
.method public constructor <init>(Llh/v;Lng/e;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Llh/v$b;->a:Lng/e;

    iput-object p1, p0, Llh/v$b;->b:Llh/v;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 8

    sget-object v0, Log/a0;->a:Log/a0;

    iget-object v0, p0, Llh/v$b;->a:Lng/e;

    invoke-static {v0}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_10

    invoke-virtual {v1, v0}, Log/m;->f(Lng/e;)Ljava/lang/String;

    move-result-object v1

    goto :goto_11

    :cond_10
    move-object v1, v2

    :goto_11
    if-eqz v1, :cond_3e

    iget-object v3, p0, Llh/v$b;->b:Llh/v;

    iget-boolean v4, v3, Llh/v;->d:Z

    if-nez v4, :cond_3b

    sget-object v4, Lkg/g3;->S1:Lkg/g3;

    invoke-virtual {v4}, Lkg/g3;->p()I

    move-result v4

    if-nez v4, :cond_3b

    sget-boolean v4, Lvh/m1;->a:Z

    iget-object v4, v3, Llh/v;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v6, 0x7f13013f

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x5dc

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v4, v5, v6}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    :cond_3b
    const/4 v4, 0x1

    iput-boolean v4, v3, Llh/v;->d:Z

    :cond_3e
    if-nez v1, :cond_41

    return-object v2

    :cond_41
    new-instance v3, Lcc/o;

    invoke-direct {v3, v1, v0, v2}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v3
.end method
