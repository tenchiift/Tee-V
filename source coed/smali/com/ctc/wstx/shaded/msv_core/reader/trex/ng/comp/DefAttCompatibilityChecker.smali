###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.DefAttCompatibilityChecker (com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.DefAttCompatibilityChecker)
.class Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;


# static fields
.field public static final CERR_DEFVALUE_COMPETING_ELEMENTS:Ljava/lang/String; = "RELAXNGReader.Compatibility.DefaultValue.CompetingElements"

.field public static final CERR_DEFVALUE_COMPLEX_ELEMENTNAME:Ljava/lang/String; = "RELAXNGReader.Compatibility.DefaultValue.ComplexElementName"

.field public static final CERR_DEFVALUE_CONTEXT_DEPENDENT_TYPE:Ljava/lang/String; = "RELAXNGReader.Compatibility.DefaultValue.ContextDependentType"

.field public static final CERR_DEFVALUE_DIFFERENT_VALUES:Ljava/lang/String; = "RELAXNGReader.Compatibility.DefaultValue.DifferentValues"

.field public static final CERR_DEFVALUE_INVALID:Ljava/lang/String; = "RELAXNGReader.Compatibility.DefaultValue.Invalid"

.field public static final CERR_DEFVALUE_NAME_IS_NOT_SIMPLE:Ljava/lang/String; = "RELAXNGReader.Compatibility.DefaultValue.NameIsNotSimple"

.field public static final CERR_DEFVALUE_NOT_OPTIONAL:Ljava/lang/String; = "RELAXNGReader.Compatibility.DefaultValue.NotOptional"

.field public static final CERR_DEFVALUE_REPEATABLE:Ljava/lang/String; = "RELAXNGReader.Compatibility.DefaultValue.Repeatable"


# instance fields
.field private contextDependentTypeChecker:Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

.field private final defaultedAttributes:Ljava/util/Map;

.field private final refRemover:Lcom/ctc/wstx/shaded/msv_core/grammar/util/RefExpRemover;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;Ljava/util/Map;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;",
            "Ljava/util/Map<",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;)V

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/grammar/util/RefExpRemover;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/RefExpRemover;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Z)V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;->refRemover:Lcom/ctc/wstx/shaded/msv_core/grammar/util/RefExpRemover;

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$2;

    invoke-direct {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$2;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;)V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;->contextDependentTypeChecker:Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;->defaultedAttributes:Ljava/util/Map;

    return-void
.end method

