###### Class com.applovin.impl.k (com.applovin.impl.k)
.class public Lcom/applovin/impl/k;
.super Ljava/lang/Object;


# instance fields
.field private final a:Lcom/applovin/impl/sdk/l;

.field private final b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/applovin/impl/sdk/l;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_18

    if-eqz p2, :cond_10

    iput-object p1, p0, Lcom/applovin/impl/k;->b:Ljava/lang/String;

    iput-object p2, p0, Lcom/applovin/impl/k;->a:Lcom/applovin/impl/sdk/l;

    return-void

    :cond_10
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "No sdk specified"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_18
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Identifier is empty"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private a(Lcom/applovin/impl/z4;)Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/applovin/impl/k;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v0, p1}, Lcom/applovin/impl/sdk/l;->c(Lcom/applovin/impl/z4;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/applovin/impl/k;->b:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_a

    return-object v0

    :cond_1f
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public a()Lorg/json/JSONObject;
    .registers 7

    const-string v0, "AdToken"

    const-string v1, "Unable to decode token \'"

    const-string v2, "Decoded token into ad response: "

    invoke-virtual {p0}, Lcom/applovin/impl/k;->c()Lcom/applovin/impl/k$a;

    move-result-object v3

    sget-object v4, Lcom/applovin/impl/k$a;->d:Lcom/applovin/impl/k$a;

    if-ne v3, v4, :cond_b4

    :try_start_e
    invoke-virtual {p0}, Lcom/applovin/impl/k;->d()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    iget-object v4, p0, Lcom/applovin/impl/k;->b:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v3, v4}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v3

    new-instance v4, Ljava/lang/String;

    const-string v5, "UTF-8"

    invoke-direct {v4, v3, v5}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_28
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_e .. :try_end_28} :catch_4e

    :try_start_28
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/applovin/impl/k;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v4}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v4

    if-eqz v4, :cond_52

    iget-object v4, p0, Lcom/applovin/impl/k;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v4}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v0, v2}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4d
    .catch Lorg/json/JSONException; {:try_start_28 .. :try_end_4d} :catch_50
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_28 .. :try_end_4d} :catch_4e

    return-object v3

    :catch_4e
    move-exception v1

    goto :goto_86

    :catch_50
    move-exception v2

    goto :goto_53

    :cond_52
    return-object v3

    :goto_53
    :try_start_53
    iget-object v3, p0, Lcom/applovin/impl/k;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v3}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v3

    if-eqz v3, :cond_7a

    iget-object v3, p0, Lcom/applovin/impl/k;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v3}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/applovin/impl/k;->b:Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' into JSON"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v0, v1, v2}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_7a
    iget-object v1, p0, Lcom/applovin/impl/k;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v1}, Lcom/applovin/impl/sdk/l;->E()Lcom/applovin/impl/s1;

    move-result-object v1

    const-string v3, "decodeFullAdResponseStr"

    invoke-virtual {v1, v0, v3, v2}, Lcom/applovin/impl/s1;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_85
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_53 .. :try_end_85} :catch_4e

    goto :goto_b4

    :goto_86
    iget-object v2, p0, Lcom/applovin/impl/k;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v2}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v2

    if-eqz v2, :cond_a9

    iget-object v2, p0, Lcom/applovin/impl/k;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v2}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Unable to process ad response from token \'"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/applovin/impl/k;->b:Ljava/lang/String;

    const-string v5, "\'"

    invoke-static {v3, v4, v5}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3, v1}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_a9
    iget-object v2, p0, Lcom/applovin/impl/k;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v2}, Lcom/applovin/impl/sdk/l;->E()Lcom/applovin/impl/s1;

    move-result-object v2

    const-string v3, "decodeFullAdResponse"

    invoke-virtual {v2, v0, v3, v1}, Lcom/applovin/impl/s1;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_b4
    :goto_b4
    const/4 v0, 0x0

    return-object v0
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/k;->b:Ljava/lang/String;

    return-object v0
.end method

