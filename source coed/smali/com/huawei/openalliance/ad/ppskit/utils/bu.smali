###### Class com.huawei.openalliance.ad.ppskit.utils.bu (com.huawei.openalliance.ad.ppskit.utils.bu)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/bu;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "MIdentifierManager"

.field private static b:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static c:Ljava/lang/reflect/Method;

.field private static d:Ljava/lang/reflect/Method;

.field private static e:Ljava/lang/reflect/Method;

.field private static f:Ljava/lang/reflect/Method;

.field private static g:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    const-class v0, Landroid/content/Context;

    const/4 v1, 0x0

    const/4 v2, 0x1

    :try_start_4
    const-string v3, "com.android.id.impl.IdProviderImpl"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    sput-object v3, Lcom/huawei/openalliance/ad/ppskit/utils/bu;->b:Ljava/lang/Class;

    invoke-virtual {v3}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v3

    sput-object v3, Lcom/huawei/openalliance/ad/ppskit/utils/bu;->g:Ljava/lang/Object;

    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/utils/bu;->b:Ljava/lang/Class;

    const-string v4, "getUDID"

    new-array v5, v2, [Ljava/lang/Class;

    aput-object v0, v5, v1

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Lcom/huawei/openalliance/ad/ppskit/utils/bu;->e:Ljava/lang/reflect/Method;

    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/utils/bu;->b:Ljava/lang/Class;

    const-string v4, "getOAID"

    new-array v5, v2, [Ljava/lang/Class;

    aput-object v0, v5, v1

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Lcom/huawei/openalliance/ad/ppskit/utils/bu;->d:Ljava/lang/reflect/Method;

    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/utils/bu;->b:Ljava/lang/Class;

    const-string v4, "getVAID"

    new-array v5, v2, [Ljava/lang/Class;

    aput-object v0, v5, v1

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Lcom/huawei/openalliance/ad/ppskit/utils/bu;->f:Ljava/lang/reflect/Method;

    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/utils/bu;->b:Ljava/lang/Class;

    const-string v4, "getAAID"

    new-array v5, v2, [Ljava/lang/Class;

    aput-object v0, v5, v1

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bu;->c:Ljava/lang/reflect/Method;
    :try_end_4a
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4a} :catch_4b

    return-void

    :catch_4b
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v1

    const-string v0, "MIdentifierManager"

    const-string v1, "reflect exception, %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bu;->e:Ljava/lang/reflect/Method;

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bu;->a(Landroid/content/Context;Ljava/lang/reflect/Method;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static a(Landroid/content/Context;Ljava/lang/reflect/Method;)Ljava/lang/String;
    .registers 6

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bu;->g:Ljava/lang/Object;

    if-eqz v0, :cond_29

    if-eqz p1, :cond_29

    const/4 v1, 0x0

    const/4 v2, 0x1

    :try_start_8
    new-array v3, v2, [Ljava/lang/Object;

    aput-object p0, v3, v1

    invoke-virtual {p1, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_29

    check-cast p0, Ljava/lang/String;
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_14} :catch_15

    return-object p0

    :catch_15
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    new-array p1, v2, [Ljava/lang/Object;

    aput-object p0, p1, v1

    const-string p0, "MIdentifierManager"

    const-string v0, "invoke exception, %s"

    invoke-static {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_29
    const/4 p0, 0x0

    return-object p0
.end method

.method public static a()Z
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bu;->b:Ljava/lang/Class;

    if-eqz v0, :cond_b

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bu;->g:Ljava/lang/Object;

    if-nez v0, :cond_9

    goto :goto_b

    :cond_9
    const/4 v0, 0x1

    return v0

    :cond_b
    :goto_b
    const/4 v0, 0x0

    return v0
.end method

.method public static b(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bu;->d:Ljava/lang/reflect/Method;

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bu;->a(Landroid/content/Context;Ljava/lang/reflect/Method;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static c(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bu;->f:Ljava/lang/reflect/Method;

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bu;->a(Landroid/content/Context;Ljava/lang/reflect/Method;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static d(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bu;->c:Ljava/lang/reflect/Method;

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bu;->a(Landroid/content/Context;Ljava/lang/reflect/Method;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
