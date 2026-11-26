###### Class nf.c (nf.c)
.class public final synthetic Lnf/c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# virtual methods
.method public final uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 8

    :goto_0
    instance-of p1, p2, Ljava/lang/OutOfMemoryError;

    if-eqz p1, :cond_bc

    sget-object p1, Lnf/d;->a:Lnf/d;

    sget-boolean p1, Lze/i;->b:Z

    if-eqz p1, :cond_d

    sget-object p1, Ltf/c;->a:Ltf/c;

    return-void

    :cond_d
    sget-object p1, Lnf/d;->c:Landroid/content/Context;

    if-nez p1, :cond_14

    sget-object p1, Ltf/c;->a:Ltf/c;

    return-void

    :cond_14
    sget-object p2, Lnf/d;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result p2

    if-nez p2, :cond_20

    sget-object p1, Ltf/c;->a:Ltf/c;

    return-void

    :cond_20
    sget-object p2, Lze/i;->c:Lze/k;

    const/4 v0, 0x0

    if-eqz p2, :cond_26

    goto :goto_27

    :cond_26
    move-object p2, v0

    :goto_27
    iget-object p2, p2, Lze/k;->d:Ljava/lang/String;

    invoke-static {}, Ljf/a;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3a

    const-string v1, "tracer"

    goto :goto_54

    :cond_3a
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "tracer-"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v3, 0x3a

    const/16 v4, 0x2d

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_54
    new-instance v2, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p1

    invoke-direct {v2, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string p1, "dump-tmp.hprof"

    invoke-static {v2, p1}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    const-string v1, "dump-tmp-meta.json"

    invoke-static {v2, v1}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    :try_start_69
    invoke-static {v2}, Lgf/a;->b(Ljava/io/File;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/os/Debug;->dumpHprofData(Ljava/lang/String;)V

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "buildUuid"

    invoke-virtual {v3, v4, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "tag"

    invoke-virtual {v3, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Lnc/d;->D(Ljava/io/File;Ljava/lang/String;)V
    :try_end_89
    .catch Ljava/lang/Exception; {:try_start_69 .. :try_end_89} :catch_8a

    goto :goto_90

    :catch_8a
    invoke-static {p1}, Lnf/d;->a(Ljava/io/File;)V

    invoke-static {v1}, Lnf/d;->a(Ljava/io/File;)V

    :goto_90
    const-string p2, "dump.hprof"

    invoke-static {v2, p2}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    const-string v0, "dump-meta.json"

    invoke-static {v2, v0}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    :try_start_9c
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_a5

    invoke-static {p2}, Lgf/a;->a(Ljava/io/File;)V

    :cond_a5
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_ae

    invoke-static {v0}, Lgf/a;->a(Ljava/io/File;)V

    :cond_ae
    invoke-static {p1, p2}, Lgf/a;->c(Ljava/io/File;Ljava/io/File;)V

    invoke-static {v1, v0}, Lgf/a;->c(Ljava/io/File;Ljava/io/File;)V
    :try_end_b4
    .catch Ljava/lang/Exception; {:try_start_9c .. :try_end_b4} :catch_b5

    goto :goto_c8

    :catch_b5
    invoke-static {p2}, Lnf/d;->a(Ljava/io/File;)V

    invoke-static {v0}, Lnf/d;->a(Ljava/io/File;)V

    goto :goto_c8

    :cond_bc
    invoke-virtual {p2}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_c8

    if-ne p1, p2, :cond_c5

    goto :goto_c8

    :cond_c5
    move-object p2, p1

    goto/16 :goto_0

    :cond_c8
    :goto_c8
    return-void
.end method
