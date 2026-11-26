###### Class com.huawei.hms.framework.network.grs.g.f (com.huawei.hms.framework.network.grs.g.f)
.class public Lcom/huawei/hms/framework/network/grs/g/f;
.super Lcom/huawei/hms/framework/network/grs/g/a;

# interfaces
.implements Ljava/util/concurrent/Callable;


# static fields
.field private static final i:Ljava/lang/String; = "f"


# direct methods
.method public constructor <init>(Ljava/lang/String;ILcom/huawei/hms/framework/network/grs/g/c;Landroid/content/Context;Ljava/lang/String;Lcom/huawei/hms/framework/network/grs/GrsBaseInfo;Lcom/huawei/hms/framework/network/grs/e/c;)V
    .registers 8

    invoke-direct/range {p0 .. p7}, Lcom/huawei/hms/framework/network/grs/g/a;-><init>(Ljava/lang/String;ILcom/huawei/hms/framework/network/grs/g/c;Landroid/content/Context;Ljava/lang/String;Lcom/huawei/hms/framework/network/grs/GrsBaseInfo;Lcom/huawei/hms/framework/network/grs/e/c;)V

    return-void
.end method


# virtual methods
.method public call()Lcom/huawei/hms/framework/network/grs/g/d;
    .registers 21

    move-object/from16 v1, p0

    const-string v2, "RequestCallableV2 disconnect HttpsURLConnection catch RuntimeException"

    const-string v3, "RequestCallableV2 disconnect HttpsURLConnection catch Throwable"

    sget-object v0, Lcom/huawei/hms/framework/network/grs/g/f;->i:Ljava/lang/String;

    const-string v4, "Post call execute"

    invoke-static {v0, v4}, Lcom/huawei/hms/framework/common/Logger;->i(Ljava/lang/String;Ljava/lang/Object;)V

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    :try_start_10
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_14} :catch_d3
    .catchall {:try_start_10 .. :try_end_14} :catchall_cd

    :try_start_14
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v1}, Lcom/huawei/hms/framework/network/grs/g/a;->c()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1}, Lcom/huawei/hms/framework/network/grs/g/a;->a()Landroid/content/Context;

    move-result-object v10

    invoke-virtual {v1}, Lcom/huawei/hms/framework/network/grs/g/a;->e()Ljava/lang/String;

    move-result-object v11

    invoke-static {v9, v10, v11}, Lcom/huawei/hms/framework/network/grs/h/f/a;->a(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)Ljavax/net/ssl/HttpsURLConnection;

    move-result-object v9
    :try_end_28
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_28} :catch_cf
    .catchall {:try_start_14 .. :try_end_28} :catchall_cd

    if-nez v9, :cond_4d

    :try_start_2a
    const-string v10, "create HttpsURLConnection instance by url return null."

    invoke-static {v0, v10}, Lcom/huawei/hms/framework/common/Logger;->w(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_2f
    .catch Ljava/io/IOException; {:try_start_2a .. :try_end_2f} :catch_45
    .catchall {:try_start_2a .. :try_end_2f} :catchall_41

    if-eqz v9, :cond_40

    :try_start_31
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_34
    .catch Ljava/lang/RuntimeException; {:try_start_31 .. :try_end_34} :catch_3b
    .catchall {:try_start_31 .. :try_end_34} :catchall_35

    return-object v6

    :catchall_35
    sget-object v0, Lcom/huawei/hms/framework/network/grs/g/f;->i:Ljava/lang/String;

    invoke-static {v0, v3}, Lcom/huawei/hms/framework/common/Logger;->w(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_40

    :catch_3b
    sget-object v0, Lcom/huawei/hms/framework/network/grs/g/f;->i:Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/huawei/hms/framework/common/Logger;->w(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_40
    :goto_40
    return-object v6

    :catchall_41
    move-exception v0

    move-object v6, v9

    goto/16 :goto_131

    :catch_45
    move-exception v0

    :goto_46
    move-wide/from16 v18, v7

    move-wide v6, v4

    move-wide/from16 v4, v18

    goto/16 :goto_d6

    :cond_4d
    :try_start_4d
    const-string v0, "Content-Type"

    const-string v10, "application/json; charset=UTF-8"

    invoke-virtual {v9, v0, v10}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "POST"

    invoke-virtual {v9, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-virtual {v9, v0}, Ljava/net/URLConnection;->setDoOutput(Z)V

    invoke-virtual {v9, v0}, Ljava/net/URLConnection;->setDoInput(Z)V

    invoke-virtual {v1}, Lcom/huawei/hms/framework/network/grs/g/a;->b()Lcom/huawei/hms/framework/network/grs/g/c;

    move-result-object v0
    :try_end_64
    .catch Ljava/io/IOException; {:try_start_4d .. :try_end_64} :catch_45
    .catchall {:try_start_4d .. :try_end_64} :catchall_41

    const-string v10, ""

    if-eqz v0, :cond_71

    :try_start_68
    invoke-virtual {v1}, Lcom/huawei/hms/framework/network/grs/g/a;->b()Lcom/huawei/hms/framework/network/grs/g/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/framework/network/grs/g/c;->a()Ljava/lang/String;

    move-result-object v0
    :try_end_70
    .catch Ljava/io/IOException; {:try_start_68 .. :try_end_70} :catch_45
    .catchall {:try_start_68 .. :try_end_70} :catchall_41

    goto :goto_72

    :cond_71
    move-object v0, v10

    :goto_72
    const-string v11, "If-None-Match"

    :try_start_74
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12
    :try_end_78
    .catch Ljava/io/IOException; {:try_start_74 .. :try_end_78} :catch_45
    .catchall {:try_start_74 .. :try_end_78} :catchall_41

    if-eqz v12, :cond_7c

    const-string v0, "&"

    :cond_7c
    :try_start_7c
    invoke-virtual {v9, v11, v0}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/net/URLConnection;->connect()V

    invoke-virtual {v1}, Lcom/huawei/hms/framework/network/grs/g/a;->f()Lcom/huawei/hms/framework/network/grs/e/c;

    move-result-object v0

    const-string v11, "services"

    invoke-virtual {v0, v11, v10}, Lcom/huawei/hms/framework/network/grs/e/c;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/huawei/hms/framework/network/grs/h/f/a;->a(Ljavax/net/ssl/HttpsURLConnection;Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v11
    :try_end_93
    .catch Ljava/io/IOException; {:try_start_7c .. :try_end_93} :catch_45
    .catchall {:try_start_7c .. :try_end_93} :catchall_41

    const/16 v0, 0xc8

    if-ne v11, v0, :cond_a9

    :try_start_97
    invoke-virtual {v9}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v6

    invoke-static {v6}, Lcom/huawei/hms/framework/common/IoUtils;->toByteArray(Ljava/io/InputStream;)[B

    move-result-object v0
    :try_end_9f
    .catchall {:try_start_97 .. :try_end_9f} :catchall_a4

    :try_start_9f
    invoke-static {v6}, Lcom/huawei/hms/framework/common/IoUtils;->closeSecure(Ljava/io/InputStream;)V

    move-object v6, v0

    goto :goto_a9

    :catchall_a4
    move-exception v0

    invoke-static {v6}, Lcom/huawei/hms/framework/common/IoUtils;->closeSecure(Ljava/io/InputStream;)V

    throw v0

    :cond_a9
    :goto_a9
    invoke-virtual {v9}, Ljava/net/URLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v12

    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v13

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16

    if-nez v6, :cond_bd

    const/4 v0, 0x0

    new-array v6, v0, [B

    :cond_bd
    new-instance v10, Lcom/huawei/hms/framework/network/grs/g/d;

    sub-long/2addr v13, v7

    move-wide v14, v13

    move-object v13, v6

    invoke-direct/range {v10 .. v15}, Lcom/huawei/hms/framework/network/grs/g/d;-><init>(ILjava/util/Map;[BJ)V

    iput-object v10, v1, Lcom/huawei/hms/framework/network/grs/g/a;->a:Lcom/huawei/hms/framework/network/grs/g/d;
    :try_end_c7
    .catch Ljava/io/IOException; {:try_start_9f .. :try_end_c7} :catch_45
    .catchall {:try_start_9f .. :try_end_c7} :catchall_41

    :try_start_c7
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_ca
    .catch Ljava/lang/RuntimeException; {:try_start_c7 .. :try_end_ca} :catch_fb
    .catchall {:try_start_c7 .. :try_end_ca} :catchall_f4

    :goto_ca
    move-wide/from16 v2, v16

    goto :goto_103

    :catchall_cd
    move-exception v0

    goto :goto_131

    :catch_cf
    move-exception v0

    move-object v9, v6

    goto/16 :goto_46

    :catch_d3
    move-exception v0

    move-object v9, v6

    move-wide v6, v4

    :goto_d6
    :try_start_d6
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16

    sget-object v8, Lcom/huawei/hms/framework/network/grs/g/f;->i:Ljava/lang/String;

    const-string v12, "RequestCallableV2 run task catch IOException"

    invoke-static {v8, v12, v0}, Lcom/huawei/hms/framework/common/Logger;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    new-instance v8, Lcom/huawei/hms/framework/network/grs/g/d;

    sub-long/2addr v10, v4

    invoke-direct {v8, v0, v10, v11}, Lcom/huawei/hms/framework/network/grs/g/d;-><init>(Ljava/lang/Exception;J)V

    iput-object v8, v1, Lcom/huawei/hms/framework/network/grs/g/a;->a:Lcom/huawei/hms/framework/network/grs/g/d;
    :try_end_ed
    .catchall {:try_start_d6 .. :try_end_ed} :catchall_41

    if-eqz v9, :cond_101

    :try_start_ef
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_f2
    .catch Ljava/lang/RuntimeException; {:try_start_ef .. :try_end_f2} :catch_fa
    .catchall {:try_start_ef .. :try_end_f2} :catchall_f3

    goto :goto_101

    :catchall_f3
    move-wide v4, v6

    :catchall_f4
    sget-object v0, Lcom/huawei/hms/framework/network/grs/g/f;->i:Ljava/lang/String;

    invoke-static {v0, v3}, Lcom/huawei/hms/framework/common/Logger;->w(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_ca

    :catch_fa
    move-wide v4, v6

    :catch_fb
    sget-object v0, Lcom/huawei/hms/framework/network/grs/g/f;->i:Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/huawei/hms/framework/common/Logger;->w(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_ca

    :cond_101
    :goto_101
    move-wide v4, v6

    goto :goto_ca

    :goto_103
    iget-object v0, v1, Lcom/huawei/hms/framework/network/grs/g/a;->a:Lcom/huawei/hms/framework/network/grs/g/d;

    invoke-virtual {v1}, Lcom/huawei/hms/framework/network/grs/g/a;->c()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/huawei/hms/framework/network/grs/g/d;->b(Ljava/lang/String;)V

    iget-object v0, v1, Lcom/huawei/hms/framework/network/grs/g/a;->a:Lcom/huawei/hms/framework/network/grs/g/d;

    invoke-virtual {v1}, Lcom/huawei/hms/framework/network/grs/g/a;->d()I

    move-result v6

    invoke-virtual {v0, v6}, Lcom/huawei/hms/framework/network/grs/g/d;->a(I)V

    iget-object v0, v1, Lcom/huawei/hms/framework/network/grs/g/a;->a:Lcom/huawei/hms/framework/network/grs/g/d;

    invoke-virtual {v0, v4, v5}, Lcom/huawei/hms/framework/network/grs/g/d;->b(J)V

    iget-object v0, v1, Lcom/huawei/hms/framework/network/grs/g/a;->a:Lcom/huawei/hms/framework/network/grs/g/d;

    invoke-virtual {v0, v2, v3}, Lcom/huawei/hms/framework/network/grs/g/d;->a(J)V

    invoke-virtual {v1}, Lcom/huawei/hms/framework/network/grs/g/a;->b()Lcom/huawei/hms/framework/network/grs/g/c;

    move-result-object v0

    if-eqz v0, :cond_12e

    invoke-virtual {v1}, Lcom/huawei/hms/framework/network/grs/g/a;->b()Lcom/huawei/hms/framework/network/grs/g/c;

    move-result-object v0

    iget-object v2, v1, Lcom/huawei/hms/framework/network/grs/g/a;->a:Lcom/huawei/hms/framework/network/grs/g/d;

    invoke-virtual {v0, v2}, Lcom/huawei/hms/framework/network/grs/g/c;->a(Lcom/huawei/hms/framework/network/grs/g/d;)V

    :cond_12e
    iget-object v0, v1, Lcom/huawei/hms/framework/network/grs/g/a;->a:Lcom/huawei/hms/framework/network/grs/g/d;

    return-object v0

    :goto_131
    if-eqz v6, :cond_142

    :try_start_133
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_136
    .catch Ljava/lang/RuntimeException; {:try_start_133 .. :try_end_136} :catch_13d
    .catchall {:try_start_133 .. :try_end_136} :catchall_137

    goto :goto_142

    :catchall_137
    sget-object v2, Lcom/huawei/hms/framework/network/grs/g/f;->i:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/huawei/hms/framework/common/Logger;->w(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_142

    :catch_13d
    sget-object v3, Lcom/huawei/hms/framework/network/grs/g/f;->i:Ljava/lang/String;

    invoke-static {v3, v2}, Lcom/huawei/hms/framework/common/Logger;->w(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_142
    :goto_142
    throw v0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/hms/framework/network/grs/g/f;->call()Lcom/huawei/hms/framework/network/grs/g/d;

    move-result-object v0

    return-object v0
.end method
