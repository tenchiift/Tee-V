###### Class vh.f (vh.f)
.class public final synthetic Lvh/f;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Ljava/lang/String;

.field public final synthetic b:Z

.field public final synthetic c:Landroid/app/Activity;

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:Lpc/a;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;ZLandroid/app/Activity;Ljava/lang/String;Lpc/a;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/f;->a:Ljava/lang/String;

    iput-boolean p2, p0, Lvh/f;->b:Z

    iput-object p3, p0, Lvh/f;->c:Landroid/app/Activity;

    iput-object p4, p0, Lvh/f;->d:Ljava/lang/String;

    iput-object p5, p0, Lvh/f;->e:Lpc/a;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 15

    iget-object v0, p0, Lvh/f;->a:Ljava/lang/String;

    iget-boolean v1, p0, Lvh/f;->b:Z

    iget-object v2, p0, Lvh/f;->c:Landroid/app/Activity;

    iget-object v3, p0, Lvh/f;->d:Ljava/lang/String;

    iget-object v4, p0, Lvh/f;->e:Lpc/a;

    const/4 v5, -0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v6, 0xb

    const/4 v7, 0x0

    :try_start_12
    invoke-static {v0, v6}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    sget-object v6, Lag/v;->a:Lag/v;

    invoke-static {v6, v0}, Lag/w;->v(Lk7/c;[B)[B

    move-result-object v0

    if-nez v0, :cond_20

    :goto_1e
    move-object v0, v7

    goto :goto_39

    :cond_20
    new-instance v6, Ljava/lang/String;

    sget-object v8, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-direct {v6, v0, v8}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    sget-object v0, Log/a0;->a:Log/a0;

    invoke-static {v6}, Log/a0;->c(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-static {v0}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Log/a0$a;
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_33} :catch_34

    goto :goto_39

    :catch_34
    move-exception v0

    invoke-static {v0, v7}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_1e

    :goto_39
    const-wide/16 v8, 0x0

    if-nez v0, :cond_67

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v3, Lvh/h;

    invoke-direct {v3, v2}, Lvh/h;-><init>(Landroid/app/Activity;)V

    cmp-long v2, v0, v8

    if-gtz v2, :cond_58

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_63

    :cond_58
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_63
    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_138

    :cond_67
    sget-object v6, Log/a0;->a:Log/a0;

    iget-object v6, v0, Log/a0$a;->c:Ljava/lang/String;

    invoke-static {v6}, Log/a0;->p(Ljava/lang/String;)Log/v;

    move-result-object v6

    if-nez v6, :cond_9b

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v3, Lvh/i;

    invoke-direct {v3, v2}, Lvh/i;-><init>(Landroid/app/Activity;)V

    cmp-long v2, v0, v8

    if-gtz v2, :cond_8c

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_97

    :cond_8c
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_97
    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_138

    :cond_9b
    sget-object v10, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    sget-wide v12, Lag/g0;->a:J

    add-long/2addr v10, v12

    const/16 v12, 0x3e8

    int-to-long v12, v12

    div-long/2addr v10, v12

    long-to-int v11, v10

    const v10, 0x5d27882a

    sub-int/2addr v11, v10

    invoke-static {v11}, Ljava/lang/Math;->abs(I)I

    move-result v10

    iput v10, v0, Log/a0$a;->a:I

    const/4 v10, 0x1

    iput-boolean v10, v0, Log/a0$a;->k:Z

    iput-object v6, v0, Log/a0$a;->l:Log/v;

    sget-object v10, Log/a0;->b:Ljava/lang/Object;

    check-cast v10, Ljava/lang/Iterable;

    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_c0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_d6

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v12, v11

    check-cast v12, Log/a0$a;

    iget-object v12, v12, Log/a0$a;->d:Ljava/lang/String;

    invoke-static {v12, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_c0

    move-object v7, v11

    :cond_d6
    check-cast v7, Log/a0$a;

    if-eqz v7, :cond_e8

    sget-object v3, Log/a0;->a:Log/a0;

    sget-object v10, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->f()Landroid/content/SharedPreferences;

    move-result-object v10

    invoke-virtual {v3, v7, v10}, Log/a0;->n(Log/a0$a;Landroid/content/SharedPreferences;)Z

    :cond_e8
    if-eqz v1, :cond_110

    sget-object v1, Log/a0;->c:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_f2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_110

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Log/a0$a;

    const/4 v7, 0x0

    iput-boolean v7, v3, Log/a0$a;->k:Z

    sget-object v7, Log/a0;->a:Log/a0;

    sget-object v10, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->f()Landroid/content/SharedPreferences;

    move-result-object v10

    invoke-virtual {v7, v3, v10}, Log/a0;->o(Log/a0$a;Landroid/content/SharedPreferences;)V

    goto :goto_f2

    :cond_110
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v10

    new-instance v1, Lvh/j;

    invoke-direct {v1, v0, v6, v4, v2}, Lvh/j;-><init>(Log/a0$a;Log/v;Lpc/a;Landroid/app/Activity;)V

    cmp-long v0, v10, v8

    if-gtz v0, :cond_12b

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_136

    :cond_12b
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1, v10, v11}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_136
    sget-object v0, Lcc/r;->a:Lcc/r;

    :goto_138
    return-object v0
.end method
