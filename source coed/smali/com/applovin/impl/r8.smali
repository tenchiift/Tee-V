###### Class com.applovin.impl.r8 (com.applovin.impl.r8)
.class public Lcom/applovin/impl/r8;
.super Ljava/lang/Object;


# instance fields
.field private final a:Lcom/applovin/impl/sdk/p;

.field private b:Ljava/util/Stack;

.field private c:Ljava/lang/StringBuilder;

.field private d:J

.field private e:Lcom/applovin/impl/r8$b;


# direct methods
.method public constructor <init>(Lcom/applovin/impl/sdk/l;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_c

    invoke-virtual {p1}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    move-result-object p1

    iput-object p1, p0, Lcom/applovin/impl/r8;->a:Lcom/applovin/impl/sdk/p;

    return-void

    :cond_c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "No sdk specified."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static synthetic a(Lcom/applovin/impl/r8;J)J
    .registers 3

    iput-wide p1, p0, Lcom/applovin/impl/r8;->d:J

    return-wide p1
.end method

.method public static a(Ljava/lang/String;Lcom/applovin/impl/sdk/l;)Lcom/applovin/impl/q8;
    .registers 3

    new-instance v0, Lcom/applovin/impl/r8;

    invoke-direct {v0, p1}, Lcom/applovin/impl/r8;-><init>(Lcom/applovin/impl/sdk/l;)V

    invoke-virtual {v0, p0}, Lcom/applovin/impl/r8;->a(Ljava/lang/String;)Lcom/applovin/impl/q8;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic a(Lcom/applovin/impl/r8;Lcom/applovin/impl/r8$b;)Lcom/applovin/impl/r8$b;
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/r8;->e:Lcom/applovin/impl/r8$b;

    return-object p1
.end method

.method public static synthetic a(Lcom/applovin/impl/r8;)Lcom/applovin/impl/sdk/p;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/r8;->a:Lcom/applovin/impl/sdk/p;

    return-object p0
.end method

.method public static synthetic a(Lcom/applovin/impl/r8;Lorg/xml/sax/Attributes;)Ljava/util/Map;
    .registers 2

    invoke-direct {p0, p1}, Lcom/applovin/impl/r8;->a(Lorg/xml/sax/Attributes;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method private a(Lorg/xml/sax/Attributes;)Ljava/util/Map;
    .registers 7

    if-eqz p1, :cond_1d

    invoke-interface {p1}, Lorg/xml/sax/Attributes;->getLength()I

    move-result v0

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1, v0}, Ljava/util/HashMap;-><init>(I)V

    const/4 v2, 0x0

    :goto_c
    if-ge v2, v0, :cond_1c

    invoke-interface {p1, v2}, Lorg/xml/sax/Attributes;->getQName(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v2}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_1c
    return-object v1

    :cond_1d
    sget-object p1, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    return-object p1
.end method

.method public static synthetic b(Lcom/applovin/impl/r8;)J
    .registers 3

    iget-wide v0, p0, Lcom/applovin/impl/r8;->d:J

    return-wide v0
.end method

.method public static synthetic c(Lcom/applovin/impl/r8;)Ljava/util/Stack;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/r8;->b:Ljava/util/Stack;

    return-object p0
.end method

.method public static synthetic d(Lcom/applovin/impl/r8;)Lcom/applovin/impl/r8$b;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/r8;->e:Lcom/applovin/impl/r8$b;

    return-object p0
.end method

.method public static synthetic e(Lcom/applovin/impl/r8;)Ljava/lang/StringBuilder;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/r8;->c:Ljava/lang/StringBuilder;

    return-object p0
.end method


# virtual methods
.method public a(Ljava/lang/String;)Lcom/applovin/impl/q8;
    .registers 3

    if-eqz p1, :cond_28

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/applovin/impl/r8;->c:Ljava/lang/StringBuilder;

    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/applovin/impl/r8;->b:Ljava/util/Stack;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/applovin/impl/r8;->e:Lcom/applovin/impl/r8$b;

    new-instance v0, Lcom/applovin/impl/r8$a;

    invoke-direct {v0, p0}, Lcom/applovin/impl/r8$a;-><init>(Lcom/applovin/impl/r8;)V

    invoke-static {p1, v0}, Landroid/util/Xml;->parse(Ljava/lang/String;Lorg/xml/sax/ContentHandler;)V

    iget-object p1, p0, Lcom/applovin/impl/r8;->e:Lcom/applovin/impl/r8$b;

    if-eqz p1, :cond_20

    return-object p1

    :cond_20
    new-instance p1, Lorg/xml/sax/SAXException;

    const-string v0, "Unable to parse XML into node"

    invoke-direct {p1, v0}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_28
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Unable to parse. No XML specified."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.applovin.impl.r8.a (com.applovin.impl.r8$a)
.class Lcom/applovin/impl/r8$a;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/xml/sax/ContentHandler;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/applovin/impl/r8;


# direct methods
.method public constructor <init>(Lcom/applovin/impl/r8;)V
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/r8$a;->a:Lcom/applovin/impl/r8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public characters([CII)V
    .registers 5

    new-instance v0, Ljava/lang/String;

    invoke-static {p1, p2, p3}, Ljava/util/Arrays;->copyOfRange([CII)[C

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/applovin/impl/sdk/utils/StringUtils;->isValidString(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_1c

    iget-object p2, p0, Lcom/applovin/impl/r8$a;->a:Lcom/applovin/impl/r8;

    invoke-static {p2}, Lcom/applovin/impl/r8;->e(Lcom/applovin/impl/r8;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1c
    return-void
.end method

.method public endDocument()V
    .registers 6

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toSeconds(J)J

    move-result-wide v0

    iget-object v2, p0, Lcom/applovin/impl/r8$a;->a:Lcom/applovin/impl/r8;

    invoke-static {v2}, Lcom/applovin/impl/r8;->b(Lcom/applovin/impl/r8;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    iget-object v2, p0, Lcom/applovin/impl/r8$a;->a:Lcom/applovin/impl/r8;

    invoke-static {v2}, Lcom/applovin/impl/r8;->a(Lcom/applovin/impl/r8;)Lcom/applovin/impl/sdk/p;

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v2

    if-eqz v2, :cond_2f

    iget-object v2, p0, Lcom/applovin/impl/r8$a;->a:Lcom/applovin/impl/r8;

    invoke-static {v2}, Lcom/applovin/impl/r8;->a(Lcom/applovin/impl/r8;)Lcom/applovin/impl/sdk/p;

    move-result-object v2

    const-string v3, "Finished parsing in "

    const-string v4, " seconds"

    invoke-static {v3, v0, v1, v4}, Landroidx/appcompat/app/s;->e(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "XmlParser"

    invoke-virtual {v2, v1, v0}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2f
    return-void
.end method

.method public endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    iget-object p1, p0, Lcom/applovin/impl/r8$a;->a:Lcom/applovin/impl/r8;

    invoke-static {p1}, Lcom/applovin/impl/r8;->c(Lcom/applovin/impl/r8;)Ljava/util/Stack;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/applovin/impl/r8$b;

    invoke-static {p1, p2}, Lcom/applovin/impl/r8;->a(Lcom/applovin/impl/r8;Lcom/applovin/impl/r8$b;)Lcom/applovin/impl/r8$b;

    iget-object p1, p0, Lcom/applovin/impl/r8$a;->a:Lcom/applovin/impl/r8;

    invoke-static {p1}, Lcom/applovin/impl/r8;->d(Lcom/applovin/impl/r8;)Lcom/applovin/impl/r8$b;

    move-result-object p1

    iget-object p2, p0, Lcom/applovin/impl/r8$a;->a:Lcom/applovin/impl/r8;

    invoke-static {p2}, Lcom/applovin/impl/r8;->e(Lcom/applovin/impl/r8;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/applovin/impl/r8$b;->d(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/applovin/impl/r8$a;->a:Lcom/applovin/impl/r8;

    invoke-static {p1}, Lcom/applovin/impl/r8;->e(Lcom/applovin/impl/r8;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->setLength(I)V

    return-void
.end method

.method public endPrefixMapping(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public ignorableWhitespace([CII)V
    .registers 4

    return-void
.end method

.method public processingInstruction(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    return-void
.end method

.method public setDocumentLocator(Lorg/xml/sax/Locator;)V
    .registers 2

    return-void
.end method

.method public skippedEntity(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public startDocument()V
    .registers 5

    iget-object v0, p0, Lcom/applovin/impl/r8$a;->a:Lcom/applovin/impl/r8;

    invoke-static {v0}, Lcom/applovin/impl/r8;->a(Lcom/applovin/impl/r8;)Lcom/applovin/impl/sdk/p;

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/applovin/impl/r8$a;->a:Lcom/applovin/impl/r8;

    invoke-static {v0}, Lcom/applovin/impl/r8;->a(Lcom/applovin/impl/r8;)Lcom/applovin/impl/sdk/p;

    move-result-object v0

    const-string v1, "XmlParser"

    const-string v2, "Begin parsing..."

    invoke-virtual {v0, v1, v2}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_18
    iget-object v0, p0, Lcom/applovin/impl/r8$a;->a:Lcom/applovin/impl/r8;

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/TimeUnit;->toSeconds(J)J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/applovin/impl/r8;->a(Lcom/applovin/impl/r8;J)J

    return-void
.end method

.method public startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .registers 6

    :try_start_0
    iget-object p1, p0, Lcom/applovin/impl/r8$a;->a:Lcom/applovin/impl/r8;

    invoke-static {p1}, Lcom/applovin/impl/r8;->c(Lcom/applovin/impl/r8;)Ljava/util/Stack;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1b

    iget-object p1, p0, Lcom/applovin/impl/r8$a;->a:Lcom/applovin/impl/r8;

    invoke-static {p1}, Lcom/applovin/impl/r8;->c(Lcom/applovin/impl/r8;)Ljava/util/Stack;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/applovin/impl/r8$b;

    goto :goto_1c

    :catch_19
    move-exception p1

    goto :goto_36

    :cond_1b
    const/4 p1, 0x0

    :goto_1c
    new-instance p3, Lcom/applovin/impl/r8$b;

    iget-object v0, p0, Lcom/applovin/impl/r8$a;->a:Lcom/applovin/impl/r8;

    invoke-static {v0, p4}, Lcom/applovin/impl/r8;->a(Lcom/applovin/impl/r8;Lorg/xml/sax/Attributes;)Ljava/util/Map;

    move-result-object p4

    invoke-direct {p3, p2, p4, p1}, Lcom/applovin/impl/r8$b;-><init>(Ljava/lang/String;Ljava/util/Map;Lcom/applovin/impl/q8;)V

    if-eqz p1, :cond_2c

    invoke-virtual {p1, p3}, Lcom/applovin/impl/r8$b;->a(Lcom/applovin/impl/q8;)V

    :cond_2c
    iget-object p1, p0, Lcom/applovin/impl/r8$a;->a:Lcom/applovin/impl/r8;

    invoke-static {p1}, Lcom/applovin/impl/r8;->c(Lcom/applovin/impl/r8;)Ljava/util/Stack;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_35} :catch_19

    return-void

    :goto_36
    iget-object p3, p0, Lcom/applovin/impl/r8$a;->a:Lcom/applovin/impl/r8;

    invoke-static {p3}, Lcom/applovin/impl/r8;->a(Lcom/applovin/impl/r8;)Lcom/applovin/impl/sdk/p;

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result p3

    if-eqz p3, :cond_54

    iget-object p3, p0, Lcom/applovin/impl/r8$a;->a:Lcom/applovin/impl/r8;

    invoke-static {p3}, Lcom/applovin/impl/r8;->a(Lcom/applovin/impl/r8;)Lcom/applovin/impl/sdk/p;

    move-result-object p3

    const-string p4, "Unable to process element <"

    const-string v0, ">"

    invoke-static {p4, p2, v0}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string p4, "XmlParser"

    invoke-virtual {p3, p4, p2, p1}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_54
    new-instance p2, Lorg/xml/sax/SAXException;

    const-string p3, "Failed to start element"

    invoke-direct {p2, p3, p1}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    throw p2
.end method

.method public startPrefixMapping(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    return-void
.end method

###### Class com.applovin.impl.r8.b (com.applovin.impl.r8$b)
.class Lcom/applovin/impl/r8$b;
.super Lcom/applovin/impl/q8;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/Map;Lcom/applovin/impl/q8;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/applovin/impl/q8;-><init>(Ljava/lang/String;Ljava/util/Map;Lcom/applovin/impl/q8;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/applovin/impl/q8;)V
    .registers 3

    if-eqz p1, :cond_8

    iget-object v0, p0, Lcom/applovin/impl/q8;->e:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    :cond_8
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "None specified."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public d(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/q8;->d:Ljava/lang/String;

    return-void
.end method