.method public c()Lcom/applovin/impl/k$a;
    .registers 2

    sget-object v0, Lcom/applovin/impl/z4;->x0:Lcom/applovin/impl/z4;

    invoke-direct {p0, v0}, Lcom/applovin/impl/k;->a(Lcom/applovin/impl/z4;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_b

    sget-object v0, Lcom/applovin/impl/k$a;->c:Lcom/applovin/impl/k$a;

    return-object v0

    :cond_b
    sget-object v0, Lcom/applovin/impl/z4;->y0:Lcom/applovin/impl/z4;

    invoke-direct {p0, v0}, Lcom/applovin/impl/k;->a(Lcom/applovin/impl/z4;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_16

    sget-object v0, Lcom/applovin/impl/k$a;->d:Lcom/applovin/impl/k$a;

    return-object v0

    :cond_16
    sget-object v0, Lcom/applovin/impl/k$a;->b:Lcom/applovin/impl/k$a;

    return-object v0
.end method

.method public d()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/applovin/impl/z4;->x0:Lcom/applovin/impl/z4;

    invoke-direct {p0, v0}, Lcom/applovin/impl/k;->a(Lcom/applovin/impl/z4;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_d

    return-object v0

    :cond_d
    sget-object v0, Lcom/applovin/impl/z4;->y0:Lcom/applovin/impl/z4;

    invoke-direct {p0, v0}, Lcom/applovin/impl/k;->a(Lcom/applovin/impl/z4;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1a

    return-object v0

    :cond_1a
    const/4 v0, 0x0

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/applovin/impl/k;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/applovin/impl/k;

    iget-object v1, p0, Lcom/applovin/impl/k;->b:Ljava/lang/String;

    iget-object p1, p1, Lcom/applovin/impl/k;->b:Ljava/lang/String;

    if-eqz v1, :cond_17

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_17
    if-nez p1, :cond_1a

    return v0

    :cond_1a
    return v2
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/k;->b:Ljava/lang/String;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0

    :cond_9
    const/4 v0, 0x0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/applovin/impl/k;->b:Ljava/lang/String;

    const/16 v1, 0x20

    invoke-static {v1, v0}, Lcom/applovin/impl/sdk/utils/StringUtils;->prefixToIndex(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "AdToken{id="

    const-string v2, ", type="

    invoke-static {v1, v0, v2}, Landroidx/appcompat/app/r;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/applovin/impl/k;->c()Lcom/applovin/impl/k$a;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.applovin.impl.k.a (com.applovin.impl.k$a)
.class public final enum Lcom/applovin/impl/k$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation


# static fields
.field public static final enum b:Lcom/applovin/impl/k$a;

.field public static final enum c:Lcom/applovin/impl/k$a;

.field public static final enum d:Lcom/applovin/impl/k$a;

.field private static final synthetic e:[Lcom/applovin/impl/k$a;


# instance fields
.field private final a:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcom/applovin/impl/k$a;

    const-string v1, "UNSPECIFIED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v1}, Lcom/applovin/impl/k$a;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/applovin/impl/k$a;->b:Lcom/applovin/impl/k$a;

    new-instance v0, Lcom/applovin/impl/k$a;

    const-string v1, "REGULAR"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v1}, Lcom/applovin/impl/k$a;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/applovin/impl/k$a;->c:Lcom/applovin/impl/k$a;

    new-instance v0, Lcom/applovin/impl/k$a;

    const-string v1, "AD_RESPONSE_JSON"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v1}, Lcom/applovin/impl/k$a;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/applovin/impl/k$a;->d:Lcom/applovin/impl/k$a;

    invoke-static {}, Lcom/applovin/impl/k$a;->a()[Lcom/applovin/impl/k$a;

    move-result-object v0

    sput-object v0, Lcom/applovin/impl/k$a;->e:[Lcom/applovin/impl/k$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/applovin/impl/k$a;->a:Ljava/lang/String;

    return-void
.end method

.method private static synthetic a()[Lcom/applovin/impl/k$a;
    .registers 3

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/applovin/impl/k$a;

    sget-object v1, Lcom/applovin/impl/k$a;->b:Lcom/applovin/impl/k$a;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/k$a;->c:Lcom/applovin/impl/k$a;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/k$a;->d:Lcom/applovin/impl/k$a;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/applovin/impl/k$a;
    .registers 2

    const-class v0, Lcom/applovin/impl/k$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/applovin/impl/k$a;

    return-object p0
.end method

.method public static values()[Lcom/applovin/impl/k$a;
    .registers 1

    sget-object v0, Lcom/applovin/impl/k$a;->e:[Lcom/applovin/impl/k$a;

    invoke-virtual {v0}, [Lcom/applovin/impl/k$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/applovin/impl/k$a;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/k$a;->a:Ljava/lang/String;

    return-object v0
.end method
