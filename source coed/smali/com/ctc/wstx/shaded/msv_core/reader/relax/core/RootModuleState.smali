###### Class com.ctc.wstx.shaded.msv_core.reader.relax.core.RootModuleState (com.ctc.wstx.shaded.msv_core.reader.relax.core.RootModuleState)
.class Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RootModuleState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;


# instance fields
.field protected final expectedNamespace:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RootModuleState;->expectedNamespace:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public createChildState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 4

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->namespaceURI:Ljava/lang/String;

    const-string v1, "http://www.xml.gr.jp/xmlns/relaxCore"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v0, "module"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1c

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ModuleState;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RootModuleState;->expectedNamespace:Ljava/lang/String;

    invoke-direct {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ModuleState;-><init>(Ljava/lang/String;)V

    return-object p1

    :cond_1c
    const/4 p1, 0x0

    return-object p1
.end method

.method public endSelf()V
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->wrapUp()V

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;->endSelf()V

    return-void
.end method
