###### Class com.ctc.wstx.shaded.msv_core.reader.relax.core.checker.IdAbuseChecker (com.ctc.wstx.shaded.msv_core.reader.relax.core.checker.IdAbuseChecker)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/IdAbuseChecker;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorVoid;


# instance fields
.field private currentTagName:Ljava/lang/String;

.field private final idAttributes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;",
            ">;"
        }
    .end annotation
.end field

.field private final module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

.field private final nonIdAttrNames:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final overloadedNames:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final reader:Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;

.field private final tagNames:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/IdAbuseChecker;->tagNames:Ljava/util/Set;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/IdAbuseChecker;->overloadedNames:Ljava/util/Set;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/IdAbuseChecker;->nonIdAttrNames:Ljava/util/Set;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/IdAbuseChecker;->idAttributes:Ljava/util/Set;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/IdAbuseChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/IdAbuseChecker;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    return-void
.end method

.method public static check(Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;)V
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/IdAbuseChecker;

    invoke-direct {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/IdAbuseChecker;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;)V

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/IdAbuseChecker;->run()V

    return-void
.end method

.method private run()V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/IdAbuseChecker;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->tags:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$TagContainer;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    instance-of v2, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    if-eqz v2, :cond_8

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/IdAbuseChecker;->tagNames:Ljava/util/Set;

    iget-object v3, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;->localName:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2e

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/IdAbuseChecker;->overloadedNames:Ljava/util/Set;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;->localName:Ljava/lang/String;

    invoke-interface {v2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_2e
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/IdAbuseChecker;->tagNames:Ljava/util/Set;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;->localName:Ljava/lang/String;

    invoke-interface {v2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_36
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/IdAbuseChecker;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->tags:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$TagContainer;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_60

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;

    iget-object v2, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    instance-of v3, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    if-eqz v3, :cond_57

    check-cast v2, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;->localName:Ljava/lang/String;

    iput-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/IdAbuseChecker;->currentTagName:Ljava/lang/String;

    goto :goto_5a

    :cond_57
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/IdAbuseChecker;->currentTagName:Ljava/lang/String;

    :goto_5a
    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorVoid;)V

    goto :goto_3e

    :cond_60
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/IdAbuseChecker;->idAttributes:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_66
    :goto_66
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_94

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    instance-of v2, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    if-eqz v2, :cond_8c

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;->localName:Ljava/lang/String;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/IdAbuseChecker;->nonIdAttrNames:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_66

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/IdAbuseChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;

    const-string v3, "RELAXReader.IdAbuse.1"

    invoke-virtual {v2, v3, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_66

    :cond_8c
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/IdAbuseChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;

    const-string v2, "RELAXReader.IdAbuse"

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;)V

    goto :goto_66

    :cond_94
    return-void
.end method


# virtual methods
.method public onAnyString()V
    .registers 1

    return-void
.end method

.method public onAttPool(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/AttPoolClause;)V
    .registers 2

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorVoid;)V

    return-void
.end method

.method public onAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)V
    .registers 6

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    instance-of v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    if-nez v0, :cond_7

    goto :goto_47

    :cond_7
    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/IdAbuseChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->getExpandedExp(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    instance-of v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;

    if-nez v1, :cond_16

    goto :goto_47

    :cond_16
    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    iget-object v2, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;->namespaceURI:Ljava/lang/String;

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_25

    goto :goto_47

    :cond_25
    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;->dt:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    sget-object v2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IDType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IDType;

    if-eq v0, v2, :cond_3a

    sget-object v2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IDREFType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IDREFType;

    if-ne v0, v2, :cond_32

    goto :goto_3a

    :cond_32
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/IdAbuseChecker;->nonIdAttrNames:Ljava/util/Set;

    iget-object v0, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;->localName:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void

    :cond_3a
    :goto_3a
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/IdAbuseChecker;->currentTagName:Ljava/lang/String;

    if-eqz v0, :cond_48

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/IdAbuseChecker;->overloadedNames:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_47

    goto :goto_48

    :cond_47
    :goto_47
    return-void

    :cond_48
    :goto_48
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/checker/IdAbuseChecker;->idAttributes:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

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

    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public onData(Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;)V
    .registers 2

    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public onElement(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V
    .registers 2

    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public onElementRules(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRules;)V
    .registers 2

    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public onEpsilon()V
    .registers 1

    return-void
.end method

.method public onHedgeRules(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/HedgeRules;)V
    .registers 2

    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public onInterleave(Lcom/ctc/wstx/shaded/msv_core/grammar/InterleaveExp;)V
    .registers 2

    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public onList(Lcom/ctc/wstx/shaded/msv_core/grammar/ListExp;)V
    .registers 2

    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public onMixed(Lcom/ctc/wstx/shaded/msv_core/grammar/MixedExp;)V
    .registers 2

    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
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

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXExpressionVisitorVoid;)V

    return-void
.end method

.method public onSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/SequenceExp;)V
    .registers 2

    return-void
.end method

.method public onTag(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;)V
    .registers 2

    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public onValue(Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;)V
    .registers 2

    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method
