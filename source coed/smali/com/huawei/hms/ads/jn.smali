###### Class com.huawei.hms.ads.jn (com.huawei.hms.ads.jn)
.class public Lcom/huawei/hms/ads/jn;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/hardware/SensorEventListener;


# static fields
.field private static final Code:Ljava/lang/String; = "RotateDetector"


# instance fields
.field private final B:[F

.field private C:[F

.field private I:Landroid/hardware/Sensor;

.field private V:Landroid/hardware/SensorManager;

.field private Z:Lcom/huawei/hms/ads/jn$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x10

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/huawei/hms/ads/jn;->B:[F

    const/4 v1, 0x3

    new-array v1, v1, [F

    iput-object v1, p0, Lcom/huawei/hms/ads/jn;->C:[F

    const-string v1, "sensor"

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/SensorManager;

    iput-object p1, p0, Lcom/huawei/hms/ads/jn;->V:Landroid/hardware/SensorManager;

    const/16 v1, 0xf

    invoke-virtual {p1, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/jn;->I:Landroid/hardware/Sensor;

    const/4 p1, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    aput v1, v0, p1

    const/4 p1, 0x4

    aput v1, v0, p1

    const/16 p1, 0x8

    aput v1, v0, p1

    const/16 p1, 0xc

    aput v1, v0, p1

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/jn;->V:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lcom/huawei/hms/ads/jn;->I:Landroid/hardware/Sensor;

    const/4 v2, 0x3

    invoke-virtual {v0, p0, v1, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/jn$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/jn;->Z:Lcom/huawei/hms/ads/jn$a;

    return-void
.end method

.method public V()V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/huawei/hms/ads/jn;->V:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lcom/huawei/hms/ads/jn;->I:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_8

    return-void

    :catchall_8
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "RotateDetector"

    const-string v2, "unregister err: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .registers 3

    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .registers 11

    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    const/16 v1, 0xf

    if-ne v0, v1, :cond_60

    iget-object v0, p0, Lcom/huawei/hms/ads/jn;->B:[F

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    invoke-static {v0, p1}, Landroid/hardware/SensorManager;->getRotationMatrixFromVector([F[F)V

    iget-object p1, p0, Lcom/huawei/hms/ads/jn;->B:[F

    iget-object v0, p0, Lcom/huawei/hms/ads/jn;->C:[F

    invoke-static {p1, v0}, Landroid/hardware/SensorManager;->getOrientation([F[F)[F

    iget-object p1, p0, Lcom/huawei/hms/ads/jn;->C:[F

    const/4 v0, 0x0

    aget p1, p1, v0

    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v7

    iget-object p1, p0, Lcom/huawei/hms/ads/jn;->C:[F

    const/4 v0, 0x1

    aget p1, p1, v0

    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v3

    iget-object p1, p0, Lcom/huawei/hms/ads/jn;->C:[F

    const/4 v0, 0x2

    aget p1, p1, v0

    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v5

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "degree x: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v0, " y: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v0, " z: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "RotateDetector"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/jn;->Z:Lcom/huawei/hms/ads/jn$a;

    if-eqz v2, :cond_60

    invoke-interface/range {v2 .. v8}, Lcom/huawei/hms/ads/jn$a;->Code(DDD)V

    :cond_60
    return-void
.end method

###### Class com.huawei.hms.ads.jn.a (com.huawei.hms.ads.jn$a)
.class public interface abstract Lcom/huawei/hms/ads/jn$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract Code(DDD)V
.end method
