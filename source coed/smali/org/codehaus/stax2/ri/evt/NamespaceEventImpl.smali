###### Class org.codehaus.stax2.ri.evt.NamespaceEventImpl (org.codehaus.stax2.ri.evt.NamespaceEventImpl)
.class public Lorg/codehaus/stax2/ri/evt/NamespaceEventImpl;
.super Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;

# interfaces
.implements Ljavax/xml/stream/events/Namespace;


# instance fields
.field final mPrefix:Ljava/lang/String;

.field final mURI:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljavax/xml/stream/Location;Ljava/lang/String;)V
    .registers 10

    const/4 v4, 0x0

    const/4 v6, 0x1

    const-string v2, "xmlns"

    const-string v3, "http://www.w3.org/2000/xmlns/"

    move-object v0, p0

    move-object v1, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v6}, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string p1, ""

    iput-object p1, v0, Lorg/codehaus/stax2/ri/evt/NamespaceEventImpl;->mPrefix:Ljava/lang/String;

    iput-object v5, v0, Lorg/codehaus/stax2/ri/evt/NamespaceEventImpl;->mURI:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;)V
    .registers 11

    const-string v4, "xmlns"

    const/4 v6, 0x1

    const-string v3, "http://www.w3.org/2000/xmlns/"

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v6}, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    iput-object v2, v0, Lorg/codehaus/stax2/ri/evt/NamespaceEventImpl;->mPrefix:Ljava/lang/String;

    iput-object v5, v0, Lorg/codehaus/stax2/ri/evt/NamespaceEventImpl;->mURI:Ljava/lang/String;

    return-void
.end method

.method public static constructDefaultNamespace(Ljavax/xml/stream/Location;Ljava/lang/String;)Lorg/codehaus/stax2/ri/evt/NamespaceEventImpl;
    .registers 3

    new-instance v0, Lorg/codehaus/stax2/ri/evt/NamespaceEventImpl;

    invoke-direct {v0, p0, p1}, Lorg/codehaus/stax2/ri/evt/NamespaceEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;)V

    return-object v0
.end method

.method public static constructNamespace(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;)Lorg/codehaus/stax2/ri/evt/NamespaceEventImpl;
    .registers 4

    if-eqz p1, :cond_f

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_f

    :cond_9
    new-instance v0, Lorg/codehaus/stax2/ri/evt/NamespaceEventImpl;

    invoke-direct {v0, p0, p1, p2}, Lorg/codehaus/stax2/ri/evt/NamespaceEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_f
    :goto_f
    new-instance p1, Lorg/codehaus/stax2/ri/evt/NamespaceEventImpl;

    invoke-direct {p1, p0, p2}, Lorg/codehaus/stax2/ri/evt/NamespaceEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;)V

    return-object p1
.end method


# virtual methods
.method public getEventType()I
    .registers 2

    const/16 v0, 0xd

    return v0
.end method

.method public getNamespaceURI()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/NamespaceEventImpl;->mURI:Ljava/lang/String;

    return-object v0
.end method

.method public getPrefix()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/NamespaceEventImpl;->mPrefix:Ljava/lang/String;

    return-object v0
.end method

.method public isDefaultNamespaceDeclaration()Z
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/evt/NamespaceEventImpl;->mPrefix:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public isNamespace()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method
