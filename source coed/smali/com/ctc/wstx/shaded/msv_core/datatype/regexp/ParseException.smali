###### Class com.ctc.wstx.shaded.msv_core.datatype.regexp.ParseException (com.ctc.wstx.shaded.msv_core.datatype.regexp.ParseException)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
.super Ljava/lang/RuntimeException;


# instance fields
.field location:I


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    iput p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;->location:I

    return-void
.end method


# virtual methods
.method public getLocation()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;->location:I

    return v0
.end method
