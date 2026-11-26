###### Class com.ctc.wstx.shaded.msv_core.reader.trex.classic.DataState (com.ctc.wstx.shaded.msv_core.reader.trex.classic.DataState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/DataState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionWithoutChildState;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionWithoutChildState;-><init>()V

    return-void
.end method


# virtual methods
.method public makeExpression()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v1, "type"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_18

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->qName:Ljava/lang/String;

    const-string v3, "GrammarReader.MissingAttribute"

    invoke-virtual {v0, v3, v2, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->anyString:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object v0

    :cond_18
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    iget-object v2, v1, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader;

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader;->resolveDatatype(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    move-result-object v1

    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    const-string v4, ""

    invoke-direct {v3, v4, v0}, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v1, v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createData(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;Lcom/ctc/wstx/shaded/msv_core/util/StringPair;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    return-object v0
.end method
