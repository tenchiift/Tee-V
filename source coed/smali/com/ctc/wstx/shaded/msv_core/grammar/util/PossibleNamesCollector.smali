###### Class com.ctc.wstx.shaded.msv_core.grammar.util.PossibleNamesCollector (com.ctc.wstx.shaded.msv_core.grammar.util.PossibleNamesCollector)
.class public Lcom/ctc/wstx/shaded/msv_core/grammar/util/PossibleNamesCollector;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;


# static fields
.field public static final MAGIC:Ljava/lang/String; = "\u0000"

.field private static final pairForAny:Lcom/ctc/wstx/shaded/msv_core/util/StringPair;


# instance fields
.field private names:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/ctc/wstx/shaded/msv_core/util/StringPair;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    const-string v1, "\u0000"

    invoke-direct {v0, v1, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/util/PossibleNamesCollector;->pairForAny:Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/util/PossibleNamesCollector;->names:Ljava/util/Set;

    return-void
.end method

.method public static calc(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;",
            ")",
            "Ljava/util/Set<",
            "Lcom/ctc/wstx/shaded/msv_core/util/StringPair;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/util/PossibleNamesCollector;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/PossibleNamesCollector;-><init>()V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;)Ljava/lang/Object;

    iget-object p0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/util/PossibleNamesCollector;->names:Ljava/util/Set;

    return-object p0
.end method


# virtual methods
.method public onAnyName(Lcom/ctc/wstx/shaded/msv_core/grammar/AnyNameClass;)Ljava/lang/Object;
    .registers 3

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/util/PossibleNamesCollector;->names:Ljava/util/Set;

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/util/PossibleNamesCollector;->pairForAny:Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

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
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/util/PossibleNamesCollector;->names:Ljava/util/Set;

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/grammar/util/PossibleNamesCollector;->pairForAny:Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/NotNameClass;->child:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;)Ljava/lang/Object;

    const/4 p1, 0x0

    return-object p1
.end method

.method public onNsName(Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;)Ljava/lang/Object;
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/util/PossibleNamesCollector;->names:Ljava/util/Set;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;->namespaceURI:Ljava/lang/String;

    const-string v2, "\u0000"

    invoke-direct {v1, p1, v2}, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    return-object p1
.end method

.method public onSimple(Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;)Ljava/lang/Object;
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/util/PossibleNamesCollector;->names:Ljava/util/Set;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    iget-object v2, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;->namespaceURI:Ljava/lang/String;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;->localName:Ljava/lang/String;

    invoke-direct {v1, v2, p1}, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    return-object p1
.end method
