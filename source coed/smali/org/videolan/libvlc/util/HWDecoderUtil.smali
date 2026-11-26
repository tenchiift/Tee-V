###### Class org.videolan.libvlc.util.HWDecoderUtil (org.videolan.libvlc.util.HWDecoderUtil)
.class public Lorg/videolan/libvlc/util/HWDecoderUtil;
.super Ljava/lang/Object;


# static fields
.field private static final sAudioOutputBySOCList:[Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutputBySOC;

.field private static final sBlacklistedDecoderBySOCList:[Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;

.field private static final sDecoderBySOCList:[Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;

.field private static final sSystemPropertyMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 29

    new-instance v0, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;

    sget-object v1, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;->NONE:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    const-string v2, "ro.product.board"

    const-string v3, "MSM8225"

    invoke-direct {v0, v2, v3, v1}, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;)V

    new-instance v3, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;

    const-string v4, "hawaii"

    invoke-direct {v3, v2, v4, v1}, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;)V

    const/4 v2, 0x2

    new-array v4, v2, [Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    const/4 v0, 0x1

    aput-object v3, v4, v0

    sput-object v4, Lorg/videolan/libvlc/util/HWDecoderUtil;->sBlacklistedDecoderBySOCList:[Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;

    new-instance v3, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;

    const-string v4, "SEMC"

    const-string v6, "ro.product.brand"

    invoke-direct {v3, v6, v4, v1}, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;)V

    new-instance v4, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;

    const-string v7, "msm7627"

    const-string v8, "ro.board.platform"

    invoke-direct {v4, v8, v7, v1}, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;)V

    new-instance v1, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;

    sget-object v7, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;->MEDIACODEC:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    const-string v9, "Amazon"

    invoke-direct {v1, v6, v9, v7}, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;)V

    new-instance v10, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;

    sget-object v11, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;->OMX:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    const-string v12, "omap3"

    invoke-direct {v10, v8, v12, v11}, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;)V

    new-instance v12, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;

    const-string v13, "rockchip"

    invoke-direct {v12, v8, v13, v11}, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;)V

    new-instance v13, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;

    const-string v14, "rk29"

    invoke-direct {v13, v8, v14, v11}, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;)V

    new-instance v14, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;

    const-string v15, "msm7630"

    invoke-direct {v14, v8, v15, v11}, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;)V

    new-instance v15, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;

    const/16 v16, 0x1

    const-string v0, "s5pc"

    invoke-direct {v15, v8, v0, v11}, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;)V

    new-instance v0, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;

    const/16 v17, 0x0

    const-string v5, "montblanc"

    invoke-direct {v0, v8, v5, v11}, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;)V

    new-instance v5, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;

    const/16 v18, 0x2

    const-string v2, "exdroid"

    invoke-direct {v5, v8, v2, v11}, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;)V

    new-instance v2, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;

    move-object/from16 v19, v0

    const-string v0, "sun6i"

    invoke-direct {v2, v8, v0, v11}, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;)V

    new-instance v0, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;

    const-string v11, "exynos4"

    invoke-direct {v0, v8, v11, v7}, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;)V

    new-instance v7, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;

    sget-object v11, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;->ALL:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    move-object/from16 v20, v0

    const-string v0, "omap4"

    invoke-direct {v7, v8, v0, v11}, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;)V

    new-instance v0, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;

    move-object/from16 v21, v1

    const-string v1, "tegra"

    invoke-direct {v0, v8, v1, v11}, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;)V

    new-instance v1, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;

    move-object/from16 v22, v0

    const-string v0, "tegra3"

    invoke-direct {v1, v8, v0, v11}, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;)V

    new-instance v0, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;

    move-object/from16 v23, v1

    const-string v1, "msm8660"

    invoke-direct {v0, v8, v1, v11}, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;)V

    new-instance v1, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;

    move-object/from16 v24, v0

    const-string v0, "exynos5"

    invoke-direct {v1, v8, v0, v11}, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;)V

    new-instance v0, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;

    move-object/from16 v25, v1

    const-string v1, "rk30"

    invoke-direct {v0, v8, v1, v11}, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;)V

    new-instance v1, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;

    move-object/from16 v26, v0

    const-string v0, "rk31"

    invoke-direct {v1, v8, v0, v11}, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;)V

    new-instance v0, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;

    move-object/from16 v27, v1

    const-string v1, "mv88de3100"

    invoke-direct {v0, v8, v1, v11}, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;)V

    new-instance v1, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;

    const-string v8, "ro.hardware"

    move-object/from16 v28, v0

    const-string v0, "mt83"

    invoke-direct {v1, v8, v0, v11}, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;)V

    const/16 v0, 0x15

    new-array v0, v0, [Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;

    aput-object v3, v0, v17

    aput-object v4, v0, v16

    aput-object v21, v0, v18

    const/4 v3, 0x3

    aput-object v10, v0, v3

    const/4 v3, 0x4

    aput-object v12, v0, v3

    const/4 v3, 0x5

    aput-object v13, v0, v3

    const/4 v3, 0x6

    aput-object v14, v0, v3

    const/4 v3, 0x7

    aput-object v15, v0, v3

    const/16 v3, 0x8

    aput-object v19, v0, v3

    const/16 v3, 0x9

    aput-object v5, v0, v3

    const/16 v3, 0xa

    aput-object v2, v0, v3

    const/16 v2, 0xb

    aput-object v20, v0, v2

    const/16 v2, 0xc

    aput-object v7, v0, v2

    const/16 v2, 0xd

    aput-object v22, v0, v2

    const/16 v2, 0xe

    aput-object v23, v0, v2

    const/16 v2, 0xf

    aput-object v24, v0, v2

    const/16 v2, 0x10

    aput-object v25, v0, v2

    const/16 v2, 0x11

    aput-object v26, v0, v2

    const/16 v2, 0x12

    aput-object v27, v0, v2

    const/16 v2, 0x13

    aput-object v28, v0, v2

    const/16 v2, 0x14

    aput-object v1, v0, v2

    sput-object v0, Lorg/videolan/libvlc/util/HWDecoderUtil;->sDecoderBySOCList:[Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;

    new-instance v0, Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutputBySOC;

    sget-object v1, Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;->OPENSLES:Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;

    invoke-direct {v0, v6, v9, v1}, Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutputBySOC;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;)V

    new-instance v2, Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutputBySOC;

    const-string v3, "ro.product.manufacturer"

    invoke-direct {v2, v3, v9, v1}, Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutputBySOC;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;)V

    const/4 v1, 0x2

    new-array v1, v1, [Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutputBySOC;

    aput-object v0, v1, v17

    aput-object v2, v1, v16

    sput-object v1, Lorg/videolan/libvlc/util/HWDecoderUtil;->sAudioOutputBySOCList:[Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutputBySOC;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/videolan/libvlc/util/HWDecoderUtil;->sSystemPropertyMap:Ljava/util/HashMap;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAudioOutputFromDevice()Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;
    .registers 6

    sget-object v0, Lorg/videolan/libvlc/util/HWDecoderUtil;->sAudioOutputBySOCList:[Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutputBySOC;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_1e

    aget-object v3, v0, v2

    iget-object v4, v3, Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutputBySOC;->key:Ljava/lang/String;

    invoke-static {v4}, Lorg/videolan/libvlc/util/HWDecoderUtil;->getSystemPropertyCached(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1b

    iget-object v5, v3, Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutputBySOC;->value:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1b

    iget-object v0, v3, Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutputBySOC;->aout:Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;

    return-object v0

    :cond_1b
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_1e
    sget-object v0, Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;->ALL:Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;

    return-object v0
.end method

.method public static getDecoderFromDevice()Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;
    .registers 7

    sget-object v0, Lorg/videolan/libvlc/util/HWDecoderUtil;->sBlacklistedDecoderBySOCList:[Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_5
    if-ge v3, v1, :cond_1f

    aget-object v4, v0, v3

    iget-object v5, v4, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;->key:Ljava/lang/String;

    invoke-static {v5}, Lorg/videolan/libvlc/util/HWDecoderUtil;->getSystemPropertyCached(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1c

    iget-object v6, v4, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;->value:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1c

    iget-object v0, v4, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;->dec:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    return-object v0

    :cond_1c
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_1f
    sget-boolean v0, Lorg/videolan/libvlc/util/AndroidUtil;->isJellyBeanMR2OrLater:Z

    if-eqz v0, :cond_26

    sget-object v0, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;->ALL:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    return-object v0

    :cond_26
    sget-object v0, Lorg/videolan/libvlc/util/HWDecoderUtil;->sDecoderBySOCList:[Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;

    array-length v1, v0

    :goto_29
    if-ge v2, v1, :cond_43

    aget-object v3, v0, v2

    iget-object v4, v3, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;->key:Ljava/lang/String;

    invoke-static {v4}, Lorg/videolan/libvlc/util/HWDecoderUtil;->getSystemPropertyCached(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_40

    iget-object v5, v3, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;->value:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_40

    iget-object v0, v3, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;->dec:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    return-object v0

    :cond_40
    add-int/lit8 v2, v2, 0x1

    goto :goto_29

    :cond_43
    sget-object v0, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;->UNKNOWN:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    return-object v0
.end method

.method private static getSystemProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    :try_start_0
    invoke-static {}, Ljava/lang/ClassLoader;->getSystemClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-string v1, "android.os.SystemProperties"

    invoke-virtual {v0, v1}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const-string v3, "get"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p0, v1, v4

    aput-object p1, v1, v5

    invoke-virtual {v2, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_27} :catch_28

    return-object p0

    :catch_28
    return-object p1
.end method

.method private static getSystemPropertyCached(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    sget-object v0, Lorg/videolan/libvlc/util/HWDecoderUtil;->sSystemPropertyMap:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_13

    const-string v1, "none"

    invoke-static {p0, v1}, Lorg/videolan/libvlc/util/HWDecoderUtil;->getSystemProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_13
    return-object v1
.end method

###### Class org.videolan.libvlc.util.HWDecoderUtil.AudioOutput (org.videolan.libvlc.util.HWDecoderUtil$AudioOutput)
.class public final enum Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "AudioOutput"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;

.field public static final enum ALL:Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;

.field public static final enum AUDIOTRACK:Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;

.field public static final enum OPENSLES:Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;


# direct methods
.method private static synthetic $values()[Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;
    .registers 3

    const/4 v0, 0x3

    new-array v0, v0, [Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;

    sget-object v1, Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;->OPENSLES:Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;->AUDIOTRACK:Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;->ALL:Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;

    const-string v1, "OPENSLES"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;->OPENSLES:Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;

    new-instance v0, Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;

    const-string v1, "AUDIOTRACK"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;->AUDIOTRACK:Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;

    new-instance v0, Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;

    const-string v1, "ALL"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;->ALL:Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;

    invoke-static {}, Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;->$values()[Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;

    move-result-object v0

    sput-object v0, Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;->$VALUES:[Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;
    .registers 2

    const-class v0, Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;

    return-object p0
.end method

.method public static values()[Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;
    .registers 1

    sget-object v0, Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;->$VALUES:[Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;

    invoke-virtual {v0}, [Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;

    return-object v0
.end method

###### Class org.videolan.libvlc.util.HWDecoderUtil.AudioOutputBySOC (org.videolan.libvlc.util.HWDecoderUtil$AudioOutputBySOC)
.class Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutputBySOC;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AudioOutputBySOC"
.end annotation


# instance fields
.field public final aout:Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;

.field public final key:Ljava/lang/String;

.field public final value:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutputBySOC;->key:Ljava/lang/String;

    iput-object p2, p0, Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutputBySOC;->value:Ljava/lang/String;

    iput-object p3, p0, Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutputBySOC;->aout:Lorg/videolan/libvlc/util/HWDecoderUtil$AudioOutput;

    return-void
.end method

###### Class org.videolan.libvlc.util.HWDecoderUtil.Decoder (org.videolan.libvlc.util.HWDecoderUtil$Decoder)
.class public final enum Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Decoder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

.field public static final enum ALL:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

.field public static final enum MEDIACODEC:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

.field public static final enum NONE:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

.field public static final enum OMX:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

.field public static final enum UNKNOWN:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;


# direct methods
.method private static synthetic $values()[Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;
    .registers 3

    const/4 v0, 0x5

    new-array v0, v0, [Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    sget-object v1, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;->UNKNOWN:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;->NONE:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;->OMX:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;->MEDIACODEC:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sget-object v1, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;->ALL:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;->UNKNOWN:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    new-instance v0, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    const-string v1, "NONE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;->NONE:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    new-instance v0, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    const-string v1, "OMX"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;->OMX:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    new-instance v0, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    const-string v1, "MEDIACODEC"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;->MEDIACODEC:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    new-instance v0, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    const-string v1, "ALL"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;->ALL:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    invoke-static {}, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;->$values()[Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    move-result-object v0

    sput-object v0, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;->$VALUES:[Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;
    .registers 2

    const-class v0, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    return-object p0
.end method

.method public static values()[Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;
    .registers 1

    sget-object v0, Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;->$VALUES:[Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    invoke-virtual {v0}, [Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    return-object v0
.end method

###### Class org.videolan.libvlc.util.HWDecoderUtil.DecoderBySOC (org.videolan.libvlc.util.HWDecoderUtil$DecoderBySOC)
.class Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DecoderBySOC"
.end annotation


# instance fields
.field public final dec:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

.field public final key:Ljava/lang/String;

.field public final value:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;->key:Ljava/lang/String;

    iput-object p2, p0, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;->value:Ljava/lang/String;

    iput-object p3, p0, Lorg/videolan/libvlc/util/HWDecoderUtil$DecoderBySOC;->dec:Lorg/videolan/libvlc/util/HWDecoderUtil$Decoder;

    return-void
.end method
