###### Class ch.f (ch.f)
.class public final synthetic Lch/f;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lch/f;->a:I

    iput-object p1, p0, Lch/f;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/List;Lch/o;)V
    .registers 3

    const/4 p2, 0x0

    iput p2, p0, Lch/f;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lch/f;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 11

    iget v0, p0, Lch/f;->a:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_2d0

    iget-object v0, p0, Lch/f;->b:Ljava/lang/Object;

    check-cast v0, Lwh/k0;

    invoke-virtual {v0}, Lwh/k0;->b()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_12
    iget-object v0, p0, Lch/f;->b:Ljava/lang/Object;

    check-cast v0, Landroid/util/JsonReader;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sget-object v2, Lag/k;->a:Lcc/n;

    new-instance v2, Lag/e;

    invoke-direct {v2, v0, v1}, Lag/e;-><init>(Landroid/util/JsonReader;Ljava/util/HashMap;)V

    invoke-static {v0, v2}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    return-object v1

    :pswitch_26
    iget-object v0, p0, Lch/f;->b:Ljava/lang/Object;

    check-cast v0, Lsh/g2;

    sget-object v1, Lkg/f3;->e:Lcg/z;

    invoke-virtual {v1, v3}, Lcg/z;->e(Ljava/lang/Object;)V

    sget-object v1, Lah/r0;->a:Lah/r0$b;

    invoke-static {}, Lah/r0;->d()V

    sget-object v1, Lah/k;->a:Lah/k;

    invoke-static {}, Lah/k;->a()V

    iget-object v0, v0, Lsh/g2;->b:Lpc/a;

    if-eqz v0, :cond_40

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_40
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_43
    iget-object v0, p0, Lch/f;->b:Ljava/lang/Object;

    check-cast v0, Llh/v;

    invoke-virtual {v0}, Llh/v;->j()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_4d
    iget-object v0, p0, Lch/f;->b:Ljava/lang/Object;

    check-cast v0, Lsh/w;

    iget-object v0, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_56

    move-object v3, v0

    :cond_56
    invoke-virtual {v3}, Landroid/app/Dialog;->dismiss()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_5c
    iget-object v0, p0, Lch/f;->b:Ljava/lang/Object;

    check-cast v0, Lsh/d;

    iget-object v1, v0, Lsh/d;->d:Landroid/os/PowerManager$WakeLock;

    if-nez v1, :cond_65

    goto :goto_82

    :cond_65
    iget-object v2, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v2, :cond_6a

    goto :goto_6b

    :cond_6a
    move-object v2, v3

    :goto_6b
    iget-object v2, v2, Lsh/w4;->a:Landroid/app/Activity;

    :try_start_6d
    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->release()V
    :try_end_70
    .catch Ljava/lang/Exception; {:try_start_6d .. :try_end_70} :catch_71

    goto :goto_77

    :catch_71
    move-exception v1

    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-static {v1, v3}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_77
    iput-object v3, v0, Lsh/d;->d:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v2}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v2, 0x80

    invoke-virtual {v1, v2}, Landroid/view/Window;->clearFlags(I)V

    :goto_82
    invoke-virtual {v0}, Lsh/d;->i()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_88
    iget-object v0, p0, Lch/f;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

    sget v1, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->f:I

    new-instance v1, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;

    invoke-direct {v1, v0}, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;-><init>(Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;)V

    return-object v1

    :pswitch_94
    iget-object v0, p0, Lch/f;->b:Ljava/lang/Object;

    check-cast v0, Loh/k4;

    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    sget-object v3, Lkg/g3;->y4:Lkg/g3;

    const-string v4, "auto"

    invoke-static {v1, v3, v4}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    iget-object v0, v0, Loh/k4;->a:Loh/d4;

    invoke-virtual {v0, v2}, Loh/d4;->X(Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_a9
    iget-object v0, p0, Lch/f;->b:Ljava/lang/Object;

    check-cast v0, Loh/d4;

    iget-object v1, v0, Loh/d4;->l0:Ljh/j;

    if-nez v1, :cond_b2

    goto :goto_b3

    :cond_b2
    move-object v3, v1

    :goto_b3
    iget-object v1, v3, Ljh/j;->d:Lag/y;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_be
    :goto_be
    move-object v4, v1

    check-cast v4, Lag/y$a;

    invoke-virtual {v4}, Lag/y$a;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_e3

    invoke-virtual {v4}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ljh/j;

    iget-boolean v6, v0, Loh/d4;->r0:Z

    if-nez v6, :cond_df

    sget-object v6, Lah/e2;->a:Lah/e2;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lah/e2;->h:Lah/d5;

    invoke-virtual {v6, v5}, Lah/d5;->z(Ljh/j;)Z

    move-result v5

    if-nez v5, :cond_be

    :cond_df
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_be

    :cond_e3
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {v3}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    :goto_f0
    if-ge v2, v1, :cond_107

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v2, v2, 0x1

    check-cast v4, Ljh/j;

    iget-object v5, v4, Ljh/j;->c:Lfg/c;

    iget-object v5, v5, Lfg/c;->a:Ljava/lang/String;

    new-instance v6, Lcc/j;

    invoke-direct {v6, v5, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f0

    :cond_107
    return-object v0

    :pswitch_108
    iget-object v0, p0, Lch/f;->b:Ljava/lang/Object;

    check-cast v0, Loh/n1;

    new-instance v2, Lsh/h;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f130309

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lah/c5;

    const/4 v6, 0x7

    invoke-direct {v5, v0, v6}, Lah/c5;-><init>(Ljava/lang/Object;I)V

    const/4 v6, 0x4

    invoke-direct {v2, v4, v5, v6}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iget-object v0, v0, Loh/n1;->b:Lng/c;

    if-eqz v0, :cond_12c

    iget-object v0, v0, Lng/c;->b:Ljava/lang/String;

    goto :goto_12d

    :cond_12c
    move-object v0, v3

    :goto_12d
    invoke-static {v2, v0, v3, v1}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    return-object v2

    :pswitch_131
    iget-object v0, p0, Lch/f;->b:Ljava/lang/Object;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lkg/i;

    invoke-direct {v1}, Lkg/i;-><init>()V

    invoke-virtual {v1, v0, v3}, Lkg/z0;->a(Landroid/app/Activity;Lkg/z0;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_140
    iget-object v0, p0, Lch/f;->b:Ljava/lang/Object;

    check-cast v0, Lsh/x0;

    invoke-virtual {v0}, Lsh/x0;->invoke()Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_14a
    iget-object v0, p0, Lch/f;->b:Ljava/lang/Object;

    check-cast v0, Lvh/p$a;

    iget v0, v0, Lvh/p$a;->c:I

    new-instance v1, Lgg/a;

    invoke-direct {v1, v0}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_156
    iget-object v0, p0, Lch/f;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/f;

    invoke-virtual {v0, v1}, Lstudio/scillarium/ottnavigator/f;->i(I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_160
    iget-object v0, p0, Lch/f;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/StudioActivity;

    sget v1, Lstudio/scillarium/ottnavigator/StudioActivity;->u:I

    const-wide v1, 0x24800000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Log/b0;->j(Ljava/lang/String;)V

    iput-object v3, v0, Lstudio/scillarium/ottnavigator/StudioActivity;->o:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/StudioActivity;->t()V

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/StudioActivity;->w()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_17f
    iget-object v0, p0, Lch/f;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/c;

    sget-object v1, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, v2}, Lstudio/scillarium/ottnavigator/c;->m0(ZZ)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_18c
    iget-object v0, p0, Lch/f;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/b;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    sget-object v3, Lag/g0;->c:Lcc/n;

    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->d:Lah/p2;

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    const-wide v5, 0x197300000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v5}, Lah/p2;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lag/h0;->A(ILjava/lang/String;)I

    move-result v2

    int-to-long v2, v2

    const-wide/16 v5, 0x3e8

    mul-long v2, v2, v5

    const/16 v5, 0xc

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v5}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v5

    add-long/2addr v5, v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v2, v7

    cmp-long v7, v5, v2

    if-gez v7, :cond_205

    const-wide v2, 0x197700000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v5, Lag/g0;->a:J

    add-long/2addr v3, v5

    const/16 v5, 0x3e8

    int-to-long v5, v5

    div-long/2addr v3, v5

    long-to-int v4, v3

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcg/k;->l(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v0

    if-eqz v0, :cond_202

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v2

    new-instance v0, Lah/w;

    invoke-direct {v0, v1}, Lah/w;-><init>(I)V

    invoke-static {v2, v3, v0}, Lag/g0;->c(JLpc/a;)V

    :cond_202
    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_207

    :cond_205
    sget-object v0, Lcc/r;->a:Lcc/r;

    :goto_207
    return-object v0

    :pswitch_208
    iget-object v0, p0, Lch/f;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/ArrayList;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v4

    invoke-direct {v1, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_21b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_25b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const/16 v5, 0x5e

    invoke-static {v4, v5}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v6

    const v7, 0x67303738

    if-eqz v6, :cond_249

    invoke-static {v4, v5}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Lag/h0;->A(ILjava/lang/String;)I

    move-result v6

    and-int/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5, v4, v4}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcc/j;

    invoke-direct {v5, v6, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_257

    :cond_249
    invoke-static {v2, v4}, Lag/h0;->A(ILjava/lang/String;)I

    move-result v4

    and-int/2addr v4, v7

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v5, Lcc/j;

    invoke-direct {v5, v4, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_257
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_21b

    :cond_25b
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v4, 0x0

    :goto_260
    if-ge v4, v0, :cond_2cd

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Lcc/j;

    iget-object v6, v5, Lcc/j;->a:Ljava/lang/Object;

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    iget-object v5, v5, Lcc/j;->b:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    const/16 v5, 0x1020

    if-eq v6, v5, :cond_2c4

    const v5, 0x1001528

    if-eq v6, v5, :cond_2a3

    const v5, 0x25302700

    if-eq v6, v5, :cond_29a

    const v5, 0x45301528

    if-eq v6, v5, :cond_294

    sget-object v5, Lag/g0;->c:Lcc/n;

    const-wide v5, 0x847f00000000L

    invoke-static {v5, v6}, Lxa/k;->a(J)Ljava/lang/String;

    goto :goto_260

    :cond_294
    sget-object v5, Lah/e2;->a:Lah/e2;

    invoke-static {v5}, Lah/e2;->i(Lah/e2;)V

    goto :goto_260

    :cond_29a
    sget-object v5, Lah/s0;->a:Lfg/b;

    if-eqz v5, :cond_29f

    goto :goto_2a0

    :cond_29f
    move-object v5, v3

    :goto_2a0
    iput-boolean v2, v5, Lfg/b;->e:Z

    goto :goto_260

    :cond_2a3
    sget-object v5, Lah/e2;->a:Lah/e2;

    const/16 v6, 0x12

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v6}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v6

    const/16 v8, 0x16

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v8}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v8

    invoke-static {v6, v7, v8, v9}, Lag/h0;->m(JJ)J

    move-result-wide v6

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v6, v7}, Lah/e2;->h(J)V

    goto :goto_260

    :cond_2c4
    sget-object v5, Lah/e2;->a:Lah/e2;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/e2;->g()V

    goto :goto_260

    :cond_2cd
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_2d0
    .packed-switch 0x0
        :pswitch_208
        :pswitch_18c
        :pswitch_17f
        :pswitch_160
        :pswitch_156
        :pswitch_14a
        :pswitch_140
        :pswitch_131
        :pswitch_108
        :pswitch_a9
        :pswitch_94
        :pswitch_88
        :pswitch_5c
        :pswitch_4d
        :pswitch_43
        :pswitch_26
        :pswitch_12
    .end packed-switch
.end method
