###### Class com.ctc.wstx.shaded.msv_core.reader.trex.NameClassNsNameState (com.ctc.wstx.shaded.msv_core.reader.trex.NameClassNsNameState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassNsNameState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassWithoutChildState;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassWithoutChildState;-><init>()V

    return-void
.end method


# virtual methods
.method public makeNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassState;->getPropagatedNamespace()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;-><init>(Ljava/lang/String;)V

    return-object v0
.end method
