###### Class com.ctc.wstx.shaded.msv_core.grammar.xmlschema.ElementDeclExp (com.ctc.wstx.shaded.msv_core.grammar.xmlschema.ElementDeclExp)
.class public Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;


# static fields
.field public static final ALL:I = 0x7

.field public static final EXTENSION:I = 0x2

.field public static final RESTRICTION:I = 0x1

.field public static final SUBSTITUTION:I = 0x4

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public block:I

.field public final body:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

.field private element:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;

.field public finalValue:I

.field public isNillable:Z

.field public final parent:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

.field public substitutionAffiliation:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;

.field public final substitutions:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;-><init>(Ljava/lang/String;)V

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->body:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->finalValue:I

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->block:I

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->parent:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    const-string v0, ":substitutions"

    invoke-static {p2, v0}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->substitutions:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    sget-object p2, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object p2, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method


# virtual methods
.method public getContentModel()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->element:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object v0
.end method

.method public getElementExp()Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->element:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;

    return-object v0
.end method

.method public final getTargetNamespace()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->parent:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->targetNamespace:Ljava/lang/String;

    return-object v0
.end method

.method public getTypeDefinition()Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaTypeExp;
    .registers 5

    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    const/4 v1, 0x1

    new-array v1, v1, [Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaTypeExp;

    :try_start_8
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->getContentModel()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v2

    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$1;

    invoke-direct {v3, p0, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$1;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaTypeExp;Ljava/lang/RuntimeException;)V

    invoke-virtual {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    new-instance v2, Ljava/lang/Error;

    invoke-direct {v2}, Ljava/lang/Error;-><init>()V

    throw v2
    :try_end_1a
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_1a} :catch_1a

    :catch_1a
    move-exception v2

    if-ne v2, v0, :cond_21

    const/4 v0, 0x0

    aget-object v0, v1, v0

    return-object v0

    :cond_21
    throw v2
.end method

.method public isAbstract()Z
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    instance-of v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceExp;

    if-eqz v1, :cond_1b

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceExp;

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->body:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    if-eq v1, v2, :cond_19

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne v0, v2, :cond_13

    goto :goto_19

    :cond_13
    new-instance v0, Ljava/lang/Error;

    invoke-direct {v0}, Ljava/lang/Error;-><init>()V

    throw v0

    :cond_19
    :goto_19
    const/4 v0, 0x1

    return v0

    :cond_1b
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->substitutions:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    if-ne v0, v1, :cond_21

    const/4 v0, 0x0

    return v0

    :cond_21
    new-instance v0, Ljava/lang/Error;

    invoke-direct {v0}, Ljava/lang/Error;-><init>()V

    throw v0
.end method

.method public isDefined()Z
    .registers 2

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->isDefined()Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->element:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public isGlobal()Z
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->parent:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->elementDecls:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ElementDeclContainer;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ElementDeclContainer;->get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;

    move-result-object v0

    if-ne v0, p0, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method public isRestrictionBlocked()Z
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->block:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_7

    return v1

    :cond_7
    const/4 v0, 0x0

    return v0
.end method

.method public isSubstitutionBlocked()Z
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->block:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public setAbstract(Z)V
    .registers 4

    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->substitutions:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void

    :cond_7
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->parent:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->substitutions:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->body:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    invoke-virtual {p1, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method

.method public setElementExp(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;)V
    .registers 3

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->element:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;->body:Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    iput-object p1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.grammar.xmlschema.ElementDeclExp.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.grammar.xmlschema.ElementDeclExp$1)
.class Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$1;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;

.field final synthetic val$eureka:Ljava/lang/RuntimeException;

.field final synthetic val$result:[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaTypeExp;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaTypeExp;Ljava/lang/RuntimeException;)V
    .registers 4

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$1;->val$result:[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaTypeExp;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$1;->val$eureka:Ljava/lang/RuntimeException;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;-><init>()V

    return-void
.end method


# virtual methods
.method public onElement(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V
    .registers 2

    return-void
.end method

.method public onRef(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)V
    .registers 4

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaTypeExp;

    if-nez v0, :cond_8

    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;->onRef(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)V

    return-void

    :cond_8
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$1;->val$result:[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaTypeExp;

    const/4 v1, 0x0

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaTypeExp;

    aput-object p1, v0, v1

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$1;->val$eureka:Ljava/lang/RuntimeException;

    throw p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.grammar.xmlschema.ElementDeclExp.XSElementExp (com.ctc.wstx.shaded.msv_core.grammar.xmlschema.ElementDeclExp$XSElementExp)
.class public Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "XSElementExp"
.end annotation


# instance fields
.field public final defaultValue:Ljava/lang/String;

.field public final elementName:Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

.field public final identityConstraints:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public final parent:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V
    .registers 5

    const/4 v0, 0x0

    invoke-direct {p0, p3, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Z)V

    new-instance p3, Ljava/util/Vector;

    invoke-direct {p3}, Ljava/util/Vector;-><init>()V

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;->identityConstraints:Ljava/util/Vector;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;->elementName:Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    const/4 p2, 0x0

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;->defaultValue:Ljava/lang/String;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;->parent:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V
    .registers 6

    const/4 v0, 0x0

    invoke-direct {p0, p3, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Z)V

    new-instance p3, Ljava/util/Vector;

    invoke-direct {p3}, Ljava/util/Vector;-><init>()V

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;->identityConstraints:Ljava/util/Vector;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;->elementName:Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    iput-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;->defaultValue:Ljava/lang/String;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;->parent:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;

    return-void
.end method


# virtual methods
.method public final getNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;->elementName:Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    return-object v0
.end method
