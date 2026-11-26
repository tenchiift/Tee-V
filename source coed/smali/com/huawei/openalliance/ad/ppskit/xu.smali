###### Class com.huawei.openalliance.ad.ppskit.xu (com.huawei.openalliance.ad.ppskit.xu)
.class public Lcom/huawei/openalliance/ad/ppskit/xu;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/lang/String; = "pps_oaid_c"

.field private static final b:Ljava/lang/String; = "OaidProviderUtil"

.field private static final c:Ljava/lang/String; = "content"

.field private static final d:Ljava/lang/String; = "com.huawei.hwid.pps.apiprovider"

.field private static final e:Ljava/lang/String; = "/oaid/query"

.field private static final f:Ljava/lang/String; = "/oaid_scp/get"

.field private static final g:Landroid/net/Uri;

.field private static final h:Landroid/net/Uri;

.field private static final i:Ljava/lang/String; = "00000000-0000-0000-0000-000000000000"

.field private static final j:Ljava/lang/String; = "oaid"

.field private static final k:Ljava/lang/String; = "limit_track"

.field private static final l:Ljava/lang/String; = "op_wk"


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Landroid/net/Uri$Builder;

    invoke-direct {v0}, Landroid/net/Uri$Builder;-><init>()V

    const-string v1, "content"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v2, "com.huawei.hwid.pps.apiprovider"

    invoke-virtual {v0, v2}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v3, "/oaid/query"

    invoke-virtual {v0, v3}, Landroid/net/Uri$Builder;->path(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/xu;->g:Landroid/net/Uri;

    new-instance v0, Landroid/net/Uri$Builder;

    invoke-direct {v0}, Landroid/net/Uri$Builder;-><init>()V

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "/oaid_scp/get"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->path(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/xu;->h:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;)Landroid/util/Pair;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    const-string v0, "00000000-0000-0000-0000-000000000000"

    if-eqz p0, :cond_7f

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/xu;->g:Landroid/net/Uri;

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/xu;->a(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v2

    if-nez v2, :cond_d

    goto :goto_7f

    :cond_d
    const/4 v2, 0x1

    :try_start_e
    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;Landroid/net/Uri;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_59

    if-eqz p0, :cond_4e

    :try_start_14
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-nez v1, :cond_1b

    goto :goto_4e

    :cond_1b
    const-string v1, "oaid"

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    const-string v3, "limit_track"

    invoke-interface {p0, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->d(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_33

    const/4 v3, 0x1

    goto :goto_3f

    :cond_33
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    :goto_3f
    new-instance v4, Landroid/util/Pair;

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-direct {v4, v1, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_48
    .catchall {:try_start_14 .. :try_end_48} :catchall_4c

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-object v4

    :catchall_4c
    move-exception v1

    goto :goto_5b

    :cond_4e
    :goto_4e
    :try_start_4e
    new-instance v1, Landroid/util/Pair;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-direct {v1, v0, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_55
    .catchall {:try_start_4e .. :try_end_55} :catchall_4c

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-object v1

    :catchall_59
    move-exception v1

    const/4 p0, 0x0

    :goto_5b
    :try_start_5b
    const-string v3, "OaidProviderUtil"

    const-string v4, "query oaid via provider ex: %s"

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v1, v2, v5

    invoke-static {v3, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_6f
    .catchall {:try_start_5b .. :try_end_6f} :catchall_7a

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    new-instance p0, Landroid/util/Pair;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-direct {p0, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    :catchall_7a
    move-exception v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    throw v0

    :cond_7f
    :goto_7f
    new-instance p0, Landroid/util/Pair;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-direct {p0, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)Landroid/util/Pair;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_50

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/xu;->h:Landroid/net/Uri;

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/xu;->a(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v1

    if-nez v1, :cond_c

    goto :goto_50

    :cond_c
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_13

    return-object v0

    :cond_13
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->g()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/xu$1;

    invoke-direct {v3, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/xu$1;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    const-string v1, "OaidProviderUtil"

    if-eqz p0, :cond_31

    const-string p0, "scp is empty"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_31
    invoke-static {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_41

    const-string p0, "decrypt oaid failed."

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_41
    const-string p1, "00000000-0000-0000-0000-000000000000"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    new-instance v0, Landroid/util/Pair;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_50
    :goto_50
    return-object v0
.end method

.method public static a(Landroid/content/Context;Landroid/net/Uri;)Z
    .registers 5

    const/4 v0, 0x0

    if-eqz p0, :cond_1b

    if-nez p1, :cond_6

    goto :goto_1b

    :cond_6
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->a(Landroid/content/Context;)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_1b

    const v2, 0x1d0d094

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-le v2, v1, :cond_16

    goto :goto_1b

    :cond_16
    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result p0

    return p0

    :cond_1b
    :goto_1b
    return v0
.end method

.method public static b(Landroid/content/Context;)Z
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/xu;->g:Landroid/net/Uri;

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/xu;->a(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result p0

    return p0
.end method

.method public static synthetic c(Landroid/content/Context;)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/xu;->d(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static d(Landroid/content/Context;)Ljava/lang/String;
    .registers 8

    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    :cond_5
    const/4 v1, 0x0

    :try_start_6
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v2

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "oaidKey"

    invoke-interface {v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/kl;->z(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/xu;->h:Landroid/net/Uri;

    invoke-static {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;Landroid/net/Uri;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_19
    .catchall {:try_start_6 .. :try_end_19} :catchall_36

    if-eqz p0, :cond_32

    :try_start_1b
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-nez v2, :cond_22

    goto :goto_32

    :cond_22
    const-string v1, "op_wk"

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_2c
    .catchall {:try_start_1b .. :try_end_2c} :catchall_30

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-object v0

    :catchall_30
    move-exception v1

    goto :goto_3a

    :cond_32
    :goto_32
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-object v1

    :catchall_36
    move-exception p0

    move-object v6, v1

    move-object v1, p0

    move-object p0, v6

    :goto_3a
    :try_start_3a
    const-string v2, "OaidProviderUtil"

    const-string v3, "get remote key ex: %s"

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v1, v4, v5

    invoke-static {v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_4f
    .catchall {:try_start_3a .. :try_end_4f} :catchall_53

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-object v0

    :catchall_53
    move-exception v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    throw v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.xu.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.xu$1)
.class final Lcom/huawei/openalliance/ad/ppskit/xu$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xu$1;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/xu$1;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xu$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/xu$1;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "oaidKey"

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/kl;->A(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    const-string v1, "OaidProviderUtil"

    if-eqz v0, :cond_1c

    const-string v0, "within oaid key time interval."

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xu$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/xu;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v2

    if-eqz v2, :cond_37

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    const-string v2, "async get remote key: %s"

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_37
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/xu$1;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->h(Ljava/lang/String;)V

    return-void
.end method
