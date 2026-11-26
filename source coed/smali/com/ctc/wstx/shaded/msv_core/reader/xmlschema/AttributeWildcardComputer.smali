###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.AttributeWildcardComputer (com.ctc.wstx.shaded.msv_core.reader.xmlschema.AttributeWildcardComputer)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;


# instance fields
.field private final reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

.field private final unprocessedElementExps:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;",
            ">;"
        }
    .end annotation
.end field

.field private final visitedExps:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;",
            ">;"
        }
    .end annotation
.end field

.field private wildcards:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;)V
    .registers 3

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;-><init>()V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;->visitedExps:Ljava/util/Set;

    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;->unprocessedElementExps:Ljava/util/Stack;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;->wildcards:Ljava/util/Set;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    return-void
.end method

.method public static synthetic access$000(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;)Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;
    .registers 1

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    return-object p0
.end method

.method private calcCompleteWildcard(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;Ljava/util/Set;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;",
            "Ljava/util/Set<",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;",
            ">;)",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;"
        }
    .end annotation

    invoke-interface {p2}, Ljava/util/Set;->size()I

    move-result v0

    new-array v0, v0, [Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;

    invoke-interface {p2, v0}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;

    array-length v0, p2

    if-nez v0, :cond_10

    return-object p1

    :cond_10
    const/4 v0, 0x0

    aget-object v1, p2, v0

    invoke-virtual {v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;->getName()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v1

    const/4 v2, 0x1

    :goto_18
    array-length v3, p2

    if-ge v2, v3, :cond_28

    aget-object v3, p2, v2

    invoke-virtual {v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;->getName()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->intersection(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v1

    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    :cond_28
    if-eqz p1, :cond_3c

    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;->getName()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->intersection(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v0

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;->getProcessMode()I

    move-result p1

    invoke-direct {p2, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;I)V

    return-object p2

    :cond_3c
    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;

    aget-object p2, p2, v0

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;->getProcessMode()I

    move-result p2

    invoke-direct {p1, v1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;I)V

    return-object p1
.end method

.method private calcComplexTypeWildcard(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;
    .registers 5

    if-eqz p2, :cond_1b

    if-nez p1, :cond_5

    return-object p2

    :cond_5
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;->getName()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v1

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;->getName()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object p2

    invoke-static {v1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->union(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object p2

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;->getProcessMode()I

    move-result p1

    invoke-direct {v0, p2, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;I)V

    return-object v0

    :cond_1b
    return-object p1
.end method

.method private compute(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V
    .registers 2

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    :goto_3
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;->unprocessedElementExps:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_19

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;->unprocessedElementExps:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    goto :goto_3

    :cond_19
    return-void
.end method

.method public static compute(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;)V

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;->compute(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    return-void
.end method

.method private propagateAttributes(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;)V
    .registers 5

    iget v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->derivationMethod:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2c

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->complexBaseType:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    if-nez v0, :cond_a

    goto :goto_2c

    :cond_a
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->complexUrType:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    if-ne v0, v1, :cond_11

    goto :goto_2c

    :cond_11
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->body:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer$1;

    invoke-direct {v2, p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer$1;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;Ljava/util/Set;)V

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->complexBaseType:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->body:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer$2;

    invoke-direct {v2, p0, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer$2;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;Ljava/util/Set;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;)V

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    :cond_2c
    :goto_2c
    return-void
.end method


# virtual methods
.method public onElement(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;->visitedExps:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;->unprocessedElementExps:Ljava/util/Stack;

    invoke-virtual {v0, p1}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public onRef(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)V
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;->visitedExps:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7a

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeGroupExp;

    if-eqz v0, :cond_2a

    move-object v0, p1

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeGroupExp;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;->wildcards:Ljava/util/Set;

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    iput-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;->wildcards:Ljava/util/Set;

    iget-object v2, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v2, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeGroupExp;->wildcard:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;->wildcards:Ljava/util/Set;

    invoke-direct {p0, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;->calcCompleteWildcard(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;Ljava/util/Set;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;

    move-result-object v2

    iput-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeGroupExp;->wildcard:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;->wildcards:Ljava/util/Set;

    goto :goto_7a

    :cond_2a
    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    if-eqz v0, :cond_77

    move-object v0, p1

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;->wildcards:Ljava/util/Set;

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    iput-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;->wildcards:Ljava/util/Set;

    iget-object v2, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v2, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->wildcard:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;->wildcards:Ljava/util/Set;

    invoke-direct {p0, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;->calcCompleteWildcard(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;Ljava/util/Set;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;

    move-result-object v2

    iput-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->wildcard:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->complexBaseType:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    if-eqz v2, :cond_64

    invoke-virtual {v2, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    iget v2, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->derivationMethod:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_61

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->wildcard:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;

    iget-object v3, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->complexBaseType:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->wildcard:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;

    invoke-direct {p0, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;->calcComplexTypeWildcard(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;

    move-result-object v2

    iput-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->wildcard:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;

    :cond_61
    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;->propagateAttributes(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;)V

    :cond_64
    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->wildcard:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;

    if-eqz v2, :cond_74

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->attWildcard:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

    invoke-virtual {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;->createExpression(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v2

    iput-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    :cond_74
    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;->wildcards:Ljava/util/Set;

    goto :goto_7a

    :cond_77
    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;->onRef(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)V

    :cond_7a
    :goto_7a
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;->wildcards:Ljava/util/Set;

    if-eqz v0, :cond_8f

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttWildcardExp;

    if-eqz v0, :cond_8f

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttWildcardExp;

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttWildcardExp;->getAttributeWildcard()Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeWildcard;

    move-result-object p1

    if-eqz p1, :cond_8f

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;->wildcards:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_8f
    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.AttributeWildcardComputer.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.reader.xmlschema.AttributeWildcardComputer$1)
.class Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer$1;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;

.field final synthetic val$explicitAtts:Ljava/util/Set;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;Ljava/util/Set;)V
    .registers 3

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer$1;->val$explicitAtts:Ljava/util/Set;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;-><init>()V

    return-void
.end method


# virtual methods
.method public onAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)V
    .registers 4

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    instance-of v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    if-eqz v1, :cond_12

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer$1;->val$explicitAtts:Ljava/util/Set;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;->toStringPair()Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void

    :cond_12
    new-instance v0, Ljava/lang/RuntimeException;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public onElement(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V
    .registers 2

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.AttributeWildcardComputer.AnonymousClass2 (com.ctc.wstx.shaded.msv_core.reader.xmlschema.AttributeWildcardComputer$2)
.class Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer$2;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field private isOptional:Z

.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;

.field final synthetic val$cexp:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

.field final synthetic val$explicitAtts:Ljava/util/Set;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;Ljava/util/Set;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;)V
    .registers 4

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer$2;->val$explicitAtts:Ljava/util/Set;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer$2;->val$cexp:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;-><init>()V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer$2;->isOptional:Z

    return-void
.end method


# virtual methods
.method public onAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)V
    .registers 6

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    instance-of v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    if-eqz v1, :cond_3d

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer$2;->val$explicitAtts:Ljava/util/Set;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;->toStringPair()Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3c

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer$2;->val$cexp:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->body:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;->access$000(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;)Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    move-result-object v1

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer$2;->val$cexp:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;->body:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-boolean v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer$2;->isOptional:Z

    if-eqz v3, :cond_36

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;

    invoke-static {v3}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;->access$000(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer;)Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    move-result-object v3

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {v3, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createOptional(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    :cond_36
    invoke-virtual {v1, v2, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iput-object p1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    :cond_3c
    return-void

    :cond_3d
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public onChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceExp;)V
    .registers 4

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer$2;->isOptional:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer$2;->isOptional:Z

    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;->onChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceExp;)V

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/AttributeWildcardComputer$2;->isOptional:Z

    return-void
.end method

.method public onElement(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V
    .registers 2

    return-void
.end method
