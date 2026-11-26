###### Class com.huawei.openalliance.ad.ppskit.aa (com.huawei.openalliance.ad.ppskit.aa)
.class public Lcom/huawei/openalliance/ad/ppskit/aa;
.super Lcom/huawei/openalliance/ad/ppskit/w;


# static fields
.field private static c:Lcom/huawei/openalliance/ad/ppskit/aj;

.field private static final d:[B


# instance fields
.field private e:Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/aa;->d:[B

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/w;-><init>(Landroid/content/Context;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/aa;->e:Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;

    return-void
.end method

.method public static b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/aa;->c(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object p0

    return-object p0
.end method

.method private static c(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/aa;->d:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/aa;->c:Lcom/huawei/openalliance/ad/ppskit/aj;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/aa;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/aa;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/aa;->c:Lcom/huawei/openalliance/ad/ppskit/aj;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/aa;->c:Lcom/huawei/openalliance/ad/ppskit/aj;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method


# virtual methods
.method public a()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/aa;->e:Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->a()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CN"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public c()Z
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/aa;->a()Z

    move-result v0

    return v0
.end method

.method public i()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method
