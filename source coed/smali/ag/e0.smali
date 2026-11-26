###### Class ag.e0 (ag.e0)
.class public final synthetic Lag/e0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lag/e0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/b;)V
    .registers 2

    const/4 p1, 0x4

    iput p1, p0, Lag/e0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 19

    move-object/from16 v1, p0

    iget v0, v1, Lag/e0;->a:I

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x5

    const/4 v6, 0x6

    const/4 v7, 0x1

    const/4 v8, 0x0

    packed-switch v0, :pswitch_data_2ec

    const-wide v2, 0xfa500000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_19
    const-wide v2, 0x101e00000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_25
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyy-MM-dd\'T\'HH:mm:ss\'Z\'"

    invoke-direct {v0, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    const-string v2, "UTC"

    invoke-static {v2}, Lj$/util/DesugarTimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    return-object v0

    :pswitch_36
    const-wide v2, 0x28af00000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_42
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_45
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v2, 0x7f1303f3

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v2, 0x7f1303ac

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, " ("

    const-string v4, ")"

    invoke-static {v0, v3, v2, v4}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_66
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v2, 0x7f130418

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_74
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v2, 0x7f130410

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_82
    sget v0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->U:I

    new-instance v0, Lfh/c;

    invoke-direct {v0}, Lfh/c;-><init>()V

    return-object v0

    :pswitch_8a
    new-instance v0, Lpg/o;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    return-object v0

    :pswitch_90
    sget-boolean v0, Lkg/v0$a;->b:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_97
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v2, 0x7f130453

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v2, 0x6a0c00000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object v0

    :pswitch_af
    invoke-static {}, Lkg/g3;->values()[Lkg/g3;

    move-result-object v0

    return-object v0

    :pswitch_b4
    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    const-wide v9, 0x910900000000L

    invoke-static {v9, v10, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Lcc/j;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const v12, 0x7f13048c

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-direct {v10, v11, v12}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v11, Lcc/j;

    invoke-direct {v11, v9, v10}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v9, 0x910e00000000L

    invoke-static {v9, v10, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Lcc/j;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const v13, 0x7f13048e

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-direct {v10, v12, v13}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v12, Lcc/j;

    invoke-direct {v12, v9, v10}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v9, 0x911300000000L

    invoke-static {v9, v10, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Lcc/j;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const v14, 0x7f1301fc

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-direct {v10, v13, v14}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v13, Lcc/j;

    invoke-direct {v13, v9, v10}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v9, 0x911800000000L

    invoke-static {v9, v10, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Lcc/j;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const v15, 0x7f1300d4

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-direct {v10, v14, v15}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v14, Lcc/j;

    invoke-direct {v14, v9, v10}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v9, 0x911f00000000L

    invoke-static {v9, v10, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Lcc/j;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    const v16, 0x7f13048f

    const/16 v17, 0x2

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v10, v15, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v2, Lcc/j;

    invoke-direct {v2, v9, v10}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v9, 0x912800000000L

    invoke-static {v9, v10, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v9, Lcc/j;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const v15, 0x7f13048d

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-direct {v9, v10, v15}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v10, Lcc/j;

    invoke-direct {v10, v0, v9}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v0, v6, [Lcc/j;

    aput-object v11, v0, v8

    aput-object v12, v0, v7

    aput-object v13, v0, v17

    aput-object v14, v0, v4

    aput-object v2, v0, v3

    aput-object v10, v0, v5

    invoke-static {v0}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v0

    return-object v0

    :pswitch_17f
    const-wide v2, 0x8b3700000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_18b
    const-wide v2, 0x8a4800000000L    # 7.51186510001706E-310

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_197
    new-instance v0, Lgg/a;

    const/16 v2, 0x59

    invoke-direct {v0, v2}, Lgg/a;-><init>(I)V

    return-object v0

    :pswitch_19f
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    new-instance v0, Lah/a4;

    invoke-direct {v0}, Lah/a4;-><init>()V

    invoke-virtual {v0, v7}, Lah/a4;->a(Z)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v6, 0x0

    if-eqz v0, :cond_1b2

    goto :goto_1cf

    :cond_1b2
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v9

    const/4 v0, 0x0

    :goto_1b7
    if-ge v0, v9, :cond_1cf

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v11, v0, 0x1

    check-cast v10, Lbh/a;

    sget-object v0, Lag/g0;->c:Lcc/n;

    :try_start_1c3
    invoke-virtual {v10}, Lbh/a;->a()V
    :try_end_1c6
    .catch Ljava/lang/Exception; {:try_start_1c3 .. :try_end_1c6} :catch_1c7

    goto :goto_1cd

    :catch_1c7
    move-exception v0

    sget-object v10, Lag/g0;->c:Lcc/n;

    invoke-static {v0, v6}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_1cd
    move v0, v11

    goto :goto_1b7

    :cond_1cf
    :goto_1cf
    sget-object v0, Lcg/k;->a:Landroid/content/Context;

    new-instance v0, Ljava/io/File;

    sget-object v2, Lcg/k;->a:Landroid/content/Context;

    if-nez v2, :cond_1d8

    goto :goto_1d9

    :cond_1d8
    move-object v6, v2

    :goto_1d9
    invoke-virtual {v6}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v6, "blob2"

    invoke-direct {v0, v2, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    new-instance v2, Leg/d;

    invoke-direct {v2, v0, v8}, Leg/d;-><init>(Ljava/io/File;Z)V

    sput-object v2, Lcg/k;->e:Leg/d;

    new-instance v0, Lag/w;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ld7/j;->b:Lag/w;

    sget-boolean v0, Lkg/a;->h:Z

    if-eqz v0, :cond_268

    sget-object v0, Lkg/g3;->k3:Lkg/g3;

    invoke-virtual {v0, v8}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_268

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    sget-wide v11, Lag/g0;->a:J

    add-long/2addr v9, v11

    sget-object v0, Llg/a;->a:Lag/x;

    sget-object v0, Lnl;->a:Lnl;

    invoke-virtual {v0}, Lnl;->m()I

    move-result v0

    int-to-long v11, v0

    cmp-long v0, v9, v11

    if-ltz v0, :cond_21c

    invoke-static {}, Lvh/p;->h()Z

    move-result v0

    if-eqz v0, :cond_21c

    goto :goto_268

    :cond_21c
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    sget-wide v11, Lag/g0;->a:J

    add-long/2addr v9, v11

    :cond_223
    if-nez v8, :cond_228

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v8, 0x1

    :cond_228
    const-wide/16 v11, 0x64

    :try_start_22a
    invoke-static {v11, v12}, Ljava/lang/Thread;->sleep(J)V
    :try_end_22d
    .catch Ljava/lang/InterruptedException; {:try_start_22a .. :try_end_22d} :catch_22e

    goto :goto_22f

    :catch_22e
    nop

    :goto_22f
    sget-object v0, Lag/g0;->c:Lcc/n;

    const/16 v0, 0xa

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v11

    const-wide/16 v13, 0x3e8

    long-to-double v13, v13

    mul-double v11, v11, v13

    double-to-long v11, v11

    add-long/2addr v11, v9

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    sget-wide v15, Lag/g0;->a:J

    add-long/2addr v13, v15

    cmp-long v0, v11, v13

    if-gez v0, :cond_24e

    goto :goto_268

    :cond_24e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    sget-wide v13, Lag/g0;->a:J

    add-long/2addr v11, v13

    sget-object v0, Llg/a;->a:Lag/x;

    sget-object v0, Lnl;->a:Lnl;

    invoke-virtual {v0}, Lnl;->m()I

    move-result v0

    int-to-long v13, v0

    cmp-long v0, v11, v13

    if-ltz v0, :cond_223

    invoke-static {}, Lvh/p;->h()Z

    move-result v0

    if-eqz v0, :cond_223

    :cond_268
    :goto_268
    sget-boolean v0, Lkg/v0$a;->i:Z

    if-eqz v0, :cond_276

    sget-object v0, Lah/e2;->a:Lah/e2;

    new-instance v2, Lah/s;

    invoke-direct {v2, v3}, Lah/s;-><init>(I)V

    invoke-static {v0, v2}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    :cond_276
    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    new-instance v3, Lah/r1;

    invoke-direct {v3, v4}, Lah/r1;-><init>(I)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v3}, Lah/e2;->e(Ljava/lang/Number;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_292
    const-wide v2, 0x134500000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_29e
    invoke-static {}, Lfh/i0;->values()[Lfh/i0;

    move-result-object v0

    return-object v0

    :pswitch_2a3
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const-string v2, "activity"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    invoke-virtual {v0}, Landroid/app/ActivityManager;->getLargeMemoryClass()I

    move-result v0

    const v2, 0xf4240

    mul-int v0, v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_2bf
    const/16 v17, 0x2

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    const/16 v2, 0xc

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    new-instance v3, Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    invoke-direct {v3, v2}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;-><init>(I)V

    new-instance v2, Lag/g0$a;

    invoke-direct {v2}, Lag/g0$a;-><init>()V

    invoke-virtual {v3, v2}, Ljava/util/concurrent/ThreadPoolExecutor;->setThreadFactory(Ljava/util/concurrent/ThreadFactory;)V

    const/16 v2, 0x10

    mul-int/lit8 v0, v0, 0x2

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->setMaximumPoolSize(I)V

    return-object v3

    :pswitch_data_2ec
    .packed-switch 0x0
        :pswitch_2bf
        :pswitch_2a3
        :pswitch_29e
        :pswitch_292
        :pswitch_19f
        :pswitch_197
        :pswitch_18b
        :pswitch_17f
        :pswitch_b4
        :pswitch_af
        :pswitch_97
        :pswitch_90
        :pswitch_8a
        :pswitch_82
        :pswitch_74
        :pswitch_66
        :pswitch_45
        :pswitch_42
        :pswitch_36
        :pswitch_25
        :pswitch_19
    .end packed-switch
.end method
