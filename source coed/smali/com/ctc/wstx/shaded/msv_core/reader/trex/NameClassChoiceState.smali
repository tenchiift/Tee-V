###### Class com.ctc.wstx.shaded.msv_core.reader.trex.NameClassChoiceState (com.ctc.wstx.shaded.msv_core.reader.trex.NameClassChoiceState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassChoiceState;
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

    if-nez p1, :cond_3

    return-object p2

    :cond_3
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;

    invoke-direct {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V

    return-object v0
.end method
