###### Class com.ctc.wstx.evt.MergedNsContext (com.ctc.wstx.evt.MergedNsContext)
.class public Lcom/ctc/wstx/evt/MergedNsContext;
.super Lcom/ctc/wstx/util/BaseNsContext;


# instance fields
.field final mNamespaces:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljavax/xml/stream/events/Namespace;",
            ">;"
        }
    .end annotation
.end field

.field mNsByPrefix:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljavax/xml/stream/events/Namespace;",
            ">;"
        }
    .end annotation
.end field

.field mNsByURI:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljavax/xml/stream/events/Namespace;",
            ">;"
        }
    .end annotation
.end field

.field final mParentCtxt:Ljavax/xml/namespace/NamespaceContext;


# direct methods
.method public constructor <init>(Ljavax/xml/namespace/NamespaceContext;Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/xml/namespace/NamespaceContext;",
            "Ljava/util/List<",
            "Ljavax/xml/stream/events/Namespace;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/ctc/wstx/util/BaseNsContext;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/evt/MergedNsContext;->mNsByPrefix:Ljava/util/Map;

    iput-object v0, p0, Lcom/ctc/wstx/evt/MergedNsContext;->mNsByURI:Ljava/util/Map;

    iput-object p1, p0, Lcom/ctc/wstx/evt/MergedNsContext;->mParentCtxt:Ljavax/xml/namespace/NamespaceContext;

    if-nez p2, :cond_11

    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iput-object p1, p0, Lcom/ctc/wstx/evt/MergedNsContext;->mNamespaces:Ljava/util/List;

    return-void

    :cond_11
    iput-object p2, p0, Lcom/ctc/wstx/evt/MergedNsContext;->mNamespaces:Ljava/util/List;

    return-void
.end method

.method private buildByNsURIMap()Ljava/util/Map;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljavax/xml/stream/events/Namespace;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/evt/MergedNsContext;->mNamespaces:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_b

    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    return-object v0

    :cond_b
    new-instance v1, Ljava/util/LinkedHashMap;

    add-int/lit8 v2, v0, 0x1

    shr-int/lit8 v3, v0, 0x1

    add-int/2addr v2, v3

    invoke-direct {v1, v2}, Ljava/util/LinkedHashMap;-><init>(I)V

    const/4 v2, 0x0

    :goto_16
    if-ge v2, v0, :cond_2e

    iget-object v3, p0, Lcom/ctc/wstx/evt/MergedNsContext;->mNamespaces:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljavax/xml/stream/events/Namespace;

    invoke-interface {v3}, Ljavax/xml/stream/events/Namespace;->getNamespaceURI()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_28

    const-string v4, ""

    :cond_28
    invoke-virtual {v1, v4, v3}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    :cond_2e
    return-object v1
.end method

.method private buildByPrefixMap()Ljava/util/Map;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljavax/xml/stream/events/Namespace;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/evt/MergedNsContext;->mNamespaces:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_b

    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    return-object v0

    :cond_b
    new-instance v1, Ljava/util/LinkedHashMap;

    add-int/lit8 v2, v0, 0x1

    shr-int/lit8 v3, v0, 0x1

    add-int/2addr v2, v3

    invoke-direct {v1, v2}, Ljava/util/LinkedHashMap;-><init>(I)V

    const/4 v2, 0x0

    :goto_16
    if-ge v2, v0, :cond_2e

    iget-object v3, p0, Lcom/ctc/wstx/evt/MergedNsContext;->mNamespaces:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljavax/xml/stream/events/Namespace;

    invoke-interface {v3}, Ljavax/xml/stream/events/Namespace;->getPrefix()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_28

    const-string v4, ""

    :cond_28
    invoke-virtual {v1, v4, v3}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    :cond_2e
    return-object v1
.end method

.method public static construct(Ljavax/xml/namespace/NamespaceContext;Ljava/util/List;)Lcom/ctc/wstx/util/BaseNsContext;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/xml/namespace/NamespaceContext;",
            "Ljava/util/List<",
            "Ljavax/xml/stream/events/Namespace;",
            ">;)",
            "Lcom/ctc/wstx/util/BaseNsContext;"
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/evt/MergedNsContext;

    invoke-direct {v0, p0, p1}, Lcom/ctc/wstx/evt/MergedNsContext;-><init>(Ljavax/xml/namespace/NamespaceContext;Ljava/util/List;)V

    return-object v0
.end method


# virtual methods
.method public doGetNamespaceURI(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/evt/MergedNsContext;->mNsByPrefix:Ljava/util/Map;

    if-nez v0, :cond_a

    invoke-direct {p0}, Lcom/ctc/wstx/evt/MergedNsContext;->buildByPrefixMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/evt/MergedNsContext;->mNsByPrefix:Ljava/util/Map;

    :cond_a
    iget-object v0, p0, Lcom/ctc/wstx/evt/MergedNsContext;->mNsByPrefix:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljavax/xml/stream/events/Namespace;

    if-nez v0, :cond_1d

    iget-object v1, p0, Lcom/ctc/wstx/evt/MergedNsContext;->mParentCtxt:Ljavax/xml/namespace/NamespaceContext;

    if-eqz v1, :cond_1d

    invoke-interface {v1, p1}, Ljavax/xml/namespace/NamespaceContext;->getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1d
    if-nez v0, :cond_21

    const/4 p1, 0x0

    return-object p1

    :cond_21
    invoke-interface {v0}, Ljavax/xml/stream/events/Namespace;->getNamespaceURI()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public doGetPrefix(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/evt/MergedNsContext;->mNsByURI:Ljava/util/Map;

    if-nez v0, :cond_a

    invoke-direct {p0}, Lcom/ctc/wstx/evt/MergedNsContext;->buildByNsURIMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/evt/MergedNsContext;->mNsByURI:Ljava/util/Map;

    :cond_a
    iget-object v0, p0, Lcom/ctc/wstx/evt/MergedNsContext;->mNsByURI:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljavax/xml/stream/events/Namespace;

    if-nez v0, :cond_1d

    iget-object v1, p0, Lcom/ctc/wstx/evt/MergedNsContext;->mParentCtxt:Ljavax/xml/namespace/NamespaceContext;

    if-eqz v1, :cond_1d

    invoke-interface {v1, p1}, Ljavax/xml/namespace/NamespaceContext;->getPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1d
    if-nez v0, :cond_21

    const/4 p1, 0x0

    return-object p1

    :cond_21
    invoke-interface {v0}, Ljavax/xml/stream/events/Namespace;->getPrefix()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public doGetPrefixes(Ljava/lang/String;)Ljava/util/Iterator;
    .registers 8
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

    iget-object v0, p0, Lcom/ctc/wstx/evt/MergedNsContext;->mNamespaces:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v0, :cond_36

    iget-object v3, p0, Lcom/ctc/wstx/evt/MergedNsContext;->mNamespaces:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljavax/xml/stream/events/Namespace;

    invoke-interface {v3}, Ljavax/xml/stream/events/Namespace;->getNamespaceURI()Ljava/lang/String;

    move-result-object v4

    const-string v5, ""

    if-nez v4, :cond_1b

    move-object v4, v5

    :cond_1b
    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_33

    if-nez v1, :cond_28

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :cond_28
    invoke-interface {v3}, Ljavax/xml/stream/events/Namespace;->getPrefix()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_2f

    goto :goto_30

    :cond_2f
    move-object v5, v3

    :goto_30
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_33
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_36
    iget-object v0, p0, Lcom/ctc/wstx/evt/MergedNsContext;->mParentCtxt:Ljavax/xml/namespace/NamespaceContext;

    if-eqz v0, :cond_51

    invoke-interface {v0, p1}, Ljavax/xml/namespace/NamespaceContext;->getPrefixes(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p1

    if-nez v1, :cond_41

    return-object p1

    :cond_41
    :goto_41
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_51

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_41

    :cond_51
    if-nez v1, :cond_58

    invoke-static {}, Lcom/ctc/wstx/util/DataUtil;->emptyIterator()Ljava/util/Iterator;

    move-result-object p1

    return-object p1

    :cond_58
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    return-object p1
.end method

.method public getNamespaces()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljavax/xml/stream/events/Namespace;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/evt/MergedNsContext;->mNamespaces:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public outputNamespaceDeclarations(Ljava/io/Writer;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/evt/MergedNsContext;->mNamespaces:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_7
    if-ge v1, v0, :cond_41

    iget-object v2, p0, Lcom/ctc/wstx/evt/MergedNsContext;->mNamespaces:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljavax/xml/stream/events/Namespace;

    const/16 v3, 0x20

    invoke-virtual {p1, v3}, Ljava/io/Writer;->write(I)V

    const-string v3, "xmlns"

    invoke-virtual {p1, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    invoke-interface {v2}, Ljavax/xml/stream/events/Namespace;->isDefaultNamespaceDeclaration()Z

    move-result v3

    if-nez v3, :cond_2d

    const/16 v3, 0x3a

    invoke-virtual {p1, v3}, Ljava/io/Writer;->write(I)V

    invoke-interface {v2}, Ljavax/xml/stream/events/Namespace;->getPrefix()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    :cond_2d
    const-string v3, "=\""

    invoke-virtual {p1, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    invoke-interface {v2}, Ljavax/xml/stream/events/Namespace;->getNamespaceURI()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const/16 v2, 0x22

    invoke-virtual {p1, v2}, Ljava/io/Writer;->write(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_41
    return-void
.end method

.method public outputNamespaceDeclarations(Ljavax/xml/stream/XMLStreamWriter;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/evt/MergedNsContext;->mNamespaces:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_7
    if-ge v1, v0, :cond_2d

    iget-object v2, p0, Lcom/ctc/wstx/evt/MergedNsContext;->mNamespaces:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljavax/xml/stream/events/Namespace;

    invoke-interface {v2}, Ljavax/xml/stream/events/Namespace;->isDefaultNamespaceDeclaration()Z

    move-result v3

    if-eqz v3, :cond_1f

    invoke-interface {v2}, Ljavax/xml/stream/events/Namespace;->getNamespaceURI()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Ljavax/xml/stream/XMLStreamWriter;->writeDefaultNamespace(Ljava/lang/String;)V

    goto :goto_2a

    :cond_1f
    invoke-interface {v2}, Ljavax/xml/stream/events/Namespace;->getPrefix()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2}, Ljavax/xml/stream/events/Namespace;->getNamespaceURI()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v3, v2}, Ljavax/xml/stream/XMLStreamWriter;->writeNamespace(Ljava/lang/String;Ljava/lang/String;)V

    :goto_2a
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_2d
    return-void
.end method
