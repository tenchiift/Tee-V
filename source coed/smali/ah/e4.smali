###### Class ah.e4 (ah.e4)
.class public final synthetic Lah/e4;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lah/e4;->a:I

    iput-object p1, p0, Lah/e4;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    iget v0, p0, Lah/e4;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    packed-switch v0, :pswitch_data_2e8

    iget-object v0, p0, Lah/e4;->b:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/a0;

    check-cast p1, Ljava/io/Reader;

    invoke-static {p1}, Lnc/f;->c(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_17
    iget-object v0, p0, Lah/e4;->b:Ljava/lang/Object;

    check-cast v0, Lpc/l;

    check-cast p1, Ljava/lang/String;

    sget-object v1, Lwh/a;->a:Lwh/t0;

    invoke-static {p1}, Lwh/t0$c;->a(Ljava/lang/String;)Lwh/t0;

    move-result-object p1

    invoke-static {p1}, Lwh/a;->d(Lwh/t0;)V

    sget-object p1, Lwh/a;->a:Lwh/t0;

    if-eqz p1, :cond_2b

    const/4 v2, 0x1

    :cond_2b
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_35
    iget-object v0, p0, Lah/e4;->b:Ljava/lang/Object;

    check-cast v0, Lmg/c;

    check-cast p1, Ljava/lang/String;

    sget-object v1, Lwh/a;->a:Lwh/t0;

    invoke-static {p1}, Lwh/t0$c;->a(Ljava/lang/String;)Lwh/t0;

    move-result-object p1

    invoke-static {p1}, Lwh/a;->d(Lwh/t0;)V

    sget-object p1, Lwh/a;->a:Lwh/t0;

    if-eqz p1, :cond_49

    const/4 v2, 0x1

    :cond_49
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lmg/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_53
    iget-object v0, p0, Lah/e4;->b:Ljava/lang/Object;

    check-cast v0, Lvg/c1;

    check-cast p1, Lng/e;

    const-wide v4, 0x3e5f00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v2}, Lvg/c1;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_6e

    goto :goto_a6

    :cond_6e
    sget-object v4, Lag/g0;->c:Lcc/n;

    const-wide v4, 0x3e5600000000L

    invoke-static {v4, v5}, Lxa/k;->a(J)Ljava/lang/String;

    const/16 v4, 0xe

    invoke-static {v2, v1, v1, v4}, Lbg/f;->o(Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;I)Ljava/io/BufferedReader;

    move-result-object v1

    if-eqz v1, :cond_a6

    :try_start_80
    sget-object v2, Lag/k;->a:Lcc/n;

    invoke-static {v1}, Lag/k;->e(Ljava/io/Reader;)Landroid/util/JsonReader;

    move-result-object v2
    :try_end_86
    .catchall {:try_start_80 .. :try_end_86} :catchall_97

    :try_start_86
    new-instance v4, Lkg/m1;

    invoke-direct {v4, v2, v0, p1, v3}, Lkg/m1;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v2, v4}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_90
    .catchall {:try_start_86 .. :try_end_90} :catchall_99

    :try_start_90
    invoke-virtual {v2}, Landroid/util/JsonReader;->close()V
    :try_end_93
    .catchall {:try_start_90 .. :try_end_93} :catchall_97

    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    goto :goto_a6

    :catchall_97
    move-exception p1

    goto :goto_a0

    :catchall_99
    move-exception p1

    :try_start_9a
    throw p1
    :try_end_9b
    .catchall {:try_start_9a .. :try_end_9b} :catchall_9b

    :catchall_9b
    move-exception v0

    :try_start_9c
    invoke-static {v2, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_a0
    .catchall {:try_start_9c .. :try_end_a0} :catchall_97

    :goto_a0
    :try_start_a0
    throw p1
    :try_end_a1
    .catchall {:try_start_a0 .. :try_end_a1} :catchall_a1

    :catchall_a1
    move-exception v0

    invoke-static {v1, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :cond_a6
    :goto_a6
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_a9
    iget-object v0, p0, Lah/e4;->b:Ljava/lang/Object;

    check-cast v0, Lvg/g0;

    check-cast p1, Ljava/net/HttpCookie;

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    const-wide v2, 0x3cc000000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, v0, Lvg/g0;->l:Lag/z;

    invoke-virtual {p1}, Ljava/net/HttpCookie;->getName()Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x3cc300000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v0, v2, p1}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_cd
    iget-object v0, p0, Lah/e4;->b:Ljava/lang/Object;

    check-cast v0, Lvg/x;

    check-cast p1, Ljava/util/Map;

    sget-object v4, Lfh/a;->b:Lfh/a$c;

    sget-object v5, Lfh/g$c;->g:Lfh/g$c;

    invoke-interface {p1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v5}, Lfh/a$c;->a(Ljava/lang/String;)Lfh/a;

    move-result-object v4

    if-nez v4, :cond_f6

    sget-object v4, Lfh/g$c;->h:Lfh/g$c;

    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lfh/a$c;->a(Ljava/lang/String;)Lfh/a;

    move-result-object v4

    if-nez v4, :cond_f6

    iget-object v4, v0, Lvg/x;->i:Lfh/a;

    :cond_f6
    iput-object v4, v0, Lvg/x;->i:Lfh/a;

    iget-object v4, v0, Log/m;->a:Log/a0$a;

    if-eqz v4, :cond_fd

    goto :goto_fe

    :cond_fd
    move-object v4, v1

    :goto_fe
    iget-object v4, v4, Log/a0$a;->m:Lag/z;

    const-string v5, "a:t"

    invoke-virtual {v4, v5}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_139

    iget-object v4, v0, Log/m;->a:Log/a0$a;

    if-eqz v4, :cond_10d

    goto :goto_10e

    :cond_10d
    move-object v4, v1

    :goto_10e
    iget-object v4, v4, Log/a0$a;->m:Lag/z;

    const-string v5, "a:d"

    invoke-virtual {v4, v5}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v2, v4}, Lag/h0;->A(ILjava/lang/String;)I

    move-result v4

    if-gtz v4, :cond_139

    iget-object v4, v0, Lvg/x;->i:Lfh/a;

    if-nez v4, :cond_139

    sget-object v4, Lfh/g$c;->j:Lfh/g$c;

    invoke-interface {p1, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_139

    sget-object v4, Lfh/g$c;->i:Lfh/g$c;

    invoke-interface {p1, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_139

    iget-boolean v4, v0, Lvg/x;->f:Z

    if-eqz v4, :cond_137

    goto :goto_139

    :cond_137
    const/4 v4, 0x0

    goto :goto_13a

    :cond_139
    :goto_139
    const/4 v4, 0x1

    :goto_13a
    iput-boolean v4, v0, Lvg/x;->f:Z

    sget-object v4, Lfh/g$c;->j:Lfh/g$c;

    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    sget-object v5, Lfh/g$c;->i:Lfh/g$c;

    invoke-interface {p1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v0, v4, v5}, Lvg/x;->U(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v4, Lfh/g$c;->e:Lfh/g$c;

    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_168

    invoke-static {v4}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_160

    goto :goto_168

    :cond_160
    const-string v5, ".zip"

    invoke-static {v4, v5, v2}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_16a

    :cond_168
    :goto_168
    move-object v5, v1

    goto :goto_1d1

    :cond_16a
    const/16 v5, 0x2c

    invoke-static {v4, v5}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v6

    const/4 v7, 0x6

    if-eqz v6, :cond_19c

    new-array v6, v3, [C

    aput-char v5, v6, v2

    invoke-static {v4, v6, v7}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_186
    :goto_186
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1d1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_186

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_186

    :cond_19c
    const/16 v5, 0x3b

    invoke-static {v4, v5}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v6

    if-eqz v6, :cond_1cd

    new-array v6, v3, [C

    aput-char v5, v6, v2

    invoke-static {v4, v6, v7}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1b7
    :goto_1b7
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1d1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_1b7

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1b7

    :cond_1cd
    invoke-static {v4}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    :cond_1d1
    :goto_1d1
    iput-object v5, v0, Lvg/x;->h:Ljava/util/List;

    sget-object v4, Lfh/g$c;->f:Lfh/g$c;

    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lvg/x;->k:Ljava/lang/String;

    sget-object v4, Lfh/g$c;->k:Lfh/g$c;

    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    iput-object v4, v0, Lvg/x;->j:Ljava/lang/String;

    sget-object v4, Lfh/g$c;->n:Lfh/g$c;

    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const/16 v5, 0xa

    if-eqz v4, :cond_1fc

    invoke-static {v5, v4}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    goto :goto_1fd

    :cond_1fc
    move-object v4, v1

    :goto_1fd
    iput-object v4, v0, Lvg/x;->l:Ljava/lang/Integer;

    sget-object v4, Lfh/g$c;->o:Lfh/g$c;

    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_213

    invoke-static {v2, v4}, Lag/h0;->A(ILjava/lang/String;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iput-object v4, v0, Lvg/x;->m:Ljava/lang/Integer;

    :cond_213
    sget-object v4, Lfh/g$c;->p:Lfh/g$c;

    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_21f

    iput-object v4, v0, Lvg/x;->n:Ljava/lang/String;

    :cond_21f
    sget-object v4, Lfh/g$c;->l:Lfh/g$c;

    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_268

    invoke-static {v2, v4}, Lag/h0;->A(ILjava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    if-lez v2, :cond_234

    goto :goto_235

    :cond_234
    move-object v4, v1

    :goto_235
    if-eqz v4, :cond_268

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v2

    const/16 v4, 0x12c

    const-wide/32 v6, 0xea60

    if-lt v2, v4, :cond_253

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v8

    const-wide/16 v10, 0x3e8

    long-to-double v10, v10

    mul-double v8, v8, v10

    double-to-long v8, v8

    div-long/2addr v8, v6

    :goto_251
    long-to-int v2, v8

    goto :goto_262

    :cond_253
    const/16 v4, 0x18

    if-le v2, v4, :cond_258

    goto :goto_262

    :cond_258
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v8

    div-long/2addr v8, v6

    goto :goto_251

    :goto_262
    invoke-static {v5, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v0, Lvg/x;->r:I

    :cond_268
    const-wide/16 v4, -0x1

    iput-wide v4, v0, Lvg/x;->t:J

    sget-object v2, Lfh/g$c;->m:Lfh/g$c;

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_2a9

    const-wide/16 v4, 0x0

    :try_start_278
    sget-object v6, Lvh/n;->b:Lag/x;

    iget-object v6, v6, Lag/x;->b:Lag/x$a;

    invoke-virtual {v6}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/text/SimpleDateFormat;

    invoke-virtual {v6, v2}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v2

    if-eqz v2, :cond_28f

    invoke-virtual {v2}, Ljava/util/Date;->getTime()J

    move-result-wide v4
    :try_end_28c
    .catch Ljava/lang/Exception; {:try_start_278 .. :try_end_28c} :catch_28d

    goto :goto_28f

    :catch_28d
    sget-object v2, Lag/g0;->c:Lcc/n;

    :cond_28f
    :goto_28f
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    sget-object v6, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sget-wide v8, Lag/g0;->a:J

    add-long/2addr v6, v8

    cmp-long v8, v4, v6

    if-lez v8, :cond_2a1

    move-object v1, v2

    :cond_2a1
    if-eqz v1, :cond_2a9

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    iput-wide v1, v0, Lvg/x;->t:J

    :cond_2a9
    sget-object v1, Lfh/g$c;->q:Lfh/g$c;

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2bb

    iput-boolean v3, v0, Lvg/x;->o:Z

    iput-object p1, v0, Lvg/x;->p:Ljava/lang/String;

    :cond_2bb
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_2be
    iget-object v0, p0, Lah/e4;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/c;

    check-cast p1, Landroid/app/Activity;

    sget-object p1, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/c;->W()V

    const/4 p1, 0x7

    invoke-static {v0, v2, v2, p1}, Lstudio/scillarium/ottnavigator/c;->k0(Lstudio/scillarium/ottnavigator/c;ZZI)V

    sget-boolean p1, Lstudio/scillarium/ottnavigator/MainActivity;->p:Z

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_2d2
    iget-object v0, p0, Lah/e4;->b:Ljava/lang/Object;

    check-cast v0, Lah/d5;

    check-cast p1, Ljh/j;

    iget-object v0, v0, Lah/d5;->g:Ljava/util/Set;

    iget-object p1, p1, Ljh/j;->c:Lfg/c;

    iget-object p1, p1, Lfg/c;->a:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_2e8
    .packed-switch 0x0
        :pswitch_2d2
        :pswitch_2be
        :pswitch_cd
        :pswitch_a9
        :pswitch_53
        :pswitch_35
        :pswitch_17
    .end packed-switch
.end method
