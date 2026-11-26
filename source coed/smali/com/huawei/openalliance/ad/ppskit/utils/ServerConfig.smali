###### Class com.huawei.openalliance.ad.ppskit.utils.ServerConfig (com.huawei.openalliance.ad.ppskit.utils.ServerConfig)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig$a;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "ServerConfig"

.field private static volatile b:Ljava/lang/String; = "hms"

.field private static volatile c:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig;->b:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string v0, "hms"

    return-object v0

    :cond_b
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig;->b:Ljava/lang/String;

    return-object v0
.end method

.method public static a(Ljava/lang/String;)V
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/af;->b(Ljava/lang/String;)V

    return-void
.end method

.method public static b()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig;->c:Ljava/lang/String;

    return-object v0
.end method

.method public static c()Ljava/lang/String;
    .registers 2

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig;->a()Ljava/lang/String;

    move-result-object v0

    const-string v1, "hms"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    const-string v0, "com.huawei.cloud.pps.kit"

    return-object v0

    :cond_f
    const-string v0, "com.huawei.cloud.pps"

    return-object v0
.end method

.method public static init(Landroid/content/Context;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig$a;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig$a;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static setGrsAppName(Ljava/lang/String;)V
    .registers 1
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig;->b:Ljava/lang/String;

    return-void
.end method

.method public static setRouterCountryCode(Ljava/lang/String;)V
    .registers 1
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig;->c:Ljava/lang/String;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.ServerConfig.a (com.huawei.openalliance.ad.ppskit.utils.ServerConfig$a)
.class Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig$a;->a:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v0, "ServerConfig"

    const-string v1, "init begin"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig$a;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/t;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ak;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig$a;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v1

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/ak;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->k(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig$a;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_27

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig$a;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/af;->a(Landroid/content/Context;)V

    :cond_27
    return-void
.end method
