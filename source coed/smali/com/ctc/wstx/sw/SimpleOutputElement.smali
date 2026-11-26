###### Class com.ctc.wstx.sw.SimpleOutputElement (com.ctc.wstx.sw.SimpleOutputElement)
.class public final Lcom/ctc/wstx/sw/SimpleOutputElement;
.super Lcom/ctc/wstx/sw/OutputElementBase;


# instance fields
.field protected mAttrSet:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Lcom/ctc/wstx/sw/SimpleOutputElement$AttrName;",
            ">;"
        }
    .end annotation
.end field

.field protected mLocalName:Ljava/lang/String;

.field protected mParent:Lcom/ctc/wstx/sw/SimpleOutputElement;

.field protected mPrefix:Ljava/lang/String;

.field protected mURI:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 3

    invoke-direct {p0}, Lcom/ctc/wstx/sw/OutputElementBase;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mAttrSet:Ljava/util/HashSet;

    iput-object v0, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mParent:Lcom/ctc/wstx/sw/SimpleOutputElement;

    iput-object v0, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mPrefix:Ljava/lang/String;

    const-string v1, ""

    iput-object v1, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mLocalName:Ljava/lang/String;

    iput-object v0, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mURI:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Lcom/ctc/wstx/sw/SimpleOutputElement;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/util/BijectiveNsMap;)V
    .registers 6

    invoke-direct {p0, p1, p5}, Lcom/ctc/wstx/sw/OutputElementBase;-><init>(Lcom/ctc/wstx/sw/OutputElementBase;Lcom/ctc/wstx/util/BijectiveNsMap;)V

    const/4 p5, 0x0

    iput-object p5, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mAttrSet:Ljava/util/HashSet;

    iput-object p1, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mParent:Lcom/ctc/wstx/sw/SimpleOutputElement;

    iput-object p2, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mPrefix:Ljava/lang/String;

    iput-object p3, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mLocalName:Ljava/lang/String;

    iput-object p4, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mURI:Ljava/lang/String;

    return-void
.end method

.method public static createRoot()Lcom/ctc/wstx/sw/SimpleOutputElement;
    .registers 1

    new-instance v0, Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-direct {v0}, Lcom/ctc/wstx/sw/SimpleOutputElement;-><init>()V

    return-object v0
.end method

