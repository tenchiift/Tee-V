###### Class com.ctc.wstx.evt.WEntityReference (com.ctc.wstx.evt.WEntityReference)
.class public Lcom/ctc/wstx/evt/WEntityReference;
.super Lorg/codehaus/stax2/ri/evt/EntityReferenceEventImpl;

# interfaces
.implements Ljavax/xml/stream/events/EntityReference;


# instance fields
.field final mName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljavax/xml/stream/Location;Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/codehaus/stax2/ri/evt/EntityReferenceEventImpl;-><init>(Ljavax/xml/stream/Location;Ljavax/xml/stream/events/EntityDeclaration;)V

    iput-object p2, p0, Lcom/ctc/wstx/evt/WEntityReference;->mName:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljavax/xml/stream/Location;Ljavax/xml/stream/events/EntityDeclaration;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lorg/codehaus/stax2/ri/evt/EntityReferenceEventImpl;-><init>(Ljavax/xml/stream/Location;Ljavax/xml/stream/events/EntityDeclaration;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/evt/WEntityReference;->mName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/evt/WEntityReference;->mName:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-super {p0}, Lorg/codehaus/stax2/ri/evt/EntityReferenceEventImpl;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
