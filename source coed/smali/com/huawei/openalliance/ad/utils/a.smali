###### Class com.huawei.openalliance.ad.utils.a (com.huawei.openalliance.ad.utils.a)
.class public Lcom/huawei/openalliance/ad/utils/a;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Ljava/lang/String; = "AaidUtil"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Code(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/a;->Code()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/utils/ap;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/utils/ap;->D()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1c

    new-instance v2, Lcom/huawei/openalliance/ad/utils/a$1;

    invoke-direct {v2, p0, v0}, Lcom/huawei/openalliance/ad/utils/a$1;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/utils/ap;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    :cond_1c
    return-object v1

    :cond_1d
    const-string p0, ""

    return-object p0
.end method

.method public static Code()Z
    .registers 1

    const-string v0, "com.huawei.hms.analytics.HiAnalyticsInstance"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aq;->I(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

###### Class com.huawei.openalliance.ad.utils.a.AnonymousClass1 (com.huawei.openalliance.ad.utils.a$1)
.class final Lcom/huawei/openalliance/ad/utils/a$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/content/Context;

.field final synthetic V:Lcom/huawei/openalliance/ad/utils/ap;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/utils/ap;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/a$1;->Code:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/utils/a$1;->V:Lcom/huawei/openalliance/ad/utils/ap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/a$1;->Code:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/hms/analytics/HiAnalytics;->getInstance(Landroid/content/Context;)Lcom/huawei/hms/analytics/HiAnalyticsInstance;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/analytics/HiAnalyticsInstance;->getAAID()Lcom/huawei/hmf/tasks/Task;

    move-result-object v0

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Lcom/huawei/hmf/tasks/Task;->b()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/a$1;->V:Lcom/huawei/openalliance/ad/utils/ap;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/utils/ap;->I(Ljava/lang/String;)V
    :try_end_17
    .catchall {:try_start_0 .. :try_end_17} :catchall_18

    return-void

    :catchall_18
    move-exception v0

    goto :goto_1b

    :cond_1a
    return-void

    :goto_1b
    const-string v1, "AaidUtil"

    const-string v2, "error getAgcAaid: "

    invoke-static {v2, v1, v0}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
