###### Class ah.y0 (ah.y0)
.class public final synthetic Lah/y0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lah/d1$a;Lng/e;Lng/h;Ljava/lang/Long;)V
    .registers 5

    const/4 p2, 0x0

    iput p2, p0, Lah/y0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/y0;->b:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/io/File;II)V
    .registers 4

    const/4 p2, 0x2

    iput p2, p0, Lah/y0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/y0;->b:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lah/y0;->a:I

    iput-object p1, p0, Lah/y0;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 14

    iget v0, p0, Lah/y0;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    iget-object v4, p0, Lah/y0;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_20a

    check-cast v4, Lwh/k0;

    invoke-virtual {v4, v3, v3, v3, v1}, Lwh/k0;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_12
    check-cast v4, Landroid/app/Activity;

    sget-boolean v0, Lvh/m1;->a:Z

    const-string v0, "Bug report"

    invoke-static {v4, v0}, Lvh/m1;->k(Landroid/app/Activity;Ljava/lang/String;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1e
    check-cast v4, Lvh/r0;

    invoke-virtual {v4}, Lvh/r0;->e()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_26
    check-cast v4, Lvh/h0$c;

    :try_start_28
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    invoke-static {}, Lcd/q0;->b()Lld/m;

    move-result-object v3

    iget-object v5, v3, Lld/m;->a:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v3}, Lld/m;->b()V

    new-instance v6, Lvh/i0;

    invoke-direct {v6, v0}, Lvh/i0;-><init>(Ljava/util/concurrent/CopyOnWriteArrayList;)V

    invoke-virtual {v5, v6}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v3}, Lld/m;->g()V

    iget-object v7, v3, Lld/m;->i:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v7

    if-eqz v7, :cond_b2

    iget-object v7, v3, Lld/m;->d:Lo7/u;

    iget-object v7, v7, Lo7/u;->a:Ljava/lang/Object;

    check-cast v7, Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v8

    :goto_53
    if-ge v1, v8, :cond_76

    invoke-virtual {v7, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v1, v1, 0x1

    check-cast v9, Lpd/j;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v10, Lpd/l;

    invoke-direct {v10, v9}, Lpd/l;-><init>(Lpd/j;)V

    iget-object v9, v9, Lpd/j;->c:Lpd/q;

    iget-object v11, v9, Lpd/q;->e:Lqd/d;

    iget-object v11, v11, Lqd/d;->b:Ljava/lang/Object;

    check-cast v11, Lag/l;

    new-instance v12, Lld/t;

    invoke-direct {v12, v2, v10, v9}, Lld/t;-><init>(ILjava/io/Serializable;Ljava/lang/Object;)V

    invoke-virtual {v11, v12}, Lag/l;->b(Lpc/a;)Z

    goto :goto_53

    :cond_76
    const-wide/16 v1, 0x4b0

    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    invoke-virtual {v5, v6}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v3}, Lld/m;->h()V

    invoke-virtual {v3}, Lld/m;->i()V

    sget-object v1, Lag/g0;->c:Lcc/n;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Lvh/j0;

    invoke-direct {v3, v4, v0}, Lvh/j0;-><init>(Lvh/h0$c;Ljava/util/concurrent/CopyOnWriteArrayList;)V

    const-wide/16 v4, 0x0

    cmp-long v0, v1, v4

    if-gtz v0, :cond_a6

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_ba

    :cond_a6
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_ba

    :cond_b2
    const-string v0, "ControlPoint is not started."

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_ba
    .catch Ljava/lang/IllegalStateException; {:try_start_28 .. :try_end_ba} :catch_ba

    :catch_ba
    :goto_ba
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_bd
    check-cast v4, Lvg/a;

    iget-object v0, v4, Log/m;->a:Log/a0$a;

    if-eqz v0, :cond_c4

    move-object v3, v0

    :cond_c4
    iget-object v0, v3, Log/a0$a;->m:Lag/z;

    const-wide v1, 0x54f300000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_dc
    check-cast v4, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    iput-boolean v1, v4, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->u:Z

    iget-object v0, v4, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->t:Lnh/u;

    if-nez v0, :cond_e5

    move-object v0, v3

    :cond_e5
    invoke-virtual {v0}, Lnh/u;->c()J

    move-result-wide v0

    iget-object v5, v4, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->g:Lcom/ramotion/fluidslider/FluidSlider;

    if-nez v5, :cond_ee

    move-object v5, v3

    :cond_ee
    invoke-virtual {v5}, Lcom/ramotion/fluidslider/FluidSlider;->getPosition()F

    move-result v5

    long-to-float v0, v0

    mul-float v5, v5, v0

    float-to-long v0, v5

    iget-object v5, v4, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->t:Lnh/u;

    if-nez v5, :cond_fb

    move-object v5, v3

    :cond_fb
    invoke-virtual {v5}, Lnh/u;->h()Z

    move-result v5

    if-eqz v5, :cond_10a

    iget-object v5, v4, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->s:Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-nez v5, :cond_106

    move-object v5, v3

    :cond_106
    invoke-virtual {v5, v0, v1}, Lstudio/scillarium/ottnavigator/PlayerActivity;->F(J)V

    goto :goto_112

    :cond_10a
    iget-object v5, v4, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->s:Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-nez v5, :cond_10f

    move-object v5, v3

    :cond_10f
    invoke-virtual {v5, v0, v1}, Lstudio/scillarium/ottnavigator/PlayerActivity;->G(J)V

    :goto_112
    iget-object v0, v4, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->s:Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-nez v0, :cond_117

    goto :goto_118

    :cond_117
    move-object v3, v0

    :goto_118
    sget v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->O:I

    invoke-virtual {v3, v2}, Lstudio/scillarium/ottnavigator/PlayerActivity;->w(Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_120
    check-cast v4, Ljh/j;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->h:Lah/d5;

    invoke-virtual {v0, v4}, Lah/d5;->G(Ljh/j;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_12f
    check-cast v4, Loh/p1$c;

    iget-object v0, v4, Loh/p1$c;->i:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_139
    check-cast v4, Lnh/d0;

    iget-object v0, v4, Lnh/d0;->a:Lnh/u;

    iget-object v1, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    if-eqz v1, :cond_144

    goto :goto_145

    :cond_144
    move-object v1, v3

    :goto_145
    invoke-virtual {v1, v3}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->a(Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;)V

    new-instance v1, Lsh/q1;

    invoke-direct {v1, v0}, Lsh/q1;-><init>(Lnh/u;)V

    invoke-virtual {v1, v3}, Lsh/q1;->u(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_153
    check-cast v4, Lmg/h;

    iget-object v0, v4, Lmg/h;->a:Landroid/app/Activity;

    new-instance v5, Lmg/n;

    const/4 v10, 0x0

    const/16 v11, 0x30

    const/4 v6, 0x1

    const/4 v7, 0x1

    const/4 v8, 0x1

    const/4 v9, 0x1

    invoke-direct/range {v5 .. v11}, Lmg/n;-><init>(ZZZZZI)V

    invoke-virtual {v4, v0, v5}, Lmg/h;->b(Landroid/app/Activity;Lmg/n;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_169
    check-cast v4, Lkotlin/jvm/internal/w;

    iget-boolean v0, v4, Lkotlin/jvm/internal/w;->a:Z

    xor-int/2addr v0, v2

    iput-boolean v0, v4, Lkotlin/jvm/internal/w;->a:Z

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_173
    check-cast v4, Lng/c;

    new-instance v0, Lcc/j;

    invoke-direct {v0, v4, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    :pswitch_17b
    check-cast v4, Lstudio/scillarium/ottnavigator/f;

    iget-object v0, v4, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz v0, :cond_182

    goto :goto_183

    :cond_182
    move-object v0, v3

    :goto_183
    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f$d;->g:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_198

    iget-object v0, v4, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz v0, :cond_190

    move-object v3, v0

    :cond_190
    iget-object v0, v3, Lstudio/scillarium/ottnavigator/f$d;->g:Landroidx/recyclerview/widget/RecyclerView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const/4 v1, 0x1

    :cond_198
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_19d
    check-cast v4, Lfh/g$c;

    iget-object v0, v4, Lfh/g$c;->a:Ljava/lang/String;

    if-nez v0, :cond_1a6

    sget-object v0, Ldc/u;->a:Ldc/u;

    goto :goto_1e1

    :cond_1a6
    sget-object v1, Llg/a;->a:Lag/x;

    sget-object v1, Lnl;->a:Lnl;

    invoke-virtual {v1, v0}, Lnl;->o(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, v4, Lfh/g$c;->b:Ljava/lang/String;

    if-nez v2, :cond_1b3

    goto :goto_1b7

    :cond_1b3
    invoke-virtual {v1, v2}, Lnl;->o(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_1b7
    const-string v1, "="

    const-string v2, " "

    if-nez v3, :cond_1d1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    goto :goto_1e1

    :cond_1d1
    invoke-static {v2, v0, v1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v3, v1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    :goto_1e1
    return-object v0

    :pswitch_1e2
    check-cast v4, Ljava/io/File;

    :try_start_1e4
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1f7

    invoke-virtual {v4}, Ljava/io/File;->length()J

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    sget-object v0, Lag/g0;->c:Lcc/n;
    :try_end_1f2
    .catch Ljava/lang/Exception; {:try_start_1e4 .. :try_end_1f2} :catch_1f3

    goto :goto_1f7

    :catch_1f3
    move-exception v0

    invoke-static {v0, v3}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_1f7
    :goto_1f7
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1fa
    check-cast v4, Lah/d5;

    invoke-virtual {v4}, Lah/d5;->F()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_202
    check-cast v4, Lah/d1$a;

    invoke-interface {v4}, Lah/d1$a;->c()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_20a
    .packed-switch 0x0
        :pswitch_202
        :pswitch_1fa
        :pswitch_1e2
        :pswitch_19d
        :pswitch_17b
        :pswitch_173
        :pswitch_169
        :pswitch_153
        :pswitch_139
        :pswitch_12f
        :pswitch_120
        :pswitch_dc
        :pswitch_bd
        :pswitch_26
        :pswitch_1e
        :pswitch_12
    .end packed-switch
.end method
