###### Class com.ctc.wstx.dtd.DFAState (com.ctc.wstx.dtd.DFAState)
.class public final Lcom/ctc/wstx/dtd/DFAState;
.super Ljava/lang/Object;


# instance fields
.field final mAccepting:Z

.field final mIndex:I

.field mNext:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lcom/ctc/wstx/util/PrefixedName;",
            "Lcom/ctc/wstx/dtd/DFAState;",
            ">;"
        }
    .end annotation
.end field

.field mTokenSet:Ljava/util/BitSet;


# direct methods
.method public constructor <init>(ILjava/util/BitSet;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/dtd/DFAState;->mNext:Ljava/util/HashMap;

    iput p1, p0, Lcom/ctc/wstx/dtd/DFAState;->mIndex:I

    const/4 p1, 0x0

    invoke-virtual {p2, p1}, Ljava/util/BitSet;->get(I)Z

    move-result p1

    iput-boolean p1, p0, Lcom/ctc/wstx/dtd/DFAState;->mAccepting:Z

    iput-object p2, p0, Lcom/ctc/wstx/dtd/DFAState;->mTokenSet:Ljava/util/BitSet;

    return-void
.end method

.method public static constructDFA(Lcom/ctc/wstx/dtd/ContentSpec;)Lcom/ctc/wstx/dtd/DFAState;
    .registers 8

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/ContentSpec;->rewrite()Lcom/ctc/wstx/dtd/ModelNode;

    move-result-object p0

    invoke-static {}, Lcom/ctc/wstx/dtd/TokenModel;->getNullToken()Lcom/ctc/wstx/dtd/TokenModel;

    move-result-object v0

    new-instance v1, Lcom/ctc/wstx/dtd/ConcatModel;

    invoke-direct {v1, p0, v0}, Lcom/ctc/wstx/dtd/ConcatModel;-><init>(Lcom/ctc/wstx/dtd/ModelNode;Lcom/ctc/wstx/dtd/ModelNode;)V

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1, p0}, Lcom/ctc/wstx/dtd/ConcatModel;->indexTokens(Ljava/util/List;)V

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v2, v0, [Ljava/util/BitSet;

    new-array v3, v0, [Lcom/ctc/wstx/util/PrefixedName;

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_22
    if-ge v5, v0, :cond_3a

    new-instance v6, Ljava/util/BitSet;

    invoke-direct {v6, v0}, Ljava/util/BitSet;-><init>(I)V

    aput-object v6, v2, v5

    invoke-virtual {p0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/ctc/wstx/dtd/TokenModel;

    invoke-virtual {v6}, Lcom/ctc/wstx/dtd/TokenModel;->getName()Lcom/ctc/wstx/util/PrefixedName;

    move-result-object v6

    aput-object v6, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_22

    :cond_3a
    invoke-virtual {v1, v2}, Lcom/ctc/wstx/dtd/ConcatModel;->calcFollowPos([Ljava/util/BitSet;)V

    new-instance p0, Ljava/util/BitSet;

    invoke-direct {p0, v0}, Ljava/util/BitSet;-><init>(I)V

    invoke-virtual {v1, p0}, Lcom/ctc/wstx/dtd/ConcatModel;->addFirstPos(Ljava/util/BitSet;)V

    new-instance v0, Lcom/ctc/wstx/dtd/DFAState;

    invoke-direct {v0, v4, p0}, Lcom/ctc/wstx/dtd/DFAState;-><init>(ILjava/util/BitSet;)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {v5, p0, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_5a
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-ge v4, p0, :cond_6d

    add-int/lit8 p0, v4, 0x1

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/ctc/wstx/dtd/DFAState;

    invoke-virtual {v4, v3, v2, v1, v5}, Lcom/ctc/wstx/dtd/DFAState;->calcNext([Lcom/ctc/wstx/util/PrefixedName;[Ljava/util/BitSet;Ljava/util/List;Ljava/util/Map;)V

    move v4, p0

    goto :goto_5a

    :cond_6d
    return-object v0
.end method


# virtual methods
.method public calcNext([Lcom/ctc/wstx/util/PrefixedName;[Ljava/util/BitSet;Ljava/util/List;Ljava/util/Map;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lcom/ctc/wstx/util/PrefixedName;",
            "[",
            "Ljava/util/BitSet;",
            "Ljava/util/List<",
            "Lcom/ctc/wstx/dtd/DFAState;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/util/BitSet;",
            "Lcom/ctc/wstx/dtd/DFAState;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DFAState;->mTokenSet:Ljava/util/BitSet;

    invoke-virtual {v0}, Ljava/util/BitSet;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/BitSet;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/ctc/wstx/dtd/DFAState;->mTokenSet:Ljava/util/BitSet;

    const/4 v1, -0x1

    :goto_c
    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v1

    if-ltz v1, :cond_54

    aget-object v2, p1, v1

    if-nez v2, :cond_19

    goto :goto_c

    :cond_19
    aget-object v3, p2, v1

    invoke-virtual {v3}, Ljava/util/BitSet;->clone()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/BitSet;

    move v4, v1

    :cond_22
    :goto_22
    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v0, v4}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v4

    if-lez v4, :cond_37

    aget-object v5, p1, v4

    if-ne v5, v2, :cond_22

    invoke-virtual {v0, v4}, Ljava/util/BitSet;->clear(I)V

    aget-object v5, p2, v4

    invoke-virtual {v3, v5}, Ljava/util/BitSet;->or(Ljava/util/BitSet;)V

    goto :goto_22

    :cond_37
    invoke-interface {p4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/ctc/wstx/dtd/DFAState;

    if-nez v4, :cond_4e

    new-instance v4, Lcom/ctc/wstx/dtd/DFAState;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v5

    invoke-direct {v4, v5, v3}, Lcom/ctc/wstx/dtd/DFAState;-><init>(ILjava/util/BitSet;)V

    invoke-interface {p3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {p4, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4e
    iget-object v3, p0, Lcom/ctc/wstx/dtd/DFAState;->mNext:Ljava/util/HashMap;

    invoke-virtual {v3, v2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_c

    :cond_54
    return-void
.end method

.method public findNext(Lcom/ctc/wstx/util/PrefixedName;)Lcom/ctc/wstx/dtd/DFAState;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DFAState;->mNext:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/dtd/DFAState;

    return-object p1
.end method

.method public getIndex()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/dtd/DFAState;->mIndex:I

    return v0
.end method

.method public getNextNames()Ljava/util/TreeSet;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/TreeSet<",
            "Lcom/ctc/wstx/util/PrefixedName;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    iget-object v1, p0, Lcom/ctc/wstx/dtd/DFAState;->mNext:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ctc/wstx/util/PrefixedName;

    invoke-virtual {v0, v2}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    goto :goto_f

    :cond_1f
    return-object v0
.end method

.method public isAcceptingState()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/dtd/DFAState;->mAccepting:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "State #"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/ctc/wstx/dtd/DFAState;->mIndex:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ":\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "  Accepting: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/ctc/wstx/dtd/DFAState;->mAccepting:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n  Next states:\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ctc/wstx/dtd/DFAState;->mNext:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " -> "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ctc/wstx/dtd/DFAState;

    invoke-virtual {v2}, Lcom/ctc/wstx/dtd/DFAState;->getIndex()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3f

    :cond_6a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
