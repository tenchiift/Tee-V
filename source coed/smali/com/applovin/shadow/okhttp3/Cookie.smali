###### Class com.applovin.shadow.okhttp3.Cookie (com.applovin.shadow.okhttp3.Cookie)
.class public final Lcom/applovin/shadow/okhttp3/Cookie;
.super Ljava/lang/Object;


# static fields
.field public static final Companion:Lcom/applovin/shadow/okhttp3/Cookie$Companion;

.field private static final DAY_OF_MONTH_PATTERN:Ljava/util/regex/Pattern;

.field private static final MONTH_PATTERN:Ljava/util/regex/Pattern;

.field private static final TIME_PATTERN:Ljava/util/regex/Pattern;

.field private static final YEAR_PATTERN:Ljava/util/regex/Pattern;


# instance fields
.field private final domain:Ljava/lang/String;

.field private final expiresAt:J

.field private final hostOnly:Z

.field private final httpOnly:Z

.field private final name:Ljava/lang/String;

.field private final path:Ljava/lang/String;

.field private final persistent:Z

.field private final secure:Z

.field private final value:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/applovin/shadow/okhttp3/Cookie$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/applovin/shadow/okhttp3/Cookie$Companion;-><init>(Lkotlin/jvm/internal/g;)V

    sput-object v0, Lcom/applovin/shadow/okhttp3/Cookie;->Companion:Lcom/applovin/shadow/okhttp3/Cookie$Companion;

    const-string v0, "(\\d{2,4})[^\\d]*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/applovin/shadow/okhttp3/Cookie;->YEAR_PATTERN:Ljava/util/regex/Pattern;

    const-string v0, "(?i)(jan|feb|mar|apr|may|jun|jul|aug|sep|oct|nov|dec).*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/applovin/shadow/okhttp3/Cookie;->MONTH_PATTERN:Ljava/util/regex/Pattern;

    const-string v0, "(\\d{1,2})[^\\d]*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/applovin/shadow/okhttp3/Cookie;->DAY_OF_MONTH_PATTERN:Ljava/util/regex/Pattern;

    const-string v0, "(\\d{1,2}):(\\d{1,2}):(\\d{1,2})[^\\d]*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/applovin/shadow/okhttp3/Cookie;->TIME_PATTERN:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;ZZZZ)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/applovin/shadow/okhttp3/Cookie;->name:Ljava/lang/String;

    iput-object p2, p0, Lcom/applovin/shadow/okhttp3/Cookie;->value:Ljava/lang/String;

    iput-wide p3, p0, Lcom/applovin/shadow/okhttp3/Cookie;->expiresAt:J

    iput-object p5, p0, Lcom/applovin/shadow/okhttp3/Cookie;->domain:Ljava/lang/String;

    iput-object p6, p0, Lcom/applovin/shadow/okhttp3/Cookie;->path:Ljava/lang/String;

    iput-boolean p7, p0, Lcom/applovin/shadow/okhttp3/Cookie;->secure:Z

    iput-boolean p8, p0, Lcom/applovin/shadow/okhttp3/Cookie;->httpOnly:Z

    iput-boolean p9, p0, Lcom/applovin/shadow/okhttp3/Cookie;->persistent:Z

    iput-boolean p10, p0, Lcom/applovin/shadow/okhttp3/Cookie;->hostOnly:Z

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;ZZZZLkotlin/jvm/internal/g;)V
    .registers 12

    invoke-direct/range {p0 .. p10}, Lcom/applovin/shadow/okhttp3/Cookie;-><init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;ZZZZ)V

    return-void
.end method

.method public static final synthetic access$getDAY_OF_MONTH_PATTERN$cp()Ljava/util/regex/Pattern;
    .registers 1

    sget-object v0, Lcom/applovin/shadow/okhttp3/Cookie;->DAY_OF_MONTH_PATTERN:Ljava/util/regex/Pattern;

    return-object v0
.end method

.method public static final synthetic access$getMONTH_PATTERN$cp()Ljava/util/regex/Pattern;
    .registers 1

    sget-object v0, Lcom/applovin/shadow/okhttp3/Cookie;->MONTH_PATTERN:Ljava/util/regex/Pattern;

    return-object v0
.end method

.method public static final synthetic access$getTIME_PATTERN$cp()Ljava/util/regex/Pattern;
    .registers 1

    sget-object v0, Lcom/applovin/shadow/okhttp3/Cookie;->TIME_PATTERN:Ljava/util/regex/Pattern;

    return-object v0
.end method

.method public static final synthetic access$getYEAR_PATTERN$cp()Ljava/util/regex/Pattern;
    .registers 1

    sget-object v0, Lcom/applovin/shadow/okhttp3/Cookie;->YEAR_PATTERN:Ljava/util/regex/Pattern;

    return-object v0
.end method

.method public static final parse(Lcom/applovin/shadow/okhttp3/HttpUrl;Ljava/lang/String;)Lcom/applovin/shadow/okhttp3/Cookie;
    .registers 3

    sget-object v0, Lcom/applovin/shadow/okhttp3/Cookie;->Companion:Lcom/applovin/shadow/okhttp3/Cookie$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/applovin/shadow/okhttp3/Cookie$Companion;->parse(Lcom/applovin/shadow/okhttp3/HttpUrl;Ljava/lang/String;)Lcom/applovin/shadow/okhttp3/Cookie;

    move-result-object p0

    return-object p0
.end method

