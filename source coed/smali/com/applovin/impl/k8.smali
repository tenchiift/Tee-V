###### Class com.applovin.impl.k8 (com.applovin.impl.k8)
.class public Lcom/applovin/impl/k8;
.super Ljava/lang/Object;


# instance fields
.field private final a:Lcom/applovin/impl/w2;

.field private final b:Lcom/applovin/impl/c4;

.field private final c:Ljava/util/List;


# direct methods
.method public constructor <init>(Lorg/json/JSONObject;Lcom/applovin/mediation/MaxAdFormat;Lcom/applovin/impl/g3;Lcom/applovin/impl/sdk/l;)V
    .registers 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p2, "bidder_placement"

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getJSONObject(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p2

    if-eqz p2, :cond_14

    new-instance v1, Lcom/applovin/impl/c4;

    invoke-direct {v1, p2, p4}, Lcom/applovin/impl/c4;-><init>(Lorg/json/JSONObject;Lcom/applovin/impl/sdk/l;)V

    iput-object v1, p0, Lcom/applovin/impl/k8;->b:Lcom/applovin/impl/c4;

    goto :goto_16

    :cond_14
    iput-object v0, p0, Lcom/applovin/impl/k8;->b:Lcom/applovin/impl/c4;

    :goto_16
    new-instance v1, Lcom/applovin/impl/w2;

    const-string v2, "name"

    const-string v3, ""

    invoke-static {p1, v2, v3}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "display_name"

    invoke-static {p1, v4, v3}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz p2, :cond_2b

    const/4 p2, 0x1

    goto :goto_2c

    :cond_2b
    const/4 p2, 0x0

    :goto_2c
    invoke-direct {v1, v2, v3, p2, p3}, Lcom/applovin/impl/w2;-><init>(Ljava/lang/String;Ljava/lang/String;ZLcom/applovin/impl/g3;)V

    iput-object v1, p0, Lcom/applovin/impl/k8;->a:Lcom/applovin/impl/w2;

    const-string p2, "placements"

    invoke-static {p1, p2}, Landroidx/appcompat/widget/y;->g(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    new-instance p2, Ljava/util/ArrayList;

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p3

    invoke-direct {p2, p3}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p2, p0, Lcom/applovin/impl/k8;->c:Ljava/util/List;

    :goto_42
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p2

    if-ge v4, p2, :cond_5b

    invoke-static {p1, v4, v0}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getJSONObject(Lorg/json/JSONArray;ILorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p2

    if-eqz p2, :cond_58

    iget-object p3, p0, Lcom/applovin/impl/k8;->c:Ljava/util/List;

    new-instance v1, Lcom/applovin/impl/c4;

    invoke-direct {v1, p2, p4}, Lcom/applovin/impl/c4;-><init>(Lorg/json/JSONObject;Lcom/applovin/impl/sdk/l;)V

    invoke-interface {p3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_58
    add-int/lit8 v4, v4, 0x1

    goto :goto_42

    :cond_5b
    return-void
.end method


# virtual methods
.method public a()Lcom/applovin/impl/c4;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/k8;->b:Lcom/applovin/impl/c4;

    return-object v0
.end method

.method public b()Lcom/applovin/impl/w2;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/k8;->a:Lcom/applovin/impl/w2;

    return-object v0
.end method

.method public c()Ljava/util/List;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/k8;->c:Ljava/util/List;

    return-object v0
.end method

.method public d()Z
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/k8;->b:Lcom/applovin/impl/c4;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method
