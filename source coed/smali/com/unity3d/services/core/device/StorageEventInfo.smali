###### Class com.unity3d.services.core.device.StorageEventInfo (com.unity3d.services.core.device.StorageEventInfo)
.class public final Lcom/unity3d/services/core/device/StorageEventInfo;
.super Ljava/lang/Object;


# instance fields
.field private final eventType:Lcom/unity3d/services/core/device/StorageEvent;

.field private final storageType:Lcom/unity3d/services/core/device/StorageManager$StorageType;

.field private final value:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lcom/unity3d/services/core/device/StorageEvent;Lcom/unity3d/services/core/device/StorageManager$StorageType;Ljava/lang/Object;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/services/core/device/StorageEventInfo;->eventType:Lcom/unity3d/services/core/device/StorageEvent;

    iput-object p2, p0, Lcom/unity3d/services/core/device/StorageEventInfo;->storageType:Lcom/unity3d/services/core/device/StorageManager$StorageType;

    iput-object p3, p0, Lcom/unity3d/services/core/device/StorageEventInfo;->value:Ljava/lang/Object;

    return-void
.end method

.method public static synthetic copy$default(Lcom/unity3d/services/core/device/StorageEventInfo;Lcom/unity3d/services/core/device/StorageEvent;Lcom/unity3d/services/core/device/StorageManager$StorageType;Ljava/lang/Object;ILjava/lang/Object;)Lcom/unity3d/services/core/device/StorageEventInfo;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget-object p1, p0, Lcom/unity3d/services/core/device/StorageEventInfo;->eventType:Lcom/unity3d/services/core/device/StorageEvent;

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    iget-object p2, p0, Lcom/unity3d/services/core/device/StorageEventInfo;->storageType:Lcom/unity3d/services/core/device/StorageManager$StorageType;

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget-object p3, p0, Lcom/unity3d/services/core/device/StorageEventInfo;->value:Ljava/lang/Object;

    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Lcom/unity3d/services/core/device/StorageEventInfo;->copy(Lcom/unity3d/services/core/device/StorageEvent;Lcom/unity3d/services/core/device/StorageManager$StorageType;Ljava/lang/Object;)Lcom/unity3d/services/core/device/StorageEventInfo;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/unity3d/services/core/device/StorageEvent;
    .registers 2

    iget-object v0, p0, Lcom/unity3d/services/core/device/StorageEventInfo;->eventType:Lcom/unity3d/services/core/device/StorageEvent;

    return-object v0
.end method

.method public final component2()Lcom/unity3d/services/core/device/StorageManager$StorageType;
    .registers 2

    iget-object v0, p0, Lcom/unity3d/services/core/device/StorageEventInfo;->storageType:Lcom/unity3d/services/core/device/StorageManager$StorageType;

    return-object v0
.end method

.method public final component3()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lcom/unity3d/services/core/device/StorageEventInfo;->value:Ljava/lang/Object;

    return-object v0
.end method

.method public final copy(Lcom/unity3d/services/core/device/StorageEvent;Lcom/unity3d/services/core/device/StorageManager$StorageType;Ljava/lang/Object;)Lcom/unity3d/services/core/device/StorageEventInfo;
    .registers 5

    new-instance v0, Lcom/unity3d/services/core/device/StorageEventInfo;

    invoke-direct {v0, p1, p2, p3}, Lcom/unity3d/services/core/device/StorageEventInfo;-><init>(Lcom/unity3d/services/core/device/StorageEvent;Lcom/unity3d/services/core/device/StorageManager$StorageType;Ljava/lang/Object;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/unity3d/services/core/device/StorageEventInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/unity3d/services/core/device/StorageEventInfo;

    iget-object v1, p0, Lcom/unity3d/services/core/device/StorageEventInfo;->eventType:Lcom/unity3d/services/core/device/StorageEvent;

    iget-object v3, p1, Lcom/unity3d/services/core/device/StorageEventInfo;->eventType:Lcom/unity3d/services/core/device/StorageEvent;

    if-eq v1, v3, :cond_13

    return v2

    :cond_13
    iget-object v1, p0, Lcom/unity3d/services/core/device/StorageEventInfo;->storageType:Lcom/unity3d/services/core/device/StorageManager$StorageType;

    iget-object v3, p1, Lcom/unity3d/services/core/device/StorageEventInfo;->storageType:Lcom/unity3d/services/core/device/StorageManager$StorageType;

    if-eq v1, v3, :cond_1a

    return v2

    :cond_1a
    iget-object v1, p0, Lcom/unity3d/services/core/device/StorageEventInfo;->value:Ljava/lang/Object;

    iget-object p1, p1, Lcom/unity3d/services/core/device/StorageEventInfo;->value:Ljava/lang/Object;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_25

    return v2

    :cond_25
    return v0
.end method

.method public final getEventType()Lcom/unity3d/services/core/device/StorageEvent;
    .registers 2

    iget-object v0, p0, Lcom/unity3d/services/core/device/StorageEventInfo;->eventType:Lcom/unity3d/services/core/device/StorageEvent;

    return-object v0
.end method

.method public final getStorageType()Lcom/unity3d/services/core/device/StorageManager$StorageType;
    .registers 2

    iget-object v0, p0, Lcom/unity3d/services/core/device/StorageEventInfo;->storageType:Lcom/unity3d/services/core/device/StorageManager$StorageType;

    return-object v0
.end method

.method public final getValue()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lcom/unity3d/services/core/device/StorageEventInfo;->value:Ljava/lang/Object;

    return-object v0
.end method

.method public hashCode()I
    .registers 3

    iget-object v0, p0, Lcom/unity3d/services/core/device/StorageEventInfo;->eventType:Lcom/unity3d/services/core/device/StorageEvent;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/unity3d/services/core/device/StorageEventInfo;->storageType:Lcom/unity3d/services/core/device/StorageManager$StorageType;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/unity3d/services/core/device/StorageEventInfo;->value:Ljava/lang/Object;

    if-nez v0, :cond_17

    const/4 v0, 0x0

    goto :goto_1b

    :cond_17
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_1b
    add-int/2addr v1, v0

    return v1
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "StorageEventInfo(eventType="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/unity3d/services/core/device/StorageEventInfo;->eventType:Lcom/unity3d/services/core/device/StorageEvent;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", storageType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/unity3d/services/core/device/StorageEventInfo;->storageType:Lcom/unity3d/services/core/device/StorageManager$StorageType;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", value="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/unity3d/services/core/device/StorageEventInfo;->value:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