.method public static final parseAll(Lcom/applovin/shadow/okhttp3/HttpUrl;Lcom/applovin/shadow/okhttp3/Headers;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/applovin/shadow/okhttp3/HttpUrl;",
            "Lcom/applovin/shadow/okhttp3/Headers;",
            ")",
            "Ljava/util/List<",
            "Lcom/applovin/shadow/okhttp3/Cookie;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/applovin/shadow/okhttp3/Cookie;->Companion:Lcom/applovin/shadow/okhttp3/Cookie$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/applovin/shadow/okhttp3/Cookie$Companion;->parseAll(Lcom/applovin/shadow/okhttp3/HttpUrl;Lcom/applovin/shadow/okhttp3/Headers;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final -deprecated_domain()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Cookie;->domain:Ljava/lang/String;

    return-object v0
.end method

.method public final -deprecated_expiresAt()J
    .registers 3

    iget-wide v0, p0, Lcom/applovin/shadow/okhttp3/Cookie;->expiresAt:J

    return-wide v0
.end method

.method public final -deprecated_hostOnly()Z
    .registers 2

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/Cookie;->hostOnly:Z

    return v0
.end method

.method public final -deprecated_httpOnly()Z
    .registers 2

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/Cookie;->httpOnly:Z

    return v0
.end method

.method public final -deprecated_name()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Cookie;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final -deprecated_path()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Cookie;->path:Ljava/lang/String;

    return-object v0
.end method

.method public final -deprecated_persistent()Z
    .registers 2

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/Cookie;->persistent:Z

    return v0
.end method

.method public final -deprecated_secure()Z
    .registers 2

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/Cookie;->secure:Z

    return v0
.end method

.method public final -deprecated_value()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Cookie;->value:Ljava/lang/String;

    return-object v0
.end method

.method public final domain()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Cookie;->domain:Ljava/lang/String;

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 7

    instance-of v0, p1, Lcom/applovin/shadow/okhttp3/Cookie;

    if-eqz v0, :cond_50

    check-cast p1, Lcom/applovin/shadow/okhttp3/Cookie;

    iget-object v0, p1, Lcom/applovin/shadow/okhttp3/Cookie;->name:Ljava/lang/String;

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/Cookie;->name:Ljava/lang/String;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_50

    iget-object v0, p1, Lcom/applovin/shadow/okhttp3/Cookie;->value:Ljava/lang/String;

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/Cookie;->value:Ljava/lang/String;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_50

    iget-wide v0, p1, Lcom/applovin/shadow/okhttp3/Cookie;->expiresAt:J

    iget-wide v2, p0, Lcom/applovin/shadow/okhttp3/Cookie;->expiresAt:J

    cmp-long v4, v0, v2

    if-nez v4, :cond_50

    iget-object v0, p1, Lcom/applovin/shadow/okhttp3/Cookie;->domain:Ljava/lang/String;

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/Cookie;->domain:Ljava/lang/String;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_50

    iget-object v0, p1, Lcom/applovin/shadow/okhttp3/Cookie;->path:Ljava/lang/String;

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/Cookie;->path:Ljava/lang/String;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_50

    iget-boolean v0, p1, Lcom/applovin/shadow/okhttp3/Cookie;->secure:Z

    iget-boolean v1, p0, Lcom/applovin/shadow/okhttp3/Cookie;->secure:Z

    if-ne v0, v1, :cond_50

    iget-boolean v0, p1, Lcom/applovin/shadow/okhttp3/Cookie;->httpOnly:Z

    iget-boolean v1, p0, Lcom/applovin/shadow/okhttp3/Cookie;->httpOnly:Z

    if-ne v0, v1, :cond_50

    iget-boolean v0, p1, Lcom/applovin/shadow/okhttp3/Cookie;->persistent:Z

    iget-boolean v1, p0, Lcom/applovin/shadow/okhttp3/Cookie;->persistent:Z

    if-ne v0, v1, :cond_50

    iget-boolean p1, p1, Lcom/applovin/shadow/okhttp3/Cookie;->hostOnly:Z

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/Cookie;->hostOnly:Z

    if-ne p1, v0, :cond_50

    const/4 p1, 0x1

    return p1

    :cond_50
    const/4 p1, 0x0

    return p1
.end method

.method public final expiresAt()J
    .registers 3

    iget-wide v0, p0, Lcom/applovin/shadow/okhttp3/Cookie;->expiresAt:J

    return-wide v0
.end method

.method public hashCode()I
    .registers 8
    .annotation build Lorg/codehaus/mojo/animal_sniffer/IgnoreJRERequirement;
    .end annotation

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Cookie;->name:Ljava/lang/String;

    const/16 v1, 0x20f

    const/16 v2, 0x1f

    invoke-static {v1, v2, v0}, La0/a;->a(IILjava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/Cookie;->value:Ljava/lang/String;

    invoke-static {v0, v2, v1}, La0/a;->a(IILjava/lang/String;)I

    move-result v0

    iget-wide v3, p0, Lcom/applovin/shadow/okhttp3/Cookie;->expiresAt:J

    const/16 v1, 0x20

    ushr-long v5, v3, v1

    xor-long/2addr v3, v5

    long-to-int v1, v3

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/Cookie;->domain:Ljava/lang/String;

    invoke-static {v0, v2, v1}, La0/a;->a(IILjava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/Cookie;->path:Ljava/lang/String;

    invoke-static {v0, v2, v1}, La0/a;->a(IILjava/lang/String;)I

    move-result v0

    iget-boolean v1, p0, Lcom/applovin/shadow/okhttp3/Cookie;->secure:Z

    const/16 v3, 0x4d5

    const/16 v4, 0x4cf

    if-eqz v1, :cond_32

    const/16 v1, 0x4cf

    goto :goto_34

    :cond_32
    const/16 v1, 0x4d5

    :goto_34
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/applovin/shadow/okhttp3/Cookie;->httpOnly:Z

    if-eqz v1, :cond_3e

    const/16 v1, 0x4cf

    goto :goto_40

    :cond_3e
    const/16 v1, 0x4d5

    :goto_40
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/applovin/shadow/okhttp3/Cookie;->persistent:Z

    if-eqz v1, :cond_4a

    const/16 v1, 0x4cf

    goto :goto_4c

    :cond_4a
    const/16 v1, 0x4d5

    :goto_4c
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/applovin/shadow/okhttp3/Cookie;->hostOnly:Z

    if-eqz v1, :cond_55

    const/16 v3, 0x4cf

    :cond_55
    add-int/2addr v0, v3

    return v0
.end method

.method public final hostOnly()Z
    .registers 2

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/Cookie;->hostOnly:Z

    return v0
.end method

.method public final httpOnly()Z
    .registers 2

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/Cookie;->httpOnly:Z

    return v0
.end method

.method public final matches(Lcom/applovin/shadow/okhttp3/HttpUrl;)Z
    .registers 5

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/Cookie;->hostOnly:Z

    if-eqz v0, :cond_f

    invoke-virtual {p1}, Lcom/applovin/shadow/okhttp3/HttpUrl;->host()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/Cookie;->domain:Ljava/lang/String;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    goto :goto_1b

    :cond_f
    sget-object v0, Lcom/applovin/shadow/okhttp3/Cookie;->Companion:Lcom/applovin/shadow/okhttp3/Cookie$Companion;

    invoke-virtual {p1}, Lcom/applovin/shadow/okhttp3/HttpUrl;->host()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/applovin/shadow/okhttp3/Cookie;->domain:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/Cookie$Companion;->access$domainMatch(Lcom/applovin/shadow/okhttp3/Cookie$Companion;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    :goto_1b
    const/4 v1, 0x0

    if-nez v0, :cond_1f

    return v1

    :cond_1f
    sget-object v0, Lcom/applovin/shadow/okhttp3/Cookie;->Companion:Lcom/applovin/shadow/okhttp3/Cookie$Companion;

    iget-object v2, p0, Lcom/applovin/shadow/okhttp3/Cookie;->path:Ljava/lang/String;

    invoke-static {v0, p1, v2}, Lcom/applovin/shadow/okhttp3/Cookie$Companion;->access$pathMatch(Lcom/applovin/shadow/okhttp3/Cookie$Companion;Lcom/applovin/shadow/okhttp3/HttpUrl;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2a

    return v1

    :cond_2a
    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/Cookie;->secure:Z

    if-eqz v0, :cond_36

    invoke-virtual {p1}, Lcom/applovin/shadow/okhttp3/HttpUrl;->isHttps()Z

    move-result p1

    if-eqz p1, :cond_35

    goto :goto_36

    :cond_35
    return v1

    :cond_36
    :goto_36
    const/4 p1, 0x1

    return p1
.end method

.method public final name()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Cookie;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final path()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Cookie;->path:Ljava/lang/String;

    return-object v0
.end method

.method public final persistent()Z
    .registers 2

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/Cookie;->persistent:Z

    return v0
.end method

.method public final secure()Z
    .registers 2

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/Cookie;->secure:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/applovin/shadow/okhttp3/Cookie;->toString$okhttp(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final toString$okhttp(Z)Ljava/lang/String;
    .registers 8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/Cookie;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x3d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/Cookie;->value:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/applovin/shadow/okhttp3/Cookie;->persistent:Z

    if-eqz v1, :cond_39

    iget-wide v1, p0, Lcom/applovin/shadow/okhttp3/Cookie;->expiresAt:J

    const-wide/high16 v3, -0x8000000000000000L

    cmp-long v5, v1, v3

    if-nez v5, :cond_26

    const-string v1, "; max-age=0"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_39

    :cond_26
    const-string v1, "; expires="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/util/Date;

    iget-wide v2, p0, Lcom/applovin/shadow/okhttp3/Cookie;->expiresAt:J

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    invoke-static {v1}, Lcom/applovin/shadow/okhttp3/internal/http/DatesKt;->toHttpDateString(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_39
    :goto_39
    iget-boolean v1, p0, Lcom/applovin/shadow/okhttp3/Cookie;->hostOnly:Z

    if-nez v1, :cond_4e

    const-string v1, "; domain="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_49

    const-string p1, "."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_49
    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/Cookie;->domain:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4e
    const-string p1, "; path="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/applovin/shadow/okhttp3/Cookie;->path:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p1, p0, Lcom/applovin/shadow/okhttp3/Cookie;->secure:Z

    if-eqz p1, :cond_61

    const-string p1, "; secure"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_61
    iget-boolean p1, p0, Lcom/applovin/shadow/okhttp3/Cookie;->httpOnly:Z

    if-eqz p1, :cond_6a

    const-string p1, "; httponly"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final value()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/Cookie;->value:Ljava/lang/String;

    return-object v0
.end method

###### Class com.applovin.shadow.okhttp3.Cookie.Builder (com.applovin.shadow.okhttp3.Cookie$Builder)
.class public final Lcom/applovin/shadow/okhttp3/Cookie$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private domain:Ljava/lang/String;

.field private expiresAt:J

.field private hostOnly:Z

.field private httpOnly:Z

.field private name:Ljava/lang/String;

.field private path:Ljava/lang/String;

.field private persistent:Z

.field private secure:Z

.field private value:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide v0, 0xe677d21fdbffL

    iput-wide v0, p0, Lcom/applovin/shadow/okhttp3/Cookie$Builder;->expiresAt:J

    const-string v0, "/"

    iput-object v0, p0, Lcom/applovin/shadow/okhttp3/Cookie$Builder;->path:Ljava/lang/String;

    return-void
.end method

.method private final domain(Ljava/lang/String;Z)Lcom/applovin/shadow/okhttp3/Cookie$Builder;
    .registers 4

    invoke-static {p1}, Lcom/applovin/shadow/okhttp3/internal/HostnamesKt;->toCanonicalHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_b

    iput-object v0, p0, Lcom/applovin/shadow/okhttp3/Cookie$Builder;->domain:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/applovin/shadow/okhttp3/Cookie$Builder;->hostOnly:Z

    return-object p0

    :cond_b
    new-instance p2, Ljava/lang/IllegalArgumentException;

    const-string v0, "unexpected domain: "

    invoke-static {v0, p1}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method


# virtual methods
.method public final build()Lcom/applovin/shadow/okhttp3/Cookie;
    .registers 13

    new-instance v0, Lcom/applovin/shadow/okhttp3/Cookie;

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/Cookie$Builder;->name:Ljava/lang/String;

    if-eqz v1, :cond_2f

    iget-object v2, p0, Lcom/applovin/shadow/okhttp3/Cookie$Builder;->value:Ljava/lang/String;

    if-eqz v2, :cond_27

    iget-wide v3, p0, Lcom/applovin/shadow/okhttp3/Cookie$Builder;->expiresAt:J

    iget-object v5, p0, Lcom/applovin/shadow/okhttp3/Cookie$Builder;->domain:Ljava/lang/String;

    if-eqz v5, :cond_1f

    iget-object v6, p0, Lcom/applovin/shadow/okhttp3/Cookie$Builder;->path:Ljava/lang/String;

    iget-boolean v7, p0, Lcom/applovin/shadow/okhttp3/Cookie$Builder;->secure:Z

    iget-boolean v8, p0, Lcom/applovin/shadow/okhttp3/Cookie$Builder;->httpOnly:Z

    iget-boolean v9, p0, Lcom/applovin/shadow/okhttp3/Cookie$Builder;->persistent:Z

    iget-boolean v10, p0, Lcom/applovin/shadow/okhttp3/Cookie$Builder;->hostOnly:Z

    const/4 v11, 0x0

    invoke-direct/range {v0 .. v11}, Lcom/applovin/shadow/okhttp3/Cookie;-><init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;ZZZZLkotlin/jvm/internal/g;)V

    return-object v0

    :cond_1f
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "builder.domain == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_27
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "builder.value == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2f
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "builder.name == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final domain(Ljava/lang/String;)Lcom/applovin/shadow/okhttp3/Cookie$Builder;
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/applovin/shadow/okhttp3/Cookie$Builder;->domain(Ljava/lang/String;Z)Lcom/applovin/shadow/okhttp3/Cookie$Builder;

    move-result-object p1

    return-object p1
.end method

.method public final expiresAt(J)Lcom/applovin/shadow/okhttp3/Cookie$Builder;
    .registers 6

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gtz v2, :cond_8

    const-wide/high16 p1, -0x8000000000000000L

    :cond_8
    const-wide v0, 0xe677d21fdbffL

    cmp-long v2, p1, v0

    if-lez v2, :cond_12

    move-wide p1, v0

    :cond_12
    iput-wide p1, p0, Lcom/applovin/shadow/okhttp3/Cookie$Builder;->expiresAt:J

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/applovin/shadow/okhttp3/Cookie$Builder;->persistent:Z

    return-object p0
.end method

.method public final hostOnlyDomain(Ljava/lang/String;)Lcom/applovin/shadow/okhttp3/Cookie$Builder;
    .registers 3

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/applovin/shadow/okhttp3/Cookie$Builder;->domain(Ljava/lang/String;Z)Lcom/applovin/shadow/okhttp3/Cookie$Builder;

    move-result-object p1

    return-object p1
.end method

.method public final httpOnly()Lcom/applovin/shadow/okhttp3/Cookie$Builder;
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/applovin/shadow/okhttp3/Cookie$Builder;->httpOnly:Z

    return-object p0
.end method

.method public final name(Ljava/lang/String;)Lcom/applovin/shadow/okhttp3/Cookie$Builder;
    .registers 3

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    iput-object p1, p0, Lcom/applovin/shadow/okhttp3/Cookie$Builder;->name:Ljava/lang/String;

    return-object p0

    :cond_11
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "name is not trimmed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final path(Ljava/lang/String;)Lcom/applovin/shadow/okhttp3/Cookie$Builder;
    .registers 4

    const-string v0, "/"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_c

    iput-object p1, p0, Lcom/applovin/shadow/okhttp3/Cookie$Builder;->path:Ljava/lang/String;

    return-object p0

    :cond_c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "path must start with \'/\'"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final secure()Lcom/applovin/shadow/okhttp3/Cookie$Builder;
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/applovin/shadow/okhttp3/Cookie$Builder;->secure:Z

    return-object p0
.end method

.method public final value(Ljava/lang/String;)Lcom/applovin/shadow/okhttp3/Cookie$Builder;
    .registers 3

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    iput-object p1, p0, Lcom/applovin/shadow/okhttp3/Cookie$Builder;->value:Ljava/lang/String;

    return-object p0

    :cond_11
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "value is not trimmed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.applovin.shadow.okhttp3.Cookie.Companion (com.applovin.shadow.okhttp3.Cookie$Companion)
.class public final Lcom/applovin/shadow/okhttp3/Cookie$Companion;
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

    invoke-direct {p0}, Lcom/applovin/shadow/okhttp3/Cookie$Companion;-><init>()V

    return-void
.end method

.method public static final synthetic access$domainMatch(Lcom/applovin/shadow/okhttp3/Cookie$Companion;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/applovin/shadow/okhttp3/Cookie$Companion;->domainMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$pathMatch(Lcom/applovin/shadow/okhttp3/Cookie$Companion;Lcom/applovin/shadow/okhttp3/HttpUrl;Ljava/lang/String;)Z
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/applovin/shadow/okhttp3/Cookie$Companion;->pathMatch(Lcom/applovin/shadow/okhttp3/HttpUrl;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private final dateCharacterOffset(Ljava/lang/String;IIZ)I
    .registers 9

    :goto_0
    if-ge p2, p3, :cond_3c

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x20

    const/4 v2, 0x1

    if-ge v0, v1, :cond_f

    const/16 v1, 0x9

    if-ne v0, v1, :cond_33

    :cond_f
    const/16 v1, 0x7f

    if-ge v0, v1, :cond_33

    const/16 v1, 0x30

    const/16 v3, 0x3a

    if-gt v1, v0, :cond_1c

    if-ge v0, v3, :cond_1c

    goto :goto_33

    :cond_1c
    const/16 v1, 0x61

    if-gt v1, v0, :cond_25

    const/16 v1, 0x7b

    if-ge v0, v1, :cond_25

    goto :goto_33

    :cond_25
    const/16 v1, 0x41

    if-gt v1, v0, :cond_2e

    const/16 v1, 0x5b

    if-ge v0, v1, :cond_2e

    goto :goto_33

    :cond_2e
    if-ne v0, v3, :cond_31

    goto :goto_33

    :cond_31
    const/4 v0, 0x0

    goto :goto_34

    :cond_33
    :goto_33
    const/4 v0, 0x1

    :goto_34
    xor-int/lit8 v1, p4, 0x1

    if-ne v0, v1, :cond_39

    return p2

    :cond_39
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_3c
    return p3
.end method

.method private final domainMatch(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    invoke-static {p1, p2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    goto :goto_27

    :cond_8
    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_28

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    sub-int/2addr v2, p2

    sub-int/2addr v2, v1

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result p2

    const/16 v2, 0x2e

    if-ne p2, v2, :cond_28

    invoke-static {p1}, Lcom/applovin/shadow/okhttp3/internal/Util;->canParseAsIpAddress(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_28

    :goto_27
    return v1

    :cond_28
    return v0
.end method

.method private final parseDomain(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x0

    const-string v1, "."

    invoke-static {p1, v1, v0}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1a

    invoke-static {p1, v1}, Lxc/n;->R(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/applovin/shadow/okhttp3/internal/HostnamesKt;->toCanonicalHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_14

    return-object p1

    :cond_14
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    :cond_1a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Failed requirement."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private final parseExpires(Ljava/lang/String;II)J
    .registers 16

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/applovin/shadow/okhttp3/Cookie$Companion;->dateCharacterOffset(Ljava/lang/String;IIZ)I

    move-result p2

    invoke-static {}, Lcom/applovin/shadow/okhttp3/Cookie;->access$getTIME_PATTERN$cp()Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    const/4 v2, -0x1

    const/4 v3, -0x1

    const/4 v4, -0x1

    const/4 v5, -0x1

    const/4 v6, -0x1

    const/4 v7, -0x1

    const/4 v8, -0x1

    :goto_14
    const/4 v9, 0x2

    const/4 v10, 0x1

    if-ge p2, p3, :cond_ae

    add-int/lit8 v11, p2, 0x1

    invoke-direct {p0, p1, v11, p3, v10}, Lcom/applovin/shadow/okhttp3/Cookie$Companion;->dateCharacterOffset(Ljava/lang/String;IIZ)I

    move-result v11

    invoke-virtual {v1, p2, v11}, Ljava/util/regex/Matcher;->region(II)Ljava/util/regex/Matcher;

    if-ne v4, v2, :cond_4b

    invoke-static {}, Lcom/applovin/shadow/okhttp3/Cookie;->access$getTIME_PATTERN$cp()Ljava/util/regex/Pattern;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/util/regex/Matcher;->usePattern(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/regex/Matcher;->matches()Z

    move-result p2

    if-eqz p2, :cond_4b

    invoke-virtual {v1, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v1, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    const/4 p2, 0x3

    invoke-virtual {v1, p2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    goto :goto_a6

    :cond_4b
    if-ne v5, v2, :cond_64

    invoke-static {}, Lcom/applovin/shadow/okhttp3/Cookie;->access$getDAY_OF_MONTH_PATTERN$cp()Ljava/util/regex/Pattern;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/util/regex/Matcher;->usePattern(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/regex/Matcher;->matches()Z

    move-result p2

    if-eqz p2, :cond_64

    invoke-virtual {v1, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    goto :goto_a6

    :cond_64
    if-ne v6, v2, :cond_8e

    invoke-static {}, Lcom/applovin/shadow/okhttp3/Cookie;->access$getMONTH_PATTERN$cp()Ljava/util/regex/Pattern;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/util/regex/Matcher;->usePattern(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/regex/Matcher;->matches()Z

    move-result p2

    if-eqz p2, :cond_8e

    invoke-virtual {v1, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p2

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    invoke-static {}, Lcom/applovin/shadow/okhttp3/Cookie;->access$getMONTH_PATTERN$cp()Ljava/util/regex/Pattern;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/regex/Pattern;->pattern()Ljava/lang/String;

    move-result-object v6

    const/4 v9, 0x6

    invoke-static {v6, p2, v0, v0, v9}, Lxc/n;->H(Ljava/lang/CharSequence;Ljava/lang/String;IZI)I

    move-result p2

    div-int/lit8 v6, p2, 0x4

    goto :goto_a6

    :cond_8e
    if-ne v3, v2, :cond_a6

    invoke-static {}, Lcom/applovin/shadow/okhttp3/Cookie;->access$getYEAR_PATTERN$cp()Ljava/util/regex/Pattern;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/util/regex/Matcher;->usePattern(Ljava/util/regex/Pattern;)Ljava/util/regex/Matcher;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/regex/Matcher;->matches()Z

    move-result p2

    if-eqz p2, :cond_a6

    invoke-virtual {v1, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    :cond_a6
    :goto_a6
    add-int/lit8 v11, v11, 0x1

    invoke-direct {p0, p1, v11, p3, v0}, Lcom/applovin/shadow/okhttp3/Cookie$Companion;->dateCharacterOffset(Ljava/lang/String;IIZ)I

    move-result p2

    goto/16 :goto_14

    :cond_ae
    const/16 p1, 0x46

    if-gt p1, v3, :cond_b8

    const/16 p2, 0x64

    if-ge v3, p2, :cond_b8

    add-int/lit16 v3, v3, 0x76c

    :cond_b8
    if-ltz v3, :cond_be

    if-ge v3, p1, :cond_be

    add-int/lit16 v3, v3, 0x7d0

    :cond_be
    const/16 p1, 0x641

    const-string p2, "Failed requirement."

    if-lt v3, p1, :cond_128

    if-eq v6, v2, :cond_122

    if-gt v10, v5, :cond_11c

    const/16 p1, 0x20

    if-ge v5, p1, :cond_11c

    if-ltz v4, :cond_116

    const/16 p1, 0x18

    if-ge v4, p1, :cond_116

    if-ltz v7, :cond_110

    const/16 p1, 0x3c

    if-ge v7, p1, :cond_110

    if-ltz v8, :cond_10a

    if-ge v8, p1, :cond_10a

    new-instance p1, Ljava/util/GregorianCalendar;

    sget-object p2, Lcom/applovin/shadow/okhttp3/internal/Util;->UTC:Ljava/util/TimeZone;

    invoke-direct {p1, p2}, Ljava/util/GregorianCalendar;-><init>(Ljava/util/TimeZone;)V

    invoke-virtual {p1, v0}, Ljava/util/Calendar;->setLenient(Z)V

    invoke-virtual {p1, v10, v3}, Ljava/util/Calendar;->set(II)V

    sub-int/2addr v6, v10

    invoke-virtual {p1, v9, v6}, Ljava/util/Calendar;->set(II)V

    const/4 p2, 0x5

    invoke-virtual {p1, p2, v5}, Ljava/util/Calendar;->set(II)V

    const/16 p2, 0xb

    invoke-virtual {p1, p2, v4}, Ljava/util/Calendar;->set(II)V

    const/16 p2, 0xc

    invoke-virtual {p1, p2, v7}, Ljava/util/Calendar;->set(II)V

    const/16 p2, 0xd

    invoke-virtual {p1, p2, v8}, Ljava/util/Calendar;->set(II)V

    const/16 p2, 0xe

    invoke-virtual {p1, p2, v0}, Ljava/util/Calendar;->set(II)V

    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p1

    return-wide p1

    :cond_10a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_110
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_116
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_11c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_122
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_128
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private final parseMaxAge(Ljava/lang/String;)J
    .registers 8

    const-wide/high16 v0, -0x8000000000000000L

    :try_start_2
    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2
    :try_end_6
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_6} :catch_e

    const-wide/16 v4, 0x0

    cmp-long p1, v2, v4

    if-gtz p1, :cond_d

    return-wide v0

    :cond_d
    return-wide v2

    :catch_e
    move-exception v2

    const-string v3, "-?\\d+"

    invoke-static {v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->matches()Z

    move-result v3

    if-eqz v3, :cond_2f

    const-string v2, "-"

    const/4 v3, 0x0

    invoke-static {p1, v2, v3}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_29

    goto :goto_2e

    :cond_29
    const-wide v0, 0x7fffffffffffffffL

    :goto_2e
    return-wide v0

    :cond_2f
    throw v2
.end method

.method private final pathMatch(Lcom/applovin/shadow/okhttp3/HttpUrl;Ljava/lang/String;)Z
    .registers 5

    invoke-virtual {p1}, Lcom/applovin/shadow/okhttp3/HttpUrl;->encodedPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_27

    :cond_b
    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_29

    const-string v1, "/"

    invoke-static {p2, v1, v0}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1b

    goto :goto_27

    :cond_1b
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 p2, 0x2f

    if-ne p1, p2, :cond_29

    :goto_27
    const/4 p1, 0x1

    return p1

    :cond_29
    return v0
.end method


# virtual methods
.method public final parse(Lcom/applovin/shadow/okhttp3/HttpUrl;Ljava/lang/String;)Lcom/applovin/shadow/okhttp3/Cookie;
    .registers 5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1, p1, p2}, Lcom/applovin/shadow/okhttp3/Cookie$Companion;->parse$okhttp(JLcom/applovin/shadow/okhttp3/HttpUrl;Ljava/lang/String;)Lcom/applovin/shadow/okhttp3/Cookie;

    move-result-object p1

    return-object p1
.end method

.method public final parse$okhttp(JLcom/applovin/shadow/okhttp3/HttpUrl;Ljava/lang/String;)Lcom/applovin/shadow/okhttp3/Cookie;
    .registers 30

    move-object/from16 v0, p0

    const/4 v5, 0x6

    const/4 v6, 0x0

    const/16 v2, 0x3b

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object/from16 v1, p4

    invoke-static/range {v1 .. v6}, Lcom/applovin/shadow/okhttp3/internal/Util;->delimiterOffset$default(Ljava/lang/String;CIIILjava/lang/Object;)I

    move-result v4

    const/4 v5, 0x2

    const/16 v2, 0x3d

    invoke-static/range {v1 .. v6}, Lcom/applovin/shadow/okhttp3/internal/Util;->delimiterOffset$default(Ljava/lang/String;CIIILjava/lang/Object;)I

    move-result v2

    const/4 v3, 0x0

    if-ne v2, v4, :cond_1c

    :goto_18
    move-object/from16 v16, v3

    goto/16 :goto_120

    :cond_1c
    const/4 v5, 0x0

    const/4 v6, 0x1

    invoke-static {v1, v5, v2, v6, v3}, Lcom/applovin/shadow/okhttp3/internal/Util;->trimSubstring$default(Ljava/lang/String;IIILjava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_29

    goto :goto_18

    :cond_29
    invoke-static {v8}, Lcom/applovin/shadow/okhttp3/internal/Util;->indexOfControlOrNonAscii(Ljava/lang/String;)I

    move-result v7

    const/4 v9, -0x1

    if-eq v7, v9, :cond_31

    goto :goto_18

    :cond_31
    add-int/2addr v2, v6

    invoke-static {v1, v2, v4}, Lcom/applovin/shadow/okhttp3/internal/Util;->trimSubstring(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/applovin/shadow/okhttp3/internal/Util;->indexOfControlOrNonAscii(Ljava/lang/String;)I

    move-result v7

    if-eq v7, v9, :cond_3d

    goto :goto_18

    :cond_3d
    add-int/2addr v4, v6

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v7

    const-wide v11, 0xe677d21fdbffL

    move-object v15, v3

    move-object/from16 v16, v15

    move-wide/from16 v20, v11

    const-wide/16 v13, -0x1

    const/16 v17, 0x0

    const/16 v18, 0x1

    const/16 v19, 0x0

    const/16 v22, 0x0

    :goto_56
    if-ge v4, v7, :cond_c7

    const/16 v6, 0x3b

    invoke-static {v1, v6, v4, v7}, Lcom/applovin/shadow/okhttp3/internal/Util;->delimiterOffset(Ljava/lang/String;CII)I

    move-result v6

    const-wide/16 v23, -0x1

    const/16 v9, 0x3d

    invoke-static {v1, v9, v4, v6}, Lcom/applovin/shadow/okhttp3/internal/Util;->delimiterOffset(Ljava/lang/String;CII)I

    move-result v9

    invoke-static {v1, v4, v9}, Lcom/applovin/shadow/okhttp3/internal/Util;->trimSubstring(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v4

    if-ge v9, v6, :cond_73

    add-int/lit8 v9, v9, 0x1

    invoke-static {v1, v9, v6}, Lcom/applovin/shadow/okhttp3/internal/Util;->trimSubstring(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v9

    goto :goto_75

    :cond_73
    const-string v9, ""

    :goto_75
    const-string v10, "expires"

    invoke-static {v4, v10}, Lxc/l;->r(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_88

    :try_start_7d
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v4

    invoke-direct {v0, v9, v5, v4}, Lcom/applovin/shadow/okhttp3/Cookie$Companion;->parseExpires(Ljava/lang/String;II)J

    move-result-wide v20
    :try_end_85
    .catch Ljava/lang/IllegalArgumentException; {:try_start_7d .. :try_end_85} :catch_c3

    :goto_85
    const/16 v19, 0x1

    goto :goto_c3

    :cond_88
    const-string v10, "max-age"

    invoke-static {v4, v10}, Lxc/l;->r(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_95

    :try_start_90
    invoke-direct {v0, v9}, Lcom/applovin/shadow/okhttp3/Cookie$Companion;->parseMaxAge(Ljava/lang/String;)J

    move-result-wide v13
    :try_end_94
    .catch Ljava/lang/NumberFormatException; {:try_start_90 .. :try_end_94} :catch_c3

    goto :goto_85

    :cond_95
    const-string v10, "domain"

    invoke-static {v4, v10}, Lxc/l;->r(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_a4

    :try_start_9d
    invoke-direct {v0, v9}, Lcom/applovin/shadow/okhttp3/Cookie$Companion;->parseDomain(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15
    :try_end_a1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_9d .. :try_end_a1} :catch_c3

    const/16 v18, 0x0

    goto :goto_c3

    :cond_a4
    const-string v10, "path"

    invoke-static {v4, v10}, Lxc/l;->r(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_ae

    move-object v3, v9

    goto :goto_c3

    :cond_ae
    const-string v9, "secure"

    invoke-static {v4, v9}, Lxc/l;->r(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_b9

    const/16 v22, 0x1

    goto :goto_c3

    :cond_b9
    const-string v9, "httponly"

    invoke-static {v4, v9}, Lxc/l;->r(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_c3

    const/16 v17, 0x1

    :catch_c3
    :cond_c3
    :goto_c3
    add-int/lit8 v4, v6, 0x1

    const/4 v6, 0x1

    goto :goto_56

    :cond_c7
    const-wide/16 v23, -0x1

    const-wide/high16 v6, -0x8000000000000000L

    cmp-long v1, v13, v6

    if-nez v1, :cond_d1

    move-wide v10, v6

    goto :goto_fa

    :cond_d1
    cmp-long v1, v13, v23

    if-eqz v1, :cond_f8

    const-wide v6, 0x20c49ba5e353f7L

    cmp-long v1, v13, v6

    if-gtz v1, :cond_e4

    const/16 v1, 0x3e8

    int-to-long v6, v1

    mul-long v13, v13, v6

    goto :goto_e9

    :cond_e4
    const-wide v13, 0x7fffffffffffffffL

    :goto_e9
    add-long v13, p1, v13

    cmp-long v1, v13, p1

    if-ltz v1, :cond_f6

    cmp-long v1, v13, v11

    if-lez v1, :cond_f4

    goto :goto_f6

    :cond_f4
    move-wide v10, v13

    goto :goto_fa

    :cond_f6
    :goto_f6
    move-wide v10, v11

    goto :goto_fa

    :cond_f8
    move-wide/from16 v10, v20

    :goto_fa
    invoke-virtual/range {p3 .. p3}, Lcom/applovin/shadow/okhttp3/HttpUrl;->host()Ljava/lang/String;

    move-result-object v1

    if-nez v15, :cond_102

    move-object v12, v1

    goto :goto_10a

    :cond_102
    invoke-direct {v0, v1, v15}, Lcom/applovin/shadow/okhttp3/Cookie$Companion;->domainMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_109

    goto :goto_120

    :cond_109
    move-object v12, v15

    :goto_10a
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v4

    if-eq v1, v4, :cond_121

    sget-object v1, Lcom/applovin/shadow/okhttp3/internal/publicsuffix/PublicSuffixDatabase;->Companion:Lcom/applovin/shadow/okhttp3/internal/publicsuffix/PublicSuffixDatabase$Companion;

    invoke-virtual {v1}, Lcom/applovin/shadow/okhttp3/internal/publicsuffix/PublicSuffixDatabase$Companion;->get()Lcom/applovin/shadow/okhttp3/internal/publicsuffix/PublicSuffixDatabase;

    move-result-object v1

    invoke-virtual {v1, v12}, Lcom/applovin/shadow/okhttp3/internal/publicsuffix/PublicSuffixDatabase;->getEffectiveTldPlusOne(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_121

    :goto_120
    return-object v16

    :cond_121
    const-string v1, "/"

    if-eqz v3, :cond_12e

    invoke-static {v3, v1, v5}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_12c

    goto :goto_12e

    :cond_12c
    :goto_12c
    move-object v13, v3

    goto :goto_141

    :cond_12e
    :goto_12e
    invoke-virtual/range {p3 .. p3}, Lcom/applovin/shadow/okhttp3/HttpUrl;->encodedPath()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x2f

    const/4 v6, 0x6

    invoke-static {v3, v4, v5, v6}, Lxc/n;->L(Ljava/lang/CharSequence;CII)I

    move-result v4

    if-eqz v4, :cond_13f

    invoke-virtual {v3, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    :cond_13f
    move-object v3, v1

    goto :goto_12c

    :goto_141
    new-instance v7, Lcom/applovin/shadow/okhttp3/Cookie;

    move/from16 v15, v17

    move/from16 v17, v18

    const/16 v18, 0x0

    move-object v9, v2

    move/from16 v16, v19

    move/from16 v14, v22

    invoke-direct/range {v7 .. v18}, Lcom/applovin/shadow/okhttp3/Cookie;-><init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;ZZZZLkotlin/jvm/internal/g;)V

    return-object v7
.end method

.method public final parseAll(Lcom/applovin/shadow/okhttp3/HttpUrl;Lcom/applovin/shadow/okhttp3/Headers;)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/applovin/shadow/okhttp3/HttpUrl;",
            "Lcom/applovin/shadow/okhttp3/Headers;",
            ")",
            "Ljava/util/List<",
            "Lcom/applovin/shadow/okhttp3/Cookie;",
            ">;"
        }
    .end annotation

    const-string v0, "Set-Cookie"

    invoke-virtual {p2, v0}, Lcom/applovin/shadow/okhttp3/Headers;->values(Ljava/lang/String;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_c
    if-ge v2, v0, :cond_28

    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {p0, p1, v3}, Lcom/applovin/shadow/okhttp3/Cookie$Companion;->parse(Lcom/applovin/shadow/okhttp3/HttpUrl;Ljava/lang/String;)Lcom/applovin/shadow/okhttp3/Cookie;

    move-result-object v3

    if-nez v3, :cond_1b

    goto :goto_25

    :cond_1b
    if-nez v1, :cond_22

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :cond_22
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_25
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_28
    if-eqz v1, :cond_2f

    invoke-static {v1}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_2f
    sget-object p1, Ldc/u;->a:Ldc/u;

    return-object p1
.end method
