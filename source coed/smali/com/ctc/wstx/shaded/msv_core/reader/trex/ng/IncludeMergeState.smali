###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.IncludeMergeState (com.ctc.wstx.shaded.msv_core.reader.trex.ng.IncludeMergeState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/IncludeMergeState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/IncludeMergeState;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionOwner;


# instance fields
.field private final redefinedPatterns:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/IncludeMergeState;-><init>()V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/IncludeMergeState;->redefinedPatterns:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public createChildState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v2, "define"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->getStateFactory()Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$StateFactory;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$StateFactory;->redefine(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_17
    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v2, "start"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->getStateFactory()Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$StateFactory;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$StateFactory;->redefineStart(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_2a
    const/4 p1, 0x0

    return-object p1
.end method

.method public endSelf()V
    .registers 8

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/IncludeMergeState;->redefinedPatterns:Ljava/util/Set;

    const/4 v2, 0x0

    new-array v3, v2, [Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    invoke-interface {v1, v3}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    array-length v3, v1

    new-array v3, v3, [Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;

    const/4 v4, 0x0

    :goto_13
    array-length v5, v1

    if-ge v4, v5, :cond_32

    aget-object v5, v1, v4

    invoke-virtual {v0, v5}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->getRefExpParseInfo(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;

    move-result-object v5

    new-instance v6, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;

    invoke-direct {v6}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;-><init>()V

    aput-object v6, v3, v4

    invoke-virtual {v6, v5}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;->set(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;)V

    iput-boolean v2, v5, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;->haveHead:Z

    const/4 v6, 0x0

    iput-object v6, v5, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;->combineMethod:Ljava/lang/String;

    sget-object v6, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;->originalNotFoundYet:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo$RedefinitionStatus;

    iput-object v6, v5, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;->redefinition:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo$RedefinitionStatus;

    add-int/lit8 v4, v4, 0x1

    goto :goto_13

    :cond_32
    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/IncludeMergeState;->endSelf()V

    :goto_35
    array-length v4, v1

    if-ge v2, v4, :cond_5b

    aget-object v4, v1, v2

    invoke-virtual {v0, v4}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->getRefExpParseInfo(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;

    move-result-object v4

    iget-object v4, v4, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;->redefinition:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo$RedefinitionStatus;

    sget-object v5, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;->originalNotFoundYet:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo$RedefinitionStatus;

    if-ne v4, v5, :cond_4d

    aget-object v4, v1, v2

    iget-object v4, v4, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    const-string v5, "RELAXNGReader.RedefiningUndefined"

    invoke-virtual {v0, v5, v4}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_4d
    aget-object v4, v1, v2

    invoke-virtual {v0, v4}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->getRefExpParseInfo(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;

    move-result-object v4

    aget-object v5, v3, v2

    invoke-virtual {v4, v5}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;->set(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_35

    :cond_5b
    return-void
.end method

.method public onEndChild(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V
    .registers 3

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/IncludeMergeState;->redefinedPatterns:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method
