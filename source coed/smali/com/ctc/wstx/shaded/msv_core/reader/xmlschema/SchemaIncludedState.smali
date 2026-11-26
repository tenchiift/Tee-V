###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.SchemaIncludedState (com.ctc.wstx.shaded.msv_core.reader.xmlschema.SchemaIncludedState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SchemaIncludedState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/GlobalDeclState;


# instance fields
.field protected expectedTargetNamespace:Ljava/lang/String;

.field private ignoreContents:Z

.field private previousAttributeFormDefault:Ljava/lang/String;

.field private previousBlockDefault:Ljava/lang/String;

.field private previousChameleonTargetNamespace:Ljava/lang/String;

.field private previousElementFormDefault:Ljava/lang/String;

.field private previousFinalDefault:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/GlobalDeclState;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SchemaIncludedState;->ignoreContents:Z

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SchemaIncludedState;->expectedTargetNamespace:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public createChildState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SchemaIncludedState;->ignoreContents:Z

    if-eqz v0, :cond_a

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/IgnoreState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/IgnoreState;-><init>()V

    return-object p1

    :cond_a
    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/GlobalDeclState;->createChildState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1
.end method

.method public endSelf()V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SchemaIncludedState;->previousElementFormDefault:Ljava/lang/String;

    iput-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->elementFormDefault:Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SchemaIncludedState;->previousAttributeFormDefault:Ljava/lang/String;

    iput-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->attributeFormDefault:Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SchemaIncludedState;->previousFinalDefault:Ljava/lang/String;

    iput-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->finalDefault:Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SchemaIncludedState;->previousBlockDefault:Ljava/lang/String;

    iput-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->blockDefault:Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SchemaIncludedState;->previousChameleonTargetNamespace:Ljava/lang/String;

    iput-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->chameleonTargetNamespace:Ljava/lang/String;

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;->endSelf()V

    return-void
.end method

.method public onTargetNamespaceResolved(Ljava/lang/String;Z)V
    .registers 3

    return-void
.end method

.method public startSelf()V
    .registers 10

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startSelf()V

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->elementFormDefault:Ljava/lang/String;

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SchemaIncludedState;->previousElementFormDefault:Ljava/lang/String;

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->attributeFormDefault:Ljava/lang/String;

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SchemaIncludedState;->previousAttributeFormDefault:Ljava/lang/String;

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->finalDefault:Ljava/lang/String;

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SchemaIncludedState;->previousFinalDefault:Ljava/lang/String;

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->blockDefault:Ljava/lang/String;

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SchemaIncludedState;->previousBlockDefault:Ljava/lang/String;

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->chameleonTargetNamespace:Ljava/lang/String;

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SchemaIncludedState;->previousChameleonTargetNamespace:Ljava/lang/String;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->chameleonTargetNamespace:Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v2, "targetNamespace"

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    if-nez v1, :cond_33

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SchemaIncludedState;->expectedTargetNamespace:Ljava/lang/String;

    if-nez v1, :cond_30

    move-object v1, v2

    goto :goto_44

    :cond_30
    iput-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->chameleonTargetNamespace:Ljava/lang/String;

    goto :goto_44

    :cond_33
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SchemaIncludedState;->expectedTargetNamespace:Ljava/lang/String;

    if-eqz v3, :cond_44

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_44

    const-string v3, "XMLSchemaReader.InconsistentTargetNamespace"

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SchemaIncludedState;->expectedTargetNamespace:Ljava/lang/String;

    invoke-virtual {v0, v3, v1, v4}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_44
    :goto_44
    iget-object v3, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->parsedFiles:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Set;

    if-nez v3, :cond_59

    iget-object v3, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->parsedFiles:Ljava/util/Map;

    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    invoke-interface {v3, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v3, v4

    :cond_59
    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->location:Lorg/xml/sax/Locator;

    invoke-interface {v4}, Lorg/xml/sax/Locator;->getSystemId()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_69

    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SchemaIncludedState;->ignoreContents:Z

    goto :goto_72

    :cond_69
    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->location:Lorg/xml/sax/Locator;

    invoke-interface {v4}, Lorg/xml/sax/Locator;->getSystemId()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :goto_72
    iget-boolean v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SchemaIncludedState;->ignoreContents:Z

    invoke-virtual {p0, v1, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/SchemaIncludedState;->onTargetNamespaceResolved(Ljava/lang/String;Z)V

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v4, "elementFormDefault"

    const-string v5, "unqualified"

    invoke-virtual {v3, v4, v5}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getDefaultedAttribute(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v6, "qualified"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const-string v8, "GrammarReader.BadAttributeValue"

    if-eqz v7, :cond_8e

    iput-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->elementFormDefault:Ljava/lang/String;

    goto :goto_99

    :cond_8e
    iput-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->elementFormDefault:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_99

    invoke-virtual {v0, v8, v4, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_99
    :goto_99
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v4, "attributeFormDefault"

    invoke-virtual {v3, v4, v5}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getDefaultedAttribute(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_aa

    iput-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->attributeFormDefault:Ljava/lang/String;

    goto :goto_b5

    :cond_aa
    iput-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->attributeFormDefault:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b5

    invoke-virtual {v0, v8, v4, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_b5
    :goto_b5
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v2, "finalDefault"

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->finalDefault:Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v2, "blockDefault"

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->blockDefault:Ljava/lang/String;

    return-void
.end method
