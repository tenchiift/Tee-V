###### Class com.huawei.openalliance.ad.ppskit.utils.ac (com.huawei.openalliance.ad.ppskit.utils.ac)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/ac;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "CoreAccountUtil"

.field private static final b:Ljava/lang/String; = "retry_msg"

.field private static final c:I = 0x2710


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ac;->b(Landroid/content/Context;)V

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ac;->b(Landroid/content/Context;I)V
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_8

    return-void

    :catchall_8
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p0, v1, v0

    const-string p0, "CoreAccountUtil"

    const-string v0, "readIsChildAccount exception. %s"

    invoke-static {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic a(Landroid/content/Context;I)V
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ac;->b(Landroid/content/Context;I)V

    return-void
.end method

.method public static a(Landroid/content/Context;Z)V
    .registers 5

    if-nez p0, :cond_3

    return-void

    :cond_3
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "CoreAccountUtil"

    const-string v2, "save is child account: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1a
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/jw;->c(Z)V

    return-void
.end method

.method private static b(Landroid/content/Context;)V
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/ac$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ac$1;-><init>(Landroid/content/Context;)V

    const-string p0, "retry_msg"

    const-wide/16 v1, 0x2710

    invoke-static {v0, p0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/by;->a(Ljava/lang/Runnable;Ljava/lang/String;J)V

    return-void
.end method

.method private static b(Landroid/content/Context;I)V
    .registers 5

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->o(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_e

    const-string p0, "CoreAccountUtil"

    const-string p1, "oobe, skip"

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_e
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_33

    invoke-static {}, Lcom/huawei/hms/core/common/CoreApiClient;->getInstance()Lcom/huawei/hms/core/common/CoreApiClient;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/core/common/CoreApiClient;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "PPS"

    invoke-static {v0, v1}, Lcom/huawei/hms/account/sdk/internal/AccountKitInnerApiHelper;->getApi(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/hms/account/sdk/AccountKitInnerApi;

    move-result-object v0

    new-instance v1, Lcom/huawei/hms/account/sdk/entity/GetUserInnerInfoReq;

    invoke-direct {v1}, Lcom/huawei/hms/account/sdk/entity/GetUserInnerInfoReq;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/huawei/hms/account/sdk/entity/GetUserInnerInfoReq;->setFromNoCached(Z)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/utils/ac$2;

    invoke-direct {v2, p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ac$2;-><init>(ILandroid/content/Context;)V

    invoke-interface {v0, v1, v2}, Lcom/huawei/hms/account/sdk/AccountKitInnerApi;->getUserInfo(Lcom/huawei/hms/account/sdk/entity/GetUserInnerInfoReq;Lcom/huawei/hms/account/sdk/callback/CloudAccountInnerCallback;)V

    :cond_33
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.ac.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.utils.ac$1)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/ac$1;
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


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ac$1;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v0, "CoreAccountUtil"

    const-string v1, "Can\'t get accountInfo in ten seconds , retry"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ac$1;->a:Landroid/content/Context;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ac;->a(Landroid/content/Context;I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.ac.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.utils.ac$2)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/ac$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/account/sdk/callback/CloudAccountInnerCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/hms/account/sdk/callback/CloudAccountInnerCallback<",
        "Lcom/huawei/hms/account/sdk/entity/GetUserInnerInfoResult;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Landroid/content/Context;


# direct methods
.method public constructor <init>(ILandroid/content/Context;)V
    .registers 3

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ac$2;->a:I

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ac$2;->b:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(ILcom/huawei/hms/account/sdk/entity/GetUserInnerInfoResult;)V
    .registers 9

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "CoreAccountUtil"

    const-string v4, "onResult callback retCode is %s"

    invoke-static {v0, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/16 v2, 0xb59

    if-eq p1, v2, :cond_1e

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ac$2;->a:I

    if-nez v2, :cond_1e

    const-string v2, "retry_msg"

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/by;->a(Ljava/lang/String;)V

    :cond_1e
    const/16 v2, 0xb56

    if-eqz p2, :cond_62

    invoke-virtual {p2}, Lcom/huawei/hms/account/sdk/entity/GetUserInnerInfoResult;->getStatus()Lcom/huawei/hms/account/sdk/entity/base/Status;

    move-result-object v4

    invoke-virtual {v4}, Lcom/huawei/hms/account/sdk/entity/base/Status;->isSuccess()Z

    move-result v4

    if-eqz v4, :cond_62

    if-nez p1, :cond_62

    invoke-virtual {p2}, Lcom/huawei/hms/account/sdk/entity/GetUserInnerInfoResult;->getInfo()Lcom/huawei/hms/account/sdk/entity/UserInnerInfo;

    move-result-object p2

    if-eqz p2, :cond_80

    invoke-virtual {p2}, Lcom/huawei/hms/account/sdk/entity/UserInnerInfo;->isChildAccountByAgeGroupFlag()Z

    move-result v4

    if-nez v4, :cond_43

    invoke-virtual {p2}, Lcom/huawei/hms/account/sdk/entity/UserInnerInfo;->isUnderageAccountByAgeGroupFlag()Z

    move-result p2

    if-eqz p2, :cond_41

    goto :goto_43

    :cond_41
    const/4 p2, 0x0

    goto :goto_44

    :cond_43
    :goto_43
    const/4 p2, 0x1

    :goto_44
    if-nez p2, :cond_5c

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ac$2;->b:Landroid/content/Context;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v4

    invoke-interface {v4}, Lcom/huawei/openalliance/ad/ppskit/jw;->N()Z

    move-result v4

    if-eqz v4, :cond_5c

    const-string v4, "child account is grow up, set limit track enable!"

    invoke-static {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ac$2;->b:Landroid/content/Context;

    invoke-static {v4, v1}, Lha/q;->d(Landroid/content/Context;Z)V

    :cond_5c
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ac$2;->b:Landroid/content/Context;

    invoke-static {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/ac;->a(Landroid/content/Context;Z)V

    goto :goto_80

    :cond_62
    if-eq p1, v2, :cond_80

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    if-nez p2, :cond_70

    const/4 p2, -0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    goto :goto_74

    :cond_70
    invoke-virtual {p2}, Lcom/huawei/hms/account/sdk/entity/GetUserInnerInfoResult;->getStatus()Lcom/huawei/hms/account/sdk/entity/base/Status;

    move-result-object p2

    :goto_74
    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v4, v5, v3

    aput-object p2, v5, v1

    const-string p2, "getAccountInfo error, retcode: %s, status: %s."

    invoke-static {v0, p2, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_80
    :goto_80
    if-ne p1, v2, :cond_8c

    const-string p1, "getAccountInfo error, account is not logged in"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ac$2;->b:Landroid/content/Context;

    invoke-static {p1, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/ac;->a(Landroid/content/Context;Z)V

    :cond_8c
    return-void
.end method

.method public synthetic onResult(ILjava/lang/Object;)V
    .registers 3

    check-cast p2, Lcom/huawei/hms/account/sdk/entity/GetUserInnerInfoResult;

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/ac$2;->a(ILcom/huawei/hms/account/sdk/entity/GetUserInnerInfoResult;)V

    return-void
.end method
