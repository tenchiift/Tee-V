###### Class com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.TypeState (com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.TypeState)
.class abstract Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/TypeState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;-><init>()V

    return-void
.end method

.method private getParent()Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeOwner;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->parentState:Lcom/ctc/wstx/shaded/msv_core/reader/State;

    instance-of v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeOwner;

    if-eqz v1, :cond_9

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeOwner;

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public _makeType()Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;
    .registers 4

    :try_start_0
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/TypeState;->makeType()Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    move-result-object v0
    :try_end_4
    .catch Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException; {:try_start_0 .. :try_end_4} :catch_5

    return-object v0

    :catch_5
    move-exception v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const-string v2, "GrammarReader.BadType"

    invoke-virtual {v1, v0, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/Exception;Ljava/lang/String;)V

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    return-object v0
.end method

.method public endSelf()V
    .registers 4

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;->endSelf()V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/TypeState;->_makeType()Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->parentState:Lcom/ctc/wstx/shaded/msv_core/reader/State;

    instance-of v2, v1, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeOwner;

    if-eqz v2, :cond_13

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeOwner;

    invoke-interface {v1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeOwner;->onEndChild(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;)V

    return-void

    :cond_13
    instance-of v2, v1, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/TypeOwner;

    if-eqz v2, :cond_1f

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/TypeOwner;

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    invoke-interface {v1, v0, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/TypeOwner;->onEndChildType(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    return-void

    :cond_1f
    instance-of v2, v1, Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionOwner;

    if-eqz v2, :cond_29

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionOwner;

    invoke-interface {v1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionOwner;->onEndChild(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    return-void

    :cond_29
    new-instance v0, Ljava/lang/Error;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->parentState:Lcom/ctc/wstx/shaded/msv_core/reader/State;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, " doesn\'t implement any of TypeOwner"

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final getTargetNamespaceUri()Ljava/lang/String;
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/TypeState;->getParent()Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeOwner;

    move-result-object v0

    if-eqz v0, :cond_f

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/TypeState;->getParent()Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeOwner;

    move-result-object v0

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSTypeOwner;->getTargetNamespaceUri()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_f
    const-string v0, ""

    return-object v0
.end method

.method public abstract makeType()Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation
.end method

.method public final startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .registers 7

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    new-instance v1, Lorg/xml/sax/helpers/AttributesImpl;

    invoke-direct {v1, p4}, Lorg/xml/sax/helpers/AttributesImpl;-><init>(Lorg/xml/sax/Attributes;)V

    invoke-direct {v0, p1, p2, p3, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;->createChildState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    if-eqz p1, :cond_16

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-virtual {p2, p1, p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pushState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)V

    return-void

    :cond_16
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const-string p2, "GrammarReader.MalplacedElement"

    iget-object p3, v0, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->qName:Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/reader/IgnoreState;

    invoke-direct {p2}, Lcom/ctc/wstx/shaded/msv_core/reader/IgnoreState;-><init>()V

    invoke-virtual {p1, p2, p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pushState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)V

    return-void
.end method
