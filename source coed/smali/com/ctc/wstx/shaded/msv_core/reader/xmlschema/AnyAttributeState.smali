###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.AnyAttributeState (com.ctc.wstx.shaded.msv_core.reader.xmlschema.AnyAttributeState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyAttributeState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyState;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyState;-><init>()V

    return-void
.end method


# virtual methods
.method public createExpression(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 8

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->currentSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    const-string v2, "skip"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_10

    goto :goto_2b

    :cond_10
    const-string v2, "lax"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a

    const/4 v3, 0x1

    goto :goto_2b

    :cond_1a
    const-string v2, "strict"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_24

    const/4 v3, 0x2

    goto :goto_2b

    :cond_24
    const-string v2, "GrammarReader.BadAttributeValue"

    const-string v4, "processContents"

    invoke-virtual {v0, v2, v4, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_2b
    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->parentState:Lcom/ctc/wstx/shaded/msv_core/reader/State;

    check-cast p2, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyAttributeOwner;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;

    invoke-virtual {p0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyState;->getNameClass(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object p1

    invoke-direct {v0, p1, v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;I)V

    invoke-interface {p2, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyAttributeOwner;->setAttributeWildcard(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;)V

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object p1
.end method

.method public getNameClassFrom(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;
    .registers 2

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeDeclExp;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeDeclExp;->self:Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    return-object p1
.end method
