###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.IDREFType (com.ctc.wstx.shaded.msv_core.datatype.xsd.IDREFType)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IDREFType;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NcnameType;


# static fields
.field private static final serialVersionUID:J = 0x1L

.field public static final theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IDREFType;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IDREFType;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IDREFType;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IDREFType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IDREFType;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    const-string v0, "IDREF"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NcnameType;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getIdType()I
    .registers 2

    const/4 v0, 0x2

    return v0
.end method

.method public readResolve()Ljava/lang/Object;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IDREFType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IDREFType;

    return-object v0
.end method
