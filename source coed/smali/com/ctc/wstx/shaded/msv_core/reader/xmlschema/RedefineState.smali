###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.RedefineState (com.ctc.wstx.shaded.msv_core.reader.xmlschema.RedefineState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RedefineState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/GlobalDeclState;


# instance fields
.field private oldSimpleTypeExp:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;

.field private prevDuplicateCheck:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/GlobalDeclState;-><init>()V

    return-void
.end method


# virtual methods
.method public createChildState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 6

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "simpleType"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_38

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    const-string v1, "name"

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->currentSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->simpleTypes:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$SimpleTypeContainer;

    invoke-virtual {v2, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$SimpleTypeContainer;->get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;

    move-result-object v2

    if-nez v2, :cond_2b

    const-string v2, "XMLSchemaReader.RedefineUndefined"

    invoke-virtual {v0, v2, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->currentSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->simpleTypes:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$SimpleTypeContainer;

    invoke-virtual {v2, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$SimpleTypeContainer;->getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;

    move-result-object v2

    :cond_2b
    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->currentSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->simpleTypes:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$SimpleTypeContainer;

    invoke-virtual {v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;->getClone()Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/RedefinableExp;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->redefine(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)V

    iput-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RedefineState;->oldSimpleTypeExp:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;

    :cond_38
    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/GlobalDeclState;->createChildState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1
.end method

.method public endSelf()V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-boolean v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RedefineState;->prevDuplicateCheck:Z

    iput-boolean v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->doDuplicateDefinitionCheck:Z

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;->endSelf()V

    return-void
.end method

.method public onEndChild(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;)V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    if-nez v1, :cond_12

    const-string p1, "simpleType"

    const-string v1, "name"

    const-string v2, "GrammarReader.MissingAttribute"

    invoke-virtual {v0, v2, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_12
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RedefineState;->oldSimpleTypeExp:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;->set(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RedefineState;->oldSimpleTypeExp:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->setDeclaredLocationOf(Ljava/lang/Object;)V

    iget-object p1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->currentSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->simpleTypes:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$SimpleTypeContainer;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RedefineState;->oldSimpleTypeExp:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    invoke-virtual {p1, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->redefine(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RedefineState;->oldSimpleTypeExp:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;

    return-void
.end method

.method public startSelf()V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startSelf()V

    :try_start_7
    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RootIncludedSchemaState;

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;

    iget-object v3, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->currentSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->targetNamespace:Ljava/lang/String;

    invoke-virtual {v2, p0, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$StateFactory;->schemaIncluded(Lcom/ctc/wstx/shaded/msv_core/reader/State;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RootIncludedSchemaState;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/State;)V

    invoke-virtual {v0, p0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->switchSource(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/reader/State;)V
    :try_end_19
    .catch Lcom/ctc/wstx/shaded/msv_core/reader/AbortException; {:try_start_7 .. :try_end_19} :catch_19

    :catch_19
    iget-boolean v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->doDuplicateDefinitionCheck:Z

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RedefineState;->prevDuplicateCheck:Z

    return-void
.end method
