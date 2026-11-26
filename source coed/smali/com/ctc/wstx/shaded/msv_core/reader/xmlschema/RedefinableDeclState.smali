###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.RedefinableDeclState (com.ctc.wstx.shaded.msv_core.reader.xmlschema.RedefinableDeclState)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RedefinableDeclState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionWithChildState;


# instance fields
.field protected oldDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/RedefinableExp;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionWithChildState;-><init>()V

    return-void
.end method


# virtual methods
.method public endSelf()V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RedefinableDeclState;->oldDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/RedefinableExp;

    if-eqz v0, :cond_f

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RedefinableDeclState;->getContainer()Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RedefinableDeclState;->oldDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/RedefinableExp;

    iget-object v2, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->redefine(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)V

    :cond_f
    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionState;->endSelf()V

    return-void
.end method

.method public abstract getContainer()Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;
.end method

.method public isGlobal()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->parentState:Lcom/ctc/wstx/shaded/msv_core/reader/State;

    instance-of v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/GlobalDeclState;

    return v0
.end method

.method public isRedefine()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->parentState:Lcom/ctc/wstx/shaded/msv_core/reader/State;

    instance-of v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RedefineState;

    return v0
.end method

.method public startSelf()V
    .registers 4

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionWithChildState;->startSelf()V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RedefinableDeclState;->isRedefine()Z

    move-result v0

    if-eqz v0, :cond_45

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v2, "name"

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_18

    goto :goto_45

    :cond_18
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RedefinableDeclState;->getContainer()Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->_get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object v2

    check-cast v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/RedefinableExp;

    iput-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RedefinableDeclState;->oldDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/RedefinableExp;

    if-nez v2, :cond_38

    const-string v2, "XMLSchemaReader.RedefineUndefined"

    invoke-virtual {v0, v2, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RedefinableDeclState;->getContainer()Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->_getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object v0

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/RedefinableExp;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RedefinableDeclState;->oldDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/RedefinableExp;

    return-void

    :cond_38
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RedefinableDeclState;->getContainer()Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;

    move-result-object v0

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RedefinableDeclState;->oldDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/RedefinableExp;

    invoke-virtual {v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/RedefinableExp;->getClone()Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/RedefinableExp;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->redefine(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)V

    :cond_45
    :goto_45
    return-void
.end method