.method public static synthetic access$000(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Z
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;->isEpsilon(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Z

    move-result p0

    return p0
.end method

.method public static synthetic access$100(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;)Ljava/util/Map;
    .registers 1

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;->defaultedAttributes:Ljava/util/Map;

    return-object p0
.end method

.method private isEpsilon(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Z
    .registers 5

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    const/4 v1, 0x1

    if-ne p1, v0, :cond_6

    return v1

    :cond_6
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;->refRemover:Lcom/ctc/wstx/shaded/msv_core/grammar/util/RefExpRemover;

    invoke-virtual {p1, v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorExpression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    if-ne p1, v0, :cond_f

    return v1

    :cond_f
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public setCompatibility(Z)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;

    iput-boolean p1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;->isDefaultAttributeValueCompatible:Z

    return-void
.end method

.method public test()V
    .registers 10

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;->isDefaultAttributeValueCompatible:Z

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;->defaultedAttributes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-nez v0, :cond_f

    goto/16 :goto_109

    :cond_f
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;->defaultedAttributes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    :cond_22
    :goto_22
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_7f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iget-object v6, v5, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    instance-of v6, v6, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    if-nez v6, :cond_50

    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;

    invoke-virtual {v6, v5}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object v6

    new-array v7, v1, [Lorg/xml/sax/Locator;

    aput-object v6, v7, v4

    const-string v6, "RELAXNGReader.Compatibility.DefaultValue.NameIsNotSimple"

    invoke-virtual {p0, v7, v6}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reportCompError([Lorg/xml/sax/Locator;Ljava/lang/String;)V

    :cond_50
    :try_start_50
    iget-object v6, v5, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v7, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;->contextDependentTypeChecker:Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

    invoke-virtual {v6, v7}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V
    :try_end_57
    .catch Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$Abort; {:try_start_50 .. :try_end_57} :catch_7d

    new-instance v6, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;

    const/4 v7, 0x0

    invoke-direct {v6, v2, v3, v7, v7}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;)V

    iget-object v7, v5, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v2, v7, v6}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;->calcResidual(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v6

    invoke-virtual {v6}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->isEpsilonReducible()Z

    move-result v6

    if-nez v6, :cond_22

    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;

    invoke-virtual {v6, v5}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object v5

    new-array v6, v1, [Lorg/xml/sax/Locator;

    aput-object v5, v6, v4

    new-array v5, v1, [Ljava/lang/Object;

    aput-object v3, v5, v4

    const-string v3, "RELAXNGReader.Compatibility.DefaultValue.Invalid"

    invoke-virtual {p0, v6, v3, v5}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reportCompError([Lorg/xml/sax/Locator;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_22

    :catch_7d
    nop

    goto :goto_22

    :cond_7f
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;

    iget-boolean v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;->isDefaultAttributeValueCompatible:Z

    if-nez v0, :cond_87

    goto/16 :goto_109

    :cond_87
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;

    new-instance v5, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;

    invoke-direct {v5, p0, v2, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;Ljava/util/Set;Ljava/util/Map;)V

    invoke-virtual {v3, v5}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    invoke-virtual {v2}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_9f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_109

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    invoke-virtual {v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->getNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v5

    instance-of v6, v5, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    if-nez v6, :cond_9f

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_bb
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_9f

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    invoke-virtual {v5, v8}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->accepts(Lcom/ctc/wstx/shaded/msv_core/util/StringPair;)Z

    move-result v8

    if-eqz v8, :cond_bb

    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$DefAttMap;

    iget-object v8, v7, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$DefAttMap;->defaultAttributes:Ljava/util/Map;

    invoke-interface {v8}, Ljava/util/Map;->size()I

    move-result v8

    if-lez v8, :cond_bb

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;

    iget-object v2, v7, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$DefAttMap;->sampleDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    invoke-virtual {v0, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object v0

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;

    invoke-virtual {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Lorg/xml/sax/Locator;

    aput-object v0, v3, v4

    aput-object v2, v3, v1

    iget-object v0, v7, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$DefAttMap;->sampleDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->getNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v0

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;->localName:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v0, v1, v4

    const-string v0, "RELAXNGReader.Compatibility.DefaultValue.CompetingElements"

    invoke-virtual {p0, v3, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reportCompError([Lorg/xml/sax/Locator;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_109
    :goto_109
    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.DefAttCompatibilityChecker.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.DefAttCompatibilityChecker$1)
.class Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field private currentAttributes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/ctc/wstx/shaded/msv_core/util/StringPair;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private currentElementName:Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

.field private inChoice:Z

.field private inOneOrMore:Z

.field private inOptionalChoice:Z

.field private inSimpleElement:Z

.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;

.field final synthetic val$elements:Ljava/util/Set;

.field final synthetic val$name2value:Ljava/util/Map;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;Ljava/util/Set;Ljava/util/Map;)V
    .registers 4

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->val$elements:Ljava/util/Set;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->val$name2value:Ljava/util/Map;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;-><init>()V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->inOneOrMore:Z

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->inChoice:Z

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->inOptionalChoice:Z

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->inSimpleElement:Z

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->currentAttributes:Ljava/util/Map;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->currentElementName:Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    return-void
.end method


# virtual methods
.method public onAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)V
    .registers 10

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;->access$100(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a3

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->inOptionalChoice:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_92

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->inChoice:Z

    if-nez v0, :cond_18

    goto/16 :goto_92

    :cond_18
    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->inOneOrMore:Z

    if-eqz v0, :cond_2e

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;

    iget-object v3, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;

    invoke-virtual {v3, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object p1

    new-array v2, v2, [Lorg/xml/sax/Locator;

    aput-object p1, v2, v1

    const-string p1, "RELAXNGReader.Compatibility.DefaultValue.Repeatable"

    invoke-virtual {v0, v2, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reportCompError([Lorg/xml/sax/Locator;Ljava/lang/String;)V

    return-void

    :cond_2e
    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->inSimpleElement:Z

    if-nez v0, :cond_44

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;

    iget-object v3, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;

    invoke-virtual {v3, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object p1

    new-array v2, v2, [Lorg/xml/sax/Locator;

    aput-object p1, v2, v1

    const-string p1, "RELAXNGReader.Compatibility.DefaultValue.ComplexElementName"

    invoke-virtual {v0, v2, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reportCompError([Lorg/xml/sax/Locator;Ljava/lang/String;)V

    return-void

    :cond_44
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;->access$100(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->currentAttributes:Ljava/util/Map;

    new-instance v4, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    iget-object v5, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    check-cast v5, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    invoke-direct {v4, v5}, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;)V

    invoke-interface {v3, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_a3

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_a3

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;

    iget-object v5, v4, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;

    invoke-virtual {v5, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object v5

    new-array v6, v2, [Lorg/xml/sax/Locator;

    aput-object v5, v6, v1

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->currentElementName:Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    iget-object v5, v5, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;->localName:Ljava/lang/String;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;->localName:Ljava/lang/String;

    const/4 v7, 0x4

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v3, v7, v1

    aput-object v0, v7, v2

    const/4 v0, 0x2

    aput-object v5, v7, v0

    const/4 v0, 0x3

    aput-object p1, v7, v0

    const-string p1, "RELAXNGReader.Compatibility.DefaultValue.DifferentValues"

    invoke-virtual {v4, v6, p1, v7}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reportCompError([Lorg/xml/sax/Locator;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_92
    :goto_92
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;

    iget-object v3, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;

    invoke-virtual {v3, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object p1

    new-array v2, v2, [Lorg/xml/sax/Locator;

    aput-object p1, v2, v1

    const-string p1, "RELAXNGReader.Compatibility.DefaultValue.NotOptional"

    invoke-virtual {v0, v2, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reportCompError([Lorg/xml/sax/Locator;Ljava/lang/String;)V

    :cond_a3
    return-void
.end method

.method public onChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceExp;)V
    .registers 6

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->inOptionalChoice:Z

    iget-boolean v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->inChoice:Z

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->inChoice:Z

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;

    iget-object v3, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;->access$000(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Z

    move-result v2

    if-nez v2, :cond_1e

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;

    iget-object v3, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;->access$000(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Z

    move-result v2

    if-nez v2, :cond_1e

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->inOptionalChoice:Z

    :cond_1e
    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;->onChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceExp;)V

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->inOptionalChoice:Z

    iput-boolean v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->inChoice:Z

    return-void
.end method

.method public onElement(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V
    .registers 15

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->val$elements:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->inSimpleElement:Z

    iget-boolean v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->inOptionalChoice:Z

    iget-boolean v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->inChoice:Z

    iget-boolean v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->inOneOrMore:Z

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->currentElementName:Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->currentAttributes:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->getNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v6

    instance-of v6, v6, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    iput-boolean v6, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->inSimpleElement:Z

    const/4 v7, 0x1

    iput-boolean v7, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->inOptionalChoice:Z

    const/4 v8, 0x0

    iput-boolean v8, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->inChoice:Z

    iput-boolean v8, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->inOneOrMore:Z

    if-eqz v6, :cond_3c

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->getNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v6

    check-cast v6, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    iput-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->currentElementName:Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    new-instance v9, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    invoke-direct {v9, v6}, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;)V

    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    iput-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->currentAttributes:Ljava/util/Map;

    goto :goto_3f

    :cond_3c
    const/4 v9, 0x0

    iput-object v9, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->currentElementName:Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    :goto_3f
    iget-object v6, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v6, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    if-eqz v9, :cond_98

    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->val$name2value:Ljava/util/Map;

    invoke-interface {v6, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$DefAttMap;

    if-nez v6, :cond_5d

    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->val$name2value:Ljava/util/Map;

    new-instance v7, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$DefAttMap;

    iget-object v8, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->currentAttributes:Ljava/util/Map;

    invoke-direct {v7, p1, v8}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$DefAttMap;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;Ljava/util/Map;)V

    invoke-interface {v6, v9, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_98

    :cond_5d
    iget-object v10, v6, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$DefAttMap;->defaultAttributes:Ljava/util/Map;

    iget-object v11, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->currentAttributes:Ljava/util/Map;

    invoke-interface {v10, v11}, Ljava/util/Map;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_98

    iget-object v10, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;

    iget-object v11, v10, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;

    iget-object v12, v6, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$DefAttMap;->sampleDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    invoke-virtual {v11, v12}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object v11

    iget-object v12, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;

    iget-object v12, v12, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;

    invoke-virtual {v12, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object p1

    const/4 v12, 0x2

    new-array v12, v12, [Lorg/xml/sax/Locator;

    aput-object v11, v12, v8

    aput-object p1, v12, v7

    iget-object p1, v6, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$DefAttMap;->sampleDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->getNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;->localName:Ljava/lang/String;

    new-array v6, v7, [Ljava/lang/Object;

    aput-object p1, v6, v8

    const-string p1, "RELAXNGReader.Compatibility.DefaultValue.CompetingElements"

    invoke-virtual {v10, v12, p1, v6}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reportCompError([Lorg/xml/sax/Locator;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->val$name2value:Ljava/util/Map;

    invoke-interface {p1, v9}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_98
    :goto_98
    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->inSimpleElement:Z

    iput-boolean v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->inOptionalChoice:Z

    iput-boolean v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->inChoice:Z

    iput-boolean v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->inOneOrMore:Z

    iput-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->currentElementName:Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    iput-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->currentAttributes:Ljava/util/Map;

    return-void
.end method

.method public onList(Lcom/ctc/wstx/shaded/msv_core/grammar/ListExp;)V
    .registers 2

    return-void
.end method

.method public onOneOrMore(Lcom/ctc/wstx/shaded/msv_core/grammar/OneOrMoreExp;)V
    .registers 4

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->inOneOrMore:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->inOneOrMore:Z

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;->inOneOrMore:Z

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.DefAttCompatibilityChecker.AnonymousClass2 (com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.DefAttCompatibilityChecker$2)
.class Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$2;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;-><init>()V

    return-void
.end method

.method private check(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;Lcom/ctc/wstx/shaded/msv_core/util/StringPair;)V
    .registers 5

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;->isContextDependent()Z

    move-result p1

    if-nez p1, :cond_7

    return-void

    :cond_7
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;->localName:Ljava/lang/String;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const/4 p2, 0x0

    const-string v1, "RELAXNGReader.Compatibility.DefaultValue.ContextDependentType"

    invoke-virtual {p1, p2, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reportCompError([Lorg/xml/sax/Locator;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$Abort;

    invoke-direct {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$Abort;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;)V

    throw p1
.end method


# virtual methods
.method public onData(Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;)V
    .registers 3

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;->dt:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;->name:Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$2;->check(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;Lcom/ctc/wstx/shaded/msv_core/util/StringPair;)V

    return-void
.end method

.method public onValue(Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;)V
    .registers 3

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;->dt:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;->name:Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$2;->check(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;Lcom/ctc/wstx/shaded/msv_core/util/StringPair;)V

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.DefAttCompatibilityChecker.Abort (com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.DefAttCompatibilityChecker$Abort)
.class final Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$Abort;
.super Ljava/lang/RuntimeException;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Abort"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$Abort;-><init>()V

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.DefAttCompatibilityChecker.DefAttMap (com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.DefAttCompatibilityChecker$DefAttMap)
.class final Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$DefAttMap;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DefAttMap"
.end annotation


# instance fields
.field final defaultAttributes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/ctc/wstx/shaded/msv_core/util/StringPair;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final sampleDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;Ljava/util/Map;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;",
            "Ljava/util/Map<",
            "Lcom/ctc/wstx/shaded/msv_core/util/StringPair;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$DefAttMap;->sampleDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker$DefAttMap;->defaultAttributes:Ljava/util/Map;

    return-void
.end method
