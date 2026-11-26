###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.IDCompatibilityChecker (com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.IDCompatibilityChecker)
.class Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;


# static fields
.field private static final CERR_COMPETING:Ljava/lang/String; = "RELAXNGReader.Compatibility.ID.Competing"

.field private static final CERR_COMPETING2:Ljava/lang/String; = "RELAXNGReader.Compatibility.ID.Competing2"

.field private static final CERR_ID_TYPE_WITH_NON_SIMPLE_ATTNAME:Ljava/lang/String; = "RELAXNGReader.Compatibility.ID.IDTypeWithNonSimpleAttName"

.field private static final CERR_ID_TYPE_WITH_NON_SIMPLE_ELEMENTNAME:Ljava/lang/String; = "RELAXNGReader.Compatibility.ID.IDTypeWithNonSimpleElementName"

.field private static final CERR_MALPLACED_ID_TYPE:Ljava/lang/String; = "RELAXNGReader.Compatibility.ID.MalplacedIDType"


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;)V

    return-void
.end method

.method private static final _assert(Z)V
    .registers 2

    if-eqz p0, :cond_3

    return-void

    :cond_3
    new-instance p0, Ljava/lang/Error;

    const-string v0, "assertion failed"

    invoke-direct {p0, v0}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static synthetic access$000(I)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker;->getSemanticsStr(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic access$100(Z)V
    .registers 1

    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker;->_assert(Z)V

    return-void
.end method

.method private static getSemanticsStr(I)Ljava/lang/String;
    .registers 2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_15

    const/4 v0, 0x2

    if-eq p0, v0, :cond_12

    const/4 v0, 0x3

    if-ne p0, v0, :cond_c

    const-string p0, "IDREFS"

    return-object p0

    :cond_c
    new-instance p0, Ljava/lang/Error;

    invoke-direct {p0}, Ljava/lang/Error;-><init>()V

    throw p0

    :cond_12
    const-string p0, "IDREF"

    return-object p0

    :cond_15
    const-string p0, "ID"

    return-object p0
.end method


# virtual methods
.method public setCompatibility(Z)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;

    iput-boolean p1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;->isIDcompatible:Z

    return-void
.end method

.method public test()V
    .registers 10

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;->isIDcompatible:Z

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/grammar/util/RefExpRemover;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    const/4 v4, 0x0

    invoke-direct {v2, v3, v4}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/RefExpRemover;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Z)V

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;

    invoke-virtual {v3}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;->getGrammar()Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    move-result-object v3

    new-instance v4, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;

    invoke-direct {v4, p0, v1, v0, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker;Ljava/util/Set;Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/grammar/util/RefExpRemover;)V

    invoke-virtual {v3, v4}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;

    iget-boolean v3, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;->isIDcompatible:Z

    if-nez v3, :cond_2e

    goto :goto_88

    :cond_2e
    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    new-instance v3, Ljava/util/Vector;

    invoke-direct {v3}, Ljava/util/Vector;-><init>()V

    :goto_37
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_88

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    invoke-virtual {v3}, Ljava/util/Vector;->clear()V

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_4e
    :goto_4e
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_72

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    invoke-virtual {v4}, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->getNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v7

    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    invoke-virtual {v7, v8}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->accepts(Lcom/ctc/wstx/shaded/msv_core/util/StringPair;)Z

    move-result v7

    if-eqz v7, :cond_4e

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_4e

    :cond_72
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v5

    if-nez v5, :cond_79

    goto :goto_37

    :cond_79
    iget-object v5, v4, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v5, v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorExpression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v5

    new-instance v6, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$2;

    invoke-direct {v6, p0, v3, v4}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$2;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker;Ljava/util/Vector;Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V

    invoke-virtual {v5, v6}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    goto :goto_37

    :cond_88
    :goto_88
    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.IDCompatibilityChecker.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.IDCompatibilityChecker$1)
.class Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field private curAtts:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$IDAttMap;

.field private curElm:Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

.field private elementName:Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker;

.field final synthetic val$elements:Ljava/util/Set;

.field final synthetic val$name2value:Ljava/util/Map;

.field final synthetic val$remover:Lcom/ctc/wstx/shaded/msv_core/grammar/util/RefExpRemover;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker;Ljava/util/Set;Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/grammar/util/RefExpRemover;)V
    .registers 5

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->val$elements:Ljava/util/Set;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->val$name2value:Ljava/util/Map;

    iput-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->val$remover:Lcom/ctc/wstx/shaded/msv_core/grammar/util/RefExpRemover;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;-><init>()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->elementName:Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->curElm:Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->curAtts:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$IDAttMap;

    return-void
.end method

