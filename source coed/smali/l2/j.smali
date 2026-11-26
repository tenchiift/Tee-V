###### Class l2.j (l2.j)
.class public final Ll2/j;
.super Lk2/q;


# static fields
.field public static j:Ll2/j;

.field public static k:Ll2/j;

.field public static final l:Ljava/lang/Object;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Landroidx/work/a;

.field public final c:Landroidx/work/impl/WorkDatabase;

.field public final d:Lw2/b;

.field public final e:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ll2/d;",
            ">;"
        }
    .end annotation
.end field

.field public final f:Ll2/c;

.field public final g:Lu2/g;

.field public h:Z

.field public i:Landroid/content/BroadcastReceiver$PendingResult;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "WorkManagerImpl"

    invoke-static {v0}, Lk2/k;->e(Ljava/lang/String;)Ljava/lang/String;

    const/4 v0, 0x0

    sput-object v0, Ll2/j;->j:Ll2/j;

    sput-object v0, Ll2/j;->k:Ll2/j;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ll2/j;->l:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroidx/work/a;Lw2/b;)V
    .registers 28

    move-object/from16 v1, p0

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f050009

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, v5, Lw2/b;->a:Lu2/i;

    sget v6, Landroidx/work/impl/WorkDatabase;->k:I

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v0, :cond_25

    new-instance v0, Lv1/g$a;

    invoke-direct {v0, v2, v6}, Lv1/g$a;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-boolean v7, v0, Lv1/g$a;->g:Z

    goto :goto_36

    :cond_25
    sget-object v0, Ll2/i;->a:Ljava/lang/String;

    const-string v0, "androidx.work.workdb"

    new-instance v8, Lv1/g$a;

    invoke-direct {v8, v2, v0}, Lv1/g$a;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    new-instance v0, Ll2/g;

    invoke-direct {v0, v2}, Ll2/g;-><init>(Landroid/content/Context;)V

    iput-object v0, v8, Lv1/g$a;->f:Lz1/b$c;

    move-object v0, v8

    :goto_36
    iput-object v3, v0, Lv1/g$a;->d:Ljava/util/concurrent/Executor;

    new-instance v3, Ll2/h;

    invoke-direct {v3}, Lv1/g$b;-><init>()V

    iget-object v8, v0, Lv1/g$a;->c:Ljava/util/ArrayList;

    if-nez v8, :cond_48

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    iput-object v8, v0, Lv1/g$a;->c:Ljava/util/ArrayList;

    :cond_48
    iget-object v8, v0, Lv1/g$a;->c:Ljava/util/ArrayList;

    invoke-virtual {v8, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-array v3, v7, [Lw1/a;

    sget-object v8, Landroidx/work/impl/a;->a:Landroidx/work/impl/a$a;

    const/4 v9, 0x0

    aput-object v8, v3, v9

    invoke-virtual {v0, v3}, Lv1/g$a;->a([Lw1/a;)V

    new-instance v3, Landroidx/work/impl/a$h;

    const/4 v8, 0x3

    const/4 v10, 0x2

    invoke-direct {v3, v2, v10, v8}, Landroidx/work/impl/a$h;-><init>(Landroid/content/Context;II)V

    new-array v8, v7, [Lw1/a;

    aput-object v3, v8, v9

    invoke-virtual {v0, v8}, Lv1/g$a;->a([Lw1/a;)V

    new-array v3, v7, [Lw1/a;

    sget-object v8, Landroidx/work/impl/a;->b:Landroidx/work/impl/a$b;

    aput-object v8, v3, v9

    invoke-virtual {v0, v3}, Lv1/g$a;->a([Lw1/a;)V

    new-array v3, v7, [Lw1/a;

    sget-object v8, Landroidx/work/impl/a;->c:Landroidx/work/impl/a$c;

    aput-object v8, v3, v9

    invoke-virtual {v0, v3}, Lv1/g$a;->a([Lw1/a;)V

    new-instance v3, Landroidx/work/impl/a$h;

    const/4 v8, 0x5

    const/4 v11, 0x6

    invoke-direct {v3, v2, v8, v11}, Landroidx/work/impl/a$h;-><init>(Landroid/content/Context;II)V

    new-array v8, v7, [Lw1/a;

    aput-object v3, v8, v9

    invoke-virtual {v0, v8}, Lv1/g$a;->a([Lw1/a;)V

    new-array v3, v7, [Lw1/a;

    sget-object v8, Landroidx/work/impl/a;->d:Landroidx/work/impl/a$d;

    aput-object v8, v3, v9

    invoke-virtual {v0, v3}, Lv1/g$a;->a([Lw1/a;)V

    new-array v3, v7, [Lw1/a;

    sget-object v8, Landroidx/work/impl/a;->e:Landroidx/work/impl/a$e;

    aput-object v8, v3, v9

    invoke-virtual {v0, v3}, Lv1/g$a;->a([Lw1/a;)V

    new-array v3, v7, [Lw1/a;

    sget-object v8, Landroidx/work/impl/a;->f:Landroidx/work/impl/a$f;

    aput-object v8, v3, v9

    invoke-virtual {v0, v3}, Lv1/g$a;->a([Lw1/a;)V

    new-instance v3, Landroidx/work/impl/a$i;

    invoke-direct {v3, v2}, Landroidx/work/impl/a$i;-><init>(Landroid/content/Context;)V

    new-array v8, v7, [Lw1/a;

    aput-object v3, v8, v9

    invoke-virtual {v0, v8}, Lv1/g$a;->a([Lw1/a;)V

    new-instance v3, Landroidx/work/impl/a$h;

    const/16 v8, 0xa

    const/16 v11, 0xb

    invoke-direct {v3, v2, v8, v11}, Landroidx/work/impl/a$h;-><init>(Landroid/content/Context;II)V

    new-array v2, v7, [Lw1/a;

    aput-object v3, v2, v9

    invoke-virtual {v0, v2}, Lv1/g$a;->a([Lw1/a;)V

    new-array v2, v7, [Lw1/a;

    sget-object v3, Landroidx/work/impl/a;->g:Landroidx/work/impl/a$g;

    aput-object v3, v2, v9

    invoke-virtual {v0, v2}, Lv1/g$a;->a([Lw1/a;)V

    iput-boolean v9, v0, Lv1/g$a;->h:Z

    iput-boolean v7, v0, Lv1/g$a;->i:Z

    sget-object v2, Lv1/g$c;->b:Lv1/g$c;

    const-class v3, Landroidx/work/impl/WorkDatabase;

    iget-object v12, v0, Lv1/g$a;->b:Landroid/content/Context;

    if-eqz v12, :cond_2e0

    iget-object v8, v0, Lv1/g$a;->d:Ljava/util/concurrent/Executor;

    if-nez v8, :cond_e0

    iget-object v11, v0, Lv1/g$a;->e:Ljava/util/concurrent/Executor;

    if-nez v11, :cond_e0

    sget-object v8, Lo/b;->c:Lo/a;

    iput-object v8, v0, Lv1/g$a;->e:Ljava/util/concurrent/Executor;

    iput-object v8, v0, Lv1/g$a;->d:Ljava/util/concurrent/Executor;

    goto :goto_f1

    :cond_e0
    if-eqz v8, :cond_e9

    iget-object v11, v0, Lv1/g$a;->e:Ljava/util/concurrent/Executor;

    if-nez v11, :cond_e9

    iput-object v8, v0, Lv1/g$a;->e:Ljava/util/concurrent/Executor;

    goto :goto_f1

    :cond_e9
    if-nez v8, :cond_f1

    iget-object v8, v0, Lv1/g$a;->e:Ljava/util/concurrent/Executor;

    if-eqz v8, :cond_f1

    iput-object v8, v0, Lv1/g$a;->d:Ljava/util/concurrent/Executor;

    :cond_f1
    :goto_f1
    iget-object v8, v0, Lv1/g$a;->f:Lz1/b$c;

    if-nez v8, :cond_fc

    new-instance v8, La2/c;

    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    iput-object v8, v0, Lv1/g$a;->f:Lz1/b$c;

    :cond_fc
    new-instance v11, Lv1/a;

    iget-object v13, v0, Lv1/g$a;->a:Ljava/lang/String;

    iget-object v14, v0, Lv1/g$a;->f:Lz1/b$c;

    iget-object v15, v0, Lv1/g$a;->j:Lv1/g$d;

    iget-object v8, v0, Lv1/g$a;->c:Ljava/util/ArrayList;

    iget-boolean v6, v0, Lv1/g$a;->g:Z

    const-string v10, "activity"

    invoke-virtual {v12, v10}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/app/ActivityManager;

    if-eqz v10, :cond_11b

    invoke-virtual {v10}, Landroid/app/ActivityManager;->isLowRamDevice()Z

    move-result v10

    if-nez v10, :cond_11b

    move-object/from16 v18, v2

    goto :goto_11f

    :cond_11b
    sget-object v10, Lv1/g$c;->a:Lv1/g$c;

    move-object/from16 v18, v10

    :goto_11f
    iget-object v10, v0, Lv1/g$a;->d:Ljava/util/concurrent/Executor;

    iget-object v9, v0, Lv1/g$a;->e:Ljava/util/concurrent/Executor;

    const/16 v23, 0x1

    iget-boolean v7, v0, Lv1/g$a;->h:Z

    iget-boolean v0, v0, Lv1/g$a;->i:Z

    move/from16 v22, v0

    move/from16 v17, v6

    move/from16 v21, v7

    move-object/from16 v16, v8

    move-object/from16 v20, v9

    move-object/from16 v19, v10

    invoke-direct/range {v11 .. v22}, Lv1/a;-><init>(Landroid/content/Context;Ljava/lang/String;Lz1/b$c;Lv1/g$d;Ljava/util/ArrayList;ZLv1/g$c;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;ZZ)V

    move-object/from16 v0, v16

    move-object/from16 v10, v18

    move-object/from16 v7, v19

    const-string v8, "_Impl"

    invoke-virtual {v3}, Ljava/lang/Class;->getPackage()Ljava/lang/Package;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Package;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_153

    goto :goto_15d

    :cond_153
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v13

    add-int/lit8 v13, v13, 0x1

    invoke-virtual {v12, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v12

    :goto_15d
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v14, 0x2e

    const/16 v15, 0x5f

    invoke-virtual {v12, v14, v15}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :try_start_174
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_17c

    move-object v9, v8

    goto :goto_190

    :cond_17c
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "."

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    :goto_190
    invoke-static {v9}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v3
    :try_end_198
    .catch Ljava/lang/ClassNotFoundException; {:try_start_174 .. :try_end_198} :catch_2bb
    .catch Ljava/lang/IllegalAccessException; {:try_start_174 .. :try_end_198} :catch_2a3
    .catch Ljava/lang/InstantiationException; {:try_start_174 .. :try_end_198} :catch_28b

    check-cast v3, Lv1/g;

    invoke-virtual {v3, v11}, Lv1/g;->e(Lv1/a;)Lz1/b;

    move-result-object v8

    iput-object v8, v3, Lv1/g;->c:Lz1/b;

    if-ne v10, v2, :cond_1a4

    const/4 v2, 0x1

    goto :goto_1a5

    :cond_1a4
    const/4 v2, 0x0

    :goto_1a5
    invoke-interface {v8, v2}, Lz1/b;->setWriteAheadLoggingEnabled(Z)V

    iput-object v0, v3, Lv1/g;->g:Ljava/util/List;

    iput-object v7, v3, Lv1/g;->b:Ljava/util/concurrent/Executor;

    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-boolean v6, v3, Lv1/g;->e:Z

    iput-boolean v2, v3, Lv1/g;->f:Z

    move-object v6, v3

    check-cast v6, Landroidx/work/impl/WorkDatabase;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    new-instance v0, Lk2/k$a;

    iget v3, v4, Landroidx/work/a;->f:I

    invoke-direct {v0, v3}, Lk2/k$a;-><init>(I)V

    const-class v7, Lk2/k;

    monitor-enter v7

    :try_start_1c9
    sput-object v0, Lk2/k;->a:Lk2/k$a;
    :try_end_1cb
    .catchall {:try_start_1c9 .. :try_end_1cb} :catchall_288

    monitor-exit v7

    sget v0, Ll2/e;->a:I

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x17

    if-lt v0, v3, :cond_1eb

    new-instance v0, Lo2/b;

    invoke-direct {v0, v2, v1}, Lo2/b;-><init>(Landroid/content/Context;Ll2/j;)V

    const-class v3, Landroidx/work/impl/background/systemjob/SystemJobService;

    const/4 v7, 0x1

    invoke-static {v2, v3, v7}, Lu2/f;->a(Landroid/content/Context;Ljava/lang/Class;Z)V

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v3

    const/4 v8, 0x0

    new-array v9, v8, [Ljava/lang/Throwable;

    invoke-virtual {v3, v9}, Lk2/k;->a([Ljava/lang/Throwable;)V

    const/4 v9, 0x0

    goto :goto_237

    :cond_1eb
    const/4 v7, 0x1

    const/4 v8, 0x0

    :try_start_1ed
    const-string v0, "androidx.work.impl.background.gcm.GcmScheduler"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    new-array v3, v7, [Ljava/lang/Class;

    const-class v9, Landroid/content/Context;

    aput-object v9, v3, v8

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v3, v7, [Ljava/lang/Object;

    aput-object v2, v3, v8

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ll2/d;

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v3

    new-array v7, v8, [Ljava/lang/Throwable;

    invoke-virtual {v3, v7}, Lk2/k;->a([Ljava/lang/Throwable;)V
    :try_end_210
    .catchall {:try_start_1ed .. :try_end_210} :catchall_213

    const/4 v7, 0x1

    const/4 v9, 0x0

    goto :goto_222

    :catchall_213
    move-exception v0

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v3

    const/4 v7, 0x1

    new-array v8, v7, [Ljava/lang/Throwable;

    const/4 v9, 0x0

    aput-object v0, v8, v9

    invoke-virtual {v3, v8}, Lk2/k;->a([Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    :goto_222
    if-nez v0, :cond_237

    new-instance v0, Ln2/f;

    invoke-direct {v0, v2}, Ln2/f;-><init>(Landroid/content/Context;)V

    const-class v3, Landroidx/work/impl/background/systemalarm/SystemAlarmService;

    invoke-static {v2, v3, v7}, Lu2/f;->a(Landroid/content/Context;Ljava/lang/Class;Z)V

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v3

    new-array v8, v9, [Ljava/lang/Throwable;

    invoke-virtual {v3, v8}, Lk2/k;->a([Ljava/lang/Throwable;)V

    :cond_237
    :goto_237
    new-instance v3, Lm2/b;

    invoke-direct {v3, v2, v4, v5, v1}, Lm2/b;-><init>(Landroid/content/Context;Landroidx/work/a;Lw2/b;Ll2/j;)V

    const/4 v2, 0x2

    new-array v2, v2, [Ll2/d;

    aput-object v0, v2, v9

    aput-object v3, v2, v7

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    new-instance v2, Ll2/c;

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v7}, Ll2/c;-><init>(Landroid/content/Context;Landroidx/work/a;Lw2/b;Landroidx/work/impl/WorkDatabase;Ljava/util/List;)V

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, v1, Ll2/j;->a:Landroid/content/Context;

    iput-object v4, v1, Ll2/j;->b:Landroidx/work/a;

    iput-object v5, v1, Ll2/j;->d:Lw2/b;

    iput-object v6, v1, Ll2/j;->c:Landroidx/work/impl/WorkDatabase;

    iput-object v7, v1, Ll2/j;->e:Ljava/util/List;

    iput-object v2, v1, Ll2/j;->f:Ll2/c;

    new-instance v2, Lu2/g;

    invoke-direct {v2, v6}, Lu2/g;-><init>(Landroidx/work/impl/WorkDatabase;)V

    iput-object v2, v1, Ll2/j;->g:Lu2/g;

    const/4 v8, 0x0

    iput-boolean v8, v1, Ll2/j;->h:Z

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x18

    if-lt v2, v3, :cond_27d

    invoke-virtual {v0}, Landroid/content/Context;->isDeviceProtectedStorage()Z

    move-result v2

    if-nez v2, :cond_275

    goto :goto_27d

    :cond_275
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Cannot initialize WorkManager in direct boot mode"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_27d
    :goto_27d
    iget-object v2, v1, Ll2/j;->d:Lw2/b;

    new-instance v3, Landroidx/work/impl/utils/ForceStopRunnable;

    invoke-direct {v3, v0, v1}, Landroidx/work/impl/utils/ForceStopRunnable;-><init>(Landroid/content/Context;Ll2/j;)V

    invoke-virtual {v2, v3}, Lw2/b;->a(Ljava/lang/Runnable;)V

    return-void

    :catchall_288
    move-exception v0

    :try_start_289
    monitor-exit v7
    :try_end_28a
    .catchall {:try_start_289 .. :try_end_28a} :catchall_288

    throw v0

    :catch_28b
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Failed to create an instance of "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_2a3
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Cannot access the constructor"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_2bb
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "cannot find implementation for "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ". "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " does not exist"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2e0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Cannot provide null context for the database."

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static b()Ll2/j;
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    sget-object v0, Ll2/j;->l:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    sget-object v1, Ll2/j;->j:Ll2/j;

    if-eqz v1, :cond_b

    monitor-exit v0

    return-object v1

    :catchall_9
    move-exception v1

    goto :goto_f

    :cond_b
    sget-object v1, Ll2/j;->k:Ll2/j;

    monitor-exit v0

    return-object v1

    :goto_f
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_9

    throw v1
.end method

.method public static c(Landroid/content/Context;)Ll2/j;
    .registers 3

    sget-object v0, Ll2/j;->l:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    invoke-static {}, Ll2/j;->b()Ll2/j;

    move-result-object v1

    if-nez v1, :cond_2a

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    instance-of v1, p0, Landroidx/work/a$b;

    if-eqz v1, :cond_22

    move-object v1, p0

    check-cast v1, Landroidx/work/a$b;

    invoke-interface {v1}, Landroidx/work/a$b;->a()Landroidx/work/a;

    move-result-object v1

    invoke-static {p0, v1}, Ll2/j;->d(Landroid/content/Context;Landroidx/work/a;)V

    invoke-static {p0}, Ll2/j;->c(Landroid/content/Context;)Ll2/j;

    move-result-object v1

    goto :goto_2a

    :catchall_20
    move-exception p0

    goto :goto_2c

    :cond_22
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "WorkManager is not initialized properly.  You have explicitly disabled WorkManagerInitializer in your manifest, have not manually called WorkManager#initialize at this point, and your Application does not implement Configuration.Provider."

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2a
    :goto_2a
    monitor-exit v0

    return-object v1

    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_3 .. :try_end_2d} :catchall_20

    throw p0
.end method

.method public static d(Landroid/content/Context;Landroidx/work/a;)V
    .registers 6

    sget-object v0, Ll2/j;->l:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    sget-object v1, Ll2/j;->j:Ll2/j;

    if-eqz v1, :cond_16

    sget-object v2, Ll2/j;->k:Ll2/j;

    if-nez v2, :cond_c

    goto :goto_16

    :cond_c
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "WorkManager is already initialized.  Did you try to initialize it manually without disabling WorkManagerInitializer? See WorkManager#initialize(Context, Configuration) or the class level Javadoc for more information."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_14
    move-exception p0

    goto :goto_34

    :cond_16
    :goto_16
    if-nez v1, :cond_32

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sget-object v1, Ll2/j;->k:Ll2/j;

    if-nez v1, :cond_2e

    new-instance v1, Ll2/j;

    new-instance v2, Lw2/b;

    iget-object v3, p1, Landroidx/work/a;->b:Ljava/util/concurrent/ExecutorService;

    invoke-direct {v2, v3}, Lw2/b;-><init>(Ljava/util/concurrent/ExecutorService;)V

    invoke-direct {v1, p0, p1, v2}, Ll2/j;-><init>(Landroid/content/Context;Landroidx/work/a;Lw2/b;)V

    sput-object v1, Ll2/j;->k:Ll2/j;

    :cond_2e
    sget-object p0, Ll2/j;->k:Ll2/j;

    sput-object p0, Ll2/j;->j:Ll2/j;

    :cond_32
    monitor-exit v0

    return-void

    :goto_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_3 .. :try_end_35} :catchall_14

    throw p0
.end method


# virtual methods
.method public final e()V
    .registers 3

    sget-object v0, Ll2/j;->l:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    :try_start_4
    iput-boolean v1, p0, Ll2/j;->h:Z

    iget-object v1, p0, Ll2/j;->i:Landroid/content/BroadcastReceiver$PendingResult;

    if-eqz v1, :cond_13

    invoke-virtual {v1}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    const/4 v1, 0x0

    iput-object v1, p0, Ll2/j;->i:Landroid/content/BroadcastReceiver$PendingResult;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    :cond_13
    :goto_13
    monitor-exit v0

    return-void

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_4 .. :try_end_16} :catchall_11

    throw v1
.end method

.method public final f()V
    .registers 6

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_37

    sget-object v0, Lo2/b;->e:Ljava/lang/String;

    const-string v0, "jobscheduler"

    iget-object v1, p0, Ll2/j;->a:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/job/JobScheduler;

    if-eqz v0, :cond_37

    invoke-static {v1, v0}, Lo2/b;->e(Landroid/content/Context;Landroid/app/job/JobScheduler;)Ljava/util/ArrayList;

    move-result-object v1

    if-eqz v1, :cond_37

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_37

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_25
    if-ge v3, v2, :cond_37

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Landroid/app/job/JobInfo;

    invoke-virtual {v4}, Landroid/app/job/JobInfo;->getId()I

    move-result v4

    invoke-static {v0, v4}, Lo2/b;->b(Landroid/app/job/JobScheduler;I)V

    goto :goto_25

    :cond_37
    iget-object v0, p0, Ll2/j;->c:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {v0}, Landroidx/work/impl/WorkDatabase;->n()Lt2/q;

    move-result-object v1

    check-cast v1, Lt2/z;

    iget-object v2, v1, Lt2/z;->a:Landroidx/work/impl/WorkDatabase_Impl;

    invoke-virtual {v2}, Lv1/g;->b()V

    iget-object v1, v1, Lt2/z;->i:Lt2/y;

    invoke-virtual {v1}, Lv1/k;->a()La2/e;

    move-result-object v3

    invoke-virtual {v2}, Lv1/g;->c()V

    :try_start_4d
    iget-object v4, v3, La2/e;->b:Landroid/database/sqlite/SQLiteStatement;

    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteStatement;->executeUpdateDelete()I

    invoke-virtual {v2}, Lv1/g;->h()V
    :try_end_55
    .catchall {:try_start_4d .. :try_end_55} :catchall_63

    invoke-virtual {v2}, Lv1/g;->f()V

    invoke-virtual {v1, v3}, Lv1/k;->c(La2/e;)V

    iget-object v1, p0, Ll2/j;->b:Landroidx/work/a;

    iget-object v2, p0, Ll2/j;->e:Ljava/util/List;

    invoke-static {v1, v0, v2}, Ll2/e;->a(Landroidx/work/a;Landroidx/work/impl/WorkDatabase;Ljava/util/List;)V

    return-void

    :catchall_63
    move-exception v0

    invoke-virtual {v2}, Lv1/g;->f()V

    invoke-virtual {v1, v3}, Lv1/k;->c(La2/e;)V

    throw v0
.end method

.method public final g(Ljava/lang/String;Landroidx/work/WorkerParameters$a;)V
    .registers 4

    new-instance v0, Lu2/j;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object p0, v0, Lu2/j;->a:Ll2/j;

    iput-object p1, v0, Lu2/j;->b:Ljava/lang/String;

    iput-object p2, v0, Lu2/j;->c:Landroidx/work/WorkerParameters$a;

    iget-object p1, p0, Ll2/j;->d:Lw2/b;

    invoke-virtual {p1, v0}, Lw2/b;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final h(Ljava/lang/String;)V
    .registers 4

    new-instance v0, Lu2/k;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lu2/k;-><init>(Ll2/j;Ljava/lang/String;Z)V

    iget-object p1, p0, Ll2/j;->d:Lw2/b;

    invoke-virtual {p1, v0}, Lw2/b;->a(Ljava/lang/Runnable;)V

    return-void
.end method
