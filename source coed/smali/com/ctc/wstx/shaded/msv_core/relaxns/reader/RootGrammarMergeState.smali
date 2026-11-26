###### Class com.ctc.wstx.shaded.msv_core.relaxns.reader.RootGrammarMergeState (com.ctc.wstx.shaded.msv_core.relaxns.reader.RootGrammarMergeState)
.class Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RootGrammarMergeState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;-><init>()V

    return-void
.end method


# virtual methods
.method public createChildState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v0, "grammar"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_10

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/GrammarState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/GrammarState;-><init>()V

    return-object p1

    :cond_10
    const/4 p1, 0x0

    return-object p1
.end method
