###### Class okhttp3.internal.http.HttpHeaders (okhttp3.internal.http.HttpHeaders)
.class public final Lokhttp3/internal/http/HttpHeaders;
.super Ljava/lang/Object;


# static fields
.field private static final QUOTED_STRING_DELIMITERS:Lvd/h;

.field private static final TOKEN_DELIMITERS:Lvd/h;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lvd/h;

    sget-object v1, Lxc/a;->b:Ljava/nio/charset/Charset;

    const-string v2, "\"\\"

    invoke-virtual {v2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-direct {v0, v1}, Lvd/h;-><init>([B)V

    iput-object v2, v0, Lvd/h;->c:Ljava/lang/String;

    sput-object v0, Lokhttp3/internal/http/HttpHeaders;->QUOTED_STRING_DELIMITERS:Lvd/h;

    new-instance v0, Lvd/h;

    sget-object v1, Lxc/a;->b:Ljava/nio/charset/Charset;

    const-string v2, "\t ,="

    invoke-virtual {v2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-direct {v0, v1}, Lvd/h;-><init>([B)V

    iput-object v2, v0, Lvd/h;->c:Ljava/lang/String;

    sput-object v0, Lokhttp3/internal/http/HttpHeaders;->TOKEN_DELIMITERS:Lvd/h;

    return-void
.end method

.method public static final hasBody(Lokhttp3/Response;)Z
    .registers 1

    invoke-static {p0}, Lokhttp3/internal/http/HttpHeaders;->promisesBody(Lokhttp3/Response;)Z

    move-result p0

    return p0
.end method

.method public static final parseChallenges(Lokhttp3/Headers;Ljava/lang/String;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lokhttp3/Headers;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lokhttp3/Challenge;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Lokhttp3/Headers;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v1, :cond_36

    invoke-virtual {p0, v2}, Lokhttp3/Headers;->name(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Lxc/l;->r(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_33

    new-instance v3, Lvd/e;

    invoke-direct {v3}, Lvd/e;-><init>()V

    invoke-virtual {p0, v2}, Lokhttp3/Headers;->value(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lvd/e;->F(Ljava/lang/String;)V

    :try_start_22
    invoke-static {v3, v0}, Lokhttp3/internal/http/HttpHeaders;->readChallengeHeader(Lvd/e;Ljava/util/List;)V
    :try_end_25
    .catch Ljava/io/EOFException; {:try_start_22 .. :try_end_25} :catch_26

    goto :goto_33

    :catch_26
    move-exception v3

    sget-object v4, Lokhttp3/internal/platform/Platform;->Companion:Lokhttp3/internal/platform/Platform$Companion;

    invoke-virtual {v4}, Lokhttp3/internal/platform/Platform$Companion;->get()Lokhttp3/internal/platform/Platform;

    move-result-object v4

    const-string v5, "Unable to parse challenge"

    const/4 v6, 0x5

    invoke-virtual {v4, v5, v6, v3}, Lokhttp3/internal/platform/Platform;->log(Ljava/lang/String;ILjava/lang/Throwable;)V

    :cond_33
    :goto_33
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_36
    return-object v0
.end method

.method public static final promisesBody(Lokhttp3/Response;)Z
    .registers 9

    invoke-virtual {p0}, Lokhttp3/Response;->request()Lokhttp3/Request;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/Request;->method()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HEAD"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_12

    return v1

    :cond_12
    invoke-virtual {p0}, Lokhttp3/Response;->code()I

    move-result v0

    const/16 v2, 0x64

    const/4 v3, 0x1

    if-lt v0, v2, :cond_1f

    const/16 v2, 0xc8

    if-lt v0, v2, :cond_28

    :cond_1f
    const/16 v2, 0xcc

    if-eq v0, v2, :cond_28

    const/16 v2, 0x130

    if-eq v0, v2, :cond_28

    return v3

    :cond_28
    invoke-static {p0}, Lokhttp3/internal/Util;->headersContentLength(Lokhttp3/Response;)J

    move-result-wide v4

    const-wide/16 v6, -0x1

    cmp-long v0, v4, v6

    if-nez v0, :cond_44

    const-string v0, "Transfer-Encoding"

    const/4 v2, 0x2

    const/4 v4, 0x0

    invoke-static {p0, v0, v4, v2, v4}, Lokhttp3/Response;->header$default(Lokhttp3/Response;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "chunked"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_43

    goto :goto_44

    :cond_43
    return v1

    :cond_44
    :goto_44
    return v3
.end method

.method private static final readChallengeHeader(Lvd/e;Ljava/util/List;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lvd/e;",
            "Ljava/util/List<",
            "Lokhttp3/Challenge;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_1
    move-object v1, v0

    :goto_2
    if-nez v1, :cond_f

    invoke-static {p0}, Lokhttp3/internal/http/HttpHeaders;->skipCommasAndWhitespace(Lvd/e;)Z

    invoke-static {p0}, Lokhttp3/internal/http/HttpHeaders;->readToken(Lvd/e;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_f

    goto/16 :goto_af

    :cond_f
    invoke-static {p0}, Lokhttp3/internal/http/HttpHeaders;->skipCommasAndWhitespace(Lvd/e;)Z

    move-result v2

    invoke-static {p0}, Lokhttp3/internal/http/HttpHeaders;->readToken(Lvd/e;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_2c

    invoke-virtual {p0}, Lvd/e;->exhausted()Z

    move-result p0

    if-nez p0, :cond_21

    goto/16 :goto_af

    :cond_21
    new-instance p0, Lokhttp3/Challenge;

    sget-object v0, Ldc/v;->a:Ldc/v;

    invoke-direct {p0, v1, v0}, Lokhttp3/Challenge;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    :cond_2c
    const/16 v4, 0x3d

    invoke-static {p0, v4}, Lokhttp3/internal/Util;->skipAll(Lvd/e;B)I

    move-result v5

    invoke-static {p0}, Lokhttp3/internal/http/HttpHeaders;->skipCommasAndWhitespace(Lvd/e;)Z

    move-result v6

    if-nez v2, :cond_5e

    if-nez v6, :cond_40

    invoke-virtual {p0}, Lvd/e;->exhausted()Z

    move-result v2

    if-eqz v2, :cond_5e

    :cond_40
    new-instance v2, Lokhttp3/Challenge;

    invoke-static {v3}, Landroidx/appcompat/app/q;->d(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "="

    invoke-static {v5, v4}, Lxc/l;->s(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v3

    invoke-direct {v2, v1, v3}, Lokhttp3/Challenge;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_5e
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-static {p0, v4}, Lokhttp3/internal/Util;->skipAll(Lvd/e;B)I

    move-result v6

    add-int/2addr v6, v5

    :goto_68
    if-nez v3, :cond_79

    invoke-static {p0}, Lokhttp3/internal/http/HttpHeaders;->readToken(Lvd/e;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p0}, Lokhttp3/internal/http/HttpHeaders;->skipCommasAndWhitespace(Lvd/e;)Z

    move-result v5

    if-nez v5, :cond_b2

    invoke-static {p0, v4}, Lokhttp3/internal/Util;->skipAll(Lvd/e;B)I

    move-result v5

    move v6, v5

    :cond_79
    if-eqz v6, :cond_b2

    const/4 v5, 0x1

    if-le v6, v5, :cond_7f

    goto :goto_af

    :cond_7f
    invoke-static {p0}, Lokhttp3/internal/http/HttpHeaders;->skipCommasAndWhitespace(Lvd/e;)Z

    move-result v5

    if-eqz v5, :cond_86

    goto :goto_af

    :cond_86
    const/16 v5, 0x22

    invoke-static {p0, v5}, Lokhttp3/internal/http/HttpHeaders;->startsWith(Lvd/e;B)Z

    move-result v5

    if-eqz v5, :cond_93

    invoke-static {p0}, Lokhttp3/internal/http/HttpHeaders;->readQuotedString(Lvd/e;)Ljava/lang/String;

    move-result-object v5

    goto :goto_97

    :cond_93
    invoke-static {p0}, Lokhttp3/internal/http/HttpHeaders;->readToken(Lvd/e;)Ljava/lang/String;

    move-result-object v5

    :goto_97
    if-nez v5, :cond_9a

    goto :goto_af

    :cond_9a
    invoke-interface {v2, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_a3

    goto :goto_af

    :cond_a3
    invoke-static {p0}, Lokhttp3/internal/http/HttpHeaders;->skipCommasAndWhitespace(Lvd/e;)Z

    move-result v3

    if-nez v3, :cond_b0

    invoke-virtual {p0}, Lvd/e;->exhausted()Z

    move-result v3

    if-nez v3, :cond_b0

    :goto_af
    return-void

    :cond_b0
    move-object v3, v0

    goto :goto_68

    :cond_b2
    new-instance v4, Lokhttp3/Challenge;

    invoke-direct {v4, v1, v2}, Lokhttp3/Challenge;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    invoke-interface {p1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v1, v3

    goto/16 :goto_2
.end method

.method private static final readQuotedString(Lvd/e;)Ljava/lang/String;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    invoke-virtual {p0}, Lvd/e;->readByte()B

    move-result v0

    const/16 v1, 0x22

    if-ne v0, v1, :cond_41

    new-instance v0, Lvd/e;

    invoke-direct {v0}, Lvd/e;-><init>()V

    :goto_d
    sget-object v2, Lokhttp3/internal/http/HttpHeaders;->QUOTED_STRING_DELIMITERS:Lvd/h;

    invoke-virtual {p0, v2}, Lvd/e;->k(Lvd/h;)J

    move-result-wide v2

    const-wide/16 v4, -0x1

    const/4 v6, 0x0

    cmp-long v7, v2, v4

    if-nez v7, :cond_1b

    return-object v6

    :cond_1b
    invoke-virtual {p0, v2, v3}, Lvd/e;->i(J)B

    move-result v4

    if-ne v4, v1, :cond_2c

    invoke-virtual {v0, p0, v2, v3}, Lvd/e;->write(Lvd/e;J)V

    invoke-virtual {p0}, Lvd/e;->readByte()B

    invoke-virtual {v0}, Lvd/e;->readUtf8()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2c
    iget-wide v4, p0, Lvd/e;->b:J

    const-wide/16 v7, 0x1

    add-long v9, v2, v7

    cmp-long v11, v4, v9

    if-nez v11, :cond_37

    return-object v6

    :cond_37
    invoke-virtual {v0, p0, v2, v3}, Lvd/e;->write(Lvd/e;J)V

    invoke-virtual {p0}, Lvd/e;->readByte()B

    invoke-virtual {v0, p0, v7, v8}, Lvd/e;->write(Lvd/e;J)V

    goto :goto_d

    :cond_41
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Failed requirement."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static final readToken(Lvd/e;)Ljava/lang/String;
    .registers 6

    sget-object v0, Lokhttp3/internal/http/HttpHeaders;->TOKEN_DELIMITERS:Lvd/h;

    invoke-virtual {p0, v0}, Lvd/e;->k(Lvd/h;)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_e

    iget-wide v0, p0, Lvd/e;->b:J

    :cond_e
    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1b

    sget-object v2, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0, v1, v2}, Lvd/e;->readString(JLjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1b
    const/4 p0, 0x0

    return-object p0
.end method

.method public static final receiveHeaders(Lokhttp3/CookieJar;Lokhttp3/HttpUrl;Lokhttp3/Headers;)V
    .registers 4

    sget-object v0, Lokhttp3/CookieJar;->NO_COOKIES:Lokhttp3/CookieJar;

    if-ne p0, v0, :cond_5

    goto :goto_11

    :cond_5
    sget-object v0, Lokhttp3/Cookie;->Companion:Lokhttp3/Cookie$Companion;

    invoke-virtual {v0, p1, p2}, Lokhttp3/Cookie$Companion;->parseAll(Lokhttp3/HttpUrl;Lokhttp3/Headers;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12

    :goto_11
    return-void

    :cond_12
    invoke-interface {p0, p1, p2}, Lokhttp3/CookieJar;->saveFromResponse(Lokhttp3/HttpUrl;Ljava/util/List;)V

    return-void
.end method

.method private static final skipCommasAndWhitespace(Lvd/e;)Z
    .registers 4

    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p0}, Lvd/e;->exhausted()Z

    move-result v1

    if-nez v1, :cond_23

    const-wide/16 v1, 0x0

    invoke-virtual {p0, v1, v2}, Lvd/e;->i(J)B

    move-result v1

    const/16 v2, 0x2c

    if-ne v1, v2, :cond_16

    invoke-virtual {p0}, Lvd/e;->readByte()B

    const/4 v0, 0x1

    goto :goto_1

    :cond_16
    const/16 v2, 0x20

    if-ne v1, v2, :cond_1b

    goto :goto_1f

    :cond_1b
    const/16 v2, 0x9

    if-ne v1, v2, :cond_23

    :goto_1f
    invoke-virtual {p0}, Lvd/e;->readByte()B

    goto :goto_1

    :cond_23
    return v0
.end method

.method private static final startsWith(Lvd/e;B)Z
    .registers 4

    invoke-virtual {p0}, Lvd/e;->exhausted()Z

    move-result v0

    if-nez v0, :cond_10

    const-wide/16 v0, 0x0

    invoke-virtual {p0, v0, v1}, Lvd/e;->i(J)B

    move-result p0

    if-ne p0, p1, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method
