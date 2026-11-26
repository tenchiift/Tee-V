###### Class com.unity3d.services.store.gpbl.bridges.billingclient.v8.ProductDetailsBridge (com.unity3d.services.store.gpbl.bridges.billingclient.v8.ProductDetailsBridge)
.class public final Lcom/unity3d/services/store/gpbl/bridges/billingclient/v8/ProductDetailsBridge;
.super Lcom/unity3d/services/core/reflection/GenericBridge;

# interfaces
.implements Lcom/unity3d/services/store/gpbl/BillingOriginalJsonResponse;


# static fields
.field public static final Companion:Lcom/unity3d/services/store/gpbl/bridges/billingclient/v8/ProductDetailsBridge$Companion;

.field private static final TO_STRING_METHOD:Ljava/lang/String; = "toString"


# instance fields
.field private final internalRef:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/unity3d/services/store/gpbl/bridges/billingclient/v8/ProductDetailsBridge$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/unity3d/services/store/gpbl/bridges/billingclient/v8/ProductDetailsBridge$Companion;-><init>(Lkotlin/jvm/internal/g;)V

    sput-object v0, Lcom/unity3d/services/store/gpbl/bridges/billingclient/v8/ProductDetailsBridge;->Companion:Lcom/unity3d/services/store/gpbl/bridges/billingclient/v8/ProductDetailsBridge$Companion;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;)V
    .registers 6

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    new-instance v2, Lcc/j;

    const-string v3, "toString"

    invoke-direct {v2, v3, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x1

    new-array v1, v1, [Lcc/j;

    aput-object v2, v1, v0

    invoke-static {v1}, Ldc/b0;->e([Lcc/j;)Ljava/util/HashMap;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/unity3d/services/core/reflection/GenericBridge;-><init>(Ljava/util/Map;)V

    iput-object p1, p0, Lcom/unity3d/services/store/gpbl/bridges/billingclient/v8/ProductDetailsBridge;->internalRef:Ljava/lang/Object;

    return-void
.end method

.method private final parseOriginalJson(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    :try_start_0
    const-string v0, "jsonString=\'"

    const/4 v1, 0x6

    const/4 v2, 0x0

    invoke-static {p1, v0, v2, v2, v1}, Lxc/n;->H(Ljava/lang/CharSequence;Ljava/lang/String;IZI)I

    move-result v0

    add-int/lit8 v0, v0, 0xc

    const-string v3, "\', parsedJson="

    invoke-static {p1, v3, v2, v2, v1}, Lxc/n;->H(Ljava/lang/CharSequence;Ljava/lang/String;IZI)I

    move-result v1

    const/4 v3, 0x1

    if-gt v3, v0, :cond_22

    if-ge v0, v1, :cond_22

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    const-string v0, "\\/"

    const-string v1, "/"

    invoke-static {p1, v0, v1, v2}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_21} :catch_22

    return-object p1

    :catch_22
    :cond_22
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public getClassName()Ljava/lang/String;
    .registers 2

    const-string v0, "com.android.billingclient.api.ProductDetails"

    return-object v0
.end method

.method public getOriginalJson()Lorg/json/JSONObject;
    .registers 3

    :try_start_0
    invoke-virtual {p0}, Lcom/unity3d/services/store/gpbl/bridges/billingclient/v8/ProductDetailsBridge;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/unity3d/services/store/gpbl/bridges/billingclient/v8/ProductDetailsBridge;->parseOriginalJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_10

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    return-object v1

    :cond_10
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V
    :try_end_15
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_15} :catch_16

    return-object v0

    :catch_16
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/unity3d/services/store/gpbl/bridges/billingclient/v8/ProductDetailsBridge;->internalRef:Ljava/lang/Object;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "toString"

    invoke-virtual {p0, v2, v0, v1}, Lcom/unity3d/services/core/reflection/GenericBridge;->callNonVoidMethod(Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

###### Class com.unity3d.services.store.gpbl.bridges.billingclient.v8.ProductDetailsBridge.Companion (com.unity3d.services.store.gpbl.bridges.billingclient.v8.ProductDetailsBridge$Companion)
.class public final Lcom/unity3d/services/store/gpbl/bridges/billingclient/v8/ProductDetailsBridge$Companion;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/g;)V
    .registers 2

    invoke-direct {p0}, Lcom/unity3d/services/store/gpbl/bridges/billingclient/v8/ProductDetailsBridge$Companion;-><init>()V

    return-void
.end method
