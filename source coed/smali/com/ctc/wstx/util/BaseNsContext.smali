###### Class com.ctc.wstx.util.BaseNsContext (com.ctc.wstx.util.BaseNsContext)
.class public abstract Lcom/ctc/wstx/util/BaseNsContext;
.super Ljava/lang/Object;

# interfaces
.implements Ljavax/xml/namespace/NamespaceContext;


# static fields
.field protected static final UNDECLARED_NS_URI:Ljava/lang/String; = ""


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract doGetNamespaceURI(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract doGetPrefix(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract doGetPrefixes(Ljava/lang/String;)Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public final getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-eqz p1, :cond_23

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1e

    const-string v0, "xml"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    const-string p1, "http://www.w3.org/XML/1998/namespace"

    return-object p1

    :cond_13
    const-string v0, "xmlns"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    const-string p1, "http://www.w3.org/2000/xmlns/"

    return-object p1

    :cond_1e
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/util/BaseNsContext;->doGetNamespaceURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_23
    new-instance p1, Ljava/lang/IllegalArgumentException;

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_NULL_ARG:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public abstract getNamespaces()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljavax/xml/stream/events/Namespace;",
            ">;"
        }
    .end annotation
.end method

.method public final getPrefix(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-eqz p1, :cond_23

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_23

    const-string v0, "http://www.w3.org/XML/1998/namespace"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    const-string p1, "xml"

    return-object p1

    :cond_13
    const-string v0, "http://www.w3.org/2000/xmlns/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    const-string p1, "xmlns"

    return-object p1

    :cond_1e
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/util/BaseNsContext;->doGetPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_23
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Illegal to pass null/empty prefix as argument."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final getPrefixes(Ljava/lang/String;)Ljava/util/Iterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    if-eqz p1, :cond_2b

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_2b

    const-string v0, "http://www.w3.org/XML/1998/namespace"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    const-string p1, "xml"

    invoke-static {p1}, Lcom/ctc/wstx/util/DataUtil;->singletonIterator(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p1

    return-object p1

    :cond_17
    const-string v0, "http://www.w3.org/2000/xmlns/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_26

    const-string p1, "xmlns"

    invoke-static {p1}, Lcom/ctc/wstx/util/DataUtil;->singletonIterator(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p1

    return-object p1

    :cond_26
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/util/BaseNsContext;->doGetPrefixes(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p1

    return-object p1

    :cond_2b
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Illegal to pass null/empty prefix as argument."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public abstract outputNamespaceDeclarations(Ljava/io/Writer;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract outputNamespaceDeclarations(Ljavax/xml/stream/XMLStreamWriter;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method
