###### Class com.ctc.wstx.shaded.msv_core.grammar.xmlschema.AttributeWildcard (com.ctc.wstx.shaded.msv_core.grammar.xmlschema.AttributeWildcard)
.class public Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;
.super Ljava/lang/Object;


# static fields
.field public static final LAX:I = 0x1

.field public static final SKIP:I = 0x0

.field public static final STRICT:I = 0x2

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private name:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

.field private processMode:I


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;->name:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    iput p2, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;->processMode:I

    return-void
.end method


# virtual methods
.method public copy()Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;->name:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;->processMode:I

    invoke-direct {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;I)V

    return-object v0
.end method

.method public createExpression(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 11

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;->processMode:I

    if-eqz v1, :cond_7a

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eq v1, v3, :cond_23

    if-ne v1, v2, :cond_d

    goto :goto_23

    :cond_d
    new-instance p1, Ljava/lang/Error;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "undefined process mode:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;->processMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_23
    :goto_23
    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/LaxDefaultNameClass;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;->name:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-direct {v3, v4}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/LaxDefaultNameClass;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;->iterateSchemas()Ljava/util/Iterator;

    move-result-object p1

    :cond_30
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_68

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;->name:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    iget-object v6, v4, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->targetNamespace:Ljava/lang/String;

    const-string v7, "*"

    invoke-virtual {v5, v6, v7}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->accepts(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_30

    iget-object v5, v4, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->attributeDecls:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$AttributeDeclContainer;

    invoke-virtual {v5}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->getAll()[Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object v5

    const/4 v6, 0x0

    :goto_4f
    array-length v7, v5

    if-ge v6, v7, :cond_30

    aget-object v7, v5, v6

    invoke-virtual {v0, v7}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createOptional(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v7

    invoke-virtual {v0, v7, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v1

    iget-object v7, v4, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->targetNamespace:Ljava/lang/String;

    aget-object v8, v5, v6

    iget-object v8, v8, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    invoke-virtual {v3, v7, v8}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/LaxDefaultNameClass;->addName(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_4f

    :cond_68
    iget p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;->processMode:I

    if-ne p1, v2, :cond_6d

    return-object v1

    :cond_6d
    invoke-virtual {v0, v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createZeroOrMore(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    invoke-virtual {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1

    :cond_7a
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;->name:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createZeroOrMore(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public getName()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;->name:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    return-object v0
.end method

.method public getProcessMode()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;->processMode:I

    return v0
.end method
