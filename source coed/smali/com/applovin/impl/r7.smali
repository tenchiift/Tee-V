###### Class com.applovin.impl.r7 (com.applovin.impl.r7)
.class public Lcom/applovin/impl/r7;
.super Lcom/applovin/impl/sdk/ad/b;

# interfaces
.implements Lcom/applovin/impl/s4;


# instance fields
.field private final A:Ljava/util/Set;

.field private final q:Ljava/lang/String;

.field private final r:Ljava/lang/String;

.field private final s:Lcom/applovin/impl/a8;

.field private final t:J

.field private final u:Lcom/applovin/impl/e8;

.field private final v:Lcom/applovin/impl/u7;

.field private final w:Ljava/lang/String;

.field private final x:Lcom/applovin/impl/t7;

.field private final y:Lcom/applovin/impl/n4;

.field private final z:Ljava/util/Set;


# direct methods
.method private constructor <init>(Lcom/applovin/impl/r7$b;)V
    .registers 5

    invoke-static {p1}, Lcom/applovin/impl/r7$b;->a(Lcom/applovin/impl/r7$b;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {p1}, Lcom/applovin/impl/r7$b;->b(Lcom/applovin/impl/r7$b;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {p1}, Lcom/applovin/impl/r7$b;->e(Lcom/applovin/impl/r7$b;)Lcom/applovin/impl/sdk/l;

    move-result-object v2

    invoke-direct {p0, v0, v1, v2}, Lcom/applovin/impl/sdk/ad/b;-><init>(Lorg/json/JSONObject;Lorg/json/JSONObject;Lcom/applovin/impl/sdk/l;)V

    invoke-static {p1}, Lcom/applovin/impl/r7$b;->f(Lcom/applovin/impl/r7$b;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/applovin/impl/r7;->q:Ljava/lang/String;

    invoke-static {p1}, Lcom/applovin/impl/r7$b;->g(Lcom/applovin/impl/r7$b;)Lcom/applovin/impl/a8;

    move-result-object v0

    iput-object v0, p0, Lcom/applovin/impl/r7;->s:Lcom/applovin/impl/a8;

    invoke-static {p1}, Lcom/applovin/impl/r7$b;->h(Lcom/applovin/impl/r7$b;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/applovin/impl/r7;->r:Ljava/lang/String;

    invoke-static {p1}, Lcom/applovin/impl/r7$b;->i(Lcom/applovin/impl/r7$b;)Lcom/applovin/impl/e8;

    move-result-object v0

    iput-object v0, p0, Lcom/applovin/impl/r7;->u:Lcom/applovin/impl/e8;

    invoke-static {p1}, Lcom/applovin/impl/r7$b;->j(Lcom/applovin/impl/r7$b;)Lcom/applovin/impl/u7;

    move-result-object v0

    iput-object v0, p0, Lcom/applovin/impl/r7;->v:Lcom/applovin/impl/u7;

    invoke-static {p1}, Lcom/applovin/impl/r7$b;->k(Lcom/applovin/impl/r7$b;)Lcom/applovin/impl/t7;

    move-result-object v0

    iput-object v0, p0, Lcom/applovin/impl/r7;->x:Lcom/applovin/impl/t7;

    invoke-static {p1}, Lcom/applovin/impl/r7$b;->l(Lcom/applovin/impl/r7$b;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/applovin/impl/r7;->z:Ljava/util/Set;

    invoke-static {p1}, Lcom/applovin/impl/r7$b;->c(Lcom/applovin/impl/r7$b;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/applovin/impl/r7;->A:Ljava/util/Set;

    new-instance v0, Lcom/applovin/impl/n4;

    invoke-direct {v0, p0}, Lcom/applovin/impl/n4;-><init>(Lcom/applovin/impl/r7;)V

    iput-object v0, p0, Lcom/applovin/impl/r7;->y:Lcom/applovin/impl/n4;

    invoke-virtual {p0}, Lcom/applovin/impl/r7;->n0()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_53

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/applovin/impl/r7;->w:Ljava/lang/String;

    goto :goto_57

    :cond_53
    const-string v0, ""

    iput-object v0, p0, Lcom/applovin/impl/r7;->w:Ljava/lang/String;

    :goto_57
    invoke-static {p1}, Lcom/applovin/impl/r7$b;->d(Lcom/applovin/impl/r7$b;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/applovin/impl/r7;->t:J

    return-void
.end method

.method public synthetic constructor <init>(Lcom/applovin/impl/r7$b;Lcom/applovin/impl/r7$a;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/applovin/impl/r7;-><init>(Lcom/applovin/impl/r7$b;)V

    return-void
.end method

.method public static a(Lorg/json/JSONObject;Lcom/applovin/impl/sdk/l;)Lcom/applovin/impl/r7;
    .registers 9

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    new-instance v1, Lcom/applovin/impl/r7$b;

    invoke-direct {v1}, Lcom/applovin/impl/r7$b;-><init>()V

    const-string v2, "full_response"

    invoke-static {p0, v2, v0}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getJSONObject(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_12

    return-object v0

    :cond_12
    invoke-static {v1, v2}, Lcom/applovin/impl/r7$b;->b(Lcom/applovin/impl/r7$b;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    const-string v4, "ads"

    invoke-static {v2, v4, v3}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getJSONArray(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;)Lorg/json/JSONArray;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v3, v0}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getJSONObject(Lorg/json/JSONArray;ILorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_28

    return-object v0

    :cond_28
    invoke-static {v1, v2}, Lcom/applovin/impl/r7$b;->a(Lcom/applovin/impl/r7$b;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    invoke-static {v1, p1}, Lcom/applovin/impl/r7$b;->a(Lcom/applovin/impl/r7$b;Lcom/applovin/impl/sdk/l;)Lcom/applovin/impl/sdk/l;

    const-string v2, "created_at_millis"

    const-wide/16 v4, 0x0

    invoke-static {p0, v2, v4, v5}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getLong(Lorg/json/JSONObject;Ljava/lang/String;J)J

    move-result-wide v4

    invoke-static {v1, v4, v5}, Lcom/applovin/impl/r7$b;->a(Lcom/applovin/impl/r7$b;J)J

    const-string v2, "title"

    const-string v4, ""

    invoke-static {p0, v2, v4}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/applovin/impl/r7$b;->a(Lcom/applovin/impl/r7$b;Ljava/lang/String;)Ljava/lang/String;

    const-string v2, "ad_description"

    invoke-static {p0, v2, v4}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/applovin/impl/r7$b;->b(Lcom/applovin/impl/r7$b;Ljava/lang/String;)Ljava/lang/String;

    const-string v2, "system_info"

    invoke-static {p0, v2, v0}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getJSONObject(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v2, p1}, Lcom/applovin/impl/a8;->a(Lorg/json/JSONObject;Lcom/applovin/impl/sdk/l;)Lcom/applovin/impl/a8;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/applovin/impl/r7$b;->a(Lcom/applovin/impl/r7$b;Lcom/applovin/impl/a8;)Lcom/applovin/impl/a8;

    const-string v2, "video_creative"

    invoke-static {p0, v2, v0}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getJSONObject(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v2, p1}, Lcom/applovin/impl/e8;->a(Lorg/json/JSONObject;Lcom/applovin/impl/sdk/l;)Lcom/applovin/impl/e8;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/applovin/impl/r7$b;->a(Lcom/applovin/impl/r7$b;Lcom/applovin/impl/e8;)Lcom/applovin/impl/e8;

    const-string v2, "companion_ad"

    invoke-static {p0, v2, v0}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getJSONObject(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v2, p1}, Lcom/applovin/impl/u7;->a(Lorg/json/JSONObject;Lcom/applovin/impl/sdk/l;)Lcom/applovin/impl/u7;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/applovin/impl/r7$b;->a(Lcom/applovin/impl/r7$b;Lcom/applovin/impl/u7;)Lcom/applovin/impl/u7;

    const-string v2, "ad_verifications"

    invoke-static {p0, v2, v0}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getJSONObject(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v2, p1}, Lcom/applovin/impl/t7;->a(Lorg/json/JSONObject;Lcom/applovin/impl/sdk/l;)Lcom/applovin/impl/t7;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/applovin/impl/r7$b;->a(Lcom/applovin/impl/r7$b;Lcom/applovin/impl/t7;)Lcom/applovin/impl/t7;

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    const-string v4, "impression_trackers"

    invoke-static {p0, v4, v2}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getJSONArray(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;)Lorg/json/JSONArray;

    move-result-object v2

    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    const/4 v5, 0x0

    :goto_92
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_a8

    invoke-static {v2, v5, v0}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getJSONObject(Lorg/json/JSONArray;ILorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v6

    invoke-static {v6, p1}, Lcom/applovin/impl/b8;->a(Lorg/json/JSONObject;Lcom/applovin/impl/sdk/l;)Lcom/applovin/impl/b8;

    move-result-object v6

    if-eqz v6, :cond_a5

    invoke-virtual {v4, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_a5
    add-int/lit8 v5, v5, 0x1

    goto :goto_92

    :cond_a8
    invoke-static {v1, v4}, Lcom/applovin/impl/r7$b;->b(Lcom/applovin/impl/r7$b;Ljava/util/Set;)Ljava/util/Set;

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    const-string v4, "error_trackers"

    invoke-static {p0, v4, v2}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getJSONArray(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;)Lorg/json/JSONArray;

    move-result-object v2

    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    :goto_bb
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v3, v5, :cond_d1

    invoke-static {v2, v3, v0}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getJSONObject(Lorg/json/JSONArray;ILorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-static {v5, p1}, Lcom/applovin/impl/b8;->a(Lorg/json/JSONObject;Lcom/applovin/impl/sdk/l;)Lcom/applovin/impl/b8;

    move-result-object v5

    if-eqz v5, :cond_ce

    invoke-virtual {v4, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_ce
    add-int/lit8 v3, v3, 0x1

    goto :goto_bb

    :cond_d1
    invoke-static {v1, v4}, Lcom/applovin/impl/r7$b;->a(Lcom/applovin/impl/r7$b;Ljava/util/Set;)Ljava/util/Set;

    new-instance p1, Lcom/applovin/impl/r7;

    invoke-direct {p1, v1}, Lcom/applovin/impl/r7;-><init>(Lcom/applovin/impl/r7$b;)V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "cached_ad_html_resources_urls"

    invoke-static {p0, v2, v1}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getJSONObject(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    :cond_e8
    :goto_e8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_109

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {p0, v2, v0}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_e8

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_105

    goto :goto_e8

    :cond_105
    invoke-virtual {p1, v2, v3}, Lcom/applovin/impl/sdk/ad/b;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_e8

    :cond_109
    return-object p1
.end method

.method private a(Lcom/applovin/impl/r7$c;[Ljava/lang/String;)Ljava/util/Set;
    .registers 8

    if-eqz p2, :cond_4a

    array-length v0, p2

    if-lez v0, :cond_4a

    sget-object v0, Lcom/applovin/impl/r7$c;->b:Lcom/applovin/impl/r7$c;

    if-ne p1, v0, :cond_12

    iget-object v0, p0, Lcom/applovin/impl/r7;->u:Lcom/applovin/impl/e8;

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Lcom/applovin/impl/e8;->e()Ljava/util/Map;

    move-result-object p1

    goto :goto_20

    :cond_12
    sget-object v0, Lcom/applovin/impl/r7$c;->a:Lcom/applovin/impl/r7$c;

    if-ne p1, v0, :cond_1f

    iget-object p1, p0, Lcom/applovin/impl/r7;->v:Lcom/applovin/impl/u7;

    if-eqz p1, :cond_1f

    invoke-virtual {p1}, Lcom/applovin/impl/u7;->d()Ljava/util/Map;

    move-result-object p1

    goto :goto_20

    :cond_1f
    const/4 p1, 0x0

    :goto_20
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    if-eqz p1, :cond_45

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_45

    array-length v1, p2

    const/4 v2, 0x0

    :goto_2f
    if-ge v2, v1, :cond_45

    aget-object v3, p2, v2

    invoke-interface {p1, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_42

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v0, v3}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    :cond_42
    add-int/lit8 v2, v2, 0x1

    goto :goto_2f

    :cond_45
    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    return-object p1

    :cond_4a
    sget-object p1, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    return-object p1
.end method

.method public static synthetic e1(Lcom/applovin/impl/r7;Lcom/applovin/impl/j5;)Ljava/util/List;
    .registers 2

    invoke-direct {p0, p1}, Lcom/applovin/impl/r7;->o(Lcom/applovin/impl/j5;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private h1()Ljava/util/Set;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/r7;->v:Lcom/applovin/impl/u7;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/applovin/impl/u7;->b()Ljava/util/Set;

    move-result-object v0

    return-object v0

    :cond_9
    sget-object v0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    return-object v0
.end method

.method private k1()Ljava/lang/String;
    .registers 4

    const-string v0, "vimp_url"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/applovin/impl/sdk/AppLovinAdBase;->getStringFromAdObject(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_14

    invoke-virtual {p0}, Lcom/applovin/impl/sdk/AppLovinAdBase;->getClCode()Ljava/lang/String;

    move-result-object v1

    const-string v2, "{CLCODE}"

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_14
    return-object v1
.end method

.method private synthetic o(Lcom/applovin/impl/j5;)Ljava/util/List;
    .registers 10

    const-string v0, "vimp_urls"

    invoke-static {p1, v0}, Landroidx/appcompat/widget/y;->h(Lcom/applovin/impl/j5;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {p0}, Lcom/applovin/impl/sdk/AppLovinAdBase;->getClCode()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Lcom/applovin/impl/r7;->k1()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Lcom/applovin/impl/sdk/ad/b;->L()Ljava/util/Map;

    move-result-object v5

    invoke-virtual {p0}, Lcom/applovin/impl/sdk/ad/b;->N0()Z

    move-result v6

    iget-object v7, p0, Lcom/applovin/impl/sdk/AppLovinAdBase;->sdk:Lcom/applovin/impl/sdk/l;

    const/4 v3, 0x0

    invoke-static/range {v1 .. v7}, Lcom/applovin/impl/q7;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;ZLcom/applovin/impl/sdk/l;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method private o1()Ljava/util/Set;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/r7;->u:Lcom/applovin/impl/e8;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/applovin/impl/e8;->b()Ljava/util/Set;

    move-result-object v0

    return-object v0

    :cond_9
    sget-object v0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    return-object v0
.end method


# virtual methods
.method public B()Ljava/util/List;
    .registers 11

    iget-object v0, p0, Lcom/applovin/impl/sdk/AppLovinAdBase;->synchronizedAdObject:Lcom/applovin/impl/j5;

    if-eqz v0, :cond_10

    new-instance v1, Lcom/applovin/impl/cb;

    invoke-direct {v1, p0}, Lcom/applovin/impl/cb;-><init>(Lcom/applovin/impl/r7;)V

    invoke-virtual {v0, v1}, Lcom/applovin/impl/j5;->a(Lq/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0

    :cond_10
    iget-object v1, p0, Lcom/applovin/impl/sdk/AppLovinAdBase;->adObjectLock:Ljava/lang/Object;

    monitor-enter v1

    :try_start_13
    const-string v0, "vimp_urls"

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p0, v0, v2}, Lcom/applovin/impl/sdk/AppLovinAdBase;->getJsonObjectFromAdObject(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {p0}, Lcom/applovin/impl/sdk/AppLovinAdBase;->getClCode()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0}, Lcom/applovin/impl/r7;->k1()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0}, Lcom/applovin/impl/sdk/ad/b;->L()Ljava/util/Map;

    move-result-object v7

    invoke-virtual {p0}, Lcom/applovin/impl/sdk/ad/b;->N0()Z

    move-result v8

    iget-object v9, p0, Lcom/applovin/impl/sdk/AppLovinAdBase;->sdk:Lcom/applovin/impl/sdk/l;

    const/4 v5, 0x0

    invoke-static/range {v3 .. v9}, Lcom/applovin/impl/q7;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;ZLcom/applovin/impl/sdk/l;)Ljava/util/List;

    move-result-object v0

    monitor-exit v1

    return-object v0

    :catchall_37
    move-exception v0

    monitor-exit v1
    :try_end_39
    .catchall {:try_start_13 .. :try_end_39} :catchall_37

    throw v0
.end method

.method public C0()Z
    .registers 3

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const-string v1, "video_clickable"

    invoke-virtual {p0, v1, v0}, Lcom/applovin/impl/sdk/AppLovinAdBase;->getBooleanFromAdObject(Ljava/lang/String;Ljava/lang/Boolean;)Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-virtual {p0}, Lcom/applovin/impl/r7;->f1()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method public D0()Z
    .registers 3

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const-string v1, "vast_is_streaming"

    invoke-virtual {p0, v1, v0}, Lcom/applovin/impl/sdk/AppLovinAdBase;->getBooleanFromAdObject(Ljava/lang/String;Ljava/lang/Boolean;)Z

    move-result v0

    return v0
.end method

.method public G0()V
    .registers 1

    return-void
.end method

.method public K()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/r7;->w:Ljava/lang/String;

    return-object v0
.end method

.method public a(Lcom/applovin/impl/r7$d;Ljava/lang/String;)Ljava/util/Set;
    .registers 3

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/applovin/impl/r7;->a(Lcom/applovin/impl/r7$d;[Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public a(Lcom/applovin/impl/r7$d;[Ljava/lang/String;)Ljava/util/Set;
    .registers 8

    iget-object v0, p0, Lcom/applovin/impl/sdk/AppLovinAdBase;->sdk:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v0}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v0

    const-string v1, "VastAd"

    const-string v2, "\' and events \'"

    if-eqz v0, :cond_35

    iget-object v0, p0, Lcom/applovin/impl/sdk/AppLovinAdBase;->sdk:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v0}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Retrieving trackers of type \'"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\'..."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_35
    sget-object v0, Lcom/applovin/impl/r7$d;->a:Lcom/applovin/impl/r7$d;

    if-ne p1, v0, :cond_3c

    iget-object p1, p0, Lcom/applovin/impl/r7;->z:Ljava/util/Set;

    return-object p1

    :cond_3c
    sget-object v0, Lcom/applovin/impl/r7$d;->b:Lcom/applovin/impl/r7$d;

    if-ne p1, v0, :cond_45

    invoke-direct {p0}, Lcom/applovin/impl/r7;->o1()Ljava/util/Set;

    move-result-object p1

    return-object p1

    :cond_45
    sget-object v0, Lcom/applovin/impl/r7$d;->c:Lcom/applovin/impl/r7$d;

    if-ne p1, v0, :cond_4e

    invoke-direct {p0}, Lcom/applovin/impl/r7;->h1()Ljava/util/Set;

    move-result-object p1

    return-object p1

    :cond_4e
    sget-object v0, Lcom/applovin/impl/r7$d;->d:Lcom/applovin/impl/r7$d;

    if-ne p1, v0, :cond_59

    sget-object p1, Lcom/applovin/impl/r7$c;->b:Lcom/applovin/impl/r7$c;

    invoke-direct {p0, p1, p2}, Lcom/applovin/impl/r7;->a(Lcom/applovin/impl/r7$c;[Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    return-object p1

    :cond_59
    sget-object v0, Lcom/applovin/impl/r7$d;->e:Lcom/applovin/impl/r7$d;

    if-ne p1, v0, :cond_64

    sget-object p1, Lcom/applovin/impl/r7$c;->a:Lcom/applovin/impl/r7$c;

    invoke-direct {p0, p1, p2}, Lcom/applovin/impl/r7;->a(Lcom/applovin/impl/r7$c;[Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    return-object p1

    :cond_64
    sget-object v0, Lcom/applovin/impl/r7$d;->g:Lcom/applovin/impl/r7$d;

    if-ne p1, v0, :cond_71

    invoke-virtual {p0}, Lcom/applovin/impl/r7;->l1()Lcom/applovin/impl/x7;

    move-result-object p1

    invoke-virtual {p1}, Lcom/applovin/impl/x7;->b()Ljava/util/Set;

    move-result-object p1

    return-object p1

    :cond_71
    sget-object v0, Lcom/applovin/impl/r7$d;->f:Lcom/applovin/impl/r7$d;

    if-ne p1, v0, :cond_7e

    invoke-virtual {p0}, Lcom/applovin/impl/r7;->l1()Lcom/applovin/impl/x7;

    move-result-object p1

    invoke-virtual {p1}, Lcom/applovin/impl/x7;->f()Ljava/util/Set;

    move-result-object p1

    return-object p1

    :cond_7e
    sget-object v0, Lcom/applovin/impl/r7$d;->h:Lcom/applovin/impl/r7$d;

    if-ne p1, v0, :cond_85

    iget-object p1, p0, Lcom/applovin/impl/r7;->A:Ljava/util/Set;

    return-object p1

    :cond_85
    iget-object v0, p0, Lcom/applovin/impl/sdk/AppLovinAdBase;->sdk:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v0}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v0

    if-eqz v0, :cond_b6

    iget-object v0, p0, Lcom/applovin/impl/sdk/AppLovinAdBase;->sdk:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v0}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failed to retrieve trackers of invalid type \'"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\'"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/applovin/impl/sdk/p;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b6
    sget-object p1, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    return-object p1
.end method

.method public a()Lorg/json/JSONObject;
    .registers 6

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iget-wide v1, p0, Lcom/applovin/impl/r7;->t:J

    const-string v3, "created_at_millis"

    invoke-static {v0, v3, v1, v2}, Lcom/applovin/impl/sdk/utils/JsonUtils;->putLong(Lorg/json/JSONObject;Ljava/lang/String;J)V

    iget-object v1, p0, Lcom/applovin/impl/r7;->q:Ljava/lang/String;

    const-string v2, "title"

    invoke-static {v0, v2, v1}, Lcom/applovin/impl/sdk/utils/JsonUtils;->putString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/applovin/impl/r7;->r:Ljava/lang/String;

    const-string v2, "ad_description"

    invoke-static {v0, v2, v1}, Lcom/applovin/impl/sdk/utils/JsonUtils;->putString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/applovin/impl/r7;->s:Lcom/applovin/impl/a8;

    if-eqz v1, :cond_27

    invoke-virtual {v1}, Lcom/applovin/impl/a8;->a()Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "system_info"

    invoke-static {v0, v2, v1}, Lcom/applovin/impl/sdk/utils/JsonUtils;->putJSONObject(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_27
    iget-object v1, p0, Lcom/applovin/impl/r7;->u:Lcom/applovin/impl/e8;

    if-eqz v1, :cond_34

    invoke-virtual {v1}, Lcom/applovin/impl/e8;->a()Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "video_creative"

    invoke-static {v0, v2, v1}, Lcom/applovin/impl/sdk/utils/JsonUtils;->putJSONObject(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_34
    iget-object v1, p0, Lcom/applovin/impl/r7;->v:Lcom/applovin/impl/u7;

    if-eqz v1, :cond_41

    invoke-virtual {v1}, Lcom/applovin/impl/u7;->a()Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "companion_ad"

    invoke-static {v0, v2, v1}, Lcom/applovin/impl/sdk/utils/JsonUtils;->putJSONObject(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_41
    iget-object v1, p0, Lcom/applovin/impl/r7;->x:Lcom/applovin/impl/t7;

    if-eqz v1, :cond_4e

    invoke-virtual {v1}, Lcom/applovin/impl/t7;->a()Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "ad_verifications"

    invoke-static {v0, v2, v1}, Lcom/applovin/impl/sdk/utils/JsonUtils;->putJSONObject(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_4e
    iget-object v1, p0, Lcom/applovin/impl/r7;->z:Ljava/util/Set;

    if-eqz v1, :cond_76

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    iget-object v2, p0, Lcom/applovin/impl/r7;->z:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_71

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/applovin/impl/b8;

    invoke-virtual {v3}, Lcom/applovin/impl/b8;->a()Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_5d

    :cond_71
    const-string v2, "impression_trackers"

    invoke-static {v0, v2, v1}, Lcom/applovin/impl/sdk/utils/JsonUtils;->putJsonArray(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;)V

    :cond_76
    iget-object v1, p0, Lcom/applovin/impl/r7;->A:Ljava/util/Set;

    if-eqz v1, :cond_9e

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    iget-object v2, p0, Lcom/applovin/impl/r7;->A:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_85
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_99

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/applovin/impl/b8;

    invoke-virtual {v3}, Lcom/applovin/impl/b8;->a()Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_85

    :cond_99
    const-string v2, "error_trackers"

    invoke-static {v0, v2, v1}, Lcom/applovin/impl/sdk/utils/JsonUtils;->putJsonArray(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;)V

    :cond_9e
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p0}, Lcom/applovin/impl/sdk/ad/b;->m()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_af
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_cb

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v1, v4, v3}, Lcom/applovin/impl/sdk/utils/JsonUtils;->putString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_af

    :cond_cb
    const-string v2, "cached_ad_html_resources_urls"

    invoke-static {v0, v2, v1}, Lcom/applovin/impl/sdk/utils/JsonUtils;->putJSONObject(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;)V

    iget-object v1, p0, Lcom/applovin/impl/sdk/AppLovinAdBase;->synchronizedFullResponse:Lcom/applovin/impl/j5;

    if-eqz v1, :cond_de

    invoke-virtual {v1}, Lcom/applovin/impl/j5;->a()Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "full_response"

    invoke-static {v0, v2, v1}, Lcom/applovin/impl/sdk/utils/JsonUtils;->putJSONObject(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-object v0

    :cond_de
    iget-object v1, p0, Lcom/applovin/impl/sdk/AppLovinAdBase;->fullResponseLock:Ljava/lang/Object;

    monitor-enter v1

    :try_start_e1
    const-string v2, "full_response"

    iget-object v3, p0, Lcom/applovin/impl/sdk/AppLovinAdBase;->fullResponse:Lorg/json/JSONObject;

    invoke-static {v0, v2, v3}, Lcom/applovin/impl/sdk/utils/JsonUtils;->putJSONObject(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;)V

    monitor-exit v1

    return-object v0

    :catchall_ea
    move-exception v0

    monitor-exit v1
    :try_end_ec
    .catchall {:try_start_e1 .. :try_end_ec} :catchall_ea

    throw v0
.end method

.method public d(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/applovin/impl/sdk/AppLovinAdBase;->synchronizedAdObject:Lcom/applovin/impl/j5;

    if-eqz v0, :cond_a

    const-string v1, "html_template"

    invoke-virtual {v0, v1, p1}, Lcom/applovin/impl/j5;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    iget-object v0, p0, Lcom/applovin/impl/sdk/AppLovinAdBase;->adObjectLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_d
    iget-object v1, p0, Lcom/applovin/impl/sdk/AppLovinAdBase;->adObject:Lorg/json/JSONObject;

    const-string v2, "html_template"

    invoke-static {v1, v2, p1}, Lcom/applovin/impl/sdk/utils/JsonUtils;->putString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    monitor-exit v0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_d .. :try_end_18} :catchall_16

    throw p1
.end method

.method public e0()Landroid/net/Uri;
    .registers 2

    invoke-virtual {p0}, Lcom/applovin/impl/r7;->f1()Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public e1()Lcom/applovin/impl/t7;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/r7;->x:Lcom/applovin/impl/t7;

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/applovin/impl/r7;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    invoke-super {p0, p1}, Lcom/applovin/impl/sdk/ad/AppLovinAdImpl;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_11

    return v2

    :cond_11
    check-cast p1, Lcom/applovin/impl/r7;

    iget-object v1, p0, Lcom/applovin/impl/r7;->q:Ljava/lang/String;

    if-eqz v1, :cond_20

    iget-object v3, p1, Lcom/applovin/impl/r7;->q:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_25

    goto :goto_24

    :cond_20
    iget-object v1, p1, Lcom/applovin/impl/r7;->q:Ljava/lang/String;

    if-eqz v1, :cond_25

    :goto_24
    return v2

    :cond_25
    iget-object v1, p0, Lcom/applovin/impl/r7;->r:Ljava/lang/String;

    if-eqz v1, :cond_32

    iget-object v3, p1, Lcom/applovin/impl/r7;->r:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_37

    goto :goto_36

    :cond_32
    iget-object v1, p1, Lcom/applovin/impl/r7;->r:Ljava/lang/String;

    if-eqz v1, :cond_37

    :goto_36
    return v2

    :cond_37
    iget-object v1, p0, Lcom/applovin/impl/r7;->s:Lcom/applovin/impl/a8;

    if-eqz v1, :cond_44

    iget-object v3, p1, Lcom/applovin/impl/r7;->s:Lcom/applovin/impl/a8;

    invoke-virtual {v1, v3}, Lcom/applovin/impl/a8;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_49

    goto :goto_48

    :cond_44
    iget-object v1, p1, Lcom/applovin/impl/r7;->s:Lcom/applovin/impl/a8;

    if-eqz v1, :cond_49

    :goto_48
    return v2

    :cond_49
    iget-object v1, p0, Lcom/applovin/impl/r7;->u:Lcom/applovin/impl/e8;

    if-eqz v1, :cond_56

    iget-object v3, p1, Lcom/applovin/impl/r7;->u:Lcom/applovin/impl/e8;

    invoke-virtual {v1, v3}, Lcom/applovin/impl/e8;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5b

    goto :goto_5a

    :cond_56
    iget-object v1, p1, Lcom/applovin/impl/r7;->u:Lcom/applovin/impl/e8;

    if-eqz v1, :cond_5b

    :goto_5a
    return v2

    :cond_5b
    iget-object v1, p0, Lcom/applovin/impl/r7;->v:Lcom/applovin/impl/u7;

    if-eqz v1, :cond_68

    iget-object v3, p1, Lcom/applovin/impl/r7;->v:Lcom/applovin/impl/u7;

    invoke-virtual {v1, v3}, Lcom/applovin/impl/u7;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6d

    goto :goto_6c

    :cond_68
    iget-object v1, p1, Lcom/applovin/impl/r7;->v:Lcom/applovin/impl/u7;

    if-eqz v1, :cond_6d

    :goto_6c
    return v2

    :cond_6d
    iget-object v1, p0, Lcom/applovin/impl/r7;->x:Lcom/applovin/impl/t7;

    if-eqz v1, :cond_7a

    iget-object v3, p1, Lcom/applovin/impl/r7;->x:Lcom/applovin/impl/t7;

    invoke-virtual {v1, v3}, Lcom/applovin/impl/t7;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7f

    goto :goto_7e

    :cond_7a
    iget-object v1, p1, Lcom/applovin/impl/r7;->x:Lcom/applovin/impl/t7;

    if-eqz v1, :cond_7f

    :goto_7e
    return v2

    :cond_7f
    iget-object v1, p0, Lcom/applovin/impl/r7;->z:Ljava/util/Set;

    if-eqz v1, :cond_8c

    iget-object v3, p1, Lcom/applovin/impl/r7;->z:Ljava/util/Set;

    invoke-interface {v1, v3}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_91

    goto :goto_90

    :cond_8c
    iget-object v1, p1, Lcom/applovin/impl/r7;->z:Ljava/util/Set;

    if-eqz v1, :cond_91

    :goto_90
    return v2

    :cond_91
    iget-object v1, p0, Lcom/applovin/impl/r7;->A:Ljava/util/Set;

    iget-object p1, p1, Lcom/applovin/impl/r7;->A:Ljava/util/Set;

    if-eqz v1, :cond_9c

    invoke-interface {v1, p1}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_9c
    if-nez p1, :cond_9f

    return v0

    :cond_9f
    return v2
.end method

.method public f1()Landroid/net/Uri;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/r7;->u:Lcom/applovin/impl/e8;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/applovin/impl/e8;->c()Landroid/net/Uri;

    move-result-object v0

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public g1()Lcom/applovin/impl/u7;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/r7;->v:Lcom/applovin/impl/u7;

    return-object v0
.end method

.method public bridge synthetic getAdEventTracker()Lcom/applovin/impl/h4;
    .registers 2

    invoke-virtual {p0}, Lcom/applovin/impl/r7;->getAdEventTracker()Lcom/applovin/impl/n4;

    move-result-object v0

    return-object v0
.end method

.method public getAdEventTracker()Lcom/applovin/impl/n4;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/r7;->y:Lcom/applovin/impl/n4;

    return-object v0
.end method

.method public getCreatedAtMillis()J
    .registers 3

    iget-wide v0, p0, Lcom/applovin/impl/r7;->t:J

    return-wide v0
.end method

.method public getOriginalFullResponse()Lorg/json/JSONObject;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/sdk/AppLovinAdBase;->fullResponse:Lorg/json/JSONObject;

    return-object v0
.end method

.method public hasVideoUrl()Z
    .registers 3

    iget-object v0, p0, Lcom/applovin/impl/r7;->u:Lcom/applovin/impl/e8;

    const/4 v1, 0x0

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Lcom/applovin/impl/e8;->g()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_13

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_13

    const/4 v0, 0x1

    return v0

    :cond_13
    return v1
.end method

.method public hashCode()I
    .registers 4

    invoke-super {p0}, Lcom/applovin/impl/sdk/ad/AppLovinAdImpl;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/applovin/impl/r7;->q:Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v1, :cond_10

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    goto :goto_11

    :cond_10
    const/4 v1, 0x0

    :goto_11
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/applovin/impl/r7;->r:Ljava/lang/String;

    if-eqz v1, :cond_1d

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    goto :goto_1e

    :cond_1d
    const/4 v1, 0x0

    :goto_1e
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/applovin/impl/r7;->s:Lcom/applovin/impl/a8;

    if-eqz v1, :cond_2a

    invoke-virtual {v1}, Lcom/applovin/impl/a8;->hashCode()I

    move-result v1

    goto :goto_2b

    :cond_2a
    const/4 v1, 0x0

    :goto_2b
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/applovin/impl/r7;->u:Lcom/applovin/impl/e8;

    if-eqz v1, :cond_37

    invoke-virtual {v1}, Lcom/applovin/impl/e8;->hashCode()I

    move-result v1

    goto :goto_38

    :cond_37
    const/4 v1, 0x0

    :goto_38
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/applovin/impl/r7;->v:Lcom/applovin/impl/u7;

    if-eqz v1, :cond_44

    invoke-virtual {v1}, Lcom/applovin/impl/u7;->hashCode()I

    move-result v1

    goto :goto_45

    :cond_44
    const/4 v1, 0x0

    :goto_45
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/applovin/impl/r7;->x:Lcom/applovin/impl/t7;

    if-eqz v1, :cond_51

    invoke-virtual {v1}, Lcom/applovin/impl/t7;->hashCode()I

    move-result v1

    goto :goto_52

    :cond_51
    const/4 v1, 0x0

    :goto_52
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/applovin/impl/r7;->z:Ljava/util/Set;

    if-eqz v1, :cond_5e

    invoke-interface {v1}, Ljava/util/Set;->hashCode()I

    move-result v1

    goto :goto_5f

    :cond_5e
    const/4 v1, 0x0

    :goto_5f
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/applovin/impl/r7;->A:Ljava/util/Set;

    if-eqz v1, :cond_6a

    invoke-interface {v1}, Ljava/util/Set;->hashCode()I

    move-result v2

    :cond_6a
    add-int/2addr v0, v2

    return v0
.end method

.method public i1()Ljava/lang/String;
    .registers 3

    const-string v0, "html_template"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lcom/applovin/impl/sdk/AppLovinAdBase;->getStringFromAdObject(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isOpenMeasurementEnabled()Z
    .registers 3

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v1, "omsdk_enabled"

    invoke-virtual {p0, v1, v0}, Lcom/applovin/impl/sdk/AppLovinAdBase;->getBooleanFromAdObject(Ljava/lang/String;Ljava/lang/Boolean;)Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/applovin/impl/r7;->x:Lcom/applovin/impl/t7;

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    return v0

    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method public j1()Lcom/applovin/impl/r7$c;
    .registers 3

    const-string v0, "vast_first_caching_operation"

    const-string v1, "companion_ad"

    invoke-virtual {p0, v0, v1}, Lcom/applovin/impl/sdk/AppLovinAdBase;->getStringFromAdObject(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    sget-object v0, Lcom/applovin/impl/r7$c;->a:Lcom/applovin/impl/r7$c;

    return-object v0

    :cond_11
    sget-object v0, Lcom/applovin/impl/r7$c;->b:Lcom/applovin/impl/r7$c;

    return-object v0
.end method

.method public l1()Lcom/applovin/impl/x7;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/r7;->u:Lcom/applovin/impl/e8;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/applovin/impl/e8;->f()Lcom/applovin/impl/x7;

    move-result-object v0

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public m1()J
    .registers 4

    const-string v0, "real_close_delay"

    const-wide/16 v1, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lcom/applovin/impl/sdk/AppLovinAdBase;->getLongFromAdObject(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public n0()Landroid/net/Uri;
    .registers 2

    invoke-virtual {p0}, Lcom/applovin/impl/r7;->q1()Lcom/applovin/impl/f8;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lcom/applovin/impl/f8;->e()Landroid/net/Uri;

    move-result-object v0

    return-object v0

    :cond_b
    const/4 v0, 0x0

    return-object v0
.end method

.method public n1()Lcom/applovin/impl/a8;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/r7;->s:Lcom/applovin/impl/a8;

    return-object v0
.end method

.method public p1()Lcom/applovin/impl/e8;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/r7;->u:Lcom/applovin/impl/e8;

    return-object v0
.end method

.method public q1()Lcom/applovin/impl/f8;
    .registers 5

    iget-object v0, p0, Lcom/applovin/impl/sdk/AppLovinAdBase;->sdk:Lcom/applovin/impl/sdk/l;

    invoke-static {v0}, Lcom/applovin/impl/s0;->f(Lcom/applovin/impl/sdk/l;)Ljava/lang/Long;

    move-result-object v0

    iget-object v1, p0, Lcom/applovin/impl/r7;->u:Lcom/applovin/impl/e8;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    goto :goto_11

    :cond_f
    const-wide/16 v2, 0x0

    :goto_11
    invoke-virtual {v1, v2, v3}, Lcom/applovin/impl/e8;->a(J)Lcom/applovin/impl/f8;

    move-result-object v0

    return-object v0
.end method

.method public r1()Z
    .registers 2

    invoke-virtual {p0}, Lcom/applovin/impl/r7;->l1()Lcom/applovin/impl/x7;

    move-result-object v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public s1()Z
    .registers 3

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v1, "vast_immediate_ad_load"

    invoke-virtual {p0, v1, v0}, Lcom/applovin/impl/sdk/AppLovinAdBase;->getBooleanFromAdObject(Ljava/lang/String;Ljava/lang/Boolean;)Z

    move-result v0

    return v0
.end method

.method public t1()V
    .registers 4

    iget-object v0, p0, Lcom/applovin/impl/sdk/AppLovinAdBase;->synchronizedAdObject:Lcom/applovin/impl/j5;

    if-eqz v0, :cond_a

    const-string v1, "vast_is_streaming"

    invoke-virtual {v0, v1}, Lcom/applovin/impl/j5;->c(Ljava/lang/String;)V

    return-void

    :cond_a
    iget-object v0, p0, Lcom/applovin/impl/sdk/AppLovinAdBase;->adObjectLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_d
    iget-object v1, p0, Lcom/applovin/impl/sdk/AppLovinAdBase;->adObject:Lorg/json/JSONObject;

    const-string v2, "vast_is_streaming"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    monitor-exit v0

    return-void

    :catchall_16
    move-exception v1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_d .. :try_end_18} :catchall_16

    throw v1
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "VastAd{title=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/applovin/impl/r7;->q:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', adDescription=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/applovin/impl/r7;->r:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', systemInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/applovin/impl/r7;->s:Lcom/applovin/impl/a8;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", videoCreative="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/applovin/impl/r7;->u:Lcom/applovin/impl/e8;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", companionAd="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/applovin/impl/r7;->v:Lcom/applovin/impl/u7;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", adVerifications="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/applovin/impl/r7;->x:Lcom/applovin/impl/t7;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", impressionTrackers="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/applovin/impl/r7;->z:Ljava/util/Set;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", errorTrackers="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/applovin/impl/r7;->A:Ljava/util/Set;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public u1()Z
    .registers 3

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v1, "cache_companion_ad"

    invoke-virtual {p0, v1, v0}, Lcom/applovin/impl/sdk/AppLovinAdBase;->getBooleanFromAdObject(Ljava/lang/String;Ljava/lang/Boolean;)Z

    move-result v0

    return v0
.end method

.method public v1()Z
    .registers 3

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v1, "cache_video"

    invoke-virtual {p0, v1, v0}, Lcom/applovin/impl/sdk/AppLovinAdBase;->getBooleanFromAdObject(Ljava/lang/String;Ljava/lang/Boolean;)Z

    move-result v0

    return v0
.end method

.method public w1()Z
    .registers 3

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const-string v1, "vast_fire_click_trackers_on_html_clicks"

    invoke-virtual {p0, v1, v0}, Lcom/applovin/impl/sdk/AppLovinAdBase;->getBooleanFromAdObject(Ljava/lang/String;Ljava/lang/Boolean;)Z

    move-result v0

    return v0
.end method

.method public x1()Z
    .registers 3

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const-string v1, "iopms"

    invoke-virtual {p0, v1, v0}, Lcom/applovin/impl/sdk/AppLovinAdBase;->getBooleanFromAdObject(Ljava/lang/String;Ljava/lang/Boolean;)Z

    move-result v0

    return v0
.end method

.method public y1()Z
    .registers 3

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v1, "iopmsfsr"

    invoke-virtual {p0, v1, v0}, Lcom/applovin/impl/sdk/AppLovinAdBase;->getBooleanFromAdObject(Ljava/lang/String;Ljava/lang/Boolean;)Z

    move-result v0

    return v0
.end method

.method public z0()Z
    .registers 3

    const-string v0, "is_persisted_ad"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/applovin/impl/sdk/AppLovinAdBase;->getBooleanFromFullResponse(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

###### Class com.applovin.impl.r7.a (com.applovin.impl.r7$a)
.class abstract synthetic Lcom/applovin/impl/r7$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation

###### Class com.applovin.impl.r7.b (com.applovin.impl.r7$b)
.class public Lcom/applovin/impl/r7$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private a:Lorg/json/JSONObject;

.field private b:Lorg/json/JSONObject;

.field private c:Lcom/applovin/impl/sdk/l;

.field private d:J

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:Lcom/applovin/impl/a8;

.field private h:Lcom/applovin/impl/e8;

.field private i:Lcom/applovin/impl/u7;

.field private j:Lcom/applovin/impl/t7;

.field private k:Ljava/util/Set;

.field private l:Ljava/util/Set;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic a(Lcom/applovin/impl/r7$b;J)J
    .registers 3

    iput-wide p1, p0, Lcom/applovin/impl/r7$b;->d:J

    return-wide p1
.end method

.method public static synthetic a(Lcom/applovin/impl/r7$b;Lcom/applovin/impl/a8;)Lcom/applovin/impl/a8;
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/r7$b;->g:Lcom/applovin/impl/a8;

    return-object p1
.end method

.method public static synthetic a(Lcom/applovin/impl/r7$b;Lcom/applovin/impl/e8;)Lcom/applovin/impl/e8;
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/r7$b;->h:Lcom/applovin/impl/e8;

    return-object p1
.end method

.method public static synthetic a(Lcom/applovin/impl/r7$b;Lcom/applovin/impl/sdk/l;)Lcom/applovin/impl/sdk/l;
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/r7$b;->c:Lcom/applovin/impl/sdk/l;

    return-object p1
.end method

.method public static synthetic a(Lcom/applovin/impl/r7$b;Lcom/applovin/impl/t7;)Lcom/applovin/impl/t7;
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/r7$b;->j:Lcom/applovin/impl/t7;

    return-object p1
.end method

.method public static synthetic a(Lcom/applovin/impl/r7$b;Lcom/applovin/impl/u7;)Lcom/applovin/impl/u7;
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/r7$b;->i:Lcom/applovin/impl/u7;

    return-object p1
.end method

.method public static synthetic a(Lcom/applovin/impl/r7$b;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/r7$b;->e:Ljava/lang/String;

    return-object p1
.end method

.method public static synthetic a(Lcom/applovin/impl/r7$b;Ljava/util/Set;)Ljava/util/Set;
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/r7$b;->l:Ljava/util/Set;

    return-object p1
.end method

.method public static synthetic a(Lcom/applovin/impl/r7$b;)Lorg/json/JSONObject;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/r7$b;->a:Lorg/json/JSONObject;

    return-object p0
.end method

.method public static synthetic a(Lcom/applovin/impl/r7$b;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/r7$b;->a:Lorg/json/JSONObject;

    return-object p1
.end method

.method public static synthetic b(Lcom/applovin/impl/r7$b;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/r7$b;->f:Ljava/lang/String;

    return-object p1
.end method

.method public static synthetic b(Lcom/applovin/impl/r7$b;Ljava/util/Set;)Ljava/util/Set;
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/r7$b;->k:Ljava/util/Set;

    return-object p1
.end method

.method public static synthetic b(Lcom/applovin/impl/r7$b;)Lorg/json/JSONObject;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/r7$b;->b:Lorg/json/JSONObject;

    return-object p0
.end method

.method public static synthetic b(Lcom/applovin/impl/r7$b;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/r7$b;->b:Lorg/json/JSONObject;

    return-object p1
.end method

.method public static synthetic c(Lcom/applovin/impl/r7$b;)Ljava/util/Set;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/r7$b;->l:Ljava/util/Set;

    return-object p0
.end method

.method public static synthetic d(Lcom/applovin/impl/r7$b;)J
    .registers 3

    iget-wide v0, p0, Lcom/applovin/impl/r7$b;->d:J

    return-wide v0
.end method

.method public static synthetic e(Lcom/applovin/impl/r7$b;)Lcom/applovin/impl/sdk/l;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/r7$b;->c:Lcom/applovin/impl/sdk/l;

    return-object p0
.end method

.method public static synthetic f(Lcom/applovin/impl/r7$b;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/r7$b;->e:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic g(Lcom/applovin/impl/r7$b;)Lcom/applovin/impl/a8;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/r7$b;->g:Lcom/applovin/impl/a8;

    return-object p0
.end method

.method public static synthetic h(Lcom/applovin/impl/r7$b;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/r7$b;->f:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic i(Lcom/applovin/impl/r7$b;)Lcom/applovin/impl/e8;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/r7$b;->h:Lcom/applovin/impl/e8;

    return-object p0
.end method

.method public static synthetic j(Lcom/applovin/impl/r7$b;)Lcom/applovin/impl/u7;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/r7$b;->i:Lcom/applovin/impl/u7;

    return-object p0
.end method

.method public static synthetic k(Lcom/applovin/impl/r7$b;)Lcom/applovin/impl/t7;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/r7$b;->j:Lcom/applovin/impl/t7;

    return-object p0
.end method

.method public static synthetic l(Lcom/applovin/impl/r7$b;)Ljava/util/Set;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/r7$b;->k:Ljava/util/Set;

    return-object p0
.end method


# virtual methods
.method public a(J)Lcom/applovin/impl/r7$b;
    .registers 3

    iput-wide p1, p0, Lcom/applovin/impl/r7$b;->d:J

    return-object p0
.end method

.method public a(Lcom/applovin/impl/a8;)Lcom/applovin/impl/r7$b;
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/r7$b;->g:Lcom/applovin/impl/a8;

    return-object p0
.end method

.method public a(Lcom/applovin/impl/e8;)Lcom/applovin/impl/r7$b;
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/r7$b;->h:Lcom/applovin/impl/e8;

    return-object p0
.end method

.method public a(Lcom/applovin/impl/sdk/l;)Lcom/applovin/impl/r7$b;
    .registers 3

    if-eqz p1, :cond_5

    iput-object p1, p0, Lcom/applovin/impl/r7$b;->c:Lcom/applovin/impl/sdk/l;

    return-object p0

    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "No sdk specified."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Lcom/applovin/impl/t7;)Lcom/applovin/impl/r7$b;
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/r7$b;->j:Lcom/applovin/impl/t7;

    return-object p0
.end method

.method public a(Lcom/applovin/impl/u7;)Lcom/applovin/impl/r7$b;
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/r7$b;->i:Lcom/applovin/impl/u7;

    return-object p0
.end method

.method public a(Ljava/lang/String;)Lcom/applovin/impl/r7$b;
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/r7$b;->f:Ljava/lang/String;

    return-object p0
.end method

.method public a(Ljava/util/Set;)Lcom/applovin/impl/r7$b;
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/r7$b;->l:Ljava/util/Set;

    return-object p0
.end method

.method public a(Lorg/json/JSONObject;)Lcom/applovin/impl/r7$b;
    .registers 3

    if-eqz p1, :cond_5

    iput-object p1, p0, Lcom/applovin/impl/r7$b;->a:Lorg/json/JSONObject;

    return-object p0

    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "No ad object specified."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a()Lcom/applovin/impl/r7;
    .registers 3

    new-instance v0, Lcom/applovin/impl/r7;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/applovin/impl/r7;-><init>(Lcom/applovin/impl/r7$b;Lcom/applovin/impl/r7$a;)V

    return-object v0
.end method

.method public b(Ljava/lang/String;)Lcom/applovin/impl/r7$b;
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/r7$b;->e:Ljava/lang/String;

    return-object p0
.end method

.method public b(Ljava/util/Set;)Lcom/applovin/impl/r7$b;
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/r7$b;->k:Ljava/util/Set;

    return-object p0
.end method

.method public b(Lorg/json/JSONObject;)Lcom/applovin/impl/r7$b;
    .registers 3

    if-eqz p1, :cond_5

    iput-object p1, p0, Lcom/applovin/impl/r7$b;->b:Lorg/json/JSONObject;

    return-object p0

    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "No full ad response specified."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.applovin.impl.r7.c (com.applovin.impl.r7$c)
.class public final enum Lcom/applovin/impl/r7$c;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "c"
.end annotation


# static fields
.field public static final enum a:Lcom/applovin/impl/r7$c;

.field public static final enum b:Lcom/applovin/impl/r7$c;

.field private static final synthetic c:[Lcom/applovin/impl/r7$c;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcom/applovin/impl/r7$c;

    const-string v1, "COMPANION_AD"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/r7$c;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/r7$c;->a:Lcom/applovin/impl/r7$c;

    new-instance v0, Lcom/applovin/impl/r7$c;

    const-string v1, "VIDEO"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/r7$c;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/r7$c;->b:Lcom/applovin/impl/r7$c;

    invoke-static {}, Lcom/applovin/impl/r7$c;->a()[Lcom/applovin/impl/r7$c;

    move-result-object v0

    sput-object v0, Lcom/applovin/impl/r7$c;->c:[Lcom/applovin/impl/r7$c;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method private static synthetic a()[Lcom/applovin/impl/r7$c;
    .registers 3

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/applovin/impl/r7$c;

    sget-object v1, Lcom/applovin/impl/r7$c;->a:Lcom/applovin/impl/r7$c;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/r7$c;->b:Lcom/applovin/impl/r7$c;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/applovin/impl/r7$c;
    .registers 2

    const-class v0, Lcom/applovin/impl/r7$c;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/applovin/impl/r7$c;

    return-object p0
.end method

.method public static values()[Lcom/applovin/impl/r7$c;
    .registers 1

    sget-object v0, Lcom/applovin/impl/r7$c;->c:[Lcom/applovin/impl/r7$c;

    invoke-virtual {v0}, [Lcom/applovin/impl/r7$c;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/applovin/impl/r7$c;

    return-object v0
.end method

###### Class com.applovin.impl.r7.d (com.applovin.impl.r7$d)
.class public final enum Lcom/applovin/impl/r7$d;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "d"
.end annotation


# static fields
.field public static final enum a:Lcom/applovin/impl/r7$d;

.field public static final enum b:Lcom/applovin/impl/r7$d;

.field public static final enum c:Lcom/applovin/impl/r7$d;

.field public static final enum d:Lcom/applovin/impl/r7$d;

.field public static final enum e:Lcom/applovin/impl/r7$d;

.field public static final enum f:Lcom/applovin/impl/r7$d;

.field public static final enum g:Lcom/applovin/impl/r7$d;

.field public static final enum h:Lcom/applovin/impl/r7$d;

.field private static final synthetic i:[Lcom/applovin/impl/r7$d;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcom/applovin/impl/r7$d;

    const-string v1, "IMPRESSION"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/r7$d;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/r7$d;->a:Lcom/applovin/impl/r7$d;

    new-instance v0, Lcom/applovin/impl/r7$d;

    const-string v1, "VIDEO_CLICK"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/r7$d;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/r7$d;->b:Lcom/applovin/impl/r7$d;

    new-instance v0, Lcom/applovin/impl/r7$d;

    const-string v1, "COMPANION_CLICK"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/r7$d;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/r7$d;->c:Lcom/applovin/impl/r7$d;

    new-instance v0, Lcom/applovin/impl/r7$d;

    const-string v1, "VIDEO"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/r7$d;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/r7$d;->d:Lcom/applovin/impl/r7$d;

    new-instance v0, Lcom/applovin/impl/r7$d;

    const-string v1, "COMPANION"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/r7$d;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/r7$d;->e:Lcom/applovin/impl/r7$d;

    new-instance v0, Lcom/applovin/impl/r7$d;

    const-string v1, "INDUSTRY_ICON_IMPRESSION"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/r7$d;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/r7$d;->f:Lcom/applovin/impl/r7$d;

    new-instance v0, Lcom/applovin/impl/r7$d;

    const-string v1, "INDUSTRY_ICON_CLICK"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/r7$d;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/r7$d;->g:Lcom/applovin/impl/r7$d;

    new-instance v0, Lcom/applovin/impl/r7$d;

    const-string v1, "ERROR"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/r7$d;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/r7$d;->h:Lcom/applovin/impl/r7$d;

    invoke-static {}, Lcom/applovin/impl/r7$d;->a()[Lcom/applovin/impl/r7$d;

    move-result-object v0

    sput-object v0, Lcom/applovin/impl/r7$d;->i:[Lcom/applovin/impl/r7$d;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method private static synthetic a()[Lcom/applovin/impl/r7$d;
    .registers 3

    const/16 v0, 0x8

    new-array v0, v0, [Lcom/applovin/impl/r7$d;

    sget-object v1, Lcom/applovin/impl/r7$d;->a:Lcom/applovin/impl/r7$d;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/r7$d;->b:Lcom/applovin/impl/r7$d;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/r7$d;->c:Lcom/applovin/impl/r7$d;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/r7$d;->d:Lcom/applovin/impl/r7$d;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/r7$d;->e:Lcom/applovin/impl/r7$d;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/r7$d;->f:Lcom/applovin/impl/r7$d;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/r7$d;->g:Lcom/applovin/impl/r7$d;

    const/4 v2, 0x6

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/r7$d;->h:Lcom/applovin/impl/r7$d;

    const/4 v2, 0x7

    aput-object v1, v0, v2

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/applovin/impl/r7$d;
    .registers 2

    const-class v0, Lcom/applovin/impl/r7$d;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/applovin/impl/r7$d;

    return-object p0
.end method

.method public static values()[Lcom/applovin/impl/r7$d;
    .registers 1

    sget-object v0, Lcom/applovin/impl/r7$d;->i:[Lcom/applovin/impl/r7$d;

    invoke-virtual {v0}, [Lcom/applovin/impl/r7$d;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/applovin/impl/r7$d;

    return-object v0
.end method

###### Class com.applovin.impl.cb (com.applovin.impl.cb)
.class public final synthetic Lcom/applovin/impl/cb;
.super Ljava/lang/Object;

# interfaces
.implements Lq/a;


# instance fields
.field public final synthetic a:Lcom/applovin/impl/r7;


# direct methods
.method public synthetic constructor <init>(Lcom/applovin/impl/r7;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/applovin/impl/cb;->a:Lcom/applovin/impl/r7;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lcom/applovin/impl/cb;->a:Lcom/applovin/impl/r7;

    check-cast p1, Lcom/applovin/impl/j5;

    invoke-static {v0, p1}, Lcom/applovin/impl/r7;->e1(Lcom/applovin/impl/r7;Lcom/applovin/impl/j5;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
