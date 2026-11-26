###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.ValueState (com.ctc.wstx.shaded.msv_core.reader.trex.ng.ValueState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/ValueState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionWithoutChildState;


# instance fields
.field protected final text:Ljava/lang/StringBuffer;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionWithoutChildState;-><init>()V

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/ValueState;->text:Ljava/lang/StringBuffer;

    return-void
.end method


# virtual methods
.method public characters([CII)V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/ValueState;->text:Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/lang/StringBuffer;->append([CII)Ljava/lang/StringBuffer;

    return-void
.end method

.method public ignorableWhitespace([CII)V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/ValueState;->text:Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/lang/StringBuffer;->append([CII)Ljava/lang/StringBuffer;

    return-void
.end method

.method public makeExpression()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 7

    const-string v0, "token"

    const-string v1, ""

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v2, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v4, "type"

    invoke-virtual {v3, v4}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getCollapsedAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_2a

    :try_start_12
    invoke-virtual {v2, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->resolveDataTypeLibrary(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;

    move-result-object v4

    invoke-interface {v4, v0}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;->createDatatype(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    move-result-object v4

    new-instance v5, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    invoke-direct {v5, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1f
    .catch Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException; {:try_start_12 .. :try_end_1f} :catch_20

    goto :goto_35

    :catch_20
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    new-instance v0, Ljava/lang/InternalError;

    invoke-direct {v0}, Ljava/lang/InternalError;-><init>()V

    throw v0

    :cond_2a
    invoke-virtual {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->resolveDataType(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    move-result-object v4

    new-instance v5, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    iget-object v0, v2, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->datatypeLibURI:Ljava/lang/String;

    invoke-direct {v5, v0, v3}, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :goto_35
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/ValueState;->text:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v4, v0, v2}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;->createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_53

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/ValueState;->text:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RELAXNGReader.BadDataValue"

    invoke-virtual {v2, v1, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object v0

    :cond_53
    iget-object v1, v2, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {v1, v4, v5, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createValue(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;Lcom/ctc/wstx/shaded/msv_core/util/StringPair;Ljava/lang/Object;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    return-object v0
.end method
