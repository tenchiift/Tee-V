###### Class com.applovin.impl.w0 (com.applovin.impl.w0)
.class public Lcom/applovin/impl/w0;
.super Ljava/lang/Object;


# instance fields
.field protected final a:Lcom/applovin/impl/sdk/l;

.field protected final b:Lorg/json/JSONObject;


# direct methods
.method public constructor <init>(Lorg/json/JSONObject;Lcom/applovin/impl/sdk/l;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/applovin/impl/w0;->a:Lcom/applovin/impl/sdk/l;

    iput-object p1, p0, Lcom/applovin/impl/w0;->b:Lorg/json/JSONObject;

    return-void
.end method

.method private static a(Ljava/lang/String;)Lcom/applovin/impl/w0$a;
    .registers 2

    const-string v0, "is_al_gdpr"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    sget-object p0, Lcom/applovin/impl/w0$a;->c:Lcom/applovin/impl/w0$a;

    return-object p0

    :cond_b
    const-string v0, "is_eligible_for_terms_and_privacy_policy_alert"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    sget-object p0, Lcom/applovin/impl/w0$a;->d:Lcom/applovin/impl/w0$a;

    return-object p0

    :cond_16
    const-string v0, "has_terms_of_service_uri"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_21

    sget-object p0, Lcom/applovin/impl/w0$a;->e:Lcom/applovin/impl/w0$a;

    return-object p0

    :cond_21
    sget-object p0, Lcom/applovin/impl/w0$a;->b:Lcom/applovin/impl/w0$a;

    return-object p0
.end method

.method public static a(Lorg/json/JSONObject;Lcom/applovin/impl/sdk/l;)Lcom/applovin/impl/w0;
    .registers 4

    const-string v0, "type"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/applovin/impl/w0;->c(Ljava/lang/String;)Lcom/applovin/impl/w0$b;

    move-result-object v0

    sget-object v1, Lcom/applovin/impl/w0$b;->a:Lcom/applovin/impl/w0$b;

    if-ne v0, v1, :cond_15

    new-instance v0, Lcom/applovin/impl/x0;

    invoke-direct {v0, p0, p1}, Lcom/applovin/impl/x0;-><init>(Lorg/json/JSONObject;Lcom/applovin/impl/sdk/l;)V

    return-object v0

    :cond_15
    sget-object v1, Lcom/applovin/impl/w0$b;->c:Lcom/applovin/impl/w0$b;

    if-ne v0, v1, :cond_1f

    new-instance v0, Lcom/applovin/impl/z0;

    invoke-direct {v0, p0, p1}, Lcom/applovin/impl/z0;-><init>(Lorg/json/JSONObject;Lcom/applovin/impl/sdk/l;)V

    return-object v0

    :cond_1f
    new-instance v0, Lcom/applovin/impl/w0;

    invoke-direct {v0, p0, p1}, Lcom/applovin/impl/w0;-><init>(Lorg/json/JSONObject;Lcom/applovin/impl/sdk/l;)V

    return-object v0
.end method

.method private static c(Ljava/lang/String;)Lcom/applovin/impl/w0$b;
    .registers 3

    const-string v0, "alert"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    sget-object p0, Lcom/applovin/impl/w0$b;->a:Lcom/applovin/impl/w0$b;

    return-object p0

    :cond_b
    const-string v0, "post_alert"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    sget-object p0, Lcom/applovin/impl/w0$b;->b:Lcom/applovin/impl/w0$b;

    return-object p0

    :cond_16
    const-string v0, "event"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    sget-object p0, Lcom/applovin/impl/w0$b;->c:Lcom/applovin/impl/w0$b;

    return-object p0

    :cond_21
    const-string v0, "cmp_load"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    sget-object p0, Lcom/applovin/impl/w0$b;->e:Lcom/applovin/impl/w0$b;

    return-object p0

    :cond_2c
    const-string v0, "cmp_show"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_37

    sget-object p0, Lcom/applovin/impl/w0$b;->f:Lcom/applovin/impl/w0$b;

    return-object p0

    :cond_37
    const-string v0, "decision"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_42

    sget-object p0, Lcom/applovin/impl/w0$b;->g:Lcom/applovin/impl/w0$b;

    return-object p0

    :cond_42
    const-string v0, "reinit"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4d

    sget-object p0, Lcom/applovin/impl/w0$b;->d:Lcom/applovin/impl/w0$b;

    return-object p0

    :cond_4d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid type provided: "

    invoke-static {v1, p0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public a(Ljava/lang/Boolean;)I
    .registers 5

    iget-object v0, p0, Lcom/applovin/impl/w0;->b:Lorg/json/JSONObject;

    const-string v1, "destination_state_id"

    const/4 v2, -0x1

    invoke-static {v0, v1, v2}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getInt(Lorg/json/JSONObject;Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_c

    return v0

    :cond_c
    if-eqz p1, :cond_26

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1d

    iget-object p1, p0, Lcom/applovin/impl/w0;->b:Lorg/json/JSONObject;

    const-string v0, "destination_state_id_true"

    invoke-static {p1, v0, v2}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getInt(Lorg/json/JSONObject;Ljava/lang/String;I)I

    move-result p1

    return p1

    :cond_1d
    iget-object p1, p0, Lcom/applovin/impl/w0;->b:Lorg/json/JSONObject;

    const-string v0, "destination_state_id_false"

    invoke-static {p1, v0, v2}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getInt(Lorg/json/JSONObject;Ljava/lang/String;I)I

    move-result p1

    return p1

    :cond_26
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v1, "Decision needed for state: "

    invoke-static {v0, v1}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a()Lcom/applovin/impl/w0$a;
    .registers 2

    invoke-virtual {p0}, Lcom/applovin/impl/w0;->b()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/applovin/impl/w0;->a(Ljava/lang/String;)Lcom/applovin/impl/w0$a;

    move-result-object v0

    return-object v0
.end method

.method public b()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/applovin/impl/w0;->b:Lorg/json/JSONObject;

    const-string v1, "decision_type"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public b(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    iget-object v0, p0, Lcom/applovin/impl/w0;->b:Lorg/json/JSONObject;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getJSONObject(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "replacements"

    invoke-static {p1, v0}, Landroidx/appcompat/widget/y;->g(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    :goto_13
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_57

    const-string v4, ""

    invoke-static {v0, v3, v4}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getObjectAtIndex(Lorg/json/JSONArray;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "<APP_NAME>"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_51

    iget-object v4, p0, Lcom/applovin/impl/w0;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v4}, Lcom/applovin/impl/sdk/l;->B()Lcom/applovin/impl/sdk/m;

    move-result-object v4

    invoke-virtual {v4}, Lcom/applovin/impl/sdk/m;->M()Ljava/util/Map;

    move-result-object v4

    const-string v5, "app_name"

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lcom/applovin/impl/sdk/utils/StringUtils;->isValidString(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_47

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_54

    :cond_47
    const-string v4, "THIS_APP"

    invoke-static {v4}, Lcom/applovin/impl/sdk/l;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_54

    :cond_51
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_54
    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    :cond_57
    const-string v0, "key"

    invoke-static {p1, v0, v1}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v2}, Lcom/applovin/impl/sdk/l;->a(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public c()I
    .registers 4

    iget-object v0, p0, Lcom/applovin/impl/w0;->b:Lorg/json/JSONObject;

    const-string v1, "id"

    const/4 v2, -0x1

    invoke-static {v0, v1, v2}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getInt(Lorg/json/JSONObject;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public d()Lcom/applovin/impl/w0$b;
    .registers 2

    invoke-virtual {p0}, Lcom/applovin/impl/w0;->e()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/applovin/impl/w0;->c(Ljava/lang/String;)Lcom/applovin/impl/w0$b;

    move-result-object v0

    return-object v0
.end method

.method public e()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/applovin/impl/w0;->b:Lorg/json/JSONObject;

    const-string v1, "type"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ConsentFlowState{id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/applovin/impl/w0;->c()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/applovin/impl/w0;->d()Lcom/applovin/impl/w0$b;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.applovin.impl.w0.a (com.applovin.impl.w0$a)
.class public final enum Lcom/applovin/impl/w0$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation


# static fields
.field public static final enum b:Lcom/applovin/impl/w0$a;

.field public static final enum c:Lcom/applovin/impl/w0$a;

.field public static final enum d:Lcom/applovin/impl/w0$a;

.field public static final enum e:Lcom/applovin/impl/w0$a;

.field private static final synthetic f:[Lcom/applovin/impl/w0$a;


# instance fields
.field private final a:I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Lcom/applovin/impl/w0$a;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/applovin/impl/w0$a;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/applovin/impl/w0$a;->b:Lcom/applovin/impl/w0$a;

    new-instance v0, Lcom/applovin/impl/w0$a;

    const/4 v1, 0x1

    const/16 v2, 0x3e8

    const-string v3, "IS_AL_GDPR"

    invoke-direct {v0, v3, v1, v2}, Lcom/applovin/impl/w0$a;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/applovin/impl/w0$a;->c:Lcom/applovin/impl/w0$a;

    new-instance v0, Lcom/applovin/impl/w0$a;

    const/4 v1, 0x2

    const/16 v2, 0x3e9

    const-string v3, "IS_ELIGIBLE_FOR_TERMS_AND_PRIVACY_POLICY_ALERT"

    invoke-direct {v0, v3, v1, v2}, Lcom/applovin/impl/w0$a;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/applovin/impl/w0$a;->d:Lcom/applovin/impl/w0$a;

    new-instance v0, Lcom/applovin/impl/w0$a;

    const/4 v1, 0x3

    const/16 v2, 0x3ea

    const-string v3, "HAS_TERMS_OF_SERVICE_URI"

    invoke-direct {v0, v3, v1, v2}, Lcom/applovin/impl/w0$a;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/applovin/impl/w0$a;->e:Lcom/applovin/impl/w0$a;

    invoke-static {}, Lcom/applovin/impl/w0$a;->a()[Lcom/applovin/impl/w0$a;

    move-result-object v0

    sput-object v0, Lcom/applovin/impl/w0$a;->f:[Lcom/applovin/impl/w0$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/applovin/impl/w0$a;->a:I

    return-void
.end method

.method private static synthetic a()[Lcom/applovin/impl/w0$a;
    .registers 3

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/applovin/impl/w0$a;

    sget-object v1, Lcom/applovin/impl/w0$a;->b:Lcom/applovin/impl/w0$a;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/w0$a;->c:Lcom/applovin/impl/w0$a;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/w0$a;->d:Lcom/applovin/impl/w0$a;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/w0$a;->e:Lcom/applovin/impl/w0$a;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/applovin/impl/w0$a;
    .registers 2

    const-class v0, Lcom/applovin/impl/w0$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/applovin/impl/w0$a;

    return-object p0
.end method

.method public static values()[Lcom/applovin/impl/w0$a;
    .registers 1

    sget-object v0, Lcom/applovin/impl/w0$a;->f:[Lcom/applovin/impl/w0$a;

    invoke-virtual {v0}, [Lcom/applovin/impl/w0$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/applovin/impl/w0$a;

    return-object v0
.end method


# virtual methods
.method public b()I
    .registers 2

    iget v0, p0, Lcom/applovin/impl/w0$a;->a:I

    return v0
.end method

###### Class com.applovin.impl.w0.b (com.applovin.impl.w0$b)
.class public final enum Lcom/applovin/impl/w0$b;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation


# static fields
.field public static final enum a:Lcom/applovin/impl/w0$b;

.field public static final enum b:Lcom/applovin/impl/w0$b;

.field public static final enum c:Lcom/applovin/impl/w0$b;

.field public static final enum d:Lcom/applovin/impl/w0$b;

.field public static final enum e:Lcom/applovin/impl/w0$b;

.field public static final enum f:Lcom/applovin/impl/w0$b;

.field public static final enum g:Lcom/applovin/impl/w0$b;

.field private static final synthetic h:[Lcom/applovin/impl/w0$b;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcom/applovin/impl/w0$b;

    const-string v1, "ALERT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/w0$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/w0$b;->a:Lcom/applovin/impl/w0$b;

    new-instance v0, Lcom/applovin/impl/w0$b;

    const-string v1, "POST_ALERT"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/w0$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/w0$b;->b:Lcom/applovin/impl/w0$b;

    new-instance v0, Lcom/applovin/impl/w0$b;

    const-string v1, "EVENT"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/w0$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/w0$b;->c:Lcom/applovin/impl/w0$b;

    new-instance v0, Lcom/applovin/impl/w0$b;

    const-string v1, "REINIT"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/w0$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/w0$b;->d:Lcom/applovin/impl/w0$b;

    new-instance v0, Lcom/applovin/impl/w0$b;

    const-string v1, "CMP_LOAD"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/w0$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/w0$b;->e:Lcom/applovin/impl/w0$b;

    new-instance v0, Lcom/applovin/impl/w0$b;

    const-string v1, "CMP_SHOW"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/w0$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/w0$b;->f:Lcom/applovin/impl/w0$b;

    new-instance v0, Lcom/applovin/impl/w0$b;

    const-string v1, "DECISION"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/w0$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/w0$b;->g:Lcom/applovin/impl/w0$b;

    invoke-static {}, Lcom/applovin/impl/w0$b;->a()[Lcom/applovin/impl/w0$b;

    move-result-object v0

    sput-object v0, Lcom/applovin/impl/w0$b;->h:[Lcom/applovin/impl/w0$b;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method private static synthetic a()[Lcom/applovin/impl/w0$b;
    .registers 3

    const/4 v0, 0x7

    new-array v0, v0, [Lcom/applovin/impl/w0$b;

    sget-object v1, Lcom/applovin/impl/w0$b;->a:Lcom/applovin/impl/w0$b;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/w0$b;->b:Lcom/applovin/impl/w0$b;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/w0$b;->c:Lcom/applovin/impl/w0$b;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/w0$b;->d:Lcom/applovin/impl/w0$b;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/w0$b;->e:Lcom/applovin/impl/w0$b;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/w0$b;->f:Lcom/applovin/impl/w0$b;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/w0$b;->g:Lcom/applovin/impl/w0$b;

    const/4 v2, 0x6

    aput-object v1, v0, v2

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/applovin/impl/w0$b;
    .registers 2

    const-class v0, Lcom/applovin/impl/w0$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/applovin/impl/w0$b;

    return-object p0
.end method

.method public static values()[Lcom/applovin/impl/w0$b;
    .registers 1

    sget-object v0, Lcom/applovin/impl/w0$b;->h:[Lcom/applovin/impl/w0$b;

    invoke-virtual {v0}, [Lcom/applovin/impl/w0$b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/applovin/impl/w0$b;

    return-object v0
.end method
