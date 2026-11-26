###### Class com.ctc.wstx.shaded.msv_core.reader.trex.NameClassNotState (com.ctc.wstx.shaded.msv_core.reader.trex.NameClassNotState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassNotState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassWithChildState;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassWithChildState;-><init>()V

    return-void
.end method


# virtual methods
.method public castNameClass(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;
    .registers 4

    if-eqz p1, :cond_a

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const-string v0, "TREXGrammarReader.MoreThanOneNameClass"

    invoke-virtual {p2, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;)V

    return-object p1

    :cond_a
    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/grammar/NotNameClass;

    invoke-direct {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/NotNameClass;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V

    return-object p1
.end method
