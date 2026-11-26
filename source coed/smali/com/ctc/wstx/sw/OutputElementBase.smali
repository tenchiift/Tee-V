###### Class com.ctc.wstx.sw.OutputElementBase (com.ctc.wstx.sw.OutputElementBase)
.class public abstract Lcom/ctc/wstx/sw/OutputElementBase;
.super Ljava/lang/Object;

# interfaces
.implements Ljavax/xml/namespace/NamespaceContext;


# static fields
.field protected static final DEFAULT_XML_BINDINGS:Lcom/ctc/wstx/util/BijectiveNsMap;

.field public static final PREFIX_MISBOUND:I = 0x2

.field public static final PREFIX_OK:I = 0x1

.field public static final PREFIX_UNBOUND:I = 0x0

.field protected static final sXmlNsPrefix:Ljava/lang/String; = "xml"

.field protected static final sXmlNsURI:Ljava/lang/String; = "http://www.w3.org/XML/1998/namespace"


# instance fields
.field protected mDefaultNsURI:Ljava/lang/String;

.field protected mNsMapShared:Z

.field protected mNsMapping:Lcom/ctc/wstx/util/BijectiveNsMap;

.field protected mRootNsContext:Ljavax/xml/namespace/NamespaceContext;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    invoke-static {}, Lcom/ctc/wstx/util/BijectiveNsMap;->createEmpty()Lcom/ctc/wstx/util/BijectiveNsMap;

    move-result-object v0

    sput-object v0, Lcom/ctc/wstx/sw/OutputElementBase;->DEFAULT_XML_BINDINGS:Lcom/ctc/wstx/util/BijectiveNsMap;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapping:Lcom/ctc/wstx/util/BijectiveNsMap;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapShared:Z

    const-string v1, ""

    iput-object v1, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mDefaultNsURI:Ljava/lang/String;

    iput-object v0, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mRootNsContext:Ljavax/xml/namespace/NamespaceContext;

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/sw/OutputElementBase;Lcom/ctc/wstx/util/BijectiveNsMap;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapping:Lcom/ctc/wstx/util/BijectiveNsMap;

    if-eqz p2, :cond_9

    const/4 p2, 0x1

    goto :goto_a

    :cond_9
    const/4 p2, 0x0

    :goto_a
    iput-boolean p2, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapShared:Z

    iget-object p2, p1, Lcom/ctc/wstx/sw/OutputElementBase;->mDefaultNsURI:Ljava/lang/String;

    iput-object p2, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mDefaultNsURI:Ljava/lang/String;

    iget-object p1, p1, Lcom/ctc/wstx/sw/OutputElementBase;->mRootNsContext:Ljavax/xml/namespace/NamespaceContext;

    iput-object p1, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mRootNsContext:Ljavax/xml/namespace/NamespaceContext;

    return-void
.end method


