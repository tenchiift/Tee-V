###### Class ru.ok.tracer.upload.SampleUploadWorker (ru.ok.tracer.upload.SampleUploadWorker)
.class public final Lru/ok/tracer/upload/SampleUploadWorker;
.super Landroidx/work/Worker;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroidx/work/WorkerParameters;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroidx/work/Worker;-><init>(Landroid/content/Context;Landroidx/work/WorkerParameters;)V

    return-void
.end method


# virtual methods
.method public final a()Landroidx/work/ListenableWorker$a;
    .registers 9

    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroidx/work/ListenableWorker;->getInputData()Landroidx/work/b;

    move-result-object v2

    const-string v3, "tracer_sample_file_path"

    invoke-virtual {v2, v3}, Landroidx/work/b;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_10} :catch_7f

    :try_start_10
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_25

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    sget-object v0, Ltf/c;->a:Ltf/c;

    new-instance v0, Landroidx/work/ListenableWorker$a$c;

    invoke-direct {v0}, Landroidx/work/ListenableWorker$a$c;-><init>()V

    return-object v0

    :goto_21
    move-object v0, v1

    goto :goto_80

    :catch_23
    nop

    goto :goto_21

    :cond_25
    invoke-virtual {p0}, Landroidx/work/ListenableWorker;->getInputData()Landroidx/work/b;

    move-result-object v2

    const-string v3, "tracer_sample_file_size"

    const-wide/16 v4, -0x1

    invoke-virtual {v2, v3, v4, v5}, Landroidx/work/b;->b(Ljava/lang/String;J)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const-wide/16 v5, 0x0

    cmp-long v7, v2, v5

    if-lez v7, :cond_3c

    move-object v0, v4

    :cond_3c
    invoke-virtual {p0}, Landroidx/work/ListenableWorker;->getInputData()Landroidx/work/b;

    move-result-object v2

    const-string v3, "tracer_sample_file_name"

    invoke-virtual {v2, v3}, Landroidx/work/b;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/work/ListenableWorker;->getInputData()Landroidx/work/b;

    move-result-object v3

    const-string v4, "tracer_version_code"

    invoke-virtual {v3, v4, v5, v6}, Landroidx/work/b;->b(Ljava/lang/String;J)J

    move-result-wide v3

    invoke-virtual {p0}, Landroidx/work/ListenableWorker;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    invoke-virtual {p0}, Landroidx/work/ListenableWorker;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcf/b;->c(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/pm/PackageInfo;

    move-result-object v5

    invoke-static {v5}, Lcf/a;->a(Landroid/content/pm/PackageInfo;)J

    move-result-wide v5

    cmp-long v7, v5, v3

    if-eqz v7, :cond_75

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    new-instance v0, Landroidx/work/ListenableWorker$a$c;

    invoke-direct {v0}, Landroidx/work/ListenableWorker$a$c;-><init>()V

    return-object v0

    :cond_75
    invoke-virtual {p0, v0, v2}, Lru/ok/tracer/upload/SampleUploadWorker;->c(Ljava/lang/Long;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_8b

    invoke-virtual {p0, v1, v0}, Lru/ok/tracer/upload/SampleUploadWorker;->d(Ljava/io/File;Ljava/lang/String;)V
    :try_end_7e
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_7e} :catch_23

    goto :goto_8b

    :catch_7f
    nop

    :goto_80
    if-eqz v0, :cond_8b

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_8b

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_8b
    :goto_8b
    new-instance v0, Landroidx/work/ListenableWorker$a$c;

    invoke-direct {v0}, Landroidx/work/ListenableWorker$a$c;-><init>()V

    return-object v0
.end method

.method public final c(Ljava/lang/Long;Ljava/lang/String;)Ljava/lang/String;
    .registers 12

    sget-object v0, Lze/i;->a:Lze/i;

    invoke-static {}, Lze/i;->a()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    sget-object p1, Ltf/c;->a:Ltf/c;

    return-object v1

    :cond_c
    new-instance v2, Lec/c;

    invoke-direct {v2}, Lec/c;-><init>()V

    invoke-virtual {p0}, Landroidx/work/ListenableWorker;->getInputData()Landroidx/work/b;

    move-result-object v3

    const-string v4, "tracer_custom_properties_keys"

    iget-object v3, v3, Landroidx/work/b;->a:Ljava/util/HashMap;

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, [Ljava/lang/String;

    if-eqz v4, :cond_24

    check-cast v3, [Ljava/lang/String;

    goto :goto_25

    :cond_24
    move-object v3, v1

    :goto_25
    const/4 v4, 0x0

    if-nez v3, :cond_2a

    new-array v3, v4, [Ljava/lang/String;

    :cond_2a
    array-length v5, v3

    const/4 v6, 0x0

    :goto_2c
    if-ge v6, v5, :cond_40

    aget-object v7, v3, v6

    invoke-virtual {p0}, Landroidx/work/ListenableWorker;->getInputData()Landroidx/work/b;

    move-result-object v8

    invoke-virtual {v8, v7}, Landroidx/work/b;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_3d

    invoke-virtual {v2, v7, v8}, Lec/c;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3d
    add-int/lit8 v6, v6, 0x1

    goto :goto_2c

    :cond_40
    invoke-virtual {v2}, Lec/c;->k()Lec/c;

    move-result-object v2

    sget-object v3, Lze/i;->a:Lze/i;

    sget-object v3, Lze/i;->e:Lqf/b;

    if-eqz v3, :cond_4b

    goto :goto_4c

    :cond_4b
    move-object v3, v1

    :goto_4c
    invoke-virtual {v3}, Lqf/b;->c()Lze/h;

    move-result-object v3

    invoke-virtual {v2}, Lec/c;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_57

    goto :goto_63

    :cond_57
    iget-object v5, v3, Lze/h;->m:Ljava/util/Map;

    invoke-static {v2, v5}, Ldc/b0;->i(Ljava/util/Map;Ljava/util/Map;)Ljava/util/LinkedHashMap;

    move-result-object v2

    const/16 v5, 0x2fff

    invoke-static {v3, v4, v2, v5}, Lze/h;->a(Lze/h;ZLjava/util/Map;I)Lze/h;

    move-result-object v3

    :goto_63
    invoke-static {v3}, Lcd/f;->t(Lze/h;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/work/ListenableWorker;->getInputData()Landroidx/work/b;

    move-result-object v3

    const-string v5, "tracer_feature_name"

    invoke-virtual {v3, v5}, Landroidx/work/b;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v6, "feature"

    invoke-virtual {v2, v6, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "sampleSize"

    invoke-virtual {v2, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "sampleFileName"

    invoke-virtual {v2, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {p0}, Landroidx/work/ListenableWorker;->getInputData()Landroidx/work/b;

    move-result-object p1

    const-string p2, "tracer_has_attr1"

    iget-object p1, p1, Landroidx/work/b;->a:Ljava/util/HashMap;

    invoke-virtual {p1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    instance-of p2, p1, Ljava/lang/Boolean;

    if-eqz p2, :cond_97

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    goto :goto_98

    :cond_97
    const/4 p1, 0x0

    :goto_98
    const-wide/16 v6, 0x0

    if-eqz p1, :cond_ab

    invoke-virtual {p0}, Landroidx/work/ListenableWorker;->getInputData()Landroidx/work/b;

    move-result-object p1

    const-string p2, "tracer_attr1"

    invoke-virtual {p1, p2, v6, v7}, Landroidx/work/b;->b(Ljava/lang/String;J)J

    move-result-wide p1

    const-string v3, "attr1"

    invoke-virtual {v2, v3, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_ab
    invoke-virtual {p0}, Landroidx/work/ListenableWorker;->getInputData()Landroidx/work/b;

    move-result-object p1

    const-string p2, "tracer_has_attr2"

    iget-object p1, p1, Landroidx/work/b;->a:Ljava/util/HashMap;

    invoke-virtual {p1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    instance-of p2, p1, Ljava/lang/Boolean;

    if-eqz p2, :cond_c1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    :cond_c1
    if-eqz v4, :cond_d2

    invoke-virtual {p0}, Landroidx/work/ListenableWorker;->getInputData()Landroidx/work/b;

    move-result-object p1

    const-string p2, "tracer_attr2"

    invoke-virtual {p1, p2, v6, v7}, Landroidx/work/b;->b(Ljava/lang/String;J)J

    move-result-wide p1

    const-string v3, "attr2"

    invoke-virtual {v2, v3, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_d2
    invoke-virtual {p0}, Landroidx/work/ListenableWorker;->getInputData()Landroidx/work/b;

    move-result-object p1

    const-string p2, "tracer_feature_tag"

    invoke-virtual {p1, p2}, Landroidx/work/b;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_eb

    invoke-virtual {p0}, Landroidx/work/ListenableWorker;->getInputData()Landroidx/work/b;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroidx/work/b;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v3, "tag"

    invoke-virtual {v2, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_eb
    invoke-static {}, Lze/i;->c()Ljava/util/Map;

    move-result-object p1

    sget-object v3, Lze/b;->a:Ljb/a;

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    instance-of v3, p1, Lze/a;

    if-eqz v3, :cond_fc

    check-cast p1, Lze/a;

    goto :goto_fd

    :cond_fc
    move-object p1, v1

    :goto_fd
    if-nez p1, :cond_107

    new-instance p1, Lze/a$a;

    invoke-direct {p1}, Lze/a$a;-><init>()V

    invoke-virtual {p1}, Lze/a$a;->a()Lze/a;

    :cond_107
    const-string p1, "https://sdk-api.apptracer.ru"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object p1

    const-string v3, "api/sample/initUpload"

    invoke-virtual {p1, v3}, Landroid/net/Uri$Builder;->appendEncodedPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p1

    const-string v3, "sampleToken"

    invoke-virtual {p1, v3, v0}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lff/h;

    const-string v3, "application/json; charset=utf-8"

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lff/i$a;->a(Ljava/lang/String;Ljava/lang/String;)Lff/a;

    move-result-object v3

    invoke-direct {v0, p1, v3}, Lff/h;-><init>(Ljava/lang/String;Lff/i;)V

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    sget-object p1, Lze/i;->h:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lff/b;

    invoke-interface {p1, v0}, Lff/b;->a(Lff/h;)Lff/j;

    move-result-object p1

    :try_start_13f
    iget-object v0, p1, Lff/j;->c:Lff/a;

    new-instance v2, Lorg/json/JSONObject;

    iget-object v0, v0, Lff/a;->b:[B

    new-instance v3, Ljava/lang/String;

    sget-object v4, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-direct {v3, v0, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroidx/work/ListenableWorker;->getInputData()Landroidx/work/b;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroidx/work/b;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/work/ListenableWorker;->getInputData()Landroidx/work/b;

    move-result-object v3

    invoke-virtual {v3, p2}, Landroidx/work/b;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, v0, p2}, Lsf/a;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    iget p2, p1, Lff/j;->a:I

    const/16 v0, 0xc8

    if-eq p2, v0, :cond_169

    return-object v1

    :cond_169
    const-string p2, "uploadToken"

    invoke-virtual {v2, p2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_16f
    .catchall {:try_start_13f .. :try_end_16f} :catchall_170

    return-object p1

    :catchall_170
    move-exception p2

    :try_start_171
    throw p2
    :try_end_172
    .catchall {:try_start_171 .. :try_end_172} :catchall_172

    :catchall_172
    move-exception v0

    invoke-static {p1, p2}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public final d(Ljava/io/File;Ljava/lang/String;)V
    .registers 10

    invoke-virtual {p0}, Landroidx/work/ListenableWorker;->getInputData()Landroidx/work/b;

    move-result-object v0

    iget-object v0, v0, Landroidx/work/b;->a:Ljava/util/HashMap;

    const-string v1, "tracer_feature_uze_gzip"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Ljava/lang/Boolean;

    if-eqz v1, :cond_17

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_18

    :cond_17
    const/4 v0, 0x1

    :goto_18
    if-eqz v0, :cond_7a

    invoke-virtual {p0}, Landroidx/work/ListenableWorker;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/work/ListenableWorker;->getId()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Ljf/a;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_37

    const-string v2, "tracer"

    goto :goto_51

    :cond_37
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "tracer-"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v4, 0x3a

    const/16 v5, 0x2d

    invoke-virtual {v2, v4, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_51
    new-instance v3, Ljava/io/File;

    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    invoke-direct {v3, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v3}, Lgf/a;->b(Ljava/io/File;)V

    const-string v0, ".tmp"

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    :try_start_67
    invoke-static {p1, v0}, Lag/h0;->u(Ljava/io/File;Ljava/io/File;)V
    :try_end_6a
    .catch Ljava/io/IOException; {:try_start_67 .. :try_end_6a} :catch_75

    invoke-virtual {p1}, Ljava/io/File;->length()J

    invoke-virtual {v0}, Ljava/io/File;->length()J

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-object p1, v0

    goto :goto_7d

    :catch_75
    move-exception p1

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    throw p1

    :cond_7a
    invoke-virtual {p1}, Ljava/io/File;->length()J

    :goto_7d
    sget-object v0, Lze/i;->a:Lze/i;

    invoke-static {}, Lze/i;->c()Ljava/util/Map;

    move-result-object v0

    sget-object v1, Lze/b;->a:Ljb/a;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lze/a;

    const/4 v2, 0x0

    if-eqz v1, :cond_91

    check-cast v0, Lze/a;

    goto :goto_92

    :cond_91
    move-object v0, v2

    :goto_92
    if-nez v0, :cond_9c

    new-instance v0, Lze/a$a;

    invoke-direct {v0}, Lze/a$a;-><init>()V

    invoke-virtual {v0}, Lze/a$a;->a()Lze/a;

    :cond_9c
    const-string v0, "https://sdk-api.apptracer.ru"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "api/sample/upload"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->appendEncodedPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "uploadToken"

    invoke-virtual {v0, v1, p2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Lff/e;

    invoke-direct {v0}, Lff/e;-><init>()V

    new-instance v1, Lff/c;

    invoke-direct {v1, p1}, Lff/c;-><init>(Ljava/io/File;)V

    const-string v3, "file"

    const-string v4, "sample"

    invoke-virtual {v0, v3, v4, v1}, Lff/e;->a(Ljava/lang/String;Ljava/lang/String;Lff/i;)V

    invoke-virtual {v0}, Lff/e;->c()Lff/d;

    move-result-object v0

    new-instance v1, Lff/h;

    invoke-direct {v1, p2, v0}, Lff/h;-><init>(Ljava/lang/String;Lff/i;)V

    :try_start_d0
    sget-object p2, Lze/i;->h:Lcc/n;

    invoke-virtual {p2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lff/b;

    invoke-interface {p2, v1}, Lff/b;->a(Lff/h;)Lff/j;

    move-result-object p2
    :try_end_dc
    .catch Ljava/lang/Exception; {:try_start_d0 .. :try_end_dc} :catch_14d
    .catchall {:try_start_d0 .. :try_end_dc} :catchall_148

    :try_start_dc
    iget v0, p2, Lff/j;->a:I

    iget-object v1, p2, Lff/j;->c:Lff/a;

    iget-object v3, p2, Lff/j;->b:Ljava/lang/String;

    iget-object v1, v1, Lff/a;->b:[B

    if-eqz v1, :cond_ed

    new-instance v2, Ljava/lang/String;

    sget-object v4, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-direct {v2, v1, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    :cond_ed
    invoke-virtual {p0}, Landroidx/work/ListenableWorker;->getInputData()Landroidx/work/b;

    move-result-object v1

    const-string v4, "tracer_feature_name"

    invoke-virtual {v1, v4}, Landroidx/work/b;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Landroidx/work/ListenableWorker;->getInputData()Landroidx/work/b;

    move-result-object v4

    const-string v5, "tracer_feature_tag"

    invoke-virtual {v4, v5}, Landroidx/work/b;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v2, :cond_106

    sget-object v1, Ltf/c;->a:Ltf/c;

    goto :goto_11c

    :cond_106
    const-string v5, "{"

    const/4 v6, 0x0

    invoke-static {v2, v5, v6}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5
    :try_end_10d
    .catchall {:try_start_dc .. :try_end_10d} :catchall_13a

    if-eqz v5, :cond_11a

    :try_start_10f
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_114
    .catch Lorg/json/JSONException; {:try_start_10f .. :try_end_114} :catch_118
    .catchall {:try_start_10f .. :try_end_114} :catchall_13a

    :try_start_114
    invoke-static {v5, v1, v4}, Lsf/a;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_11c

    :catch_118
    nop

    goto :goto_11c

    :cond_11a
    sget-object v1, Ltf/c;->a:Ltf/c;

    :goto_11c
    const/16 v1, 0xc8

    if-eq v0, v1, :cond_13c

    const-string v0, "Tracer"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " , "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_13e

    :catchall_13a
    move-exception v0

    goto :goto_142

    :cond_13c
    sget-object p2, Lcc/r;->a:Lcc/r;
    :try_end_13e
    .catchall {:try_start_114 .. :try_end_13e} :catchall_13a

    :goto_13e
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    return-void

    :goto_142
    :try_start_142
    throw v0
    :try_end_143
    .catchall {:try_start_142 .. :try_end_143} :catchall_143

    :catchall_143
    move-exception v1

    :try_start_144
    invoke-static {p2, v0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
    :try_end_148
    .catch Ljava/lang/Exception; {:try_start_144 .. :try_end_148} :catch_14d
    .catchall {:try_start_144 .. :try_end_148} :catchall_148

    :catchall_148
    move-exception p2

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    throw p2

    :catch_14d
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    return-void
.end method
