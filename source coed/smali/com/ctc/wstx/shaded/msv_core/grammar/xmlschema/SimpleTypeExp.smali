###### Class com.ctc.wstx.shaded.msv_core.grammar.xmlschema.SimpleTypeExp (com.ctc.wstx.shaded.msv_core.grammar.xmlschema.SimpleTypeExp)
.class public Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaTypeExp;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field protected type:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaTypeExp;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getBlock()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getClone()Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/RedefinableExp;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    invoke-direct {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;->redefine(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/RedefinableExp;)V

    return-object v0
.end method

.method public getDatatype()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;->type:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->getCreatedType()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object v0

    return-object v0
.end method

.method public getType()Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;->type:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    return-object v0
.end method

.method public redefine(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/RedefinableExp;)V
    .registers 3

    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/RedefinableExp;->redefine(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/RedefinableExp;)V

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;->type:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    if-nez v0, :cond_14

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;->getType()Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->getClone()Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;->type:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    return-void

    :cond_14
    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;->getType()Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    move-result-object v0

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;->type:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;->getType()Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;->redefine(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;)V

    return-void

    :cond_24
    new-instance p1, Ljava/lang/InternalError;

    invoke-direct {p1}, Ljava/lang/InternalError;-><init>()V

    throw p1
.end method

.method public set(Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;->type:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method
