###### Class com.ctc.wstx.shaded.msv_core.reader.RunAwayExpressionChecker (com.ctc.wstx.shaded.msv_core.reader.RunAwayExpressionChecker)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;


# static fields
.field protected static final eureka:Ljava/lang/RuntimeException;


# instance fields
.field private contentModel:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;",
            ">;"
        }
    .end annotation
.end field

.field private final reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

.field private refStack:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;",
            ">;"
        }
    .end annotation
.end field

.field private final testedExps:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;",
            ">;"
        }
    .end annotation
.end field

.field private unprocessedElementExps:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->eureka:Ljava/lang/RuntimeException;

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->testedExps:Ljava/util/Set;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->contentModel:Ljava/util/Set;

    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->refStack:Ljava/util/Stack;

    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->unprocessedElementExps:Ljava/util/Stack;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    return-void
.end method

.method private check(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V
    .registers 3

    :try_start_0
    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    :goto_3
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->unprocessedElementExps:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_28

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->contentModel:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->refStack:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/AbstractCollection;->clear()V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->unprocessedElementExps:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V
    :try_end_22
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_22} :catch_23

    goto :goto_3

    :catch_23
    move-exception p1

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->eureka:Ljava/lang/RuntimeException;

    if-ne p1, v0, :cond_29

    :cond_28
    return-void

    :cond_29
    throw p1
.end method

.method public static check(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;)V

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->check(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    return-void
.end method

.method private enter(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V
    .registers 7

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->contentModel:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_74

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->refStack:Ljava/util/Stack;

    invoke-virtual {v0, p1}, Ljava/util/AbstractList;->indexOf(Ljava/lang/Object;)I

    move-result p1

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->refStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->size()I

    move-result v0

    new-instance v1, Ljava/util/Vector;

    invoke-direct {v1}, Ljava/util/Vector;-><init>()V

    const-string v2, ""

    :goto_1b
    if-ge p1, v0, :cond_5c

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->refStack:Ljava/util/Stack;

    invoke-virtual {v3, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    if-eqz v3, :cond_59

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->refStack:Ljava/util/Stack;

    invoke-virtual {v3, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    iget-object v4, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    if-nez v4, :cond_34

    goto :goto_59

    :cond_34
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-eqz v4, :cond_40

    const-string v4, " > "

    invoke-virtual {v2, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_40
    invoke-static {v2}, Landroidx/appcompat/app/q;->d(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-virtual {v4, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object v3

    if-nez v3, :cond_56

    goto :goto_59

    :cond_56
    invoke-virtual {v1, v3}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    :cond_59
    :goto_59
    add-int/lit8 p1, p1, 0x1

    goto :goto_1b

    :cond_5c
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const/4 v0, 0x0

    new-array v3, v0, [Lorg/xml/sax/Locator;

    invoke-virtual {v1, v3}, Ljava/util/Vector;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lorg/xml/sax/Locator;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v2, v3, v0

    const-string v0, "GrammarReader.Abstract.RunAwayExpression"

    invoke-virtual {p1, v1, v0, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError([Lorg/xml/sax/Locator;Ljava/lang/String;[Ljava/lang/Object;)V

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->eureka:Ljava/lang/RuntimeException;

    throw p1

    :cond_74
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->contentModel:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->refStack:Ljava/util/Stack;

    invoke-virtual {v0, p1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private leave()V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->contentModel:Ljava/util/Set;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->refStack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public final binaryVisit(Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;)V
    .registers 4

    const/4 v0, 0x0

    :goto_1
    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->enter(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    instance-of v1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;

    if-eqz v1, :cond_14

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;

    goto :goto_1

    :cond_14
    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    :goto_17
    if-lez v0, :cond_1f

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->leave()V

    add-int/lit8 v0, v0, -0x1

    goto :goto_17

    :cond_1f
    return-void
.end method

.method public onAnyString()V
    .registers 1

    return-void
.end method

.method public onAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->enter(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->leave()V

    return-void
.end method

.method public onChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceExp;)V
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->binaryVisit(Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;)V

    return-void
.end method

.method public onConcur(Lcom/ctc/wstx/shaded/msv_core/grammar/ConcurExp;)V
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->binaryVisit(Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;)V

    return-void
.end method

.method public onData(Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;)V
    .registers 2

    return-void
.end method

.method public onElement(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->testedExps:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->unprocessedElementExps:Ljava/util/Stack;

    invoke-virtual {v0, p1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public onEpsilon()V
    .registers 1

    return-void
.end method

.method public onInterleave(Lcom/ctc/wstx/shaded/msv_core/grammar/InterleaveExp;)V
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->binaryVisit(Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;)V

    return-void
.end method

.method public onList(Lcom/ctc/wstx/shaded/msv_core/grammar/ListExp;)V
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->unaryVisit(Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;)V

    return-void
.end method

.method public onMixed(Lcom/ctc/wstx/shaded/msv_core/grammar/MixedExp;)V
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->unaryVisit(Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;)V

    return-void
.end method

.method public onNullSet()V
    .registers 1

    return-void
.end method

.method public onOneOrMore(Lcom/ctc/wstx/shaded/msv_core/grammar/OneOrMoreExp;)V
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->unaryVisit(Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;)V

    return-void
.end method

.method public onOther(Lcom/ctc/wstx/shaded/msv_core/grammar/OtherExp;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->enter(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/OtherExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->leave()V

    return-void
.end method

.method public onRef(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->enter(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->testedExps:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->testedExps:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    :cond_15
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->leave()V

    return-void
.end method

.method public onSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/SequenceExp;)V
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->binaryVisit(Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;)V

    return-void
.end method

.method public onValue(Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;)V
    .registers 2

    return-void
.end method

.method public final unaryVisit(Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->enter(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->leave()V

    return-void
.end method
