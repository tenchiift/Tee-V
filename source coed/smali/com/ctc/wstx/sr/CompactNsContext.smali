###### Class com.ctc.wstx.sr.CompactNsContext (com.ctc.wstx.sr.CompactNsContext)
.class public final Lcom/ctc/wstx/sr/CompactNsContext;
.super Lcom/ctc/wstx/util/BaseNsContext;


# instance fields
.field final mFirstLocalNs:I

.field final mLocation:Ljavax/xml/stream/Location;

.field final mNamespaces:[Ljava/lang/String;

.field final mNsLength:I

.field transient mNsList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljavax/xml/stream/events/Namespace;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljavax/xml/stream/Location;[Ljava/lang/String;II)V
    .registers 5

    invoke-direct {p0}, Lcom/ctc/wstx/util/BaseNsContext;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/sr/CompactNsContext;->mLocation:Ljavax/xml/stream/Location;

    iput-object p2, p0, Lcom/ctc/wstx/sr/CompactNsContext;->mNamespaces:[Ljava/lang/String;

    iput p3, p0, Lcom/ctc/wstx/sr/CompactNsContext;->mNsLength:I

    iput p4, p0, Lcom/ctc/wstx/sr/CompactNsContext;->mFirstLocalNs:I

    return-void
.end method


# virtual methods
.method public doGetNamespaceURI(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/sr/CompactNsContext;->mNamespaces:[Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1c

    iget p1, p0, Lcom/ctc/wstx/sr/CompactNsContext;->mNsLength:I

    add-int/lit8 p1, p1, -0x2

    :goto_d
    if-ltz p1, :cond_1b

    aget-object v1, v0, p1

    if-nez v1, :cond_18

    add-int/lit8 p1, p1, 0x1

    aget-object p1, v0, p1

    return-object p1

    :cond_18
    add-int/lit8 p1, p1, -0x2

    goto :goto_d

    :cond_1b
    return-object v2

    :cond_1c
    iget v1, p0, Lcom/ctc/wstx/sr/CompactNsContext;->mNsLength:I

    add-int/lit8 v1, v1, -0x2

    :goto_20
    if-ltz v1, :cond_32

    aget-object v3, v0, v1

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2f

    add-int/lit8 v1, v1, 0x1

    aget-object p1, v0, v1

    return-object p1

    :cond_2f
    add-int/lit8 v1, v1, -0x2

    goto :goto_20

    :cond_32
    return-object v2
.end method

.method public doGetPrefix(Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    iget-object v0, p0, Lcom/ctc/wstx/sr/CompactNsContext;->mNamespaces:[Ljava/lang/String;

    iget v1, p0, Lcom/ctc/wstx/sr/CompactNsContext;->mNsLength:I

    add-int/lit8 v2, v1, -0x1

    :goto_6
    if-lez v2, :cond_2a

    aget-object v3, v0, v2

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_27

    add-int/lit8 v3, v2, -0x1

    aget-object v4, v0, v3

    add-int/lit8 v5, v2, 0x1

    :goto_16
    if-ge v5, v1, :cond_20

    aget-object v6, v0, v5

    if-ne v6, v4, :cond_1d

    goto :goto_27

    :cond_1d
    add-int/lit8 v5, v5, 0x2

    goto :goto_16

    :cond_20
    aget-object p1, v0, v3

    if-nez p1, :cond_26

    const-string p1, ""

    :cond_26
    return-object p1

    :cond_27
    :goto_27
    add-int/lit8 v2, v2, -0x2

    goto :goto_6

    :cond_2a
    const/4 p1, 0x0

    return-object p1
.end method

.method public doGetPrefixes(Ljava/lang/String;)Ljava/util/Iterator;
    .registers 10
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

    iget-object v0, p0, Lcom/ctc/wstx/sr/CompactNsContext;->mNamespaces:[Ljava/lang/String;

    iget v1, p0, Lcom/ctc/wstx/sr/CompactNsContext;->mNsLength:I

    add-int/lit8 v2, v1, -0x1

    const/4 v3, 0x0

    move-object v4, v3

    :goto_8
    if-lez v2, :cond_3c

    aget-object v5, v0, v2

    if-eq v5, p1, :cond_14

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_39

    :cond_14
    add-int/lit8 v5, v2, -0x1

    aget-object v5, v0, v5

    add-int/lit8 v6, v2, 0x1

    :goto_1a
    if-ge v6, v1, :cond_24

    aget-object v7, v0, v6

    if-ne v7, v5, :cond_21

    goto :goto_39

    :cond_21
    add-int/lit8 v6, v6, 0x2

    goto :goto_1a

    :cond_24
    if-nez v5, :cond_28

    const-string v5, ""

    :cond_28
    if-nez v4, :cond_2c

    move-object v4, v5

    goto :goto_39

    :cond_2c
    if-nez v3, :cond_36

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_36
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_39
    :goto_39
    add-int/lit8 v2, v2, -0x2

    goto :goto_8

    :cond_3c
    if-eqz v3, :cond_43

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    return-object p1

    :cond_43
    if-eqz v4, :cond_4a

    invoke-static {v4}, Lcom/ctc/wstx/util/DataUtil;->singletonIterator(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p1

    return-object p1

    :cond_4a
    invoke-static {}, Lcom/ctc/wstx/util/DataUtil;->emptyIterator()Ljava/util/Iterator;

    move-result-object p1

    return-object p1
.end method

.method public getNamespaces()Ljava/util/Iterator;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljavax/xml/stream/events/Namespace;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/CompactNsContext;->mNsList:Ljava/util/ArrayList;

    if-nez v0, :cond_47

    iget v0, p0, Lcom/ctc/wstx/sr/CompactNsContext;->mFirstLocalNs:I

    iget v1, p0, Lcom/ctc/wstx/sr/CompactNsContext;->mNsLength:I

    sub-int/2addr v1, v0

    if-nez v1, :cond_10

    invoke-static {}, Lcom/ctc/wstx/util/DataUtil;->emptyIterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0

    :cond_10
    const/4 v2, 0x2

    if-ne v1, v2, :cond_26

    iget-object v1, p0, Lcom/ctc/wstx/sr/CompactNsContext;->mLocation:Ljavax/xml/stream/Location;

    iget-object v2, p0, Lcom/ctc/wstx/sr/CompactNsContext;->mNamespaces:[Ljava/lang/String;

    aget-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    aget-object v0, v2, v0

    invoke-static {v1, v3, v0}, Lorg/codehaus/stax2/ri/evt/NamespaceEventImpl;->constructNamespace(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;)Lorg/codehaus/stax2/ri/evt/NamespaceEventImpl;

    move-result-object v0

    invoke-static {v0}, Lcom/ctc/wstx/util/DataUtil;->singletonIterator(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v0

    return-object v0

    :cond_26
    new-instance v2, Ljava/util/ArrayList;

    shr-int/lit8 v1, v1, 0x1

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    iget-object v1, p0, Lcom/ctc/wstx/sr/CompactNsContext;->mNamespaces:[Ljava/lang/String;

    iget v3, p0, Lcom/ctc/wstx/sr/CompactNsContext;->mNsLength:I

    :goto_31
    if-ge v0, v3, :cond_45

    iget-object v4, p0, Lcom/ctc/wstx/sr/CompactNsContext;->mLocation:Ljavax/xml/stream/Location;

    aget-object v5, v1, v0

    add-int/lit8 v6, v0, 0x1

    aget-object v6, v1, v6

    invoke-static {v4, v5, v6}, Lorg/codehaus/stax2/ri/evt/NamespaceEventImpl;->constructNamespace(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;)Lorg/codehaus/stax2/ri/evt/NamespaceEventImpl;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x2

    goto :goto_31

    :cond_45
    iput-object v2, p0, Lcom/ctc/wstx/sr/CompactNsContext;->mNsList:Ljava/util/ArrayList;

    :cond_47
    iget-object v0, p0, Lcom/ctc/wstx/sr/CompactNsContext;->mNsList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public outputNamespaceDeclarations(Ljava/io/Writer;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/CompactNsContext;->mNamespaces:[Ljava/lang/String;

    iget v1, p0, Lcom/ctc/wstx/sr/CompactNsContext;->mFirstLocalNs:I

    iget v2, p0, Lcom/ctc/wstx/sr/CompactNsContext;->mNsLength:I

    :goto_6
    if-ge v1, v2, :cond_38

    const/16 v3, 0x20

    invoke-virtual {p1, v3}, Ljava/io/Writer;->write(I)V

    const-string v3, "xmlns"

    invoke-virtual {p1, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    aget-object v3, v0, v1

    if-eqz v3, :cond_24

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_24

    const/16 v4, 0x3a

    invoke-virtual {p1, v4}, Ljava/io/Writer;->write(I)V

    invoke-virtual {p1, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    :cond_24
    const-string v3, "=\""

    invoke-virtual {p1, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    add-int/lit8 v3, v1, 0x1

    aget-object v3, v0, v3

    invoke-virtual {p1, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const/16 v3, 0x22

    invoke-virtual {p1, v3}, Ljava/io/Writer;->write(I)V

    add-int/lit8 v1, v1, 0x2

    goto :goto_6

    :cond_38
    return-void
.end method

.method public outputNamespaceDeclarations(Ljavax/xml/stream/XMLStreamWriter;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/sr/CompactNsContext;->mNamespaces:[Ljava/lang/String;

    iget v1, p0, Lcom/ctc/wstx/sr/CompactNsContext;->mFirstLocalNs:I

    iget v2, p0, Lcom/ctc/wstx/sr/CompactNsContext;->mNsLength:I

    :goto_6
    if-ge v1, v2, :cond_20

    add-int/lit8 v3, v1, 0x1

    aget-object v3, v0, v3

    aget-object v4, v0, v1

    if-eqz v4, :cond_1a

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_1a

    invoke-interface {p1, v4, v3}, Ljavax/xml/stream/XMLStreamWriter;->writeNamespace(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1d

    :cond_1a
    invoke-interface {p1, v3}, Ljavax/xml/stream/XMLStreamWriter;->writeDefaultNamespace(Ljava/lang/String;)V

    :goto_1d
    add-int/lit8 v1, v1, 0x2

    goto :goto_6

    :cond_20
    return-void
.end method
