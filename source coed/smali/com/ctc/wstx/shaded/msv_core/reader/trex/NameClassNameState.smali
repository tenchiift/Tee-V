###### Class com.ctc.wstx.shaded.msv_core.reader.trex.NameClassNameState (com.ctc.wstx.shaded.msv_core.reader.trex.NameClassNameState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassNameState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassWithoutChildState;


# instance fields
.field protected final text:Ljava/lang/StringBuffer;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassWithoutChildState;-><init>()V

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassNameState;->text:Ljava/lang/StringBuffer;

    return-void
.end method


# virtual methods
.method public characters([CII)V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassNameState;->text:Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/lang/StringBuffer;->append([CII)Ljava/lang/StringBuffer;

    return-void
.end method

.method public ignorableWhitespace([CII)V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassNameState;->text:Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/lang/StringBuffer;->append([CII)Ljava/lang/StringBuffer;

    return-void
.end method

.method public makeNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;
    .registers 5

    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassNameState;->text:Ljava/lang/StringBuffer;

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/StringBuffer;)V

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;->collapse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_1d

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassState;->getPropagatedNamespace()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_1d
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->splitQName(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    const/4 v2, 0x0

    aget-object v2, v0, v2

    const/4 v3, 0x1

    aget-object v0, v0, v3

    invoke-direct {v1, v2, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method