.method private checkIdType(Lcom/ctc/wstx/shaded/msv_core/grammar/DataOrValueExp;)V
    .registers 8

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/DataOrValueExp;->getType()Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    move-result-object v0

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;->getIdType()I

    move-result v0

    if-eqz v0, :cond_36

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker;

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Lorg/xml/sax/Locator;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/DataOrValueExp;->getName()Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    move-result-object v1

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;->localName:Ljava/lang/String;

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/DataOrValueExp;->getType()Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    move-result-object p1

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;->getIdType()I

    move-result p1

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker;->access$000(I)Ljava/lang/String;

    move-result-object p1

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v1, v5, v4

    aput-object p1, v5, v2

    const-string p1, "RELAXNGReader.Compatibility.ID.MalplacedIDType"

    invoke-virtual {v0, v3, p1, v5}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reportCompError([Lorg/xml/sax/Locator;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_36
    return-void
.end method


# virtual methods
.method public onAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)V
    .registers 9

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    instance-of v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/DataOrValueExp;

    if-nez v1, :cond_a

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    return-void

    :cond_a
    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/grammar/DataOrValueExp;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/DataOrValueExp;->getType()Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    move-result-object v1

    invoke-interface {v1}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;->getIdType()I

    move-result v1

    if-nez v1, :cond_17

    return-void

    :cond_17
    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    instance-of v2, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-nez v2, :cond_4a

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker;

    iget-object v2, v1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;

    invoke-virtual {v2, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object p1

    new-array v2, v5, [Lorg/xml/sax/Locator;

    aput-object p1, v2, v4

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/DataOrValueExp;->getName()Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    move-result-object p1

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;->localName:Ljava/lang/String;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/DataOrValueExp;->getType()Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    move-result-object v0

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;->getIdType()I

    move-result v0

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker;->access$000(I)Ljava/lang/String;

    move-result-object v0

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v4

    aput-object v0, v3, v5

    const-string p1, "RELAXNGReader.Compatibility.ID.IDTypeWithNonSimpleAttName"

    invoke-virtual {v1, v2, p1, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reportCompError([Lorg/xml/sax/Locator;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_4a
    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    invoke-direct {v2, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;)V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->elementName:Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    if-nez v1, :cond_8b

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker;

    iget-object v2, v1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;

    invoke-virtual {v2, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object p1

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker;

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;

    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->curElm:Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    invoke-virtual {v2, v6}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object v2

    new-array v6, v3, [Lorg/xml/sax/Locator;

    aput-object p1, v6, v4

    aput-object v2, v6, v5

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/DataOrValueExp;->getName()Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    move-result-object p1

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;->localName:Ljava/lang/String;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/DataOrValueExp;->getType()Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    move-result-object v0

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;->getIdType()I

    move-result v0

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker;->access$000(I)Ljava/lang/String;

    move-result-object v0

    new-array v2, v3, [Ljava/lang/Object;

    aput-object p1, v2, v4

    aput-object v0, v2, v5

    const-string p1, "RELAXNGReader.Compatibility.ID.IDTypeWithNonSimpleElementName"

    invoke-virtual {v1, v6, p1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reportCompError([Lorg/xml/sax/Locator;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_8b
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->curAtts:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$IDAttMap;

    if-nez p1, :cond_98

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$IDAttMap;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->curElm:Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    invoke-direct {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$IDAttMap;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->curAtts:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$IDAttMap;

    :cond_98
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->curAtts:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$IDAttMap;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$IDAttMap;->idatts:Ljava/util/Map;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/DataOrValueExp;->getName()Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    move-result-object v0

    invoke-interface {p1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public onData(Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->checkIdType(Lcom/ctc/wstx/shaded/msv_core/grammar/DataOrValueExp;)V

    return-void
.end method

.method public onElement(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V
    .registers 7

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->val$elements:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->elementName:Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->curAtts:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$IDAttMap;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->curElm:Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->getNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v3

    instance-of v4, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    if-eqz v4, :cond_2b

    new-instance v4, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    check-cast v3, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    invoke-direct {v4, v3}, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;)V

    iput-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->elementName:Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->val$name2value:Ljava/util/Map;

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$IDAttMap;

    iput-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->curAtts:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$IDAttMap;

    goto :goto_2e

    :cond_2b
    const/4 v3, 0x0

    iput-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->elementName:Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    :goto_2e
    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->curElm:Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->val$remover:Lcom/ctc/wstx/shaded/msv_core/grammar/util/RefExpRemover;

    invoke-virtual {p1, v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorExpression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->elementName:Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    if-eqz p1, :cond_48

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->curAtts:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$IDAttMap;

    if-eqz v3, :cond_48

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->val$name2value:Ljava/util/Map;

    invoke-interface {v4, p1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_48
    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->elementName:Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->curAtts:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$IDAttMap;

    iput-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->curElm:Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    return-void
.end method

.method public onValue(Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$1;->checkIdType(Lcom/ctc/wstx/shaded/msv_core/grammar/DataOrValueExp;)V

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.IDCompatibilityChecker.AnonymousClass2 (com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.IDCompatibilityChecker$2)
.class Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$2;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker;

.field final synthetic val$eexp:Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

.field final synthetic val$vec:Ljava/util/Vector;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker;Ljava/util/Vector;Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V
    .registers 4

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$2;->val$vec:Ljava/util/Vector;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$2;->val$eexp:Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;-><init>()V

    return-void
.end method


# virtual methods
.method public onAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)V
    .registers 11

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    instance-of v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/DataOrValueExp;

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_7a

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/grammar/DataOrValueExp;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/DataOrValueExp;->getType()Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    move-result-object v1

    invoke-interface {v1}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;->getIdType()I

    move-result v1

    if-eqz v1, :cond_7a

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$2;->val$vec:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    if-ne v1, v4, :cond_1f

    const/4 v1, 0x1

    goto :goto_20

    :cond_1f
    const/4 v1, 0x0

    :goto_20
    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker;->access$100(Z)V

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$2;->val$vec:Ljava/util/Vector;

    invoke-virtual {v5, v3}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$IDAttMap;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/DataOrValueExp;->getName()Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    move-result-object v6

    iget-object v7, v5, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$IDAttMap;->idatts:Ljava/util/Map;

    new-instance v8, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    invoke-direct {v8, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;)V

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v6, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f3

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker;

    iget-object v6, v1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;

    invoke-virtual {v6, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object p1

    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker;

    iget-object v6, v6, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;

    iget-object v5, v5, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$IDAttMap;->sampleDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    invoke-virtual {v6, v5}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object v5

    new-array v6, v2, [Lorg/xml/sax/Locator;

    aput-object p1, v6, v3

    aput-object v5, v6, v4

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/DataOrValueExp;->getName()Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    move-result-object p1

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;->localName:Ljava/lang/String;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/DataOrValueExp;->getType()Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    move-result-object v0

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;->getIdType()I

    move-result v0

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker;->access$000(I)Ljava/lang/String;

    move-result-object v0

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v3

    aput-object v0, v2, v4

    const-string p1, "RELAXNGReader.Compatibility.ID.Competing"

    invoke-virtual {v1, v6, p1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reportCompError([Lorg/xml/sax/Locator;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_7a
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$2;->val$vec:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    sub-int/2addr v0, v4

    :goto_81
    if-ltz v0, :cond_f3

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$2;->val$vec:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$IDAttMap;

    iget-object v5, v1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$IDAttMap;->idatts:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_95
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_f0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    iget-object v7, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    invoke-virtual {v7, v8}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->accepts(Lcom/ctc/wstx/shaded/msv_core/util/StringPair;)Z

    move-result v7

    if-eqz v7, :cond_95

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker;

    iget-object v5, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;

    invoke-virtual {v5, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object p1

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker;

    iget-object v5, v5, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;

    iget-object v7, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$2;->val$eexp:Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    invoke-virtual {v5, v7}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object v5

    iget-object v7, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker;

    iget-object v7, v7, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$IDAttMap;->sampleDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    invoke-virtual {v7, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object v1

    const/4 v7, 0x3

    new-array v7, v7, [Lorg/xml/sax/Locator;

    aput-object p1, v7, v3

    aput-object v5, v7, v4

    aput-object v1, v7, v2

    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;->localName:Ljava/lang/String;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;->localName:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v3

    aput-object v1, v2, v4

    const-string p1, "RELAXNGReader.Compatibility.ID.Competing2"

    invoke-virtual {v0, v7, p1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompatibilityChecker;->reportCompError([Lorg/xml/sax/Locator;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_f0
    add-int/lit8 v0, v0, -0x1

    goto :goto_81

    :cond_f3
    return-void
.end method

.method public onElement(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V
    .registers 2

    return-void
.end method

.method public onList(Lcom/ctc/wstx/shaded/msv_core/grammar/ListExp;)V
    .registers 2

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.IDCompatibilityChecker.IDAttMap (com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.IDCompatibilityChecker$IDAttMap)
.class Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$IDAttMap;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "IDAttMap"
.end annotation


# instance fields
.field final idatts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/ctc/wstx/shaded/msv_core/util/StringPair;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final sampleDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$IDAttMap;->idatts:Ljava/util/Map;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker$IDAttMap;->sampleDecl:Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    return-void
.end method
