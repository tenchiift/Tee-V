###### Class com.huawei.openalliance.ad.ppskit.utils.u (com.huawei.openalliance.ad.ppskit.utils.u)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/utils/u;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/utils/bz;


# static fields
.field private static final a:Ljava/lang/String; = "u"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a(Ljava/lang/Object;[Ljava/lang/Class;[Ljava/lang/Object;)Landroid/util/Pair;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "[",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Object;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "getNetworkOperator"

    invoke-static {p1, v0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/utils/cs;->a(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const/4 p2, 0x0

    if-eqz p1, :cond_10

    instance-of p3, p1, Ljava/lang/String;

    if-eqz p3, :cond_10

    check-cast p1, Ljava/lang/String;

    goto :goto_11

    :cond_10
    move-object p1, p2

    :goto_11
    if-eqz p1, :cond_2c

    const-string p3, "null"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_2c

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p3

    const/4 v0, 0x3

    if-le p3, v0, :cond_2c

    const/4 p3, 0x0

    invoke-virtual {p1, p3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_2e

    :cond_2c
    move-object p1, p2

    move-object p3, p1

    :goto_2e
    if-eqz p3, :cond_38

    if-nez p1, :cond_33

    goto :goto_38

    :cond_33
    new-instance p2, Landroid/util/Pair;

    invoke-direct {p2, p3, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_38
    :goto_38
    return-object p2
.end method

.method public static a(Ljava/lang/String;)Ljava/lang/Object;
    .registers 4

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    :cond_8
    :try_start_8
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const-string v0, "getDefault"

    invoke-virtual {p0, v0, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_16
    .catchall {:try_start_8 .. :try_end_16} :catchall_17

    return-object p0

    :catchall_17
    move-exception p0

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/u;->a:Ljava/lang/String;

    const-string v2, "getDefaultTelephoneManager error: "

    invoke-static {v2, v0, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v1
.end method

.method private b(Ljava/lang/Object;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Integer;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "[",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/Integer;"
        }
    .end annotation

    const-string v0, "getNetworkType"

    invoke-static {p1, v0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/utils/cs;->a(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    if-eqz p1, :cond_14

    instance-of p3, p1, Ljava/lang/Integer;

    if-eqz p3, :cond_14

    check-cast p1, Ljava/lang/Integer;

    return-object p1

    :cond_14
    return-object p2
.end method


# virtual methods
.method public a()I
    .registers 4

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/u;->b()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1c

    const-string v1, "getPreferredDataSubscription"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/cs;->a(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1a

    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_1a

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    :cond_1a
    const/4 v0, -0x1

    return v0

    :cond_1c
    const/4 v0, 0x0

    return v0
.end method

.method public a(I)Ljava/lang/String;
    .registers 7

    const-string v0, ""

    const/4 v1, 0x1

    :try_start_3
    new-array v2, v1, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v4

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/u;->b()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_29

    const-string v3, "getDeviceId"

    invoke-static {p1, v3, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cs;->a(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_29

    instance-of v1, p1, Ljava/lang/String;

    if-eqz v1, :cond_29

    check-cast p1, Ljava/lang/String;
    :try_end_26
    .catchall {:try_start_3 .. :try_end_26} :catchall_27

    return-object p1

    :catchall_27
    move-exception p1

    goto :goto_2a

    :cond_29
    return-object v0

    :goto_2a
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/u;->a:Ljava/lang/String;

    const-string v2, "getDeviceId exception: "

    invoke-static {v2, v1, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public b(I)Landroid/util/Pair;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/u;->b()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_26

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v4

    invoke-direct {p0, v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/u;->a(Ljava/lang/Object;[Ljava/lang/Class;[Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p1

    invoke-direct {p0, v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/u;->b(Ljava/lang/Object;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz p1, :cond_26

    new-instance v1, Landroid/util/Pair;

    invoke-direct {v1, v0, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1

    :cond_26
    const/4 p1, 0x0

    return-object p1
.end method

.method public abstract b()Ljava/lang/Object;
.end method
