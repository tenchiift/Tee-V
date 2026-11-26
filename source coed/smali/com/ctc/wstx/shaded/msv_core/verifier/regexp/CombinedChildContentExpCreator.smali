###### Class com.ctc.wstx.shaded.msv_core.verifier.regexp.CombinedChildContentExpCreator (com.ctc.wstx.shaded.msv_core.verifier.regexp.CombinedChildContentExpCreator)
.class public Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;


# instance fields
.field private checkTagName:Z

.field private content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

.field private continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

.field private foundConcur:Z

.field private numElements:I

.field protected final pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

.field private result:[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

.field private tagInfo:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->result:[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    return-void
.end method


# virtual methods
.method public final continueGet(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Z)Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator$ExpressionPair;
    .registers 5

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->foundConcur:Z

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->tagInfo:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    iput-boolean p3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->checkTagName:Z

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    iget p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->numElements:I

    const/4 p2, 0x1

    if-eq p1, p2, :cond_12

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    :cond_12
    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator$ExpressionPair;

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-direct {p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator$ExpressionPair;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    return-object p1
.end method

.method public get(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator$ExpressionPair;
    .registers 9

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->verifierTag:Ljava/lang/Object;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_33

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/OptimizationTag;

    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    iget-object v4, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->namespaceURI:Ljava/lang/String;

    iget-object v5, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    invoke-direct {v3, v4, v5}, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/OptimizationTag;->transitions:Ljava/util/Map;

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/OptimizationTag$OwnerAndCont;

    if-eqz v0, :cond_34

    iput v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->numElements:I

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->result:[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    iget-object p2, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/OptimizationTag$OwnerAndCont;->owner:Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    aput-object p2, p1, v1

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator$ExpressionPair;

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {p2, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->getExpandedExp(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p2

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/OptimizationTag$OwnerAndCont;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-direct {p1, p2, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator$ExpressionPair;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    return-object p1

    :cond_33
    const/4 v3, 0x0

    :cond_34
    invoke-virtual {p0, p1, p2, v2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->get(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Z)Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator$ExpressionPair;

    move-result-object v0

    iget v4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->numElements:I

    if-ne v4, v2, :cond_64

    iget-object v2, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->verifierTag:Ljava/lang/Object;

    check-cast v2, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/OptimizationTag;

    if-nez v2, :cond_49

    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/OptimizationTag;

    invoke-direct {v2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/OptimizationTag;-><init>()V

    iput-object v2, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->verifierTag:Ljava/lang/Object;

    :cond_49
    if-nez v3, :cond_54

    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    iget-object p1, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->namespaceURI:Ljava/lang/String;

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    invoke-direct {v3, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :cond_54
    iget-object p1, v2, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/OptimizationTag;->transitions:Ljava/util/Map;

    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/OptimizationTag$OwnerAndCont;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->result:[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    aget-object v1, v2, v1

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator$ExpressionPair;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-direct {p2, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/OptimizationTag$OwnerAndCont;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    invoke-interface {p1, v3, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_64
    return-object v0
.end method

.method public get(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Z)Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator$ExpressionPair;
    .registers 8

    sget-boolean v0, Lcom/ctc/wstx/shaded/msv_core/driver/textui/Debug;->debug:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_11

    const/4 v0, 0x0

    :goto_6
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->result:[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    array-length v3, v2

    if-ge v0, v3, :cond_11

    const/4 v3, 0x0

    aput-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_11
    iput v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->numElements:I

    invoke-virtual {p0, p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continueGet(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Z)Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator$ExpressionPair;

    move-result-object p1

    return-object p1
.end method

.method public final getMatchedElements()[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->result:[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    return-object v0
.end method

.method public final isComplex()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->foundConcur:Z

    return v0
.end method

.method public final numMatchedElements()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->numElements:I

    return v0
.end method

.method public onAnyString()V
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method

.method public onAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)V
    .registers 2

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method

.method public onChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceExp;)V
    .registers 5

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, v2, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method

.method public onConcur(Lcom/ctc/wstx/shaded/msv_core/grammar/ConcurExp;)V
    .registers 5

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->foundConcur:Z

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, v2, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createConcur(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createConcur(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method

.method public onData(Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;)V
    .registers 2

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method

.method public onElement(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V
    .registers 6

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->checkTagName:Z

    if-eqz v0, :cond_1b

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->getNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->tagInfo:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    iget-object v2, v1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->namespaceURI:Ljava/lang/String;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->accepts(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1b

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void

    :cond_1b
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_1d
    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->numElements:I

    if-ge v1, v2, :cond_39

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->result:[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    aget-object v2, v2, v1

    if-ne v2, p1, :cond_36

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->getExpandedExp(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void

    :cond_36
    add-int/lit8 v1, v1, 0x1

    goto :goto_1d

    :cond_39
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->result:[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    array-length v3, v1

    if-ne v2, v3, :cond_49

    array-length v2, v1

    mul-int/lit8 v2, v2, 0x2

    new-array v2, v2, [Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    array-length v3, v1

    invoke-static {v1, v0, v2, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->result:[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    :cond_49
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->result:[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->numElements:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->numElements:I

    aput-object p1, v0, v1

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->getExpandedExp(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method

.method public onEpsilon()V
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method

.method public onInterleave(Lcom/ctc/wstx/shaded/msv_core/grammar/InterleaveExp;)V
    .registers 6

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne v0, v1, :cond_1d

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createInterleave(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void

    :cond_1d
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v3, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v3, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne v3, v1, :cond_35

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0, v2, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createInterleave(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void

    :cond_35
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {v1, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0, v2, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createInterleave(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method

.method public onList(Lcom/ctc/wstx/shaded/msv_core/grammar/ListExp;)V
    .registers 2

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method

.method public onMixed(Lcom/ctc/wstx/shaded/msv_core/grammar/MixedExp;)V
    .registers 3

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createMixed(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method

.method public onNullSet()V
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method

.method public onOneOrMore(Lcom/ctc/wstx/shaded/msv_core/grammar/OneOrMoreExp;)V
    .registers 4

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createZeroOrMore(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method

.method public onOther(Lcom/ctc/wstx/shaded/msv_core/grammar/OtherExp;)V
    .registers 2

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/OtherExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    return-void
.end method

.method public onRef(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)V
    .registers 2

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    return-void
.end method

.method public onSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/SequenceExp;)V
    .registers 5

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v2, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->isEpsilonReducible()Z

    move-result v0

    if-nez v0, :cond_1a

    goto :goto_30

    :cond_1a
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    sget-object v2, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne p1, v2, :cond_2e

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void

    :cond_2e
    if-ne v0, v2, :cond_31

    :goto_30
    return-void

    :cond_31
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {v2, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method

.method public onValue(Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;)V
    .registers 2

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator;->content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.verifier.regexp.CombinedChildContentExpCreator.ExpressionPair (com.ctc.wstx.shaded.msv_core.verifier.regexp.CombinedChildContentExpCreator$ExpressionPair)
.class public Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator$ExpressionPair;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ExpressionPair"
.end annotation


# instance fields
.field public final content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

.field public final continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator$ExpressionPair;->content:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/CombinedChildContentExpCreator$ExpressionPair;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method
