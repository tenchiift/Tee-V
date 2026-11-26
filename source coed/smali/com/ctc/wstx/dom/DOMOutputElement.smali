###### Class com.ctc.wstx.dom.DOMOutputElement (com.ctc.wstx.dom.DOMOutputElement)
.class public final Lcom/ctc/wstx/dom/DOMOutputElement;
.super Lcom/ctc/wstx/sw/OutputElementBase;


# instance fields
.field private mDefaultNsSet:Z

.field private mElement:Lorg/w3c/dom/Element;

.field private mParent:Lcom/ctc/wstx/dom/DOMOutputElement;

.field private final mRootNode:Lorg/w3c/dom/Node;


# direct methods
.method private constructor <init>(Lcom/ctc/wstx/dom/DOMOutputElement;Lorg/w3c/dom/Element;Lcom/ctc/wstx/util/BijectiveNsMap;)V
    .registers 5

    invoke-direct {p0, p1, p3}, Lcom/ctc/wstx/sw/OutputElementBase;-><init>(Lcom/ctc/wstx/sw/OutputElementBase;Lcom/ctc/wstx/util/BijectiveNsMap;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/dom/DOMOutputElement;->mRootNode:Lorg/w3c/dom/Node;

    iput-object p1, p0, Lcom/ctc/wstx/dom/DOMOutputElement;->mParent:Lcom/ctc/wstx/dom/DOMOutputElement;

    iput-object p2, p0, Lcom/ctc/wstx/dom/DOMOutputElement;->mElement:Lorg/w3c/dom/Element;

    iput-object p3, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapping:Lcom/ctc/wstx/util/BijectiveNsMap;

    const/4 p2, 0x0

    if-eqz p3, :cond_11

    const/4 p3, 0x1

    goto :goto_12

    :cond_11
    const/4 p3, 0x0

    :goto_12
    iput-boolean p3, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapShared:Z

    iget-object p3, p1, Lcom/ctc/wstx/sw/OutputElementBase;->mDefaultNsURI:Ljava/lang/String;

    iput-object p3, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mDefaultNsURI:Ljava/lang/String;

    iget-object p1, p1, Lcom/ctc/wstx/sw/OutputElementBase;->mRootNsContext:Ljavax/xml/namespace/NamespaceContext;

    iput-object p1, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mRootNsContext:Ljavax/xml/namespace/NamespaceContext;

    iput-boolean p2, p0, Lcom/ctc/wstx/dom/DOMOutputElement;->mDefaultNsSet:Z

    return-void
.end method

.method private constructor <init>(Lorg/w3c/dom/Node;)V
    .registers 4

    invoke-direct {p0}, Lcom/ctc/wstx/sw/OutputElementBase;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/dom/DOMOutputElement;->mRootNode:Lorg/w3c/dom/Node;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/dom/DOMOutputElement;->mParent:Lcom/ctc/wstx/dom/DOMOutputElement;

    iput-object p1, p0, Lcom/ctc/wstx/dom/DOMOutputElement;->mElement:Lorg/w3c/dom/Element;

    iput-object p1, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapping:Lcom/ctc/wstx/util/BijectiveNsMap;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapShared:Z

    const-string v1, ""

    iput-object v1, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mDefaultNsURI:Ljava/lang/String;

    iput-object p1, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mRootNsContext:Ljavax/xml/namespace/NamespaceContext;

    iput-boolean v0, p0, Lcom/ctc/wstx/dom/DOMOutputElement;->mDefaultNsSet:Z

    return-void
.end method

.method public static createRoot(Lorg/w3c/dom/Node;)Lcom/ctc/wstx/dom/DOMOutputElement;
    .registers 2

    new-instance v0, Lcom/ctc/wstx/dom/DOMOutputElement;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/dom/DOMOutputElement;-><init>(Lorg/w3c/dom/Node;)V

    return-object v0
.end method

.method private relink(Lcom/ctc/wstx/dom/DOMOutputElement;Lorg/w3c/dom/Element;)V
    .registers 3

    invoke-super {p0, p1}, Lcom/ctc/wstx/sw/OutputElementBase;->relink(Lcom/ctc/wstx/sw/OutputElementBase;)V

    iput-object p1, p0, Lcom/ctc/wstx/dom/DOMOutputElement;->mParent:Lcom/ctc/wstx/dom/DOMOutputElement;

    iput-object p2, p0, Lcom/ctc/wstx/dom/DOMOutputElement;->mElement:Lorg/w3c/dom/Element;

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/dom/DOMOutputElement;->appendNode(Lorg/w3c/dom/Node;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ctc/wstx/dom/DOMOutputElement;->mDefaultNsSet:Z

    return-void
.end method


# virtual methods
.method public addAttribute(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/dom/DOMOutputElement;->mElement:Lorg/w3c/dom/Element;

    invoke-interface {v0, p1, p2}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public addAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/dom/DOMOutputElement;->mElement:Lorg/w3c/dom/Element;

    invoke-interface {v0, p1, p2, p3}, Lorg/w3c/dom/Element;->setAttributeNS(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public addToPool(Lcom/ctc/wstx/dom/DOMOutputElement;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/dom/DOMOutputElement;->mParent:Lcom/ctc/wstx/dom/DOMOutputElement;

    return-void
.end method

.method public appendChild(Lorg/w3c/dom/Node;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/dom/DOMOutputElement;->mElement:Lorg/w3c/dom/Element;

    invoke-interface {v0, p1}, Lorg/w3c/dom/Node;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    return-void
.end method

.method public appendNode(Lorg/w3c/dom/Node;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/dom/DOMOutputElement;->mRootNode:Lorg/w3c/dom/Node;

    if-eqz v0, :cond_8

    invoke-interface {v0, p1}, Lorg/w3c/dom/Node;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    return-void

    :cond_8
    iget-object v0, p0, Lcom/ctc/wstx/dom/DOMOutputElement;->mElement:Lorg/w3c/dom/Element;

    invoke-interface {v0, p1}, Lorg/w3c/dom/Node;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    return-void
.end method

.method public createAndAttachChild(Lorg/w3c/dom/Element;)Lcom/ctc/wstx/dom/DOMOutputElement;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/dom/DOMOutputElement;->mRootNode:Lorg/w3c/dom/Node;

    if-eqz v0, :cond_8

    invoke-interface {v0, p1}, Lorg/w3c/dom/Node;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    goto :goto_d

    :cond_8
    iget-object v0, p0, Lcom/ctc/wstx/dom/DOMOutputElement;->mElement:Lorg/w3c/dom/Element;

    invoke-interface {v0, p1}, Lorg/w3c/dom/Node;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    :goto_d
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/dom/DOMOutputElement;->createChild(Lorg/w3c/dom/Element;)Lcom/ctc/wstx/dom/DOMOutputElement;

    move-result-object p1

    return-object p1
.end method

.method public createChild(Lorg/w3c/dom/Element;)Lcom/ctc/wstx/dom/DOMOutputElement;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/dom/DOMOutputElement;

    iget-object v1, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mNsMapping:Lcom/ctc/wstx/util/BijectiveNsMap;

    invoke-direct {v0, p0, p1, v1}, Lcom/ctc/wstx/dom/DOMOutputElement;-><init>(Lcom/ctc/wstx/dom/DOMOutputElement;Lorg/w3c/dom/Element;Lcom/ctc/wstx/util/BijectiveNsMap;)V

    return-object v0
.end method

.method public getNameDesc()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/dom/DOMOutputElement;->mElement:Lorg/w3c/dom/Element;

    if-eqz v0, :cond_9

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_9
    const-string v0, "#error"

    return-object v0
.end method

.method public getParent()Lcom/ctc/wstx/dom/DOMOutputElement;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/dom/DOMOutputElement;->mParent:Lcom/ctc/wstx/dom/DOMOutputElement;

    return-object v0
.end method

.method public isRoot()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/dom/DOMOutputElement;->mParent:Lcom/ctc/wstx/dom/DOMOutputElement;

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public reuseAsChild(Lcom/ctc/wstx/dom/DOMOutputElement;Lorg/w3c/dom/Element;)Lcom/ctc/wstx/dom/DOMOutputElement;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/dom/DOMOutputElement;->mParent:Lcom/ctc/wstx/dom/DOMOutputElement;

    invoke-direct {p0, p1, p2}, Lcom/ctc/wstx/dom/DOMOutputElement;->relink(Lcom/ctc/wstx/dom/DOMOutputElement;Lorg/w3c/dom/Element;)V

    return-object v0
.end method

.method public setDefaultNsUri(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mDefaultNsURI:Ljava/lang/String;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ctc/wstx/dom/DOMOutputElement;->mDefaultNsSet:Z

    return-void
.end method

.method public setRootNsContext(Ljavax/xml/namespace/NamespaceContext;)V
    .registers 3

    iput-object p1, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mRootNsContext:Ljavax/xml/namespace/NamespaceContext;

    iget-boolean v0, p0, Lcom/ctc/wstx/dom/DOMOutputElement;->mDefaultNsSet:Z

    if-nez v0, :cond_16

    const-string v0, ""

    invoke-interface {p1, v0}, Ljavax/xml/namespace/NamespaceContext;->getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_16

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_16

    iput-object p1, p0, Lcom/ctc/wstx/sw/OutputElementBase;->mDefaultNsURI:Ljava/lang/String;

    :cond_16
    return-void
.end method
