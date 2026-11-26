###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.QnameValueType (com.ctc.wstx.shaded.msv_core.datatype.xsd.QnameValueType)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameValueType;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public final localPart:Ljava/lang/String;

.field public final namespaceURI:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameValueType;->namespaceURI:Ljava/lang/String;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameValueType;->localPart:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x0

    if-eqz p1, :cond_20

    instance-of v1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameValueType;

    if-nez v1, :cond_8

    goto :goto_20

    :cond_8
    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameValueType;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameValueType;->namespaceURI:Ljava/lang/String;

    iget-object v2, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameValueType;->namespaceURI:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameValueType;->localPart:Ljava/lang/String;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameValueType;->localPart:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_20

    const/4 p1, 0x1

    return p1

    :cond_20
    :goto_20
    return v0
.end method

.method public hashCode()I
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameValueType;->namespaceURI:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameValueType;->localPart:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameValueType;->namespaceURI:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameValueType;->localPart:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
