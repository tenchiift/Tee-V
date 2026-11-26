###### Class com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaSchema (com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaSchema)
.class public Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field public static final XMLSchemaInstanceNamespace:Ljava/lang/String; = "http://www.w3.org/2001/XMLSchema-instance"

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public final attributeDecls:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$AttributeDeclContainer;

.field public final attributeGroups:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$AttributeGroupContainer;

.field public final complexTypes:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ComplexTypeContainer;

.field public final elementDecls:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ElementDeclContainer;

.field public final groupDecls:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$GroupDeclContainer;

.field public final identityConstraints:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$IdentityConstraintContainer;

.field public final pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

.field public final simpleTypes:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$SimpleTypeContainer;

.field public final targetNamespace:Ljava/lang/String;

.field public topLevel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$SimpleTypeContainer;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$SimpleTypeContainer;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->simpleTypes:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$SimpleTypeContainer;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ComplexTypeContainer;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ComplexTypeContainer;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->complexTypes:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ComplexTypeContainer;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$AttributeGroupContainer;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$AttributeGroupContainer;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->attributeGroups:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$AttributeGroupContainer;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$AttributeDeclContainer;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$AttributeDeclContainer;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->attributeDecls:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$AttributeDeclContainer;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ElementDeclContainer;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ElementDeclContainer;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->elementDecls:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ElementDeclContainer;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$GroupDeclContainer;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$GroupDeclContainer;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->groupDecls:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$GroupDeclContainer;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$IdentityConstraintContainer;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$IdentityConstraintContainer;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->identityConstraints:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$IdentityConstraintContainer;

    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->targetNamespace:Ljava/lang/String;

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;->schemata:Ljava/util/Map;

    invoke-interface {p2, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaSchema.AttributeDeclContainer (com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaSchema$AttributeDeclContainer)
.class public final Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$AttributeDeclContainer;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "AttributeDeclContainer"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$AttributeDeclContainer;->this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;-><init>()V

    return-void
.end method


# virtual methods
.method public createReference(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeDeclExp;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeDeclExp;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeDeclExp;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->_get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeDeclExp;

    return-object p1
.end method

.method public getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeDeclExp;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->_getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeDeclExp;

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaSchema.AttributeGroupContainer (com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaSchema$AttributeGroupContainer)
.class public final Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$AttributeGroupContainer;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "AttributeGroupContainer"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$AttributeGroupContainer;->this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;-><init>()V

    return-void
.end method


# virtual methods
.method public createReference(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeGroupExp;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeGroupExp;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeGroupExp;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->_get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeGroupExp;

    return-object p1
.end method

.method public getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeGroupExp;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->_getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeGroupExp;

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaSchema.ComplexTypeContainer (com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaSchema$ComplexTypeContainer)
.class public final Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ComplexTypeContainer;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "ComplexTypeContainer"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ComplexTypeContainer;->this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;-><init>()V

    return-void
.end method


# virtual methods
.method public createReference(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ComplexTypeContainer;->this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    invoke-direct {v0, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;Ljava/lang/String;)V

    return-object v0
.end method

.method public get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->_get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    return-object p1
.end method

.method public getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->_getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ComplexTypeExp;

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaSchema.ElementDeclContainer (com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaSchema$ElementDeclContainer)
.class public final Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ElementDeclContainer;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "ElementDeclContainer"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ElementDeclContainer;->this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;-><init>()V

    return-void
.end method


# virtual methods
.method public createReference(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$ElementDeclContainer;->this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    invoke-direct {v0, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;Ljava/lang/String;)V

    return-object v0
.end method

.method public get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->_get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;

    return-object p1
.end method

.method public getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->_getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp;

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaSchema.GroupDeclContainer (com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaSchema$GroupDeclContainer)
.class public final Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$GroupDeclContainer;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "GroupDeclContainer"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$GroupDeclContainer;->this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;-><init>()V

    return-void
.end method


# virtual methods
.method public createReference(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/GroupDeclExp;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/GroupDeclExp;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/GroupDeclExp;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->_get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/GroupDeclExp;

    return-object p1
.end method

.method public getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/GroupDeclExp;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->_getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/GroupDeclExp;

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaSchema.IdentityConstraintContainer (com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaSchema$IdentityConstraintContainer)
.class public final Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$IdentityConstraintContainer;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "IdentityConstraintContainer"
.end annotation


# instance fields
.field private final storage:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$IdentityConstraintContainer;->this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$IdentityConstraintContainer;->storage:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public add(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$IdentityConstraintContainer;->storage:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$IdentityConstraintContainer;->storage:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaSchema.SimpleTypeContainer (com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaSchema$SimpleTypeContainer)
.class public final Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$SimpleTypeContainer;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "SimpleTypeContainer"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$SimpleTypeContainer;->this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;-><init>()V

    return-void
.end method


# virtual methods
.method public createReference(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->_get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;

    return-object p1
.end method

.method public getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->_getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/SimpleTypeExp;

    return-object p1
.end method
