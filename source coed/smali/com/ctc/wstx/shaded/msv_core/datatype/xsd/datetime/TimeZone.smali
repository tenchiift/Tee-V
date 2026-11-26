###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.TimeZone (com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.TimeZone)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/TimeZone;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field public static final MISSING:Ljava/util/TimeZone;

.field public static final ZERO:Ljava/util/TimeZone;

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public minutes:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/TimeZone$JavaZeroTimeZone;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/TimeZone$JavaZeroTimeZone;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/TimeZone;->ZERO:Ljava/util/TimeZone;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/TimeZone$JavaMissingTimeZone;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/TimeZone$JavaMissingTimeZone;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/TimeZone;->MISSING:Ljava/util/TimeZone;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private readResolve()Ljava/lang/Object;
    .registers 4

    new-instance v0, Ljava/util/SimpleTimeZone;

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/TimeZone;->minutes:I

    const v2, 0xea60

    mul-int v1, v1, v2

    const-string v2, ""

    invoke-direct {v0, v1, v2}, Ljava/util/SimpleTimeZone;-><init>(ILjava/lang/String;)V

    return-object v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.TimeZone.JavaMissingTimeZone (com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.TimeZone$JavaMissingTimeZone)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/TimeZone$JavaMissingTimeZone;
.super Ljava/util/SimpleTimeZone;

# interfaces
.implements Ljava/io/Serializable;
.implements Lj$/util/TimeZoneRetargetInterface;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "JavaMissingTimeZone"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const-string v1, "XSD missing timezone"

    invoke-direct {p0, v0, v1}, Ljava/util/SimpleTimeZone;-><init>(ILjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public readResolve()Ljava/lang/Object;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/TimeZone;->MISSING:Ljava/util/TimeZone;

    return-object v0
.end method

.method public synthetic toZoneId()Lj$/time/ZoneId;
    .registers 2

    invoke-static {p0}, Lj$/util/DesugarTimeZone;->toZoneId(Ljava/util/TimeZone;)Lj$/time/ZoneId;

    move-result-object v0

    return-object v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.TimeZone.JavaZeroTimeZone (com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.TimeZone$JavaZeroTimeZone)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/TimeZone$JavaZeroTimeZone;
.super Ljava/util/SimpleTimeZone;

# interfaces
.implements Ljava/io/Serializable;
.implements Lj$/util/TimeZoneRetargetInterface;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "JavaZeroTimeZone"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const-string v1, "XSD \'Z\' timezone"

    invoke-direct {p0, v0, v1}, Ljava/util/SimpleTimeZone;-><init>(ILjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public readResolve()Ljava/lang/Object;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/TimeZone;->ZERO:Ljava/util/TimeZone;

    return-object v0
.end method

.method public synthetic toZoneId()Lj$/time/ZoneId;
    .registers 2

    invoke-static {p0}, Lj$/util/DesugarTimeZone;->toZoneId(Ljava/util/TimeZone;)Lj$/time/ZoneId;

    move-result-object v0

    return-object v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.TimeZone.ZeroTimeZone (com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.TimeZone$ZeroTimeZone)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/TimeZone$ZeroTimeZone;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/TimeZone;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ZeroTimeZone"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/TimeZone;-><init>()V

    return-void
.end method


# virtual methods
.method public readResolve()Ljava/lang/Object;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/TimeZone;->ZERO:Ljava/util/TimeZone;

    return-object v0
.end method
