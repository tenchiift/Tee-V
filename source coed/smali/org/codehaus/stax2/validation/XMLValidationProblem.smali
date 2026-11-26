###### Class org.codehaus.stax2.validation.XMLValidationProblem (org.codehaus.stax2.validation.XMLValidationProblem)
.class public Lorg/codehaus/stax2/validation/XMLValidationProblem;
.super Ljava/lang/Object;


# static fields
.field public static final SEVERITY_ERROR:I = 0x2

.field public static final SEVERITY_FATAL:I = 0x3

.field public static final SEVERITY_WARNING:I = 0x1


# instance fields
.field protected mLocation:Ljavax/xml/stream/Location;

.field protected final mMessage:Ljava/lang/String;

.field protected mReporter:Lorg/codehaus/stax2/validation/XMLValidator;

.field protected final mSeverity:I

.field protected mType:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljavax/xml/stream/Location;Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x2

    invoke-direct {p0, p1, p2, v0}, Lorg/codehaus/stax2/validation/XMLValidationProblem;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(Ljavax/xml/stream/Location;Ljava/lang/String;I)V
    .registers 5

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lorg/codehaus/stax2/validation/XMLValidationProblem;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljavax/xml/stream/Location;Ljava/lang/String;ILjava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/codehaus/stax2/validation/XMLValidationProblem;->mLocation:Ljavax/xml/stream/Location;

    iput-object p2, p0, Lorg/codehaus/stax2/validation/XMLValidationProblem;->mMessage:Ljava/lang/String;

    iput p3, p0, Lorg/codehaus/stax2/validation/XMLValidationProblem;->mSeverity:I

    iput-object p4, p0, Lorg/codehaus/stax2/validation/XMLValidationProblem;->mType:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getLocation()Ljavax/xml/stream/Location;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/validation/XMLValidationProblem;->mLocation:Ljavax/xml/stream/Location;

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/validation/XMLValidationProblem;->mMessage:Ljava/lang/String;

    return-object v0
.end method

.method public getReporter()Lorg/codehaus/stax2/validation/XMLValidator;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/validation/XMLValidationProblem;->mReporter:Lorg/codehaus/stax2/validation/XMLValidator;

    return-object v0
.end method

.method public getSeverity()I
    .registers 2

    iget v0, p0, Lorg/codehaus/stax2/validation/XMLValidationProblem;->mSeverity:I

    return v0
.end method

.method public getType()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/validation/XMLValidationProblem;->mType:Ljava/lang/String;

    return-object v0
.end method

.method public setLocation(Ljavax/xml/stream/Location;)V
    .registers 2

    iput-object p1, p0, Lorg/codehaus/stax2/validation/XMLValidationProblem;->mLocation:Ljavax/xml/stream/Location;

    return-void
.end method

.method public setReporter(Lorg/codehaus/stax2/validation/XMLValidator;)V
    .registers 2

    iput-object p1, p0, Lorg/codehaus/stax2/validation/XMLValidationProblem;->mReporter:Lorg/codehaus/stax2/validation/XMLValidator;

    return-void
.end method

.method public setType(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lorg/codehaus/stax2/validation/XMLValidationProblem;->mType:Ljava/lang/String;

    return-void
.end method

.method public toException()Lorg/codehaus/stax2/validation/XMLValidationException;
    .registers 2

    invoke-static {p0}, Lorg/codehaus/stax2/validation/XMLValidationException;->createException(Lorg/codehaus/stax2/validation/XMLValidationProblem;)Lorg/codehaus/stax2/validation/XMLValidationException;

    move-result-object v0

    return-object v0
.end method
