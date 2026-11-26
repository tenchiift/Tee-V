###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.AttributeGroupState (com.ctc.wstx.shaded.msv_core.reader.xmlschema.AttributeGroupState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeGroupState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RedefinableDeclState;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyAttributeOwner;


# instance fields
.field private wildcard:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RedefinableDeclState;-><init>()V

    return-void
.end method


# virtual methods
.method public annealExpression(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 9

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RedefinableDeclState;->isGlobal()Z

    move-result v1

    if-nez v1, :cond_b

    return-object p1

    :cond_b
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v2, "name"

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1f

    const-string p1, "GrammarReader.MissingAttribute"

    const-string v1, "attributeGroup"

    invoke-virtual {v0, p1, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object p1

    :cond_1f
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RedefinableDeclState;->isRedefine()Z

    move-result v2

    if-eqz v2, :cond_2a

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/RedefinableDeclState;->oldDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/RedefinableExp;

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeGroupExp;

    goto :goto_4f

    :cond_2a
    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->currentSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->attributeGroups:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$AttributeGroupContainer;

    invoke-virtual {v2, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$AttributeGroupContainer;->getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeGroupExp;

    move-result-object v2

    iget-object v3, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-eqz v3, :cond_4e

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->location:Lorg/xml/sax/Locator;

    invoke-virtual {v0, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object v4

    const/4 v5, 0x2

    new-array v5, v5, [Lorg/xml/sax/Locator;

    const/4 v6, 0x0

    aput-object v3, v5, v6

    const/4 v3, 0x1

    aput-object v4, v5, v3

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v1, v3, v6

    const-string v1, "XMLSchemaReader.DuplicateAttributeGroupDefinition"

    invoke-virtual {v0, v5, v1, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError([Lorg/xml/sax/Locator;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_4e
    move-object v1, v2

    :goto_4f
    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->setDeclaredLocationOf(Ljava/lang/Object;)V

    iput-object p1, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeGroupState;->wildcard:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;

    iput-object p1, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeGroupExp;->wildcard:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;

    return-object v1
.end method

.method public castExpression(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v1, "ref"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->containsAttribute(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const-string v1, "GrammarReader.Abstract.MoreThanOneChildExpression"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;)V

    :cond_11
    if-nez p1, :cond_14

    return-object p2

    :cond_14
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {v0, p2, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public createChildState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    invoke-virtual {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->createAttributeState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1
.end method

.method public getContainer()Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->currentSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->attributeGroups:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$AttributeGroupContainer;

    return-object v0
.end method

.method public initialExpression()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v2, "ref"

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_11

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object v0

    :cond_11
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeGroupState$1;

    invoke-direct {v3, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeGroupState$1;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeGroupState;)V

    invoke-virtual {v0, v1, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->resolveQNameRef(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$RefResolver;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    if-nez v0, :cond_20

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    :cond_20
    return-object v0
.end method

.method public setAttributeWildcard(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeGroupState;->wildcard:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.AttributeGroupState.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.reader.xmlschema.AttributeGroupState$1)
.class Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeGroupState$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$RefResolver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeGroupState;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeGroupState;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeGroupState$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeGroupState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;
    .registers 2

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->attributeGroups:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$AttributeGroupContainer;

    return-object p1
.end method
