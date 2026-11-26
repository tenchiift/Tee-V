###### Class com.huawei.hms.ads.ao (com.huawei.hms.ads.ao)
.class public Lcom/huawei/hms/ads/ao;
.super Lcom/huawei/hms/ads/ag;


# static fields
.field private static final B:Ljava/lang/String; = "anchorViewX"

.field private static final C:Ljava/lang/String; = "anchorViewY"

.field private static final D:I = -0x1

.field private static final F:Ljava/lang/String; = "anchorHeight"

.field private static final S:Ljava/lang/String; = "anchorWidth"

.field private static final Z:Ljava/lang/String; = "JsbStartComplianceActivity"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "pps.advertiserinfo.show"

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/ag;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public execute(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 7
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

    if-eqz p1, :cond_2a

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_2a

    :cond_9
    const/4 v0, 0x1

    :try_start_a
    new-instance v1, Lcom/huawei/hms/ads/ao$a;

    iget-object v2, p0, Lcom/huawei/hms/ads/ag;->Code:Ljava/lang/String;

    invoke-direct {v1, p1, p2, p3, v2}, Lcom/huawei/hms/ads/ao$a;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2, v0, v1}, Lcom/huawei/hms/ads/ag;->Code(Landroid/content/Context;Ljava/lang/String;ZLcom/huawei/hms/ads/ac;)V
    :try_end_14
    .catchall {:try_start_a .. :try_end_14} :catchall_15

    return-void

    :catchall_15
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array p2, v0, [Ljava/lang/Object;

    const/4 p3, 0x0

    aput-object p1, p2, p3

    const-string p1, "JsbStartComplianceActivity"

    const-string p3, "execute ex: %s"

    invoke-static {p1, p3, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2a
    :goto_2a
    return-void
.end method

###### Class com.huawei.hms.ads.ao.a (com.huawei.hms.ads.ao$a)
.class public Lcom/huawei/hms/ads/ao$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/ac;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private Code:Landroid/content/Context;

.field private I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private V:Ljava/lang/String;

.field private Z:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/hms/ads/ao$a;->Code:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/hms/ads/ao$a;->V:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/hms/ads/ao$a;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iput-object p4, p0, Lcom/huawei/hms/ads/ao$a;->Z:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 13

    const-string v0, "JsbStartComplianceActivity"

    if-eqz p1, :cond_e

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aK()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_13

    :cond_e
    const-string v1, "content is null or compliance is null."

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :cond_13
    const/4 v1, 0x0

    const/4 v2, 0x1

    :try_start_15
    new-instance v3, Lorg/json/JSONObject;

    iget-object v4, p0, Lcom/huawei/hms/ads/ao$a;->V:Ljava/lang/String;

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v4, "anchorViewX"

    const/4 v5, -0x1

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    const-string v6, "anchorViewY"

    invoke-virtual {v3, v6, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    if-eq v5, v4, :cond_2d

    if-ne v5, v6, :cond_32

    :cond_2d
    const-string v7, "invalid anchor loc"

    invoke-static {v0, v7}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :cond_32
    const-string v7, "anchorWidth"

    invoke-virtual {v3, v7, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    const-string v8, "anchorHeight"

    invoke-virtual {v3, v8, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    if-eq v5, v7, :cond_42

    if-ne v5, v3, :cond_47

    :cond_42
    const-string v5, "invalid anchor size"

    invoke-static {v0, v5}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :cond_47
    filled-new-array {v4, v6}, [I

    move-result-object v5

    filled-new-array {v7, v3}, [I

    move-result-object v8

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v9

    if-eqz v9, :cond_7a

    const-string v9, "parse param complete, anchor loc (%s, %s), anchor size (%s, %s)"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v10, 0x4

    new-array v10, v10, [Ljava/lang/Object;

    aput-object v4, v10, v1

    aput-object v6, v10, v2

    const/4 v4, 0x2

    aput-object v7, v10, v4

    const/4 v4, 0x3

    aput-object v3, v10, v4

    invoke-static {v0, v9, v10}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_7a

    :catchall_78
    move-exception p1

    goto :goto_8c

    :cond_7a
    :goto_7a
    new-instance v3, Lcom/huawei/hms/ads/ao$b;

    iget-object v4, p0, Lcom/huawei/hms/ads/ao$a;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v6, p0, Lcom/huawei/hms/ads/ao$a;->Z:Ljava/lang/String;

    invoke-direct {v3, v4, v6}, Lcom/huawei/hms/ads/ao$b;-><init>(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/activity/ComplianceActivity;->Code(Lcom/huawei/openalliance/ad/activity/b;)V

    iget-object v3, p0, Lcom/huawei/hms/ads/ao$a;->Code:Landroid/content/Context;

    invoke-static {v3, v5, v8, p1, v2}, Lcom/huawei/openalliance/ad/activity/ComplianceActivity;->Code(Landroid/content/Context;[I[ILcom/huawei/openalliance/ad/inter/data/AdContentData;Z)V
    :try_end_8b
    .catchall {:try_start_15 .. :try_end_8b} :catchall_78

    return-void

    :goto_8c
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v1

    const-string p1, "parse param ex: %s"

    invoke-static {v0, p1, v2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

###### Class com.huawei.hms.ads.ao.b (com.huawei.hms.ads.ao$b)
.class Lcom/huawei/hms/ads/ao$b;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/activity/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private Code:Ljava/lang/String;

.field private V:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/hms/ads/ao$b;->V:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iput-object p2, p0, Lcom/huawei/hms/ads/ao$b;->Code:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 6

    const-string v0, "JsbStartComplianceActivity"

    const-string v1, "onActivityShow"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/ao$b;->V:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v1, p0, Lcom/huawei/hms/ads/ao$b;->Code:Ljava/lang/String;

    const/16 v2, 0x1389

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    const/16 v4, 0x3e8

    invoke-static {v0, v1, v4, v2, v3}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void
.end method

.method public V()V
    .registers 6

    const-string v0, "JsbStartComplianceActivity"

    const-string v1, "onActivityFinish"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/ao$b;->V:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v1, p0, Lcom/huawei/hms/ads/ao$b;->Code:Ljava/lang/String;

    const/16 v2, 0x138a

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    const/16 v4, 0x3e8

    invoke-static {v0, v1, v4, v2, v3}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    invoke-static {}, Lcom/huawei/openalliance/ad/activity/ComplianceActivity;->S()V

    return-void
.end method