.method private relink(Lcom/ctc/wstx/sw/SimpleOutputElement;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-super {p0, p1}, Lcom/ctc/wstx/sw/OutputElementBase;->relink(Lcom/ctc/wstx/sw/OutputElementBase;)V

    iput-object p1, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mParent:Lcom/ctc/wstx/sw/SimpleOutputElement;

    iput-object p2, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mPrefix:Ljava/lang/String;

    iput-object p3, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mLocalName:Ljava/lang/String;

    iput-object p4, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mURI:Ljava/lang/String;

    iget-object p2, p1, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapping:Lcom/ctc/wstx/util/BijectiveNsMap;

    iput-object p2, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapping:Lcom/ctc/wstx/util/BijectiveNsMap;

    if-eqz p2, :cond_13

    const/4 p2, 0x1

    goto :goto_14

    :cond_13
    const/4 p2, 0x0

    :goto_14
    iput-boolean p2, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapShared:Z

    iget-object p2, p1, Lcom/ctc/wstx/sw/OutputElementBase;->mDefaultNsURI:Ljava/lang/String;

    iput-object p2, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mDefaultNsURI:Ljava/lang/String;

    iget-object p1, p1, Lcom/ctc/wstx/sw/OutputElementBase;->mRootNsContext:Ljavax/xml/namespace/NamespaceContext;

    iput-object p1, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mRootNsContext:Ljavax/xml/namespace/NamespaceContext;

    return-void
.end method


# virtual methods
.method public addToPool(Lcom/ctc/wstx/sw/SimpleOutputElement;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mParent:Lcom/ctc/wstx/sw/SimpleOutputElement;

    return-void
.end method

.method public checkAttrWrite(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/sw/SimpleOutputElement$AttrName;

    invoke-direct {v0, p1, p2}, Lcom/ctc/wstx/sw/SimpleOutputElement$AttrName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mAttrSet:Ljava/util/HashSet;

    if-nez p1, :cond_10

    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mAttrSet:Ljava/util/HashSet;

    :cond_10
    iget-object p1, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mAttrSet:Ljava/util/HashSet;

    invoke-virtual {p1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_19

    return-void

    :cond_19
    new-instance p1, Ljavax/xml/stream/XMLStreamException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Duplicate attribute write for attribute \'"

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "\'"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public createChild(Ljava/lang/String;)Lcom/ctc/wstx/sw/SimpleOutputElement;
    .registers 9

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mAttrSet:Ljava/util/HashSet;

    new-instance v1, Lcom/ctc/wstx/sw/SimpleOutputElement;

    iget-object v5, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mDefaultNsURI:Ljava/lang/String;

    iget-object v6, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapping:Lcom/ctc/wstx/util/BijectiveNsMap;

    const/4 v3, 0x0

    move-object v2, p0

    move-object v4, p1

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/sw/SimpleOutputElement;-><init>(Lcom/ctc/wstx/sw/SimpleOutputElement;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/util/BijectiveNsMap;)V

    return-object v1
.end method

.method public createChild(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/sw/SimpleOutputElement;
    .registers 11

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mAttrSet:Ljava/util/HashSet;

    new-instance v1, Lcom/ctc/wstx/sw/SimpleOutputElement;

    iget-object v6, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapping:Lcom/ctc/wstx/util/BijectiveNsMap;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/sw/SimpleOutputElement;-><init>(Lcom/ctc/wstx/sw/SimpleOutputElement;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/util/BijectiveNsMap;)V

    return-object v1
.end method

.method public getLocalName()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mLocalName:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljavax/xml/namespace/QName;
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mPrefix:Ljava/lang/String;

    if-nez v0, :cond_e

    new-instance v0, Ljavax/xml/namespace/QName;

    iget-object v1, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mURI:Ljava/lang/String;

    iget-object v2, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mLocalName:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ljavax/xml/namespace/QName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_e
    new-instance v0, Ljavax/xml/namespace/QName;

    iget-object v1, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mURI:Ljava/lang/String;

    iget-object v2, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mLocalName:Ljava/lang/String;

    iget-object v3, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mPrefix:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3}, Ljavax/xml/namespace/QName;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public getNameDesc()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mPrefix:Ljava/lang/String;

    if-eqz v0, :cond_23

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_23

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mPrefix:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mLocalName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_23
    iget-object v0, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mLocalName:Ljava/lang/String;

    if-eqz v0, :cond_30

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_30

    iget-object v0, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mLocalName:Ljava/lang/String;

    return-object v0

    :cond_30
    const-string v0, "#error"

    return-object v0
.end method

.method public getNamespaceURI()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mURI:Ljava/lang/String;

    return-object v0
.end method

.method public getParent()Lcom/ctc/wstx/sw/SimpleOutputElement;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mParent:Lcom/ctc/wstx/sw/SimpleOutputElement;

    return-object v0
.end method

.method public getPrefix()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mPrefix:Ljava/lang/String;

    return-object v0
.end method

.method public isRoot()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mParent:Lcom/ctc/wstx/sw/SimpleOutputElement;

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public reuseAsChild(Lcom/ctc/wstx/sw/SimpleOutputElement;Ljava/lang/String;)Lcom/ctc/wstx/sw/SimpleOutputElement;
    .registers 6

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mAttrSet:Ljava/util/HashSet;

    iget-object v1, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mParent:Lcom/ctc/wstx/sw/SimpleOutputElement;

    iget-object v2, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mDefaultNsURI:Ljava/lang/String;

    invoke-direct {p0, p1, v0, p2, v2}, Lcom/ctc/wstx/sw/SimpleOutputElement;->relink(Lcom/ctc/wstx/sw/SimpleOutputElement;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method public reuseAsChild(Lcom/ctc/wstx/sw/SimpleOutputElement;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/sw/SimpleOutputElement;
    .registers 6

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mAttrSet:Ljava/util/HashSet;

    iget-object v0, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mParent:Lcom/ctc/wstx/sw/SimpleOutputElement;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/sw/SimpleOutputElement;->relink(Lcom/ctc/wstx/sw/SimpleOutputElement;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public setDefaultNsUri(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mDefaultNsURI:Ljava/lang/String;

    return-void
.end method

.method public setPrefix(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/sw/SimpleOutputElement;->mPrefix:Ljava/lang/String;

    return-void
.end method

.method public final setRootNsContext(Ljavax/xml/namespace/NamespaceContext;)V
    .registers 3

    iput-object p1, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mRootNsContext:Ljavax/xml/namespace/NamespaceContext;

    const-string v0, ""

    invoke-interface {p1, v0}, Ljavax/xml/namespace/NamespaceContext;->getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_12

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_12

    iput-object p1, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mDefaultNsURI:Ljava/lang/String;

    :cond_12
    return-void
.end method

###### Class com.ctc.wstx.sw.SimpleOutputElement.AttrName (com.ctc.wstx.sw.SimpleOutputElement$AttrName)
.class final Lcom/ctc/wstx/sw/SimpleOutputElement$AttrName;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AttrName"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/ctc/wstx/sw/SimpleOutputElement$AttrName;",
        ">;"
    }
.end annotation


# instance fields
.field final mHashCode:I

.field final mLocalName:Ljava/lang/String;

.field final mNsURI:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-nez p1, :cond_7

    const-string p1, ""

    :cond_7
    iput-object p1, p0, Lcom/ctc/wstx/sw/SimpleOutputElement$AttrName;->mNsURI:Ljava/lang/String;

    iput-object p2, p0, Lcom/ctc/wstx/sw/SimpleOutputElement$AttrName;->mLocalName:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p1

    mul-int/lit8 p1, p1, 0x1f

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result p2

    xor-int/2addr p1, p2

    iput p1, p0, Lcom/ctc/wstx/sw/SimpleOutputElement$AttrName;->mHashCode:I

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/ctc/wstx/sw/SimpleOutputElement$AttrName;)I
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/sw/SimpleOutputElement$AttrName;->mNsURI:Ljava/lang/String;

    iget-object v1, p1, Lcom/ctc/wstx/sw/SimpleOutputElement$AttrName;->mNsURI:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_13

    iget-object v0, p0, Lcom/ctc/wstx/sw/SimpleOutputElement$AttrName;->mLocalName:Ljava/lang/String;

    iget-object p1, p1, Lcom/ctc/wstx/sw/SimpleOutputElement$AttrName;->mLocalName:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1

    :cond_13
    return v0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    check-cast p1, Lcom/ctc/wstx/sw/SimpleOutputElement$AttrName;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/sw/SimpleOutputElement$AttrName;->compareTo(Lcom/ctc/wstx/sw/SimpleOutputElement$AttrName;)I

    move-result p1

    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/ctc/wstx/sw/SimpleOutputElement$AttrName;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/ctc/wstx/sw/SimpleOutputElement$AttrName;

    iget-object v1, p1, Lcom/ctc/wstx/sw/SimpleOutputElement$AttrName;->mLocalName:Ljava/lang/String;

    iget-object v3, p0, Lcom/ctc/wstx/sw/SimpleOutputElement$AttrName;->mLocalName:Ljava/lang/String;

    if-eq v1, v3, :cond_19

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_19

    return v2

    :cond_19
    iget-object p1, p1, Lcom/ctc/wstx/sw/SimpleOutputElement$AttrName;->mNsURI:Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/sw/SimpleOutputElement$AttrName;->mNsURI:Ljava/lang/String;

    if-eq p1, v1, :cond_27

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_26

    goto :goto_27

    :cond_26
    return v2

    :cond_27
    :goto_27
    return v0
.end method

.method public hashCode()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/sw/SimpleOutputElement$AttrName;->mHashCode:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/sw/SimpleOutputElement$AttrName;->mNsURI:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_23

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ctc/wstx/sw/SimpleOutputElement$AttrName;->mNsURI:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "} "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ctc/wstx/sw/SimpleOutputElement$AttrName;->mLocalName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_23
    iget-object v0, p0, Lcom/ctc/wstx/sw/SimpleOutputElement$AttrName;->mLocalName:Ljava/lang/String;

    return-object v0
.end method
