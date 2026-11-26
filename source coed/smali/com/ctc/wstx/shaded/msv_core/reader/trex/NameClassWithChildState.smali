###### Class com.ctc.wstx.shaded.msv_core.reader.trex.NameClassWithChildState (com.ctc.wstx.shaded.msv_core.reader.trex.NameClassWithChildState)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassWithChildState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassState;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassOwner;


# instance fields
.field protected allowNullChild:Z

.field protected nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassState;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassWithChildState;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassWithChildState;->allowNullChild:Z

    return-void
.end method


# virtual methods
.method public annealNameClass(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;
    .registers 2

    return-object p1
.end method

.method public abstract castNameClass(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;
.end method

.method public createChildState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;

    invoke-virtual {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->createNameClassChildState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1
.end method

.method public final makeNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassWithChildState;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    if-nez v0, :cond_13

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassWithChildState;->allowNullChild:Z

    if-nez v0, :cond_13

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const-string v1, "TREXGrammarReader.MissingChildNameClass"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;)V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->ALL:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassWithChildState;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    :cond_13
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassWithChildState;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassWithChildState;->annealNameClass(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v0

    return-object v0
.end method

.method public final onEndChild(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassWithChildState;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassWithChildState;->castNameClass(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassWithChildState;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    return-void
.end method
