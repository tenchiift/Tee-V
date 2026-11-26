###### Class com.ctc.wstx.dtd.DFAValidator (com.ctc.wstx.dtd.DFAValidator)
.class public final Lcom/ctc/wstx/dtd/DFAValidator;
.super Lcom/ctc/wstx/dtd/StructValidator;


# instance fields
.field mState:Lcom/ctc/wstx/dtd/DFAState;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/dtd/DFAState;)V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/StructValidator;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/dtd/DFAValidator;->mState:Lcom/ctc/wstx/dtd/DFAState;

    return-void
.end method


# virtual methods
.method public fullyValid()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DFAValidator;->mState:Lcom/ctc/wstx/dtd/DFAState;

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DFAState;->isAcceptingState()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    return-object v0

    :cond_a
    iget-object v0, p0, Lcom/ctc/wstx/dtd/DFAValidator;->mState:Lcom/ctc/wstx/dtd/DFAState;

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DFAState;->getNextNames()Ljava/util/TreeSet;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Expected <"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, ">, <"

    const-string v3, "> or <"

    invoke-static {v0, v2, v3}, Lcom/ctc/wstx/util/StringUtil;->concatEntries(Ljava/util/Collection;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ">"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public newInstance()Lcom/ctc/wstx/dtd/StructValidator;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/dtd/DFAValidator;

    iget-object v1, p0, Lcom/ctc/wstx/dtd/DFAValidator;->mState:Lcom/ctc/wstx/dtd/DFAState;

    invoke-direct {v0, v1}, Lcom/ctc/wstx/dtd/DFAValidator;-><init>(Lcom/ctc/wstx/dtd/DFAState;)V

    return-object v0
.end method

.method public tryToValidate(Lcom/ctc/wstx/util/PrefixedName;)Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DFAValidator;->mState:Lcom/ctc/wstx/dtd/DFAState;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/dtd/DFAState;->findNext(Lcom/ctc/wstx/util/PrefixedName;)Lcom/ctc/wstx/dtd/DFAState;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_52

    iget-object p1, p0, Lcom/ctc/wstx/dtd/DFAValidator;->mState:Lcom/ctc/wstx/dtd/DFAState;

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DFAState;->getNextNames()Ljava/util/TreeSet;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/TreeSet;->size()I

    move-result v1

    if-nez v1, :cond_18

    const-string p1, "Expected $END"

    return-object p1

    :cond_18
    iget-object v1, p0, Lcom/ctc/wstx/dtd/DFAValidator;->mState:Lcom/ctc/wstx/dtd/DFAState;

    invoke-virtual {v1}, Lcom/ctc/wstx/dtd/DFAState;->isAcceptingState()Z

    move-result v1

    const-string v2, ">, <"

    const-string v3, "Expected <"

    if-eqz v1, :cond_3a

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1, v2, v0}, Lcom/ctc/wstx/util/StringUtil;->concatEntries(Ljava/util/Collection;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "> or $END"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "> or <"

    invoke-static {p1, v2, v1}, Lcom/ctc/wstx/util/StringUtil;->concatEntries(Ljava/util/Collection;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ">"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_52
    iput-object p1, p0, Lcom/ctc/wstx/dtd/DFAValidator;->mState:Lcom/ctc/wstx/dtd/DFAState;

    return-object v0
.end method
