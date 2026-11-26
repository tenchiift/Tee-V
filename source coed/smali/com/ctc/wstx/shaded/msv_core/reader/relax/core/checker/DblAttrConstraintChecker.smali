###### Class com.ctc.wstx.shaded.msv_core.reader.relax.core.checker.DblAttrConstraintChecker (com.ctc.wstx.shaded.msv_core.reader.relax.core.checker.DblAttrConstraintChecker)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/DblAttrConstraintChecker;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorVoid;


# instance fields
.field private final atts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/ctc/wstx/shaded/msv_core/util/StringPair;",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;",
            ">;"
        }
    .end annotation
.end field

.field private current:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/DblAttrConstraintChecker;->atts:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public check(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;)V
    .registers 7

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/DblAttrConstraintChecker;->atts:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/DblAttrConstraintChecker;->current:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    :try_start_7
    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorVoid;)V
    :try_end_a
    .catch Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/DblAttrConstraintChecker$Eureka; {:try_start_7 .. :try_end_a} :catch_b

    return-void

    :catch_b
    move-exception p1

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/DblAttrConstraintChecker;->current:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    invoke-virtual {p2, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/DblAttrConstraintChecker;->atts:Ljava/util/Map;

    iget-object v2, p1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/DblAttrConstraintChecker$Eureka;->name:Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    invoke-virtual {p2, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Lorg/xml/sax/Locator;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/DblAttrConstraintChecker$Eureka;->name:Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;->localName:Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v3

    const-string p1, "RELAXReader.MultipleAttributeConstraint"

    invoke-virtual {p2, v2, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError([Lorg/xml/sax/Locator;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public onAnyString()V
    .registers 1

    return-void
.end method

.method public onAttPool(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/AttPoolClause;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/DblAttrConstraintChecker;->current:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/DblAttrConstraintChecker;->current:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorVoid;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/DblAttrConstraintChecker;->current:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    return-void
.end method

.method public onAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)V
    .registers 4

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    if-eqz v0, :cond_27

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;->namespaceURI:Ljava/lang/String;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;->localName:Ljava/lang/String;

    invoke-direct {v0, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/DblAttrConstraintChecker;->atts:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_21

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/DblAttrConstraintChecker;->atts:Ljava/util/Map;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/DblAttrConstraintChecker;->current:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_21
    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/DblAttrConstraintChecker$Eureka;

    invoke-direct {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/DblAttrConstraintChecker$Eureka;-><init>(Lcom/ctc/wstx/shaded/msv_core/util/StringPair;)V

    throw p1

    :cond_27
    return-void
.end method

.method public onChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceExp;)V
    .registers 3

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorVoid;)V

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorVoid;)V

    return-void
.end method

.method public onConcur(Lcom/ctc/wstx/shaded/msv_core/grammar/ConcurExp;)V
    .registers 2

    return-void
.end method

.method public onData(Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;)V
    .registers 2

    return-void
.end method

.method public onElement(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V
    .registers 2

    return-void
.end method

.method public onElementRules(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRules;)V
    .registers 2

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorVoid;)V

    return-void
.end method

.method public onEpsilon()V
    .registers 1

    return-void
.end method

.method public onHedgeRules(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/HedgeRules;)V
    .registers 2

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorVoid;)V

    return-void
.end method

.method public onInterleave(Lcom/ctc/wstx/shaded/msv_core/grammar/InterleaveExp;)V
    .registers 2

    return-void
.end method

.method public onList(Lcom/ctc/wstx/shaded/msv_core/grammar/ListExp;)V
    .registers 2

    return-void
.end method

.method public onMixed(Lcom/ctc/wstx/shaded/msv_core/grammar/MixedExp;)V
    .registers 2

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorVoid;)V

    return-void
.end method

.method public onNullSet()V
    .registers 1

    return-void
.end method

.method public onOneOrMore(Lcom/ctc/wstx/shaded/msv_core/grammar/OneOrMoreExp;)V
    .registers 2

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorVoid;)V

    return-void
.end method

.method public onOther(Lcom/ctc/wstx/shaded/msv_core/grammar/OtherExp;)V
    .registers 2

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/OtherExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorVoid;)V

    return-void
.end method

.method public onRef(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)V
    .registers 2

    return-void
.end method

.method public onSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/SequenceExp;)V
    .registers 3

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorVoid;)V

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorVoid;)V

    return-void
.end method

.method public onTag(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;)V
    .registers 2

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorVoid;)V

    return-void
.end method

.method public onValue(Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;)V
    .registers 2

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.relax.core.checker.DblAttrConstraintChecker.Eureka (com.ctc.wstx.shaded.msv_core.reader.relax.core.checker.DblAttrConstraintChecker$Eureka)
.class final Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/DblAttrConstraintChecker$Eureka;
.super Ljava/lang/RuntimeException;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Eureka"
.end annotation


# instance fields
.field final name:Lcom/ctc/wstx/shaded/msv_core/util/StringPair;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/util/StringPair;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/DblAttrConstraintChecker$Eureka;->name:Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    return-void
.end method
