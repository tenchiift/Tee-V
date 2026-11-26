###### Class com.ctc.wstx.shaded.msv_core.reader.trex.TREXSequencedStringChecker (com.ctc.wstx.shaded.msv_core.reader.trex.TREXSequencedStringChecker)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;


# static fields
.field private static final HAS_ANYSTRING:I = 0x2

.field private static final HAS_DATA:I = 0x1

.field private static final HAS_ELEMENT:I = 0x4

.field private static final intPool:[Ljava/lang/Integer;


# instance fields
.field private final checkedExps:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;",
            ">;"
        }
    .end annotation
.end field

.field private final checkedRefExps:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;

.field private final rejectTextInInterleave:Z


# direct methods
.method static constructor <clinit>()V
    .registers 17

    new-instance v0, Ljava/lang/Integer;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/Integer;-><init>(I)V

    new-instance v2, Ljava/lang/Integer;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Ljava/lang/Integer;-><init>(I)V

    new-instance v4, Ljava/lang/Integer;

    const/4 v5, 0x2

    invoke-direct {v4, v5}, Ljava/lang/Integer;-><init>(I)V

    new-instance v6, Ljava/lang/Integer;

    const/4 v7, 0x3

    invoke-direct {v6, v7}, Ljava/lang/Integer;-><init>(I)V

    new-instance v8, Ljava/lang/Integer;

    const/4 v9, 0x4

    invoke-direct {v8, v9}, Ljava/lang/Integer;-><init>(I)V

    new-instance v10, Ljava/lang/Integer;

    const/4 v11, 0x5

    invoke-direct {v10, v11}, Ljava/lang/Integer;-><init>(I)V

    new-instance v12, Ljava/lang/Integer;

    const/4 v13, 0x6

    invoke-direct {v12, v13}, Ljava/lang/Integer;-><init>(I)V

    new-instance v14, Ljava/lang/Integer;

    const/4 v15, 0x7

    invoke-direct {v14, v15}, Ljava/lang/Integer;-><init>(I)V

    const/16 v16, 0x0

    const/16 v1, 0x8

    new-array v1, v1, [Ljava/lang/Integer;

    aput-object v0, v1, v16

    aput-object v2, v1, v3

    aput-object v4, v1, v5

    aput-object v6, v1, v7

    aput-object v8, v1, v9

    aput-object v10, v1, v11

    aput-object v12, v1, v13

    aput-object v14, v1, v15

    sput-object v1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->intPool:[Ljava/lang/Integer;

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;Z)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->checkedExps:Ljava/util/Set;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->checkedRefExps:Ljava/util/Map;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;

    iput-boolean p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->rejectTextInInterleave:Z

    return-void
.end method

.method private static isError(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 4

    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->toInt(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_e

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->toInt(Ljava/lang/Object;)I

    move-result v0

    if-nez v0, :cond_1b

    :cond_e
    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->toInt(Ljava/lang/Object;)I

    move-result p1

    and-int/2addr p1, v1

    if-eqz p1, :cond_1c

    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->toInt(Ljava/lang/Object;)I

    move-result p0

    if-eqz p0, :cond_1c

    :cond_1b
    return v1

    :cond_1c
    const/4 p0, 0x0

    return p0
.end method

.method private static merge(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->intPool:[Ljava/lang/Integer;

    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->toInt(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->toInt(Ljava/lang/Object;)I

    move-result p1

    or-int/2addr p0, p1

    aget-object p0, v0, p0

    return-object p0
.end method

.method private static final toInt(Ljava/lang/Object;)I
    .registers 1

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method


# virtual methods
.method public onAnyString()Ljava/lang/Object;
    .registers 3

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->intPool:[Ljava/lang/Integer;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    return-object v0
.end method

.method public onAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->checkedExps:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    :cond_d
    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->intPool:[Ljava/lang/Integer;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    return-object p1
.end method

.method public onChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceExp;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    move-result-object v0

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->merge(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public onConcur(Lcom/ctc/wstx/shaded/msv_core/grammar/ConcurExp;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    move-result-object v0

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->merge(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public onData(Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;)Ljava/lang/Object;
    .registers 3

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->intPool:[Ljava/lang/Integer;

    const/4 v0, 0x1

    aget-object p1, p1, v0

    return-object p1
.end method

.method public onElement(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->checkedExps:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    :cond_d
    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->intPool:[Ljava/lang/Integer;

    const/4 v0, 0x4

    aget-object p1, p1, v0

    return-object p1
.end method

.method public onEpsilon()Ljava/lang/Object;
    .registers 3

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->intPool:[Ljava/lang/Integer;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    return-object v0
.end method

.method public onInterleave(Lcom/ctc/wstx/shaded/msv_core/grammar/InterleaveExp;)Ljava/lang/Object;
    .registers 5

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    move-result-object v0

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->isError(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1f

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;

    const-string v0, "TREXGrammarReader.InterleavedString"

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;)V

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->intPool:[Ljava/lang/Integer;

    aget-object p1, p1, v2

    return-object p1

    :cond_1f
    iget-boolean v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->rejectTextInInterleave:Z

    if-eqz v1, :cond_3f

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->toInt(Ljava/lang/Object;)I

    move-result v1

    and-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_3f

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->toInt(Ljava/lang/Object;)I

    move-result v1

    and-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_3f

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;

    const-string v0, "TREXGrammarReader.InterleavedAnyString"

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;)V

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->intPool:[Ljava/lang/Integer;

    aget-object p1, p1, v2

    return-object p1

    :cond_3f
    invoke-static {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->merge(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public onList(Lcom/ctc/wstx/shaded/msv_core/grammar/ListExp;)Ljava/lang/Object;
    .registers 3

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->intPool:[Ljava/lang/Integer;

    const/4 v0, 0x1

    aget-object p1, p1, v0

    return-object p1
.end method

.method public onMixed(Lcom/ctc/wstx/shaded/msv_core/grammar/MixedExp;)Ljava/lang/Object;
    .registers 4

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    move-result-object p1

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->rejectTextInInterleave:Z

    const/4 v1, 0x2

    if-eqz v0, :cond_1f

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->toInt(Ljava/lang/Object;)I

    move-result v0

    and-int/2addr v0, v1

    if-eqz v0, :cond_1f

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;

    const-string v0, "TREXGrammarReader.InterleavedAnyString"

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;)V

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->intPool:[Ljava/lang/Integer;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    return-object p1

    :cond_1f
    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->intPool:[Ljava/lang/Integer;

    aget-object v0, v0, v1

    invoke-static {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->merge(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public onNullSet()Ljava/lang/Object;
    .registers 3

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->intPool:[Ljava/lang/Integer;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    return-object v0
.end method

.method public onOneOrMore(Lcom/ctc/wstx/shaded/msv_core/grammar/OneOrMoreExp;)Ljava/lang/Object;
    .registers 3

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->toInt(Ljava/lang/Object;)I

    move-result v0

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_1a

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;

    const-string v0, "TREXGrammarReader.RepeatedString"

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;)V

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->intPool:[Ljava/lang/Integer;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    :cond_1a
    return-object p1
.end method

.method public onOther(Lcom/ctc/wstx/shaded/msv_core/grammar/OtherExp;)Ljava/lang/Object;
    .registers 2

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/OtherExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public onRef(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->checkedRefExps:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_9

    return-object v0

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->checkedRefExps:Ljava/util/Map;

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1
.end method

.method public onSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/SequenceExp;)Ljava/lang/Object;
    .registers 4

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    move-result-object v0

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->isError(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;

    const-string v0, "TREXGrammarReader.SequencedString"

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;)V

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->intPool:[Ljava/lang/Integer;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    return-object p1

    :cond_1f
    invoke-static {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->merge(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public onValue(Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;)Ljava/lang/Object;
    .registers 3

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;->intPool:[Ljava/lang/Integer;

    const/4 v0, 0x1

    aget-object p1, p1, v0

    return-object p1
.end method
