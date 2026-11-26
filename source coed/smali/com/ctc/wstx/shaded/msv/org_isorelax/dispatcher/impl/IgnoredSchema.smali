###### Class com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.impl.IgnoredSchema (com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.impl.IgnoredSchema)
.class public Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/IgnoredSchema;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchema;


# static fields
.field private static final theAttDecl:[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/AttributesDecl;

.field private static final theElemDecl:[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/IgnoredSchema$1;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/IgnoredSchema$1;-><init>()V

    const/4 v1, 0x1

    new-array v2, v1, [Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    sput-object v2, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/IgnoredSchema;->theElemDecl:[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;

    new-instance v0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/IgnoredSchema$2;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/IgnoredSchema$2;-><init>()V

    new-array v1, v1, [Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/AttributesDecl;

    aput-object v0, v1, v3

    sput-object v1, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/IgnoredSchema;->theAttDecl:[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/AttributesDecl;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bind(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;Lorg/xml/sax/ErrorHandler;)V
    .registers 3

    return-void
.end method

.method public createNewAttributesVerifier(Ljava/lang/String;[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/AttributesDecl;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/AttributesVerifier;
    .registers 3

    new-instance p1, Ljava/lang/Error;

    const-string p2, "not implemented yet"

    invoke-direct {p1, p2}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public createNewVerifier(Ljava/lang/String;[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/IgnoreVerifier;

    invoke-direct {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/IgnoreVerifier;-><init>(Ljava/lang/String;[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;)V

    return-object v0
.end method

.method public getAttributesDeclByName(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/AttributesDecl;
    .registers 3

    sget-object p1, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/IgnoredSchema;->theAttDecl:[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/AttributesDecl;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    return-object p1
.end method

.method public getAttributesDecls()[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/AttributesDecl;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/IgnoredSchema;->theAttDecl:[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/AttributesDecl;

    return-object v0
.end method

.method public getElementDeclByName(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;
    .registers 3

    sget-object p1, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/IgnoredSchema;->theElemDecl:[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    return-object p1
.end method

.method public getElementDecls()[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/IgnoredSchema;->theElemDecl:[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;

    return-object v0
.end method

.method public iterateAttributesDecls()Ljava/util/Iterator;
    .registers 4

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    sget-object v1, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/IgnoredSchema;->theAttDecl:[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/AttributesDecl;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public iterateElementDecls()Ljava/util/Iterator;
    .registers 4

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    sget-object v1, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/IgnoredSchema;->theElemDecl:[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

###### Class com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.impl.IgnoredSchema.AnonymousClass1 (com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.impl.IgnoredSchema$1)
.class final Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/IgnoredSchema$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getFeature(Ljava/lang/String;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXNotRecognizedException;
        }
    .end annotation

    new-instance v0, Lorg/xml/sax/SAXNotRecognizedException;

    invoke-direct {v0, p1}, Lorg/xml/sax/SAXNotRecognizedException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    const-string v0, "$$any$$"

    return-object v0
.end method

.method public getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXNotRecognizedException;
        }
    .end annotation

    new-instance v0, Lorg/xml/sax/SAXNotRecognizedException;

    invoke-direct {v0, p1}, Lorg/xml/sax/SAXNotRecognizedException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.impl.IgnoredSchema.AnonymousClass2 (com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.impl.IgnoredSchema$2)
.class final Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/IgnoredSchema$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/AttributesDecl;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getFeature(Ljava/lang/String;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXNotRecognizedException;
        }
    .end annotation

    new-instance v0, Lorg/xml/sax/SAXNotRecognizedException;

    invoke-direct {v0, p1}, Lorg/xml/sax/SAXNotRecognizedException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    const-string v0, "$$any$$"

    return-object v0
.end method

.method public getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXNotRecognizedException;
        }
    .end annotation

    new-instance v0, Lorg/xml/sax/SAXNotRecognizedException;

    invoke-direct {v0, p1}, Lorg/xml/sax/SAXNotRecognizedException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
