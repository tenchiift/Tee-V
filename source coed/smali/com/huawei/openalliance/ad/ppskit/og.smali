###### Class com.huawei.openalliance.ad.ppskit.og (com.huawei.openalliance.ad.ppskit.og)
.class public Lcom/huawei/openalliance/ad/ppskit/og;
.super Ljava/lang/Object;


# static fields
.field public static final a:I = 0x1

.field public static final b:I = 0x2

.field private static final c:Ljava/lang/String; = "QuicNetworkKit"

.field private static i:Lcom/huawei/openalliance/ad/ppskit/og;

.field private static final k:[B


# instance fields
.field private d:Landroid/content/Context;

.field private volatile e:Z

.field private volatile f:Z

.field private volatile g:Z

.field private final h:[B

.field private j:Lcom/huawei/openalliance/ad/ppskit/kl;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/og;->k:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/og;->h:[B

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/og;->d:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/og;->j:Lcom/huawei/openalliance/ad/ppskit/kl;

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/og;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/og;->k:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/og;->i:Lcom/huawei/openalliance/ad/ppskit/og;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/og;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/og;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/og;->i:Lcom/huawei/openalliance/ad/ppskit/og;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/og;->i:Lcom/huawei/openalliance/ad/ppskit/og;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method private a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/ag;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->b()Z

    move-result v0

    if-eqz v0, :cond_27

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result p1

    const-string v0, "CN"

    if-eqz p1, :cond_17

    return-object v0

    :cond_17
    invoke-virtual {p2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_27

    const-string p1, "QuicNetworkKit"

    const-string p2, "country code not match device region, reset to UNKNOWN."

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "UNKNOWN"

    return-object p1

    :cond_27
    return-object p2
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/og;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/og;->b(Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/lang/String;I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/og;->d:Landroid/content/Context;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/og$1;

    invoke-direct {v1, p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/og$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/og;ILjava/lang/String;)V

    invoke-static {v0, v1}, Lcom/huawei/hms/network/NetworkKit;->init(Landroid/content/Context;Lcom/huawei/hms/network/NetworkKit$Callback;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/og;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/og;->e:Z

    return p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/og;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/og;->e:Z

    return p1
.end method

.method private b(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/t;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ak;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/ak;->a()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->k(Ljava/lang/String;)V

    return-object v0
.end method

.method private b(Ljava/lang/String;)V
    .registers 11

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/og;->e:Z

    const-string v1, "QuicNetworkKit"

    if-nez v0, :cond_1a

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "configureQuicHint isNetworkKitEnable:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/og;->e:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1a
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "adxServer"

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p1, v4, v5

    const-string v6, "callPkg:%s"

    invoke-static {v1, v6, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_56

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/og;->d:Landroid/content/Context;

    invoke-static {v4, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_56

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/og;->d:Landroid/content/Context;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v4

    invoke-interface {v4, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->aC(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-array v4, v3, [Ljava/lang/Object;

    aput-object p1, v4, v5

    const-string v6, "test countryCode:%s"

    invoke-static {v1, v6, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_5c

    :cond_56
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/og;->d:Landroid/content/Context;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/og;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    :goto_5c
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_94

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/og;->d:Landroid/content/Context;

    invoke-direct {p0, v4, p1}, Lcom/huawei/openalliance/ad/ppskit/og;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v6, 0x0

    :cond_6d
    :goto_6d
    if-ge v6, v4, :cond_94

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, Ljava/lang/String;

    iget-object v8, p0, Lcom/huawei/openalliance/ad/ppskit/og;->d:Landroid/content/Context;

    invoke-static {v8}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v8

    invoke-interface {v8, v7, p1}, Lcom/huawei/openalliance/ad/ppskit/jw;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_6d

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-array v8, v3, [Ljava/lang/Object;

    aput-object v7, v8, v5

    const-string v7, "get quic url: %s"

    invoke-static {v1, v7, v8}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_6d

    :cond_94
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lez p1, :cond_b9

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/og;->g:Z

    if-nez p1, :cond_b9

    invoke-static {}, Lcom/huawei/hms/network/NetworkKit;->getInstance()Lcom/huawei/hms/network/NetworkKit;

    move-result-object p1

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-virtual {p1, v3, v0}, Lcom/huawei/hms/network/NetworkKit;->addQuicHint(Z[Ljava/lang/String;)V

    iput-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/og;->g:Z

    const-string p1, "add quic success."

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_c8

    :cond_b9
    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/og;->g:Z

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    new-array v0, v3, [Ljava/lang/Object;

    aput-object p1, v0, v5

    const-string p1, "add quic url, quicUrlList is empty or hasAddQuicHint: %s"

    invoke-static {v1, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_c8
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/og;->c()V

    return-void
.end method

.method private c()V
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/net/http/i;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/og;->d:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/i;-><init>(Landroid/content/Context;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/og;->d:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->c(I)Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;

    move-result-object v1

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/og;->f:Z

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->c(Z)Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->h()Lcom/huawei/openalliance/ad/ppskit/net/http/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/i;->a(Lcom/huawei/openalliance/ad/ppskit/net/http/d;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .registers 10

    const-string v0, "networkkit configure:"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/og;->h:[B

    monitor-enter v1

    :try_start_5
    const-string v2, "QuicNetworkKit"

    const-string v3, "setUp"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c
    .catchall {:try_start_5 .. :try_end_c} :catchall_92

    const/4 v2, 0x0

    const/4 v3, 0x1

    :try_start_e
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/og;->j:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v4, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->by(Ljava/lang/String;)I

    move-result v4

    const-string v5, "QuicNetworkKit"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->a()Z

    move-result v0

    if-eqz v0, :cond_87

    const/4 v0, 0x2

    if-eq v4, v3, :cond_31

    if-eq v4, v0, :cond_31

    goto :goto_87

    :cond_31
    iget-boolean v5, p0, Lcom/huawei/openalliance/ad/ppskit/og;->e:Z

    if-nez v5, :cond_72

    if-ne v4, v0, :cond_53

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->b()Z

    move-result v0

    if-eqz v0, :cond_53

    iput-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/og;->f:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/og;->d:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v5, "huawei_module_quic_pro"

    new-instance v6, Lcom/huawei/openalliance/ad/ppskit/og$a;

    const/4 v7, 0x0

    invoke-direct {v6, v7}, Lcom/huawei/openalliance/ad/ppskit/og$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/og$1;)V

    invoke-static {v0, v5, v6}, Lcom/huawei/hms/hquic/HQUICManager;->asyncInit(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/hms/hquic/HQUICManager$HQUICInitCallback;)V

    goto :goto_53

    :catchall_51
    move-exception p1

    goto :goto_94

    :cond_53
    :goto_53
    const-string v0, "QuicNetworkKit"

    const-string v5, "init network kit"

    invoke-static {v0, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/og;->d:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_66

    invoke-direct {p0, p1, v4}, Lcom/huawei/openalliance/ad/ppskit/og;->a(Ljava/lang/String;I)V

    goto :goto_a7

    :cond_66
    invoke-static {}, Lcom/huawei/hms/network/ShareNetworkKit;->isInit()Z

    move-result p1

    if-eqz p1, :cond_a7

    iput-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/og;->e:Z

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/og;->c()V

    goto :goto_a7

    :cond_72
    if-ne v4, v0, :cond_78

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/og;->b(Ljava/lang/String;)V

    goto :goto_7f

    :cond_78
    const-string p1, "QuicNetworkKit"

    const-string v0, "if quic open, can not close quic until app restart."

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_7f
    const-string p1, "QuicNetworkKit"

    const-string v0, "network kit has been init"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_a7

    :cond_87
    :goto_87
    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/og;->e:Z

    const-string p1, "QuicNetworkKit"

    const-string v0, "not support network kit"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_90
    .catchall {:try_start_e .. :try_end_90} :catchall_51

    :try_start_90
    monitor-exit v1

    return-void

    :catchall_92
    move-exception p1

    goto :goto_a9

    :goto_94
    const-string v0, "QuicNetworkKit"

    const-string v4, "setUp network kit err, %s"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v2

    invoke-static {v0, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_a7
    :goto_a7
    monitor-exit v1

    return-void

    :goto_a9
    monitor-exit v1
    :try_end_aa
    .catchall {:try_start_90 .. :try_end_aa} :catchall_92

    throw p1
.end method

.method public a()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/og;->e:Z

    return v0
.end method

.method public b()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/og;->f:Z

    return v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.og.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.og$1)
.class Lcom/huawei/openalliance/ad/ppskit/og$1;
.super Lcom/huawei/hms/network/NetworkKit$Callback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/og;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/og;ILjava/lang/String;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/og$1;->c:Lcom/huawei/openalliance/ad/ppskit/og;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/og$1;->a:I

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/og$1;->b:Ljava/lang/String;

    invoke-direct {p0}, Lcom/huawei/hms/network/NetworkKit$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Z)V
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "network kit init result:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "QuicNetworkKit"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/og$1;->c:Lcom/huawei/openalliance/ad/ppskit/og;

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/og;->a(Lcom/huawei/openalliance/ad/ppskit/og;Z)Z

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/og$1;->c:Lcom/huawei/openalliance/ad/ppskit/og;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/og;->a(Lcom/huawei/openalliance/ad/ppskit/og;)Z

    move-result p1

    if-eqz p1, :cond_3b

    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/og$1;->a:I

    const/4 v0, 0x2

    if-ne p1, v0, :cond_3b

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/og$1;->c:Lcom/huawei/openalliance/ad/ppskit/og;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/og$1;->b:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/og;->a(Lcom/huawei/openalliance/ad/ppskit/og;Ljava/lang/String;)V

    :cond_3b
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.og.a (com.huawei.openalliance.ad.ppskit.og$a)
.class Lcom/huawei/openalliance/ad/ppskit/og$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/hquic/HQUICManager$HQUICInitCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/ppskit/og$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/og$a;-><init>()V

    return-void
.end method


# virtual methods
.method public onFail(Ljava/lang/Exception;)V
    .registers 3

    const-string p1, "QuicNetworkKit"

    const-string v0, "HQUICManager.asyncInit failed."

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess()V
    .registers 3

    const-string v0, "QuicNetworkKit"

    const-string v1, "HQUICManager.asyncInit success"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
