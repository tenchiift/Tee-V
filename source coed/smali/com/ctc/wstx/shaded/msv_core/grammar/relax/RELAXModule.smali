###### Class com.ctc.wstx.shaded.msv_core.grammar.relax.RELAXModule (com.ctc.wstx.shaded.msv_core.grammar.relax.RELAXModule)
.class public Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public final attPools:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$AttPoolContainer;

.field public final datatypes:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$DatatypeContainer;

.field public final elementRules:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$ElementRulesContainer;

.field public final hedgeRules:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$HedgeRulesContainer;

.field public final pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

.field public final tags:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$TagContainer;

.field public final targetNamespace:Ljava/lang/String;

.field public topLevel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$ElementRulesContainer;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$ElementRulesContainer;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->elementRules:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$ElementRulesContainer;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$HedgeRulesContainer;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$HedgeRulesContainer;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->hedgeRules:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$HedgeRulesContainer;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$TagContainer;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$TagContainer;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->tags:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$TagContainer;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$AttPoolContainer;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$AttPoolContainer;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->attPools:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$AttPoolContainer;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$DatatypeContainer;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$DatatypeContainer;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->datatypes:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$DatatypeContainer;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->targetNamespace:Ljava/lang/String;

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/EmptyStringType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/EmptyStringType;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$DatatypeContainer;->add(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)V

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/NoneType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/NoneType;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$DatatypeContainer;->add(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)V

    return-void
.end method


# virtual methods
.method public getPool()Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    return-object v0
.end method

.method public getTopLevel()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->topLevel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.grammar.relax.RELAXModule.AttPoolContainer (com.ctc.wstx.shaded.msv_core.grammar.relax.RELAXModule$AttPoolContainer)
.class public final Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$AttPoolContainer;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "AttPoolContainer"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$AttPoolContainer;->this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;-><init>()V

    return-void
.end method


# virtual methods
.method public createReference(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/AttPoolClause;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/AttPoolClause;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/relax/AttPoolClause;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->_get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/AttPoolClause;

    return-object p1
.end method

.method public getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/relax/AttPoolClause;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->_getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/AttPoolClause;

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.grammar.relax.RELAXModule.DatatypeContainer (com.ctc.wstx.shaded.msv_core.grammar.relax.RELAXModule$DatatypeContainer)
.class public Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$DatatypeContainer;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "DatatypeContainer"
.end annotation


# instance fields
.field private final m:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$DatatypeContainer;->this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$DatatypeContainer;->m:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public add(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)V
    .registers 4

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$DatatypeContainer;->m:Ljava/util/Map;

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_10
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$DatatypeContainer;->m:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.grammar.relax.RELAXModule.ElementRulesContainer (com.ctc.wstx.shaded.msv_core.grammar.relax.RELAXModule$ElementRulesContainer)
.class public final Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$ElementRulesContainer;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "ElementRulesContainer"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$ElementRulesContainer;->this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;-><init>()V

    return-void
.end method


# virtual methods
.method public createReference(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRules;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$ElementRulesContainer;->this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    invoke-direct {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRules;-><init>(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;)V

    return-object v0
.end method

.method public get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRules;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->_get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRules;

    return-object p1
.end method

.method public getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRules;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->_getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRules;

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.grammar.relax.RELAXModule.HedgeRulesContainer (com.ctc.wstx.shaded.msv_core.grammar.relax.RELAXModule$HedgeRulesContainer)
.class public final Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$HedgeRulesContainer;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "HedgeRulesContainer"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$HedgeRulesContainer;->this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;-><init>()V

    return-void
.end method


# virtual methods
.method public createReference(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/HedgeRules;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$HedgeRulesContainer;->this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    invoke-direct {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/HedgeRules;-><init>(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;)V

    return-object v0
.end method

.method public get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/relax/HedgeRules;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->_get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/HedgeRules;

    return-object p1
.end method

.method public getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/relax/HedgeRules;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->_getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/HedgeRules;

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.grammar.relax.RELAXModule.TagContainer (com.ctc.wstx.shaded.msv_core.grammar.relax.RELAXModule$TagContainer)
.class public final Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$TagContainer;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "TagContainer"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$TagContainer;->this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;-><init>()V

    return-void
.end method


# virtual methods
.method public createReference(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->_get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;

    return-object p1
.end method

.method public getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->_getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;

    return-object p1
.end method
