###### Class com.ctc.wstx.shaded.msv_core.grammar.xmlschema.LaxDefaultNameClass (com.ctc.wstx.shaded.msv_core.grammar.xmlschema.LaxDefaultNameClass)
.class public Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/LaxDefaultNameClass;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private base:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

.field protected equivalentNameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

.field private final names:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/ctc/wstx/shaded/msv_core/util/StringPair;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V
    .registers 4

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;-><init>()V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/LaxDefaultNameClass;->names:Ljava/util/Set;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/LaxDefaultNameClass;->base:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    const-string v1, "*"

    invoke-direct {p1, v1, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public accepts(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/LaxDefaultNameClass;->base:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->accepts(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/LaxDefaultNameClass;->names:Ljava/util/Set;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    invoke-direct {v1, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    const/4 p1, 0x1

    return p1

    :cond_17
    const/4 p1, 0x0

    return p1
.end method

.method public addName(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/LaxDefaultNameClass;->names:Ljava/util/Set;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    invoke-direct {v1, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/LaxDefaultNameClass;->names:Ljava/util/Set;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    const-string v2, "*"

    invoke-direct {v1, p1, v2}, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/LaxDefaultNameClass;->names:Ljava/util/Set;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    invoke-direct {v0, v2, p2}, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;)Ljava/lang/Object;
    .registers 8

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/LaxDefaultNameClass;->equivalentNameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    if-nez v0, :cond_31

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/LaxDefaultNameClass;->base:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/LaxDefaultNameClass;->names:Ljava/util/Set;

    const/4 v2, 0x0

    new-array v3, v2, [Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    invoke-interface {v1, v3}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    :goto_11
    array-length v3, v1

    if-ge v2, v3, :cond_2f

    aget-object v3, v1, v2

    iget-object v4, v3, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;->namespaceURI:Ljava/lang/String;

    const-string v5, "*"

    if-eq v4, v5, :cond_2c

    iget-object v4, v3, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;->localName:Ljava/lang/String;

    if-ne v4, v5, :cond_21

    goto :goto_2c

    :cond_21
    new-instance v4, Lcom/ctc/wstx/shaded/msv_core/grammar/DifferenceNameClass;

    new-instance v5, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    invoke-direct {v5, v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;-><init>(Lcom/ctc/wstx/shaded/msv_core/util/StringPair;)V

    invoke-direct {v4, v0, v5}, Lcom/ctc/wstx/shaded/msv_core/grammar/DifferenceNameClass;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V

    move-object v0, v4

    :cond_2c
    :goto_2c
    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    :cond_2f
    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/LaxDefaultNameClass;->equivalentNameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    :cond_31
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/LaxDefaultNameClass;->equivalentNameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
