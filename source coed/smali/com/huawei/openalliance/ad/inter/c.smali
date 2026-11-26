###### Class com.huawei.openalliance.ad.inter.c (com.huawei.openalliance.ad.inter.c)
.class public Lcom/huawei/openalliance/ad/inter/c;
.super Landroid/content/BroadcastReceiver;


# instance fields
.field private F:Lcom/huawei/hms/ads/ec;

.field private S:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/c;->S:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/c;->F:Lcom/huawei/hms/ads/ec;

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/inter/c;Lorg/json/JSONObject;)Lcom/huawei/openalliance/ad/inter/data/AdContentData;
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/inter/c;->Code(Lorg/json/JSONObject;)Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object p0

    return-object p0
.end method

.method private Code(Lorg/json/JSONObject;)Lcom/huawei/openalliance/ad/inter/data/AdContentData;
    .registers 9

    const-string v0, "ExLinkedSplashReceiver"

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :try_start_5
    const-string v4, "contentRecord"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-class v5, Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    new-array v6, v2, [Ljava/lang/Class;

    invoke-static {v4, v5, v6}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/huawei/openalliance/ad/inter/data/AdContentData;
    :try_end_15
    .catchall {:try_start_5 .. :try_end_15} :catchall_32

    :try_start_15
    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v3

    if-eqz v3, :cond_2c

    const-string v3, " adContent content=%s"

    invoke-static {v4}, Lcom/huawei/openalliance/ad/utils/bf;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-array v6, v1, [Ljava/lang/Object;

    aput-object v4, v6, v2

    invoke-static {v0, v3, v6}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_2c

    :catchall_29
    move-exception p1

    move-object v3, v5

    goto :goto_33

    :cond_2c
    :goto_2c
    if-eqz v5, :cond_31

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/inter/c;->V(Lorg/json/JSONObject;)V
    :try_end_31
    .catchall {:try_start_15 .. :try_end_31} :catchall_29

    :cond_31
    return-object v5

    :catchall_32
    move-exception p1

    :goto_33
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v2

    const-string p1, "handleResponse exception: %s"

    invoke-static {v0, p1, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v3
.end method

.method private Code()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/c;->S:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ipc/d;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/d;

    move-result-object v0

    const-string v1, "showSplash"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2, v2}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/inter/c;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/inter/c;->Code()V

    return-void
.end method

.method private V(Lorg/json/JSONObject;)V
    .registers 8

    const-string v0, "splash_skip_area"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    const-string v1, "globalSwitch"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v1

    if-eqz v1, :cond_30

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const-string v1, "ExLinkedSplashReceiver"

    const-string v5, "splashSkipArea=%s"

    invoke-static {v1, v5, v3}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bf;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v3, v2, v4

    const-string v3, "globalSwitch=%s"

    invoke-static {v1, v3, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_30
    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/c;->F:Lcom/huawei/hms/ads/ec;

    if-eqz v1, :cond_3c

    invoke-virtual {v1, v0}, Lcom/huawei/hms/ads/ec;->C(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/c;->F:Lcom/huawei/hms/ads/ec;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/ec;->I(Ljava/lang/String;)V

    :cond_3c
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 16

    const-string v0, "ExLinkedSplashReceiver"

    if-nez p2, :cond_6

    goto/16 :goto_c0

    :cond_6
    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_8
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    const-string v4, "com.huawei.hms.EXSPLASH_START_LINKED"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c0

    const-string v3, "receiver exlinkedsplash action"

    invoke-static {v0, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "exsplash_slogan_start_time"

    const-wide/16 v4, 0x0

    invoke-virtual {p2, v3, v4, v5}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const-string v6, "exsplash_slogan_show_time"

    invoke-virtual {p2, v6, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v6

    const-string v7, "linked_content_id"

    invoke-virtual {p2, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "linked_content_slotId"

    invoke-virtual {p2, v8}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "exsplash_redundancy_time"

    invoke-virtual {p2, v9, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v9

    const-string v10, "ExLinkedSplashReceiver, startTime: %s, showTime: %s, contentId: %s"

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/4 v12, 0x3

    new-array v12, v12, [Ljava/lang/Object;

    aput-object v5, v12, v2

    aput-object v11, v12, v1

    const/4 v5, 0x2

    aput-object v7, v12, v5

    invoke-static {v0, v10, v12}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p1, p2}, Landroid/content/Context;->removeStickyBroadcast(Landroid/content/Intent;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/inter/c;->F:Lcom/huawei/hms/ads/ec;

    if-eqz p2, :cond_6c

    invoke-virtual {p2, v3, v4}, Lcom/huawei/hms/ads/ec;->V(J)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/inter/c;->F:Lcom/huawei/hms/ads/ec;

    invoke-virtual {p2, v6}, Lcom/huawei/hms/ads/ec;->Z(I)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/inter/c;->F:Lcom/huawei/hms/ads/ec;

    invoke-virtual {p2, v7}, Lcom/huawei/hms/ads/ec;->V(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/inter/c;->F:Lcom/huawei/hms/ads/ec;

    invoke-virtual {p2, v9}, Lcom/huawei/hms/ads/ec;->B(I)V

    goto :goto_6c

    :catchall_6a
    move-exception p1

    goto :goto_a6

    :cond_6c
    :goto_6c
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "content_id"

    invoke-virtual {p2, v3, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "package_name"

    iget-object v4, p0, Lcom/huawei/openalliance/ad/inter/c;->S:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "is_old_fat"

    invoke-virtual {p2, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_91

    const-string v3, "slotid"

    invoke-virtual {p2, v3, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_91
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ipc/d;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/d;

    move-result-object v3

    const-string v4, "reqLinkedVideo"

    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    new-instance v5, Lcom/huawei/openalliance/ad/inter/c$1;

    invoke-direct {v5, p0, p1}, Lcom/huawei/openalliance/ad/inter/c$1;-><init>(Lcom/huawei/openalliance/ad/inter/c;Landroid/content/Context;)V

    const-class p1, Ljava/lang/String;

    invoke-virtual {v3, v4, p2, v5, p1}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V
    :try_end_a5
    .catch Lorg/json/JSONException; {:try_start_8 .. :try_end_a5} :catch_b8
    .catchall {:try_start_8 .. :try_end_a5} :catchall_6a

    return-void

    :goto_a6
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array p2, v1, [Ljava/lang/Object;

    aput-object p1, p2, v2

    const-string p1, "reqLinkedVideo exception: %s"

    invoke-static {v0, p1, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_c0

    :catch_b8
    const-string p1, "reqExLinkedVideo JSONException"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/inter/c;->Code()V

    :cond_c0
    :goto_c0
    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.c.AnonymousClass1 (com.huawei.openalliance.ad.inter.c$1)
.class Lcom/huawei/openalliance/ad/inter/c$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic Code:Landroid/content/Context;

.field final synthetic V:Lcom/huawei/openalliance/ad/inter/c;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/c;Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/c$1;->V:Lcom/huawei/openalliance/ad/inter/c;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/inter/c$1;->Code:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRemoteCallResult(Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/CallResult<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getCode()I

    move-result p1

    const/16 v0, 0xc8

    const-string v1, "ExLinkedSplashReceiver"

    if-ne p1, v0, :cond_59

    const-string p1, "reqExLinkedVideo success"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_f
    new-instance p1, Lorg/json/JSONObject;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-direct {p1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/inter/c$1;->V:Lcom/huawei/openalliance/ad/inter/c;

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/inter/c;->Code(Lcom/huawei/openalliance/ad/inter/c;Lorg/json/JSONObject;)Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object p1

    if-eqz p1, :cond_4d

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->C(Z)V

    invoke-static {p1}, Lcom/huawei/hms/ads/ji;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lcom/huawei/openalliance/ad/inter/data/l;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/inter/data/l;->Code(Z)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/inter/c$1;->Code:Landroid/content/Context;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/inter/g;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/h;

    move-result-object p2

    invoke-interface {p2}, Lcom/huawei/openalliance/ad/inter/h;->C()Lcom/huawei/openalliance/ad/inter/listeners/f;

    move-result-object p2

    if-eqz p2, :cond_42

    new-instance v2, Lcom/huawei/openalliance/ad/inter/c$1$1;

    invoke-direct {v2, p0, p2, v0, p1}, Lcom/huawei/openalliance/ad/inter/c$1$1;-><init>(Lcom/huawei/openalliance/ad/inter/c$1;Lcom/huawei/openalliance/ad/inter/listeners/f;Lcom/huawei/openalliance/ad/inter/data/l;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    return-void

    :cond_42
    const-string p1, "exSplashCallback is null"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :goto_47
    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/c$1;->V:Lcom/huawei/openalliance/ad/inter/c;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/inter/c;->Code(Lcom/huawei/openalliance/ad/inter/c;)V

    return-void

    :cond_4d
    const-string p1, "content is null"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_52
    .catch Lorg/json/JSONException; {:try_start_f .. :try_end_52} :catch_53

    goto :goto_47

    :catch_53
    const-string p1, "reqLinkedVideo onRemoteCallResult JSONException "

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_59
    const-string p1, "call reqExLinked failed"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/c$1;->V:Lcom/huawei/openalliance/ad/inter/c;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/inter/c;->Code(Lcom/huawei/openalliance/ad/inter/c;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.c.AnonymousClass1.RunnableC01431 (com.huawei.openalliance.ad.inter.c$1$1)
.class Lcom/huawei/openalliance/ad/inter/c$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/inter/listeners/f;

.field final synthetic I:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

.field final synthetic V:Lcom/huawei/openalliance/ad/inter/data/l;

.field final synthetic Z:Lcom/huawei/openalliance/ad/inter/c$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/c$1;Lcom/huawei/openalliance/ad/inter/listeners/f;Lcom/huawei/openalliance/ad/inter/data/l;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/c$1$1;->Z:Lcom/huawei/openalliance/ad/inter/c$1;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/inter/c$1$1;->Code:Lcom/huawei/openalliance/ad/inter/listeners/f;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/inter/c$1$1;->V:Lcom/huawei/openalliance/ad/inter/data/l;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/inter/c$1$1;->I:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/c$1$1;->Code:Lcom/huawei/openalliance/ad/inter/listeners/f;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/c$1$1;->V:Lcom/huawei/openalliance/ad/inter/data/l;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/inter/listeners/f;->Code(Lcom/huawei/openalliance/ad/inter/data/l;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "ExLinkedSplashReceiver"

    const-string v3, "onReceive, isCanDisplay: %s"

    invoke-static {v1, v3, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-nez v0, :cond_48

    const-string v0, "isCanDisplay false, start show normal splash. "

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/c$1$1;->Z:Lcom/huawei/openalliance/ad/inter/c$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/inter/c$1;->V:Lcom/huawei/openalliance/ad/inter/c;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/c;->Code(Lcom/huawei/openalliance/ad/inter/c;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/c$1$1;->V:Lcom/huawei/openalliance/ad/inter/data/l;

    if-eqz v0, :cond_38

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/l;->L()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/c$1$1;->V:Lcom/huawei/openalliance/ad/inter/data/l;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/l;->n()Ljava/lang/String;

    move-result-object v1

    move-object v3, v0

    move-object v2, v1

    goto :goto_3b

    :cond_38
    const/4 v0, 0x0

    move-object v2, v0

    move-object v3, v2

    :goto_3b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/c$1$1;->Z:Lcom/huawei/openalliance/ad/inter/c$1;

    iget-object v1, v0, Lcom/huawei/openalliance/ad/inter/c$1;->Code:Landroid/content/Context;

    iget-object v6, p0, Lcom/huawei/openalliance/ad/inter/c$1$1;->I:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const-string v7, "82"

    const-wide/16 v4, 0x0

    invoke-static/range {v1 .. v7}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;)V

    :cond_48
    return-void
.end method
