###### Class com.huawei.openalliance.ad.utils.aa (com.huawei.openalliance.ad.utils.aa)
.class public abstract Lcom/huawei/openalliance/ad/utils/aa;
.super Ljava/lang/Object;


# static fields
.field private static final B:Ljava/lang/String;

.field private static final C:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class;",
            "Lcom/huawei/openalliance/ad/utils/aa$h;",
            ">;"
        }
    .end annotation
.end field

.field private static final Code:[Ljava/lang/Class;

.field private static final I:C = ','

.field private static final V:[Ljava/lang/Class;

.field private static final Z:Ljava/lang/String; = "__"


# direct methods
.method static constructor <clinit>()V
    .registers 20

    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/Class;

    const/4 v1, 0x0

    const-class v2, Ljava/lang/String;

    aput-object v2, v0, v1

    const/4 v3, 0x1

    const-class v4, Ljava/lang/Object;

    aput-object v4, v0, v3

    const/4 v5, 0x2

    const-class v6, Ljava/lang/Integer;

    aput-object v6, v0, v5

    const/4 v7, 0x3

    const-class v8, Ljava/lang/Short;

    aput-object v8, v0, v7

    const/4 v9, 0x4

    const-class v10, Ljava/lang/Long;

    aput-object v10, v0, v9

    const/4 v11, 0x5

    const-class v12, Ljava/lang/Byte;

    aput-object v12, v0, v11

    const/4 v13, 0x6

    const-class v14, Ljava/lang/Float;

    aput-object v14, v0, v13

    const/4 v15, 0x7

    const/16 v16, 0x0

    const-class v1, Ljava/lang/Double;

    aput-object v1, v0, v15

    const/16 v17, 0x8

    const-class v18, Ljava/lang/Character;

    aput-object v18, v0, v17

    const/16 v18, 0x1

    const/16 v3, 0x9

    const/16 v19, 0x2

    const-class v5, Ljava/lang/Boolean;

    aput-object v5, v0, v3

    sput-object v0, Lcom/huawei/openalliance/ad/utils/aa;->Code:[Ljava/lang/Class;

    new-array v0, v3, [Ljava/lang/Class;

    aput-object v2, v0, v16

    aput-object v4, v0, v18

    aput-object v6, v0, v19

    aput-object v8, v0, v7

    aput-object v10, v0, v9

    aput-object v12, v0, v11

    aput-object v14, v0, v13

    aput-object v1, v0, v15

    aput-object v5, v0, v17

    sput-object v0, Lcom/huawei/openalliance/ad/utils/aa;->V:[Ljava/lang/Class;

    const-string v0, "aa"

    sput-object v0, Lcom/huawei/openalliance/ad/utils/aa;->B:Ljava/lang/String;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/utils/aa;->C:Ljava/util/Map;

    new-instance v2, Lcom/huawei/openalliance/ad/utils/aa$e;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/huawei/openalliance/ad/utils/aa$e;-><init>(Lcom/huawei/openalliance/ad/utils/aa$1;)V

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-interface {v0, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v0, v6, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/huawei/openalliance/ad/utils/aa$f;

    invoke-direct {v2, v3}, Lcom/huawei/openalliance/ad/utils/aa$f;-><init>(Lcom/huawei/openalliance/ad/utils/aa$1;)V

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-interface {v0, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v0, v10, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/huawei/openalliance/ad/utils/aa$d;

    invoke-direct {v2, v3}, Lcom/huawei/openalliance/ad/utils/aa$d;-><init>(Lcom/huawei/openalliance/ad/utils/aa$1;)V

    sget-object v4, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-interface {v0, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v0, v14, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/huawei/openalliance/ad/utils/aa$c;

    invoke-direct {v2, v3}, Lcom/huawei/openalliance/ad/utils/aa$c;-><init>(Lcom/huawei/openalliance/ad/utils/aa$1;)V

    sget-object v4, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-interface {v0, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/huawei/openalliance/ad/utils/aa$g;

    invoke-direct {v1, v3}, Lcom/huawei/openalliance/ad/utils/aa$g;-><init>(Lcom/huawei/openalliance/ad/utils/aa$1;)V

    sget-object v2, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v0, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/huawei/openalliance/ad/utils/aa$b;

    invoke-direct {v1, v3}, Lcom/huawei/openalliance/ad/utils/aa$b;-><init>(Lcom/huawei/openalliance/ad/utils/aa$1;)V

    sget-object v2, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v0, v12, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/huawei/openalliance/ad/utils/aa$a;

    invoke-direct {v1, v3}, Lcom/huawei/openalliance/ad/utils/aa$a;-><init>(Lcom/huawei/openalliance/ad/utils/aa$1;)V

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v0, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static Code(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-static {p0, p2}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_b
    const-class v0, Ljava/util/List;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-static {p0, p1, p2}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_18
    const-class v0, Ljava/util/Map;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_26

    const/4 v0, 0x0

    invoke-static {p0, p1, v0, p2}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p0

    return-object p0

    :cond_26
    instance-of v0, p2, Lorg/json/JSONObject;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_37

    check-cast p2, Lorg/json/JSONObject;

    new-array v0, v2, [Ljava/lang/Class;

    aput-object p1, v0, v1

    invoke-static {p2, p0, v0}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Lorg/json/JSONObject;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_37
    instance-of v0, p2, Lorg/json/JSONArray;

    if-eqz v0, :cond_46

    check-cast p2, Lorg/json/JSONArray;

    new-array v0, v2, [Ljava/lang/Class;

    aput-object p1, v0, v1

    invoke-static {p2, p0, v0}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Lorg/json/JSONArray;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_46
    new-array p1, v2, [Ljava/lang/Object;

    aput-object p0, p1, v1

    const-string p0, "value from json error, field class: %s"

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/String;[Ljava/lang/Object;)Lorg/json/JSONException;

    move-result-object p0

    throw p0
.end method

.method private static Code(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    const-class v0, Ljava/lang/String;

    if-ne v0, p0, :cond_9

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_9
    invoke-virtual {p0}, Ljava/lang/Class;->isPrimitive()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "cannot find value reader for: %s"

    const/4 v4, 0x0

    if-nez v0, :cond_1c

    const-class v0, Ljava/lang/Number;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_3b

    :cond_1c
    instance-of v0, p1, Ljava/lang/Number;

    if-eqz v0, :cond_3b

    check-cast p1, Ljava/lang/Number;

    sget-object v0, Lcom/huawei/openalliance/ad/utils/aa;->C:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/utils/aa$h;

    if-eqz v0, :cond_31

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/utils/aa$h;->V(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_31
    sget-object p1, Lcom/huawei/openalliance/ad/utils/aa;->B:Ljava/lang/String;

    new-array v0, v2, [Ljava/lang/Object;

    aput-object p0, v0, v1

    invoke-static {p1, v3, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v4

    :cond_3b
    const-class v0, Ljava/lang/Boolean;

    if-ne p0, v0, :cond_58

    sget-object v0, Lcom/huawei/openalliance/ad/utils/aa;->C:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/utils/aa$h;

    if-eqz v0, :cond_4e

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/utils/aa$h;->V(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_4e
    sget-object p1, Lcom/huawei/openalliance/ad/utils/aa;->B:Ljava/lang/String;

    new-array v0, v2, [Ljava/lang/Object;

    aput-object p0, v0, v1

    invoke-static {p1, v3, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v4

    :cond_58
    return-object p1
.end method

.method public static varargs Code(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;[",
            "Ljava/lang/Class;",
            ")TT;"
        }
    .end annotation

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_e

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/Class;)V

    invoke-static {p0, p1, p2}, Lcom/huawei/openalliance/ad/utils/aa;->I(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_e
    const-string p0, "Input json string cannot be empty!"

    const/4 p1, 0x0

    new-array p2, p1, [Ljava/lang/Object;

    invoke-static {p1, p0, p2}, Lcom/huawei/openalliance/ad/utils/aa;->Code(ZLjava/lang/String;[Ljava/lang/Object;)Lorg/json/JSONException;

    move-result-object p0

    throw p0
.end method

.method private static Code(Lorg/json/JSONArray;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/json/JSONArray;",
            "Ljava/lang/Class<",
            "TT;>;[",
            "Ljava/lang/Class;",
            ")TT;"
        }
    .end annotation

    const-class v0, Ljava/util/List;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_17

    if-eqz p2, :cond_11

    array-length v0, p2

    if-lez v0, :cond_11

    aget-object p2, p2, v1

    goto :goto_12

    :cond_11
    const/4 p2, 0x0

    :goto_12
    invoke-static {p1, p2, p0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_17
    const/4 p0, 0x1

    new-array p0, p0, [Ljava/lang/Object;

    aput-object p1, p0, v1

    const-string p1, "Obj class (%s) is not List type"

    invoke-static {p1, p0}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/String;[Ljava/lang/Object;)Lorg/json/JSONException;

    move-result-object p0

    throw p0
.end method

.method private static Code(Lorg/json/JSONObject;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/json/JSONObject;",
            "Ljava/lang/Class<",
            "TT;>;[",
            "Ljava/lang/Class;",
            ")TT;"
        }
    .end annotation

    const-class v0, Ljava/util/Collection;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_51

    invoke-virtual {p1}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-nez v0, :cond_46

    const-class v0, Ljava/util/Map;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_2e

    if-eqz p2, :cond_28

    array-length v0, p2

    if-lez v0, :cond_28

    aget-object v0, p2, v1

    array-length v1, p2

    if-le v1, v2, :cond_25

    aget-object v3, p2, v2

    :cond_25
    move-object p2, v3

    move-object v3, v0

    goto :goto_29

    :cond_28
    move-object p2, v3

    :goto_29
    invoke-static {p1, v3, p2, p0}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p0

    return-object p0

    :cond_2e
    :try_start_2e
    invoke-virtual {p1, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Lorg/json/JSONObject;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_3a} :catch_3b

    return-object p0

    :catch_3b
    new-array p0, v2, [Ljava/lang/Object;

    aput-object p1, p0, v1

    const-string p1, "New instance failed for %s"

    invoke-static {p1, p0}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/String;[Ljava/lang/Object;)Lorg/json/JSONException;

    move-result-object p0

    throw p0

    :cond_46
    new-array p0, v2, [Ljava/lang/Object;

    aput-object p1, p0, v1

    const-string p1, "Obj class %s is array type which mismatches with JsonObject"

    invoke-static {p1, p0}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/String;[Ljava/lang/Object;)Lorg/json/JSONException;

    move-result-object p0

    throw p0

    :cond_51
    new-array p0, v2, [Ljava/lang/Object;

    aput-object p1, p0, v1

    const-string p1, "Obj class %s is Collection type which mismatches with JsonObject"

    invoke-static {p1, p0}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/String;[Ljava/lang/Object;)Lorg/json/JSONException;

    move-result-object p0

    throw p0
.end method

.method private static Code(Lorg/json/JSONObject;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/json/JSONObject;",
            "TT;)TT;"
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aq;->Code(Ljava/lang/Class;)[Ljava/lang/reflect/Field;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v1, :cond_2f

    aget-object v3, v0, v2

    const/4 v4, 0x1

    invoke-static {v3, v4}, Lcom/huawei/openalliance/ad/utils/aq;->Code(Ljava/lang/reflect/Field;Z)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/reflect/Field;)Z

    move-result v4

    if-nez v4, :cond_1a

    goto :goto_2c

    :cond_1a
    invoke-static {v3}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/reflect/Field;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_2c

    sget-object v5, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    if-ne v5, v4, :cond_29

    goto :goto_2c

    :cond_29
    invoke-static {p1, v3, v4}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/Object;Ljava/lang/reflect/Field;Ljava/lang/Object;)V

    :cond_2c
    :goto_2c
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_2f
    return-object p1
.end method

.method public static Code(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/json/JSONObject;",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_1e

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_1e

    :cond_a
    :try_start_a
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_15

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0
    :try_end_14
    .catchall {:try_start_a .. :try_end_14} :catchall_16

    return-object p0

    :cond_15
    return-object v0

    :catchall_16
    sget-object p0, Lcom/huawei/openalliance/ad/utils/aa;->B:Ljava/lang/String;

    const-string p1, "getFromJsonObject JSONException"

    invoke-static {p0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_1e
    :goto_1e
    sget-object p0, Lcom/huawei/openalliance/ad/utils/aa;->B:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "%s is not exist or Json object is null"

    invoke-static {p0, p1, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0
.end method

.method public static Code(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/Object;Z)Ljava/lang/String;

    move-result-object p0
    :try_end_5
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_5} :catch_6

    return-object p0

    :catch_6
    const-string p0, "toJson error"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/String;[Ljava/lang/Object;)Lorg/json/JSONException;

    move-result-object p0

    throw p0
.end method

.method private static Code(Ljava/lang/Object;Z)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    :cond_5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/Class;)V

    instance-of v0, p0, Ljava/util/List;

    if-eqz v0, :cond_17

    check-cast p0, Ljava/util/List;

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/util/List;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_17
    instance-of v0, p0, Ljava/util/Map;

    if-eqz v0, :cond_22

    check-cast p0, Ljava/util/Map;

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/util/Map;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_22
    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static Code(Ljava/lang/reflect/Field;)Ljava/lang/String;
    .registers 3

    const-class v0, Lcom/huawei/openalliance/ad/annotations/c;

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/annotations/c;

    if-eqz v0, :cond_19

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/annotations/c;->Code()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_19

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/annotations/c;->Code()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_19
    invoke-virtual {p0}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "__"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2b

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {v1, v0, p0}, Landroidx/appcompat/widget/z;->d(IILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_2b
    return-object p0
.end method

.method private static Code(Ljava/util/List;Z)Ljava/lang/String;
    .registers 6

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-gtz v0, :cond_9

    const-string p0, "[]"

    return-object p0

    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v1, 0x5b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_18
    if-ge v2, v1, :cond_2f

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/utils/aa;->I(Ljava/lang/Object;Z)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2c

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0x2c

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_2c
    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    :cond_2f
    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/StringBuilder;)V

    const/16 p0, 0x5d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static Code(Ljava/util/Map;Z)Ljava/lang/String;
    .registers 8

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result v0

    if-gtz v0, :cond_9

    const-string p0, "{}"

    return-object p0

    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result v1

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v2, 0x0

    :cond_1d
    :goto_1d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_55

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    add-int/lit8 v2, v2, 0x1

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/utils/aa;->I(Ljava/lang/Object;Z)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_4b

    const/16 v5, 0x22

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\":"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4b
    if-ge v2, v1, :cond_1d

    if-eqz v3, :cond_1d

    const/16 v3, 0x2c

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1d

    :cond_55
    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static Code(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;)Ljava/util/Map;
    .registers 9

    const-string v0, "Fail to initiate %s"

    const-class v1, Ljava/lang/String;

    if-nez p1, :cond_7

    move-object p1, v1

    :cond_7
    if-nez p2, :cond_a

    move-object p2, v1

    :cond_a
    instance-of v1, p3, Lorg/json/JSONObject;

    const/4 v2, 0x0

    if-eqz v1, :cond_8f

    const-class v1, Ljava/util/Map;

    if-ne v1, p0, :cond_19

    new-instance p0, Ljava/util/LinkedHashMap;

    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    goto :goto_27

    :cond_19
    invoke-virtual {v1, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_84

    :try_start_20
    invoke-virtual {p0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;
    :try_end_26
    .catch Ljava/lang/InstantiationException; {:try_start_20 .. :try_end_26} :catch_7b
    .catch Ljava/lang/IllegalAccessException; {:try_start_20 .. :try_end_26} :catch_72

    move-object p0, v1

    :goto_27
    check-cast p3, Lorg/json/JSONObject;

    invoke-virtual {p3}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    :cond_2d
    :goto_2d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_71

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p3, v1}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p1, p2, v2}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_2d

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v3

    if-eqz v3, :cond_51

    invoke-interface {p0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2d

    :cond_51
    sget-object v1, Lcom/huawei/openalliance/ad/utils/aa;->B:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "mapFromJson err, memberC:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", valueC:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2d

    :cond_71
    return-object p0

    :catch_72
    new-array p1, v3, [Ljava/lang/Object;

    aput-object p0, p1, v2

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/String;[Ljava/lang/Object;)Lorg/json/JSONException;

    move-result-object p0

    throw p0

    :catch_7b
    new-array p1, v3, [Ljava/lang/Object;

    aput-object p0, p1, v2

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/String;[Ljava/lang/Object;)Lorg/json/JSONException;

    move-result-object p0

    throw p0

    :cond_84
    new-array p1, v3, [Ljava/lang/Object;

    aput-object p0, p1, v2

    const-string p0, "%s is not Map type"

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/String;[Ljava/lang/Object;)Lorg/json/JSONException;

    move-result-object p0

    throw p0

    :cond_8f
    const-string p0, "jsonVal not JSONObject"

    new-array p1, v2, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/String;[Ljava/lang/Object;)Lorg/json/JSONException;

    move-result-object p0

    throw p0
.end method

.method public static Code(Ljava/lang/String;)Ljava/util/Map;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    :cond_8
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    :try_start_11
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object p0

    :goto_1a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_36

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_35
    .catch Lorg/json/JSONException; {:try_start_11 .. :try_end_35} :catch_37

    goto :goto_1a

    :cond_36
    return-object v0

    :catch_37
    return-object v1
.end method

.method private static varargs Code(Ljava/lang/String;[Ljava/lang/Object;)Lorg/json/JSONException;
    .registers 3

    const/4 v0, 0x1

    invoke-static {v0, p0, p1}, Lcom/huawei/openalliance/ad/utils/aa;->Code(ZLjava/lang/String;[Ljava/lang/Object;)Lorg/json/JSONException;

    move-result-object p0

    return-object p0
.end method

.method private static varargs Code(ZLjava/lang/String;[Ljava/lang/Object;)Lorg/json/JSONException;
    .registers 4

    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-static {v0, p1, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    if-eqz p0, :cond_d

    sget-object p0, Lcom/huawei/openalliance/ad/utils/aa;->B:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    new-instance p0, Lorg/json/JSONException;

    invoke-direct {p0, p1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    return-object p0
.end method

.method private static Code(Ljava/lang/Class;)V
    .registers 6

    invoke-virtual {p0}, Ljava/lang/Class;->isPrimitive()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_23

    sget-object v0, Lcom/huawei/openalliance/ad/utils/aa;->Code:[Ljava/lang/Class;

    array-length v0, v0

    const/4 v3, 0x0

    :goto_c
    if-ge v3, v0, :cond_22

    sget-object v4, Lcom/huawei/openalliance/ad/utils/aa;->Code:[Ljava/lang/Class;

    aget-object v4, v4, v3

    if-eq p0, v4, :cond_17

    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    :cond_17
    new-array v0, v1, [Ljava/lang/Object;

    aput-object p0, v0, v2

    const-string p0, "Root obj class (%s) is invalid"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/String;[Ljava/lang/Object;)Lorg/json/JSONException;

    move-result-object p0

    throw p0

    :cond_22
    return-void

    :cond_23
    new-array v0, v1, [Ljava/lang/Object;

    aput-object p0, v0, v2

    const-string p0, "Root obj class (%s) cannot be primitive type!"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/String;[Ljava/lang/Object;)Lorg/json/JSONException;

    move-result-object p0

    throw p0
.end method

.method private static Code(Ljava/lang/Object;Ljava/lang/reflect/Field;Ljava/lang/Object;)V
    .registers 8

    const-string v0, ", field:"

    const-string v1, ".fromJson error, fieldName: "

    const/4 v2, 0x0

    :try_start_5
    invoke-virtual {p1}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v3

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/aq;->Code(Ljava/lang/reflect/Field;)Ljava/lang/Class;

    move-result-object v4

    invoke-static {v3, v4, p2}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p1, p0, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_14
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_14} :catch_42
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_14} :catch_15

    return-void

    :catch_15
    sget-object p2, Lcom/huawei/openalliance/ad/utils/aa;->B:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, p1, v2}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;Ljava/lang/reflect/Field;Ljava/lang/Object;)V

    goto :goto_6b

    :catch_42
    sget-object p2, Lcom/huawei/openalliance/ad/utils/aa;->B:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :goto_6b
    return-void
.end method

.method private static Code(Ljava/lang/StringBuilder;)V
    .registers 5

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_13

    add-int/lit8 v1, v0, -0x1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v2

    const/16 v3, 0x2c

    if-ne v2, v3, :cond_13

    invoke-virtual {p0, v1, v0}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    :cond_13
    return-void
.end method

.method private static I(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;[",
            "Ljava/lang/Class;",
            ")TT;"
        }
    .end annotation

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Lorg/json/JSONObject;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0
    :try_end_9
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_9} :catch_a

    return-object p0

    :catch_a
    :try_start_a
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Lorg/json/JSONArray;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0
    :try_end_13
    .catch Lorg/json/JSONException; {:try_start_a .. :try_end_13} :catch_14

    return-object p0

    :catch_14
    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/Object;

    const-string p1, "Input string is not valid json string!"

    invoke-static {p1, p0}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/String;[Ljava/lang/Object;)Lorg/json/JSONException;

    move-result-object p0

    throw p0
.end method

.method private static I(Ljava/lang/Object;Z)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    instance-of v0, p0, Ljava/lang/String;

    if-nez v0, :cond_42

    instance-of v0, p0, Ljava/lang/Character;

    if-eqz v0, :cond_d

    goto :goto_42

    :cond_d
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/aa;->I(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_18
    instance-of v0, p0, Ljava/util/List;

    if-eqz v0, :cond_23

    check-cast p0, Ljava/util/List;

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/util/List;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_23
    instance-of v0, p0, Ljava/util/Map;

    if-eqz v0, :cond_2e

    check-cast p0, Ljava/util/Map;

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/util/Map;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2e
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-eqz v0, :cond_3d

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/aa;->Z(Ljava/lang/Object;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3d
    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/Object;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_42
    :goto_42
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\""

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/ax;->Z(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static I(Ljava/lang/Object;)Z
    .registers 2

    instance-of v0, p0, Ljava/lang/Integer;

    if-nez v0, :cond_1f

    instance-of v0, p0, Ljava/lang/Long;

    if-nez v0, :cond_1f

    instance-of v0, p0, Ljava/lang/Boolean;

    if-nez v0, :cond_1f

    instance-of v0, p0, Ljava/lang/Float;

    if-nez v0, :cond_1f

    instance-of v0, p0, Ljava/lang/Byte;

    if-nez v0, :cond_1f

    instance-of v0, p0, Ljava/lang/Double;

    if-nez v0, :cond_1f

    instance-of p0, p0, Ljava/lang/Short;

    if-eqz p0, :cond_1d

    goto :goto_1f

    :cond_1d
    const/4 p0, 0x0

    return p0

    :cond_1f
    :goto_1f
    const/4 p0, 0x1

    return p0
.end method

.method public static varargs V(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;[",
            "Ljava/lang/Class;",
            ")TT;"
        }
    .end annotation

    const-string v0, "toObject "

    const/4 v1, 0x0

    :try_start_3
    invoke-static {p0, p1, p2}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0
    :try_end_7
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_7} :catch_1b
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_7} :catch_8

    return-object p0

    :catch_8
    move-exception p0

    :goto_9
    sget-object p1, Lcom/huawei/openalliance/ad/utils/aa;->B:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :catch_1b
    move-exception p0

    goto :goto_9
.end method

.method public static V(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2

    :try_start_0
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    sget-object p0, Lcom/huawei/openalliance/ad/utils/aa;->B:Ljava/lang/String;

    const-string v0, "toJson jsex"

    invoke-static {p0, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, ""

    return-object p0
.end method

.method private static V(Ljava/lang/Object;Z)Ljava/lang/String;
    .registers 10

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aq;->Code(Ljava/lang/Class;)[Ljava/lang/reflect/Field;

    move-result-object v0

    array-length v1, v0

    if-gtz v1, :cond_e

    const-string p0, ""

    return-object p0

    :cond_e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v2, 0x7b

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    array-length v2, v0

    const/4 v3, 0x0

    :goto_1a
    if-ge v3, v2, :cond_6d

    aget-object v4, v0, v3

    const/4 v5, 0x1

    invoke-static {v4, v5}, Lcom/huawei/openalliance/ad/utils/aq;->Code(Ljava/lang/reflect/Field;Z)Ljava/lang/reflect/Field;

    move-result-object v4

    aput-object v4, v0, v3

    invoke-static {v4}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/reflect/Field;)Z

    move-result v4

    if-nez v4, :cond_2c

    goto :goto_6a

    :cond_2c
    aget-object v4, v0, v3

    invoke-static {v4}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/reflect/Field;)Ljava/lang/String;

    move-result-object v4

    aget-object v5, v0, v3

    invoke-virtual {v5, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz p1, :cond_4b

    aget-object v6, v0, v3

    const-class v7, Lcom/huawei/openalliance/ad/annotations/a;

    invoke-virtual {v6, v7}, Ljava/lang/reflect/Field;->isAnnotationPresent(Ljava/lang/Class;)Z

    move-result v6

    if-eqz v6, :cond_4b

    if-eqz v5, :cond_49

    const-string v5, "\"******\""

    goto :goto_4f

    :cond_49
    const/4 v5, 0x0

    goto :goto_4f

    :cond_4b
    invoke-static {v5, p1}, Lcom/huawei/openalliance/ad/utils/aa;->I(Ljava/lang/Object;Z)Ljava/lang/String;

    move-result-object v5

    :goto_4f
    if-eqz v5, :cond_6a

    const/16 v6, 0x22

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\":"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v2, -0x1

    if-ge v3, v4, :cond_6a

    const/16 v4, 0x2c

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_6a
    :goto_6a
    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    :cond_6d
    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/StringBuilder;)V

    const/16 p0, 0x7d

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static V(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;)Ljava/util/List;
    .registers 9

    const-string v0, "Fail to initiate %s"

    if-nez p1, :cond_6

    const-class p1, Ljava/lang/String;

    :cond_6
    instance-of v1, p2, Lorg/json/JSONArray;

    const/4 v2, 0x0

    if-eqz v1, :cond_84

    const-class v1, Ljava/util/List;

    if-ne p0, v1, :cond_15

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_23

    :cond_15
    invoke-virtual {v1, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_79

    :try_start_1c
    invoke-virtual {p0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;
    :try_end_22
    .catch Ljava/lang/InstantiationException; {:try_start_1c .. :try_end_22} :catch_70
    .catch Ljava/lang/IllegalAccessException; {:try_start_1c .. :try_end_22} :catch_67

    move-object p0, v1

    :goto_23
    check-cast p2, Lorg/json/JSONArray;

    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v0

    :goto_29
    if-ge v2, v0, :cond_66

    const/4 v1, 0x0

    invoke-virtual {p2, v2}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {p1, v1, v3}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_63

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v3

    if-eqz v3, :cond_44

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_63

    :cond_44
    sget-object v3, Lcom/huawei/openalliance/ad/utils/aa;->B:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "listFromJson error, memberC:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ", valueC:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    :cond_63
    :goto_63
    add-int/lit8 v2, v2, 0x1

    goto :goto_29

    :cond_66
    return-object p0

    :catch_67
    new-array p1, v3, [Ljava/lang/Object;

    aput-object p0, p1, v2

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/String;[Ljava/lang/Object;)Lorg/json/JSONException;

    move-result-object p0

    throw p0

    :catch_70
    new-array p1, v3, [Ljava/lang/Object;

    aput-object p0, p1, v2

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/String;[Ljava/lang/Object;)Lorg/json/JSONException;

    move-result-object p0

    throw p0

    :cond_79
    new-array p1, v3, [Ljava/lang/Object;

    aput-object p0, p1, v2

    const-string p0, "%s is not List type"

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/String;[Ljava/lang/Object;)Lorg/json/JSONException;

    move-result-object p0

    throw p0

    :cond_84
    const-string p0, "jsonobj is not JSONArray"

    new-array p1, v2, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/String;[Ljava/lang/Object;)Lorg/json/JSONException;

    move-result-object p0

    throw p0
.end method

.method private static V(Ljava/lang/Object;Ljava/lang/reflect/Field;Ljava/lang/Object;)V
    .registers 5

    if-eqz p2, :cond_97

    instance-of v0, p2, Ljava/lang/String;

    if-nez v0, :cond_8

    goto/16 :goto_97

    :cond_8
    :try_start_8
    invoke-virtual {p1}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->isPrimitive()Z

    move-result v1

    if-nez v1, :cond_14

    goto/16 :goto_97

    :cond_14
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v1, v0, :cond_23

    check-cast p2, Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    goto :goto_8c

    :cond_23
    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    if-ne v1, v0, :cond_32

    check-cast p2, Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    goto :goto_8c

    :cond_32
    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne v1, v0, :cond_41

    check-cast p2, Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    goto :goto_8c

    :cond_41
    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v1, v0, :cond_50

    check-cast p2, Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    goto :goto_8c

    :cond_50
    sget-object v1, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    if-ne v1, v0, :cond_5f

    check-cast p2, Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    goto :goto_8c

    :cond_5f
    sget-object v1, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    if-ne v1, v0, :cond_6e

    check-cast p2, Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Short;->parseShort(Ljava/lang/String;)S

    move-result p2

    invoke-static {p2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p2

    goto :goto_8c

    :cond_6e
    sget-object v1, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    if-ne v1, v0, :cond_7d

    check-cast p2, Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Byte;->parseByte(Ljava/lang/String;)B

    move-result p2

    invoke-static {p2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p2

    goto :goto_8c

    :cond_7d
    sget-object v1, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    if-ne v1, v0, :cond_97

    check-cast p2, Ljava/lang/String;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Ljava/lang/String;->charAt(I)C

    move-result p2

    invoke-static {p2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p2

    :goto_8c
    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_8f
    .catchall {:try_start_8 .. :try_end_8f} :catchall_90

    return-void

    :catchall_90
    sget-object p0, Lcom/huawei/openalliance/ad/utils/aa;->B:Ljava/lang/String;

    const-string p1, "processValueError"

    invoke-static {p0, p1}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    :cond_97
    :goto_97
    return-void
.end method

.method private static V(Ljava/lang/Class;)Z
    .registers 6

    invoke-virtual {p0}, Ljava/lang/Class;->isPrimitive()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    :cond_8
    sget-object v0, Lcom/huawei/openalliance/ad/utils/aa;->V:[Ljava/lang/Class;

    array-length v0, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_d
    if-ge v3, v0, :cond_19

    sget-object v4, Lcom/huawei/openalliance/ad/utils/aa;->V:[Ljava/lang/Class;

    aget-object v4, v4, v3

    if-ne p0, v4, :cond_16

    return v1

    :cond_16
    add-int/lit8 v3, v3, 0x1

    goto :goto_d

    :cond_19
    return v2
.end method

.method private static V(Ljava/lang/reflect/Field;)Z
    .registers 4

    const/4 v0, 0x0

    if-eqz p0, :cond_25

    invoke-virtual {p0}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v2

    invoke-static {v2}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v2

    if-nez v2, :cond_25

    if-eqz v1, :cond_25

    const-string v2, "$"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_25

    const-class v1, Lcom/huawei/openalliance/ad/annotations/d;

    invoke-virtual {p0, v1}, Ljava/lang/reflect/Field;->isAnnotationPresent(Ljava/lang/Class;)Z

    move-result p0

    if-nez p0, :cond_25

    const/4 p0, 0x1

    return p0

    :cond_25
    return v0
.end method

.method private static Z(Ljava/lang/Object;Z)Ljava/lang/String;
    .registers 6

    invoke-static {p0}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    if-gtz v0, :cond_9

    const-string p0, "[]"

    return-object p0

    :cond_9
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v2, 0x5b

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    :goto_14
    if-ge v2, v0, :cond_2b

    invoke-static {p0, v2}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/utils/aa;->I(Ljava/lang/Object;Z)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_28

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0x2c

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_28
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    :cond_2b
    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/StringBuilder;)V

    const/16 p0, 0x5d

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

###### Class com.huawei.openalliance.ad.utils.aa.AnonymousClass1 (com.huawei.openalliance.ad.utils.aa$1)
.class synthetic Lcom/huawei/openalliance/ad/utils/aa$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation

###### Class com.huawei.openalliance.ad.utils.aa.a (com.huawei.openalliance.ad.utils.aa$a)
.class Lcom/huawei/openalliance/ad/utils/aa$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/utils/aa$h;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/utils/aa$h<",
        "Ljava/lang/Boolean;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/utils/aa$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/aa$a;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Ljava/lang/Object;)Ljava/lang/Boolean;
    .registers 3

    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_7

    check-cast p1, Ljava/lang/Boolean;

    return-object p1

    :cond_7
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_16

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_16
    const/4 p1, 0x0

    return-object p1
.end method

.method public synthetic V(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/utils/aa$a;->Code(Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

###### Class com.huawei.openalliance.ad.utils.aa.b (com.huawei.openalliance.ad.utils.aa$b)
.class Lcom/huawei/openalliance/ad/utils/aa$b;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/utils/aa$h;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/utils/aa$h<",
        "Ljava/lang/Byte;",
        "Ljava/lang/Number;",
        ">;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/utils/aa$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/aa$b;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Ljava/lang/Number;)Ljava/lang/Byte;
    .registers 2

    invoke-virtual {p1}, Ljava/lang/Number;->byteValue()B

    move-result p1

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1
.end method

.method public synthetic V(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/utils/aa$b;->Code(Ljava/lang/Number;)Ljava/lang/Byte;

    move-result-object p1

    return-object p1
.end method

###### Class com.huawei.openalliance.ad.utils.aa.c (com.huawei.openalliance.ad.utils.aa$c)
.class Lcom/huawei/openalliance/ad/utils/aa$c;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/utils/aa$h;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/utils/aa$h<",
        "Ljava/lang/Double;",
        "Ljava/lang/Number;",
        ">;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/utils/aa$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/aa$c;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Ljava/lang/Number;)Ljava/lang/Double;
    .registers 4

    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public synthetic V(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/utils/aa$c;->Code(Ljava/lang/Number;)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

###### Class com.huawei.openalliance.ad.utils.aa.d (com.huawei.openalliance.ad.utils.aa$d)
.class Lcom/huawei/openalliance/ad/utils/aa$d;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/utils/aa$h;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/utils/aa$h<",
        "Ljava/lang/Float;",
        "Ljava/lang/Number;",
        ">;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/utils/aa$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/aa$d;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Ljava/lang/Number;)Ljava/lang/Float;
    .registers 2

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    return-object p1
.end method

.method public synthetic V(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/utils/aa$d;->Code(Ljava/lang/Number;)Ljava/lang/Float;

    move-result-object p1

    return-object p1
.end method

###### Class com.huawei.openalliance.ad.utils.aa.e (com.huawei.openalliance.ad.utils.aa$e)
.class Lcom/huawei/openalliance/ad/utils/aa$e;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/utils/aa$h;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "e"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/utils/aa$h<",
        "Ljava/lang/Integer;",
        "Ljava/lang/Number;",
        ">;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/utils/aa$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/aa$e;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Ljava/lang/Number;)Ljava/lang/Integer;
    .registers 2

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public synthetic V(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/utils/aa$e;->Code(Ljava/lang/Number;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

###### Class com.huawei.openalliance.ad.utils.aa.f (com.huawei.openalliance.ad.utils.aa$f)
.class Lcom/huawei/openalliance/ad/utils/aa$f;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/utils/aa$h;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "f"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/utils/aa$h<",
        "Ljava/lang/Long;",
        "Ljava/lang/Number;",
        ">;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/utils/aa$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/aa$f;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Ljava/lang/Number;)Ljava/lang/Long;
    .registers 4

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public synthetic V(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/utils/aa$f;->Code(Ljava/lang/Number;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

###### Class com.huawei.openalliance.ad.utils.aa.g (com.huawei.openalliance.ad.utils.aa$g)
.class Lcom/huawei/openalliance/ad/utils/aa$g;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/utils/aa$h;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "g"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/utils/aa$h<",
        "Ljava/lang/Short;",
        "Ljava/lang/Number;",
        ">;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/utils/aa$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/aa$g;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Ljava/lang/Number;)Ljava/lang/Short;
    .registers 2

    invoke-virtual {p1}, Ljava/lang/Number;->shortValue()S

    move-result p1

    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p1

    return-object p1
.end method

.method public synthetic V(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/utils/aa$g;->Code(Ljava/lang/Number;)Ljava/lang/Short;

    move-result-object p1

    return-object p1
.end method

###### Class com.huawei.openalliance.ad.utils.aa.h (com.huawei.openalliance.ad.utils.aa$h)
.class interface abstract Lcom/huawei/openalliance/ad/utils/aa$h;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "h"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<D:",
        "Ljava/lang/Object;",
        "S:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract V(Ljava/lang/Object;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TS;)TD;"
        }
    .end annotation
.end method
