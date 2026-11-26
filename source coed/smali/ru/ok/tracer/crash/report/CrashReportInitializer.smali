###### Class ru.ok.tracer.crash.report.CrashReportInitializer (ru.ok.tracer.crash.report.CrashReportInitializer)
.class public final Lru/ok/tracer/crash/report/CrashReportInitializer;
.super Ljava/lang/Object;

# interfaces
.implements Lrf/a;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final create(Landroid/content/Context;)Ljava/lang/Object;
    .registers 16

    sget-object v0, Lze/i;->a:Lze/i;

    invoke-static {}, Lze/i;->c()Ljava/util/Map;

    move-result-object v0

    sget-object v1, Lmf/j;->a:Ljb/a;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lmf/f;

    const/4 v2, 0x0

    if-eqz v1, :cond_14

    check-cast v0, Lmf/f;

    goto :goto_15

    :cond_14
    move-object v0, v2

    :goto_15
    if-nez v0, :cond_23

    new-instance v0, Lmf/f$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Lmf/f;

    invoke-direct {v1, v0}, Lmf/f;-><init>(Lmf/f$a;)V

    move-object v4, v1

    goto :goto_24

    :cond_23
    move-object v4, v0

    :goto_24
    iget-boolean v0, v4, Lmf/f;->a:Z

    if-eqz v0, :cond_2b

    invoke-static {p1}, Lmf/q;->c(Landroid/content/Context;)V

    :cond_2b
    sget-object v0, Lze/i;->e:Lqf/b;

    if-eqz v0, :cond_31

    move-object v6, v0

    goto :goto_32

    :cond_31
    move-object v6, v2

    :goto_32
    sget-object v0, Lze/i;->f:Lqf/c;

    if-eqz v0, :cond_38

    move-object v7, v0

    goto :goto_39

    :cond_38
    move-object v7, v2

    :goto_39
    new-instance v9, Lmf/g;

    invoke-direct {v9, p1}, Lmf/g;-><init>(Landroid/content/Context;)V

    new-instance v8, Lmf/l;

    invoke-direct {v8, p1}, Lmf/l;-><init>(Landroid/content/Context;)V

    new-instance v11, Landroidx/lifecycle/s;

    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    new-instance v10, Lmf/n;

    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lmf/b;

    iget v1, v4, Lmf/f;->c:I

    invoke-direct {v0, v1, p1}, Lmf/b;-><init>(ILandroid/content/Context;)V

    new-instance v5, Lmf/e;

    move-object v13, v7

    move-object v7, v6

    move-object v6, v9

    move-object v9, v8

    move-object v8, v13

    invoke-direct/range {v5 .. v11}, Lmf/e;-><init>(Lmf/g;Lqf/b;Lqf/c;Lmf/l;Lmf/n;Landroidx/lifecycle/s;)V

    move-object v13, v9

    move-object v9, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v13

    sput-object v5, Lmf/p;->b:Lmf/e;

    new-instance v3, Lmf/o;

    move-object v5, p1

    move-object v12, v11

    move-object v11, v10

    move-object v10, v0

    invoke-direct/range {v3 .. v12}, Lmf/o;-><init>(Lmf/f;Landroid/content/Context;Lqf/b;Lqf/c;Lmf/l;Lmf/g;Lmf/b;Lmf/n;Landroidx/lifecycle/s;)V

    invoke-static {v3}, Ltf/h;->b(Ljava/lang/Runnable;)V

    new-instance p1, Lmf/r;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Ltf/j;->a(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    sget-object p1, Lmf/p;->a:Lmf/p;

    return-object p1
.end method

.method public final dependencies()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "+",
            "Lrf/a<",
            "*>;>;>;"
        }
    .end annotation

    const-class v0, Lru/ok/tracer/TracerInitializer;

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

###### Class mf.o (mf.o)
.class public final synthetic Lmf/o;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lmf/f;

.field public final synthetic b:Landroid/content/Context;

.field public final synthetic c:Lqf/b;

.field public final synthetic d:Lqf/c;

