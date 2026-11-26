###### Class ld.a (ld.a)
.class public final Lld/a;
.super Ljava/lang/Object;

# interfaces
.implements Lkd/a;


# instance fields
.field public final a:Lcc/n;

.field public final b:Lld/x;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lkd/b;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lld/x;Ljava/lang/String;Ljava/util/Map;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lld/x;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Lkd/b;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lld/a;->b:Lld/x;

    iput-object p2, p0, Lld/a;->c:Ljava/lang/String;

    iput-object p3, p0, Lld/a;->d:Ljava/util/Map;

    iget-object p1, p1, Lld/x;->c:Lld/v;

    iget-object p1, p1, Lld/v;->f:Lld/m;

    new-instance p1, Lld/a$c;

    invoke-direct {p1, p0}, Lld/a$c;-><init>(Lld/a;)V

    new-instance p2, Lcc/n;

    invoke-direct {p2, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p2, p0, Lld/a;->a:Lcc/n;

    new-instance p1, Lld/a$b;

    invoke-direct {p1, p0}, Lld/a$b;-><init>(Lld/a;)V

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/HashMap;Z)Ljava/util/LinkedHashMap;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lld/a;->a:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lld/e;

    iget-object v1, v0, Lld/e;->c:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_19
    :goto_19
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_30

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lkd/b;

    invoke-interface {v4}, Lkd/b;->a()Z

    move-result v4

    if-eqz v4, :cond_19

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_19

    :cond_30
    new-instance v1, Ljava/util/ArrayList;

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_3f
    if-ge v5, v3, :cond_66

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Lkd/b;

    invoke-interface {v6}, Lkd/b;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6}, Lkd/b;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-interface {p1, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    if-eqz v8, :cond_5a

    goto :goto_62

    :cond_5a
    invoke-interface {v6}, Lkd/b;->b()Lkd/r;

    move-result-object v6

    invoke-interface {v6}, Lkd/r;->getDefaultValue()Ljava/lang/String;

    move-result-object v8

    :goto_62
    invoke-static {v7, v8, v1}, Landroidx/appcompat/view/menu/r;->i(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V

    goto :goto_3f

    :cond_66
    sget-object p1, Ldc/v;->a:Ldc/v;

    invoke-static {p1}, Ldc/d0;->p(Ljava/util/Map;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    invoke-static {p1, v1}, Ldc/s;->l0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object p1

    :try_start_72
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljavax/xml/parsers/DocumentBuilderFactory;->setNamespaceAware(Z)V

    invoke-virtual {v1}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljavax/xml/parsers/DocumentBuilder;->newDocument()Lorg/w3c/dom/Document;

    move-result-object v1

    invoke-virtual {v0, v1}, Lld/e;->a(Lorg/w3c/dom/Document;)Lorg/w3c/dom/Element;

    move-result-object v3

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x0

    :goto_8b
    if-ge v6, v5, :cond_ac

    invoke-virtual {p1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, Lcc/j;

    iget-object v8, v7, Lcc/j;->a:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    iget-object v7, v7, Lcc/j;->b:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    invoke-interface {v3}, Lorg/w3c/dom/Node;->getOwnerDocument()Lorg/w3c/dom/Document;

    move-result-object v9

    invoke-interface {v9, v8}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v8

    invoke-interface {v3, v8}, Lorg/w3c/dom/Node;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    invoke-interface {v8, v7}, Lorg/w3c/dom/Node;->setTextContent(Ljava/lang/String;)V

    goto :goto_8b

    :cond_ac
    new-instance p1, Ljava/io/StringWriter;

    invoke-direct {p1}, Ljava/io/StringWriter;-><init>()V

    invoke-static {}, Ljavax/xml/transform/TransformerFactory;->newInstance()Ljavax/xml/transform/TransformerFactory;

    move-result-object v3

    invoke-virtual {v3}, Ljavax/xml/transform/TransformerFactory;->newTransformer()Ljavax/xml/transform/Transformer;

    move-result-object v3

    const-string v5, "omit-xml-declaration"

    const-string v6, "yes"

    invoke-virtual {v3, v5, v6}, Ljavax/xml/transform/Transformer;->setOutputProperty(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v5, Ljavax/xml/transform/dom/DOMSource;

    invoke-direct {v5, v1}, Ljavax/xml/transform/dom/DOMSource;-><init>(Lorg/w3c/dom/Node;)V

    new-instance v1, Ljavax/xml/transform/stream/StreamResult;

    invoke-direct {v1, p1}, Ljavax/xml/transform/stream/StreamResult;-><init>(Ljava/io/Writer;)V

    invoke-virtual {v3, v5, v1}, Ljavax/xml/transform/Transformer;->transform(Ljavax/xml/transform/Source;Ljavax/xml/transform/Result;)V

    invoke-virtual {p1}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_d1
    .catch Ljava/lang/Exception; {:try_start_72 .. :try_end_d1} :catch_1e7

    iget-object v1, v0, Lld/e;->a:Lld/x;

    iget-object v3, v1, Lld/x;->c:Lld/v;

    sget v5, Lkd/g;->a:I

    invoke-virtual {v3}, Lld/v;->e()Ljava/lang/String;

    move-result-object v5

    iget-object v6, v1, Lld/x;->f:Ljava/lang/String;

    iget-object v3, v3, Lld/v;->a:Lkd/q;

    invoke-interface {v3}, Lkd/q;->c()I

    move-result v3

    invoke-static {v3, v5, v6}, Lkd/g;->a(ILjava/lang/String;Ljava/lang/String;)Ljava/net/URL;

    move-result-object v3

    new-instance v5, Lkd/k$a;

    invoke-direct {v5, v4}, Lkd/k$a;-><init>(I)V

    new-instance v6, Lnd/c;

    const/4 v7, 0x0

    invoke-direct {v6, v5, v7}, Lnd/c;-><init>(Lnd/c$b;Lnd/c;)V

    new-instance v7, Lkd/k;

    invoke-direct {v7, v5, v6}, Lkd/k;-><init>(Lkd/k$a;Lnd/c;)V

    const-string v8, "POST"

    iput-object v8, v5, Lkd/k$a;->a:Ljava/lang/String;

    invoke-virtual {v7, v3}, Lkd/k;->c(Ljava/net/URL;)V

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "\""

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v1, Lld/x;->d:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x23

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, v0, Lld/e;->b:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x22

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "SOAPACTION"

    invoke-virtual {v7, v3, v1}, Lkd/k;->setHeader(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "User-Agent"

    sget-object v3, Lkd/n;->a:Ljava/lang/String;

    invoke-virtual {v7, v1, v3}, Lkd/k;->setHeader(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "Connection"

    const-string v3, "close"

    invoke-virtual {v7, v1, v3}, Lkd/k;->setHeader(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "Content-Type"

    const-string v3, "text/xml; charset=\"utf-8\""

    invoke-virtual {v7, v1, v3}, Lkd/k;->setHeader(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, v6, Lnd/c;->b:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_144

    new-array p1, v4, [B

    iput-object p1, v6, Lnd/c;->c:[B

    goto :goto_150

    :cond_144
    :try_start_144
    sget-object v1, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    iput-object p1, v6, Lnd/c;->c:[B
    :try_end_14c
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_144 .. :try_end_14c} :catch_14d

    goto :goto_150

    :catch_14d
    invoke-static {}, Landroidx/lifecycle/s;->x()V

    :goto_150
    iget-object p1, v6, Lnd/c;->c:[B

    if-eqz p1, :cond_156

    array-length p1, p1

    goto :goto_157

    :cond_156
    const/4 p1, 0x0

    :goto_157
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, "Content-Length"

    invoke-virtual {v6, v1, p1}, Lnd/c;->setHeader(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lld/c;

    invoke-direct {p1, v7, v4}, Lld/c;-><init>(Ljava/lang/Object;I)V

    new-instance p1, Lkd/h;

    invoke-direct {p1, v4}, Lkd/h;-><init>(Z)V

    invoke-virtual {p1, v7, v4}, Lkd/h;->d(Lkd/k;I)Lkd/l;

    move-result-object p1

    iget-object v1, p1, Lkd/l;->b:Lnd/c;

    iget-object v3, p1, Lkd/l;->a:Lkd/l$b;

    invoke-virtual {v1}, Lnd/c;->c()Ljava/lang/String;

    move-result-object v1

    new-instance v5, Le/q;

    invoke-direct {v5, v1, v2}, Le/q;-><init>(Ljava/lang/Object;I)V

    iget-object v5, v3, Lkd/l$b;->a:Lkd/g$a;

    sget-object v6, Lkd/g$a;->e:Lkd/g$a;

    if-ne v5, v6, :cond_196

    if-eqz v1, :cond_196

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_18a

    goto :goto_196

    :cond_18a
    :try_start_18a
    invoke-static {v1}, Lld/e;->b(Ljava/lang/String;)Ljava/util/LinkedHashMap;

    move-result-object p1
    :try_end_18e
    .catch Ljava/lang/Exception; {:try_start_18a .. :try_end_18e} :catch_18f

    goto :goto_1a8

    :catch_18f
    move-exception p1

    new-instance p2, Ljava/io/IOException;

    invoke-direct {p2, v1, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :cond_196
    :goto_196
    iget-object v3, v3, Lkd/l$b;->a:Lkd/g$a;

    sget-object v5, Lkd/g$a;->d:Lkd/g$a;

    if-ne v3, v5, :cond_1d4

    if-eqz v1, :cond_1d4

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_1d4

    :try_start_1a4
    invoke-virtual {v0, v1}, Lld/e;->c(Ljava/lang/String;)Ljava/util/LinkedHashMap;

    move-result-object p1
    :try_end_1a8
    .catch Ljava/lang/Exception; {:try_start_1a4 .. :try_end_1a8} :catch_1cd

    :goto_1a8
    new-instance v0, Lld/b;

    invoke-direct {v0, p1, v4}, Lld/b;-><init>(Ljava/lang/Object;I)V

    if-nez p2, :cond_1cc

    const-string p2, "UPnPError/errorCode"

    invoke-interface {p1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1b8

    goto :goto_1cc

    :cond_1b8
    new-instance p2, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "error response: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_1cc
    :goto_1cc
    return-object p1

    :catch_1cd
    move-exception p1

    new-instance p2, Ljava/io/IOException;

    invoke-direct {p2, v1, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :cond_1d4
    new-instance p2, Le/r;

    invoke-direct {p2, p1, v2}, Le/r;-><init>(Ljava/lang/Object;I)V

    new-instance p2, Ljava/io/IOException;

    iget-object p1, p1, Lkd/l;->b:Lnd/c;

    iget-object p1, p1, Lnd/c;->d:Lnd/c$b;

    invoke-interface {p1}, Lnd/c$b;->b()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    :catch_1e7
    move-exception p1

    new-instance p2, Ljava/io/IOException;

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

###### Class ld.a.C0272a (ld.a$a)
.class public final Lld/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Lld/x;

.field public b:Ljava/lang/String;

.field public final c:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lld/a$a;->c:Ljava/util/ArrayList;

    return-void
.end method

###### Class ld.a.b (ld.a$b)
.class public final Lld/a$b;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/m;",
        "Lpc/a<",
        "Ljava/util/List<",
        "+",
        "Lkd/b;",
        ">;>;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lld/a;


# direct methods
.method public constructor <init>(Lld/a;)V
    .registers 2

    iput-object p1, p0, Lld/a$b;->a:Lld/a;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lld/a$b;->a:Lld/a;

    iget-object v0, v0, Lld/a;->d:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

###### Class ld.a.c (ld.a$c)
.class public final Lld/a$c;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/m;",
        "Lpc/a<",
        "Lld/e;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lld/a;


# direct methods
.method public constructor <init>(Lld/a;)V
    .registers 2

    iput-object p1, p0, Lld/a$c;->a:Lld/a;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    new-instance v0, Lld/e;

    iget-object v1, p0, Lld/a$c;->a:Lld/a;

    invoke-direct {v0, v1}, Lld/e;-><init>(Lld/a;)V

    return-object v0
.end method
