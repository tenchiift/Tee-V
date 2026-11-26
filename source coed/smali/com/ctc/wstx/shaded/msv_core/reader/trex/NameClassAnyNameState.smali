###### Class com.ctc.wstx.shaded.msv_core.reader.trex.NameClassAnyNameState (com.ctc.wstx.shaded.msv_core.reader.trex.NameClassAnyNameState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassAnyNameState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassWithoutChildState;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassWithoutChildState;-><init>()V

    return-void
.end method


# virtual methods
.method public makeNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->ALL:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    return-object v0
.end method
