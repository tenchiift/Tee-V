###### Class com.huawei.openalliance.ad.ppskit.handlers.x (com.huawei.openalliance.ad.ppskit.handlers.x)
.class public Lcom/huawei/openalliance/ad/ppskit/handlers/x;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/ke;


# static fields
.field private static final a:Ljava/lang/String; = "KitSpHandler"

.field private static final b:Ljava/lang/String; = "HiAdSharedPreferences_Channels"

.field private static c:Lcom/huawei/openalliance/ad/ppskit/ke;

.field private static final d:[B


# instance fields
.field private final e:[B

.field private f:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/x;->d:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/x;->e:[B

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/handlers/q;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/q;-><init>(Landroid/content/Context;)V

    const-string v1, "HiAdSharedPreferences_Channels"

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/q;->a(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->f(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/x;->f:Landroid/content/Context;

    return-void
.end method

.method private a()Landroid/content/SharedPreferences;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/x;->f:Landroid/content/Context;

    const-string v1, "HiAdSharedPreferences_Channels"

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ke;
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/x;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ke;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/handlers/x;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/x;->b()V

    return-void
.end method

.method private static b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ke;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/x;->d:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/handlers/x;->c:Lcom/huawei/openalliance/ad/ppskit/ke;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/handlers/x;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/x;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/handlers/x;->c:Lcom/huawei/openalliance/ad/ppskit/ke;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/handlers/x;->c:Lcom/huawei/openalliance/ad/ppskit/ke;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method private b()V
    .registers 7

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/x;->a()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_52

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v1

    if-lez v1, :cond_52

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/x;->a()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_20
    :goto_20
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Class;

    const-class v5, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LocalChannelInfo;

    invoke-static {v3, v5, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LocalChannelInfo;

    if-eqz v3, :cond_45

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LocalChannelInfo;->l()Z

    move-result v3

    if-nez v3, :cond_20

    :cond_45
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_20

    :cond_4f
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_52
    return-void
.end method

.method private d(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LocalChannelInfo;
    .registers 10

    const-string v0, "KitSpHandler"

    const-string v1, "getInstallChannel, key:%s"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LocalChannelInfo;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LocalChannelInfo;-><init>()V

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const-wide/16 v4, -0x1

    if-eqz v1, :cond_22

    const/4 p1, 0x5

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LocalChannelInfo;->d(I)V

    invoke-virtual {v0, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LocalChannelInfo;->a(J)V

    return-object v0

    :cond_22
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/x;->e:[B

    monitor-enter v1

    :try_start_25
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/x;->f:Landroid/content/Context;

    const-string v6, "HiAdSharedPreferences_Channels"

    const/4 v7, 0x4

    invoke-virtual {v2, v6, v7}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const/4 v6, 0x0

    invoke-interface {v2, p1, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4b

    const-string p1, "KitSpHandler"

    const-string v2, "channel info do not exist"

    invoke-static {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x6

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LocalChannelInfo;->d(I)V

    invoke-virtual {v0, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LocalChannelInfo;->a(J)V

    monitor-exit v1

    return-object v0

    :catchall_49
    move-exception p1

    goto :goto_5a

    :cond_4b
    const-class v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LocalChannelInfo;

    new-array v2, v3, [Ljava/lang/Class;

    invoke-static {p1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LocalChannelInfo;

    invoke-virtual {p1, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LocalChannelInfo;->d(I)V

    monitor-exit v1

    return-object p1

    :goto_5a
    monitor-exit v1
    :try_end_5b
    .catchall {:try_start_25 .. :try_end_5b} :catchall_49

    throw p1
.end method


# virtual methods
.method public a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LocalChannelInfo;
    .registers 5

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/x;->d(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LocalChannelInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LocalChannelInfo;->i()I

    move-result v1

    if-nez v1, :cond_3f

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LocalChannelInfo;->l()Z

    move-result v1

    if-eqz v1, :cond_34

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LocalChannelInfo;->h()I

    move-result v1

    const/16 v2, 0x65

    if-ge v1, v2, :cond_2d

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LocalChannelInfo;->g()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2d

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LocalChannelInfo;->b(Ljava/lang/String;)V

    :cond_2d
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LocalChannelInfo;->k()V

    invoke-virtual {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/x;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LocalChannelInfo;)Z

    goto :goto_3f

    :cond_34
    const/4 p1, 0x7

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LocalChannelInfo;->d(I)V

    const-string p1, "KitSpHandler"

    const-string v1, "channel info is invalid or sign error"

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3f
    :goto_3f
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/handlers/x$1;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/x$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/handlers/x;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-object v0
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LocalChannelInfo;)Z
    .registers 8

    const-string v0, "KitSpHandler"

    const-string v1, "saveInstallChannel, key:%s"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-static {v0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3e

    if-nez p2, :cond_16

    goto :goto_3e

    :cond_16
    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_28

    const-string p1, "KitSpHandler"

    const-string p2, "channel info is null"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v4

    :cond_28
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/x;->e:[B

    monitor-enter v0

    :try_start_2b
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/x;->a()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return v2

    :catchall_3b
    move-exception p1

    monitor-exit v0
    :try_end_3d
    .catchall {:try_start_2b .. :try_end_3d} :catchall_3b

    throw p1

    :cond_3e
    :goto_3e
    return v4
.end method

.method public b(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LocalChannelInfo;
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/x;->d(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LocalChannelInfo;

    move-result-object p1

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/handlers/x$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/x$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/handlers/x;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-object p1
.end method

.method public c(Ljava/lang/String;)V
    .registers 4

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/x;->e:[B

    monitor-enter v0

    :try_start_a
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/x;->a()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_1b
    move-exception p1

    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_a .. :try_end_1d} :catchall_1b

    throw p1
.end method

###### Class com.huawei.openalliance.ad.ppskit.handlers.x.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.handlers.x$1)
.class Lcom/huawei/openalliance/ad/ppskit/handlers/x$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/handlers/x;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/handlers/x;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/x$1;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/x;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/x$1;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/x;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/x;->a(Lcom/huawei/openalliance/ad/ppskit/handlers/x;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.handlers.x.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.handlers.x$2)
.class Lcom/huawei/openalliance/ad/ppskit/handlers/x$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/handlers/x;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/handlers/x;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/x$2;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/x;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/x$2;->a:Lcom/huawei/openalliance/ad/ppskit/handlers/x;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/x;->a(Lcom/huawei/openalliance/ad/ppskit/handlers/x;)V

    return-void
.end method
