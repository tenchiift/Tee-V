###### Class rh.e (rh.e)
.class public final Lrh/e;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

.field public final synthetic b:Lng/e;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;Lng/e;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrh/e;->a:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

    iput-object p2, p0, Lrh/e;->b:Lng/e;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 14

    const/4 v1, 0x0

    :try_start_1
    iget-object v0, p0, Lrh/e;->a:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->a:Lnh/u;

    if-nez v2, :cond_8

    move-object v2, v1

    :cond_8
    iget-object v3, v2, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->b()Lng/c;

    move-result-object v0
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_e} :catch_15

    iget-object v6, p0, Lrh/e;->b:Lng/e;

    if-nez v0, :cond_17

    :try_start_12
    iget-object v0, v6, Lng/e;->f:Lng/c;

    goto :goto_17

    :catch_15
    move-exception v0

    goto :goto_37

    :cond_17
    :goto_17
    new-instance v7, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v0, :cond_1e

    iget-object v0, v0, Lng/c;->c:Ljava/lang/String;

    goto :goto_26

    :cond_1e
    iget-object v0, v6, Lng/e;->f:Lng/c;

    if-eqz v0, :cond_25

    iget-object v0, v0, Lng/c;->c:Ljava/lang/String;

    goto :goto_26

    :cond_25
    move-object v0, v1

    :goto_26
    iget-object v2, v6, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v7, v0, v2}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v11, 0x0

    const/16 v12, 0x70

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    invoke-static/range {v3 .. v12}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_36} :catch_15

    return-void

    :goto_37
    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
