###### Class com.huawei.openalliance.ad.ppskit.ih (com.huawei.openalliance.ad.ppskit.ih)
.class public final Lcom/huawei/openalliance/ad/ppskit/ih;
.super Lcom/huawei/openalliance/ad/ppskit/if;


# static fields
.field private static final b:Ljava/lang/String; = "AdsCore.DbHelper"

.field private static c:Lcom/huawei/openalliance/ad/ppskit/ih;

.field private static final d:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/ih;->d:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 5

    const/4 v0, 0x0

    const/16 v1, 0x4b

    const-string v2, "hiadkit.db"

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/if;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ih;
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ih;->d:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/ih;->c:Lcom/huawei/openalliance/ad/ppskit/ih;

    if-nez v1, :cond_23

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/handlers/q;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/q;-><init>(Landroid/content/Context;)V

    const-string v2, "hiadkit.db"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/q;->b(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->f(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/ih;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/ih;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/ih;->c:Lcom/huawei/openalliance/ad/ppskit/ih;

    goto :goto_23

    :catchall_21
    move-exception p0

    goto :goto_2c

    :cond_23
    :goto_23
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/if;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/ih;->c:Lcom/huawei/openalliance/ad/ppskit/ih;

    monitor-exit v0

    return-object p0

    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_3 .. :try_end_2d} :catchall_21

    throw p0
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    const-string v0, "AdsCore.DbHelper"

    return-object v0
.end method

.method public b()Lcom/huawei/openalliance/ad/ppskit/il;
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/il;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/il;-><init>(Lcom/huawei/openalliance/ad/ppskit/ih;)V

    return-object v0
.end method

.method public synthetic c()Lcom/huawei/openalliance/ad/ppskit/ig;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/ih;->b()Lcom/huawei/openalliance/ad/ppskit/il;

    move-result-object v0

    return-object v0
.end method
