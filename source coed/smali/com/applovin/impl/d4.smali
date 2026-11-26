###### Class com.applovin.impl.d4 (com.applovin.impl.d4)
.class public Lcom/applovin/impl/d4;
.super Ljava/lang/Object;


# instance fields
.field private final a:Ljava/util/concurrent/PriorityBlockingQueue;

.field private final b:Lcom/applovin/impl/sdk/l;


# direct methods
.method public constructor <init>(Lcom/applovin/impl/sdk/l;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/PriorityBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/PriorityBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/applovin/impl/d4;->a:Ljava/util/concurrent/PriorityBlockingQueue;

    iput-object p1, p0, Lcom/applovin/impl/d4;->b:Lcom/applovin/impl/sdk/l;

    return-void
.end method


# virtual methods
.method public a()V
    .registers 6

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lcom/applovin/impl/d4;->b:Lcom/applovin/impl/sdk/l;

    sget-object v2, Lcom/applovin/impl/z4;->R:Lcom/applovin/impl/z4;

    invoke-virtual {v1, v2}, Lcom/applovin/impl/sdk/l;->a(Lcom/applovin/impl/z4;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ge v0, v1, :cond_21

    new-instance v1, Lcom/applovin/impl/d4$b;

    iget-object v2, p0, Lcom/applovin/impl/d4;->a:Ljava/util/concurrent/PriorityBlockingQueue;

    iget-object v3, p0, Lcom/applovin/impl/d4;->b:Lcom/applovin/impl/sdk/l;

    const/4 v4, 0x0

    invoke-direct {v1, v2, v0, v3, v4}, Lcom/applovin/impl/d4$b;-><init>(Ljava/util/concurrent/BlockingQueue;ILcom/applovin/impl/sdk/l;Lcom/applovin/impl/d4$a;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_21
    return-void
.end method

.method public a(Lcom/applovin/impl/d4$c;)V
    .registers 3

    if-eqz p1, :cond_8

    iget-object v0, p0, Lcom/applovin/impl/d4;->a:Ljava/util/concurrent/PriorityBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/PriorityBlockingQueue;->add(Ljava/lang/Object;)Z

    return-void

    :cond_8
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "No request specified"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.applovin.impl.d4.a (com.applovin.impl.d4$a)
.class abstract synthetic Lcom/applovin/impl/d4$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation

###### Class com.applovin.impl.d4.b (com.applovin.impl.d4$b)
.class Lcom/applovin/impl/d4$b;
.super Ljava/lang/Thread;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private final a:Ljava/util/concurrent/BlockingQueue;

.field private final b:Lcom/applovin/impl/sdk/l;


# direct methods
.method private constructor <init>(Ljava/util/concurrent/BlockingQueue;ILcom/applovin/impl/sdk/l;)V
    .registers 4

    const-string p2, "AppLovinSdk:network"

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_25

    if-eqz p3, :cond_1d

    iput-object p1, p0, Lcom/applovin/impl/d4$b;->a:Ljava/util/concurrent/BlockingQueue;

    iput-object p3, p0, Lcom/applovin/impl/d4$b;->b:Lcom/applovin/impl/sdk/l;

    sget-object p1, Lcom/applovin/impl/z4;->S:Lcom/applovin/impl/z4;

    invoke-virtual {p3, p1}, Lcom/applovin/impl/sdk/l;->a(Lcom/applovin/impl/z4;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/Thread;->setPriority(I)V

    return-void

    :cond_1d
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "No sdk specified"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_25
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "No request queue specified"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public synthetic constructor <init>(Ljava/util/concurrent/BlockingQueue;ILcom/applovin/impl/sdk/l;Lcom/applovin/impl/d4$a;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Lcom/applovin/impl/d4$b;-><init>(Ljava/util/concurrent/BlockingQueue;ILcom/applovin/impl/sdk/l;)V

    return-void
.end method

.method private a(Lcom/applovin/impl/d4$c;)Ljava/net/HttpURLConnection;
    .registers 5

    new-instance v0, Ljava/net/URL;

    invoke-static {p1}, Lcom/applovin/impl/d4$c;->b(Lcom/applovin/impl/d4$c;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    invoke-static {p1}, Lcom/applovin/impl/d4$c;->d(Lcom/applovin/impl/d4$c;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/applovin/impl/d4$c;->e(Lcom/applovin/impl/d4$c;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    invoke-static {p1}, Lcom/applovin/impl/d4$c;->e(Lcom/applovin/impl/d4$c;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/net/URLConnection;->setReadTimeout(I)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/net/URLConnection;->setDefaultUseCaches(Z)V

    invoke-virtual {v0, v1}, Ljava/net/URLConnection;->setAllowUserInteraction(Z)V

    invoke-virtual {v0, v1}, Ljava/net/URLConnection;->setUseCaches(Z)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    invoke-virtual {v0, v1}, Ljava/net/URLConnection;->setDoInput(Z)V

    invoke-static {p1}, Lcom/applovin/impl/d4$c;->f(Lcom/applovin/impl/d4$c;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_67

    invoke-static {p1}, Lcom/applovin/impl/d4$c;->f(Lcom/applovin/impl/d4$c;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_67

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4b

    :cond_67
    return-object v0
.end method

.method private a()V
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/d4$b;->a:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/applovin/impl/d4$c;

    invoke-direct {p0, v0}, Lcom/applovin/impl/d4$b;->b(Lcom/applovin/impl/d4$c;)V

    return-void
.end method

.method private static synthetic a(Lcom/applovin/impl/d4$c;Lcom/applovin/impl/d4$d;)V
    .registers 2

    invoke-static {p0}, Lcom/applovin/impl/d4$c;->g(Lcom/applovin/impl/d4$c;)Ls0/b;

    move-result-object p0

    invoke-interface {p0, p1}, Ls0/b;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method private b(Lcom/applovin/impl/d4$c;)V
    .registers 21

    move-object/from16 v1, p0

    const-string v2, "processRequest"

    const-string v3, "code"

    const-string v4, "url"

    const-string v5, "details"

    const-string v6, "NetworkCommunicationThread"

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    const/4 v9, 0x0

    :try_start_11
    invoke-direct/range {p0 .. p1}, Lcom/applovin/impl/d4$b;->a(Lcom/applovin/impl/d4$c;)Ljava/net/HttpURLConnection;

    move-result-object v11
    :try_end_15
    .catchall {:try_start_11 .. :try_end_15} :catchall_dc

    :try_start_15
    invoke-static/range {p1 .. p1}, Lcom/applovin/impl/d4$c;->a(Lcom/applovin/impl/d4$c;)[B

    move-result-object v0

    if-eqz v0, :cond_76

    invoke-static/range {p1 .. p1}, Lcom/applovin/impl/d4$c;->a(Lcom/applovin/impl/d4$c;)[B

    move-result-object v0

    array-length v0, v0

    if-lez v0, :cond_76

    const/4 v0, 0x1

    invoke-virtual {v11, v0}, Ljava/net/URLConnection;->setDoOutput(Z)V

    invoke-static/range {p1 .. p1}, Lcom/applovin/impl/d4$c;->a(Lcom/applovin/impl/d4$c;)[B

    move-result-object v0

    array-length v0, v0

    invoke-virtual {v11, v0}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V
    :try_end_2e
    .catchall {:try_start_15 .. :try_end_2e} :catchall_6e

    :try_start_2e
    invoke-virtual {v11}, Ljava/net/URLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v12
    :try_end_32
    .catchall {:try_start_2e .. :try_end_32} :catchall_3d

    :try_start_32
    invoke-static/range {p1 .. p1}, Lcom/applovin/impl/d4$c;->a(Lcom/applovin/impl/d4$c;)[B

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_39
    .catchall {:try_start_32 .. :try_end_39} :catchall_3f

    :try_start_39
    invoke-virtual {v12}, Ljava/io/OutputStream;->close()V
    :try_end_3c
    .catchall {:try_start_39 .. :try_end_3c} :catchall_3d

    goto :goto_76

    :catchall_3d
    move-exception v0

    goto :goto_4c

    :catchall_3f
    move-exception v0

    move-object v13, v0

    if-eqz v12, :cond_4b

    :try_start_43
    invoke-virtual {v12}, Ljava/io/OutputStream;->close()V
    :try_end_46
    .catchall {:try_start_43 .. :try_end_46} :catchall_47

    goto :goto_4b

    :catchall_47
    move-exception v0

    :try_start_48
    invoke-virtual {v13, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4b
    :goto_4b
    throw v13
    :try_end_4c
    .catchall {:try_start_48 .. :try_end_4c} :catchall_3d

    :goto_4c
    :try_start_4c
    new-instance v12, Ljava/util/HashMap;

    invoke-direct {v12}, Ljava/util/HashMap;-><init>()V

    const-string v13, "outputStream"

    invoke-static {v5, v13, v12}, Lcom/applovin/impl/sdk/utils/CollectionUtils;->putStringIfValid(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    invoke-static/range {p1 .. p1}, Lcom/applovin/impl/d4$c;->b(Lcom/applovin/impl/d4$c;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v4, v13, v12}, Lcom/applovin/impl/sdk/utils/CollectionUtils;->putStringIfValid(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    invoke-static {v9}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v13

    invoke-static {v3, v13, v12}, Lcom/applovin/impl/sdk/utils/CollectionUtils;->putStringIfValid(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    iget-object v13, v1, Lcom/applovin/impl/d4$b;->b:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v13}, Lcom/applovin/impl/sdk/l;->E()Lcom/applovin/impl/s1;

    move-result-object v13

    invoke-virtual {v13, v6, v2, v0, v12}, Lcom/applovin/impl/s1;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Ljava/util/Map;)V

    throw v0

    :catchall_6e
    move-exception v0

    move-wide v8, v7

    move-object v12, v11

    const/4 v11, 0x0

    :goto_72
    const/4 v15, 0x0

    :goto_73
    move-object v7, v0

    goto/16 :goto_e1

    :cond_76
    :goto_76
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v9
    :try_end_7e
    .catchall {:try_start_4c .. :try_end_7e} :catchall_6e

    :try_start_7e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12
    :try_end_82
    .catchall {:try_start_7e .. :try_end_82} :catchall_d8

    if-lez v9, :cond_d3

    :try_start_84
    invoke-virtual {v11}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v14
    :try_end_88
    .catchall {:try_start_84 .. :try_end_88} :catchall_a8

    :try_start_88
    iget-object v0, v1, Lcom/applovin/impl/d4$b;->b:Lcom/applovin/impl/sdk/l;

    invoke-static {v14, v0}, Lcom/applovin/impl/s0;->a(Ljava/io/InputStream;Lcom/applovin/impl/sdk/l;)[B

    move-result-object v15
    :try_end_8e
    .catchall {:try_start_88 .. :try_end_8e} :catchall_9b

    if-eqz v14, :cond_96

    :try_start_90
    invoke-virtual {v14}, Ljava/io/InputStream;->close()V
    :try_end_93
    .catchall {:try_start_90 .. :try_end_93} :catchall_94

    goto :goto_96

    :catchall_94
    move-exception v0

    goto :goto_ac

    :cond_96
    :goto_96
    move-object v10, v15

    const/4 v0, 0x0

    const/4 v2, 0x0

    goto/16 :goto_17d

    :catchall_9b
    move-exception v0

    move-object v12, v0

    if-eqz v14, :cond_ab

    :try_start_9f
    invoke-virtual {v14}, Ljava/io/InputStream;->close()V
    :try_end_a2
    .catchall {:try_start_9f .. :try_end_a2} :catchall_a3

    goto :goto_ab

    :catchall_a3
    move-exception v0

    :try_start_a4
    invoke-virtual {v12, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_ab

    :catchall_a8
    move-exception v0

    const/4 v15, 0x0

    goto :goto_ac

    :cond_ab
    :goto_ab
    throw v12
    :try_end_ac
    .catchall {:try_start_a4 .. :try_end_ac} :catchall_a8

    :goto_ac
    :try_start_ac
    new-instance v12, Ljava/util/HashMap;

    invoke-direct {v12}, Ljava/util/HashMap;-><init>()V

    const-string v13, "responseDataInputStream"

    invoke-static {v5, v13, v12}, Lcom/applovin/impl/sdk/utils/CollectionUtils;->putStringIfValid(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    invoke-static/range {p1 .. p1}, Lcom/applovin/impl/d4$c;->b(Lcom/applovin/impl/d4$c;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v4, v13, v12}, Lcom/applovin/impl/sdk/utils/CollectionUtils;->putStringIfValid(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    invoke-static {v9}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v13

    invoke-static {v3, v13, v12}, Lcom/applovin/impl/sdk/utils/CollectionUtils;->putStringIfValid(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    iget-object v13, v1, Lcom/applovin/impl/d4$b;->b:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v13}, Lcom/applovin/impl/sdk/l;->E()Lcom/applovin/impl/s1;

    move-result-object v13

    invoke-virtual {v13, v6, v2, v0, v12}, Lcom/applovin/impl/s1;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Ljava/util/Map;)V

    throw v0
    :try_end_ce
    .catchall {:try_start_ac .. :try_end_ce} :catchall_ce

    :catchall_ce
    move-exception v0

    move-object v12, v11

    :goto_d0
    move v11, v9

    move-wide v8, v7

    goto :goto_73

    :cond_d3
    const/4 v0, 0x0

    const/4 v2, 0x0

    const/4 v10, 0x0

    goto/16 :goto_17d

    :catchall_d8
    move-exception v0

    move-object v12, v11

    const/4 v15, 0x0

    goto :goto_d0

    :catchall_dc
    move-exception v0

    move-wide v8, v7

    const/4 v11, 0x0

    const/4 v12, 0x0

    goto :goto_72

    :goto_e1
    :try_start_e1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v13

    iget-object v0, v1, Lcom/applovin/impl/d4$b;->b:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v0}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    move-result-object v0

    invoke-virtual {v0, v6, v7}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v0, v1, Lcom/applovin/impl/d4$b;->b:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v0}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v0

    if-eqz v0, :cond_108

    iget-object v0, v1, Lcom/applovin/impl/d4$b;->b:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v0}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    move-result-object v0

    const-string v10, "Failed to make HTTP request"

    invoke-virtual {v0, v6, v10, v7}, Lcom/applovin/impl/sdk/p;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_104
    .catchall {:try_start_e1 .. :try_end_104} :catchall_105

    goto :goto_108

    :catchall_105
    move-exception v0

    goto/16 :goto_1af

    :cond_108
    :goto_108
    if-eqz v12, :cond_173

    :try_start_10a
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v10
    :try_end_10e
    .catchall {:try_start_10a .. :try_end_10e} :catchall_13c

    :try_start_10e
    iget-object v0, v1, Lcom/applovin/impl/d4$b;->b:Lcom/applovin/impl/sdk/l;

    invoke-static {v10, v0}, Lcom/applovin/impl/s0;->a(Ljava/io/InputStream;Lcom/applovin/impl/sdk/l;)[B

    move-result-object v16
    :try_end_114
    .catchall {:try_start_10e .. :try_end_114} :catchall_129

    if-eqz v10, :cond_120

    :try_start_116
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_119
    .catchall {:try_start_116 .. :try_end_119} :catchall_11a

    goto :goto_120

    :catchall_11a
    move-exception v0

    move-wide/from16 v17, v8

    move-object/from16 v10, v16

    goto :goto_140

    :cond_120
    :goto_120
    move-object v2, v7

    move-wide v7, v8

    move v9, v11

    move-object v11, v12

    move-wide v12, v13

    move-object v10, v15

    move-object/from16 v0, v16

    goto :goto_17d

    :catchall_129
    move-exception v0

    move-wide/from16 v17, v8

    move-object v8, v0

    if-eqz v10, :cond_13b

    :try_start_12f
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_132
    .catchall {:try_start_12f .. :try_end_132} :catchall_133

    goto :goto_13b

    :catchall_133
    move-exception v0

    :try_start_134
    invoke-virtual {v8, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_13b

    :catchall_138
    move-exception v0

    :goto_139
    const/4 v10, 0x0

    goto :goto_140

    :cond_13b
    :goto_13b
    throw v8
    :try_end_13c
    .catchall {:try_start_134 .. :try_end_13c} :catchall_138

    :catchall_13c
    move-exception v0

    move-wide/from16 v17, v8

    goto :goto_139

    :goto_140
    :try_start_140
    iget-object v8, v1, Lcom/applovin/impl/d4$b;->b:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v8}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    move-result-object v8

    invoke-virtual {v8, v6, v7}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/Throwable;)V

    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    const-string v9, "responseErrorDataInputStream"

    invoke-static {v5, v9, v8}, Lcom/applovin/impl/sdk/utils/CollectionUtils;->putStringIfValid(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    invoke-static/range {p1 .. p1}, Lcom/applovin/impl/d4$c;->b(Lcom/applovin/impl/d4$c;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5, v8}, Lcom/applovin/impl/sdk/utils/CollectionUtils;->putStringIfValid(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    invoke-static {v11}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v8}, Lcom/applovin/impl/sdk/utils/CollectionUtils;->putStringIfValid(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    iget-object v3, v1, Lcom/applovin/impl/d4$b;->b:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v3}, Lcom/applovin/impl/sdk/l;->E()Lcom/applovin/impl/s1;

    move-result-object v3

    invoke-virtual {v3, v6, v2, v0, v8}, Lcom/applovin/impl/s1;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Ljava/util/Map;)V
    :try_end_16a
    .catchall {:try_start_140 .. :try_end_16a} :catchall_105

    move-object v2, v7

    move-object v0, v10

    move v9, v11

    move-object v11, v12

    move-wide v12, v13

    move-object v10, v15

    move-wide/from16 v7, v17

    goto :goto_17d

    :cond_173
    move-wide/from16 v17, v8

    move-object v2, v7

    move v9, v11

    move-object v11, v12

    move-wide v12, v13

    move-object v10, v15

    move-wide/from16 v7, v17

    const/4 v0, 0x0

    :goto_17d
    iget-object v3, v1, Lcom/applovin/impl/d4$b;->b:Lcom/applovin/impl/sdk/l;

    invoke-static {v11, v3}, Lcom/applovin/impl/q7;->a(Ljava/net/HttpURLConnection;Lcom/applovin/impl/sdk/l;)V

    invoke-static {}, Lcom/applovin/impl/d4$d;->a()Lcom/applovin/impl/d4$d$a;

    move-result-object v3

    invoke-virtual {v3, v9}, Lcom/applovin/impl/d4$d$a;->a(I)Lcom/applovin/impl/d4$d$a;

    move-result-object v3

    invoke-virtual {v3, v10}, Lcom/applovin/impl/d4$d$a;->a([B)Lcom/applovin/impl/d4$d$a;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/applovin/impl/d4$d$a;->b([B)Lcom/applovin/impl/d4$d$a;

    move-result-object v0

    sub-long/2addr v12, v7

    invoke-virtual {v0, v12, v13}, Lcom/applovin/impl/d4$d$a;->a(J)Lcom/applovin/impl/d4$d$a;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/applovin/impl/d4$d$a;->a(Ljava/lang/Throwable;)Lcom/applovin/impl/d4$d$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/impl/d4$d$a;->a()Lcom/applovin/impl/d4$d;

    move-result-object v0

    invoke-static/range {p1 .. p1}, Lcom/applovin/impl/d4$c;->c(Lcom/applovin/impl/d4$c;)Ljava/util/concurrent/Executor;

    move-result-object v2

    new-instance v3, Lcom/applovin/impl/z8;

    const/4 v4, 0x0

    move-object/from16 v5, p1

    invoke-direct {v3, v4, v5, v0}, Lcom/applovin/impl/z8;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    :goto_1af
    iget-object v2, v1, Lcom/applovin/impl/d4$b;->b:Lcom/applovin/impl/sdk/l;

    invoke-static {v12, v2}, Lcom/applovin/impl/q7;->a(Ljava/net/HttpURLConnection;Lcom/applovin/impl/sdk/l;)V

    throw v0
.end method

.method public static synthetic b(Lcom/applovin/impl/d4$c;Lcom/applovin/impl/d4$d;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/applovin/impl/d4$b;->a(Lcom/applovin/impl/d4$c;Lcom/applovin/impl/d4$d;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    const/16 v0, 0xa

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    :goto_5
    :try_start_5
    invoke-direct {p0}, Lcom/applovin/impl/d4$b;->a()V
    :try_end_8
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_8} :catch_9

    goto :goto_5

    :catch_9
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    goto :goto_5
.end method

###### Class com.applovin.impl.d4.c (com.applovin.impl.d4$c)
.class public Lcom/applovin/impl/d4$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/applovin/impl/d4$c$a;
    }
.end annotation


# static fields
.field private static final i:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field private final a:Ljava/lang/String;

.field private final b:Ljava/lang/String;

.field private final c:Ljava/util/Map;

.field private final d:[B

.field private final e:I

.field private final f:Ls0/b;

.field private final g:Ljava/util/concurrent/Executor;

.field private final h:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v0, Lcom/applovin/impl/d4$c;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method private constructor <init>(Lcom/applovin/impl/d4$c$a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/applovin/impl/d4$c$a;->f(Lcom/applovin/impl/d4$c$a;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/applovin/impl/d4$c;->a:Ljava/lang/String;

    invoke-static {p1}, Lcom/applovin/impl/d4$c$a;->g(Lcom/applovin/impl/d4$c$a;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/applovin/impl/d4$c;->b:Ljava/lang/String;

    invoke-static {p1}, Lcom/applovin/impl/d4$c$a;->a(Lcom/applovin/impl/d4$c$a;)Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_1a

    invoke-static {p1}, Lcom/applovin/impl/d4$c$a;->a(Lcom/applovin/impl/d4$c$a;)Ljava/util/Map;

    move-result-object v0

    goto :goto_1c

    :cond_1a
    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    :goto_1c
    iput-object v0, p0, Lcom/applovin/impl/d4$c;->c:Ljava/util/Map;

    invoke-static {p1}, Lcom/applovin/impl/d4$c$a;->b(Lcom/applovin/impl/d4$c$a;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/applovin/impl/d4$c;->d:[B

    invoke-static {p1}, Lcom/applovin/impl/d4$c$a;->c(Lcom/applovin/impl/d4$c$a;)I

    move-result v0

    iput v0, p0, Lcom/applovin/impl/d4$c;->e:I

    invoke-static {p1}, Lcom/applovin/impl/d4$c$a;->d(Lcom/applovin/impl/d4$c$a;)Ls0/b;

    move-result-object v0

    iput-object v0, p0, Lcom/applovin/impl/d4$c;->f:Ls0/b;

    invoke-static {p1}, Lcom/applovin/impl/d4$c$a;->e(Lcom/applovin/impl/d4$c$a;)Ljava/util/concurrent/Executor;

    move-result-object p1

    iput-object p1, p0, Lcom/applovin/impl/d4$c;->g:Ljava/util/concurrent/Executor;

    sget-object p1, Lcom/applovin/impl/d4$c;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result p1

    iput p1, p0, Lcom/applovin/impl/d4$c;->h:I

    return-void
.end method

.method public synthetic constructor <init>(Lcom/applovin/impl/d4$c$a;Lcom/applovin/impl/d4$a;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/applovin/impl/d4$c;-><init>(Lcom/applovin/impl/d4$c$a;)V

    return-void
.end method

.method public static synthetic a(Lcom/applovin/impl/d4$c;)[B
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/d4$c;->d:[B

    return-object p0
.end method

.method public static synthetic b(Lcom/applovin/impl/d4$c;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/d4$c;->a:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic c(Lcom/applovin/impl/d4$c;)Ljava/util/concurrent/Executor;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/d4$c;->g:Ljava/util/concurrent/Executor;

    return-object p0
.end method

.method public static synthetic d(Lcom/applovin/impl/d4$c;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/d4$c;->b:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic e(Lcom/applovin/impl/d4$c;)I
    .registers 1

    iget p0, p0, Lcom/applovin/impl/d4$c;->e:I

    return p0
.end method

.method public static synthetic f(Lcom/applovin/impl/d4$c;)Ljava/util/Map;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/d4$c;->c:Ljava/util/Map;

    return-object p0
.end method

.method public static synthetic g(Lcom/applovin/impl/d4$c;)Ls0/b;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/d4$c;->f:Ls0/b;

    return-object p0
.end method


# virtual methods
.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    check-cast p1, Lcom/applovin/impl/d4$c;

    invoke-virtual {p0, p1}, Lcom/applovin/impl/d4$c;->h(Lcom/applovin/impl/d4$c;)I

    move-result p1

    return p1
.end method

.method public h(Lcom/applovin/impl/d4$c;)I
    .registers 3

    iget v0, p0, Lcom/applovin/impl/d4$c;->h:I

    iget p1, p1, Lcom/applovin/impl/d4$c;->h:I

    sub-int/2addr v0, p1

    return v0
.end method

###### Class com.applovin.impl.d4.c.a (com.applovin.impl.d4$c$a)
.class public Lcom/applovin/impl/d4$c$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Ljava/util/Map;

.field private d:[B

.field private e:I

.field private f:Ls0/b;

.field private g:Ljava/util/concurrent/Executor;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/applovin/impl/d4$c$a;->c:Ljava/util/Map;

    return-void
.end method

.method public static synthetic a(Lcom/applovin/impl/d4$c$a;)Ljava/util/Map;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/d4$c$a;->c:Ljava/util/Map;

    return-object p0
.end method

.method public static synthetic b(Lcom/applovin/impl/d4$c$a;)[B
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/d4$c$a;->d:[B

    return-object p0
.end method

.method public static synthetic c(Lcom/applovin/impl/d4$c$a;)I
    .registers 1

    iget p0, p0, Lcom/applovin/impl/d4$c$a;->e:I

    return p0
.end method

.method public static synthetic d(Lcom/applovin/impl/d4$c$a;)Ls0/b;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/d4$c$a;->f:Ls0/b;

    return-object p0
.end method

.method public static synthetic e(Lcom/applovin/impl/d4$c$a;)Ljava/util/concurrent/Executor;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/d4$c$a;->g:Ljava/util/concurrent/Executor;

    return-object p0
.end method

.method public static synthetic f(Lcom/applovin/impl/d4$c$a;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/d4$c$a;->a:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic g(Lcom/applovin/impl/d4$c$a;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/d4$c$a;->b:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public a(I)Lcom/applovin/impl/d4$c$a;
    .registers 2

    iput p1, p0, Lcom/applovin/impl/d4$c$a;->e:I

    return-object p0
.end method

.method public a(Ljava/lang/String;)Lcom/applovin/impl/d4$c$a;
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/d4$c$a;->a:Ljava/lang/String;

    return-object p0
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)Lcom/applovin/impl/d4$c$a;
    .registers 4

    iget-object v0, p0, Lcom/applovin/impl/d4$c$a;->c:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public a(Ljava/util/Map;)Lcom/applovin/impl/d4$c$a;
    .registers 2

    if-eqz p1, :cond_3

    goto :goto_8

    :cond_3
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    :goto_8
    iput-object p1, p0, Lcom/applovin/impl/d4$c$a;->c:Ljava/util/Map;

    return-object p0
.end method

.method public a(Ljava/util/concurrent/Executor;)Lcom/applovin/impl/d4$c$a;
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/d4$c$a;->g:Ljava/util/concurrent/Executor;

    return-object p0
.end method

.method public a(Ls0/b;)Lcom/applovin/impl/d4$c$a;
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/d4$c$a;->f:Ls0/b;

    return-object p0
.end method

.method public a([B)Lcom/applovin/impl/d4$c$a;
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/d4$c$a;->d:[B

    return-object p0
.end method

.method public a()Lcom/applovin/impl/d4$c;
    .registers 3

    new-instance v0, Lcom/applovin/impl/d4$c;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/applovin/impl/d4$c;-><init>(Lcom/applovin/impl/d4$c$a;Lcom/applovin/impl/d4$a;)V

    return-object v0
.end method

.method public b(Ljava/lang/String;)Lcom/applovin/impl/d4$c$a;
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/d4$c$a;->b:Ljava/lang/String;

    return-object p0
.end method

###### Class com.applovin.impl.d4.d (com.applovin.impl.d4$d)
.class public Lcom/applovin/impl/d4$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/applovin/impl/d4$d$a;
    }
.end annotation


# instance fields
.field private final a:I

.field private final b:[B

.field private final c:[B

.field private final d:J

.field private final e:Ljava/lang/Throwable;


# direct methods
.method private constructor <init>(Lcom/applovin/impl/d4$d$a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/applovin/impl/d4$d$a;->a(Lcom/applovin/impl/d4$d$a;)I

    move-result v0

    iput v0, p0, Lcom/applovin/impl/d4$d;->a:I

    invoke-static {p1}, Lcom/applovin/impl/d4$d$a;->b(Lcom/applovin/impl/d4$d$a;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/applovin/impl/d4$d;->b:[B

    invoke-static {p1}, Lcom/applovin/impl/d4$d$a;->c(Lcom/applovin/impl/d4$d$a;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/applovin/impl/d4$d;->c:[B

    invoke-static {p1}, Lcom/applovin/impl/d4$d$a;->d(Lcom/applovin/impl/d4$d$a;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/applovin/impl/d4$d;->d:J

    invoke-static {p1}, Lcom/applovin/impl/d4$d$a;->e(Lcom/applovin/impl/d4$d$a;)Ljava/lang/Throwable;

    move-result-object p1

    iput-object p1, p0, Lcom/applovin/impl/d4$d;->e:Ljava/lang/Throwable;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/applovin/impl/d4$d$a;Lcom/applovin/impl/d4$a;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/applovin/impl/d4$d;-><init>(Lcom/applovin/impl/d4$d$a;)V

    return-void
.end method

.method public static a()Lcom/applovin/impl/d4$d$a;
    .registers 1

    new-instance v0, Lcom/applovin/impl/d4$d$a;

    invoke-direct {v0}, Lcom/applovin/impl/d4$d$a;-><init>()V

    return-object v0
.end method


# virtual methods
.method public b()I
    .registers 2

    iget v0, p0, Lcom/applovin/impl/d4$d;->a:I

    return v0
.end method

.method public c()I
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/d4$d;->e:Ljava/lang/Throwable;

    if-nez v0, :cond_7

    iget v0, p0, Lcom/applovin/impl/d4$d;->a:I

    return v0

    :cond_7
    throw v0
.end method

.method public d()[B
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/d4$d;->e:Ljava/lang/Throwable;

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/applovin/impl/d4$d;->b:[B

    return-object v0

    :cond_7
    throw v0
.end method

.method public e()J
    .registers 3

    iget-wide v0, p0, Lcom/applovin/impl/d4$d;->d:J

    return-wide v0
.end method

.method public f()[B
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/d4$d;->c:[B

    return-object v0
.end method

###### Class com.applovin.impl.d4.d.a (com.applovin.impl.d4$d$a)
.class public Lcom/applovin/impl/d4$d$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:I

.field private b:[B

.field private c:[B

.field private d:J

.field private e:Ljava/lang/Throwable;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic a(Lcom/applovin/impl/d4$d$a;)I
    .registers 1

    iget p0, p0, Lcom/applovin/impl/d4$d$a;->a:I

    return p0
.end method

.method public static synthetic b(Lcom/applovin/impl/d4$d$a;)[B
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/d4$d$a;->b:[B

    return-object p0
.end method

.method public static synthetic c(Lcom/applovin/impl/d4$d$a;)[B
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/d4$d$a;->c:[B

    return-object p0
.end method

.method public static synthetic d(Lcom/applovin/impl/d4$d$a;)J
    .registers 3

    iget-wide v0, p0, Lcom/applovin/impl/d4$d$a;->d:J

    return-wide v0
.end method

.method public static synthetic e(Lcom/applovin/impl/d4$d$a;)Ljava/lang/Throwable;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/d4$d$a;->e:Ljava/lang/Throwable;

    return-object p0
.end method


# virtual methods
.method public a(I)Lcom/applovin/impl/d4$d$a;
    .registers 2

    iput p1, p0, Lcom/applovin/impl/d4$d$a;->a:I

    return-object p0
.end method

.method public a(J)Lcom/applovin/impl/d4$d$a;
    .registers 3

    iput-wide p1, p0, Lcom/applovin/impl/d4$d$a;->d:J

    return-object p0
.end method

.method public a(Ljava/lang/Throwable;)Lcom/applovin/impl/d4$d$a;
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/d4$d$a;->e:Ljava/lang/Throwable;

    return-object p0
.end method

.method public a([B)Lcom/applovin/impl/d4$d$a;
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/d4$d$a;->b:[B

    return-object p0
.end method

.method public a()Lcom/applovin/impl/d4$d;
    .registers 3

    new-instance v0, Lcom/applovin/impl/d4$d;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/applovin/impl/d4$d;-><init>(Lcom/applovin/impl/d4$d$a;Lcom/applovin/impl/d4$a;)V

    return-object v0
.end method

.method public b([B)Lcom/applovin/impl/d4$d$a;
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/d4$d$a;->c:[B

    return-object p0
.end method
