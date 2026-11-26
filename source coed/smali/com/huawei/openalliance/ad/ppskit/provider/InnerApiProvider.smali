###### Class com.huawei.openalliance.ad.ppskit.provider.InnerApiProvider (com.huawei.openalliance.ad.ppskit.provider.InnerApiProvider)
.class public Lcom/huawei/openalliance/ad/ppskit/provider/InnerApiProvider;
.super Lcom/huawei/openalliance/ad/ppskit/provider/BaseContentProvider;


# static fields
.field private static final d:Ljava/lang/String; = "InnerApiProvider"

.field private static final e:I = 0x64

.field private static final f:[Ljava/lang/String;

.field private static final g:Ljava/lang/String; = ".pps.innerapiprovider"


# instance fields
.field protected c:Landroid/content/UriMatcher;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "code"

    const-string v1, "content"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/provider/InnerApiProvider;->f:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/provider/BaseContentProvider;-><init>()V

    new-instance v0, Landroid/content/UriMatcher;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Landroid/content/UriMatcher;-><init>(I)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/provider/InnerApiProvider;->c:Landroid/content/UriMatcher;

    return-void
.end method

.method private a(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    .registers 14

    const-string v0, ":"

    const-string v1, " "

    const-string v2, "call "

    const-string v3, "call api: "

    const-string v4, "InnerApiProvider"

    if-eqz p2, :cond_c2

    array-length v5, p2

    if-gtz v5, :cond_11

    goto/16 :goto_c2

    :cond_11
    const/4 v5, 0x0

    aget-object v6, p2, v5

    array-length v7, p2

    const/4 v8, 0x1

    if-le v7, v8, :cond_1b

    aget-object p2, p2, v8

    goto :goto_1d

    :cond_1b
    const-string p2, ""

    :goto_1d
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/bi;->a()Lcom/huawei/openalliance/ad/ppskit/bi;

    move-result-object v7

    invoke-virtual {v7, v6}, Lcom/huawei/openalliance/ad/ppskit/bi;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/fa;

    move-result-object v7

    const/4 v9, -0x1

    if-eqz v7, :cond_a4

    :try_start_28
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p2, "sdk_version"

    invoke-virtual {v3, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v10, "content"

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-interface {v7, v10, p1, p2, v3}, Lcom/huawei/openalliance/ad/ppskit/fa;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_50
    .catch Ljava/lang/RuntimeException; {:try_start_28 .. :try_end_50} :catch_55
    .catchall {:try_start_28 .. :try_end_50} :catchall_53

    const/16 v9, 0xc8

    goto :goto_ac

    :catchall_53
    move-exception p1

    goto :goto_57

    :catch_55
    move-exception p1

    goto :goto_8d

    :goto_57
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    const-string v3, "call method : "

    invoke-virtual {v3, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {v4, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_6d
    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_ac

    :goto_8d
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    const-string v3, "call method RuntimeException: "

    invoke-virtual {v3, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {v4, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_6d

    :cond_a4
    const-string p1, "api for "

    const-string p2, " is not found"

    invoke-static {p1, v6, p2}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_ac
    new-instance p2, Landroid/database/MatrixCursor;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/provider/InnerApiProvider;->f:[Ljava/lang/String;

    invoke-direct {p2, v0}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v0, v1, v5

    aput-object p1, v1, v8

    invoke-virtual {p2, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    return-object p2

    :cond_c2
    :goto_c2
    const-string p1, "callApiCmd - empty args"

    invoke-static {v4, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public static a(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string p0, "com.huawei.hwid.pps.apiprovider"

    return-object p0

    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".pps.innerapiprovider"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/provider/a$b;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/provider/a$b;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public attachInfo(Landroid/content/Context;Landroid/content/pm/ProviderInfo;)V
    .registers 3

    invoke-super {p0, p1, p2}, Landroid/content/ContentProvider;->attachInfo(Landroid/content/Context;Landroid/content/pm/ProviderInfo;)V

    iget-object p1, p2, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/provider/BaseContentProvider;->b:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/provider/BaseContentProvider;->b()V

    return-void
.end method

.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 4

    const/4 p1, 0x0

    return p1
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .registers 3

    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()Z
    .registers 6

    const-string v0, "InnerApiProvider"

    :try_start_2
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/provider/InnerApiProvider;->c:Landroid/content/UriMatcher;

    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/provider/InnerApiProvider;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "/pps/api/call"

    const/16 v4, 0x64

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_13
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_13} :catch_16
    .catchall {:try_start_2 .. :try_end_13} :catchall_14

    goto :goto_23

    :catchall_14
    move-exception v1

    goto :goto_18

    :catch_16
    move-exception v1

    goto :goto_1e

    :goto_18
    const-string v2, "onCreate ex: "

    invoke-static {v2, v0, v1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_23

    :goto_1e
    const-string v2, "onCreate "

    invoke-static {v1, v2, v0}, Landroidx/appcompat/view/menu/r;->h(Ljava/lang/RuntimeException;Ljava/lang/String;Ljava/lang/String;)V

    :goto_23
    const/4 v0, 0x1

    return v0
.end method

.method public openFile(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;
    .registers 3

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/provider/BaseContentProvider;->a:Lcom/huawei/openalliance/ad/ppskit/provider/a;

    if-nez p2, :cond_7

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/provider/BaseContentProvider;->a()V

    :cond_7
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/provider/BaseContentProvider;->a:Lcom/huawei/openalliance/ad/ppskit/provider/a;

    if-nez p2, :cond_d

    const/4 p1, 0x0

    return-object p1

    :cond_d
    invoke-interface {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/provider/a;->a(Landroid/net/Uri;)Ljava/io/File;

    move-result-object p1

    const/high16 p2, 0x10000000

    invoke-static {p1, p2}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    return-object p1
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .registers 9

    const-string p2, "InnerApiProvider"

    :try_start_2
    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p3

    iget-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/provider/InnerApiProvider;->c:Landroid/content/UriMatcher;

    invoke-virtual {p5, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result p1

    const-string p5, "QUERY code: %s caller: "

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/4 v0, 0x1

    aput-object p3, v1, v0

    invoke-static {p2, p5, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/16 p5, 0x64

    if-ne p1, p5, :cond_3a

    invoke-direct {p0, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/provider/InnerApiProvider;->a(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_2a
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2a} :catch_2d
    .catchall {:try_start_2 .. :try_end_2a} :catchall_2b

    return-object p1

    :catchall_2b
    move-exception p1

    goto :goto_2f

    :catch_2d
    move-exception p1

    goto :goto_35

    :goto_2f
    const-string p3, "query ex: "

    invoke-static {p3, p2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3a

    :goto_35
    const-string p3, "query "

    invoke-static {p1, p3, p2}, Landroidx/appcompat/view/menu/r;->h(Ljava/lang/RuntimeException;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3a
    :goto_3a
    const/4 p1, 0x0

    return-object p1
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 5

    const/4 p1, 0x0

    return p1
.end method
