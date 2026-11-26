###### Class jh.e (jh.e)
.class public final synthetic Ljh/e;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Ljh/e;->a:I

    iput-object p1, p0, Ljh/e;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    iget v0, p0, Ljh/e;->a:I

    const/4 v1, 0x0

    const/4 v2, -0x1

    const/4 v3, 0x0

    const/4 v4, 0x3

    const/4 v5, 0x1

    packed-switch v0, :pswitch_data_1d0

    iget-object v0, p0, Ljh/e;->b:Ljava/lang/Object;

    check-cast v0, Lzf/g;

    check-cast p1, Ljava/lang/String;

    :try_start_10
    sget-object v3, Lag/k;->a:Lcc/n;

    invoke-static {p1}, Lag/k;->j(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    const-string v3, "status"

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const-string v3, "1"

    invoke-static {p1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_25

    goto :goto_26

    :cond_25
    const/4 v1, -0x1

    :goto_26
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lzf/g;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_2d} :catch_2e

    goto :goto_37

    :catch_2e
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lzf/g;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_37
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_3a
    iget-object v0, p0, Ljh/e;->b:Ljava/lang/Object;

    check-cast v0, Lpc/a;

    check-cast p1, Lwh/t0;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_46
    iget-object v0, p0, Ljh/e;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    check-cast p1, Ljava/io/Reader;

    const-wide v1, 0x490d00000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v1, Lag/k;->a:Lcc/n;

    invoke-static {p1}, Lag/k;->e(Ljava/io/Reader;)Landroid/util/JsonReader;

    move-result-object p1

    :try_start_5c
    new-instance v1, Lag/f;

    invoke-direct {v1, v4, p1, v0}, Lag/f;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p1, v1}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_66
    .catchall {:try_start_5c .. :try_end_66} :catchall_6c

    invoke-virtual {p1}, Landroid/util/JsonReader;->close()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :catchall_6c
    move-exception v0

    move-object v1, v0

    :try_start_6e
    throw v1
    :try_end_6f
    .catchall {:try_start_6e .. :try_end_6f} :catchall_6f

    :catchall_6f
    move-exception v0

    invoke-static {p1, v1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :pswitch_74
    iget-object v0, p0, Ljh/e;->b:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Lsh/p3;

    move-object v2, p1

    check-cast v2, Lng/c;

    const/4 v5, 0x0

    const/16 v6, 0x1e

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lsh/p3;->h(Lsh/p3;Lng/c;Lng/e;Ljava/lang/Object;Lsh/n3;I)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_87
    iget-object v0, p0, Ljh/e;->b:Ljava/lang/Object;

    check-cast v0, Lsh/q1;

    check-cast p1, Log/i0;

    iget-object p1, v0, Lsh/q1;->e:Lnh/u;

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz p1, :cond_96

    move-object v3, p1

    :cond_96
    invoke-virtual {v3, v5}, Log/i0;->w(Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_9c
    iget-object v0, p0, Ljh/e;->b:Ljava/lang/Object;

    check-cast v0, Lsh/w;

    check-cast p1, Lng/h;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    iget-object v2, p1, Lng/h;->a:Ljava/lang/String;

    invoke-static {v1, v2}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v1

    if-eqz v1, :cond_c3

    iget-object v2, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v2, :cond_b9

    move-object v3, v2

    :cond_b9
    invoke-virtual {v3}, Landroid/app/Dialog;->dismiss()V

    iget-object v0, v0, Lsh/w;->f:Lpc/p;

    if-eqz v0, :cond_c3

    invoke-interface {v0, v1, p1}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_c3
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_c6
    iget-object v0, p0, Ljh/e;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    check-cast p1, Lxc/e;

    const-wide v1, 0x61e000000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-interface {p1}, Lxc/e;->a()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    sget-object v1, Lag/g0;->c:Lcc/n;

    const-wide v1, 0x61e600000000L

    invoke-static {v1, v2}, Lxa/k;->a(J)Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_ff
    iget-object v0, p0, Ljh/e;->b:Ljava/lang/Object;

    check-cast v0, Lnh/l;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iget-object v4, v0, Lnh/l;->b:Lnh/u;

    iget-object v0, v0, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v4}, Lnh/u;->g()Z

    move-result v6

    const-wide/16 v7, 0x3e8

    if-eqz v6, :cond_125

    if-gez v2, :cond_158

    sget-object v0, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    long-to-double v5, v7

    mul-double v2, v2, v5

    double-to-long v2, v2

    invoke-static {v4, v1, v2, v3}, Lvh/h0;->b(Lnh/u;ZJ)V

    goto :goto_158

    :cond_125
    if-eqz v2, :cond_158

    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    long-to-double v9, v7

    mul-double v1, v1, v9

    double-to-long v1, v1

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    sget-object p1, Lkg/g3;->o3:Lkg/g3;

    invoke-virtual {p1, v5}, Lkg/g3;->t(Z)J

    move-result-wide v4

    long-to-int p1, v4

    int-to-long v4, p1

    mul-long v4, v4, v7

    div-long/2addr v1, v4

    long-to-int p1, v1

    if-nez p1, :cond_144

    move-object v1, v3

    goto :goto_14b

    :cond_144
    new-instance v1, Lng/f;

    const-wide/16 v4, 0x0

    invoke-direct {v1, p1, v4, v5}, Lng/f;-><init>(IJ)V

    :goto_14b
    invoke-virtual {v0, v1}, Lstudio/scillarium/ottnavigator/PlayerActivity;->H(Lng/f;)V

    iget-object p1, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    if-eqz p1, :cond_153

    move-object v3, p1

    :cond_153
    sget-object p1, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;->d:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    invoke-virtual {v3, p1}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->a(Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;)V

    :cond_158
    :goto_158
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_15b
    iget-object v0, p0, Ljh/e;->b:Ljava/lang/Object;

    check-cast v0, Lmg/h;

    check-cast p1, Ljava/lang/String;

    new-instance v1, Lsh/x;

    iget-object v2, v0, Lmg/h;->a:Landroid/app/Activity;

    const/16 v3, 0xa

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    invoke-direct {v1, v2, v5, v6}, Lsh/x;-><init>(Landroid/app/Activity;J)V

    sget-object v2, Lah/e2;->a:Lah/e2;

    new-instance v3, Lah/x2;

    invoke-direct {v3, v0, p1, v1, v4}, Lah/x2;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v2, v3}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_17f
    iget-object v0, p0, Ljh/e;->b:Ljava/lang/Object;

    check-cast v0, Ljh/g;

    check-cast p1, Ljava/io/Reader;

    sget-object v1, Lag/k;->a:Lcc/n;

    invoke-static {p1}, Lag/k;->e(Ljava/io/Reader;)Landroid/util/JsonReader;

    move-result-object p1

    :try_start_18b
    invoke-virtual {p1}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object v1

    if-nez v1, :cond_192

    goto :goto_19a

    :cond_192
    sget-object v2, Ljh/g$f;->a:[I

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v2, v2, v1

    :goto_19a
    if-eq v2, v5, :cond_1b0

    const/4 v1, 0x2

    if-eq v2, v1, :cond_1a7

    sget-object v0, Lag/g0;->c:Lcc/n;

    goto :goto_1c2

    :catchall_1a2
    move-exception v0

    move-object v1, v0

    goto :goto_1ca

    :catch_1a5
    move-exception v0

    goto :goto_1b9

    :cond_1a7
    new-instance v1, Lch/e;

    invoke-direct {v1, v5, v0, p1}, Lch/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p1, v1}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    goto :goto_1c2

    :cond_1b0
    new-instance v1, Lah/m4;

    invoke-direct {v1, v4, p1, v0}, Lah/m4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p1, v1}, Lag/k;->a(Landroid/util/JsonReader;Lpc/a;)Ljava/util/List;
    :try_end_1b8
    .catch Ljava/lang/Exception; {:try_start_18b .. :try_end_1b8} :catch_1a5
    .catchall {:try_start_18b .. :try_end_1b8} :catchall_1a2

    goto :goto_1c2

    :goto_1b9
    :try_start_1b9
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Landroid/util/JsonReader;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_1c2
    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_1c4
    .catchall {:try_start_1b9 .. :try_end_1c4} :catchall_1a2

    invoke-virtual {p1}, Landroid/util/JsonReader;->close()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :goto_1ca
    :try_start_1ca
    throw v1
    :try_end_1cb
    .catchall {:try_start_1ca .. :try_end_1cb} :catchall_1cb

    :catchall_1cb
    move-exception v0

    invoke-static {p1, v1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :pswitch_data_1d0
    .packed-switch 0x0
        :pswitch_17f
        :pswitch_15b
        :pswitch_ff
        :pswitch_c6
        :pswitch_9c
        :pswitch_87
        :pswitch_74
        :pswitch_46
        :pswitch_3a
    .end packed-switch
.end method
