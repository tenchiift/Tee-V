###### Class org.codehaus.stax2.XMLStreamLocation2 (org.codehaus.stax2.XMLStreamLocation2)
.class public interface abstract Lorg/codehaus/stax2/XMLStreamLocation2;
.super Ljava/lang/Object;

# interfaces
.implements Ljavax/xml/stream/Location;


# static fields
.field public static final NOT_AVAILABLE:Lorg/codehaus/stax2/XMLStreamLocation2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lorg/codehaus/stax2/XMLStreamLocation2$1;

    invoke-direct {v0}, Lorg/codehaus/stax2/XMLStreamLocation2$1;-><init>()V

    sput-object v0, Lorg/codehaus/stax2/XMLStreamLocation2;->NOT_AVAILABLE:Lorg/codehaus/stax2/XMLStreamLocation2;

    return-void
.end method


# virtual methods
.method public abstract getContext()Lorg/codehaus/stax2/XMLStreamLocation2;
.end method

###### Class org.codehaus.stax2.XMLStreamLocation2.AnonymousClass1 (org.codehaus.stax2.XMLStreamLocation2$1)
.class final Lorg/codehaus/stax2/XMLStreamLocation2$1;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/codehaus/stax2/XMLStreamLocation2;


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
.method public getCharacterOffset()I
    .registers 2

    const/4 v0, -0x1

    return v0
.end method

.method public getColumnNumber()I
    .registers 2

    const/4 v0, -0x1

    return v0
.end method

.method public getContext()Lorg/codehaus/stax2/XMLStreamLocation2;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getLineNumber()I
    .registers 2

    const/4 v0, -0x1

    return v0
.end method

.method public getPublicId()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getSystemId()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method
