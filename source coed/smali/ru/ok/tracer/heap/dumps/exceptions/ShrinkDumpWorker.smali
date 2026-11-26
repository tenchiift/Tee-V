###### Class ru.ok.tracer.heap.dumps.exceptions.ShrinkDumpWorker (ru.ok.tracer.heap.dumps.exceptions.ShrinkDumpWorker)
.class public final Lru/ok/tracer/heap/dumps/exceptions/ShrinkDumpWorker;
.super Landroidx/work/Worker;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroidx/work/WorkerParameters;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroidx/work/Worker;-><init>(Landroid/content/Context;Landroidx/work/WorkerParameters;)V

    return-void
.end method


# virtual methods
.method public final a()Landroidx/work/ListenableWorker$a;
    .registers 17

    invoke-virtual/range {p0 .. p0}, Landroidx/work/ListenableWorker;->getInputData()Landroidx/work/b;

    move-result-object v0

    const-string v1, "param_dump_path"

    invoke-virtual {v0, v1}, Landroidx/work/b;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1fe

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_14

    goto/16 :goto_1fe

    :cond_14
    invoke-virtual/range {p0 .. p0}, Landroidx/work/ListenableWorker;->getInputData()Landroidx/work/b;

    move-result-object v1

    const-string v2, "param_tag"

    invoke-virtual {v1, v2}, Landroidx/work/b;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/32 v5, 0x100000

    cmp-long v0, v3, v5

    if-gez v0, :cond_39

    sget-object v0, Ltf/c;->a:Ltf/c;

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    new-instance v0, Landroidx/work/ListenableWorker$a$c;

    invoke-direct {v0}, Landroidx/work/ListenableWorker$a$c;-><init>()V

    return-object v0

    :cond_39
    sget-object v0, Luf/a;->a:Ltf/d;

    if-eqz v0, :cond_1f6

    const-string v5, "system.shutdown.until.ts"

    invoke-static {v0, v5}, Landroidx/appcompat/widget/i;->a(Ltf/d;Ljava/lang/String;)Z

    move-result v5

    const-string v6, "HEAP_DUMP"

    const/4 v8, 0x0

    if-eqz v5, :cond_49

    goto :goto_62

    :cond_49
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v9, "system."

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ".shutdown.until.ts"

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroidx/appcompat/widget/i;->a(Ltf/d;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_64

    :goto_62
    const/4 v0, 0x1

    goto :goto_65

    :cond_64
    const/4 v0, 0x0

    :goto_65
    if-eqz v0, :cond_72

    sget-object v0, Ltf/c;->a:Ltf/c;

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    new-instance v0, Landroidx/work/ListenableWorker$a$c;

    invoke-direct {v0}, Landroidx/work/ListenableWorker$a$c;-><init>()V

    return-object v0

    :cond_72
    :try_start_72
    invoke-virtual/range {p0 .. p0}, Landroidx/work/ListenableWorker;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v5, ".bin"

    invoke-static {v0}, Ltf/e;->a(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lgf/a;->b(Ljava/io/File;)V

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "HEAP_DUMP_"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    invoke-virtual {v9, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0
    :try_end_98
    .catch Ljava/io/IOException; {:try_start_72 .. :try_end_98} :catch_1f0

    :try_start_98
    new-instance v5, Ljava/io/BufferedInputStream;

    new-instance v9, Ljava/io/FileInputStream;

    invoke-direct {v9, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v5, v9}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    sget v9, Lof/a;->l:I

    new-instance v9, Ljava/io/DataInputStream;

    new-instance v10, Ljava/io/BufferedInputStream;

    invoke-direct {v10, v5}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v9, v10}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    new-instance v5, Lof/a;

    invoke-direct {v5, v9}, Lof/a;-><init>(Ljava/io/DataInputStream;)V
    :try_end_b3
    .catchall {:try_start_98 .. :try_end_b3} :catchall_1d9

    :try_start_b3
    new-instance v9, Ljava/io/BufferedOutputStream;

    new-instance v10, Ljava/io/FileOutputStream;

    invoke-direct {v10, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v9, v10}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_bd
    .catchall {:try_start_b3 .. :try_end_bd} :catchall_1db

    :try_start_bd
    invoke-static {v5, v9}, Landroidx/lifecycle/s;->g(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_c0
    .catchall {:try_start_bd .. :try_end_c0} :catchall_1de

    :try_start_c0
    invoke-interface {v9}, Ljava/io/Closeable;->close()V
    :try_end_c3
    .catchall {:try_start_c0 .. :try_end_c3} :catchall_1db

    :try_start_c3
    invoke-virtual {v5}, Lof/a;->close()V
    :try_end_c6
    .catchall {:try_start_c3 .. :try_end_c6} :catchall_1d9

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    invoke-virtual/range {p0 .. p0}, Landroidx/work/ListenableWorker;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    sget-object v4, Ldc/v;->a:Ldc/v;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v9

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    sget-object v11, Lk2/l;->a:Lk2/l;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v12

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Lcf/b;->c(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/pm/PackageInfo;

    move-result-object v12

    invoke-static {v12}, Lcf/a;->a(Landroid/content/pm/PackageInfo;)J

    move-result-wide v12

    new-instance v14, Landroidx/work/b$a;

    invoke-direct {v14}, Landroidx/work/b$a;-><init>()V

    const-string v15, "tracer_feature_name"

    iget-object v7, v14, Landroidx/work/b$a;->a:Ljava/util/HashMap;

    invoke-virtual {v7, v15, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v6, v14, Landroidx/work/b$a;->a:Ljava/util/HashMap;

    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v15, "tracer_feature_uze_gzip"

    invoke-virtual {v6, v15, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    iget-object v6, v14, Landroidx/work/b$a;->a:Ljava/util/HashMap;

    const-string v15, "tracer_sample_file_path"

    invoke-virtual {v6, v15, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, v14, Landroidx/work/b$a;->a:Ljava/util/HashMap;

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    const-string v9, "tracer_sample_file_size"

    invoke-virtual {v0, v9, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "tracer_sample_file_name"

    iget-object v6, v14, Landroidx/work/b$a;->a:Ljava/util/HashMap;

    invoke-virtual {v6, v0, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "tracer_feature_tag"

    iget-object v5, v14, Landroidx/work/b$a;->a:Ljava/util/HashMap;

    invoke-virtual {v5, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "tracer_has_attr1"

    iget-object v1, v14, Landroidx/work/b$a;->a:Ljava/util/HashMap;

    invoke-virtual {v1, v0, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "tracer_attr1"

    iget-object v1, v14, Landroidx/work/b$a;->a:Ljava/util/HashMap;

    invoke-virtual {v1, v0, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Ldc/w;->a:Ldc/w;

    new-array v1, v8, [Ljava/lang/String;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/f;->b(Ljava/util/Collection;[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iget-object v1, v14, Landroidx/work/b$a;->a:Ljava/util/HashMap;

    const-string v3, "tracer_custom_properties_keys"

    invoke-virtual {v1, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v14, v4}, Landroidx/work/b$a;->a(Ljava/util/Map;)V

    iget-object v0, v14, Landroidx/work/b$a;->a:Ljava/util/HashMap;

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v3, "tracer_version_code"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Landroidx/work/b;

    iget-object v1, v14, Landroidx/work/b$a;->a:Ljava/util/HashMap;

    invoke-direct {v0, v1}, Landroidx/work/b;-><init>(Ljava/util/HashMap;)V

    invoke-static {v0}, Landroidx/work/b;->d(Landroidx/work/b;)[B

    new-instance v1, Lk2/d;

    invoke-direct {v1}, Lk2/d;-><init>()V

    sget-object v3, Lze/i;->a:Lze/i;

    invoke-static {}, Lze/i;->c()Ljava/util/Map;

    move-result-object v3

    sget-object v4, Lze/b;->a:Ljb/a;

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Lze/a;

    if-eqz v4, :cond_175

    check-cast v3, Lze/a;

    goto :goto_176

    :cond_175
    const/4 v3, 0x0

    :goto_176
    if-nez v3, :cond_180

    new-instance v3, Lze/a$a;

    invoke-direct {v3}, Lze/a$a;-><init>()V

    invoke-virtual {v3}, Lze/a$a;->a()Lze/a;

    :cond_180
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x17

    if-lt v3, v4, :cond_188

    const/4 v5, 0x1

    goto :goto_189

    :cond_188
    const/4 v5, 0x0

    :goto_189
    sget-object v6, Lk2/l;->c:Lk2/l;

    new-instance v7, Lk2/c;

    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    iput-object v11, v7, Lk2/c;->a:Lk2/l;

    const-wide/16 v9, -0x1

    iput-wide v9, v7, Lk2/c;->f:J

    iput-wide v9, v7, Lk2/c;->g:J

    new-instance v11, Lk2/d;

    invoke-direct {v11}, Lk2/d;-><init>()V

    iput-object v11, v7, Lk2/c;->h:Lk2/d;

    iput-boolean v8, v7, Lk2/c;->b:Z

    if-lt v3, v4, :cond_1a7

    if-eqz v5, :cond_1a7

    const/4 v4, 0x1

    goto :goto_1a8

    :cond_1a7
    const/4 v4, 0x0

    :goto_1a8
    iput-boolean v4, v7, Lk2/c;->c:Z

    iput-object v6, v7, Lk2/c;->a:Lk2/l;

    const/4 v4, 0x1

    iput-boolean v4, v7, Lk2/c;->d:Z

    iput-boolean v8, v7, Lk2/c;->e:Z

    const/16 v4, 0x18

    if-lt v3, v4, :cond_1bb

    iput-object v1, v7, Lk2/c;->h:Lk2/d;

    iput-wide v9, v7, Lk2/c;->f:J

    iput-wide v9, v7, Lk2/c;->g:J

    :cond_1bb
    new-instance v1, Lk2/m$a;

    const-class v3, Lru/ok/tracer/upload/SampleUploadWorker;

    invoke-direct {v1, v3}, Lk2/m$a;-><init>(Ljava/lang/Class;)V

    iget-object v3, v1, Lk2/r$a;->b:Lt2/p;

    iput-object v7, v3, Lt2/p;->j:Lk2/c;

    iput-object v0, v3, Lt2/p;->e:Landroidx/work/b;

    invoke-virtual {v1}, Lk2/r$a;->a()Lk2/m;

    move-result-object v0

    invoke-static {v2}, Ll2/j;->c(Landroid/content/Context;)Ll2/j;

    move-result-object v1

    invoke-virtual {v1, v0}, Lk2/q;->a(Lk2/r;)V

    new-instance v0, Landroidx/work/ListenableWorker$a$c;

    invoke-direct {v0}, Landroidx/work/ListenableWorker$a$c;-><init>()V

    return-object v0

    :catchall_1d9
    move-exception v0

    goto :goto_1ec

    :catchall_1db
    move-exception v0

    move-object v1, v0

    goto :goto_1e6

    :catchall_1de
    move-exception v0

    move-object v1, v0

    :try_start_1e0
    throw v1
    :try_end_1e1
    .catchall {:try_start_1e0 .. :try_end_1e1} :catchall_1e1

    :catchall_1e1
    move-exception v0

    :try_start_1e2
    invoke-static {v9, v1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_1e6
    .catchall {:try_start_1e2 .. :try_end_1e6} :catchall_1db

    :goto_1e6
    :try_start_1e6
    throw v1
    :try_end_1e7
    .catchall {:try_start_1e6 .. :try_end_1e7} :catchall_1e7

    :catchall_1e7
    move-exception v0

    :try_start_1e8
    invoke-static {v5, v1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_1ec
    .catchall {:try_start_1e8 .. :try_end_1ec} :catchall_1d9

    :goto_1ec
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    throw v0

    :catch_1f0
    new-instance v0, Landroidx/work/ListenableWorker$a$a;

    invoke-direct {v0}, Landroidx/work/ListenableWorker$a$a;-><init>()V

    return-object v0

    :cond_1f6
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Tracer settings are not initialized."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1fe
    :goto_1fe
    new-instance v0, Landroidx/work/ListenableWorker$a$a;

    invoke-direct {v0}, Landroidx/work/ListenableWorker$a$a;-><init>()V

    return-object v0
.end method
