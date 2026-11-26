###### Class com.ctc.wstx.shaded.msv_core.reader.trex.IncludePatternState (com.ctc.wstx.shaded.msv_core.reader.trex.IncludePatternState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/IncludePatternState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionWithoutChildState;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionOwner;


# instance fields
.field protected included:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionWithoutChildState;-><init>()V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/IncludePatternState;->included:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method


# virtual methods
.method public makeExpression()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v1, "href"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_18

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v3, "GrammarReader.MissingAttribute"

    invoke-virtual {v0, v3, v2, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object v0

    :cond_18
    :try_start_18
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/reader/trex/RootIncludedPatternState;

    invoke-direct {v2, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/RootIncludedPatternState;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/IncludePatternState;)V

    invoke-virtual {v1, p0, v0, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->switchSource(Lcom/ctc/wstx/shaded/msv_core/reader/State;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/State;)V
    :try_end_22
    .catch Lcom/ctc/wstx/shaded/msv_core/reader/AbortException; {:try_start_18 .. :try_end_22} :catch_22

    :catch_22
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/IncludePatternState;->included:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object v0
.end method

.method public onEndChild(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/IncludePatternState;->included:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method
