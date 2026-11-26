###### Class com.huawei.openalliance.ad.ppskit.id (com.huawei.openalliance.ad.ppskit.id)
.class public final Lcom/huawei/openalliance/ad/ppskit/id;
.super Lcom/huawei/openalliance/ad/ppskit/if;


# static fields
.field private static final b:Ljava/lang/String; = "BFE.DbHelper"

.field private static c:Lcom/huawei/openalliance/ad/ppskit/id;

.field private static final d:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/id;->d:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x1

    const-string v2, "hiadkit_bfe_ad.db"

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/if;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/id;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/id;->d:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/id;->c:Lcom/huawei/openalliance/ad/ppskit/id;

    if-nez v1, :cond_19

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->f(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/id;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/id;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/id;->c:Lcom/huawei/openalliance/ad/ppskit/id;

    goto :goto_19

    :catchall_17
    move-exception p0

    goto :goto_22

    :cond_19
    :goto_19
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/if;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/id;->c:Lcom/huawei/openalliance/ad/ppskit/id;

    monitor-exit v0

    return-object p0

    :goto_22
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_17

    throw p0
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    const-string v0, "BFE.DbHelper"

    return-object v0
.end method

.method public b()Lcom/huawei/openalliance/ad/ppskit/ie;
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ie;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/ie;-><init>(Lcom/huawei/openalliance/ad/ppskit/id;)V

    return-object v0
.end method

.method public synthetic c()Lcom/huawei/openalliance/ad/ppskit/ig;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/id;->b()Lcom/huawei/openalliance/ad/ppskit/ie;

    move-result-object v0

    return-object v0
.end method
