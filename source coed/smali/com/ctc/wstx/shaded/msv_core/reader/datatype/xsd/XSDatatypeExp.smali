###### Class com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSDatatypeExp (com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSDatatypeExp)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackPatch;


# instance fields
.field private dt:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

.field private final namespaceUri:Ljava/lang/String;

.field private transient ownerState:Lcom/ctc/wstx/shaded/msv_core/reader/State;

.field private pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

.field private transient renderer:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$Renderer;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V
    .registers 4

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;->getNamespaceUri()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->namespaceUri:Ljava/lang/String;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->dt:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->ownerState:Lcom/ctc/wstx/shaded/msv_core/reader/State;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->renderer:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$Renderer;

    invoke-virtual {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createData(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->namespaceUri:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$Renderer;)V
    .registers 5

    invoke-direct {p0, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->namespaceUri:Ljava/lang/String;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->dt:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    invoke-virtual {p3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getCurrentState()Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->ownerState:Lcom/ctc/wstx/shaded/msv_core/reader/State;

    iput-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->renderer:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$Renderer;

    iget-object p1, p3, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {p3, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->addBackPatchJob(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;)V

    return-void
.end method

.method public static synthetic access$000(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 1

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->dt:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    return-object p0
.end method

.method public static synthetic access$100(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;)Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;
    .registers 1

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    return-object p0
.end method

.method public static makeList(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;)Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->isLateBind()Z

    move-result v0

    if-nez v0, :cond_14

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->dt:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    invoke-static {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->deriveByList(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object p0

    iget-object p1, p3, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    return-object v0

    :cond_14
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$3;

    invoke-direct {v1, p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$3;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;)V

    invoke-direct {v0, p0, p1, p3, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$Renderer;)V

    return-object v0
.end method

.method public static makeUnion(Ljava/lang/String;Ljava/lang/String;Ljava/util/Collection;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;)Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v0

    new-array v0, v0, [Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_30

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    invoke-virtual {v3}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->isLateBind()Z

    move-result v4

    if-eqz v4, :cond_28

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$4;

    invoke-direct {v2, p2, v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$4;-><init>(Ljava/util/Collection;[Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v1, p0, p1, p3, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$Renderer;)V

    return-object v1

    :cond_28
    add-int/lit8 v4, v2, 0x1

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->dt:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    aput-object v3, v0, v2

    move v2, v4

    goto :goto_b

    :cond_30
    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    invoke-static {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->deriveByUnion(Ljava/lang/String;Ljava/lang/String;[Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object p0

    iget-object p1, p3, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {p2, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    return-object p2
.end method


# virtual methods
.method public createFinalizedType(ILcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;)Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;
    .registers 7

    if-nez p1, :cond_3

    return-object p0

    :cond_3
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->isLateBind()Z

    move-result v0

    if-nez v0, :cond_1a

    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/FinalComponent;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->dt:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    invoke-direct {v0, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/FinalComponent;-><init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;I)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {p2, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    return-object p2

    :cond_1a
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->namespaceUri:Ljava/lang/String;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$2;

    invoke-direct {v3, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$2;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;I)V

    invoke-direct {v0, v1, v2, p2, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$Renderer;)V

    return-object v0
.end method

.method public createIncubator()Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeIncubator;
    .registers 3

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->isLateBind()Z

    move-result v0

    if-eqz v0, :cond_10

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->ownerState:Lcom/ctc/wstx/shaded/msv_core/reader/State;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-direct {v0, p0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/LazyTypeIncubator;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;)V

    return-object v0

    :cond_10
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$1;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$1;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;)V

    return-object v0
.end method

.method public getClone()Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->namespaceUri:Ljava/lang/String;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->redefine(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;)V

    return-object v0
.end method

.method public getCreatedType()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->dt:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public getOwnerState()Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->ownerState:Lcom/ctc/wstx/shaded/msv_core/reader/State;

    return-object v0
.end method

.method public getType(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 8

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->dt:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    if-nez p1, :cond_c

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;-><init>()V

    :cond_c
    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;->access$200(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;)Ljava/util/Stack;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/AbstractCollection;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_52

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    const/4 v2, 0x0

    :goto_1d
    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;->access$200(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;)Ljava/util/Stack;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/AbstractCollection;->size()I

    move-result v3

    if-ge v2, v3, :cond_3d

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;->access$200(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;)Ljava/util/Stack;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/util/AbstractList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->ownerState:Lcom/ctc/wstx/shaded/msv_core/reader/State;

    invoke-virtual {v3}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->getLocation()Lorg/xml/sax/Locator;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_1d

    :cond_3d
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->ownerState:Lcom/ctc/wstx/shaded/msv_core/reader/State;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    new-array v1, v1, [Lorg/xml/sax/Locator;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/xml/sax/Locator;

    const-string v1, "GrammarReader.RecursiveDatatypeDefinition"

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError([Lorg/xml/sax/Locator;Ljava/lang/String;[Ljava/lang/Object;)V

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;

    return-object p1

    :cond_52
    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;->access$200(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;)Ljava/util/Stack;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    :try_start_59
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->renderer:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$Renderer;

    invoke-interface {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$Renderer;->render(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->dt:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    :try_end_61
    .catch Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException; {:try_start_59 .. :try_end_61} :catch_62

    goto :goto_7d

    :catch_62
    move-exception v0

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->ownerState:Lcom/ctc/wstx/shaded/msv_core/reader/State;

    iget-object v3, v2, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Object;

    aput-object v0, v5, v1

    invoke-virtual {v2}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->getLocation()Lorg/xml/sax/Locator;

    move-result-object v2

    new-array v4, v4, [Lorg/xml/sax/Locator;

    aput-object v2, v4, v1

    const-string v1, "GrammarReader.BadType"

    invoke-virtual {v3, v1, v5, v0, v4}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;[Ljava/lang/Object;Ljava/lang/Exception;[Lorg/xml/sax/Locator;)V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->dt:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    :goto_7d
    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;->access$200(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;)Ljava/util/Stack;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->dt:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    if-eqz p1, :cond_93

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createData(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->dt:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    return-object p1

    :cond_93
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public final isLateBind()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->dt:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public patch()V
    .registers 2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->getType(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    return-void
.end method

.method public redefine(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;)V
    .registers 3

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->dt:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->dt:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->ownerState:Lcom/ctc/wstx/shaded/msv_core/reader/State;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->ownerState:Lcom/ctc/wstx/shaded/msv_core/reader/State;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->renderer:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$Renderer;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->renderer:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$Renderer;

    if-eqz v0, :cond_1b

    iget-object p1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->addBackPatchJob(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;)V

    :cond_1b
    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSDatatypeExp.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSDatatypeExp$1)
.class Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeIncubator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field private final core:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;

.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;)V
    .registers 3

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->access$000(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;-><init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$1;->core:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;

    return-void
.end method


# virtual methods
.method public addFacet(Ljava/lang/String;Ljava/lang/String;ZLcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$1;->core:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->addFacet(Ljava/lang/String;Ljava/lang/String;ZLcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)V

    return-void
.end method

.method public derive(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$1;->core:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;

    invoke-virtual {v1, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->derive(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    move-result-object p1

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    invoke-static {p2}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->access$100(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;)Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    move-result-object p2

    invoke-direct {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    return-object v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSDatatypeExp.AnonymousClass2 (com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSDatatypeExp$2)
.class Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$Renderer;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

.field final synthetic val$finalValue:I


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    iput p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$2;->val$finalValue:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public render(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/FinalComponent;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->getType(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$2;->val$finalValue:I

    invoke-direct {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/FinalComponent;-><init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;I)V

    return-object v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSDatatypeExp.AnonymousClass3 (com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSDatatypeExp$3)
.class Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$Renderer;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$itemType:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

.field final synthetic val$nsUri:Ljava/lang/String;

.field final synthetic val$typeName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$3;->val$nsUri:Ljava/lang/String;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$3;->val$typeName:Ljava/lang/String;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$3;->val$itemType:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public render(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$3;->val$nsUri:Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$3;->val$typeName:Ljava/lang/String;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$3;->val$itemType:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    invoke-virtual {v2, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->getType(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->deriveByList(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object p1

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSDatatypeExp.AnonymousClass4 (com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSDatatypeExp$4)
.class Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$4;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$Renderer;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$m:[Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

.field final synthetic val$members:Ljava/util/Collection;

.field final synthetic val$typeName:Ljava/lang/String;

.field final synthetic val$typeNameUri:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/util/Collection;[Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$4;->val$members:Ljava/util/Collection;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$4;->val$m:[Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$4;->val$typeNameUri:Ljava/lang/String;

    iput-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$4;->val$typeName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public render(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$4;->val$members:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1f

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$4;->val$m:[Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    add-int/lit8 v3, v1, 0x1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    invoke-virtual {v4, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->getType(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object v4

    aput-object v4, v2, v1

    move v1, v3

    goto :goto_7

    :cond_1f
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$4;->val$typeNameUri:Ljava/lang/String;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$4;->val$typeName:Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$4;->val$m:[Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    invoke-static {p1, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->deriveByUnion(Ljava/lang/String;Ljava/lang/String;[Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object p1

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSDatatypeExp.Renderer (com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSDatatypeExp$Renderer)
.class public interface abstract Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$Renderer;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Renderer"
.end annotation


# virtual methods
.method public abstract render(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSDatatypeExp.RenderingContext (com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSDatatypeExp$RenderingContext)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RenderingContext"
.end annotation


# instance fields
.field private final callStack:Ljava/util/Stack;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;->callStack:Ljava/util/Stack;

    return-void
.end method

.method public static synthetic access$200(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;)Ljava/util/Stack;
    .registers 1

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp$RenderingContext;->callStack:Ljava/util/Stack;

    return-object p0
.end method
