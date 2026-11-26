###### Class com.ctc.wstx.shaded.msv_core.writer.relaxng.NameClassWriter (com.ctc.wstx.shaded.msv_core.writer.relaxng.NameClassWriter)
.class public Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/NameClassWriter;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;


# instance fields
.field private final defaultNs:Ljava/lang/String;

.field private final writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/Context;->getWriter()Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/NameClassWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/Context;->getTargetNamespace()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/NameClassWriter;->defaultNs:Ljava/lang/String;

    return-void
.end method

.method private processChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;)V
    .registers 4

    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;->nc1:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {v0, v1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;->nc2:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {v0, p1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_f
    invoke-virtual {v0}, Ljava/util/Stack;->empty()Z

    move-result p1

    if-nez p1, :cond_30

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    instance-of v1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;

    if-eqz v1, :cond_2c

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;->nc1:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {v0, v1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;->nc2:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {v0, p1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_f

    :cond_2c
    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;)Ljava/lang/Object;

    goto :goto_f

    :cond_30
    return-void
.end method


# virtual methods
.method public onAnyName(Lcom/ctc/wstx/shaded/msv_core/grammar/AnyNameClass;)Ljava/lang/Object;
    .registers 3

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/NameClassWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    const-string v0, "anyName"

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->element(Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public onChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;)Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/NameClassWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    const-string v1, "choice"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/NameClassWriter;->processChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/NameClassWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->end(Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public onDifference(Lcom/ctc/wstx/shaded/msv_core/grammar/DifferenceNameClass;)Ljava/lang/Object;
    .registers 5

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/DifferenceNameClass;->nc1:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    instance-of v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/AnyNameClass;

    const-string v2, "except"

    if-eqz v1, :cond_2e

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/NameClassWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    const-string v1, "anyName"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/NameClassWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {v0, v2}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;)V

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/DifferenceNameClass;->nc2:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;

    if-eqz v0, :cond_20

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/NameClassWriter;->processChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;)V

    goto :goto_23

    :cond_20
    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;)Ljava/lang/Object;

    :goto_23
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/NameClassWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {p1, v2}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->end(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/NameClassWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->end(Ljava/lang/String;)V

    goto :goto_59

    :cond_2e
    instance-of v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;

    if-eqz v1, :cond_5b

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;->namespaceURI:Ljava/lang/String;

    const-string v1, "nsName"

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/NameClassWriter;->startWithNs(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/NameClassWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {v0, v2}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;)V

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/DifferenceNameClass;->nc2:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;

    if-eqz v0, :cond_4c

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/NameClassWriter;->processChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;)V

    goto :goto_4f

    :cond_4c
    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;)Ljava/lang/Object;

    :goto_4f
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/NameClassWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {p1, v2}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->end(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/NameClassWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->end(Ljava/lang/String;)V

    :goto_59
    const/4 p1, 0x0

    return-object p1

    :cond_5b
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public onNot(Lcom/ctc/wstx/shaded/msv_core/grammar/NotNameClass;)Ljava/lang/Object;
    .registers 2

    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public onNsName(Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;)Ljava/lang/Object;
    .registers 3

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;->namespaceURI:Ljava/lang/String;

    const-string v0, "nsName"

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/NameClassWriter;->startWithNs(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/NameClassWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->end(Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public onSimple(Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;)Ljava/lang/Object;
    .registers 4

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;->namespaceURI:Ljava/lang/String;

    const-string v1, "name"

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/NameClassWriter;->startWithNs(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/NameClassWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;->localName:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->characters(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/NameClassWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->end(Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public startWithNs(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/NameClassWriter;->defaultNs:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/NameClassWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;)V

    return-void

    :cond_e
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/NameClassWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    const-string v1, "ns"

    filled-new-array {v1, p2}, [Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method
