###### Class org.codehaus.stax2.validation.XMLValidationException (org.codehaus.stax2.validation.XMLValidationException)
.class public Lorg/codehaus/stax2/validation/XMLValidationException;
.super Ljavax/xml/stream/XMLStreamException;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field protected mCause:Lorg/codehaus/stax2/validation/XMLValidationProblem;


# direct methods
.method public constructor <init>(Lorg/codehaus/stax2/validation/XMLValidationProblem;)V
    .registers 2

    invoke-direct {p0}, Ljavax/xml/stream/XMLStreamException;-><init>()V

    if-nez p1, :cond_8

    invoke-static {}, Lorg/codehaus/stax2/validation/XMLValidationException;->throwMissing()V

    :cond_8
    iput-object p1, p0, Lorg/codehaus/stax2/validation/XMLValidationException;->mCause:Lorg/codehaus/stax2/validation/XMLValidationProblem;

    return-void
.end method

.method public constructor <init>(Lorg/codehaus/stax2/validation/XMLValidationProblem;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p2}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;)V

    if-nez p1, :cond_8

    invoke-static {}, Lorg/codehaus/stax2/validation/XMLValidationException;->throwMissing()V

    :cond_8
    iput-object p1, p0, Lorg/codehaus/stax2/validation/XMLValidationException;->mCause:Lorg/codehaus/stax2/validation/XMLValidationProblem;

    return-void
.end method

.method public constructor <init>(Lorg/codehaus/stax2/validation/XMLValidationProblem;Ljava/lang/String;Ljavax/xml/stream/Location;)V
    .registers 4

    invoke-direct {p0, p2, p3}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;Ljavax/xml/stream/Location;)V

    if-nez p1, :cond_8

    invoke-static {}, Lorg/codehaus/stax2/validation/XMLValidationException;->throwMissing()V

    :cond_8
    iput-object p1, p0, Lorg/codehaus/stax2/validation/XMLValidationException;->mCause:Lorg/codehaus/stax2/validation/XMLValidationProblem;

    return-void
.end method

.method public static createException(Lorg/codehaus/stax2/validation/XMLValidationProblem;)Lorg/codehaus/stax2/validation/XMLValidationException;
    .registers 4

    invoke-virtual {p0}, Lorg/codehaus/stax2/validation/XMLValidationProblem;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_c

    new-instance v0, Lorg/codehaus/stax2/validation/XMLValidationException;

    invoke-direct {v0, p0}, Lorg/codehaus/stax2/validation/XMLValidationException;-><init>(Lorg/codehaus/stax2/validation/XMLValidationProblem;)V

    return-object v0

    :cond_c
    invoke-virtual {p0}, Lorg/codehaus/stax2/validation/XMLValidationProblem;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v1

    if-nez v1, :cond_18

    new-instance v1, Lorg/codehaus/stax2/validation/XMLValidationException;

    invoke-direct {v1, p0, v0}, Lorg/codehaus/stax2/validation/XMLValidationException;-><init>(Lorg/codehaus/stax2/validation/XMLValidationProblem;Ljava/lang/String;)V

    return-object v1

    :cond_18
    new-instance v2, Lorg/codehaus/stax2/validation/XMLValidationException;

    invoke-direct {v2, p0, v0, v1}, Lorg/codehaus/stax2/validation/XMLValidationException;-><init>(Lorg/codehaus/stax2/validation/XMLValidationProblem;Ljava/lang/String;Ljavax/xml/stream/Location;)V

    return-object v2
.end method

.method public static throwMissing()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/RuntimeException;
        }
    .end annotation

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Validation problem argument can not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public getValidationProblem()Lorg/codehaus/stax2/validation/XMLValidationProblem;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/validation/XMLValidationException;->mCause:Lorg/codehaus/stax2/validation/XMLValidationProblem;

    return-object v0
.end method
