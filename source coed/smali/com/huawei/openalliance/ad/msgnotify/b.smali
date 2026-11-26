###### Class com.huawei.openalliance.ad.msgnotify.b (com.huawei.openalliance.ad.msgnotify.b)
.class public Lcom/huawei/openalliance/ad/msgnotify/b;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Ljava/lang/String; = "MessageNotifyManager"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static Code()Ljava/lang/Object;
    .registers 3

    :try_start_0
    const-class v0, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;

    const-string v1, "getInstance"

    const/4 v2, 0x0

    invoke-static {v2, v0, v1, v2, v2}, Lcom/huawei/openalliance/ad/utils/aq;->Code(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    return-object v0

    :catchall_a
    const-string v0, "MessageNotifyManager"

    const-string v1, "get inner msg notify"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/msgnotify/a;->Code()Lcom/huawei/openalliance/ad/msgnotify/a;

    move-result-object v0

    return-object v0
.end method

.method public static Code(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/msgnotify/b;->I(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/w;->B(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_c

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/msgnotify/b;->V(Landroid/content/Context;Ljava/lang/String;)V

    :cond_c
    return-void
.end method

.method public static Code(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;)V
    .registers 11

    const-string v0, "MessageNotifyManager"

    const-string v1, "notifyMessage via hard link"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/msgnotify/b;->Code()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_3c

    instance-of v1, v0, Lcom/huawei/openalliance/ad/msgnotify/a;

    if-eqz v1, :cond_17

    check-cast v0, Lcom/huawei/openalliance/ad/msgnotify/a;

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/msgnotify/a;->Code(Ljava/lang/String;Landroid/content/Intent;)V

    return-void

    :cond_17
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x3

    new-array v3, v2, [Ljava/lang/Class;

    const/4 v4, 0x0

    const-class v5, Ljava/lang/String;

    aput-object v5, v3, v4

    const/4 v6, 0x1

    aput-object v5, v3, v6

    const-class v5, Landroid/content/Intent;

    const/4 v7, 0x2

    aput-object v5, v3, v7

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p0, v2, v4

    aput-object p1, v2, v6

    aput-object p2, v2, v7

    const-string p0, "notifyMessage"

    invoke-static {v0, v1, p0, v3, v2}, Lcom/huawei/openalliance/ad/utils/aq;->Code(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3c
    return-void
.end method

.method public static Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;)V
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/huawei/openalliance/ad/msgnotify/b;->I(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;)V
    .registers 6

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/w;->B(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_22

    const-string v0, "MessageNotifyManager"

    const-string v1, "notifyMessage via aidl"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1, p2, p3}, Lcom/huawei/openalliance/ad/msgnotify/c;->Code(Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_21

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object p0

    const-string p2, "message_notify_send"

    const/4 p3, 0x0

    invoke-virtual {p0, p2, p1, p3, p3}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    :cond_21
    return-void

    :cond_22
    invoke-static {p0, p2, p3}, Lcom/huawei/openalliance/ad/msgnotify/b;->Code(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;)V

    return-void
.end method

.method private static I(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5

    const-string v0, "unregisterAllNotify via aidl"

    const-string v1, "MessageNotifyManager"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_c
    const-string v2, "msg_name"

    invoke-virtual {v0, v2, p1}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "msg_action"

    const-string v2, "msg_unregister"

    invoke-virtual {v0, p1, v2}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object p0

    const-string p1, "message_notify_handler"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v0, v2, v2}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V
    :try_end_26
    .catch Lorg/json/JSONException; {:try_start_c .. :try_end_26} :catch_27

    return-void

    :catch_27
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const-string p1, "unregisterAllNotify "

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static I(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;)V
    .registers 6

    const-string v0, "registerNotifyViaAidl"

    const-string v1, "MessageNotifyManager"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_c
    const-string v2, "msg_name"

    invoke-virtual {v0, v2, p1}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "msg_action"

    const-string v2, "msg_register"

    invoke-virtual {v0, p1, v2}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object p0

    const-string p1, "message_notify_handler"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/huawei/openalliance/ad/msgnotify/b$1;

    invoke-direct {v2, p2}, Lcom/huawei/openalliance/ad/msgnotify/b$1;-><init>(Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;)V

    const-class p2, Ljava/lang/String;

    invoke-virtual {p0, p1, v0, v2, p2}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V
    :try_end_2c
    .catch Lorg/json/JSONException; {:try_start_c .. :try_end_2c} :catch_2d

    return-void

    :catch_2d
    move-exception p0

    const/4 p1, 0x5

    const-string p2, "registerNotify "

    invoke-static {p1, v1, p2, p0}, Lcom/huawei/hms/ads/ex;->Code(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static V(Landroid/content/Context;Ljava/lang/String;)V
    .registers 9

    const-string v0, "MessageNotifyManager"

    const-string v1, "unregisterAllNotify via hard link"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/msgnotify/b;->Code()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_35

    instance-of v1, v0, Lcom/huawei/openalliance/ad/msgnotify/a;

    if-eqz v1, :cond_17

    check-cast v0, Lcom/huawei/openalliance/ad/msgnotify/a;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/msgnotify/a;->Code(Ljava/lang/String;)V

    return-void

    :cond_17
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Class;

    const/4 v4, 0x0

    const-class v5, Ljava/lang/String;

    aput-object v5, v3, v4

    const/4 v6, 0x1

    aput-object v5, v3, v6

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p0, v2, v4

    aput-object p1, v2, v6

    const-string p0, "unregisterAll"

    invoke-static {v0, v1, p0, v3, v2}, Lcom/huawei/openalliance/ad/utils/aq;->Code(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_35
    return-void
.end method

.method public static V(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;)V
    .registers 11

    const-string v0, "MessageNotifyManager"

    if-eqz p0, :cond_48

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_48

    if-nez p2, :cond_d

    goto :goto_48

    :cond_d
    const-string v1, "registerNotifyViaHardLink"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/msgnotify/b;->Code()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_47

    instance-of v1, v0, Lcom/huawei/openalliance/ad/msgnotify/a;

    if-eqz v1, :cond_22

    check-cast v0, Lcom/huawei/openalliance/ad/msgnotify/a;

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/msgnotify/a;->Code(Ljava/lang/String;Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;)V

    return-void

    :cond_22
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x3

    new-array v3, v2, [Ljava/lang/Class;

    const/4 v4, 0x0

    const-class v5, Ljava/lang/String;

    aput-object v5, v3, v4

    const/4 v6, 0x1

    aput-object v5, v3, v6

    const-class v5, Ljava/lang/Object;

    const/4 v7, 0x2

    aput-object v5, v3, v7

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p0, v2, v4

    aput-object p1, v2, v6

    aput-object p2, v2, v7

    const-string p0, "registerNotifyCallbackFromSdk"

    invoke-static {v0, v1, p0, v3, v2}, Lcom/huawei/openalliance/ad/utils/aq;->Code(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_47
    return-void

    :cond_48
    :goto_48
    const-string p0, "registerNotifyViaHardLink some param is empty"

    invoke-static {v0, p0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.msgnotify.b.AnonymousClass1 (com.huawei.openalliance.ad.msgnotify.b$1)
.class final Lcom/huawei/openalliance/ad/msgnotify/b$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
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
.field final synthetic Code:Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/msgnotify/b$1;->Code:Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRemoteCallResult(Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/CallResult<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object p1, p0, Lcom/huawei/openalliance/ad/msgnotify/b$1;->Code:Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;

    if-eqz p1, :cond_3d

    if-eqz p2, :cond_3d

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getCode()I

    move-result p1

    const/16 v0, 0xc8

    if-ne p1, v0, :cond_3d

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/msgnotify/c;->Code(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_3d

    new-instance p2, Lcom/huawei/openalliance/ad/utils/SafeIntent;

    invoke-direct {p2, p1}, Lcom/huawei/openalliance/ad/utils/SafeIntent;-><init>(Landroid/content/Intent;)V

    const-string p1, "msg_name"

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/utils/SafeIntent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "receive msg: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MessageNotifyManager"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/msgnotify/b$1;->Code:Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;->onMessageNotify(Ljava/lang/String;Landroid/content/Intent;)V

    :cond_3d
    return-void
.end method