# virtual methods
.method public final addPrefix(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapping:Lcom/ctc/wstx/util/BijectiveNsMap;

    if-nez v0, :cond_b

    invoke-static {}, Lcom/ctc/wstx/util/BijectiveNsMap;->createEmpty()Lcom/ctc/wstx/util/BijectiveNsMap;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapping:Lcom/ctc/wstx/util/BijectiveNsMap;

    goto :goto_18

    :cond_b
    iget-boolean v1, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapShared:Z

    if-eqz v1, :cond_18

    invoke-virtual {v0}, Lcom/ctc/wstx/util/BijectiveNsMap;->createChild()Lcom/ctc/wstx/util/BijectiveNsMap;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapping:Lcom/ctc/wstx/util/BijectiveNsMap;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapShared:Z

    :cond_18
    :goto_18
    iget-object v0, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapping:Lcom/ctc/wstx/util/BijectiveNsMap;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/util/BijectiveNsMap;->addMapping(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public final generateMapping(Ljava/lang/String;Ljava/lang/String;[I)Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapping:Lcom/ctc/wstx/util/BijectiveNsMap;

    if-nez v0, :cond_b

    invoke-static {}, Lcom/ctc/wstx/util/BijectiveNsMap;->createEmpty()Lcom/ctc/wstx/util/BijectiveNsMap;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapping:Lcom/ctc/wstx/util/BijectiveNsMap;

    goto :goto_18

    :cond_b
    iget-boolean v1, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapShared:Z

    if-eqz v1, :cond_18

    invoke-virtual {v0}, Lcom/ctc/wstx/util/BijectiveNsMap;->createChild()Lcom/ctc/wstx/util/BijectiveNsMap;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapping:Lcom/ctc/wstx/util/BijectiveNsMap;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapShared:Z

    :cond_18
    :goto_18
    iget-object v0, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapping:Lcom/ctc/wstx/util/BijectiveNsMap;

    iget-object v1, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mRootNsContext:Ljavax/xml/namespace/NamespaceContext;

    invoke-virtual {v0, p1, v1, p2, p3}, Lcom/ctc/wstx/util/BijectiveNsMap;->addGeneratedMapping(Ljava/lang/String;Ljavax/xml/namespace/NamespaceContext;Ljava/lang/String;[I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getDefaultNsUri()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mDefaultNsURI:Ljava/lang/String;

    return-object v0
.end method

.method public final getExplicitPrefix(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapping:Lcom/ctc/wstx/util/BijectiveNsMap;

    if-nez v0, :cond_6

    sget-object v0, Lcom/ctc/wstx/sw/OutputElementBase;->DEFAULT_XML_BINDINGS:Lcom/ctc/wstx/util/BijectiveNsMap;

    :cond_6
    invoke-virtual {v0, p1}, Lcom/ctc/wstx/util/BijectiveNsMap;->findPrefixByUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_d

    return-object v0

    :cond_d
    iget-object v0, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mRootNsContext:Ljavax/xml/namespace/NamespaceContext;

    if-eqz v0, :cond_1e

    invoke-interface {v0, p1}, Ljavax/xml/namespace/NamespaceContext;->getPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1e

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1e

    return-object p1

    :cond_1e
    const/4 p1, 0x0

    return-object p1
.end method

.method public abstract getNameDesc()Ljava/lang/String;
.end method

.method public final getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    iget-object p1, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mDefaultNsURI:Ljava/lang/String;

    return-object p1

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapping:Lcom/ctc/wstx/util/BijectiveNsMap;

    if-nez v0, :cond_f

    sget-object v0, Lcom/ctc/wstx/sw/OutputElementBase;->DEFAULT_XML_BINDINGS:Lcom/ctc/wstx/util/BijectiveNsMap;

    :cond_f
    invoke-virtual {v0, p1}, Lcom/ctc/wstx/util/BijectiveNsMap;->findUriByPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_16

    return-object v0

    :cond_16
    iget-object v0, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mRootNsContext:Ljavax/xml/namespace/NamespaceContext;

    if-eqz v0, :cond_1f

    invoke-interface {v0, p1}, Ljavax/xml/namespace/NamespaceContext;->getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1f
    const/4 p1, 0x0

    return-object p1
.end method

.method public final getPrefix(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mDefaultNsURI:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p1, ""

    return-object p1

    :cond_b
    iget-object v0, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapping:Lcom/ctc/wstx/util/BijectiveNsMap;

    if-nez v0, :cond_11

    sget-object v0, Lcom/ctc/wstx/sw/OutputElementBase;->DEFAULT_XML_BINDINGS:Lcom/ctc/wstx/util/BijectiveNsMap;

    :cond_11
    invoke-virtual {v0, p1}, Lcom/ctc/wstx/util/BijectiveNsMap;->findPrefixByUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_18

    return-object v0

    :cond_18
    iget-object v0, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mRootNsContext:Ljavax/xml/namespace/NamespaceContext;

    if-eqz v0, :cond_21

    invoke-interface {v0, p1}, Ljavax/xml/namespace/NamespaceContext;->getPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_21
    const/4 p1, 0x0

    return-object p1
.end method

.method public final getPrefixes(Ljava/lang/String;)Ljava/util/Iterator;
    .registers 5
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

    iget-object v0, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mDefaultNsURI:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    :goto_14
    iget-object v1, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapping:Lcom/ctc/wstx/util/BijectiveNsMap;

    if-eqz v1, :cond_1c

    invoke-virtual {v1, p1, v0}, Lcom/ctc/wstx/util/BijectiveNsMap;->getPrefixesBoundToUri(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    :cond_1c
    iget-object v1, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mRootNsContext:Ljavax/xml/namespace/NamespaceContext;

    if-eqz v1, :cond_4a

    invoke-interface {v1, p1}, Ljavax/xml/namespace/NamespaceContext;->getPrefixes(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object p1

    :goto_24
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_37

    goto :goto_24

    :cond_37
    if-nez v0, :cond_3f

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_46

    :cond_3f
    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_46

    goto :goto_24

    :cond_46
    :goto_46
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_24

    :cond_4a
    if-nez v0, :cond_51

    invoke-static {}, Lcom/ctc/wstx/util/DataUtil;->emptyIterator()Ljava/util/Iterator;

    move-result-object p1

    return-object p1

    :cond_51
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    return-object p1
.end method

.method public final isPrefixValid(Ljava/lang/String;Ljava/lang/String;Z)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-nez p2, :cond_4

    const-string p2, ""

    :cond_4
    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eqz p1, :cond_59

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_f

    goto :goto_59

    :cond_f
    const-string p3, "xml"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_36

    const-string p1, "http://www.w3.org/XML/1998/namespace"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_35

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Namespace prefix \'xml\' can not be bound to non-default namespace (\'"

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\'); has to be the default \'http://www.w3.org/XML/1998/namespace\'"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/OutputElementBase;->throwOutputError(Ljava/lang/String;)V

    :cond_35
    return v1

    :cond_36
    iget-object p3, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapping:Lcom/ctc/wstx/util/BijectiveNsMap;

    if-eqz p3, :cond_3f

    invoke-virtual {p3, p1}, Lcom/ctc/wstx/util/BijectiveNsMap;->findUriByPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    goto :goto_40

    :cond_3f
    const/4 p3, 0x0

    :goto_40
    if-nez p3, :cond_4a

    iget-object v2, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mRootNsContext:Ljavax/xml/namespace/NamespaceContext;

    if-eqz v2, :cond_4a

    invoke-interface {v2, p1}, Ljavax/xml/namespace/NamespaceContext;->getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    :cond_4a
    if-nez p3, :cond_4e

    const/4 p1, 0x0

    return p1

    :cond_4e
    if-eq p3, p2, :cond_58

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_57

    goto :goto_58

    :cond_57
    return v0

    :cond_58
    :goto_58
    return v1

    :cond_59
    :goto_59
    if-eqz p3, :cond_66

    iget-object p1, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mDefaultNsURI:Ljava/lang/String;

    if-eq p2, p1, :cond_65

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6d

    :cond_65
    return v1

    :cond_66
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_6d

    return v1

    :cond_6d
    return v0
.end method

.method public abstract isRoot()Z
.end method

.method public relink(Lcom/ctc/wstx/sw/OutputElementBase;)V
    .registers 3

    iget-object v0, p1, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapping:Lcom/ctc/wstx/util/BijectiveNsMap;

    iput-object v0, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapping:Lcom/ctc/wstx/util/BijectiveNsMap;

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    iput-boolean v0, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapShared:Z

    iget-object v0, p1, Lcom/ctc/wstx/sw/OutputElementBase;->mDefaultNsURI:Ljava/lang/String;

    iput-object v0, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mDefaultNsURI:Ljava/lang/String;

    iget-object p1, p1, Lcom/ctc/wstx/sw/OutputElementBase;->mRootNsContext:Ljavax/xml/namespace/NamespaceContext;

    iput-object p1, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mRootNsContext:Ljavax/xml/namespace/NamespaceContext;

    return-void
.end method

.method public abstract setDefaultNsUri(Ljava/lang/String;)V
.end method

.method public abstract setRootNsContext(Ljavax/xml/namespace/NamespaceContext;)V
.end method

.method public final throwOutputError(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Ljavax/xml/stream/XMLStreamException;

    invoke-direct {v0, p1}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
