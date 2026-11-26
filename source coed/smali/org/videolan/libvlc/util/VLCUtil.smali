###### Class org.videolan.libvlc.util.VLCUtil (org.videolan.libvlc.util.VLCUtil)
.class public Lorg/videolan/libvlc/util/VLCUtil;
.super Ljava/lang/Object;


# static fields
.field private static final CPU_archs:[Ljava/lang/String;

.field private static final ELF_HEADER_SIZE:I = 0x34

.field private static final EM_386:I = 0x3

.field private static final EM_AARCH64:I = 0xb7

.field private static final EM_ARM:I = 0x28

.field private static final EM_MIPS:I = 0x8

.field private static final EM_X86_64:I = 0x3e

.field private static final SECTION_HEADER_SIZE:I = 0x28

.field private static final SHT_ARM_ATTRIBUTES:I = 0x70000003

.field public static final TAG:Ljava/lang/String; = "VLC/LibVLC/Util"

.field private static final URI_AUTHORIZED_CHARS:Ljava/lang/String; = "\'()*"

.field private static errorMsg:Ljava/lang/String;

.field private static isCompatible:Z

.field private static machineSpecs:Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;


# direct methods
.method static constructor <clinit>()V
    .registers 15

    const-string v13, "*v7E-M"

    const-string v14, "*v8"

    const-string v0, "*Pre-v4"

    const-string v1, "*v4"

    const-string v2, "*v4T"

    const-string v3, "v5T"

    const-string v4, "v5TE"

    const-string v5, "v5TEJ"

    const-string v6, "v6"

    const-string v7, "v6KZ"

    const-string v8, "v6T2"

    const-string v9, "v6K"

    const-string v10, "v7"

    const-string v11, "*v6-M"

    const-string v12, "*v6S-M"

    filled-new-array/range {v0 .. v14}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/videolan/libvlc/util/VLCUtil;->CPU_archs:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static UriFromMrl(Ljava/lang/String;)Landroid/net/Uri;
    .registers 8

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    const/4 v2, 0x2

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    :goto_12
    array-length v3, p0

    if-ge v1, v3, :cond_43

    aget-char v3, p0, v1

    const/16 v4, 0x25

    if-ne v3, v4, :cond_3d

    array-length v4, p0

    sub-int/2addr v4, v1

    const/4 v5, 0x3

    if-lt v4, v5, :cond_3d

    :try_start_20
    new-instance v4, Ljava/lang/String;

    add-int/lit8 v5, v1, 0x1

    invoke-direct {v4, p0, v5, v2}, Ljava/lang/String;-><init>([CII)V

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v4

    const-string v5, "\'()*"

    invoke-virtual {v5, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_3d

    int-to-char v4, v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_3a
    .catch Ljava/lang/NumberFormatException; {:try_start_20 .. :try_end_3a} :catch_3d

    add-int/lit8 v1, v1, 0x2

    goto :goto_40

    :catch_3d
    :cond_3d
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_40
    add-int/lit8 v1, v1, 0x1

    goto :goto_12

    :cond_43
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method private static close(Ljava/io/Closeable;)V
    .registers 1

    if-eqz p0, :cond_5

    :try_start_2
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_5} :catch_5

    :catch_5
    :cond_5
    return-void
.end method

.method public static encodeVLCString(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    array-length v1, p0

    const/4 v2, 0x0

    :goto_e
    if-ge v2, v1, :cond_2e

    aget-char v3, p0, v2

    const-string v4, "\'()*"

    invoke-virtual {v4, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_28

    const-string v4, "%"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2b

    :cond_28
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_2b
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :cond_2e
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static encodeVLCUri(Landroid/net/Uri;)Ljava/lang/String;
    .registers 1

    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/videolan/libvlc/util/VLCUtil;->encodeVLCString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getABIList()[Ljava/lang/String;
    .registers 2

    sget-object v0, Landroid/os/Build;->CPU_ABI:Ljava/lang/String;

    sget-object v1, Landroid/os/Build;->CPU_ABI2:Ljava/lang/String;

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getABIList21()[Ljava/lang/String;
    .registers 2
    .annotation build Landroid/annotation/TargetApi;
        value = 0x15
    .end annotation

    sget-object v0, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    if-eqz v0, :cond_9

    array-length v1, v0

    if-nez v1, :cond_8

    goto :goto_9

    :cond_8
    return-object v0

    :cond_9
    :goto_9
    invoke-static {}, Lorg/videolan/libvlc/util/VLCUtil;->getABIList()[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getErrorMsg()Ljava/lang/String;
    .registers 1

    sget-object v0, Lorg/videolan/libvlc/util/VLCUtil;->errorMsg:Ljava/lang/String;

    return-object v0
.end method

.method public static getMachineSpecs()Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;
    .registers 1

    sget-object v0, Lorg/videolan/libvlc/util/VLCUtil;->machineSpecs:Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;

    return-object v0
.end method

.method private static getString(Ljava/nio/ByteBuffer;)Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/nio/Buffer;->limit()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    :goto_9
    invoke-virtual {p0}, Ljava/nio/Buffer;->remaining()I

    move-result v1

    if-lez v1, :cond_1b

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    int-to-char v1, v1

    if-nez v1, :cond_17

    goto :goto_1b

    :cond_17
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_9

    :cond_1b
    :goto_1b
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getUleb128(Ljava/nio/ByteBuffer;)I
    .registers 4

    const/4 v0, 0x0

    :cond_1
    shl-int/lit8 v0, v0, 0x7

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit8 v2, v1, 0x7f

    or-int/2addr v0, v2

    and-int/lit16 v1, v1, 0x80

    if-gtz v1, :cond_1

    return v0
.end method

.method public static hasCompatibleCPU(Landroid/content/Context;)Z
    .registers 25

    sget-object v0, Lorg/videolan/libvlc/util/VLCUtil;->errorMsg:Ljava/lang/String;

    if-nez v0, :cond_2fb

    sget-boolean v0, Lorg/videolan/libvlc/util/VLCUtil;->isCompatible:Z

    if-eqz v0, :cond_a

    goto/16 :goto_2fb

    :cond_a
    invoke-static {}, Lorg/videolan/libvlc/util/VLCUtil;->getABIList21()[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_15
    const-string v9, "x86"

    if-ge v3, v1, :cond_52

    aget-object v11, v0, v3

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_23

    const/4 v7, 0x1

    goto :goto_4f

    :cond_23
    const-string v9, "x86_64"

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2e

    const/4 v7, 0x1

    :goto_2c
    const/4 v8, 0x1

    goto :goto_4f

    :cond_2e
    const-string v9, "armeabi-v7a"

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_39

    const/4 v5, 0x1

    const/4 v6, 0x1

    goto :goto_4f

    :cond_39
    const-string v9, "armeabi"

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_43

    const/4 v5, 0x1

    goto :goto_4f

    :cond_43
    const-string v9, "arm64-v8a"

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4f

    const/4 v4, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x1

    goto :goto_2c

    :cond_4f
    :goto_4f
    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    :cond_52
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    invoke-static {v0}, Lorg/videolan/libvlc/util/VLCUtil;->searchLibrary(Landroid/content/pm/ApplicationInfo;)Ljava/io/File;

    move-result-object v0

    const/16 v1, 0x28

    const-string v11, "VLC/LibVLC/Util"

    if-eqz v0, :cond_dc

    invoke-static {v0}, Lorg/videolan/libvlc/util/VLCUtil;->readLib(Ljava/io/File;)Lorg/videolan/libvlc/util/VLCUtil$ElfData;

    move-result-object v0

    if-eqz v0, :cond_d9

    iget v12, v0, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->e_machine:I

    const/4 v13, 0x3

    if-eq v12, v13, :cond_72

    const/16 v13, 0x3e

    if-ne v12, v13, :cond_70

    goto :goto_72

    :cond_70
    const/4 v13, 0x0

    goto :goto_73

    :cond_72
    :goto_72
    const/4 v13, 0x1

    :goto_73
    if-eq v12, v1, :cond_7c

    const/16 v14, 0xb7

    if-ne v12, v14, :cond_7a

    goto :goto_7c

    :cond_7a
    const/4 v14, 0x0

    goto :goto_7d

    :cond_7c
    :goto_7c
    const/4 v14, 0x1

    :goto_7d
    const/16 v15, 0x8

    if-ne v12, v15, :cond_83

    const/4 v12, 0x1

    goto :goto_84

    :cond_83
    const/4 v12, 0x0

    :goto_84
    iget-boolean v15, v0, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->is64bits:Z

    const/16 v16, 0x0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ELF ABI = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v14, :cond_94

    const-string v9, "arm"

    goto :goto_99

    :cond_94
    if-eqz v13, :cond_97

    goto :goto_99

    :cond_97
    const-string v9, "mips"

    :goto_99
    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v15, :cond_a6

    const-string v3, "64bits"

    goto :goto_a8

    :cond_a6
    const-string v3, "32bits"

    :goto_a8
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v11, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ELF arch = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v0, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->att_arch:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v11, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ELF fpu = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v3, v0, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->att_fpu:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v11, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_e7

    :cond_d9
    :goto_d9
    const/16 v16, 0x0

    goto :goto_de

    :cond_dc
    const/4 v0, 0x0

    goto :goto_d9

    :goto_de
    const-string v2, "WARNING: Unable to read libvlcjni.so; cannot check device ABI!"

    invoke-static {v11, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_e7
    :try_start_e7
    new-instance v3, Ljava/io/FileReader;

    const-string v9, "/proc/cpuinfo"

    invoke-direct {v3, v9}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V
    :try_end_ee
    .catch Ljava/io/IOException; {:try_start_e7 .. :try_end_ee} :catch_1ec
    .catchall {:try_start_e7 .. :try_end_ee} :catchall_1e9

    :try_start_ee
    new-instance v9, Ljava/io/BufferedReader;

    invoke-direct {v9, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_f3
    .catch Ljava/io/IOException; {:try_start_ee .. :try_end_f3} :catch_1d9
    .catchall {:try_start_ee .. :try_end_f3} :catchall_1d5

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/high16 v22, -0x40800000    # -1.0f

    :goto_ff
    :try_start_ff
    invoke-virtual {v9}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2
    :try_end_103
    .catch Ljava/io/IOException; {:try_start_ff .. :try_end_103} :catch_1c6
    .catchall {:try_start_ff .. :try_end_103} :catchall_156

    if-eqz v2, :cond_1c6

    const/16 v23, 0x1

    :try_start_107
    const-string v10, "AArch64"

    invoke-virtual {v2, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_112

    :goto_10f
    const/4 v5, 0x1

    const/4 v6, 0x1

    goto :goto_165

    :cond_112
    const-string v10, "ARMv7"

    invoke-virtual {v2, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_11b

    goto :goto_10f

    :cond_11b
    const-string v10, "ARMv6"

    invoke-virtual {v2, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_125

    const/4 v5, 0x1

    goto :goto_165

    :cond_125
    const-string v10, "clflush size"

    invoke-virtual {v2, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_12f

    :goto_12d
    const/4 v7, 0x1

    goto :goto_165

    :cond_12f
    const-string v10, "GenuineIntel"

    invoke-virtual {v2, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_138

    goto :goto_12d

    :cond_138
    const-string v10, "placeholder"

    invoke-virtual {v2, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_143

    const/16 v17, 0x1

    goto :goto_165

    :cond_143
    const-string v10, "CPU implementer"

    invoke-virtual {v2, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_15b

    const-string v10, "0x69"

    invoke-virtual {v2, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_15b

    const/16 v18, 0x1

    goto :goto_165

    :catchall_156
    move-exception v0

    move-object v1, v3

    move-object v3, v9

    goto/16 :goto_1f0

    :cond_15b
    const-string v10, "microsecond timers"

    invoke-virtual {v2, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_165

    const/16 v20, 0x1

    :cond_165
    :goto_165
    const-string v10, "neon"

    invoke-virtual {v2, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_175

    const-string v10, "asimd"

    invoke-virtual {v2, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_176

    :cond_175
    const/4 v4, 0x1

    :cond_176
    const-string v10, "vfp"

    invoke-virtual {v2, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_18e

    const-string v10, "Features"

    invoke-virtual {v2, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_190

    const-string v10, "fp"

    invoke-virtual {v2, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_190

    :cond_18e
    const/16 v21, 0x1

    :cond_190
    const-string v10, "processor"

    invoke-virtual {v2, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_19a

    add-int/lit8 v19, v19, 0x1

    :cond_19a
    const/4 v10, 0x0

    cmpg-float v10, v22, v10

    if-gez v10, :cond_1c2

    sget-object v10, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v2, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    const-string v1, "bogomips"

    invoke-virtual {v10, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1c2

    const-string v1, ":"

    invoke-virtual {v2, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1
    :try_end_1b3
    .catch Ljava/io/IOException; {:try_start_107 .. :try_end_1b3} :catch_1c8
    .catchall {:try_start_107 .. :try_end_1b3} :catchall_156

    :try_start_1b3
    aget-object v1, v1, v23

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1
    :try_end_1bd
    .catch Ljava/lang/NumberFormatException; {:try_start_1b3 .. :try_end_1bd} :catch_1c0
    .catch Ljava/io/IOException; {:try_start_1b3 .. :try_end_1bd} :catch_1c8
    .catchall {:try_start_1b3 .. :try_end_1bd} :catchall_156

    move/from16 v22, v1

    goto :goto_1c2

    :catch_1c0
    const/high16 v22, -0x40800000    # -1.0f

    :cond_1c2
    :goto_1c2
    const/16 v1, 0x28

    goto/16 :goto_ff

    :catch_1c6
    :cond_1c6
    const/16 v23, 0x1

    :catch_1c8
    :goto_1c8
    invoke-static {v9}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    invoke-static {v3}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    move/from16 v1, v20

    move/from16 v2, v21

    move/from16 v3, v22

    goto :goto_1f7

    :catchall_1d5
    move-exception v0

    move-object v1, v3

    :goto_1d7
    const/4 v3, 0x0

    goto :goto_1f0

    :catch_1d9
    const/16 v23, 0x1

    :goto_1db
    const/4 v9, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/high16 v22, -0x40800000    # -1.0f

    goto :goto_1c8

    :catchall_1e9
    move-exception v0

    const/4 v1, 0x0

    goto :goto_1d7

    :catch_1ec
    const/16 v23, 0x1

    const/4 v3, 0x0

    goto :goto_1db

    :goto_1f0
    invoke-static {v3}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    invoke-static {v1}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    throw v0

    :goto_1f7
    if-nez v19, :cond_1fb

    const/4 v9, 0x1

    goto :goto_1fd

    :cond_1fb
    move/from16 v9, v19

    :goto_1fd
    sput-boolean v23, Lorg/videolan/libvlc/util/VLCUtil;->isCompatible:Z

    if-eqz v0, :cond_277

    if-eqz v13, :cond_211

    if-nez v7, :cond_211

    if-eqz v17, :cond_20a

    if-eqz v18, :cond_20a

    goto :goto_21b

    :cond_20a
    const-string v10, "x86 build on non-x86 device"

    sput-object v10, Lorg/videolan/libvlc/util/VLCUtil;->errorMsg:Ljava/lang/String;

    sput-boolean v16, Lorg/videolan/libvlc/util/VLCUtil;->isCompatible:Z

    goto :goto_21b

    :cond_211
    if-eqz v14, :cond_21b

    if-nez v5, :cond_21b

    const-string v10, "ARM build on non ARM device"

    sput-object v10, Lorg/videolan/libvlc/util/VLCUtil;->errorMsg:Ljava/lang/String;

    sput-boolean v16, Lorg/videolan/libvlc/util/VLCUtil;->isCompatible:Z

    :cond_21b
    :goto_21b
    if-eqz v12, :cond_226

    if-nez v1, :cond_226

    const-string v10, "MIPS build on non-MIPS device"

    sput-object v10, Lorg/videolan/libvlc/util/VLCUtil;->errorMsg:Ljava/lang/String;

    sput-boolean v16, Lorg/videolan/libvlc/util/VLCUtil;->isCompatible:Z

    goto :goto_230

    :cond_226
    if-eqz v14, :cond_230

    if-eqz v1, :cond_230

    const-string v10, "ARM build on MIPS device"

    sput-object v10, Lorg/videolan/libvlc/util/VLCUtil;->errorMsg:Ljava/lang/String;

    sput-boolean v16, Lorg/videolan/libvlc/util/VLCUtil;->isCompatible:Z

    :cond_230
    :goto_230
    iget v10, v0, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->e_machine:I

    const/16 v12, 0x28

    if-ne v10, v12, :cond_248

    iget-object v10, v0, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->att_arch:Ljava/lang/String;

    const-string v12, "v7"

    invoke-virtual {v10, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_248

    if-nez v6, :cond_248

    const-string v10, "ARMv7 build on non-ARMv7 device"

    sput-object v10, Lorg/videolan/libvlc/util/VLCUtil;->errorMsg:Ljava/lang/String;

    sput-boolean v16, Lorg/videolan/libvlc/util/VLCUtil;->isCompatible:Z

    :cond_248
    iget v10, v0, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->e_machine:I

    const/16 v12, 0x28

    if-ne v10, v12, :cond_26d

    iget-object v10, v0, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->att_arch:Ljava/lang/String;

    const-string v12, "v6"

    invoke-virtual {v10, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_261

    if-nez v5, :cond_261

    const-string v0, "ARMv6 build on non-ARMv6 device"

    sput-object v0, Lorg/videolan/libvlc/util/VLCUtil;->errorMsg:Ljava/lang/String;

    sput-boolean v16, Lorg/videolan/libvlc/util/VLCUtil;->isCompatible:Z

    goto :goto_26d

    :cond_261
    iget-boolean v0, v0, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->att_fpu:Z

    if-eqz v0, :cond_26d

    if-nez v2, :cond_26d

    const-string v0, "FPU-enabled build on non-FPU device"

    sput-object v0, Lorg/videolan/libvlc/util/VLCUtil;->errorMsg:Ljava/lang/String;

    sput-boolean v16, Lorg/videolan/libvlc/util/VLCUtil;->isCompatible:Z

    :cond_26d
    :goto_26d
    if-eqz v15, :cond_277

    if-nez v8, :cond_277

    const-string v0, "64bits build on 32bits device"

    sput-object v0, Lorg/videolan/libvlc/util/VLCUtil;->errorMsg:Ljava/lang/String;

    sput-boolean v16, Lorg/videolan/libvlc/util/VLCUtil;->isCompatible:Z

    :cond_277
    const-string v0, ""

    :try_start_279
    new-instance v10, Ljava/io/FileReader;

    const-string v12, "/sys/devices/system/cpu/cpu0/cpufreq/cpuinfo_max_freq"

    invoke-direct {v10, v12}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V
    :try_end_280
    .catch Ljava/io/IOException; {:try_start_279 .. :try_end_280} :catch_2ac
    .catch Ljava/lang/NumberFormatException; {:try_start_279 .. :try_end_280} :catch_2aa
    .catchall {:try_start_279 .. :try_end_280} :catchall_2a6

    :try_start_280
    new-instance v12, Ljava/io/BufferedReader;

    invoke-direct {v12, v10}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_285
    .catch Ljava/io/IOException; {:try_start_280 .. :try_end_285} :catch_2a4
    .catch Ljava/lang/NumberFormatException; {:try_start_280 .. :try_end_285} :catch_2a2
    .catchall {:try_start_280 .. :try_end_285} :catchall_29f

    :try_start_285
    invoke-virtual {v12}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_296

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0
    :try_end_28f
    .catch Ljava/io/IOException; {:try_start_285 .. :try_end_28f} :catch_2ce
    .catch Ljava/lang/NumberFormatException; {:try_start_285 .. :try_end_28f} :catch_2ae
    .catchall {:try_start_285 .. :try_end_28f} :catchall_293

    const/high16 v11, 0x447a0000    # 1000.0f

    div-float/2addr v0, v11

    goto :goto_298

    :catchall_293
    move-exception v0

    move-object v3, v12

    goto :goto_2f4

    :cond_296
    const/high16 v0, -0x40800000    # -1.0f

    :goto_298
    invoke-static {v12}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    invoke-static {v10}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    goto :goto_2d6

    :catchall_29f
    move-exception v0

    const/4 v3, 0x0

    goto :goto_2f4

    :catch_2a2
    :goto_2a2
    const/4 v12, 0x0

    goto :goto_2ae

    :catch_2a4
    :goto_2a4
    const/4 v12, 0x0

    goto :goto_2ce

    :catchall_2a6
    move-exception v0

    const/4 v3, 0x0

    const/4 v10, 0x0

    goto :goto_2f4

    :catch_2aa
    const/4 v10, 0x0

    goto :goto_2a2

    :catch_2ac
    const/4 v10, 0x0

    goto :goto_2a4

    :catch_2ae
    :goto_2ae
    :try_start_2ae
    const-string v13, "Could not parse maximum CPU frequency!"

    invoke-static {v11, v13}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Failed to parse: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2c7
    .catchall {:try_start_2ae .. :try_end_2c7} :catchall_293

    :goto_2c7
    invoke-static {v12}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    invoke-static {v10}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    goto :goto_2d4

    :catch_2ce
    :goto_2ce
    :try_start_2ce
    const-string v0, "Could not find maximum CPU frequency!"

    invoke-static {v11, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2d3
    .catchall {:try_start_2ce .. :try_end_2d3} :catchall_293

    goto :goto_2c7

    :goto_2d4
    const/high16 v0, -0x40800000    # -1.0f

    :goto_2d6
    new-instance v10, Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;

    invoke-direct {v10}, Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;-><init>()V

    sput-object v10, Lorg/videolan/libvlc/util/VLCUtil;->machineSpecs:Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;

    iput-boolean v5, v10, Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;->hasArmV6:Z

    iput-boolean v6, v10, Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;->hasArmV7:Z

    iput-boolean v2, v10, Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;->hasFpu:Z

    iput-boolean v1, v10, Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;->hasMips:Z

    iput-boolean v4, v10, Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;->hasNeon:Z

    iput-boolean v7, v10, Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;->hasX86:Z

    iput-boolean v8, v10, Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;->is64bits:Z

    iput v3, v10, Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;->bogoMIPS:F

    iput v9, v10, Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;->processors:I

    iput v0, v10, Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;->frequency:F

    sget-boolean v0, Lorg/videolan/libvlc/util/VLCUtil;->isCompatible:Z

    return v0

    :goto_2f4
    invoke-static {v3}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    invoke-static {v10}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    throw v0

    :cond_2fb
    :goto_2fb
    sget-boolean v0, Lorg/videolan/libvlc/util/VLCUtil;->isCompatible:Z

    return v0
.end method

.method private static readArmAttributes(Ljava/io/RandomAccessFile;Lorg/videolan/libvlc/util/VLCUtil$ElfData;)Z
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p1, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->sh_size:I

    new-array v0, v0, [B

    iget v1, p1, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->sh_offset:I

    int-to-long v1, v1

    invoke-virtual {p0, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {p0, v0}, Ljava/io/RandomAccessFile;->readFully([B)V

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    iget-object v0, p1, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->order:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    const/16 v1, 0x41

    if-eq v0, v1, :cond_20

    const/4 p0, 0x0

    return p0

    :cond_20
    invoke-virtual {p0}, Ljava/nio/Buffer;->remaining()I

    move-result v0

    const/4 v1, 0x1

    if-lez v0, :cond_95

    invoke-virtual {p0}, Ljava/nio/Buffer;->position()I

    move-result v0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    invoke-static {p0}, Lorg/videolan/libvlc/util/VLCUtil;->getString(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "aeabi"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_20

    :cond_3b
    :goto_3b
    invoke-virtual {p0}, Ljava/nio/Buffer;->position()I

    move-result v3

    add-int v4, v0, v2

    if-ge v3, v4, :cond_95

    invoke-virtual {p0}, Ljava/nio/Buffer;->position()I

    move-result v3

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v5

    if-eq v4, v1, :cond_56

    add-int/2addr v3, v5

    invoke-virtual {p0, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    goto :goto_3b

    :cond_56
    :goto_56
    invoke-virtual {p0}, Ljava/nio/Buffer;->position()I

    move-result v4

    add-int v6, v3, v5

    if-ge v4, v6, :cond_3b

    invoke-static {p0}, Lorg/videolan/libvlc/util/VLCUtil;->getUleb128(Ljava/nio/ByteBuffer;)I

    move-result v4

    const/4 v6, 0x6

    if-ne v4, v6, :cond_70

    invoke-static {p0}, Lorg/videolan/libvlc/util/VLCUtil;->getUleb128(Ljava/nio/ByteBuffer;)I

    move-result v4

    sget-object v6, Lorg/videolan/libvlc/util/VLCUtil;->CPU_archs:[Ljava/lang/String;

    aget-object v4, v6, v4

    iput-object v4, p1, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->att_arch:Ljava/lang/String;

    goto :goto_56

    :cond_70
    const/16 v6, 0x1b

    if-ne v4, v6, :cond_7a

    invoke-static {p0}, Lorg/videolan/libvlc/util/VLCUtil;->getUleb128(Ljava/nio/ByteBuffer;)I

    iput-boolean v1, p1, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->att_fpu:Z

    goto :goto_56

    :cond_7a
    rem-int/lit16 v4, v4, 0x80

    const/4 v6, 0x4

    if-eq v4, v6, :cond_91

    const/4 v6, 0x5

    if-eq v4, v6, :cond_91

    const/16 v6, 0x20

    if-eq v4, v6, :cond_91

    if-le v4, v6, :cond_8d

    and-int/lit8 v4, v4, 0x1

    if-eqz v4, :cond_8d

    goto :goto_91

    :cond_8d
    invoke-static {p0}, Lorg/videolan/libvlc/util/VLCUtil;->getUleb128(Ljava/nio/ByteBuffer;)I

    goto :goto_56

    :cond_91
    :goto_91
    invoke-static {p0}, Lorg/videolan/libvlc/util/VLCUtil;->getString(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    goto :goto_56

    :cond_95
    return v1
.end method

.method private static readHeader(Ljava/io/RandomAccessFile;Lorg/videolan/libvlc/util/VLCUtil$ElfData;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x34

    new-array v0, v0, [B

    invoke-virtual {p0, v0}, Ljava/io/RandomAccessFile;->readFully([B)V

    const/4 p0, 0x0

    aget-byte v1, v0, p0

    const/16 v2, 0x7f

    if-ne v1, v2, :cond_5e

    const/4 v1, 0x1

    aget-byte v2, v0, v1

    const/16 v3, 0x45

    if-ne v2, v3, :cond_5e

    const/4 v2, 0x2

    aget-byte v3, v0, v2

    const/16 v4, 0x4c

    if-ne v3, v4, :cond_5e

    const/4 v3, 0x3

    aget-byte v3, v0, v3

    const/16 v4, 0x46

    if-ne v3, v4, :cond_5e

    const/4 v3, 0x4

    aget-byte v3, v0, v3

    if-eq v3, v1, :cond_2b

    if-eq v3, v2, :cond_2b

    goto :goto_5e

    :cond_2b
    if-ne v3, v2, :cond_2e

    const/4 p0, 0x1

    :cond_2e
    iput-boolean p0, p1, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->is64bits:Z

    const/4 p0, 0x5

    aget-byte p0, v0, p0

    if-ne p0, v1, :cond_38

    sget-object p0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    goto :goto_3a

    :cond_38
    sget-object p0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    :goto_3a
    iput-object p0, p1, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->order:Ljava/nio/ByteOrder;

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    iget-object v0, p1, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->order:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    const/16 v0, 0x12

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v0

    iput v0, p1, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->e_machine:I

    const/16 v0, 0x20

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    iput v0, p1, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->e_shoff:I

    const/16 v0, 0x30

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result p0

    iput p0, p1, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->e_shnum:I

    return v1

    :cond_5e
    :goto_5e
    const-string p1, "VLC/LibVLC/Util"

    const-string v0, "ELF header invalid"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method private static readLib(Ljava/io/File;)Lorg/videolan/libvlc/util/VLCUtil$ElfData;
    .registers 7

    const-string v0, "r"

    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Ljava/io/RandomAccessFile;

    invoke-direct {v2, p0, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_8} :catch_6a
    .catchall {:try_start_3 .. :try_end_8} :catchall_68

    :try_start_8
    new-instance v3, Lorg/videolan/libvlc/util/VLCUtil$ElfData;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lorg/videolan/libvlc/util/VLCUtil$ElfData;-><init>(I)V

    invoke-static {v2, v3}, Lorg/videolan/libvlc/util/VLCUtil;->readHeader(Ljava/io/RandomAccessFile;Lorg/videolan/libvlc/util/VLCUtil$ElfData;)Z

    move-result v4
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_12} :catch_5c
    .catchall {:try_start_8 .. :try_end_12} :catchall_59

    if-nez v4, :cond_18

    invoke-static {v2}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    return-object v1

    :cond_18
    :try_start_18
    iget v4, v3, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->e_machine:I
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_1a} :catch_5c
    .catchall {:try_start_18 .. :try_end_1a} :catchall_59

    const/4 v5, 0x3

    if-eq v4, v5, :cond_64

    const/16 v5, 0x8

    if-eq v4, v5, :cond_64

    const/16 v5, 0x28

    if-eq v4, v5, :cond_31

    const/16 p0, 0x3e

    if-eq v4, p0, :cond_64

    const/16 p0, 0xb7

    if-eq v4, p0, :cond_64

    invoke-static {v2}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    return-object v1

    :cond_31
    :try_start_31
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V

    new-instance v4, Ljava/io/RandomAccessFile;

    invoke-direct {v4, p0, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_39
    .catch Ljava/io/IOException; {:try_start_31 .. :try_end_39} :catch_5c
    .catchall {:try_start_31 .. :try_end_39} :catchall_59

    :try_start_39
    invoke-static {v4, v3}, Lorg/videolan/libvlc/util/VLCUtil;->readSection(Ljava/io/RandomAccessFile;Lorg/videolan/libvlc/util/VLCUtil$ElfData;)Z

    move-result v2
    :try_end_3d
    .catch Ljava/io/IOException; {:try_start_39 .. :try_end_3d} :catch_61
    .catchall {:try_start_39 .. :try_end_3d} :catchall_5e

    if-nez v2, :cond_43

    invoke-static {v4}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    return-object v1

    :cond_43
    :try_start_43
    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->close()V

    new-instance v2, Ljava/io/RandomAccessFile;

    invoke-direct {v2, p0, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_4b
    .catch Ljava/io/IOException; {:try_start_43 .. :try_end_4b} :catch_61
    .catchall {:try_start_43 .. :try_end_4b} :catchall_5e

    :try_start_4b
    invoke-static {v2, v3}, Lorg/videolan/libvlc/util/VLCUtil;->readArmAttributes(Ljava/io/RandomAccessFile;Lorg/videolan/libvlc/util/VLCUtil$ElfData;)Z

    move-result p0
    :try_end_4f
    .catch Ljava/io/IOException; {:try_start_4b .. :try_end_4f} :catch_5c
    .catchall {:try_start_4b .. :try_end_4f} :catchall_59

    if-nez p0, :cond_55

    invoke-static {v2}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    return-object v1

    :cond_55
    invoke-static {v2}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    return-object v3

    :catchall_59
    move-exception p0

    move-object v1, v2

    goto :goto_73

    :catch_5c
    move-exception p0

    goto :goto_6c

    :catchall_5e
    move-exception p0

    move-object v1, v4

    goto :goto_73

    :catch_61
    move-exception p0

    move-object v2, v4

    goto :goto_6c

    :cond_64
    invoke-static {v2}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    return-object v3

    :catchall_68
    move-exception p0

    goto :goto_73

    :catch_6a
    move-exception p0

    move-object v2, v1

    :goto_6c
    :try_start_6c
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_6f
    .catchall {:try_start_6c .. :try_end_6f} :catchall_59

    invoke-static {v2}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    return-object v1

    :goto_73
    invoke-static {v1}, Lorg/videolan/libvlc/util/VLCUtil;->close(Ljava/io/Closeable;)V

    throw p0
.end method

.method private static readSection(Ljava/io/RandomAccessFile;Lorg/videolan/libvlc/util/VLCUtil$ElfData;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x28

    new-array v0, v0, [B

    iget v1, p1, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->e_shoff:I

    int-to-long v1, v1

    invoke-virtual {p0, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_c
    iget v3, p1, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->e_shnum:I

    if-ge v2, v3, :cond_3b

    invoke-virtual {p0, v0}, Ljava/io/RandomAccessFile;->readFully([B)V

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v3

    iget-object v4, p1, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->order:Ljava/nio/ByteOrder;

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    const/4 v4, 0x4

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v4

    const v5, 0x70000003

    if-eq v4, v5, :cond_29

    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_29
    const/16 p0, 0x10

    invoke-virtual {v3, p0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p0

    iput p0, p1, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->sh_offset:I

    const/16 p0, 0x14

    invoke-virtual {v3, p0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p0

    iput p0, p1, Lorg/videolan/libvlc/util/VLCUtil$ElfData;->sh_size:I

    const/4 p0, 0x1

    return p0

    :cond_3b
    return v1
.end method

.method private static searchLibrary(Landroid/content/pm/ApplicationInfo;)Ljava/io/File;
    .registers 8

    iget v0, p0, Landroid/content/pm/ApplicationInfo;->flags:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    const/4 v2, 0x0

    if-eqz v0, :cond_14

    const-string p0, "java.library.path"

    invoke-static {p0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    goto :goto_1b

    :cond_14
    new-array v0, v1, [Ljava/lang/String;

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    aput-object p0, v0, v2

    move-object p0, v0

    :goto_1b
    aget-object v0, p0, v2

    const/4 v1, 0x0

    const-string v3, "VLC/LibVLC/Util"

    if-nez v0, :cond_28

    const-string p0, "can\'t find library path"

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    :cond_28
    array-length v0, p0

    :goto_29
    if-ge v2, v0, :cond_44

    aget-object v4, p0, v2

    new-instance v5, Ljava/io/File;

    const-string v6, "libvlcjni.so"

    invoke-direct {v5, v4, v6}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_41

    invoke-virtual {v5}, Ljava/io/File;->canRead()Z

    move-result v4

    if-eqz v4, :cond_41

    return-object v5

    :cond_41
    add-int/lit8 v2, v2, 0x1

    goto :goto_29

    :cond_44
    const-string p0, "WARNING: Can\'t find shared library"

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

###### Class org.videolan.libvlc.util.VLCUtil.ElfData (org.videolan.libvlc.util.VLCUtil$ElfData)
.class Lorg/videolan/libvlc/util/VLCUtil$ElfData;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ElfData"
.end annotation


# instance fields
.field att_arch:Ljava/lang/String;

.field att_fpu:Z

.field e_machine:I

.field e_shnum:I

.field e_shoff:I

.field is64bits:Z

.field order:Ljava/nio/ByteOrder;

.field sh_offset:I

.field sh_size:I


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Lorg/videolan/libvlc/util/VLCUtil$ElfData;-><init>()V

    return-void
.end method

###### Class org.videolan.libvlc.util.VLCUtil.MachineSpecs (org.videolan.libvlc.util.VLCUtil$MachineSpecs)
.class public Lorg/videolan/libvlc/util/VLCUtil$MachineSpecs;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MachineSpecs"
.end annotation


# instance fields
.field public bogoMIPS:F

.field public frequency:F

.field public hasArmV6:Z

.field public hasArmV7:Z

.field public hasFpu:Z

.field public hasMips:Z

.field public hasNeon:Z

.field public hasX86:Z

.field public is64bits:Z

.field public processors:I


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