.field public final synthetic e:Lmf/l;

.field public final synthetic f:Lmf/g;

.field public final synthetic g:Lmf/b;

.field public final synthetic h:Lmf/n;


# direct methods
.method public synthetic constructor <init>(Lmf/f;Landroid/content/Context;Lqf/b;Lqf/c;Lmf/l;Lmf/g;Lmf/b;Lmf/n;Landroidx/lifecycle/s;)V
    .registers 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmf/o;->a:Lmf/f;

    iput-object p2, p0, Lmf/o;->b:Landroid/content/Context;

    iput-object p3, p0, Lmf/o;->c:Lqf/b;

    iput-object p4, p0, Lmf/o;->d:Lqf/c;

    iput-object p5, p0, Lmf/o;->e:Lmf/l;

    iput-object p6, p0, Lmf/o;->f:Lmf/g;

    iput-object p7, p0, Lmf/o;->g:Lmf/b;

    iput-object p8, p0, Lmf/o;->h:Lmf/n;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 21

    move-object/from16 v0, p0

    iget-object v1, v0, Lmf/o;->a:Lmf/f;

    iget-object v2, v0, Lmf/o;->b:Landroid/content/Context;

    iget-object v3, v0, Lmf/o;->c:Lqf/b;

    iget-object v4, v0, Lmf/o;->d:Lqf/c;

    iget-object v5, v0, Lmf/o;->e:Lmf/l;

    iget-object v6, v0, Lmf/o;->f:Lmf/g;

    iget-object v7, v0, Lmf/o;->g:Lmf/b;

    iget-object v13, v0, Lmf/o;->h:Lmf/n;

    sget-object v14, Ldc/u;->a:Ldc/u;

    iget-boolean v8, v1, Lmf/f;->b:Z

    if-eqz v8, :cond_1b

    invoke-static/range {v2 .. v7}, Lmf/a;->a(Landroid/content/Context;Lqf/b;Lqf/c;Lmf/l;Lmf/g;Lmf/b;)V

    :cond_1b
    iget-boolean v1, v1, Lmf/f;->a:Z

    const/16 v15, 0x2d

    const/16 v7, 0x3a

    const/4 v8, 0x0

    const-string v9, "tracer-"

    const-string v16, "tracer"

    if-eqz v1, :cond_c3

    invoke-static {}, Ljf/a;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_39

    move-object/from16 v1, v16

    goto :goto_4d

    :cond_39
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v7, v15}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_4d
    new-instance v10, Ljava/io/File;

    invoke-virtual {v2}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    invoke-direct {v10, v2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v1, "minidump"

    invoke-static {v10, v1}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_63

    goto :goto_c3

    :cond_63
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_c3

    array-length v2, v1

    if-nez v2, :cond_6d

    goto :goto_c3

    :cond_6d
    invoke-virtual {v3}, Lqf/b;->b()V

    move-object v2, v9

    iget-object v9, v3, Lqf/b;->h:Lze/h;

    if-nez v9, :cond_78

    sget-object v1, Ltf/c;->a:Ltf/c;

    goto :goto_c4

    :cond_78
    array-length v10, v1

    const/4 v11, 0x0

    :goto_7a
    if-ge v11, v10, :cond_c4

    aget-object v12, v1, v11

    const/16 v17, 0x0

    :try_start_80
    invoke-static {v12}, Lnc/d;->y(Ljava/io/File;)[B

    move-result-object v8

    invoke-static {v12}, Lgf/a;->a(Ljava/io/File;)V
    :try_end_87
    .catch Ljava/lang/Exception; {:try_start_80 .. :try_end_87} :catch_8f

    array-length v7, v8

    if-nez v7, :cond_94

    invoke-virtual {v12}, Ljava/lang/Object;->toString()Ljava/lang/String;

    sget-object v7, Ltf/c;->a:Ltf/c;

    :catch_8f
    move/from16 v19, v10

    move/from16 v18, v11

    goto :goto_bb

    :cond_94
    move v7, v10

    invoke-virtual {v4}, Lqf/c;->b()Ljava/util/List;

    move-result-object v10

    sget-object v12, Lmf/l$c;->c:Lmf/l$c;

    invoke-virtual {v5, v12}, Lmf/l;->a(Lmf/l$c;)V

    iget-object v12, v5, Lmf/l;->d:Ldc/i;

    if-eqz v12, :cond_b3

    move/from16 v18, v11

    sget-object v11, Ldc/v;->a:Ldc/v;

    move/from16 v19, v7

    const/16 v7, 0x9

    invoke-virtual/range {v6 .. v12}, Lmf/g;->c(I[BLze/h;Ljava/util/List;Ljava/util/Map;Ljava/util/List;)Lmf/c;

    sget-object v7, Lqf/a$a;->d:Lqf/a$a;

    invoke-virtual {v3, v7}, Lqf/b;->f(Lqf/a$a;)V

    goto :goto_bb

    :cond_b3
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Cannot get prev logs after clear"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :goto_bb
    add-int/lit8 v11, v18, 0x1

    move/from16 v10, v19

    const/16 v7, 0x3a

    const/4 v8, 0x0

    goto :goto_7a

    :cond_c3
    :goto_c3
    move-object v2, v9

    :cond_c4
    :goto_c4
    sget-object v1, Lze/i;->a:Lze/i;

    invoke-static {}, Lze/i;->c()Ljava/util/Map;

    move-result-object v1

    sget-object v7, Lmf/i;->a:Ljb/a;

    invoke-interface {v1, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v3}, Lqf/b;->b()V

    iget-object v1, v3, Lqf/b;->h:Lze/h;

    const/16 v8, 0xa

    const/4 v9, 0x1

    if-eqz v1, :cond_148

    sget-object v10, Luf/a;->a:Ltf/d;

    if-eqz v10, :cond_140

    const-string v11, "system.shutdown.until.ts"

    invoke-static {v10, v11}, Landroidx/appcompat/widget/i;->a(Ltf/d;Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_e6

    goto :goto_101

    :cond_e6
    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "system."

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v7, Ljb/a;->b:Ljava/lang/String;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ".shutdown.until.ts"

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v10, v7}, Landroidx/appcompat/widget/i;->a(Ltf/d;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_103

    :goto_101
    const/4 v7, 0x1

    goto :goto_104

    :cond_103
    const/4 v7, 0x0

    :goto_104
    if-eqz v7, :cond_108

    :cond_106
    move-object v7, v14

    goto :goto_131

    :cond_108
    invoke-virtual {v3}, Lqf/b;->b()V

    iget-object v7, v3, Lqf/b;->j:Ljava/util/List;

    invoke-static {v9, v7}, Ldc/s;->X(ILjava/util/List;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_118

    goto :goto_131

    :cond_118
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v10

    if-lt v10, v8, :cond_11f

    goto :goto_131

    :cond_11f
    invoke-virtual {v3}, Lqf/b;->b()V

    iget-wide v10, v3, Lqf/b;->i:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    const v12, 0xdbba00

    int-to-long v8, v12

    add-long/2addr v10, v8

    cmp-long v8, v10, v18

    if-gtz v8, :cond_106

    :goto_131
    move-object v8, v7

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_148

    :try_start_13a
    invoke-virtual {v13, v1, v7, v3}, Lmf/n;->a(Lze/h;Ljava/util/List;Lqf/b;)V
    :try_end_13d
    .catch Ljava/lang/Exception; {:try_start_13a .. :try_end_13d} :catch_13e

    goto :goto_148

    :catch_13e
    nop

    goto :goto_148

    :cond_140
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Tracer settings are not initialized."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_148
    :goto_148
    sget-boolean v1, Lze/i;->b:Z

    const-string v3, "crashes"

    if-eqz v1, :cond_197

    iget-object v1, v6, Lmf/g;->a:Landroid/content/Context;

    invoke-static {}, Ljf/a;->a()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_161

    :goto_15e
    move-object/from16 v2, v16

    goto :goto_178

    :cond_161
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v2, 0x3a

    invoke-virtual {v4, v2, v15}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    goto :goto_15e

    :goto_178
    new-instance v4, Ljava/io/File;

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    invoke-direct {v4, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v4, v3}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_18d

    goto/16 :goto_293

    :cond_18d
    invoke-static {v1}, Lnc/d;->w(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_293

    sget-object v1, Ltf/c;->a:Ltf/c;

    goto/16 :goto_293

    :cond_197
    iget-object v1, v6, Lmf/g;->a:Landroid/content/Context;

    invoke-static {}, Ljf/a;->a()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1aa

    :goto_1a7
    move-object/from16 v2, v16

    goto :goto_1c1

    :cond_1aa
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v2, 0x3a

    invoke-virtual {v6, v2, v15}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    goto :goto_1a7

    :goto_1c1
    new-instance v6, Ljava/io/File;

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    invoke-direct {v6, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v6, v3}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1d8

    sget-object v1, Ltf/c;->a:Ltf/c;

    goto/16 :goto_27d

    :cond_1d8
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_27b

    array-length v2, v1

    if-nez v2, :cond_1e3

    goto/16 :goto_27b

    :cond_1e3
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    array-length v3, v1

    const/4 v8, 0x0

    :goto_1ea
    if-ge v8, v3, :cond_1f8

    aget-object v6, v1, v8

    :try_start_1ee
    invoke-static {v6}, Lmf/g;->a(Ljava/io/File;)Lmf/c;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1f5
    .catch Ljava/lang/Exception; {:try_start_1ee .. :try_end_1f5} :catch_1f5

    :catch_1f5
    add-int/lit8 v8, v8, 0x1

    goto :goto_1ea

    :cond_1f8
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_200

    goto/16 :goto_27d

    :cond_200
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const-wide/32 v8, 0xdbba00

    sub-long/2addr v6, v8

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x1

    if-le v1, v3, :cond_217

    new-instance v1, Lmf/h;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-static {v2, v1}, Ldc/p;->S(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_217
    :goto_217
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    const-string v3, "List is empty."

    const/16 v8, 0xa

    if-le v1, v8, :cond_244

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_23e

    const/4 v1, 0x0

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lmf/c;

    sget-object v1, Ltf/c;->a:Ltf/c;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/io/File;

    iget-object v3, v3, Lmf/c;->c:Ljava/lang/String;

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lnc/d;->w(Ljava/io/File;)Z

    goto :goto_217

    :cond_23e
    new-instance v1, Ljava/util/NoSuchElementException;

    invoke-direct {v1, v3}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_244
    invoke-static {v2}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmf/c;

    iget-wide v8, v1, Lmf/c;->a:J

    cmp-long v1, v8, v6

    if-gez v1, :cond_279

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_273

    const/4 v1, 0x0

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lmf/c;

    sget-object v9, Ltf/c;->a:Ltf/c;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v9, Ljava/io/File;

    iget-object v8, v8, Lmf/c;->c:Ljava/lang/String;

    invoke-direct {v9, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v9}, Lnc/d;->w(Ljava/io/File;)Z

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_244

    goto :goto_279

    :cond_273
    new-instance v1, Ljava/util/NoSuchElementException;

    invoke-direct {v1, v3}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_279
    :goto_279
    move-object v14, v2

    goto :goto_27d

    :cond_27b
    :goto_27b
    sget-object v1, Ltf/c;->a:Ltf/c;

    :goto_27d
    move-object v1, v14

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_289

    invoke-static {v14}, Landroidx/lifecycle/s;->v(Ljava/util/List;)V

    :cond_289
    sget-object v1, Lmf/l$c;->d:Lmf/l$c;

    invoke-virtual {v5, v1}, Lmf/l;->a(Lmf/l$c;)V

    sget-object v1, Lqf/c$b;->c:Lqf/c$b;

    invoke-virtual {v4, v1}, Lqf/c;->a(Lqf/c$b;)V

    :cond_293
    :goto_293
    return-void
.end method
