###### Class com.huawei.openalliance.ad.ppskit.uriaction.e (com.huawei.openalliance.ad.ppskit.uriaction.e)
.class public Lcom/huawei/openalliance/ad/ppskit/uriaction/e;
.super Lcom/huawei/openalliance/ad/ppskit/xe;


# static fields
.field private static final a:Ljava/lang/String; = "FeatureAbilityAction"


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/xe;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/uriaction/e;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->e:Z

    return p0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/uriaction/e;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    return-object p0
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/uriaction/e;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-object p0
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/uriaction/e;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->e:Z

    return p0
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/uriaction/e;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    return-object p0
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/ppskit/uriaction/e;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-object p0
.end method


# virtual methods
.method public a()Z
    .registers 8

    const-string v0, "FeatureAbilityAction"

    const/4 v1, 0x0

    const/4 v2, 0x1

    :try_start_4
    const-string v3, "handle Feature ability action"

    invoke-static {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/at;->b()Z

    move-result v3

    if-nez v3, :cond_1c

    const-string v3, "UnSupport HAG!"

    :goto_11
    invoke-static {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/xe;->c()Z

    move-result v0

    return v0

    :catchall_19
    move-exception v3

    goto/16 :goto_b0

    :cond_1c
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v3, :cond_ac

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aZ()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2c

    goto/16 :goto_ac

    :cond_2c
    const-string v3, "AbilityDetailInfo is %s"

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aZ()Ljava/lang/String;

    move-result-object v4

    new-array v5, v2, [Ljava/lang/Object;

    aput-object v4, v5, v1

    invoke-static {v0, v3, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v3, "HwChannelID is %s"

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ba()Ljava/lang/String;

    move-result-object v4

    new-array v5, v2, [Ljava/lang/Object;

    aput-object v4, v5, v1

    invoke-static {v0, v3, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aZ()Ljava/lang/String;

    move-result-object v3

    const-class v4, Lcom/huawei/openalliance/ad/ppskit/fadata/PPSAbilityDataContent;

    new-array v5, v1, [Ljava/lang/Class;

    invoke-static {v3, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/huawei/openalliance/ad/ppskit/fadata/PPSAbilityDataContent;

    if-nez v3, :cond_5f

    const-string v3, "abilityDataContent is not json!"

    goto :goto_11

    :cond_5f
    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/uriaction/FaParams;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ba()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/uriaction/FaParams;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/uriaction/FaParams;->c()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/fadata/PPSAbilityDataContent;->a(Ljava/lang/String;)V

    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/uriaction/RequestMsgBuilder$a;

    invoke-direct {v4}, Lcom/huawei/openalliance/ad/ppskit/uriaction/RequestMsgBuilder$a;-><init>()V

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/huawei/openalliance/ad/ppskit/uriaction/RequestMsgBuilder$a;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/uriaction/RequestMsgBuilder$a;

    move-result-object v4

    const-string v5, "com.huawei.ads"

    invoke-virtual {v4, v5}, Lcom/huawei/openalliance/ad/ppskit/uriaction/RequestMsgBuilder$a;->b(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/uriaction/RequestMsgBuilder$a;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/huawei/openalliance/ad/ppskit/uriaction/RequestMsgBuilder$a;->a(Lcom/huawei/openalliance/ad/ppskit/fadata/PPSAbilityDataContent;)Lcom/huawei/openalliance/ad/ppskit/uriaction/RequestMsgBuilder$a;

    move-result-object v3

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/uriaction/RequestMsgBuilder$a;->a()Lcom/huawei/openalliance/ad/ppskit/uriaction/RequestMsgBuilder;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lcom/huawei/hag/abilitykit/api/KitSdkManager;->getInstance()Lcom/huawei/hag/abilitykit/api/KitSdkManager;

    move-result-object v4

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    new-instance v6, Lcom/huawei/openalliance/ad/ppskit/uriaction/e$1;

    invoke-direct {v6, p0}, Lcom/huawei/openalliance/ad/ppskit/uriaction/e$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/uriaction/e;)V

    invoke-virtual {v4, v5, v3, v6}, Lcom/huawei/hag/abilitykit/api/KitSdkManager;->startAbilityByAbilityInfo(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/hag/abilitykit/dispatch/callback/StartAbilityCallBack;)V
    :try_end_a6
    .catchall {:try_start_4 .. :try_end_a6} :catchall_19

    const-string v0, "harmonyService"

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/xe;->b(Ljava/lang/String;)V

    return v2

    :cond_ac
    :goto_ac
    :try_start_ac
    const-string v3, "parameters is empty!"
    :try_end_ae
    .catchall {:try_start_ac .. :try_end_ae} :catchall_19

    goto/16 :goto_11

    :goto_b0
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v3, v2, v1

    const-string v1, "handle uri exception: %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/xe;->c()Z

    move-result v0

    return v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.uriaction.e.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.uriaction.e$1)
.class Lcom/huawei/openalliance/ad/ppskit/uriaction/e$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hag/abilitykit/dispatch/callback/StartAbilityCallBack;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/uriaction/e;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/uriaction/e;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/uriaction/e$1;->a:Lcom/huawei/openalliance/ad/ppskit/uriaction/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailed(ILjava/lang/String;)V
    .registers 6

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/4 v0, 0x1

    aput-object p2, v1, v0

    const-string p2, "FeatureAbilityAction"

    const-string v2, "start ability failed, retErrCode is %s, errMsg is %s"

    invoke-static {p2, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/uriaction/e$1;->a:Lcom/huawei/openalliance/ad/ppskit/uriaction/e;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/uriaction/e;->d(Lcom/huawei/openalliance/ad/ppskit/uriaction/e;)Z

    move-result p2

    if-eqz p2, :cond_35

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/uriaction/e$1;->a:Lcom/huawei/openalliance/ad/ppskit/uriaction/e;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/uriaction/e;->e(Lcom/huawei/openalliance/ad/ppskit/uriaction/e;)Landroid/content/Context;

    move-result-object p2

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/uriaction/e$1;->a:Lcom/huawei/openalliance/ad/ppskit/uriaction/e;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/uriaction/e;->f(Lcom/huawei/openalliance/ad/ppskit/uriaction/e;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v2, "faOpenFail"

    invoke-static {p2, v1, v2, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;)V

    :cond_35
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/uriaction/e$1;->a:Lcom/huawei/openalliance/ad/ppskit/uriaction/e;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/xe;->c()Z

    return-void
.end method

.method public onSuccess(I)V
    .registers 6

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "FeatureAbilityAction"

    const-string v2, "start ability success, retCode is %s"

    invoke-static {p1, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/uriaction/e$1;->a:Lcom/huawei/openalliance/ad/ppskit/uriaction/e;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/uriaction/e;->a(Lcom/huawei/openalliance/ad/ppskit/uriaction/e;)Z

    move-result p1

    if-eqz p1, :cond_2f

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/uriaction/e$1;->a:Lcom/huawei/openalliance/ad/ppskit/uriaction/e;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/uriaction/e;->b(Lcom/huawei/openalliance/ad/ppskit/uriaction/e;)Landroid/content/Context;

    move-result-object p1

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/uriaction/e$1;->a:Lcom/huawei/openalliance/ad/ppskit/uriaction/e;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/uriaction/e;->c(Lcom/huawei/openalliance/ad/ppskit/uriaction/e;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x0

    const-string v3, "faOpenSuccess"

    invoke-static {p1, v1, v3, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;)V

    :cond_2f
    return-void
.end method
