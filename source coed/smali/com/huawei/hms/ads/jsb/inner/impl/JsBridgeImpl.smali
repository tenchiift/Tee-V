###### Class com.huawei.hms.ads.jsb.inner.impl.JsBridgeImpl (com.huawei.hms.ads.jsb.inner.impl.JsBridgeImpl)
.class public Lcom/huawei/hms/ads/jsb/inner/impl/JsBridgeImpl;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/hms/ads/jsb/inner/impl/JsBridgeImpl$a;
    }
.end annotation


# static fields
.field private static final Code:Ljava/lang/String; = "JsBridgeImpl"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic Code(Landroid/content/Context;Lcom/huawei/hms/ads/ad;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 5

    invoke-static {p0, p1, p2, p3, p4}, Lcom/huawei/hms/ads/jsb/inner/impl/JsBridgeImpl;->V(Landroid/content/Context;Lcom/huawei/hms/ads/ad;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V

    return-void
.end method

.method private static V(Landroid/content/Context;Lcom/huawei/hms/ads/ad;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/huawei/hms/ads/ad;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x1

    const/16 v1, 0x3f3

    const-string v2, "JsBridgeImpl"

    if-eqz p1, :cond_88

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "call method: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_2c

    invoke-static {p3}, Lcom/huawei/openalliance/ad/utils/bf;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-array v5, v0, [Ljava/lang/Object;

    aput-object v3, v5, v4

    const-string v3, "param: %s"

    invoke-static {v2, v3, v5}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2c
    :try_start_2c
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p3, "content"

    invoke-virtual {v3, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-string v5, "url"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {p1, v5}, Lcom/huawei/hms/ads/ad;->Code(Ljava/lang/String;)V

    const-string v5, "cid"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3}, Lcom/huawei/hms/ads/ad;->V(Ljava/lang/String;)V

    nop
    :try_end_4a
    .catchall {:try_start_2c .. :try_end_4a} :catchall_4b

    return-void

    :catchall_4b
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x2

    new-array p3, p3, [Ljava/lang/Object;

    aput-object p2, p3, v4

    aput-object p1, p3, v0

    const-string p1, "call method %s, ex: %s"

    invoke-static {v2, p1, p3}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ":"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p4, p2, v1, p1, v0}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    const/4 p1, 0x3

    invoke-static {p1, p0}, Lcom/huawei/hms/ads/ex;->Code(ILjava/lang/Throwable;)V

    return-void

    :cond_88
    const-string p0, "api for "

    const-string p1, " is not found"

    invoke-static {p0, p2, p1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "call "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p4, p2, v1, p0, v0}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void
.end method

.method public static initConfig(Landroid/content/Context;Lcom/huawei/hms/ads/jsb/JsbConfig;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    invoke-static {p0}, Lcom/huawei/hms/ads/jsb/a;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/jsb/a;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/huawei/hms/ads/jsb/a;->Code(Lcom/huawei/hms/ads/jsb/JsbConfig;)V

    return-void
.end method

.method public static invoke(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 11
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    const-string v0, "call api: "

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "call method : "

    const-string v3, "code"

    const-string v4, "JsBridgeImpl"

    const/16 v5, 0x3f3

    if-eqz p0, :cond_4b

    :try_start_11
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_18

    goto :goto_4b

    :cond_18
    invoke-static {}, Lcom/huawei/hms/ads/ai;->Code()Lcom/huawei/hms/ads/ai;

    move-result-object v6

    invoke-virtual {v6, p1}, Lcom/huawei/hms/ads/ai;->Code(Ljava/lang/String;)Lcom/huawei/hms/ads/ad;

    move-result-object v6

    if-eqz v6, :cond_49

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p2, "content"

    invoke-virtual {v0, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-interface {v6, p0, p2}, Lcom/huawei/hms/ads/ad;->Code(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const/16 v5, 0x3e8

    goto :goto_98

    :catchall_47
    move-exception p0

    goto :goto_5f

    :cond_49
    const/4 p0, 0x0

    goto :goto_98

    :cond_4b
    :goto_4b
    const-string p0, "param is invalid, please check it!"

    invoke-static {v4, p0}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "msg"

    const-string p2, "invalid params"

    invoke-virtual {v1, p0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v1, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_5e
    .catchall {:try_start_11 .. :try_end_5e} :catchall_47

    return-object p0

    :goto_5f
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {v4, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "call "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ":"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_98
    :try_start_98
    invoke-virtual {v1, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "data"

    invoke-virtual {v1, p1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_a0
    .catchall {:try_start_98 .. :try_end_a0} :catchall_a1

    goto :goto_a5

    :catchall_a1
    move-exception p0

    invoke-static {v2, v4, p0}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_a5
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static invoke(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V
    .registers 11
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/Class<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p0, :cond_8

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p4

    if-eqz p4, :cond_b

    :cond_8
    move-object v3, p1

    move-object v5, p3

    goto :goto_3c

    :cond_b
    invoke-static {}, Lcom/huawei/hms/ads/ai;->Code()Lcom/huawei/hms/ads/ai;

    move-result-object p4

    invoke-virtual {p4, p1}, Lcom/huawei/hms/ads/ai;->Code(Ljava/lang/String;)Lcom/huawei/hms/ads/ad;

    move-result-object v2

    sget-object p4, Lcom/huawei/openalliance/ad/utils/g$a;->Code:Lcom/huawei/openalliance/ad/utils/g$a;

    if-eqz v2, :cond_2b

    invoke-interface {v2}, Lcom/huawei/hms/ads/ad;->Code()Lcom/huawei/openalliance/ad/utils/g$a;

    move-result-object p4

    invoke-static {}, Lcom/huawei/hms/ads/ai;->Code()Lcom/huawei/hms/ads/ai;

    move-result-object v0

    invoke-virtual {v0, p1, p0}, Lcom/huawei/hms/ads/ai;->Code(Ljava/lang/String;Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2b

    move-object v0, p0

    check-cast v0, Landroid/app/Activity;

    invoke-interface {v2, v0}, Lcom/huawei/hms/ads/ad;->Code(Landroid/app/Activity;)V

    :cond_2b
    new-instance v0, Lcom/huawei/hms/ads/jsb/inner/impl/JsBridgeImpl$a;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/huawei/hms/ads/jsb/inner/impl/JsBridgeImpl$a;-><init>(Landroid/content/Context;Lcom/huawei/hms/ads/ad;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V

    const/4 p0, 0x0

    invoke-static {v0, p4, p0}, Lcom/huawei/openalliance/ad/utils/g;->Code(Ljava/lang/Runnable;Lcom/huawei/openalliance/ad/utils/g$a;Z)V

    return-void

    :goto_3c
    const-string p0, "JsBridgeImpl"

    const-string p1, "param is invalid, please check it!"

    invoke-static {p0, p1}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    const/4 p1, 0x1

    const/16 p2, 0x3e9

    invoke-static {v5, v3, p2, p0, p1}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void
.end method

###### Class com.huawei.hms.ads.jsb.inner.impl.JsBridgeImpl.a (com.huawei.hms.ads.jsb.inner.impl.JsBridgeImpl$a)
.class Lcom/huawei/hms/ads/jsb/inner/impl/JsBridgeImpl$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/lang/Runnable;"
    }
.end annotation


# instance fields
.field private B:Lcom/huawei/hms/ads/ad;

.field private final Code:Landroid/content/Context;

.field private final I:Ljava/lang/String;

.field private final V:Ljava/lang/String;

.field private final Z:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/hms/ads/ad;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/huawei/hms/ads/ad;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/hms/ads/jsb/inner/impl/JsBridgeImpl$a;->Code:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/hms/ads/jsb/inner/impl/JsBridgeImpl$a;->V:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/hms/ads/jsb/inner/impl/JsBridgeImpl$a;->I:Ljava/lang/String;

    iput-object p5, p0, Lcom/huawei/hms/ads/jsb/inner/impl/JsBridgeImpl$a;->Z:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iput-object p2, p0, Lcom/huawei/hms/ads/jsb/inner/impl/JsBridgeImpl$a;->B:Lcom/huawei/hms/ads/ad;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/jsb/inner/impl/JsBridgeImpl$a;->Code:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/jsb/inner/impl/JsBridgeImpl$a;->B:Lcom/huawei/hms/ads/ad;

    iget-object v2, p0, Lcom/huawei/hms/ads/jsb/inner/impl/JsBridgeImpl$a;->V:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/hms/ads/jsb/inner/impl/JsBridgeImpl$a;->I:Ljava/lang/String;

    iget-object v4, p0, Lcom/huawei/hms/ads/jsb/inner/impl/JsBridgeImpl$a;->Z:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/huawei/hms/ads/jsb/inner/impl/JsBridgeImpl;->Code(Landroid/content/Context;Lcom/huawei/hms/ads/ad;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V

    return-void
.end method
