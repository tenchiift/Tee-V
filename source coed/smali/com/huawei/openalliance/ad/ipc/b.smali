###### Class com.huawei.openalliance.ad.ipc.b (com.huawei.openalliance.ad.ipc.b)
.class public Lcom/huawei/openalliance/ad/ipc/b;
.super Ljava/lang/Object;


# static fields
.field private static final B:Ljava/lang/String; = ".pps.apiprovider"

.field private static final C:Ljava/lang/String; = ".pps.innerapiprovider"

.field private static final Code:Ljava/lang/String; = "ApiCallManager"

.field private static final D:Landroid/net/Uri;

.field private static final F:Ljava/lang/String; = "/pps/api/call"

.field private static final I:[B

.field private static final S:Ljava/lang/String; = "com.huawei.hwid.pps.apiprovider"

.field private static V:Lcom/huawei/openalliance/ad/ipc/b; = null

.field private static final Z:Ljava/lang/String; = "content"


# instance fields
.field private volatile L:Landroid/net/Uri;

.field private a:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ipc/b;->I:[B

    new-instance v0, Landroid/net/Uri$Builder;

    invoke-direct {v0}, Landroid/net/Uri$Builder;-><init>()V

    const-string v1, "content"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "com.huawei.hwid.pps.apiprovider"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "/pps/api/call"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->path(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/huawei/openalliance/ad/ipc/b;->D:Landroid/net/Uri;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ipc/b;->a:Landroid/content/Context;

    return-void
.end method

.method private Code(Z)Landroid/net/Uri;
    .registers 4

    if-eqz p1, :cond_5

    sget-object p1, Lcom/huawei/openalliance/ad/ipc/b;->D:Landroid/net/Uri;

    return-object p1

    :cond_5
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ipc/b;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/ec;->t()I

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ads selection:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ApiCallManager"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ipc/b;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_32

    if-eqz p1, :cond_2f

    const/4 v0, 0x2

    if-ne p1, v0, :cond_32

    :cond_2f
    sget-object p1, Lcom/huawei/openalliance/ad/ipc/b;->D:Landroid/net/Uri;

    return-object p1

    :cond_32
    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->I()Z

    move-result p1

    if-eqz p1, :cond_71

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ipc/b;->L:Landroid/net/Uri;

    if-nez p1, :cond_6e

    new-instance p1, Landroid/net/Uri$Builder;

    invoke-direct {p1}, Landroid/net/Uri$Builder;-><init>()V

    const-string v0, "content"

    invoke-virtual {p1, v0}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ipc/b;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".pps.innerapiprovider"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p1

    const-string v0, "/pps/api/call"

    invoke-virtual {p1, v0}, Landroid/net/Uri$Builder;->path(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ipc/b;->L:Landroid/net/Uri;

    :cond_6e
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ipc/b;->L:Landroid/net/Uri;

    return-object p1

    :cond_71
    sget-object p1, Lcom/huawei/openalliance/ad/ipc/b;->D:Landroid/net/Uri;

    return-object p1
.end method

.method public static Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/b;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ipc/b;->I:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ipc/b;->V:Lcom/huawei/openalliance/ad/ipc/b;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ipc/b;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ipc/b;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ipc/b;->V:Lcom/huawei/openalliance/ad/ipc/b;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ipc/b;->V:Lcom/huawei/openalliance/ad/ipc/b;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method


# virtual methods
.method public Code(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)Lcom/huawei/openalliance/ad/ipc/CallResult;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Lcom/huawei/openalliance/ad/ipc/CallResult<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/huawei/openalliance/ad/ipc/b;->Code(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;Z)Lcom/huawei/openalliance/ad/ipc/CallResult;

    move-result-object p1

    return-object p1
.end method

.method public Code(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;Z)Lcom/huawei/openalliance/ad/ipc/CallResult;
    .registers 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;Z)",
            "Lcom/huawei/openalliance/ad/ipc/CallResult<",
            "TT;>;"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "content"

    const-string v3, "ApiCallManager"

    const-string v4, "callRemote "

    new-instance v5, Lcom/huawei/openalliance/ad/ipc/CallResult;

    invoke-direct {v5}, Lcom/huawei/openalliance/ad/ipc/CallResult;-><init>()V

    const/4 v6, 0x2

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v9, 0x1

    const/4 v10, -0x1

    const/4 v11, 0x0

    :try_start_15
    const-string v12, "call remote method: %s"

    new-array v13, v9, [Ljava/lang/Object;

    aput-object v2, v13, v8

    invoke-static {v3, v12, v13}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v12

    if-eqz v12, :cond_38

    const-string v12, "paramContent: %s"

    invoke-static/range {p2 .. p2}, Lcom/huawei/openalliance/ad/utils/bf;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    new-array v14, v9, [Ljava/lang/Object;

    aput-object v13, v14, v8

    invoke-static {v3, v12, v14}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_38

    :catchall_32
    move-exception v0

    goto/16 :goto_aa

    :catch_35
    move-exception v0

    goto/16 :goto_c6

    :cond_38
    :goto_38
    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    const-string v13, "sdk_version"

    const-string v14, "13.4.66.300"

    invoke-virtual {v12, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v13, p2

    invoke-virtual {v12, v0, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v13, v1, Lcom/huawei/openalliance/ad/ipc/b;->a:Landroid/content/Context;

    invoke-virtual {v13}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v14

    move/from16 v13, p4

    invoke-direct {v1, v13}, Lcom/huawei/openalliance/ad/ipc/b;->Code(Z)Landroid/net/Uri;

    move-result-object v15

    invoke-virtual {v12}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v12

    filled-new-array {v2, v12}, [Ljava/lang/String;

    move-result-object v18

    const/16 v19, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-virtual/range {v14 .. v19}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v11

    if-eqz v11, :cond_a6

    invoke-interface {v11}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v12

    if-eqz v12, :cond_a6

    const-string v12, "code"

    invoke-interface {v11, v12}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v12

    invoke-interface {v11, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v12

    invoke-virtual {v5, v12}, Lcom/huawei/openalliance/ad/ipc/CallResult;->setCode(I)V

    invoke-interface {v11, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v11, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v13, "call: %s code: %s result: %s"

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    new-array v15, v7, [Ljava/lang/Object;

    aput-object v2, v15, v8

    aput-object v14, v15, v9

    aput-object v0, v15, v6

    invoke-static {v3, v13, v15}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/16 v13, 0xc8

    if-ne v12, v13, :cond_a3

    move-object/from16 v12, p3

    invoke-static {v0, v12}, Lcom/huawei/openalliance/ad/ipc/i;->Code(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v5, v0}, Lcom/huawei/openalliance/ad/ipc/CallResult;->setData(Ljava/lang/Object;)V

    goto :goto_a6

    :cond_a3
    invoke-virtual {v5, v0}, Lcom/huawei/openalliance/ad/ipc/CallResult;->setMsg(Ljava/lang/String;)V
    :try_end_a6
    .catch Ljava/lang/IllegalArgumentException; {:try_start_15 .. :try_end_a6} :catch_35
    .catchall {:try_start_15 .. :try_end_a6} :catchall_32

    :cond_a6
    :goto_a6
    invoke-static {v11}, Lcom/huawei/openalliance/ad/utils/aw;->Code(Ljava/io/Closeable;)V

    goto :goto_d3

    :goto_aa
    :try_start_aa
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v4, v12}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v10}, Lcom/huawei/openalliance/ad/ipc/CallResult;->setCode(I)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    :goto_c0
    invoke-virtual {v5, v0}, Lcom/huawei/openalliance/ad/ipc/CallResult;->setMsg(Ljava/lang/String;)V

    goto :goto_a6

    :catchall_c4
    move-exception v0

    goto :goto_ed

    :goto_c6
    const-string v4, "callRemote IllegalArgumentException"

    invoke-static {v3, v4}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v10}, Lcom/huawei/openalliance/ad/ipc/CallResult;->setCode(I)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0
    :try_end_d2
    .catchall {:try_start_aa .. :try_end_d2} :catchall_c4

    goto :goto_c0

    :goto_d3
    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getMsg()Ljava/lang/String;

    move-result-object v4

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v2, v7, v8

    aput-object v0, v7, v9

    aput-object v4, v7, v6

    const-string v0, "call %s code: %s msg: %s"

    invoke-static {v3, v0, v7}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v5

    :goto_ed
    invoke-static {v11}, Lcom/huawei/openalliance/ad/utils/aw;->Code(Ljava/io/Closeable;)V

    throw v0
.end method
