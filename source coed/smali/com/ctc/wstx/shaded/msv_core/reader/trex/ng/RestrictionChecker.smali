###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker (com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;
.super Ljava/lang/Object;


# static fields
.field private static final ERR_ANYNAME_IN_ANYNAME:Ljava/lang/String; = "RELAXNGReader.AnyNameInAnyName"

.field private static final ERR_ANYNAME_IN_NSNAME:Ljava/lang/String; = "RELAXNGReader.AnyNameInNsName"

.field private static final ERR_ATTRIBUTE_IN_ATTRIBUTE:Ljava/lang/String; = "RELAXNGReader.AttributeInAttribute"

.field private static final ERR_ATTRIBUTE_IN_EXCEPT:Ljava/lang/String; = "RELAXNGReader.AttributeInExcept"

.field private static final ERR_ATTRIBUTE_IN_LIST:Ljava/lang/String; = "RELAXNGReader.AttributeInList"

.field private static final ERR_ATTRIBUTE_IN_START:Ljava/lang/String; = "RELAXNGReader.AttributeInStart"

.field private static final ERR_DATA_IN_INTERLEAVE_IN_LIST:Ljava/lang/String; = "RELAXNGReader.DataInInterleaveInList"

.field private static final ERR_DATA_IN_START:Ljava/lang/String; = "RELAXNGReader.DataInStart"

.field private static final ERR_DUPLICATE_ATTRIBUTES:Ljava/lang/String; = "RELAXNGReader.DuplicateAttributes"

.field private static final ERR_DUPLICATE_ELEMENTS:Ljava/lang/String; = "RELAXNGReader.DuplicateElements"

.field private static final ERR_ELEMENT_IN_ATTRIBUTE:Ljava/lang/String; = "RELAXNGReader.ElementInAttribute"

.field private static final ERR_ELEMENT_IN_EXCEPT:Ljava/lang/String; = "RELAXNGReader.ElementInExcept"

.field private static final ERR_ELEMENT_IN_LIST:Ljava/lang/String; = "RELAXNGReader.ElementInList"

.field private static final ERR_EMPTY_IN_EXCEPT:Ljava/lang/String; = "RELAXNGReader.EmptyInExcept"

.field private static final ERR_EMPTY_IN_START:Ljava/lang/String; = "RELAXNGReader.EmptyInStart"

.field private static final ERR_INTERLEAVE_IN_EXCEPT:Ljava/lang/String; = "RELAXNGReader.InterleaveInExcept"

.field private static final ERR_INTERLEAVE_IN_START:Ljava/lang/String; = "RELAXNGReader.InterleaveInStart"

.field private static final ERR_LIST_IN_EXCEPT:Ljava/lang/String; = "RELAXNGReader.ListInExcept"

.field private static final ERR_LIST_IN_LIST:Ljava/lang/String; = "RELAXNGReader.ListInList"

.field private static final ERR_LIST_IN_START:Ljava/lang/String; = "RELAXNGReader.ListInStart"

.field private static final ERR_NSNAME_IN_NSNAME:Ljava/lang/String; = "RELAXNGReader.NsNameInNsName"

.field private static final ERR_ONEORMORE_IN_EXCEPT:Ljava/lang/String; = "RELAXNGReader.OneOrMoreInExcept"

.field private static final ERR_ONEORMORE_IN_START:Ljava/lang/String; = "RELAXNGReader.OneOrMoreInStart"

.field private static final ERR_REPEATED_GROUPED_ATTRIBUTE:Ljava/lang/String; = "RELAXNGReader.RepeatedGroupedAttribute"

.field private static final ERR_SEQUENCE_IN_EXCEPT:Ljava/lang/String; = "RELAXNGReader.SequenceInExcept"

.field private static final ERR_SEQUENCE_IN_START:Ljava/lang/String; = "RELAXNGReader.SequenceInStart"

.field private static final ERR_TEXT_IN_EXCEPT:Ljava/lang/String; = "RELAXNGReader.TextInExcept"

