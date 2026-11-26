###### Class com.ctc.wstx.shaded.msv_core.grammar.NameClass (com.ctc.wstx.shaded.msv_core.grammar.NameClass)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field public static final ALL:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

.field public static final LOCALNAME_WILDCARD:Ljava/lang/String; = "*"

.field public static final NAMESPACE_WILDCARD:Ljava/lang/String; = "*"

.field public static final NONE:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

.field private static final serialVersionUID:J = 0x1L


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/AnyNameClass;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/AnyNameClass;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->ALL:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/grammar/NotNameClass;

    invoke-direct {v1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/NotNameClass;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V

    sput-object v1, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->NONE:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static intersection(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/DifferenceNameClass;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/grammar/NotNameClass;

    invoke-direct {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/NotNameClass;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V

    invoke-direct {v0, p0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/DifferenceNameClass;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/NameClassSimplifier;->simplify(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object p0

    return-object p0
.end method

.method public static union(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;

    invoke-direct {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/NameClassSimplifier;->simplify(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final accepts(Lcom/ctc/wstx/shaded/msv_core/util/StringPair;)Z
    .registers 3

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;->namespaceURI:Ljava/lang/String;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;->localName:Ljava/lang/String;

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->accepts(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public abstract accepts(Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method public final includes(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Z
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass$1;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass$1;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V

    invoke-virtual {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/NameClassComparator;->check(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public final isEqualTo(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Z
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass$2;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass$2;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V

    invoke-virtual {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/NameClassComparator;->check(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public isNull()Z
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/util/NameClassCollisionChecker;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/NameClassCollisionChecker;-><init>()V

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->ALL:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {v0, p0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/NameClassComparator;->check(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public simplify()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;
    .registers 2

    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/NameClassSimplifier;->simplify(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v0

    return-object v0
.end method

.method public abstract visit(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;)Ljava/lang/Object;
.end method

###### Class com.ctc.wstx.shaded.msv_core.grammar.NameClass.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.grammar.NameClass$1)
.class Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass$1;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/util/NameClassComparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/NameClassComparator;-><init>()V

    return-void
.end method


# virtual methods
.method public probe(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/util/NameClassComparator;->nc1:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->accepts(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_14

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/util/NameClassComparator;->nc2:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->accepts(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_11

    goto :goto_14

    :cond_11
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/util/NameClassComparator;->eureka:Ljava/lang/RuntimeException;

    throw p1

    :cond_14
    :goto_14
    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.grammar.NameClass.AnonymousClass2 (com.ctc.wstx.shaded.msv_core.grammar.NameClass$2)
.class Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass$2;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/util/NameClassComparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/NameClassComparator;-><init>()V

    return-void
.end method


# virtual methods
.method public probe(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/util/NameClassComparator;->nc1:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->accepts(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/util/NameClassComparator;->nc2:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {v1, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->accepts(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz v0, :cond_10

    if-eqz p1, :cond_15

    :cond_10
    if-nez v0, :cond_18

    if-nez p1, :cond_15

    goto :goto_18

    :cond_15
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/util/NameClassComparator;->eureka:Ljava/lang/RuntimeException;

    throw p1

    :cond_18
    :goto_18
    return-void
.end method
