###### Class com.huawei.hms.ads.ak (com.huawei.hms.ads.ak)
.class public Lcom/huawei/hms/ads/ak;
.super Lcom/huawei/hms/ads/ag;


# static fields
.field private static final Z:Ljava/lang/String; = "JsbFeedBackClick"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "pps.feedback.click"

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/ag;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public execute(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "JsbFeedBackClick"

    const-string v1, "start"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance v1, Lcom/huawei/hms/ads/ak$1;

    invoke-direct {v1, p0, v0, p1, p3}, Lcom/huawei/hms/ads/ak$1;-><init>(Lcom/huawei/hms/ads/ak;Lorg/json/JSONObject;Landroid/content/Context;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V

    const/4 p3, 0x1

    invoke-virtual {p0, p1, p2, p3, v1}, Lcom/huawei/hms/ads/ag;->Code(Landroid/content/Context;Ljava/lang/String;ZLcom/huawei/hms/ads/ac;)V

    return-void
.end method

###### Class com.huawei.hms.ads.ak.AnonymousClass1 (com.huawei.hms.ads.ak$1)
.class Lcom/huawei/hms/ads/ak$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/ac;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lorg/json/JSONObject;

.field final synthetic I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

.field final synthetic V:Landroid/content/Context;

.field final synthetic Z:Lcom/huawei/hms/ads/ak;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ak;Lorg/json/JSONObject;Landroid/content/Context;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/hms/ads/ak$1;->Z:Lcom/huawei/hms/ads/ak;

    iput-object p2, p0, Lcom/huawei/hms/ads/ak$1;->Code:Lorg/json/JSONObject;

    iput-object p3, p0, Lcom/huawei/hms/ads/ak$1;->V:Landroid/content/Context;

    iput-object p4, p0, Lcom/huawei/hms/ads/ak$1;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;)Z
    .registers 10

    const-string v0, "click complain"

    const-string v1, "JsbFeedBackClick"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-eqz p3, :cond_70

    if-eqz p1, :cond_70

    if-nez p2, :cond_f

    goto :goto_70

    :cond_f
    const/4 v2, 0x1

    :try_start_10
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3}, Landroid/content/Intent;-><init>()V

    const-string v4, "package_name"

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v4, "slotid"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->D()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v4, "content_id"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->L()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v4, "apiVer"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aE()I

    move-result p2

    invoke-virtual {v3, v4, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p2, "complainH5Title"

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;->Code()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v3, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, "com.huawei.hms.pps.action.PPS_NATIVE_COMPLAIN"

    invoke-virtual {v3, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/w;->Z(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v3, p2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    instance-of p2, p1, Landroid/app/Activity;

    if-nez p2, :cond_5a

    const/high16 p2, 0x10000000

    invoke-virtual {v3, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    goto :goto_5a

    :catchall_58
    move-exception p1

    goto :goto_5e

    :cond_5a
    :goto_5a
    invoke-static {p1, v3}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Landroid/content/Context;Landroid/content/Intent;)V
    :try_end_5d
    .catchall {:try_start_10 .. :try_end_5d} :catchall_58

    goto :goto_6f

    :goto_5e
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array p2, v2, [Ljava/lang/Object;

    aput-object p1, p2, v0

    const-string p1, "start ac failed: %s"

    invoke-static {v1, p1, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_6f
    return v2

    :cond_70
    :goto_70
    return v0
.end method


# virtual methods
.method public Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;ILcom/huawei/openalliance/ad/inter/data/FeedbackInfo;)V
    .registers 10

    const-string v0, "JsbFeedBackClick"

    const/4 v1, 0x1

    :try_start_3
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2, p4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x3

    if-eq p3, v1, :cond_27

    const/4 v4, 0x2

    if-eq p3, v4, :cond_1b

    if-eq p3, v3, :cond_27

    const-string p1, "invalid feedback type"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_19
    move-exception p1

    goto :goto_38

    :cond_1b
    new-instance p3, Lcom/huawei/hms/ads/ak$1$1;

    invoke-direct {p3, p0, p1}, Lcom/huawei/hms/ads/ak$1$1;-><init>(Lcom/huawei/hms/ads/ak$1;Landroid/content/Context;)V

    invoke-static {p3}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    invoke-static {p1, p2, v2, v4}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/util/List;I)V

    return-void

    :cond_27
    new-instance v4, Lcom/huawei/hms/ads/ak$1$2;

    invoke-direct {v4, p0, p1}, Lcom/huawei/hms/ads/ak$1$2;-><init>(Lcom/huawei/hms/ads/ak$1;Landroid/content/Context;)V

    invoke-static {v4}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    if-ne p3, v3, :cond_34

    invoke-direct {p0, p1, p2, p4}, Lcom/huawei/hms/ads/ak$1;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;)Z

    :cond_34
    invoke-static {p1, p2, v2, v1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/util/List;I)V
    :try_end_37
    .catchall {:try_start_3 .. :try_end_37} :catchall_19

    return-void

    :goto_38
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array p2, v1, [Ljava/lang/Object;

    const/4 p3, 0x0

    aput-object p1, p2, p3

    const-string p1, "itemClickAction error: %s"

    invoke-static {v0, p1, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 13

    iget-object v0, p0, Lcom/huawei/hms/ads/ak$1;->Code:Lorg/json/JSONObject;

    const-string v1, "feedbackType"

    const v2, -0x1b207

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    const-string v1, "JsbFeedBackClick"

    const/4 v2, 0x0

    if-eqz p1, :cond_55

    iget-object v3, p0, Lcom/huawei/hms/ads/ak$1;->Code:Lorg/json/JSONObject;

    const-string v4, "feedbackInfo"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    const-class v5, Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;

    const/4 v6, 0x0

    new-array v7, v6, [Ljava/lang/Class;

    invoke-static {v4, v5, v7}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;

    if-eqz v4, :cond_4b

    const-string v5, "id"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide/32 v7, -0x1b207

    invoke-static {v3, v7, v8}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/lang/String;J)J

    move-result-wide v9

    cmp-long v3, v9, v7

    if-eqz v3, :cond_43

    invoke-virtual {v4, v9, v10}, Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;->Code(J)V

    iget-object v1, p0, Lcom/huawei/hms/ads/ak$1;->V:Landroid/content/Context;

    invoke-virtual {p0, v1, p1, v0, v4}, Lcom/huawei/hms/ads/ak$1;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;ILcom/huawei/openalliance/ad/inter/data/FeedbackInfo;)V

    goto :goto_4b

    :cond_43
    const-string p1, "invalid id"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0xfa1

    goto :goto_4d

    :cond_4b
    :goto_4b
    const/16 p1, 0x3e8

    :goto_4d
    const/4 v1, 0x3

    if-ne v0, v1, :cond_5c

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_5c

    :cond_55
    const-string p1, "ad not exist"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0xbba

    :cond_5c
    :goto_5c
    iget-object v0, p0, Lcom/huawei/hms/ads/ak$1;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v1, p0, Lcom/huawei/hms/ads/ak$1;->Z:Lcom/huawei/hms/ads/ak;

    iget-object v1, v1, Lcom/huawei/hms/ads/ag;->Code:Ljava/lang/String;

    const/4 v3, 0x1

    invoke-static {v0, v1, p1, v2, v3}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void
.end method

###### Class com.huawei.hms.ads.ak.AnonymousClass1.RunnableC01031 (com.huawei.hms.ads.ak$1$1)
.class Lcom/huawei/hms/ads/ak$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/content/Context;

.field final synthetic V:Lcom/huawei/hms/ads/ak$1;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ak$1;Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/ak$1$1;->V:Lcom/huawei/hms/ads/ak$1;

    iput-object p2, p0, Lcom/huawei/hms/ads/ak$1$1;->Code:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/ak$1$1;->Code:Landroid/content/Context;

    sget v1, Lcom/huawei/hms/ads/base/R$string;->hiad_feedback_had_feedback:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    return-void
.end method

###### Class com.huawei.hms.ads.ak.AnonymousClass1.AnonymousClass2 (com.huawei.hms.ads.ak$1$2)
.class Lcom/huawei/hms/ads/ak$1$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/content/Context;

.field final synthetic V:Lcom/huawei/hms/ads/ak$1;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ak$1;Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/ak$1$2;->V:Lcom/huawei/hms/ads/ak$1;

    iput-object p2, p0, Lcom/huawei/hms/ads/ak$1$2;->Code:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/ak$1$2;->Code:Landroid/content/Context;

    sget v1, Lcom/huawei/hms/ads/base/R$string;->hiad_feedback_reduce_such_content:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    return-void
.end method