.field private static final ERR_TEXT_IN_LIST:Ljava/lang/String; = "RELAXNGReader.TextInList"

.field private static final ERR_TEXT_IN_START:Ljava/lang/String; = "RELAXNGReader.TextInStart"

.field private static final ERR_VALUE_IN_INTERLEAVE_IN_LIST:Ljava/lang/String; = "RELAXNGReader.ValueInInterleaveInList"


# instance fields
.field private attDupChecker:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateAttributesChecker;

.field private elemDupChecker:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateElementsChecker;

.field private errorContext:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

.field private final inAnyNameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;

.field private final inAttribute:Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

.field private final inElement:Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

.field private final inExcept:Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

.field private final inGroupInOneOrMoreInElement:Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

.field private final inInterleaveInList:Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

.field private final inList:Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

.field private final inNameClass:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$NameClassWalker;

.field private final inNsNameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;

.field private final inOneOrMoreInElement:Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

.field private final inStart:Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

.field private final reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

.field private final visitedExps:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->visitedExps:Ljava/util/Set;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$1;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$1;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->inExcept:Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$2;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$2;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->inGroupInOneOrMoreInElement:Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$3;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$3;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->inOneOrMoreInElement:Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$4;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$4;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->inElement:Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$5;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$5;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->inAttribute:Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$6;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$6;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->inInterleaveInList:Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$7;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$7;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->inList:Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$8;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$8;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->inStart:Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$NameClassWalker;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$NameClassWalker;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->inNameClass:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$NameClassWalker;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$9;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$9;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->inAnyNameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$10;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$10;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->inNsNameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    return-void
.end method

