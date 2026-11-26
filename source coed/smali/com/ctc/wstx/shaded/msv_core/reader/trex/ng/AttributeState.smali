###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.AttributeState (com.ctc.wstx.shaded.msv_core.reader.trex.ng.AttributeState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/AttributeState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/AttributeState;


# static fields
.field private static final infosetURI:Ljava/lang/String; = "http://www.w3.org/2000/xmlns"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/AttributeState;-><init>()V

    return-void
.end method


# virtual methods
.method public endSelf()V
    .registers 4

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassAndExpressionState;->endSelf()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->restrictionChecker:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassAndExpressionState;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->checkNameClass(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassAndExpressionState;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/AttributeState$1;

    invoke-direct {v2, p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/AttributeState$1;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/AttributeState;Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;)V

    invoke-virtual {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;)Ljava/lang/Object;

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.AttributeState.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.reader.trex.ng.AttributeState$1)
.class Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/AttributeState$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/AttributeState;

.field final synthetic val$reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/AttributeState;Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/AttributeState$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/AttributeState;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/AttributeState$1;->val$reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnyName(Lcom/ctc/wstx/shaded/msv_core/grammar/AnyNameClass;)Ljava/lang/Object;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public onChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;->nc1:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;)Ljava/lang/Object;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;->nc2:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;)Ljava/lang/Object;

    const/4 p1, 0x0

    return-object p1
.end method

.method public onDifference(Lcom/ctc/wstx/shaded/msv_core/grammar/DifferenceNameClass;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/DifferenceNameClass;->nc1:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;)Ljava/lang/Object;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/DifferenceNameClass;->nc2:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;)Ljava/lang/Object;

    const/4 p1, 0x0

    return-object p1
.end method

.method public onNot(Lcom/ctc/wstx/shaded/msv_core/grammar/NotNameClass;)Ljava/lang/Object;
    .registers 2

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/NotNameClass;->child:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;)Ljava/lang/Object;

    const/4 p1, 0x0

    return-object p1
.end method

.method public onNsName(Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;)Ljava/lang/Object;
    .registers 3

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;->namespaceURI:Ljava/lang/String;

    const-string v0, "http://www.w3.org/2000/xmlns"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_11

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/AttributeState$1;->val$reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    const-string v0, "RELAXNGReader.InfosetUriAttribute"

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;)V

    :cond_11
    const/4 p1, 0x0

    return-object p1
.end method

.method public onSimple(Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;)Ljava/lang/Object;
    .registers 4

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;->namespaceURI:Ljava/lang/String;

    const-string v1, "http://www.w3.org/2000/xmlns"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/AttributeState$1;->val$reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    const-string v1, "RELAXNGReader.InfosetUriAttribute"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;)V

    :cond_11
    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;->namespaceURI:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_2a

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;->localName:Ljava/lang/String;

    const-string v0, "xmlns"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2a

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/AttributeState$1;->val$reader:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    const-string v0, "RELAXNGReader.XmlnsAttribute"

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;)V

    :cond_2a
    const/4 p1, 0x0

    return-object p1
.end method
