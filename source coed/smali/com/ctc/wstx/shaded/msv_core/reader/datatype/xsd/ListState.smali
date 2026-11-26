###### Class com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.ListState (com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.ListState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/ListState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/TypeWithOneChildState;


# instance fields
.field protected final newTypeName:Ljava/lang/String;

.field protected final newTypeUri:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/TypeWithOneChildState;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/ListState;->newTypeUri:Ljava/lang/String;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/ListState;->newTypeName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public annealType(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;)Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/ListState;->newTypeUri:Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/ListState;->newTypeName:Ljava/lang/String;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-static {v0, v1, p1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->makeList(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;)Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    move-result-object p1

    return-object p1
.end method

.method public createChildState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->namespaceURI:Ljava/lang/String;

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->namespaceURI:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_e

    return-object v1

    :cond_e
    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v2, "annotation"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/IgnoreState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/IgnoreState;-><init>()V

    return-object p1

    :cond_1e
    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v0, "simpleType"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2e

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/SimpleTypeState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/SimpleTypeState;-><init>()V

    return-object p1

    :cond_2e
    return-object v1
.end method

.method public bridge synthetic endSelf()V
    .registers 1

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/TypeState;->endSelf()V

    return-void
.end method

.method public bridge synthetic onEndChild(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;)V
    .registers 2

    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/TypeWithOneChildState;->onEndChild(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;)V

    return-void
.end method

.method public startSelf()V
    .registers 3

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startSelf()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v1, "itemType"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_18

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeResolver;

    invoke-interface {v1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeResolver;->resolveXSDatatype(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/ListState;->onEndChild(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;)V

    :cond_18
    return-void
.end method
