###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.AnyElementState (com.ctc.wstx.shaded.msv_core.reader.xmlschema.AnyElementState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyState;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyState;-><init>()V

    return-void
.end method


# virtual methods
.method public createExpression(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 11

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    move-object v4, v0

    check-cast v4, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v7, v4, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->currentSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    const-string v0, "skip"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2f

    invoke-virtual {p0, p1, v7}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyState;->getNameClass(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object p1

    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/ElementPattern;

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-direct {p2, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/ElementPattern;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    iget-object v0, v4, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    invoke-virtual {v0, p2, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createZeroOrMore(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createMixed(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iput-object p1, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object p2

    :cond_2f
    new-instance v5, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    const-string v0, ":"

    const-string v1, ")"

    const-string v2, "any("

    invoke-static {v2, p2, v0, p1, v1}, Landroidx/mediarouter/media/x;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v5, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;-><init>(Ljava/lang/String;)V

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;

    move-object v2, p0

    move-object v6, p1

    move-object v3, p2

    invoke-direct/range {v1 .. v7}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)V

    invoke-virtual {v4, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->addBackPatchJob(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackPatch;)V

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object p1, v5, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object v5
.end method

.method public getNameClassFrom(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;
    .registers 2

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->getElementExp()Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;->getNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object p1

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.AnyElementState.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.reader.xmlschema.AnyElementState$1)
.class Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackPatch;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState;

.field final synthetic val$currentSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

.field final synthetic val$exp:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

.field final synthetic val$namespace:Ljava/lang/String;

.field final synthetic val$process:Ljava/lang/String;

.field final synthetic val$reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;->val$process:Ljava/lang/String;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;->val$reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iput-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;->val$exp:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    iput-object p5, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;->val$namespace:Ljava/lang/String;

    iput-object p6, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;->val$currentSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getOwnerState()Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState;

    return-object v0
.end method

.method public patch()V
    .registers 8

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;->val$process:Ljava/lang/String;

    const-string v1, "lax"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_26

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;->val$process:Ljava/lang/String;

    const-string v2, "strict"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_26

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;->val$reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    const-string v1, "processContents"

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;->val$process:Ljava/lang/String;

    const-string v3, "GrammarReader.BadAttributeValue"

    invoke-virtual {v0, v3, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;->val$exp:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void

    :cond_26
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;->val$exp:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    sget-object v2, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;->val$namespace:Ljava/lang/String;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;->val$currentSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    invoke-virtual {v0, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyState;->getNameClass(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v0

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;->val$reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

    invoke-virtual {v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;->iterateSchemas()Ljava/util/Iterator;

    move-result-object v2

    :cond_3e
    :goto_3e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_65

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    iget-object v4, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->targetNamespace:Ljava/lang/String;

    const-string v5, "*"

    invoke-virtual {v0, v4, v5}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->accepts(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3e

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;->val$exp:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;->val$reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v5, v5, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iget-object v6, v4, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->topLevel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v5, v6, v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v3

    iput-object v3, v4, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    goto :goto_3e

    :cond_65
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;->val$process:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6e

    return-void

    :cond_6e
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState;

    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1$1;

    invoke-direct {v2, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1$1;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;)V

    invoke-virtual {v1, v0, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyState;->createLaxNameClass(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$RefResolver;)Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;->val$exp:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;->val$reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/ElementPattern;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;->val$reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v4, v4, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    sget-object v5, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->ALL:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {v4, v5}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v5

    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;->val$exp:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    invoke-virtual {v4, v5, v6}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createZeroOrMore(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createMixed(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v4

    invoke-direct {v3, v0, v4}, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/ElementPattern;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;->val$exp:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v2, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    iput-object v0, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.AnyElementState.AnonymousClass1.C00811 (com.ctc.wstx.shaded.msv_core.reader.xmlschema.AnyElementState$1$1)
.class Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader$RefResolver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1$1;->this$1:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AnyElementState$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;
    .registers 2

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->elementDecls:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ElementDeclContainer;

    return-object p1
.end method
