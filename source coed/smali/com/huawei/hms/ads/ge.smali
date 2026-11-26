###### Class com.huawei.hms.ads.ge (com.huawei.hms.ads.ge)
.class public Lcom/huawei/hms/ads/ge;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/gi;


# static fields
.field public static final Code:Ljava/lang/String; = "appInfo"

.field public static final I:Ljava/lang/String; = "downloadSource"

.field public static final V:Ljava/lang/String; = "contentRecord"

.field private static final Z:Ljava/lang/String; = "AppNotificationBaseAction"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 9

    const-string v0, "AppNotificationBaseAction"

    const-string v1, "packageName may be illegal:"

    :try_start_4
    const-string v2, "appInfo"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    const-string v3, "contentRecord"

    invoke-virtual {p2, v3}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v3

    check-cast v3, Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const-string v4, "downloadSource"

    const/4 v5, 0x1

    invoke-virtual {p2, v4, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    if-eqz v2, :cond_6b

    if-eqz v3, :cond_6b

    invoke-static {p1}, Lcom/huawei/hms/ads/gj;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/gj;

    move-result-object v4

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/huawei/hms/ads/gj;->I(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_40

    invoke-virtual {p0, p1, v2, v3, p2}, Lcom/huawei/hms/ads/ge;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/inter/data/AdContentData;I)V

    invoke-static {p1}, Lcom/huawei/hms/ads/gj;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/gj;

    move-result-object p1

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/hms/ads/gj;->V(Ljava/lang/String;)V

    return-void

    :catchall_3c
    move-exception p1

    goto :goto_54

    :catch_3e
    move-exception p1

    goto :goto_5a

    :cond_40
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_53
    .catch Ljava/lang/IllegalStateException; {:try_start_4 .. :try_end_53} :catch_3e
    .catchall {:try_start_4 .. :try_end_53} :catchall_3c

    return-void

    :goto_54
    const-string p2, "AppNotificationBaseAction.onReceive Exception:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_6b

    :goto_5a
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "AppNotificationBaseAction.onReceive IllegalStateException:"

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6b
    :goto_6b
    return-void
.end method

.method public Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/inter/data/AdContentData;I)V
    .registers 5

    const-string p1, "AppNotificationBaseAction"

    const-string p2, "do nothing at base action!"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
