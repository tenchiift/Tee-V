###### Class com.ctc.wstx.shaded.msv_core.reader.relax.core.TagState (com.ctc.wstx.shaded.msv_core.reader.relax.core.TagState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/TagState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ClauseState;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ClauseState;-><init>()V

    return-void
.end method


# virtual methods
.method public endSelf()V
    .registers 9

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;->endSelf()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v1, "name"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v3, "role"

    invoke-virtual {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_16

    move-object v2, v0

    :cond_16
    if-nez v0, :cond_22

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const-string v2, "GrammarReader.MissingAttribute"

    const-string v3, "tag"

    invoke-virtual {v0, v2, v3, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_22
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ClauseState;->getReader()Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;

    move-result-object v1

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->tags:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$TagContainer;

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$TagContainer;->getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;

    move-result-object v1

    iget-object v3, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    if-eqz v3, :cond_50

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ClauseState;->getReader()Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;

    move-result-object v4

    invoke-virtual {v4, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object v4

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->location:Lorg/xml/sax/Locator;

    const/4 v6, 0x2

    new-array v6, v6, [Lorg/xml/sax/Locator;

    const/4 v7, 0x0

    aput-object v4, v6, v7

    const/4 v4, 0x1

    aput-object v5, v6, v4

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v2, v4, v7

    const-string v2, "RELAXReader.MultipleTagDeclarations"

    invoke-virtual {v3, v6, v2, v4}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError([Lorg/xml/sax/Locator;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_50
    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ClauseState;->getReader()Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;

    move-result-object v3

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->targetNamespace:Ljava/lang/String;

    invoke-direct {v2, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v2, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ClauseState;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object v0, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ClauseState;->getReader()Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->setDeclaredLocationOf(Ljava/lang/Object;)V

    return-void
.end method