.method public static synthetic access$000(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Ljava/util/Set;
    .registers 1

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->visitedExps:Ljava/util/Set;

    return-object p0
.end method

.method public static synthetic access$100(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateElementsChecker;
    .registers 1

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->elemDupChecker:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateElementsChecker;

    return-object p0
.end method

.method public static synthetic access$1000(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;
    .registers 1

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->inList:Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

    return-object p0
.end method

.method public static synthetic access$102(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateElementsChecker;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateElementsChecker;
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->elemDupChecker:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateElementsChecker;

    return-object p1
.end method

.method public static synthetic access$1100(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;
    .registers 1

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->inExcept:Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

    return-object p0
.end method

.method public static synthetic access$1300(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;
    .registers 1

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->inGroupInOneOrMoreInElement:Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

    return-object p0
.end method

.method public static synthetic access$1400(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;
    .registers 1

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->inOneOrMoreInElement:Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

    return-object p0
.end method

.method public static synthetic access$1600(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;
    .registers 1

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->inInterleaveInList:Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

    return-object p0
.end method

.method public static synthetic access$1700(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;
    .registers 1

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->inAnyNameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;

    return-object p0
.end method

.method public static synthetic access$1800(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;
    .registers 1

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->inNsNameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;

    return-object p0
.end method

.method public static synthetic access$200(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 1

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->errorContext:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object p0
.end method

.method public static synthetic access$202(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->errorContext:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object p1
.end method

.method public static synthetic access$300(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateAttributesChecker;
    .registers 1

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->attDupChecker:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateAttributesChecker;

    return-object p0
.end method

.method public static synthetic access$302(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateAttributesChecker;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateAttributesChecker;
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->attDupChecker:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateAttributesChecker;

    return-object p1
.end method

.method public static synthetic access$600(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;
    .registers 1

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->inElement:Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

    return-object p0
.end method

.method public static synthetic access$700(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;
    .registers 1

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    return-object p0
.end method

.method public static synthetic access$800(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;
    .registers 1

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->inAttribute:Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

    return-object p0
.end method

.method public static synthetic access$900(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->reportError(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    return-void
.end method

.method private reportError(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->reportError(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private reportError(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 8

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object p1

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->errorContext:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Lorg/xml/sax/Locator;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 p1, 0x1

    aput-object v1, v2, p1

    invoke-virtual {v0, v2, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError([Lorg/xml/sax/Locator;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public check()V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->getGrammar()Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->inStart:Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    return-void
.end method

.method public checkNameClass(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->inNameClass:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$NameClassWalker;

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;)Ljava/lang/Object;

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker$1)
.class Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$1;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V
    .registers 3

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$1;)V

    return-void
.end method


# virtual methods
.method public onAnyString()V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const/4 v1, 0x0

    const-string v2, "RELAXNGReader.TextInExcept"

    invoke-static {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$900(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    return-void
.end method

.method public onAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const-string v1, "RELAXNGReader.AttributeInExcept"

    invoke-static {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$900(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    return-void
.end method

.method public onElement(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const-string v1, "RELAXNGReader.ElementInExcept"

    invoke-static {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$900(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    return-void
.end method

.method public onEpsilon()V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const/4 v1, 0x0

    const-string v2, "RELAXNGReader.EmptyInExcept"

    invoke-static {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$900(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    return-void
.end method

.method public onInterleave(Lcom/ctc/wstx/shaded/msv_core/grammar/InterleaveExp;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const-string v1, "RELAXNGReader.InterleaveInExcept"

    invoke-static {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$900(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    return-void
.end method

.method public onList(Lcom/ctc/wstx/shaded/msv_core/grammar/ListExp;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const-string v1, "RELAXNGReader.ListInExcept"

    invoke-static {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$900(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    return-void
.end method

.method public onOneOrMore(Lcom/ctc/wstx/shaded/msv_core/grammar/OneOrMoreExp;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const-string v1, "RELAXNGReader.OneOrMoreInExcept"

    invoke-static {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$900(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    return-void
.end method

.method public onSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/SequenceExp;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const-string v1, "RELAXNGReader.SequenceInExcept"

    invoke-static {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$900(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.AnonymousClass10 (com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker$10)
.class Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$10;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$NameClassWalker;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$10;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$NameClassWalker;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V

    return-void
.end method


# virtual methods
.method public onAnyName(Lcom/ctc/wstx/shaded/msv_core/grammar/AnyNameClass;)Ljava/lang/Object;
    .registers 4

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$10;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const-string v0, "RELAXNGReader.AnyNameInNsName"

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$900(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    return-object v1
.end method

.method public onNsName(Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;)Ljava/lang/Object;
    .registers 4

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$10;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const-string v0, "RELAXNGReader.NsNameInNsName"

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$900(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    return-object v1
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.AnonymousClass2 (com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker$2)
.class Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$2;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V
    .registers 3

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$1;)V

    return-void
.end method


# virtual methods
.method public onAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const-string v1, "RELAXNGReader.RepeatedGroupedAttribute"

    invoke-static {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$900(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.AnonymousClass3 (com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker$3)
.class Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$3;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V
    .registers 3

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$3;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$1;)V

    return-void
.end method


# virtual methods
.method public checkAttributeInfiniteName(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)V
    .registers 2

    return-void
.end method

.method public onInterleave(Lcom/ctc/wstx/shaded/msv_core/grammar/InterleaveExp;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$3;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$1300(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/InterleaveExp;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    return-void
.end method

.method public onSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/SequenceExp;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$3;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$1300(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/SequenceExp;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.AnonymousClass4 (com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker$4)
.class Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$4;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V
    .registers 3

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$4;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$1;)V

    return-void
.end method


# virtual methods
.method public onOneOrMore(Lcom/ctc/wstx/shaded/msv_core/grammar/OneOrMoreExp;)V
    .registers 3

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$4;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$1400(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.AnonymousClass5 (com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker$5)
.class Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$5;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V
    .registers 3

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$5;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$1;)V

    return-void
.end method


# virtual methods
.method public onAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$5;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const-string v1, "RELAXNGReader.AttributeInAttribute"

    invoke-static {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$900(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    return-void
.end method

.method public onElement(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$5;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const-string v1, "RELAXNGReader.ElementInAttribute"

    invoke-static {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$900(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.AnonymousClass6 (com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker$6)
.class Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$6;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$ListChecker;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V
    .registers 3

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$6;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$ListChecker;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$1;)V

    return-void
.end method


# virtual methods
.method public onData(Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$6;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const-string v1, "RELAXNGReader.DataInInterleaveInList"

    invoke-static {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$900(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    return-void
.end method

.method public onValue(Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$6;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const-string v1, "RELAXNGReader.ValueInInterleaveInList"

    invoke-static {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$900(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.AnonymousClass7 (com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker$7)
.class Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$7;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$ListChecker;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V
    .registers 3

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$7;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$ListChecker;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$1;)V

    return-void
.end method


# virtual methods
.method public onInterleave(Lcom/ctc/wstx/shaded/msv_core/grammar/InterleaveExp;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$7;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$1600(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;->onInterleave(Lcom/ctc/wstx/shaded/msv_core/grammar/InterleaveExp;)V

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.AnonymousClass8 (com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker$8)
.class Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$8;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V
    .registers 3

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$8;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$1;)V

    return-void
.end method


# virtual methods
.method public onAnyString()V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$8;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const/4 v1, 0x0

    const-string v2, "RELAXNGReader.TextInStart"

    invoke-static {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$900(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    return-void
.end method

.method public onAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$8;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const-string v1, "RELAXNGReader.AttributeInStart"

    invoke-static {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$900(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    return-void
.end method

.method public onData(Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$8;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const-string v1, "RELAXNGReader.DataInStart"

    invoke-static {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$900(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    return-void
.end method

.method public onEpsilon()V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$8;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const/4 v1, 0x0

    const-string v2, "RELAXNGReader.EmptyInStart"

    invoke-static {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$900(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    return-void
.end method

.method public onInterleave(Lcom/ctc/wstx/shaded/msv_core/grammar/InterleaveExp;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$8;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const-string v1, "RELAXNGReader.InterleaveInStart"

    invoke-static {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$900(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    return-void
.end method

.method public onList(Lcom/ctc/wstx/shaded/msv_core/grammar/ListExp;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$8;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const-string v1, "RELAXNGReader.ListInStart"

    invoke-static {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$900(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    return-void
.end method

.method public onOneOrMore(Lcom/ctc/wstx/shaded/msv_core/grammar/OneOrMoreExp;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$8;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const-string v1, "RELAXNGReader.OneOrMoreInStart"

    invoke-static {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$900(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    return-void
.end method

.method public onSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/SequenceExp;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$8;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const-string v1, "RELAXNGReader.SequenceInStart"

    invoke-static {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$900(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    return-void
.end method

.method public onValue(Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$8;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const-string v1, "RELAXNGReader.DataInStart"

    invoke-static {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$900(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.AnonymousClass9 (com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker$9)
.class Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$9;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$NameClassWalker;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$9;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$NameClassWalker;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V

    return-void
.end method


# virtual methods
.method public onAnyName(Lcom/ctc/wstx/shaded/msv_core/grammar/AnyNameClass;)Ljava/lang/Object;
    .registers 4

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$9;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const-string v0, "RELAXNGReader.AnyNameInAnyName"

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$900(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    return-object v1
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.DefaultChecker (com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker$DefaultChecker)
.class Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "DefaultChecker"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;


# direct methods
.method private constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V

    return-void
.end method


# virtual methods
.method public checkAttributeInfiniteName(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)V
    .registers 4

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker$1;

    invoke-direct {v1, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker$1;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)V

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;)Ljava/lang/Object;

    return-void
.end method

.method public onAnyString()V
    .registers 1

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;->onAnyString()V

    return-void
.end method

.method public onAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$000(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    return-void

    :cond_d
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$300(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateAttributesChecker;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->add(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassAndExpression;)V

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->checkAttributeInfiniteName(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$200(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$202(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$700(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    move-result-object v1

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->getExpandedExp(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$800(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$202(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method

.method public onChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceExp;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$300(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateAttributesChecker;

    move-result-object v0

    if-nez v0, :cond_c

    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;->onChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceExp;)V

    return-void

    :cond_c
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$300(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateAttributesChecker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->start()I

    move-result v0

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$300(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateAttributesChecker;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->endLeftBranch(I)V

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$300(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateAttributesChecker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->endRightBranch()V

    return-void
.end method

.method public onData(Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;)V
    .registers 3

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;->except:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$1100(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    return-void
.end method

.method public onElement(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V
    .registers 8

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$000(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    return-void

    :cond_d
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$100(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateElementsChecker;

    move-result-object v0

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$100(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateElementsChecker;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->add(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassAndExpression;)V

    :cond_1e
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$200(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$300(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateAttributesChecker;

    move-result-object v1

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$100(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateElementsChecker;

    move-result-object v2

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v3, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$202(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    new-instance v4, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateAttributesChecker;

    const/4 v5, 0x0

    invoke-direct {v4, v3, v5}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateAttributesChecker;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$1;)V

    invoke-static {v3, v4}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$302(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateAttributesChecker;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateAttributesChecker;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    new-instance v4, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateElementsChecker;

    invoke-direct {v4, v3, v5}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateElementsChecker;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$1;)V

    invoke-static {v3, v4}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$102(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateElementsChecker;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateElementsChecker;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v3}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$700(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    move-result-object v3

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {p1, v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->getExpandedExp(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v3}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$600(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$202(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$302(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateAttributesChecker;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateAttributesChecker;

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {p1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$102(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateElementsChecker;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateElementsChecker;

    return-void
.end method

.method public onInterleave(Lcom/ctc/wstx/shaded/msv_core/grammar/InterleaveExp;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$100(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateElementsChecker;

    move-result-object v0

    if-nez v0, :cond_c

    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;->onInterleave(Lcom/ctc/wstx/shaded/msv_core/grammar/InterleaveExp;)V

    return-void

    :cond_c
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$100(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateElementsChecker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->start()I

    move-result v0

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$100(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateElementsChecker;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->endLeftBranch(I)V

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$100(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateElementsChecker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->endRightBranch()V

    return-void
.end method

.method public onList(Lcom/ctc/wstx/shaded/msv_core/grammar/ListExp;)V
    .registers 3

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$1000(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.DefaultChecker.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker$DefaultChecker$1)
.class Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;

.field final synthetic val$exp:Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker$1;->this$1:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker$1;->val$exp:Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private error()Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker$1;->this$1:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker$1;->val$exp:Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;

    const-string v2, "RELAXNGReader.NakedInfiniteAttributeNameClass"

    invoke-static {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$900(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public onAnyName(Lcom/ctc/wstx/shaded/msv_core/grammar/AnyNameClass;)Ljava/lang/Object;
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker$1;->error()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public onChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;->nc1:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;)Ljava/lang/Object;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;->nc2:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;)Ljava/lang/Object;

    const/4 p1, 0x0

    return-object p1
.end method

.method public onDifference(Lcom/ctc/wstx/shaded/msv_core/grammar/DifferenceNameClass;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/DifferenceNameClass;->nc1:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;)Ljava/lang/Object;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/DifferenceNameClass;->nc2:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;)Ljava/lang/Object;

    const/4 p1, 0x0

    return-object p1
.end method

.method public onNot(Lcom/ctc/wstx/shaded/msv_core/grammar/NotNameClass;)Ljava/lang/Object;
    .registers 2

    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public onNsName(Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;)Ljava/lang/Object;
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker$1;->error()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public onSimple(Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;)Ljava/lang/Object;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.DuplicateAttributesChecker (com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker$DuplicateAttributesChecker)
.class Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateAttributesChecker;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "DuplicateAttributesChecker"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;


# direct methods
.method private constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateAttributesChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateAttributesChecker;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V

    return-void
.end method


# virtual methods
.method public check(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassAndExpression;)V
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->areaLen:I

    if-ge v0, v2, :cond_1e

    :goto_6
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->areas:[I

    aget v3, v2, v0

    if-ge v1, v3, :cond_17

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->exps:[Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassAndExpression;

    add-int/lit8 v3, v1, 0x1

    aget-object v1, v2, v1

    invoke-virtual {p0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->check(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassAndExpression;Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassAndExpression;)V

    move v1, v3

    goto :goto_6

    :cond_17
    add-int/lit8 v1, v0, 0x1

    aget v1, v2, v1

    add-int/lit8 v0, v0, 0x2

    goto :goto_2

    :cond_1e
    :goto_1e
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->expsLen:I

    if-ge v1, v0, :cond_2d

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->exps:[Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassAndExpression;

    add-int/lit8 v2, v1, 0x1

    aget-object v0, v0, v1

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->check(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassAndExpression;Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassAndExpression;)V

    move v1, v2

    goto :goto_1e

    :cond_2d
    return-void
.end method

.method public getErrorMessage()Ljava/lang/String;
    .registers 2

    const-string v0, "RELAXNGReader.DuplicateAttributes"

    return-object v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.DuplicateElementsChecker (com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker$DuplicateElementsChecker)
.class Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateElementsChecker;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "DuplicateElementsChecker"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;


# direct methods
.method private constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateElementsChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateElementsChecker;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V

    return-void
.end method


# virtual methods
.method public check(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassAndExpression;)V
    .registers 6

    const/4 v0, 0x0

    :goto_1
    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->areaLen:I

    if-ge v0, v1, :cond_1e

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->areas:[I

    aget v1, v1, v0

    :goto_9
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->areas:[I

    add-int/lit8 v3, v0, 0x1

    aget v2, v2, v3

    if-ge v1, v2, :cond_1b

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->exps:[Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassAndExpression;

    aget-object v2, v2, v1

    invoke-virtual {p0, p1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->check(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassAndExpression;Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassAndExpression;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_1b
    add-int/lit8 v0, v0, 0x2

    goto :goto_1

    :cond_1e
    return-void
.end method

.method public getErrorMessage()Ljava/lang/String;
    .registers 2

    const-string v0, "RELAXNGReader.DuplicateElements"

    return-object v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.DuplicateNameChecker (com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker$DuplicateNameChecker)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401
    name = "DuplicateNameChecker"
.end annotation


# instance fields
.field protected areaLen:I

.field protected areas:[I

.field private final checker:Lcom/ctc/wstx/shaded/msv_core/grammar/util/NameClassCollisionChecker;

.field protected exps:[Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassAndExpression;

.field protected expsLen:I

.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V
    .registers 3

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 p1, 0x10

    new-array p1, p1, [Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassAndExpression;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->exps:[Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassAndExpression;

    const/4 p1, 0x0

    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->expsLen:I

    const/16 v0, 0x8

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->areas:[I

    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->areaLen:I

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/grammar/util/NameClassCollisionChecker;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/NameClassCollisionChecker;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->checker:Lcom/ctc/wstx/shaded/msv_core/grammar/util/NameClassCollisionChecker;

    return-void
.end method


# virtual methods
.method public add(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassAndExpression;)V
    .registers 6

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->check(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassAndExpression;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->exps:[Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassAndExpression;

    array-length v1, v0

    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->expsLen:I

    if-ne v1, v2, :cond_14

    mul-int/lit8 v1, v2, 0x2

    new-array v1, v1, [Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassAndExpression;

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->exps:[Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassAndExpression;

    :cond_14
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->exps:[Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassAndExpression;

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->expsLen:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->expsLen:I

    aput-object p1, v0, v1

    return-void
.end method

.method public abstract check(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassAndExpression;)V
.end method

.method public check(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassAndExpression;Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassAndExpression;)V
    .registers 8

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->checker:Lcom/ctc/wstx/shaded/msv_core/grammar/util/NameClassCollisionChecker;

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassAndExpression;->getNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v1

    invoke-interface {p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassAndExpression;->getNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/NameClassComparator;->check(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Z

    move-result v0

    if-eqz v0, :cond_61

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassAndExpression;->getNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v0

    invoke-interface {p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassAndExpression;->getNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->intersection(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$700(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    move-result-object v1

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$700(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    move-result-object v2

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v3}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$200(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object v2

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v3}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$700(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    move-result-object v3

    invoke-virtual {v3, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object p1

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v3}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$700(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    move-result-object v3

    invoke-virtual {v3, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object p2

    const/4 v3, 0x3

    new-array v3, v3, [Lorg/xml/sax/Locator;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    const/4 v2, 0x1

    aput-object p1, v3, v2

    const/4 p1, 0x2

    aput-object p2, v3, p1

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->getErrorMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    new-array v0, v2, [Ljava/lang/Object;

    aput-object p2, v0, v4

    invoke-virtual {v1, v3, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError([Lorg/xml/sax/Locator;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_61
    return-void
.end method

.method public endLeftBranch(I)V
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->areas:[I

    array-length v1, v0

    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->areaLen:I

    if-ne v1, v2, :cond_11

    mul-int/lit8 v1, v2, 0x2

    new-array v1, v1, [I

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->areas:[I

    :cond_11
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->areas:[I

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->areaLen:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->areaLen:I

    aput p1, v0, v1

    add-int/lit8 v1, v1, 0x2

    iput v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->areaLen:I

    iget p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->expsLen:I

    aput p1, v0, v2

    return-void
.end method

.method public endRightBranch()V
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->areaLen:I

    add-int/lit8 v0, v0, -0x2

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->areaLen:I

    return-void
.end method

.method public abstract getErrorMessage()Ljava/lang/String;
.end method

.method public start()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DuplicateNameChecker;->expsLen:I

    return v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.ListChecker (com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker$ListChecker)
.class Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$ListChecker;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ListChecker"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;


# direct methods
.method private constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V
    .registers 3

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$ListChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$DefaultChecker;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$1;)V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$ListChecker;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V

    return-void
.end method


# virtual methods
.method public onAnyString()V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$ListChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const/4 v1, 0x0

    const-string v2, "RELAXNGReader.TextInList"

    invoke-static {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$900(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    return-void
.end method

.method public onAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$ListChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const-string v1, "RELAXNGReader.AttributeInList"

    invoke-static {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$900(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    return-void
.end method

.method public onElement(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$ListChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const-string v1, "RELAXNGReader.ElementInList"

    invoke-static {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$900(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    return-void
.end method

.method public onList(Lcom/ctc/wstx/shaded/msv_core/grammar/ListExp;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$ListChecker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    const-string v1, "RELAXNGReader.ListInList"

    invoke-static {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$900(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker.NameClassWalker (com.ctc.wstx.shaded.msv_core.reader.trex.ng.RestrictionChecker$NameClassWalker)
.class Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$NameClassWalker;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "NameClassWalker"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$NameClassWalker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnyName(Lcom/ctc/wstx/shaded/msv_core/grammar/AnyNameClass;)Ljava/lang/Object;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public onChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;->nc1:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;)Ljava/lang/Object;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;->nc2:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;)Ljava/lang/Object;

    const/4 p1, 0x0

    return-object p1
.end method

.method public onDifference(Lcom/ctc/wstx/shaded/msv_core/grammar/DifferenceNameClass;)Ljava/lang/Object;
    .registers 4

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/DifferenceNameClass;->nc1:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;)Ljava/lang/Object;

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/DifferenceNameClass;->nc1:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    instance-of v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/AnyNameClass;

    if-eqz v1, :cond_17

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/DifferenceNameClass;->nc2:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$NameClassWalker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$1700(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;)Ljava/lang/Object;

    goto :goto_26

    :cond_17
    instance-of v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;

    if-eqz v0, :cond_28

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/DifferenceNameClass;->nc2:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker$NameClassWalker;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->access$1800(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;)Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;)Ljava/lang/Object;

    :goto_26
    const/4 p1, 0x0

    return-object p1

    :cond_28
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public onNot(Lcom/ctc/wstx/shaded/msv_core/grammar/NotNameClass;)Ljava/lang/Object;
    .registers 2

    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public onNsName(Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;)Ljava/lang/Object;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public onSimple(Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;)Ljava/lang/Object;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method
