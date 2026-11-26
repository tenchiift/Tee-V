###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.NGNameState (com.ctc.wstx.shaded.msv_core.reader.trex.ng.NGNameState)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/NGNameState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassWithChildState;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassWithChildState;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassWithChildState;->allowNullChild:Z

    return-void
.end method


# virtual methods
.method public annealNameClass(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;
    .registers 4

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/NGNameState;->getMainNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v0

    if-eqz p1, :cond_c

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/grammar/DifferenceNameClass;

    invoke-direct {v1, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/DifferenceNameClass;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V

    return-object v1

    :cond_c
    return-object v0
.end method

.method public castNameClass(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;
    .registers 3

    return-object p2
.end method

.method public createChildState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassWithChildState;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    if-nez v0, :cond_1b

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "except"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->getStateFactory()Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$StateFactory;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$StateFactory;->nsExcept(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_1b
    const/4 p1, 0x0

    return-object p1
.end method

.method public abstract getMainNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.NGNameState.AnyNameState (com.ctc.wstx.shaded.msv_core.reader.trex.ng.NGNameState$AnyNameState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/NGNameState$AnyNameState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/NGNameState;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AnyNameState"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/NGNameState;-><init>()V

    return-void
.end method


# virtual methods
.method public getMainNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->ALL:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    return-object v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.NGNameState.NsNameState (com.ctc.wstx.shaded.msv_core.reader.trex.ng.NGNameState$NsNameState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/NGNameState$NsNameState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/NGNameState;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "NsNameState"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/NGNameState;-><init>()V

    return-void
.end method


# virtual methods
.method public getMainNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassState;->getPropagatedNamespace()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;-><init>(Ljava/lang/String;)V

    return-object v0
.end method
