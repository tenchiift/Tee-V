###### Class ld.e (ld.e)
.class public final Lld/e;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lld/x;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/util/Map;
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
.method public constructor <init>(Lld/a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object v0, p1, Lld/a;->b:Lld/x;

    iput-object v0, p0, Lld/e;->a:Lld/x;

    iget-object v0, p1, Lld/a;->c:Ljava/lang/String;

    iput-object v0, p0, Lld/e;->b:Ljava/lang/String;

    iget-object p1, p1, Lld/a;->d:Ljava/util/Map;

    iput-object p1, p0, Lld/e;->c:Ljava/util/Map;

    return-void
.end method

.method public static b(Ljava/lang/String;)Ljava/util/LinkedHashMap;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/parsers/ParserConfigurationException;,
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-static {p0}, Lsd/d;->a(Ljava/lang/String;)Lorg/w3c/dom/Document;

    move-result-object p0

    invoke-interface {p0}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object p0

    const-string v1, "Body"

    invoke-static {v1, p0}, Lcom/google/android/gms/common/api/internal/n;->c(Ljava/lang/String;Lorg/w3c/dom/Element;)Lorg/w3c/dom/Element;

    move-result-object p0

    if-eqz p0, :cond_e2

    const-string v1, "Fault"

    invoke-static {v1, p0}, Lcom/google/android/gms/common/api/internal/n;->c(Ljava/lang/String;Lorg/w3c/dom/Element;)Lorg/w3c/dom/Element;

    move-result-object p0

    if-eqz p0, :cond_e2

    invoke-interface {p0}, Lorg/w3c/dom/Node;->getFirstChild()Lorg/w3c/dom/Node;

    move-result-object p0

    if-eqz p0, :cond_d1

    :goto_23
    move-object v1, p0

    :goto_24
    if-eqz v1, :cond_31

    instance-of v2, v1, Lorg/w3c/dom/Element;

    if-eqz v2, :cond_2c

    move-object p0, v1

    goto :goto_31

    :cond_2c
    invoke-interface {v1}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v1

    goto :goto_24

    :cond_31
    :goto_31
    instance-of v1, p0, Lorg/w3c/dom/Element;

    if-eqz v1, :cond_d1

    move-object v1, p0

    :goto_36
    if-eqz v1, :cond_43

    instance-of v2, v1, Lorg/w3c/dom/Element;

    if-eqz v2, :cond_3e

    move-object p0, v1

    goto :goto_43

    :cond_3e
    invoke-interface {v1}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v1

    goto :goto_36

    :cond_43
    :goto_43
    instance-of v1, p0, Lorg/w3c/dom/Element;

    const/4 v2, 0x0

    if-nez v1, :cond_49

    move-object p0, v2

    :cond_49
    check-cast p0, Lorg/w3c/dom/Element;

    if-eqz p0, :cond_cb

    invoke-interface {p0}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v1

    invoke-interface {p0}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "detail"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c1

    const-string v3, "UPnPError"

    invoke-static {v3, p0}, Lcom/google/android/gms/common/api/internal/n;->c(Ljava/lang/String;Lorg/w3c/dom/Element;)Lorg/w3c/dom/Element;

    move-result-object p0

    if-eqz p0, :cond_b9

    invoke-interface {p0}, Lorg/w3c/dom/Node;->getFirstChild()Lorg/w3c/dom/Node;

    move-result-object p0

    if-eqz p0, :cond_b9

    :goto_6b
    move-object v3, p0

    :goto_6c
    if-eqz v3, :cond_79

    instance-of v4, v3, Lorg/w3c/dom/Element;

    if-eqz v4, :cond_74

    move-object p0, v3

    goto :goto_79

    :cond_74
    invoke-interface {v3}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v3

    goto :goto_6c

    :cond_79
    :goto_79
    instance-of v3, p0, Lorg/w3c/dom/Element;

    if-eqz v3, :cond_c8

    move-object v3, p0

    :goto_7e
    if-eqz v3, :cond_8b

    instance-of v4, v3, Lorg/w3c/dom/Element;

    if-eqz v4, :cond_86

    move-object p0, v3

    goto :goto_8b

    :cond_86
    invoke-interface {v3}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v3

    goto :goto_7e

    :cond_8b
    :goto_8b
    instance-of v3, p0, Lorg/w3c/dom/Element;

    if-nez v3, :cond_90

    move-object p0, v2

    :cond_90
    check-cast p0, Lorg/w3c/dom/Element;

    if-eqz p0, :cond_b3

    invoke-interface {p0}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "UPnPError/"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p0}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p0}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, v4, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object p0, v3

    goto :goto_6b

    :cond_b3
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0

    :cond_b9
    new-instance p0, Ljava/io/IOException;

    const-string v0, "no UPnPError tag"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_c1
    invoke-interface {p0}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, v3, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_c8
    move-object p0, v1

    goto/16 :goto_23

    :cond_cb
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0

    :cond_d1
    const-string p0, "UPnPError/errorCode"

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_da

    return-object v0

    :cond_da
    new-instance p0, Ljava/io/IOException;

    const-string v0, "no UPnPError/errorCode tag"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_e2
    new-instance p0, Ljava/io/IOException;

    const-string v0, "no response tag"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public final a(Lorg/w3c/dom/Document;)Lorg/w3c/dom/Element;
    .registers 5

    const-string v0, "s:Envelope"

    const-string v1, "http://schemas.xmlsoap.org/soap/envelope/"

    invoke-interface {p1, v1, v0}, Lorg/w3c/dom/Document;->createElementNS(Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v0

    invoke-interface {p1, v0}, Lorg/w3c/dom/Node;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    const-string p1, "s:encodingStyle"

    const-string v2, "http://schemas.xmlsoap.org/soap/encoding/"

    invoke-interface {v0, v1, p1, v2}, Lorg/w3c/dom/Element;->setAttributeNS(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "s:Body"

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getOwnerDocument()Lorg/w3c/dom/Document;

    move-result-object v2

    invoke-interface {v2, v1, p1}, Lorg/w3c/dom/Document;->createElementNS(Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object p1

    invoke-interface {v0, p1}, Lorg/w3c/dom/Node;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    iget-object v0, p0, Lld/e;->a:Lld/x;

    iget-object v0, v0, Lld/x;->d:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "u:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lld/e;->b:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getOwnerDocument()Lorg/w3c/dom/Document;

    move-result-object v2

    invoke-interface {v2, v0, v1}, Lorg/w3c/dom/Document;->createElementNS(Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v0

    invoke-interface {p1, v0}, Lorg/w3c/dom/Node;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    return-object v0
.end method

.method public final c(Ljava/lang/String;)Ljava/util/LinkedHashMap;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/parsers/ParserConfigurationException;,
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lld/e;->b:Ljava/lang/String;

    const-string v3, "Response"

    invoke-static {v1, v2, v3}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Lsd/d;->a(Ljava/lang/String;)Lorg/w3c/dom/Document;

    move-result-object p1

    invoke-interface {p1}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object p1

    const-string v2, "Body"

    invoke-static {v2, p1}, Lcom/google/android/gms/common/api/internal/n;->c(Ljava/lang/String;Lorg/w3c/dom/Element;)Lorg/w3c/dom/Element;

    move-result-object p1

    if-eqz p1, :cond_7c

    invoke-static {v1, p1}, Lcom/google/android/gms/common/api/internal/n;->c(Ljava/lang/String;Lorg/w3c/dom/Element;)Lorg/w3c/dom/Element;

    move-result-object p1

    if-eqz p1, :cond_7c

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getFirstChild()Lorg/w3c/dom/Node;

    move-result-object p1

    if-eqz p1, :cond_7b

    :goto_2e
    move-object v1, p1

    :goto_2f
    if-eqz v1, :cond_3c

    instance-of v2, v1, Lorg/w3c/dom/Element;

    if-eqz v2, :cond_37

    move-object p1, v1

    goto :goto_3c

    :cond_37
    invoke-interface {v1}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v1

    goto :goto_2f

    :cond_3c
    :goto_3c
    instance-of v1, p1, Lorg/w3c/dom/Element;

    if-eqz v1, :cond_7b

    move-object v1, p1

    :goto_41
    if-eqz v1, :cond_4e

    instance-of v2, v1, Lorg/w3c/dom/Element;

    if-eqz v2, :cond_49

    move-object p1, v1

    goto :goto_4e

    :cond_49
    invoke-interface {v1}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v1

    goto :goto_41

    :cond_4e
    :goto_4e
    instance-of v1, p1, Lorg/w3c/dom/Element;

    if-nez v1, :cond_53

    const/4 p1, 0x0

    :cond_53
    check-cast p1, Lorg/w3c/dom/Element;

    if-eqz p1, :cond_75

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v1

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object p1

    iget-object v3, p0, Lld/e;->c:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_70

    new-instance v3, Lld/d;

    invoke-direct {v3, v2, p1}, Lld/d;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :cond_70
    invoke-interface {v0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object p1, v1

    goto :goto_2e

    :cond_75
    new-instance p1, Ljava/util/NoSuchElementException;

    invoke-direct {p1}, Ljava/util/NoSuchElementException;-><init>()V

    throw p1

    :cond_7b
    return-object v0

    :cond_7c
    new-instance p1, Ljava/io/IOException;

    const-string v0, "no response tag"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
