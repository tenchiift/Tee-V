###### Class com.ctc.wstx.shaded.msv_core.reader.relax.ElementRefState (com.ctc.wstx.shaded.msv_core.reader.relax.ElementRefState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/relax/ElementRefState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/relax/LabelRefState;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/LabelRefState;-><init>()V

    return-void
.end method


# virtual methods
.method public final resolve(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader;->resolveElementRef(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method
