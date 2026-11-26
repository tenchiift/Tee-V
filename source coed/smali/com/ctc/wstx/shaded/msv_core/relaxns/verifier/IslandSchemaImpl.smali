###### Class com.ctc.wstx.shaded.msv_core.relaxns.verifier.IslandSchemaImpl (com.ctc.wstx.shaded.msv_core.relaxns.verifier.IslandSchemaImpl)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchema;
.implements Ljava/io/Serializable;


# instance fields
.field protected final attributesDecls:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/AttributesDecl;",
            ">;"
        }
    .end annotation
.end field

.field protected final elementDecls:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl;->elementDecls:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl;->attributesDecls:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public bind(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;)V
    .registers 6

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceContainer;->getAll()[Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object p1

    const/4 v0, 0x0

    :goto_5
    array-length v1, p1

    if-ge v0, v1, :cond_15

    aget-object v1, p1, v0

    iget-object v2, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v2, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorExpression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v2

    iput-object v2, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_15
    return-void
.end method

.method public createNewAttributesVerifier(Ljava/lang/String;[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/AttributesDecl;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/AttributesVerifier;
    .registers 3

    new-instance p1, Ljava/lang/Error;

    const-string p2, "not implemented"

    invoke-direct {p1, p2}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public createNewVerifier(Ljava/lang/String;[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;
    .registers 6

    array-length p1, p2

    new-array p1, p1, [Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;

    const/4 v0, 0x0

    array-length v1, p2

    invoke-static {p2, v0, p1, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/RulesAcceptor;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl;->getGrammar()Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;)V

    invoke-direct {v0, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/RulesAcceptor;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;[Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;)V

    invoke-direct {p2, v0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/TREXIslandVerifier;-><init>(Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/RulesAcceptor;)V

    return-object p2
.end method

.method public getAttributesDeclByName(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/AttributesDecl;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl;->attributesDecls:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/AttributesDecl;

    return-object p1
.end method

.method public getAttributesDecls()[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/AttributesDecl;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl;->attributesDecls:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    new-array v0, v0, [Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl;->attributesDecls:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    return-object v0
.end method

.method public getElementDeclByName(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl;->elementDecls:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;

    return-object p1
.end method

.method public getElementDecls()[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl;->elementDecls:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    new-array v0, v0, [Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl;->elementDecls:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    return-object v0
.end method

.method public abstract getGrammar()Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;
.end method

.method public iterateAttributesDecls()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/AttributesDecl;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl;->attributesDecls:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public iterateElementDecls()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl;->elementDecls:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.relaxns.verifier.IslandSchemaImpl.Binder (com.ctc.wstx.shaded.msv_core.relaxns.verifier.IslandSchemaImpl$Binder)
.class public Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionCloner;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Binder"
.end annotation


# static fields
.field public static final ERR_UNDEFINED_NAMESPACE:Ljava/lang/String; = "IslandSchemaImpl.UndefinedNamespace"

.field public static final ERR_UNEXPORTED_ATTRIBUTE_DECL:Ljava/lang/String; = "IslandSchemaImpl.UnexportedAttributeDecl"

.field public static final ERR_UNEXPORTED_ELEMENT_DECL:Ljava/lang/String; = "IslandSchemaImpl.UnexportedElementDecl"

.field public static final ERR_UNSUPPROTED_ATTRIBUTES_IMPORT:Ljava/lang/String; = "IslandSchemaImpl.UnsupportedAttributesImport"


# instance fields
.field private final boundElements:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field protected final errorHandler:Lorg/xml/sax/ErrorHandler;

.field protected final provider:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;Lorg/xml/sax/ErrorHandler;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V
    .registers 4

    invoke-direct {p0, p3}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionCloner;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    new-instance p3, Ljava/util/HashSet;

    invoke-direct {p3}, Ljava/util/HashSet;-><init>()V

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;->boundElements:Ljava/util/Set;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;->provider:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;->errorHandler:Lorg/xml/sax/ErrorHandler;

    return-void
.end method


# virtual methods
.method public localize(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;->localize(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public localize(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;
    .registers 5

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;->localize(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public localize(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;
    .registers 6

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const/4 p2, 0x1

    aput-object p3, v0, p2

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;->localize(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public localize(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    const-string v0, "com.ctc.wstx.shaded.msv_core.relaxns.verifier.Messages"

    invoke-static {v0}, Ljava/util/ResourceBundle;->getBundle(Ljava/lang/String;)Ljava/util/ResourceBundle;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ResourceBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public onAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    return-object p1
.end method

.method public onElement(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 7

    :try_start_0
    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;

    if-nez v0, :cond_1b

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;->boundElements:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_64

    :cond_d
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;->boundElements:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorExpression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    iput-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object p1

    :cond_1b
    move-object v0, p1

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;->provider:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;->namespaceURI:Ljava/lang/String;

    invoke-interface {v1, v2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;->getSchemaByNamespace(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchema;

    move-result-object v1

    if-nez v1, :cond_3d

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;->errorHandler:Lorg/xml/sax/ErrorHandler;

    new-instance v2, Lorg/xml/sax/SAXParseException;

    const-string v3, "IslandSchemaImpl.UndefinedNamespace"

    iget-object v4, v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;->namespaceURI:Ljava/lang/String;

    invoke-virtual {p0, v3, v4}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;->localize(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;->source:Lorg/xml/sax/Locator;

    invoke-direct {v2, v3, v0}, Lorg/xml/sax/SAXParseException;-><init>(Ljava/lang/String;Lorg/xml/sax/Locator;)V

    invoke-interface {v1, v2}, Lorg/xml/sax/ErrorHandler;->error(Lorg/xml/sax/SAXParseException;)V

    return-object p1

    :cond_3d
    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;->ruleName:Ljava/lang/String;

    invoke-interface {v1, v2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchema;->getElementDeclByName(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;

    move-result-object v1

    iput-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;->rule:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;

    if-nez v1, :cond_5c

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;->errorHandler:Lorg/xml/sax/ErrorHandler;

    new-instance v2, Lorg/xml/sax/SAXParseException;

    const-string v3, "IslandSchemaImpl.UnexportedElementDecl"

    iget-object v4, v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;->ruleName:Ljava/lang/String;

    invoke-virtual {p0, v3, v4}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;->localize(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;->source:Lorg/xml/sax/Locator;

    invoke-direct {v2, v3, v0}, Lorg/xml/sax/SAXParseException;-><init>(Ljava/lang/String;Lorg/xml/sax/Locator;)V

    invoke-interface {v1, v2}, Lorg/xml/sax/ErrorHandler;->error(Lorg/xml/sax/SAXParseException;)V

    return-object p1

    :cond_5c
    instance-of v0, v1, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;

    if-eqz v0, :cond_64

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;

    iget-object p1, v1, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    :try_end_64
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_64} :catch_64

    :catch_64
    :cond_64
    :goto_64
    return-object p1
.end method

.method public onOther(Lcom/ctc/wstx/shaded/msv_core/grammar/OtherExp;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 7

    :try_start_0
    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalAttributeExp;

    if-eqz v0, :cond_5f

    move-object v0, p1

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalAttributeExp;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;->provider:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalAttributeExp;->namespaceURI:Ljava/lang/String;

    invoke-interface {v1, v2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;->getSchemaByNamespace(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchema;

    move-result-object v1

    if-nez v1, :cond_26

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;->errorHandler:Lorg/xml/sax/ErrorHandler;

    new-instance v2, Lorg/xml/sax/SAXParseException;

    const-string v3, "IslandSchemaImpl.UndefinedNamespace"

    iget-object v4, v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalAttributeExp;->namespaceURI:Ljava/lang/String;

    invoke-virtual {p0, v3, v4}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;->localize(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalAttributeExp;->source:Lorg/xml/sax/Locator;

    invoke-direct {v2, v3, v0}, Lorg/xml/sax/SAXParseException;-><init>(Ljava/lang/String;Lorg/xml/sax/Locator;)V

    invoke-interface {v1, v2}, Lorg/xml/sax/ErrorHandler;->error(Lorg/xml/sax/SAXParseException;)V

    return-object p1

    :cond_26
    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalAttributeExp;->role:Ljava/lang/String;

    invoke-interface {v1, v2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchema;->getAttributesDeclByName(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/AttributesDecl;

    move-result-object v1

    if-nez v1, :cond_43

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;->errorHandler:Lorg/xml/sax/ErrorHandler;

    new-instance v2, Lorg/xml/sax/SAXParseException;

    const-string v3, "IslandSchemaImpl.UnexportedAttributeDecl"

    iget-object v4, v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalAttributeExp;->role:Ljava/lang/String;

    invoke-virtual {p0, v3, v4}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;->localize(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalAttributeExp;->source:Lorg/xml/sax/Locator;

    invoke-direct {v2, v3, v0}, Lorg/xml/sax/SAXParseException;-><init>(Ljava/lang/String;Lorg/xml/sax/Locator;)V

    invoke-interface {v1, v2}, Lorg/xml/sax/ErrorHandler;->error(Lorg/xml/sax/SAXParseException;)V

    return-object p1

    :cond_43
    instance-of v2, v1, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;

    if-nez v2, :cond_5a

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;->errorHandler:Lorg/xml/sax/ErrorHandler;

    new-instance v2, Lorg/xml/sax/SAXParseException;

    const-string v3, "IslandSchemaImpl.UnsupportedAttributesImport"

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/IslandSchemaImpl$Binder;->localize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalAttributeExp;->source:Lorg/xml/sax/Locator;

    invoke-direct {v2, v3, v0}, Lorg/xml/sax/SAXParseException;-><init>(Ljava/lang/String;Lorg/xml/sax/Locator;)V

    invoke-interface {v1, v2}, Lorg/xml/sax/ErrorHandler;->error(Lorg/xml/sax/SAXParseException;)V

    return-object p1

    :cond_5a
    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;

    iget-object p1, v1, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/DeclImpl;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object p1

    :cond_5f
    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/OtherExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorExpression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1
    :try_end_65
    .catch Lorg/xml/sax/SAXException; {:try_start_0 .. :try_end_65} :catch_65

    :catch_65
    return-object p1
.end method

.method public onRef(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorExpression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method
