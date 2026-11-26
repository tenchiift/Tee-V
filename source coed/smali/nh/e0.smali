###### Class nh.e0 (nh.e0)
.class public final Lnh/e0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final a:Lstudio/scillarium/ottnavigator/PlayerActivity;

.field public final b:Lnh/u;


# direct methods
.method public constructor <init>(Lnh/u;Lstudio/scillarium/ottnavigator/PlayerActivity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lnh/e0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iput-object p1, p0, Lnh/e0;->b:Lnh/u;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 12

    const-wide/16 v0, 0x14d

    const/4 v2, 0x0

    :try_start_3
    iget-object v3, p0, Lnh/e0;->b:Lnh/u;

    iget-object v3, v3, Lnh/u;->x:Lxg/b;

    if-eqz v3, :cond_97

    iget-object v4, p0, Lnh/e0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v4, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v4, :cond_10

    goto :goto_11

    :cond_10
    move-object v4, v2

    :goto_11
    invoke-virtual {v4}, Log/i0;->r()Z

    move-result v4

    if-eqz v4, :cond_97

    iget-object v4, p0, Lnh/e0;->b:Lnh/u;

    invoke-virtual {v4}, Lnh/u;->e()Z

    move-result v4

    if-eqz v4, :cond_2f

    iget-object v4, p0, Lnh/e0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v4, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v4, :cond_26

    goto :goto_27

    :cond_26
    move-object v4, v2

    :goto_27
    invoke-virtual {v4}, Log/i0;->f()J

    move-result-wide v4

    goto :goto_5a

    :catch_2c
    move-exception v3

    goto/16 :goto_ad

    :cond_2f
    iget-object v4, p0, Lnh/e0;->b:Lnh/u;

    invoke-virtual {v4}, Lnh/u;->g()Z

    move-result v4

    const-wide/16 v5, 0x0

    if-eqz v4, :cond_59

    iget-object v4, p0, Lnh/e0;->b:Lnh/u;

    iget-object v4, v4, Lnh/u;->l:Lnh/h;

    iget-object v4, v4, Lnh/h;->a:Lfg/c;

    if-eqz v4, :cond_59

    iget-wide v7, v4, Lfg/c;->g:J

    cmp-long v9, v7, v5

    if-lez v9, :cond_59

    sget-object v7, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sget-wide v9, Lag/g0;->a:J

    add-long/2addr v7, v9

    iget-wide v9, v4, Lfg/c;->g:J

    sub-long/2addr v7, v9

    cmp-long v4, v7, v5

    if-ltz v4, :cond_59

    move-wide v4, v7

    goto :goto_5a

    :cond_59
    move-wide v4, v5

    :goto_5a
    invoke-virtual {v3, v4, v5}, Lxg/b;->a(J)Ljava/util/ArrayList;

    move-result-object v3

    if-eqz v3, :cond_78

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_78

    iget-object v4, p0, Lnh/e0;->b:Lnh/u;

    iget-object v4, v4, Lnh/u;->z:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lnh/u$b;

    invoke-virtual {v4}, Lnh/u$b;->a()Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;

    move-result-object v4

    invoke-virtual {v4, v3}, Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;->b(Ljava/util/List;)V

    goto :goto_89

    :cond_78
    iget-object v3, p0, Lnh/e0;->b:Lnh/u;

    iget-object v3, v3, Lnh/u;->z:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lnh/u$b;

    invoke-virtual {v3}, Lnh/u$b;->a()Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;

    move-result-object v3

    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;->a()V

    :goto_89
    iget-object v3, p0, Lnh/e0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->q:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Llh/e;

    invoke-virtual {v3, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_97
    iget-object v3, p0, Lnh/e0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iput-object v2, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->r:Lnh/e0;

    iget-object v3, p0, Lnh/e0;->b:Lnh/u;

    iget-object v3, v3, Lnh/u;->z:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lnh/u$b;

    invoke-virtual {v3}, Lnh/u$b;->a()Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;

    move-result-object v3

    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;->a()V
    :try_end_ac
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_ac} :catch_2c

    return-void

    :goto_ad
    invoke-static {v3, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    iget-object v2, p0, Lnh/e0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v2}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_c5

    iget-object v2, p0, Lnh/e0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v2, v2, Lstudio/scillarium/ottnavigator/PlayerActivity;->q:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Llh/e;

    invoke-virtual {v2, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_c5
    return-void
.end method
