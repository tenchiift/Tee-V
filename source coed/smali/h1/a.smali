###### Class h1.a (h1.a)
.class public final Lh1/a;
.super Ljava/lang/Object;


# static fields
.field public static final A:[B

.field public static final B:[B

.field public static final C:[Ljava/lang/String;

.field public static final D:[I

.field public static final E:[B

.field public static final F:Lh1/a$d;

.field public static final G:[[Lh1/a$d;

.field public static final H:[Lh1/a$d;

.field public static final I:[Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lh1/a$d;",
            ">;"
        }
    .end annotation
.end field

.field public static final J:[Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lh1/a$d;",
            ">;"
        }
    .end annotation
.end field

.field public static final K:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final L:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final M:Ljava/nio/charset/Charset;

.field public static final N:[B

.field public static final O:[B

.field public static final k:Z

.field public static final l:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final m:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final n:[I

.field public static final o:[I

.field public static final p:[B

.field public static final q:[B

.field public static final r:[B

.field public static final s:[B

.field public static final t:[B

.field public static final u:[B

.field public static final v:[B

.field public static final w:[B

.field public static final x:[B

.field public static final y:[B

.field public static final z:[B


# instance fields
.field public final a:Ljava/io/FileDescriptor;

.field public b:I

.field public final c:[Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lh1/a$c;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Ljava/util/HashSet;

.field public e:Ljava/nio/ByteOrder;

.field public f:Z

.field public g:I

.field public h:I

.field public i:I

.field public j:I


# direct methods
.method static constructor <clinit>()V
    .registers 125

    const/4 v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "ExifInterface"

    invoke-static {v2, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v2

    sput-boolean v2, Lh1/a;->k:Z

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x6

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v6, 0x8

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v8, 0x4

    new-array v9, v8, [Ljava/lang/Integer;

    const/4 v10, 0x0

    aput-object v3, v9, v10

    aput-object v5, v9, v2

    const/4 v5, 0x2

    aput-object v1, v9, v5

    aput-object v7, v9, v0

    invoke-static {v9}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    sput-object v9, Lh1/a;->l:Ljava/util/List;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/4 v11, 0x7

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const/4 v14, 0x5

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    const/16 v16, 0x0

    new-array v10, v8, [Ljava/lang/Integer;

    aput-object v9, v10, v16

    aput-object v12, v10, v2

    aput-object v13, v10, v5

    aput-object v15, v10, v0

    invoke-static {v10}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    sput-object v10, Lh1/a;->m:Ljava/util/List;

    filled-new-array {v6, v6, v6}, [I

    move-result-object v10

    sput-object v10, Lh1/a;->n:[I

    filled-new-array {v6}, [I

    move-result-object v10

    sput-object v10, Lh1/a;->o:[I

    new-array v10, v0, [B

    fill-array-data v10, :array_e82

    sput-object v10, Lh1/a;->p:[B

    new-array v10, v8, [B

    fill-array-data v10, :array_e88

    sput-object v10, Lh1/a;->q:[B

    new-array v10, v8, [B

    fill-array-data v10, :array_e8e

    sput-object v10, Lh1/a;->r:[B

    new-array v10, v8, [B

    fill-array-data v10, :array_e94

    sput-object v10, Lh1/a;->s:[B

    new-array v10, v4, [B

    fill-array-data v10, :array_e9a

    sput-object v10, Lh1/a;->t:[B

    const/16 v10, 0xa

    new-array v13, v10, [B

    fill-array-data v13, :array_ea2

    sput-object v13, Lh1/a;->u:[B

    new-array v13, v6, [B

    fill-array-data v13, :array_eac

    sput-object v13, Lh1/a;->v:[B

    new-array v13, v8, [B

    fill-array-data v13, :array_eb4

    sput-object v13, Lh1/a;->w:[B

    new-array v13, v8, [B

    fill-array-data v13, :array_eba

    sput-object v13, Lh1/a;->x:[B

    new-array v13, v8, [B

    fill-array-data v13, :array_ec0

    sput-object v13, Lh1/a;->y:[B

    new-array v13, v8, [B

    fill-array-data v13, :array_ec6

    sput-object v13, Lh1/a;->z:[B

    new-array v13, v8, [B

    fill-array-data v13, :array_ecc

    sput-object v13, Lh1/a;->A:[B

    new-array v13, v8, [B

    fill-array-data v13, :array_ed2

    sput-object v13, Lh1/a;->B:[B

    const-string v13, "VP8X"

    const/16 v17, 0xa

    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v10

    invoke-virtual {v13, v10}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    const-string v10, "VP8L"

    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    const-string v10, "VP8 "

    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    const-string v10, "ANIM"

    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    const-string v10, "ANMF"

    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    const-string v30, "DOUBLE"

    const-string v31, "IFD"

    const-string v18, ""

    const-string v19, "BYTE"

    const-string v20, "STRING"

    const-string v21, "USHORT"

    const-string v22, "ULONG"

    const-string v23, "URATIONAL"

    const-string v24, "SBYTE"

    const-string v25, "UNDEFINED"

    const-string v26, "SSHORT"

    const-string v27, "SLONG"

    const-string v28, "SRATIONAL"

    const-string v29, "SINGLE"

    filled-new-array/range {v18 .. v31}, [Ljava/lang/String;

    move-result-object v10

    sput-object v10, Lh1/a;->C:[Ljava/lang/String;

    const/16 v10, 0xe

    new-array v13, v10, [I

    fill-array-data v13, :array_ed8

    sput-object v13, Lh1/a;->D:[I

    new-array v13, v6, [B

    fill-array-data v13, :array_ef8

    sput-object v13, Lh1/a;->E:[B

    new-instance v13, Lh1/a$d;

    const/16 v18, 0xe

    const-string v10, "NewSubfileType"

    const/16 v19, 0x8

    const/16 v6, 0xfe

    invoke-direct {v13, v10, v6, v8}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v6, Lh1/a$d;

    const-string v2, "SubfileType"

    const/16 v11, 0xff

    invoke-direct {v6, v2, v11, v8}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v11, Lh1/a$d;

    const/16 v4, 0x100

    const-string v14, "ImageWidth"

    invoke-direct {v11, v4, v14, v0, v8}, Lh1/a$d;-><init>(ILjava/lang/String;II)V

    new-instance v14, Lh1/a$d;

    const/16 v4, 0x101

    const-string v5, "ImageLength"

    invoke-direct {v14, v4, v5, v0, v8}, Lh1/a$d;-><init>(ILjava/lang/String;II)V

    new-instance v5, Lh1/a$d;

    const-string v4, "BitsPerSample"

    const/16 v8, 0x102

    invoke-direct {v5, v4, v8, v0}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v8, Lh1/a$d;

    move-object/from16 v31, v5

    const-string v5, "Compression"

    move-object/from16 v32, v6

    const/16 v6, 0x103

    invoke-direct {v8, v5, v6, v0}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v6, Lh1/a$d;

    move-object/from16 v34, v8

    const-string v8, "PhotometricInterpretation"

    move-object/from16 v35, v11

    const/16 v11, 0x106

    invoke-direct {v6, v8, v11, v0}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v11, Lh1/a$d;

    const-string v0, "ImageDescription"

    move-object/from16 v38, v6

    const/16 v6, 0x10e

    move-object/from16 v39, v13

    const/4 v13, 0x2

    invoke-direct {v11, v0, v6, v13}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v6, Lh1/a$d;

    move-object/from16 v41, v11

    const/16 v11, 0x10f

    move-object/from16 v42, v14

    const-string v14, "Make"

    invoke-direct {v6, v14, v11, v13}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v11, Lh1/a$d;

    move-object/from16 v43, v6

    const-string v6, "Model"

    move-object/from16 v44, v7

    const/16 v7, 0x110

    invoke-direct {v11, v6, v7, v13}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v6, Lh1/a$d;

    const/16 v7, 0x111

    const-string v13, "StripOffsets"

    move-object/from16 v45, v11

    move-object/from16 v46, v12

    const/4 v11, 0x3

    const/4 v12, 0x4

    invoke-direct {v6, v7, v13, v11, v12}, Lh1/a$d;-><init>(ILjava/lang/String;II)V

    new-instance v12, Lh1/a$d;

    const-string v7, "Orientation"

    move-object/from16 v47, v6

    const/16 v6, 0x112

    invoke-direct {v12, v7, v6, v11}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v6, Lh1/a$d;

    const-string v7, "SamplesPerPixel"

    move-object/from16 v48, v12

    const/16 v12, 0x115

    invoke-direct {v6, v7, v12, v11}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v12, "RowsPerStrip"

    move-object/from16 v49, v6

    const/16 v6, 0x116

    move-object/from16 v50, v1

    const/4 v1, 0x4

    invoke-direct {v7, v6, v12, v11, v1}, Lh1/a$d;-><init>(ILjava/lang/String;II)V

    new-instance v6, Lh1/a$d;

    const-string v12, "StripByteCounts"

    move-object/from16 v51, v7

    const/16 v7, 0x117

    invoke-direct {v6, v7, v12, v11, v1}, Lh1/a$d;-><init>(ILjava/lang/String;II)V

    new-instance v1, Lh1/a$d;

    const-string v7, "XResolution"

    const/16 v11, 0x11a

    const/4 v12, 0x5

    invoke-direct {v1, v7, v11, v12}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v11, "YResolution"

    move-object/from16 v52, v1

    const/16 v1, 0x11b

    invoke-direct {v7, v11, v1, v12}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v1, Lh1/a$d;

    const-string v11, "PlanarConfiguration"

    const/16 v12, 0x11c

    move-object/from16 v53, v6

    const/4 v6, 0x3

    invoke-direct {v1, v11, v12, v6}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v11, Lh1/a$d;

    const-string v12, "ResolutionUnit"

    move-object/from16 v54, v1

    const/16 v1, 0x128

    invoke-direct {v11, v12, v1, v6}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v1, Lh1/a$d;

    const-string v12, "TransferFunction"

    move-object/from16 v55, v7

    const/16 v7, 0x12d

    invoke-direct {v1, v12, v7, v6}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v6, Lh1/a$d;

    const-string v7, "Software"

    const/16 v12, 0x131

    move-object/from16 v56, v1

    const/4 v1, 0x2

    invoke-direct {v6, v7, v12, v1}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v12, "DateTime"

    move-object/from16 v57, v6

    const/16 v6, 0x132

    invoke-direct {v7, v12, v6, v1}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v6, Lh1/a$d;

    const-string v12, "Artist"

    move-object/from16 v58, v7

    const/16 v7, 0x13b

    invoke-direct {v6, v12, v7, v1}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v1, Lh1/a$d;

    const-string v7, "WhitePoint"

    const/16 v12, 0x13e

    move-object/from16 v59, v6

    const/4 v6, 0x5

    invoke-direct {v1, v7, v12, v6}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v12, "PrimaryChromaticities"

    move-object/from16 v60, v1

    const/16 v1, 0x13f

    invoke-direct {v7, v12, v1, v6}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v1, Lh1/a$d;

    const-string v6, "SubIFDPointer"

    const/16 v12, 0x14a

    move-object/from16 v61, v7

    const/4 v7, 0x4

    invoke-direct {v1, v6, v12, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v12, Lh1/a$d;

    move-object/from16 v62, v1

    const-string v1, "JPEGInterchangeFormat"

    move-object/from16 v63, v11

    const/16 v11, 0x201

    invoke-direct {v12, v1, v11, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v1, Lh1/a$d;

    const-string v11, "JPEGInterchangeFormatLength"

    move-object/from16 v64, v12

    const/16 v12, 0x202

    invoke-direct {v1, v11, v12, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v11, "YCbCrCoefficients"

    const/16 v12, 0x211

    move-object/from16 v65, v1

    const/4 v1, 0x5

    invoke-direct {v7, v11, v12, v1}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v1, Lh1/a$d;

    const-string v11, "YCbCrSubSampling"

    const/16 v12, 0x212

    move-object/from16 v66, v7

    const/4 v7, 0x3

    invoke-direct {v1, v11, v12, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v11, Lh1/a$d;

    const-string v12, "YCbCrPositioning"

    move-object/from16 v67, v1

    const/16 v1, 0x213

    invoke-direct {v11, v12, v1, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v1, Lh1/a$d;

    const-string v7, "ReferenceBlackWhite"

    const/16 v12, 0x214

    move-object/from16 v68, v11

    const/4 v11, 0x5

    invoke-direct {v1, v7, v12, v11}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v11, "Copyright"

    const v12, 0x8298

    move-object/from16 v69, v1

    const/4 v1, 0x2

    invoke-direct {v7, v11, v12, v1}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v1, Lh1/a$d;

    const-string v11, "ExifIFDPointer"

    const v12, 0x8769

    move-object/from16 v70, v7

    const/4 v7, 0x4

    invoke-direct {v1, v11, v12, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v12, Lh1/a$d;

    move-object/from16 v71, v1

    const-string v1, "GPSInfoIFDPointer"

    move-object/from16 v72, v9

    const v9, 0x8825

    invoke-direct {v12, v1, v9, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    move-object/from16 v73, v12

    const-string v12, "SensorTopBorder"

    invoke-direct {v9, v12, v7, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v12, Lh1/a$d;

    move-object/from16 v74, v9

    const-string v9, "SensorLeftBorder"

    move-object/from16 v75, v3

    const/4 v3, 0x5

    invoke-direct {v12, v9, v3, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v9, "SensorBottomBorder"

    move-object/from16 v76, v12

    const/4 v12, 0x6

    invoke-direct {v3, v9, v12, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v12, "SensorRightBorder"

    move-object/from16 v77, v3

    const/4 v3, 0x7

    invoke-direct {v9, v12, v3, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v12, "ISO"

    const/16 v3, 0x17

    move-object/from16 v78, v9

    const/4 v9, 0x3

    invoke-direct {v7, v12, v3, v9}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v12, "JpgFromRaw"

    const/16 v79, 0x17

    const/16 v3, 0x2e

    move-object/from16 v80, v7

    const/4 v7, 0x7

    invoke-direct {v9, v12, v3, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v7, "Xmp"

    const/16 v12, 0x2bc

    move-object/from16 v81, v9

    const/4 v9, 0x1

    invoke-direct {v3, v7, v12, v9}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    const/16 v7, 0x2a

    new-array v7, v7, [Lh1/a$d;

    aput-object v39, v7, v16

    aput-object v32, v7, v9

    const/16 v27, 0x2

    aput-object v35, v7, v27

    const/16 v37, 0x3

    aput-object v42, v7, v37

    const/16 v29, 0x4

    aput-object v31, v7, v29

    const/16 v25, 0x5

    aput-object v34, v7, v25

    const/16 v24, 0x6

    aput-object v38, v7, v24

    const/16 v22, 0x7

    aput-object v41, v7, v22

    aput-object v43, v7, v19

    const/16 v9, 0x9

    aput-object v45, v7, v9

    aput-object v47, v7, v17

    const/16 v12, 0xb

    aput-object v48, v7, v12

    const/16 v31, 0xb

    const/16 v12, 0xc

    aput-object v49, v7, v12

    const/16 v32, 0xc

    const/16 v12, 0xd

    aput-object v51, v7, v12

    aput-object v53, v7, v18

    const/16 v34, 0xd

    const/16 v12, 0xf

    aput-object v52, v7, v12

    const/16 v35, 0xf

    const/16 v12, 0x10

    aput-object v55, v7, v12

    const/16 v38, 0x10

    const/16 v12, 0x11

    aput-object v54, v7, v12

    const/16 v39, 0x11

    const/16 v12, 0x12

    aput-object v63, v7, v12

    const/16 v41, 0x13

    aput-object v56, v7, v41

    const/16 v41, 0x14

    aput-object v57, v7, v41

    const/16 v41, 0x15

    aput-object v58, v7, v41

    const/16 v41, 0x16

    aput-object v59, v7, v41

    aput-object v60, v7, v79

    const/16 v41, 0x18

    aput-object v61, v7, v41

    const/16 v41, 0x19

    aput-object v62, v7, v41

    const/16 v41, 0x12

    const/16 v12, 0x1a

    aput-object v64, v7, v12

    const/16 v42, 0x1b

    aput-object v65, v7, v42

    const/16 v42, 0x1c

    aput-object v66, v7, v42

    const/16 v42, 0x1d

    aput-object v67, v7, v42

    const/16 v42, 0x1e

    aput-object v68, v7, v42

    const/16 v42, 0x1f

    aput-object v69, v7, v42

    const/16 v42, 0x20

    aput-object v70, v7, v42

    const/16 v42, 0x21

    aput-object v71, v7, v42

    const/16 v42, 0x22

    aput-object v73, v7, v42

    const/16 v42, 0x23

    aput-object v74, v7, v42

    const/16 v42, 0x24

    aput-object v76, v7, v42

    const/16 v42, 0x25

    aput-object v77, v7, v42

    const/16 v42, 0x26

    aput-object v78, v7, v42

    const/16 v42, 0x27

    aput-object v80, v7, v42

    const/16 v42, 0x28

    aput-object v81, v7, v42

    const/16 v42, 0x29

    aput-object v3, v7, v42

    new-instance v3, Lh1/a$d;

    const/16 v42, 0x1a

    const-string v12, "ExposureTime"

    const/16 v43, 0x9

    const v9, 0x829a

    move-object/from16 v45, v7

    const/4 v7, 0x5

    invoke-direct {v3, v12, v9, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v12, "FNumber"

    move-object/from16 v47, v3

    const v3, 0x829d

    invoke-direct {v9, v12, v3, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v7, "ExposureProgram"

    const v12, 0x8822

    move-object/from16 v48, v9

    const/4 v9, 0x3

    invoke-direct {v3, v7, v12, v9}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v12, "SpectralSensitivity"

    const v9, 0x8824

    move-object/from16 v49, v3

    const/4 v3, 0x2

    invoke-direct {v7, v12, v9, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v9, "PhotographicSensitivity"

    const v12, 0x8827

    move-object/from16 v51, v7

    const/4 v7, 0x3

    invoke-direct {v3, v9, v12, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v12, "OECF"

    const v7, 0x8828

    move-object/from16 v52, v3

    const/4 v3, 0x7

    invoke-direct {v9, v12, v7, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v7, "SensitivityType"

    const v12, 0x8830

    move-object/from16 v53, v9

    const/4 v9, 0x3

    invoke-direct {v3, v7, v12, v9}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v9, "StandardOutputSensitivity"

    const v12, 0x8831

    move-object/from16 v54, v3

    const/4 v3, 0x4

    invoke-direct {v7, v9, v12, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v12, "RecommendedExposureIndex"

    move-object/from16 v55, v7

    const v7, 0x8832

    invoke-direct {v9, v12, v7, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v12, "ISOSpeed"

    move-object/from16 v56, v9

    const v9, 0x8833

    invoke-direct {v7, v12, v9, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v12, "ISOSpeedLatitudeyyy"

    move-object/from16 v57, v7

    const v7, 0x8834

    invoke-direct {v9, v12, v7, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v12, "ISOSpeedLatitudezzz"

    move-object/from16 v58, v9

    const v9, 0x8835

    invoke-direct {v7, v12, v9, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v9, "ExifVersion"

    const v12, 0x9000

    move-object/from16 v59, v7

    const/4 v7, 0x2

    invoke-direct {v3, v9, v12, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v12, "DateTimeOriginal"

    move-object/from16 v60, v3

    const v3, 0x9003

    invoke-direct {v9, v12, v3, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v12, "DateTimeDigitized"

    move-object/from16 v61, v9

    const v9, 0x9004

    invoke-direct {v3, v12, v9, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v12, "OffsetTime"

    move-object/from16 v62, v3

    const v3, 0x9010

    invoke-direct {v9, v12, v3, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v12, "OffsetTimeOriginal"

    move-object/from16 v63, v9

    const v9, 0x9011

    invoke-direct {v3, v12, v9, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v12, "OffsetTimeDigitized"

    move-object/from16 v64, v3

    const v3, 0x9012

    invoke-direct {v9, v12, v3, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v7, "ComponentsConfiguration"

    const v12, 0x9101

    move-object/from16 v65, v9

    const/4 v9, 0x7

    invoke-direct {v3, v7, v12, v9}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v9, "CompressedBitsPerPixel"

    const v12, 0x9102

    move-object/from16 v66, v3

    const/4 v3, 0x5

    invoke-direct {v7, v9, v12, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v12, "ShutterSpeedValue"

    const v3, 0x9201

    move-object/from16 v67, v7

    const/16 v7, 0xa

    invoke-direct {v9, v12, v3, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v12, "ApertureValue"

    const v7, 0x9202

    move-object/from16 v68, v9

    const/4 v9, 0x5

    invoke-direct {v3, v12, v7, v9}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v9, "BrightnessValue"

    const v12, 0x9203

    move-object/from16 v69, v3

    const/16 v3, 0xa

    invoke-direct {v7, v9, v12, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v12, "ExposureBiasValue"

    move-object/from16 v70, v7

    const v7, 0x9204

    invoke-direct {v9, v12, v7, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v7, "MaxApertureValue"

    const v12, 0x9205

    move-object/from16 v71, v9

    const/4 v9, 0x5

    invoke-direct {v3, v7, v12, v9}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v12, "SubjectDistance"

    move-object/from16 v73, v3

    const v3, 0x9206

    invoke-direct {v7, v12, v3, v9}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v9, "MeteringMode"

    const v12, 0x9207

    move-object/from16 v74, v7

    const/4 v7, 0x3

    invoke-direct {v3, v9, v12, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v12, "LightSource"

    move-object/from16 v76, v3

    const v3, 0x9208

    invoke-direct {v9, v12, v3, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v12, "Flash"

    move-object/from16 v77, v9

    const v9, 0x9209

    invoke-direct {v3, v12, v9, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v12, "FocalLength"

    const v7, 0x920a

    move-object/from16 v78, v3

    const/4 v3, 0x5

    invoke-direct {v9, v12, v7, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v7, "SubjectArea"

    const v12, 0x9214

    move-object/from16 v80, v9

    const/4 v9, 0x3

    invoke-direct {v3, v7, v12, v9}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v9, "MakerNote"

    const v12, 0x927c

    move-object/from16 v81, v3

    const/4 v3, 0x7

    invoke-direct {v7, v9, v12, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v12, "UserComment"

    move-object/from16 v82, v7

    const v7, 0x9286

    invoke-direct {v9, v12, v7, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v7, "SubSecTime"

    const v12, 0x9290

    move-object/from16 v83, v9

    const/4 v9, 0x2

    invoke-direct {v3, v7, v12, v9}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v12, "SubSecTimeOriginal"

    move-object/from16 v84, v3

    const v3, 0x9291

    invoke-direct {v7, v12, v3, v9}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v12, "SubSecTimeDigitized"

    move-object/from16 v85, v7

    const v7, 0x9292

    invoke-direct {v3, v12, v7, v9}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v9, "FlashpixVersion"

    const v12, 0xa000

    move-object/from16 v86, v3

    const/4 v3, 0x7

    invoke-direct {v7, v9, v12, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v9, "ColorSpace"

    const v12, 0xa001

    move-object/from16 v87, v7

    const/4 v7, 0x3

    invoke-direct {v3, v9, v12, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v12, "PixelXDimension"

    move-object/from16 v88, v3

    const v3, 0xa002

    move-object/from16 v89, v15

    const/4 v15, 0x4

    invoke-direct {v9, v3, v12, v7, v15}, Lh1/a$d;-><init>(ILjava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v12, "PixelYDimension"

    move-object/from16 v90, v9

    const v9, 0xa003

    invoke-direct {v3, v9, v12, v7, v15}, Lh1/a$d;-><init>(ILjava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v9, "RelatedSoundFile"

    const v12, 0xa004

    const/4 v15, 0x2

    invoke-direct {v7, v9, v12, v15}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v12, "InteroperabilityIFDPointer"

    const v15, 0xa005

    move-object/from16 v91, v3

    const/4 v3, 0x4

    invoke-direct {v9, v12, v15, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v12, "FlashEnergy"

    const v15, 0xa20b

    move-object/from16 v92, v7

    const/4 v7, 0x5

    invoke-direct {v3, v12, v15, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v12, Lh1/a$d;

    const-string v15, "SpatialFrequencyResponse"

    const v7, 0xa20c

    move-object/from16 v93, v3

    const/4 v3, 0x7

    invoke-direct {v12, v15, v7, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v7, "FocalPlaneXResolution"

    const v15, 0xa20e

    move-object/from16 v94, v9

    const/4 v9, 0x5

    invoke-direct {v3, v7, v15, v9}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v15, "FocalPlaneYResolution"

    move-object/from16 v95, v3

    const v3, 0xa20f

    invoke-direct {v7, v15, v3, v9}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v9, "FocalPlaneResolutionUnit"

    const v15, 0xa210

    move-object/from16 v96, v7

    const/4 v7, 0x3

    invoke-direct {v3, v9, v15, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v15, "SubjectLocation"

    move-object/from16 v97, v3

    const v3, 0xa214

    invoke-direct {v9, v15, v3, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v15, "ExposureIndex"

    const v7, 0xa215

    move-object/from16 v98, v9

    const/4 v9, 0x5

    invoke-direct {v3, v15, v7, v9}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v9, "SensingMethod"

    const v15, 0xa217

    move-object/from16 v99, v3

    const/4 v3, 0x3

    invoke-direct {v7, v9, v15, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v9, "FileSource"

    const v15, 0xa300

    move-object/from16 v100, v7

    const/4 v7, 0x7

    invoke-direct {v3, v9, v15, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v15, "SceneType"

    move-object/from16 v101, v3

    const v3, 0xa301

    invoke-direct {v9, v15, v3, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v15, "CFAPattern"

    move-object/from16 v102, v9

    const v9, 0xa302

    invoke-direct {v3, v15, v9, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v9, "CustomRendered"

    const v15, 0xa401

    move-object/from16 v103, v3

    const/4 v3, 0x3

    invoke-direct {v7, v9, v15, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v15, "ExposureMode"

    move-object/from16 v104, v7

    const v7, 0xa402

    invoke-direct {v9, v15, v7, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v15, "WhiteBalance"

    move-object/from16 v105, v9

    const v9, 0xa403

    invoke-direct {v7, v15, v9, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v15, "DigitalZoomRatio"

    const v3, 0xa404

    move-object/from16 v106, v7

    const/4 v7, 0x5

    invoke-direct {v9, v15, v3, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v7, "FocalLengthIn35mmFilm"

    const v15, 0xa405

    move-object/from16 v107, v9

    const/4 v9, 0x3

    invoke-direct {v3, v7, v15, v9}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v15, "SceneCaptureType"

    move-object/from16 v108, v3

    const v3, 0xa406

    invoke-direct {v7, v15, v3, v9}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v15, "GainControl"

    move-object/from16 v109, v7

    const v7, 0xa407

    invoke-direct {v3, v15, v7, v9}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v15, "Contrast"

    move-object/from16 v110, v3

    const v3, 0xa408

    invoke-direct {v7, v15, v3, v9}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v15, "Saturation"

    move-object/from16 v111, v7

    const v7, 0xa409

    invoke-direct {v3, v15, v7, v9}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v15, "Sharpness"

    move-object/from16 v112, v3

    const v3, 0xa40a

    invoke-direct {v7, v15, v3, v9}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v15, "DeviceSettingDescription"

    const v9, 0xa40b

    move-object/from16 v113, v7

    const/4 v7, 0x7

    invoke-direct {v3, v15, v9, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v9, "SubjectDistanceRange"

    const v15, 0xa40c

    move-object/from16 v114, v3

    const/4 v3, 0x3

    invoke-direct {v7, v9, v15, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v9, "ImageUniqueID"

    const v15, 0xa420

    move-object/from16 v115, v7

    const/4 v7, 0x2

    invoke-direct {v3, v9, v15, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v15, "CameraOwnerName"

    move-object/from16 v116, v3

    const v3, 0xa430

    invoke-direct {v9, v15, v3, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v15, "BodySerialNumber"

    move-object/from16 v117, v9

    const v9, 0xa431

    invoke-direct {v3, v15, v9, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v15, "LensSpecification"

    const v7, 0xa432

    move-object/from16 v118, v3

    const/4 v3, 0x5

    invoke-direct {v9, v15, v7, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v7, "LensMake"

    const v15, 0xa433

    move-object/from16 v119, v9

    const/4 v9, 0x2

    invoke-direct {v3, v7, v15, v9}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v15, "LensModel"

    move-object/from16 v120, v3

    const v3, 0xa434

    invoke-direct {v7, v15, v3, v9}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v9, "Gamma"

    const v15, 0xa500

    move-object/from16 v121, v7

    const/4 v7, 0x5

    invoke-direct {v3, v9, v15, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v9, "DNGVersion"

    const v15, 0xc612

    move-object/from16 v122, v3

    const/4 v3, 0x1

    invoke-direct {v7, v9, v15, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v15, "DefaultCropSize"

    const/16 v21, 0x1

    const v3, 0xc620

    move-object/from16 v123, v7

    move-object/from16 v124, v12

    const/4 v7, 0x3

    const/4 v12, 0x4

    invoke-direct {v9, v3, v15, v7, v12}, Lh1/a$d;-><init>(ILjava/lang/String;II)V

    const/16 v3, 0x4a

    new-array v3, v3, [Lh1/a$d;

    aput-object v47, v3, v16

    aput-object v48, v3, v21

    const/16 v27, 0x2

    aput-object v49, v3, v27

    aput-object v51, v3, v7

    aput-object v52, v3, v12

    const/16 v25, 0x5

    aput-object v53, v3, v25

    const/16 v24, 0x6

    aput-object v54, v3, v24

    const/16 v22, 0x7

    aput-object v55, v3, v22

    aput-object v56, v3, v19

    aput-object v57, v3, v43

    const/16 v17, 0xa

    aput-object v58, v3, v17

    aput-object v59, v3, v31

    aput-object v60, v3, v32

    aput-object v61, v3, v34

    aput-object v62, v3, v18

    aput-object v63, v3, v35

    aput-object v64, v3, v38

    aput-object v65, v3, v39

    aput-object v66, v3, v41

    const/16 v7, 0x13

    aput-object v67, v3, v7

    const/16 v7, 0x14

    aput-object v68, v3, v7

    const/16 v7, 0x15

    aput-object v69, v3, v7

    const/16 v7, 0x16

    aput-object v70, v3, v7

    aput-object v71, v3, v79

    const/16 v7, 0x18

    aput-object v73, v3, v7

    const/16 v7, 0x19

    aput-object v74, v3, v7

    aput-object v76, v3, v42

    const/16 v7, 0x1b

    aput-object v77, v3, v7

    const/16 v7, 0x1c

    aput-object v78, v3, v7

    const/16 v7, 0x1d

    aput-object v80, v3, v7

    const/16 v7, 0x1e

    aput-object v81, v3, v7

    const/16 v7, 0x1f

    aput-object v82, v3, v7

    const/16 v7, 0x20

    aput-object v83, v3, v7

    const/16 v7, 0x21

    aput-object v84, v3, v7

    const/16 v7, 0x22

    aput-object v85, v3, v7

    const/16 v7, 0x23

    aput-object v86, v3, v7

    const/16 v7, 0x24

    aput-object v87, v3, v7

    const/16 v7, 0x25

    aput-object v88, v3, v7

    const/16 v7, 0x26

    aput-object v90, v3, v7

    const/16 v7, 0x27

    aput-object v91, v3, v7

    const/16 v7, 0x28

    aput-object v92, v3, v7

    const/16 v7, 0x29

    aput-object v94, v3, v7

    const/16 v7, 0x2a

    aput-object v93, v3, v7

    const/16 v7, 0x2b

    aput-object v124, v3, v7

    const/16 v7, 0x2c

    aput-object v95, v3, v7

    const/16 v7, 0x2d

    aput-object v96, v3, v7

    const/16 v7, 0x2e

    aput-object v97, v3, v7

    const/16 v7, 0x2f

    aput-object v98, v3, v7

    const/16 v7, 0x30

    aput-object v99, v3, v7

    const/16 v7, 0x31

    aput-object v100, v3, v7

    const/16 v7, 0x32

    aput-object v101, v3, v7

    const/16 v7, 0x33

    aput-object v102, v3, v7

    const/16 v7, 0x34

    aput-object v103, v3, v7

    const/16 v7, 0x35

    aput-object v104, v3, v7

    const/16 v7, 0x36

    aput-object v105, v3, v7

    const/16 v7, 0x37

    aput-object v106, v3, v7

    const/16 v7, 0x38

    aput-object v107, v3, v7

    const/16 v7, 0x39

    aput-object v108, v3, v7

    const/16 v7, 0x3a

    aput-object v109, v3, v7

    const/16 v7, 0x3b

    aput-object v110, v3, v7

    const/16 v7, 0x3c

    aput-object v111, v3, v7

    const/16 v7, 0x3d

    aput-object v112, v3, v7

    const/16 v7, 0x3e

    aput-object v113, v3, v7

    const/16 v7, 0x3f

    aput-object v114, v3, v7

    const/16 v7, 0x40

    aput-object v115, v3, v7

    const/16 v7, 0x41

    aput-object v116, v3, v7

    const/16 v7, 0x42

    aput-object v117, v3, v7

    const/16 v7, 0x43

    aput-object v118, v3, v7

    const/16 v7, 0x44

    aput-object v119, v3, v7

    const/16 v7, 0x45

    aput-object v120, v3, v7

    const/16 v7, 0x46

    aput-object v121, v3, v7

    const/16 v7, 0x47

    aput-object v122, v3, v7

    const/16 v7, 0x48

    aput-object v123, v3, v7

    const/16 v7, 0x49

    aput-object v9, v3, v7

    new-instance v7, Lh1/a$d;

    const-string v9, "GPSVersionID"

    const/4 v12, 0x1

    const/4 v15, 0x0

    invoke-direct {v7, v9, v15, v12}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v15, "GPSLatitudeRef"

    move-object/from16 v47, v3

    const/4 v3, 0x2

    invoke-direct {v9, v15, v12, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v12, Lh1/a$d;

    const-string v15, "GPSLatitude"

    move-object/from16 v48, v7

    move-object/from16 v49, v9

    const/4 v7, 0x5

    const/16 v9, 0xa

    invoke-direct {v12, v3, v15, v7, v9}, Lh1/a$d;-><init>(ILjava/lang/String;II)V

    new-instance v15, Lh1/a$d;

    const-string v7, "GPSLongitudeRef"

    const/4 v9, 0x3

    invoke-direct {v15, v7, v9, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v7, "GPSLongitude"

    move-object/from16 v51, v12

    move-object/from16 v52, v15

    const/4 v9, 0x4

    const/4 v12, 0x5

    const/16 v15, 0xa

    invoke-direct {v3, v9, v7, v12, v15}, Lh1/a$d;-><init>(ILjava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v9, "GPSAltitudeRef"

    const/4 v15, 0x1

    invoke-direct {v7, v9, v12, v15}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v15, "GPSAltitude"

    move-object/from16 v53, v3

    const/4 v3, 0x6

    invoke-direct {v9, v15, v3, v12}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v15, "GPSTimeStamp"

    move-object/from16 v54, v7

    const/4 v7, 0x7

    invoke-direct {v3, v15, v7, v12}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v12, "GPSSatellites"

    move-object/from16 v55, v3

    const/4 v3, 0x2

    const/16 v15, 0x8

    invoke-direct {v7, v12, v15, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v12, Lh1/a$d;

    const-string v15, "GPSStatus"

    move-object/from16 v56, v7

    const/16 v7, 0x9

    invoke-direct {v12, v15, v7, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v15, "GPSMeasureMode"

    move-object/from16 v57, v9

    const/16 v9, 0xa

    invoke-direct {v7, v15, v9, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v15, "GPSDOP"

    move-object/from16 v58, v7

    const/4 v3, 0x5

    const/16 v7, 0xb

    invoke-direct {v9, v15, v7, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v15, "GPSSpeedRef"

    move-object/from16 v59, v9

    const/4 v3, 0x2

    const/16 v9, 0xc

    invoke-direct {v7, v15, v9, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v15, "GPSSpeed"

    move-object/from16 v60, v7

    const/4 v3, 0x5

    const/16 v7, 0xd

    invoke-direct {v9, v15, v7, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v15, "GPSTrackRef"

    move-object/from16 v61, v9

    const/4 v3, 0x2

    const/16 v9, 0xe

    invoke-direct {v7, v15, v9, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v15, "GPSTrack"

    move-object/from16 v62, v7

    const/4 v3, 0x5

    const/16 v7, 0xf

    invoke-direct {v9, v15, v7, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v15, "GPSImgDirectionRef"

    move-object/from16 v63, v9

    const/4 v3, 0x2

    const/16 v9, 0x10

    invoke-direct {v7, v15, v9, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v15, "GPSImgDirection"

    move-object/from16 v64, v7

    const/4 v3, 0x5

    const/16 v7, 0x11

    invoke-direct {v9, v15, v7, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v15, "GPSMapDatum"

    move-object/from16 v65, v9

    const/4 v3, 0x2

    const/16 v9, 0x12

    invoke-direct {v7, v15, v9, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v15, "GPSDestLatitudeRef"

    move-object/from16 v66, v7

    const/16 v7, 0x13

    invoke-direct {v9, v15, v7, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v15, "GPSDestLatitude"

    const/16 v3, 0x14

    move-object/from16 v67, v9

    const/4 v9, 0x5

    invoke-direct {v7, v15, v3, v9}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v15, "GPSDestLongitudeRef"

    const/16 v9, 0x15

    move-object/from16 v68, v7

    const/4 v7, 0x2

    invoke-direct {v3, v15, v9, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v15, "GPSDestLongitude"

    const/16 v7, 0x16

    move-object/from16 v69, v3

    const/4 v3, 0x5

    invoke-direct {v9, v15, v7, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v15, "GPSDestBearingRef"

    move-object/from16 v70, v9

    const/4 v3, 0x2

    const/16 v9, 0x17

    invoke-direct {v7, v15, v9, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v15, "GPSDestBearing"

    const/16 v3, 0x18

    move-object/from16 v71, v7

    const/4 v7, 0x5

    invoke-direct {v9, v15, v3, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v15, "GPSDestDistanceRef"

    const/16 v7, 0x19

    move-object/from16 v73, v9

    const/4 v9, 0x2

    invoke-direct {v3, v15, v7, v9}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v9, "GPSDestDistance"

    move-object/from16 v74, v3

    const/16 v3, 0x1a

    const/4 v15, 0x5

    invoke-direct {v7, v9, v3, v15}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v9, "GPSProcessingMethod"

    const/16 v15, 0x1b

    move-object/from16 v76, v7

    const/4 v7, 0x7

    invoke-direct {v3, v9, v15, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v15, "GPSAreaInformation"

    move-object/from16 v77, v3

    const/16 v3, 0x1c

    invoke-direct {v9, v15, v3, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v7, "GPSDateStamp"

    const/16 v15, 0x1d

    move-object/from16 v78, v9

    const/4 v9, 0x2

    invoke-direct {v3, v7, v15, v9}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v9, "GPSDifferential"

    const/16 v15, 0x1e

    move-object/from16 v80, v3

    const/4 v3, 0x3

    invoke-direct {v7, v9, v15, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v9, Lh1/a$d;

    const-string v15, "GPSHPositioningError"

    const/16 v37, 0x3

    const/16 v3, 0x1f

    move-object/from16 v81, v7

    const/4 v7, 0x5

    invoke-direct {v9, v15, v3, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    const/16 v3, 0x20

    new-array v3, v3, [Lh1/a$d;

    const/16 v16, 0x0

    aput-object v48, v3, v16

    const/16 v21, 0x1

    aput-object v49, v3, v21

    const/16 v27, 0x2

    aput-object v51, v3, v27

    aput-object v52, v3, v37

    const/16 v29, 0x4

    aput-object v53, v3, v29

    aput-object v54, v3, v7

    const/16 v24, 0x6

    aput-object v57, v3, v24

    const/16 v22, 0x7

    aput-object v55, v3, v22

    const/16 v19, 0x8

    aput-object v56, v3, v19

    const/16 v43, 0x9

    aput-object v12, v3, v43

    const/16 v17, 0xa

    aput-object v58, v3, v17

    const/16 v31, 0xb

    aput-object v59, v3, v31

    const/16 v32, 0xc

    aput-object v60, v3, v32

    const/16 v34, 0xd

    aput-object v61, v3, v34

    const/16 v18, 0xe

    aput-object v62, v3, v18

    const/16 v35, 0xf

    aput-object v63, v3, v35

    const/16 v38, 0x10

    aput-object v64, v3, v38

    const/16 v39, 0x11

    aput-object v65, v3, v39

    const/16 v41, 0x12

    aput-object v66, v3, v41

    const/16 v7, 0x13

    aput-object v67, v3, v7

    const/16 v7, 0x14

    aput-object v68, v3, v7

    const/16 v7, 0x15

    aput-object v69, v3, v7

    const/16 v7, 0x16

    aput-object v70, v3, v7

    const/16 v79, 0x17

    aput-object v71, v3, v79

    const/16 v7, 0x18

    aput-object v73, v3, v7

    const/16 v7, 0x19

    aput-object v74, v3, v7

    const/16 v42, 0x1a

    aput-object v76, v3, v42

    const/16 v7, 0x1b

    aput-object v77, v3, v7

    const/16 v7, 0x1c

    aput-object v78, v3, v7

    const/16 v7, 0x1d

    aput-object v80, v3, v7

    const/16 v7, 0x1e

    aput-object v81, v3, v7

    const/16 v7, 0x1f

    aput-object v9, v3, v7

    new-instance v7, Lh1/a$d;

    const-string v9, "InteroperabilityIndex"

    const/4 v12, 0x1

    const/4 v15, 0x2

    invoke-direct {v7, v9, v12, v15}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-array v9, v12, [Lh1/a$d;

    const/16 v16, 0x0

    aput-object v7, v9, v16

    new-instance v7, Lh1/a$d;

    const/4 v12, 0x4

    const/16 v15, 0xfe

    invoke-direct {v7, v10, v15, v12}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v10, Lh1/a$d;

    const/16 v15, 0xff

    invoke-direct {v10, v2, v15, v12}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v2, Lh1/a$d;

    const-string v15, "ThumbnailImageWidth"

    move-object/from16 v20, v3

    move-object/from16 v23, v7

    const/4 v3, 0x3

    const/16 v7, 0x100

    invoke-direct {v2, v7, v15, v3, v12}, Lh1/a$d;-><init>(ILjava/lang/String;II)V

    new-instance v7, Lh1/a$d;

    const-string v15, "ThumbnailImageLength"

    move-object/from16 v48, v2

    const/16 v2, 0x101

    invoke-direct {v7, v2, v15, v3, v12}, Lh1/a$d;-><init>(ILjava/lang/String;II)V

    new-instance v2, Lh1/a$d;

    const/16 v12, 0x102

    invoke-direct {v2, v4, v12, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v4, Lh1/a$d;

    const/16 v12, 0x103

    invoke-direct {v4, v5, v12, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v5, Lh1/a$d;

    const/16 v12, 0x106

    invoke-direct {v5, v8, v12, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v8, Lh1/a$d;

    const/16 v12, 0x10e

    const/4 v15, 0x2

    invoke-direct {v8, v0, v12, v15}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v0, Lh1/a$d;

    const/16 v12, 0x10f

    invoke-direct {v0, v14, v12, v15}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v12, Lh1/a$d;

    const-string v14, "Model"

    const/16 v3, 0x110

    invoke-direct {v12, v14, v3, v15}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    move-object/from16 v33, v0

    const/16 v0, 0x111

    const/4 v14, 0x3

    const/4 v15, 0x4

    invoke-direct {v3, v0, v13, v14, v15}, Lh1/a$d;-><init>(ILjava/lang/String;II)V

    new-instance v0, Lh1/a$d;

    const-string v15, "ThumbnailOrientation"

    move-object/from16 v36, v2

    const/16 v2, 0x112

    invoke-direct {v0, v15, v2, v14}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v2, Lh1/a$d;

    const-string v15, "SamplesPerPixel"

    move-object/from16 v40, v0

    const/16 v0, 0x115

    invoke-direct {v2, v15, v0, v14}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v0, Lh1/a$d;

    const-string v15, "RowsPerStrip"

    move-object/from16 v49, v2

    const/16 v2, 0x116

    move-object/from16 v51, v3

    const/4 v3, 0x4

    invoke-direct {v0, v2, v15, v14, v3}, Lh1/a$d;-><init>(ILjava/lang/String;II)V

    new-instance v2, Lh1/a$d;

    const-string v15, "StripByteCounts"

    move-object/from16 v52, v0

    const/16 v0, 0x117

    invoke-direct {v2, v0, v15, v14, v3}, Lh1/a$d;-><init>(ILjava/lang/String;II)V

    new-instance v0, Lh1/a$d;

    const-string v3, "XResolution"

    const/16 v14, 0x11a

    const/4 v15, 0x5

    invoke-direct {v0, v3, v14, v15}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v14, "YResolution"

    move-object/from16 v53, v0

    const/16 v0, 0x11b

    invoke-direct {v3, v14, v0, v15}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v0, Lh1/a$d;

    const-string v14, "PlanarConfiguration"

    const/16 v15, 0x11c

    move-object/from16 v54, v2

    const/4 v2, 0x3

    invoke-direct {v0, v14, v15, v2}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v14, Lh1/a$d;

    const-string v15, "ResolutionUnit"

    move-object/from16 v55, v0

    const/16 v0, 0x128

    invoke-direct {v14, v15, v0, v2}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v0, Lh1/a$d;

    const-string v15, "TransferFunction"

    move-object/from16 v56, v3

    const/16 v3, 0x12d

    invoke-direct {v0, v15, v3, v2}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v2, Lh1/a$d;

    const-string v3, "Software"

    const/16 v15, 0x131

    move-object/from16 v57, v0

    const/4 v0, 0x2

    invoke-direct {v2, v3, v15, v0}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v15, "DateTime"

    move-object/from16 v58, v2

    const/16 v2, 0x132

    invoke-direct {v3, v15, v2, v0}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v2, Lh1/a$d;

    const-string v15, "Artist"

    move-object/from16 v59, v3

    const/16 v3, 0x13b

    invoke-direct {v2, v15, v3, v0}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v0, Lh1/a$d;

    const-string v3, "WhitePoint"

    const/16 v15, 0x13e

    move-object/from16 v60, v2

    const/4 v2, 0x5

    invoke-direct {v0, v3, v15, v2}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v15, "PrimaryChromaticities"

    move-object/from16 v61, v0

    const/16 v0, 0x13f

    invoke-direct {v3, v15, v0, v2}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v0, Lh1/a$d;

    const/16 v2, 0x14a

    const/4 v15, 0x4

    invoke-direct {v0, v6, v2, v15}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v2, Lh1/a$d;

    move-object/from16 v62, v0

    const-string v0, "JPEGInterchangeFormat"

    move-object/from16 v63, v3

    const/16 v3, 0x201

    invoke-direct {v2, v0, v3, v15}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v0, Lh1/a$d;

    const-string v3, "JPEGInterchangeFormatLength"

    move-object/from16 v64, v2

    const/16 v2, 0x202

    invoke-direct {v0, v3, v2, v15}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v2, Lh1/a$d;

    const-string v3, "YCbCrCoefficients"

    const/16 v15, 0x211

    move-object/from16 v65, v0

    const/4 v0, 0x5

    invoke-direct {v2, v3, v15, v0}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v0, Lh1/a$d;

    const-string v3, "YCbCrSubSampling"

    const/16 v15, 0x212

    move-object/from16 v66, v2

    const/4 v2, 0x3

    invoke-direct {v0, v3, v15, v2}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const-string v15, "YCbCrPositioning"

    move-object/from16 v67, v0

    const/16 v0, 0x213

    invoke-direct {v3, v15, v0, v2}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v0, Lh1/a$d;

    const-string v2, "ReferenceBlackWhite"

    const/16 v15, 0x214

    move-object/from16 v68, v3

    const/4 v3, 0x5

    invoke-direct {v0, v2, v15, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v2, Lh1/a$d;

    const-string v3, "Copyright"

    const v15, 0x8298

    move-object/from16 v69, v0

    const/4 v0, 0x2

    invoke-direct {v2, v3, v15, v0}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v0, Lh1/a$d;

    const/4 v3, 0x4

    const v15, 0x8769

    invoke-direct {v0, v11, v15, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v15, Lh1/a$d;

    move-object/from16 v70, v0

    const v0, 0x8825

    invoke-direct {v15, v1, v0, v3}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v0, Lh1/a$d;

    const-string v3, "DNGVersion"

    move-object/from16 v71, v2

    const v2, 0xc612

    move-object/from16 v73, v4

    const/4 v4, 0x1

    invoke-direct {v0, v3, v2, v4}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v2, Lh1/a$d;

    const-string v3, "DefaultCropSize"

    const/16 v21, 0x1

    const v4, 0xc620

    move-object/from16 v74, v0

    move-object/from16 v76, v5

    const/4 v0, 0x3

    const/4 v5, 0x4

    invoke-direct {v2, v4, v3, v0, v5}, Lh1/a$d;-><init>(ILjava/lang/String;II)V

    const/16 v3, 0x25

    new-array v3, v3, [Lh1/a$d;

    const/16 v16, 0x0

    aput-object v23, v3, v16

    aput-object v10, v3, v21

    const/16 v27, 0x2

    aput-object v48, v3, v27

    aput-object v7, v3, v0

    aput-object v36, v3, v5

    const/16 v25, 0x5

    aput-object v73, v3, v25

    const/16 v24, 0x6

    aput-object v76, v3, v24

    const/16 v22, 0x7

    aput-object v8, v3, v22

    const/16 v19, 0x8

    aput-object v33, v3, v19

    const/16 v43, 0x9

    aput-object v12, v3, v43

    const/16 v17, 0xa

    aput-object v51, v3, v17

    const/16 v31, 0xb

    aput-object v40, v3, v31

    const/16 v32, 0xc

    aput-object v49, v3, v32

    const/16 v34, 0xd

    aput-object v52, v3, v34

    const/16 v18, 0xe

    aput-object v54, v3, v18

    const/16 v35, 0xf

    aput-object v53, v3, v35

    const/16 v38, 0x10

    aput-object v56, v3, v38

    const/16 v39, 0x11

    aput-object v55, v3, v39

    const/16 v41, 0x12

    aput-object v14, v3, v41

    const/16 v0, 0x13

    aput-object v57, v3, v0

    const/16 v0, 0x14

    aput-object v58, v3, v0

    const/16 v0, 0x15

    aput-object v59, v3, v0

    const/16 v0, 0x16

    aput-object v60, v3, v0

    const/16 v79, 0x17

    aput-object v61, v3, v79

    const/16 v0, 0x18

    aput-object v63, v3, v0

    const/16 v0, 0x19

    aput-object v62, v3, v0

    const/16 v42, 0x1a

    aput-object v64, v3, v42

    const/16 v0, 0x1b

    aput-object v65, v3, v0

    const/16 v0, 0x1c

    aput-object v66, v3, v0

    const/16 v0, 0x1d

    aput-object v67, v3, v0

    const/16 v0, 0x1e

    aput-object v68, v3, v0

    const/16 v0, 0x1f

    aput-object v69, v3, v0

    const/16 v0, 0x20

    aput-object v71, v3, v0

    const/16 v0, 0x21

    aput-object v70, v3, v0

    const/16 v0, 0x22

    aput-object v15, v3, v0

    const/16 v0, 0x23

    aput-object v74, v3, v0

    const/16 v0, 0x24

    aput-object v2, v3, v0

    new-instance v0, Lh1/a$d;

    const/16 v2, 0x111

    const/4 v7, 0x3

    invoke-direct {v0, v13, v2, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lh1/a;->F:Lh1/a$d;

    new-instance v0, Lh1/a$d;

    const-string v2, "ThumbnailImage"

    const/16 v4, 0x100

    const/4 v7, 0x7

    invoke-direct {v0, v2, v4, v7}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v2, Lh1/a$d;

    const-string v4, "CameraSettingsIFDPointer"

    const/16 v5, 0x2020

    const/4 v12, 0x4

    invoke-direct {v2, v4, v5, v12}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v4, Lh1/a$d;

    const-string v5, "ImageProcessingIFDPointer"

    const/16 v7, 0x2040

    invoke-direct {v4, v5, v7, v12}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    const/4 v7, 0x3

    new-array v5, v7, [Lh1/a$d;

    const/16 v16, 0x0

    aput-object v0, v5, v16

    const/4 v15, 0x1

    aput-object v2, v5, v15

    const/4 v7, 0x2

    aput-object v4, v5, v7

    new-instance v0, Lh1/a$d;

    const-string v2, "PreviewImageStart"

    const/16 v4, 0x101

    invoke-direct {v0, v2, v4, v12}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v2, Lh1/a$d;

    const-string v4, "PreviewImageLength"

    const/16 v8, 0x102

    invoke-direct {v2, v4, v8, v12}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-array v4, v7, [Lh1/a$d;

    aput-object v0, v4, v16

    aput-object v2, v4, v15

    new-instance v0, Lh1/a$d;

    const-string v2, "AspectFrame"

    const/16 v7, 0x1113

    const/4 v14, 0x3

    invoke-direct {v0, v2, v7, v14}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-array v2, v15, [Lh1/a$d;

    aput-object v0, v2, v16

    new-instance v0, Lh1/a$d;

    const-string v7, "ColorSpace"

    const/16 v8, 0x37

    invoke-direct {v0, v7, v8, v14}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-array v7, v15, [Lh1/a$d;

    aput-object v0, v7, v16

    const/16 v0, 0xa

    new-array v8, v0, [[Lh1/a$d;

    aput-object v45, v8, v16

    aput-object v47, v8, v15

    const/16 v27, 0x2

    aput-object v20, v8, v27

    aput-object v9, v8, v14

    const/4 v12, 0x4

    aput-object v3, v8, v12

    const/16 v25, 0x5

    aput-object v45, v8, v25

    const/16 v24, 0x6

    aput-object v5, v8, v24

    const/16 v22, 0x7

    aput-object v4, v8, v22

    const/16 v19, 0x8

    aput-object v2, v8, v19

    const/16 v43, 0x9

    aput-object v7, v8, v43

    sput-object v8, Lh1/a;->G:[[Lh1/a$d;

    new-instance v0, Lh1/a$d;

    const/16 v2, 0x14a

    invoke-direct {v0, v6, v2, v12}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v2, Lh1/a$d;

    const v15, 0x8769

    invoke-direct {v2, v11, v15, v12}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v3, Lh1/a$d;

    const v4, 0x8825

    invoke-direct {v3, v1, v4, v12}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v1, Lh1/a$d;

    const-string v4, "InteroperabilityIFDPointer"

    const v5, 0xa005

    invoke-direct {v1, v4, v5, v12}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v4, Lh1/a$d;

    const-string v5, "CameraSettingsIFDPointer"

    const/16 v6, 0x2020

    const/4 v12, 0x1

    invoke-direct {v4, v5, v6, v12}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    new-instance v5, Lh1/a$d;

    const-string v6, "ImageProcessingIFDPointer"

    const/16 v7, 0x2040

    invoke-direct {v5, v6, v7, v12}, Lh1/a$d;-><init>(Ljava/lang/String;II)V

    const/4 v6, 0x6

    new-array v6, v6, [Lh1/a$d;

    const/16 v16, 0x0

    aput-object v0, v6, v16

    aput-object v2, v6, v12

    const/16 v27, 0x2

    aput-object v3, v6, v27

    const/16 v37, 0x3

    aput-object v1, v6, v37

    const/16 v29, 0x4

    aput-object v4, v6, v29

    const/16 v25, 0x5

    aput-object v5, v6, v25

    sput-object v6, Lh1/a;->H:[Lh1/a$d;

    const/16 v9, 0xa

    new-array v0, v9, [Ljava/util/HashMap;

    sput-object v0, Lh1/a;->I:[Ljava/util/HashMap;

    new-array v0, v9, [Ljava/util/HashMap;

    sput-object v0, Lh1/a;->J:[Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashSet;

    const-string v1, "SubjectDistance"

    const-string v2, "GPSTimeStamp"

    const-string v3, "FNumber"

    const-string v4, "DigitalZoomRatio"

    const-string v5, "ExposureTime"

    filled-new-array {v3, v4, v5, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lh1/a;->K:Ljava/util/HashSet;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lh1/a;->L:Ljava/util/HashMap;

    const-string v0, "US-ASCII"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lh1/a;->M:Ljava/nio/charset/Charset;

    const-string v1, "Exif\u0000\u0000"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lh1/a;->N:[B

    const-string v1, "http://ns.adobe.com/xap/1.0/\u0000"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    sput-object v0, Lh1/a;->O:[B

    new-instance v0, Ljava/text/SimpleDateFormat;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "yyyy:MM:dd HH:mm:ss"

    invoke-direct {v0, v2, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    const-string v2, "UTC"

    invoke-static {v2}, Lj$/util/DesugarTimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {v0, v2, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    const-string v1, "UTC"

    invoke-static {v1}, Lj$/util/DesugarTimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    const/4 v15, 0x0

    :goto_dd4
    sget-object v0, Lh1/a;->G:[[Lh1/a$d;

    array-length v1, v0

    if-ge v15, v1, :cond_e0f

    sget-object v1, Lh1/a;->I:[Ljava/util/HashMap;

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    aput-object v2, v1, v15

    sget-object v1, Lh1/a;->J:[Ljava/util/HashMap;

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    aput-object v2, v1, v15

    aget-object v0, v0, v15

    array-length v1, v0

    const/4 v2, 0x0

    :goto_def
    if-ge v2, v1, :cond_e0c

    aget-object v3, v0, v2

    sget-object v4, Lh1/a;->I:[Ljava/util/HashMap;

    aget-object v4, v4, v15

    iget v5, v3, Lh1/a$d;->a:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v4, Lh1/a;->J:[Ljava/util/HashMap;

    aget-object v4, v4, v15

    iget-object v5, v3, Lh1/a$d;->b:Ljava/lang/String;

    invoke-virtual {v4, v5, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_def

    :cond_e0c
    add-int/lit8 v15, v15, 0x1

    goto :goto_dd4

    :cond_e0f
    sget-object v0, Lh1/a;->L:Ljava/util/HashMap;

    sget-object v1, Lh1/a;->H:[Lh1/a$d;

    const/16 v16, 0x0

    aget-object v2, v1, v16

    iget v2, v2, Lh1/a$d;->a:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v3, v89

    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v21, 0x1

    aget-object v2, v1, v21

    iget v2, v2, Lh1/a$d;->a:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v3, v75

    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v27, 0x2

    aget-object v2, v1, v27

    iget v2, v2, Lh1/a$d;->a:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v3, v72

    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v37, 0x3

    aget-object v2, v1, v37

    iget v2, v2, Lh1/a$d;->a:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v3, v50

    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v29, 0x4

    aget-object v2, v1, v29

    iget v2, v2, Lh1/a$d;->a:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v3, v46

    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v25, 0x5

    aget-object v1, v1, v25

    iget v1, v1, Lh1/a$d;->a:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object/from16 v2, v44

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, ".*[1-9].*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    const-string v0, "^(\\d{2}):(\\d{2}):(\\d{2})$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    const-string v0, "^(\\d{4}):(\\d{2}):(\\d{2})\\s(\\d{2}):(\\d{2}):(\\d{2})$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    const-string v0, "^(\\d{4})-(\\d{2})-(\\d{2})\\s(\\d{2}):(\\d{2}):(\\d{2})$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    return-void

    :array_e82
    .array-data 1
        -0x1t
        -0x28t
        -0x1t
    .end array-data

    :array_e88
    .array-data 1
        0x66t
        0x74t
        0x79t
        0x70t
    .end array-data

    :array_e8e
    .array-data 1
        0x6dt
        0x69t
        0x66t
        0x31t
    .end array-data

    :array_e94
    .array-data 1
        0x68t
        0x65t
        0x69t
        0x63t
    .end array-data

    :array_e9a
    .array-data 1
        0x4ft
        0x4ct
        0x59t
        0x4dt
        0x50t
        0x0t
    .end array-data

    nop

    :array_ea2
    .array-data 1
        0x4ft
        0x4ct
        0x59t
        0x4dt
        0x50t
        0x55t
        0x53t
        0x0t
        0x49t
        0x49t
    .end array-data

    nop

    :array_eac
    .array-data 1
        -0x77t
        0x50t
        0x4et
        0x47t
        0xdt
        0xat
        0x1at
        0xat
    .end array-data

    :array_eb4
    .array-data 1
        0x65t
        0x58t
        0x49t
        0x66t
    .end array-data

    :array_eba
    .array-data 1
        0x49t
        0x48t
        0x44t
        0x52t
    .end array-data

    :array_ec0
    .array-data 1
        0x49t
        0x45t
        0x4et
        0x44t
    .end array-data

    :array_ec6
    .array-data 1
        0x52t
        0x49t
        0x46t
        0x46t
    .end array-data

    :array_ecc
    .array-data 1
        0x57t
        0x45t
        0x42t
        0x50t
    .end array-data

    :array_ed2
    .array-data 1
        0x45t
        0x58t
        0x49t
        0x46t
    .end array-data

    :array_ed8
    .array-data 4
        0x0
        0x1
        0x1
        0x2
        0x4
        0x8
        0x1
        0x1
        0x2
        0x4
        0x8
        0x4
        0x8
        0x1
    .end array-data

    :array_ef8
    .array-data 1
        0x41t
        0x53t
        0x43t
        0x49t
        0x49t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method public constructor <init>(Lz2/h;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "ExifInterface"

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v1, Lh1/a;->G:[[Lh1/a$d;

    array-length v2, v1

    new-array v2, v2, [Ljava/util/HashMap;

    iput-object v2, p0, Lh1/a;->c:[Ljava/util/HashMap;

    new-instance v2, Ljava/util/HashSet;

    array-length v3, v1

    invoke-direct {v2, v3}, Ljava/util/HashSet;-><init>(I)V

    iput-object v2, p0, Lh1/a;->d:Ljava/util/HashSet;

    sget-object v2, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    iput-object v2, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    const/4 v2, 0x0

    iput-object v2, p0, Lh1/a;->a:Ljava/io/FileDescriptor;

    sget-boolean v2, Lh1/a;->k:Z

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_1f
    :try_start_1f
    array-length v5, v1

    if-ge v4, v5, :cond_37

    iget-object v5, p0, Lh1/a;->c:[Ljava/util/HashMap;

    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    aput-object v6, v5, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_1f

    :catchall_2e
    move-exception p1

    goto/16 :goto_ae

    :catch_31
    move-exception p1

    goto/16 :goto_a6

    :catch_34
    move-exception p1

    goto/16 :goto_a6

    :cond_37
    new-instance v1, Ljava/io/BufferedInputStream;

    const/16 v4, 0x1388

    invoke-direct {v1, p1, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    invoke-virtual {p0, v1}, Lh1/a;->f(Ljava/io/BufferedInputStream;)I

    move-result p1

    iput p1, p0, Lh1/a;->b:I

    const/16 v4, 0xe

    const/16 v5, 0xd

    const/16 v6, 0x9

    const/4 v7, 0x4

    if-eq p1, v7, :cond_7f

    if-eq p1, v6, :cond_7f

    if-eq p1, v5, :cond_7f

    if-ne p1, v4, :cond_54

    goto :goto_7f

    :cond_54
    new-instance p1, Lh1/a$f;

    invoke-direct {p1, v1}, Lh1/a$f;-><init>(Ljava/io/InputStream;)V

    iget v1, p0, Lh1/a;->b:I

    const/16 v3, 0xc

    if-ne v1, v3, :cond_63

    invoke-virtual {p0, p1}, Lh1/a;->d(Lh1/a$f;)V

    goto :goto_75

    :cond_63
    const/4 v3, 0x7

    if-ne v1, v3, :cond_6a

    invoke-virtual {p0, p1}, Lh1/a;->g(Lh1/a$f;)V

    goto :goto_75

    :cond_6a
    const/16 v3, 0xa

    if-ne v1, v3, :cond_72

    invoke-virtual {p0, p1}, Lh1/a;->k(Lh1/a$f;)V

    goto :goto_75

    :cond_72
    invoke-virtual {p0, p1}, Lh1/a;->j(Lh1/a$f;)V

    :goto_75
    iget v1, p0, Lh1/a;->g:I

    int-to-long v3, v1

    invoke-virtual {p1, v3, v4}, Lh1/a$f;->b(J)V

    invoke-virtual {p0, p1}, Lh1/a;->u(Lh1/a$b;)V

    goto :goto_9d

    :cond_7f
    :goto_7f
    new-instance p1, Lh1/a$b;

    invoke-direct {p1, v1}, Lh1/a$b;-><init>(Ljava/io/InputStream;)V

    iget v1, p0, Lh1/a;->b:I

    if-ne v1, v7, :cond_8c

    invoke-virtual {p0, p1, v3, v3}, Lh1/a;->e(Lh1/a$b;II)V

    goto :goto_9d

    :cond_8c
    if-ne v1, v5, :cond_92

    invoke-virtual {p0, p1}, Lh1/a;->h(Lh1/a$b;)V

    goto :goto_9d

    :cond_92
    if-ne v1, v6, :cond_98

    invoke-virtual {p0, p1}, Lh1/a;->i(Lh1/a$b;)V

    goto :goto_9d

    :cond_98
    if-ne v1, v4, :cond_9d

    invoke-virtual {p0, p1}, Lh1/a;->l(Lh1/a$b;)V
    :try_end_9d
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_9d} :catch_34
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_1f .. :try_end_9d} :catch_31
    .catchall {:try_start_1f .. :try_end_9d} :catchall_2e

    :cond_9d
    :goto_9d
    invoke-virtual {p0}, Lh1/a;->a()V

    if-eqz v2, :cond_bd

    :goto_a2
    invoke-virtual {p0}, Lh1/a;->p()V

    goto :goto_bd

    :goto_a6
    if-eqz v2, :cond_b7

    :try_start_a8
    const-string v1, "Invalid image: ExifInterface got an unsupported image format file(ExifInterface supports JPEG and some RAW image formats only) or a corrupted JPEG file to ExifInterface."

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_ad
    .catchall {:try_start_a8 .. :try_end_ad} :catchall_2e

    goto :goto_b7

    :goto_ae
    invoke-virtual {p0}, Lh1/a;->a()V

    if-eqz v2, :cond_b6

    invoke-virtual {p0}, Lh1/a;->p()V

    :cond_b6
    throw p1

    :cond_b7
    :goto_b7
    invoke-virtual {p0}, Lh1/a;->a()V

    if-eqz v2, :cond_bd

    goto :goto_a2

    :cond_bd
    :goto_bd
    return-void
.end method

.method public static q(Lh1/a$b;)Ljava/nio/ByteOrder;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lh1/a$b;->readShort()S

    move-result p0

    const/16 v0, 0x4949

    if-eq p0, v0, :cond_27

    const/16 v0, 0x4d4d

    if-ne p0, v0, :cond_f

    sget-object p0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    return-object p0

    :cond_f
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid byte order: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_27
    sget-object p0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    return-object p0
.end method


# virtual methods
.method public final a()V
    .registers 9

    const-string v0, "DateTimeOriginal"

    invoke-virtual {p0, v0}, Lh1/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    iget-object v2, p0, Lh1/a;->c:[Ljava/util/HashMap;

    if-eqz v0, :cond_2b

    const-string v3, "DateTime"

    invoke-virtual {p0, v3}, Lh1/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_2b

    aget-object v4, v2, v1

    const-string v5, "\u0000"

    invoke-virtual {v0, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v5, Lh1/a;->M:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    new-instance v5, Lh1/a$c;

    const/4 v6, 0x2

    array-length v7, v0

    invoke-direct {v5, v6, v0, v7}, Lh1/a$c;-><init>(I[BI)V

    invoke-virtual {v4, v3, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2b
    const-string v0, "ImageWidth"

    invoke-virtual {p0, v0}, Lh1/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide/16 v4, 0x0

    if-nez v3, :cond_40

    aget-object v3, v2, v1

    iget-object v6, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-static {v4, v5, v6}, Lh1/a$c;->a(JLjava/nio/ByteOrder;)Lh1/a$c;

    move-result-object v6

    invoke-virtual {v3, v0, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_40
    const-string v0, "ImageLength"

    invoke-virtual {p0, v0}, Lh1/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_53

    aget-object v3, v2, v1

    iget-object v6, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-static {v4, v5, v6}, Lh1/a$c;->a(JLjava/nio/ByteOrder;)Lh1/a$c;

    move-result-object v6

    invoke-virtual {v3, v0, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_53
    const-string v0, "Orientation"

    invoke-virtual {p0, v0}, Lh1/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_66

    aget-object v1, v2, v1

    iget-object v3, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-static {v4, v5, v3}, Lh1/a$c;->a(JLjava/nio/ByteOrder;)Lh1/a$c;

    move-result-object v3

    invoke-virtual {v1, v0, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_66
    const-string v0, "LightSource"

    invoke-virtual {p0, v0}, Lh1/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_7a

    const/4 v1, 0x1

    aget-object v1, v2, v1

    iget-object v2, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-static {v4, v5, v2}, Lh1/a$c;->a(JLjava/nio/ByteOrder;)Lh1/a$c;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7a
    return-void
.end method

.method public final b(Ljava/lang/String;)Ljava/lang/String;
    .registers 11

    invoke-virtual {p0, p1}, Lh1/a;->c(Ljava/lang/String;)Lh1/a$c;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a7

    iget v2, v0, Lh1/a$c;->a:I

    sget-object v3, Lh1/a;->K:Ljava/util/HashSet;

    invoke-virtual {v3, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_18

    iget-object p1, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-virtual {v0, p1}, Lh1/a$c;->f(Ljava/nio/ByteOrder;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_18
    const-string v3, "GPSTimeStamp"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9c

    const/4 p1, 0x5

    const-string v3, "ExifInterface"

    if-eq v2, p1, :cond_3b

    const/16 p1, 0xa

    if-eq v2, p1, :cond_3b

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "GPS Timestamp format is not rational. format="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    :cond_3b
    iget-object p1, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-virtual {v0, p1}, Lh1/a$c;->g(Ljava/nio/ByteOrder;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, [Lh1/a$e;

    if-eqz p1, :cond_86

    array-length v0, p1

    const/4 v2, 0x3

    if-eq v0, v2, :cond_4a

    goto :goto_86

    :cond_4a
    const/4 v0, 0x0

    aget-object v1, p1, v0

    iget-wide v3, v1, Lh1/a$e;->a:J

    long-to-float v3, v3

    iget-wide v4, v1, Lh1/a$e;->b:J

    long-to-float v1, v4

    div-float/2addr v3, v1

    float-to-int v1, v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x1

    aget-object v4, p1, v3

    iget-wide v5, v4, Lh1/a$e;->a:J

    long-to-float v5, v5

    iget-wide v6, v4, Lh1/a$e;->b:J

    long-to-float v4, v6

    div-float/2addr v5, v4

    float-to-int v4, v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x2

    aget-object p1, p1, v5

    iget-wide v6, p1, Lh1/a$e;->a:J

    long-to-float v6, v6

    iget-wide v7, p1, Lh1/a$e;->b:J

    long-to-float p1, v7

    div-float/2addr v6, p1

    float-to-int p1, v6

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v1, v2, v0

    aput-object v4, v2, v3

    aput-object p1, v2, v5

    const-string p1, "%02d:%02d:%02d"

    invoke-static {p1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_86
    :goto_86
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Invalid GPS Timestamp array. array="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    :cond_9c
    :try_start_9c
    iget-object p1, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-virtual {v0, p1}, Lh1/a$c;->d(Ljava/nio/ByteOrder;)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object p1
    :try_end_a6
    .catch Ljava/lang/NumberFormatException; {:try_start_9c .. :try_end_a6} :catch_a7

    return-object p1

    :catch_a7
    :cond_a7
    return-object v1
.end method

.method public final c(Ljava/lang/String;)Lh1/a$c;
    .registers 4

    const-string v0, "ISOSpeedRatings"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const-string p1, "PhotographicSensitivity"

    :cond_a
    const/4 v0, 0x0

    :goto_b
    sget-object v1, Lh1/a;->G:[[Lh1/a$d;

    array-length v1, v1

    if-ge v0, v1, :cond_20

    iget-object v1, p0, Lh1/a;->c:[Ljava/util/HashMap;

    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lh1/a$c;

    if-eqz v1, :cond_1d

    return-object v1

    :cond_1d
    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    :cond_20
    const/4 p1, 0x0

    return-object p1
.end method

.method public final d(Lh1/a$f;)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "yes"

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-lt v1, v2, :cond_103

    new-instance v1, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v1}, Landroid/media/MediaMetadataRetriever;-><init>()V

    :try_start_d
    new-instance v2, Lh1/a$a;

    invoke-direct {v2, p1}, Lh1/a$a;-><init>(Lh1/a$f;)V

    invoke-static {v1, v2}, Lh1/b$b;->a(Landroid/media/MediaMetadataRetriever;Landroid/media/MediaDataSource;)V

    const/16 v2, 0x21

    invoke-virtual {v1, v2}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x22

    invoke-virtual {v1, v3}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x1a

    invoke-virtual {v1, v4}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x11

    invoke-virtual {v1, v5}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_49

    const/16 v0, 0x1d

    invoke-virtual {v1, v0}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v0

    const/16 v4, 0x1e

    invoke-virtual {v1, v4}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x1f

    invoke-virtual {v1, v5}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v5

    goto :goto_65

    :catchall_46
    move-exception p1

    goto/16 :goto_ff

    :cond_49
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_62

    const/16 v0, 0x12

    invoke-virtual {v1, v0}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v0

    const/16 v4, 0x13

    invoke-virtual {v1, v4}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x18

    invoke-virtual {v1, v5}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v5
    :try_end_61
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_61} :catch_f7
    .catchall {:try_start_d .. :try_end_61} :catchall_46

    goto :goto_65

    :cond_62
    const/4 v0, 0x0

    move-object v4, v0

    move-object v5, v4

    :goto_65
    iget-object v6, p0, Lh1/a;->c:[Ljava/util/HashMap;

    const/4 v7, 0x0

    if-eqz v0, :cond_7b

    :try_start_6a
    aget-object v8, v6, v7

    const-string v9, "ImageWidth"

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iget-object v10, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-static {v0, v10}, Lh1/a$c;->c(ILjava/nio/ByteOrder;)Lh1/a$c;

    move-result-object v0

    invoke-virtual {v8, v9, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7b
    if-eqz v4, :cond_8e

    aget-object v0, v6, v7

    const-string v8, "ImageLength"

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    iget-object v9, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-static {v4, v9}, Lh1/a$c;->c(ILjava/nio/ByteOrder;)Lh1/a$c;

    move-result-object v4

    invoke-virtual {v0, v8, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8e
    const/4 v0, 0x6

    if-eqz v5, :cond_b6

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    const/16 v5, 0x5a

    if-eq v4, v5, :cond_a8

    const/16 v5, 0xb4

    if-eq v4, v5, :cond_a6

    const/16 v5, 0x10e

    if-eq v4, v5, :cond_a3

    const/4 v4, 0x1

    goto :goto_a9

    :cond_a3
    const/16 v4, 0x8

    goto :goto_a9

    :cond_a6
    const/4 v4, 0x3

    goto :goto_a9

    :cond_a8
    const/4 v4, 0x6

    :goto_a9
    aget-object v5, v6, v7

    const-string v6, "Orientation"

    iget-object v8, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-static {v4, v8}, Lh1/a$c;->c(ILjava/nio/ByteOrder;)Lh1/a$c;

    move-result-object v4

    invoke-virtual {v5, v6, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_b6
    if-eqz v2, :cond_f3

    if-eqz v3, :cond_f3

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    if-le v3, v0, :cond_eb

    int-to-long v4, v2

    invoke-virtual {p1, v4, v5}, Lh1/a$f;->b(J)V

    new-array v4, v0, [B

    invoke-virtual {p1, v4}, Lh1/a$b;->readFully([B)V

    add-int/2addr v2, v0

    add-int/lit8 v3, v3, -0x6

    sget-object v0, Lh1/a;->N:[B

    invoke-static {v4, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_e3

    new-array v0, v3, [B

    invoke-virtual {p1, v0}, Lh1/a$b;->readFully([B)V

    iput v2, p0, Lh1/a;->g:I

    invoke-virtual {p0, v7, v0}, Lh1/a;->r(I[B)V

    goto :goto_f3

    :cond_e3
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Invalid identifier"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_eb
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Invalid exif length"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_f3
    .catch Ljava/lang/RuntimeException; {:try_start_6a .. :try_end_f3} :catch_f7
    .catchall {:try_start_6a .. :try_end_f3} :catchall_46

    :cond_f3
    :goto_f3
    invoke-virtual {v1}, Landroid/media/MediaMetadataRetriever;->release()V

    return-void

    :catch_f7
    :try_start_f7
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Failed to read EXIF from HEIF file. Given stream is either malformed or unsupported."

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_ff
    .catchall {:try_start_f7 .. :try_end_ff} :catchall_46

    :goto_ff
    invoke-virtual {v1}, Landroid/media/MediaMetadataRetriever;->release()V

    throw p1

    :cond_103
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Reading EXIF from HEIF files is supported from SDK 28 and above"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final e(Lh1/a$b;II)V
    .registers 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    sget-boolean v3, Lh1/a;->k:Z

    if-eqz v3, :cond_d

    invoke-static {v1}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_d
    sget-object v4, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    iput-object v4, v1, Lh1/a$b;->c:Ljava/nio/ByteOrder;

    invoke-virtual {v1}, Lh1/a$b;->readByte()B

    move-result v4

    const-string v5, "Invalid marker: "

    const/4 v6, -0x1

    if-ne v4, v6, :cond_18b

    invoke-virtual {v1}, Lh1/a$b;->readByte()B

    move-result v7

    const/16 v8, -0x28

    if-ne v7, v8, :cond_173

    const/4 v4, 0x2

    const/4 v5, 0x2

    :goto_24
    invoke-virtual {v1}, Lh1/a$b;->readByte()B

    move-result v7

    if-ne v7, v6, :cond_159

    invoke-virtual {v1}, Lh1/a$b;->readByte()B

    move-result v7

    if-eqz v3, :cond_35

    and-int/lit16 v8, v7, 0xff

    invoke-static {v8}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    :cond_35
    const/16 v8, -0x27

    if-eq v7, v8, :cond_154

    const/16 v8, -0x26

    if-ne v7, v8, :cond_3f

    goto/16 :goto_154

    :cond_3f
    invoke-virtual {v1}, Lh1/a$b;->readUnsignedShort()I

    move-result v8

    add-int/lit8 v9, v8, -0x2

    const/4 v10, 0x4

    add-int/2addr v5, v10

    if-eqz v3, :cond_4e

    and-int/lit16 v11, v7, 0xff

    invoke-static {v11}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    :cond_4e
    const-string v11, "Invalid length"

    if-ltz v9, :cond_14e

    const/16 v12, -0x1f

    const/4 v13, 0x0

    iget-object v14, v0, Lh1/a;->c:[Ljava/util/HashMap;

    if-eq v7, v12, :cond_cc

    const/4 v12, -0x2

    const/4 v15, 0x1

    if-eq v7, v12, :cond_a0

    packed-switch v7, :pswitch_data_1a4

    packed-switch v7, :pswitch_data_1b0

    packed-switch v7, :pswitch_data_1ba

    packed-switch v7, :pswitch_data_1c4

    goto/16 :goto_13f

    :pswitch_6b
    invoke-virtual {v1, v15}, Lh1/a$b;->a(I)V

    aget-object v7, v14, v2

    if-eq v2, v10, :cond_75

    const-string v9, "ImageLength"

    goto :goto_77

    :cond_75
    const-string v9, "ThumbnailImageLength"

    :goto_77
    invoke-virtual {v1}, Lh1/a$b;->readUnsignedShort()I

    move-result v12

    int-to-long v12, v12

    iget-object v15, v0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-static {v12, v13, v15}, Lh1/a$c;->a(JLjava/nio/ByteOrder;)Lh1/a$c;

    move-result-object v12

    invoke-virtual {v7, v9, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    aget-object v7, v14, v2

    if-eq v2, v10, :cond_8c

    const-string v9, "ImageWidth"

    goto :goto_8e

    :cond_8c
    const-string v9, "ThumbnailImageWidth"

    :goto_8e
    invoke-virtual {v1}, Lh1/a$b;->readUnsignedShort()I

    move-result v10

    int-to-long v12, v10

    iget-object v10, v0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-static {v12, v13, v10}, Lh1/a$c;->a(JLjava/nio/ByteOrder;)Lh1/a$c;

    move-result-object v10

    invoke-virtual {v7, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v9, v8, -0x7

    goto/16 :goto_13f

    :cond_a0
    new-array v7, v9, [B

    invoke-virtual {v1, v7}, Lh1/a$b;->readFully([B)V

    const-string v8, "UserComment"

    invoke-virtual {v0, v8}, Lh1/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_c9

    aget-object v9, v14, v15

    new-instance v10, Ljava/lang/String;

    sget-object v12, Lh1/a;->M:Ljava/nio/charset/Charset;

    invoke-direct {v10, v7, v12}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const-string v7, "\u0000"

    invoke-virtual {v10, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v12}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v7

    new-instance v10, Lh1/a$c;

    array-length v12, v7

    invoke-direct {v10, v4, v7, v12}, Lh1/a$c;-><init>(I[BI)V

    invoke-virtual {v9, v8, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_c9
    :goto_c9
    const/4 v9, 0x0

    goto/16 :goto_13f

    :cond_cc
    new-array v7, v9, [B

    invoke-virtual {v1, v7}, Lh1/a$b;->readFully([B)V

    add-int v8, v5, v9

    sget-object v10, Lh1/a;->N:[B

    if-nez v10, :cond_d8

    goto :goto_e6

    :cond_d8
    array-length v12, v10

    if-ge v9, v12, :cond_dc

    goto :goto_e6

    :cond_dc
    const/4 v12, 0x0

    :goto_dd
    array-length v15, v10

    if-ge v12, v15, :cond_127

    aget-byte v15, v7, v12

    aget-byte v4, v10, v12

    if-eq v15, v4, :cond_123

    :goto_e6
    sget-object v4, Lh1/a;->O:[B

    if-nez v4, :cond_eb

    goto :goto_13d

    :cond_eb
    array-length v10, v4

    if-ge v9, v10, :cond_ef

    goto :goto_13d

    :cond_ef
    const/4 v10, 0x0

    :goto_f0
    array-length v12, v4

    if-ge v10, v12, :cond_fd

    aget-byte v12, v7, v10

    aget-byte v15, v4, v10

    if-eq v12, v15, :cond_fa

    goto :goto_13d

    :cond_fa
    add-int/lit8 v10, v10, 0x1

    goto :goto_f0

    :cond_fd
    array-length v10, v4

    add-int/2addr v5, v10

    array-length v4, v4

    invoke-static {v7, v4, v9}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    const-string v7, "Xmp"

    invoke-virtual {v0, v7}, Lh1/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_13d

    aget-object v9, v14, v13

    new-instance v16, Lh1/a$c;

    array-length v10, v4

    int-to-long v14, v5

    const/16 v20, 0x1

    move-object/from16 v19, v4

    move/from16 v21, v10

    move-wide/from16 v17, v14

    invoke-direct/range {v16 .. v21}, Lh1/a$c;-><init>(J[BII)V

    move-object/from16 v4, v16

    invoke-virtual {v9, v7, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_13d

    :cond_123
    add-int/lit8 v12, v12, 0x1

    const/4 v4, 0x2

    goto :goto_dd

    :cond_127
    array-length v4, v10

    invoke-static {v7, v4, v9}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    add-int v5, p2, v5

    array-length v7, v10

    add-int/2addr v5, v7

    iput v5, v0, Lh1/a;->g:I

    invoke-virtual {v0, v2, v4}, Lh1/a;->r(I[B)V

    new-instance v5, Lh1/a$b;

    invoke-direct {v5, v4}, Lh1/a$b;-><init>([B)V

    invoke-virtual {v0, v5}, Lh1/a;->u(Lh1/a$b;)V

    :cond_13d
    :goto_13d
    move v5, v8

    goto :goto_c9

    :goto_13f
    if-ltz v9, :cond_148

    invoke-virtual {v1, v9}, Lh1/a$b;->a(I)V

    add-int/2addr v5, v9

    const/4 v4, 0x2

    goto/16 :goto_24

    :cond_148
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v11}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_14e
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v11}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_154
    :goto_154
    iget-object v2, v0, Lh1/a;->e:Ljava/nio/ByteOrder;

    iput-object v2, v1, Lh1/a$b;->c:Ljava/nio/ByteOrder;

    return-void

    :cond_159
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid marker:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    and-int/lit16 v3, v7, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_173
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    and-int/lit16 v3, v4, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_18b
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    and-int/lit16 v3, v4, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    nop

    :pswitch_data_1a4
    .packed-switch -0x40
        :pswitch_6b
        :pswitch_6b
        :pswitch_6b
        :pswitch_6b
    .end packed-switch

    :pswitch_data_1b0
    .packed-switch -0x3b
        :pswitch_6b
        :pswitch_6b
        :pswitch_6b
    .end packed-switch

    :pswitch_data_1ba
    .packed-switch -0x37
        :pswitch_6b
        :pswitch_6b
        :pswitch_6b
    .end packed-switch

    :pswitch_data_1c4
    .packed-switch -0x33
        :pswitch_6b
        :pswitch_6b
        :pswitch_6b
    .end packed-switch
.end method

.method public final f(Ljava/io/BufferedInputStream;)I
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const/16 v2, 0x1388

    invoke-virtual {v0, v2}, Ljava/io/BufferedInputStream;->mark(I)V

    new-array v3, v2, [B

    invoke-virtual {v0, v3}, Ljava/io/InputStream;->read([B)I

    invoke-virtual {v0}, Ljava/io/BufferedInputStream;->reset()V

    const/4 v0, 0x0

    const/4 v4, 0x0

    :goto_13
    sget-object v5, Lh1/a;->p:[B

    array-length v6, v5

    const/4 v7, 0x4

    if-ge v4, v6, :cond_179

    aget-byte v6, v3, v4

    aget-byte v5, v5, v4

    if-eq v6, v5, :cond_175

    const-string v4, "FUJIFILMCCD-RAW"

    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    const/4 v5, 0x0

    :goto_2a
    array-length v6, v4

    if-ge v5, v6, :cond_172

    aget-byte v6, v3, v5

    aget-byte v8, v4, v5

    if-eq v6, v8, :cond_16e

    :try_start_33
    new-instance v6, Lh1/a$b;

    invoke-direct {v6, v3}, Lh1/a$b;-><init>([B)V
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_33 .. :try_end_38} :catch_ac
    .catchall {:try_start_33 .. :try_end_38} :catchall_a9

    :try_start_38
    invoke-virtual {v6}, Lh1/a$b;->readInt()I

    move-result v8

    int-to-long v8, v8

    new-array v10, v7, [B

    invoke-virtual {v6, v10}, Lh1/a$b;->readFully([B)V

    sget-object v11, Lh1/a;->q:[B

    invoke-static {v10, v11}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v10
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_38 .. :try_end_48} :catch_65
    .catchall {:try_start_38 .. :try_end_48} :catchall_62

    if-nez v10, :cond_4f

    :catch_4a
    :cond_4a
    :goto_4a
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V

    goto/16 :goto_b8

    :cond_4f
    const-wide/16 v10, 0x8

    const-wide/16 v12, 0x1

    cmp-long v14, v8, v12

    if-nez v14, :cond_67

    :try_start_57
    invoke-virtual {v6}, Lh1/a$b;->readLong()J

    move-result-wide v8

    const-wide/16 v14, 0x10

    cmp-long v16, v8, v14

    if-gez v16, :cond_68

    goto :goto_4a

    :catchall_62
    move-exception v0

    move-object v4, v6

    goto :goto_af

    :catch_65
    nop

    goto :goto_b5

    :cond_67
    move-wide v14, v10

    :cond_68
    int-to-long v4, v2

    cmp-long v2, v8, v4

    if-lez v2, :cond_6e

    move-wide v8, v4

    :cond_6e
    sub-long/2addr v8, v14

    cmp-long v2, v8, v10

    if-gez v2, :cond_74

    goto :goto_4a

    :cond_74
    new-array v2, v7, [B

    const-wide/16 v4, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_7a
    const-wide/16 v14, 0x4

    div-long v14, v8, v14
    :try_end_7e
    .catch Ljava/lang/Exception; {:try_start_57 .. :try_end_7e} :catch_65
    .catchall {:try_start_57 .. :try_end_7e} :catchall_62

    cmp-long v17, v4, v14

    if-gez v17, :cond_4a

    :try_start_82
    invoke-virtual {v6, v2}, Lh1/a$b;->readFully([B)V
    :try_end_85
    .catch Ljava/io/EOFException; {:try_start_82 .. :try_end_85} :catch_4a
    .catch Ljava/lang/Exception; {:try_start_82 .. :try_end_85} :catch_65
    .catchall {:try_start_82 .. :try_end_85} :catchall_62

    cmp-long v14, v4, v12

    if-nez v14, :cond_8a

    goto :goto_a7

    :cond_8a
    :try_start_8a
    sget-object v14, Lh1/a;->r:[B

    invoke-static {v2, v14}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v14

    if-eqz v14, :cond_94

    const/4 v10, 0x1

    goto :goto_9d

    :cond_94
    sget-object v14, Lh1/a;->s:[B

    invoke-static {v2, v14}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v14
    :try_end_9a
    .catch Ljava/lang/Exception; {:try_start_8a .. :try_end_9a} :catch_65
    .catchall {:try_start_8a .. :try_end_9a} :catchall_62

    if-eqz v14, :cond_9d

    const/4 v11, 0x1

    :cond_9d
    :goto_9d
    if-eqz v10, :cond_a7

    if-eqz v11, :cond_a7

    invoke-virtual {v6}, Ljava/io/InputStream;->close()V

    const/16 v0, 0xc

    return v0

    :cond_a7
    :goto_a7
    add-long/2addr v4, v12

    goto :goto_7a

    :catchall_a9
    move-exception v0

    const/4 v4, 0x0

    goto :goto_af

    :catch_ac
    nop

    const/4 v6, 0x0

    goto :goto_b5

    :goto_af
    if-eqz v4, :cond_b4

    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    :cond_b4
    throw v0

    :goto_b5
    if-eqz v6, :cond_b8

    goto :goto_4a

    :cond_b8
    :goto_b8
    :try_start_b8
    new-instance v2, Lh1/a$b;

    invoke-direct {v2, v3}, Lh1/a$b;-><init>([B)V
    :try_end_bd
    .catch Ljava/lang/Exception; {:try_start_b8 .. :try_end_bd} :catch_e1
    .catchall {:try_start_b8 .. :try_end_bd} :catchall_de

    :try_start_bd
    invoke-static {v2}, Lh1/a;->q(Lh1/a$b;)Ljava/nio/ByteOrder;

    move-result-object v4

    iput-object v4, v1, Lh1/a;->e:Ljava/nio/ByteOrder;

    iput-object v4, v2, Lh1/a$b;->c:Ljava/nio/ByteOrder;

    invoke-virtual {v2}, Lh1/a$b;->readShort()S

    move-result v4
    :try_end_c9
    .catch Ljava/lang/Exception; {:try_start_bd .. :try_end_c9} :catch_dc
    .catchall {:try_start_bd .. :try_end_c9} :catchall_d9

    const/16 v5, 0x4f52

    if-eq v4, v5, :cond_d4

    const/16 v5, 0x5352

    if-ne v4, v5, :cond_d2

    goto :goto_d4

    :cond_d2
    const/4 v4, 0x0

    goto :goto_d5

    :cond_d4
    :goto_d4
    const/4 v4, 0x1

    :goto_d5
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    goto :goto_f0

    :catchall_d9
    move-exception v0

    move-object v4, v2

    goto :goto_e4

    :catch_dc
    nop

    goto :goto_ea

    :catchall_de
    move-exception v0

    const/4 v4, 0x0

    goto :goto_e4

    :catch_e1
    nop

    const/4 v2, 0x0

    goto :goto_ea

    :goto_e4
    if-eqz v4, :cond_e9

    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    :cond_e9
    throw v0

    :goto_ea
    if-eqz v2, :cond_ef

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    :cond_ef
    const/4 v4, 0x0

    :goto_f0
    if-eqz v4, :cond_f4

    const/4 v0, 0x7

    return v0

    :cond_f4
    :try_start_f4
    new-instance v2, Lh1/a$b;

    invoke-direct {v2, v3}, Lh1/a$b;-><init>([B)V
    :try_end_f9
    .catch Ljava/lang/Exception; {:try_start_f4 .. :try_end_f9} :catch_119
    .catchall {:try_start_f4 .. :try_end_f9} :catchall_116

    :try_start_f9
    invoke-static {v2}, Lh1/a;->q(Lh1/a$b;)Ljava/nio/ByteOrder;

    move-result-object v4

    iput-object v4, v1, Lh1/a;->e:Ljava/nio/ByteOrder;

    iput-object v4, v2, Lh1/a$b;->c:Ljava/nio/ByteOrder;

    invoke-virtual {v2}, Lh1/a$b;->readShort()S

    move-result v4
    :try_end_105
    .catch Ljava/lang/Exception; {:try_start_f9 .. :try_end_105} :catch_113
    .catchall {:try_start_f9 .. :try_end_105} :catchall_110

    const/16 v5, 0x55

    if-ne v4, v5, :cond_10b

    const/4 v4, 0x1

    goto :goto_10c

    :cond_10b
    const/4 v4, 0x0

    :goto_10c
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    goto :goto_128

    :catchall_110
    move-exception v0

    move-object v4, v2

    goto :goto_11c

    :catch_113
    nop

    move-object v4, v2

    goto :goto_122

    :catchall_116
    move-exception v0

    const/4 v4, 0x0

    goto :goto_11c

    :catch_119
    nop

    const/4 v4, 0x0

    goto :goto_122

    :goto_11c
    if-eqz v4, :cond_121

    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    :cond_121
    throw v0

    :goto_122
    if-eqz v4, :cond_127

    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    :cond_127
    const/4 v4, 0x0

    :goto_128
    if-eqz v4, :cond_12d

    const/16 v0, 0xa

    return v0

    :cond_12d
    const/4 v2, 0x0

    :goto_12e
    sget-object v4, Lh1/a;->v:[B

    array-length v5, v4

    if-ge v2, v5, :cond_13e

    aget-byte v5, v3, v2

    aget-byte v4, v4, v2

    if-eq v5, v4, :cond_13b

    const/4 v2, 0x0

    goto :goto_13f

    :cond_13b
    add-int/lit8 v2, v2, 0x1

    goto :goto_12e

    :cond_13e
    const/4 v2, 0x1

    :goto_13f
    if-eqz v2, :cond_144

    const/16 v0, 0xd

    return v0

    :cond_144
    const/4 v2, 0x0

    :goto_145
    sget-object v4, Lh1/a;->z:[B

    array-length v5, v4

    if-ge v2, v5, :cond_155

    aget-byte v5, v3, v2

    aget-byte v4, v4, v2

    if-eq v5, v4, :cond_152

    :goto_150
    const/4 v5, 0x0

    goto :goto_169

    :cond_152
    add-int/lit8 v2, v2, 0x1

    goto :goto_145

    :cond_155
    const/4 v2, 0x0

    :goto_156
    sget-object v5, Lh1/a;->A:[B

    array-length v6, v5

    if-ge v2, v6, :cond_168

    array-length v6, v4

    add-int/2addr v6, v2

    add-int/2addr v6, v7

    aget-byte v6, v3, v6

    aget-byte v5, v5, v2

    if-eq v6, v5, :cond_165

    goto :goto_150

    :cond_165
    add-int/lit8 v2, v2, 0x1

    goto :goto_156

    :cond_168
    const/4 v5, 0x1

    :goto_169
    if-eqz v5, :cond_16d

    const/16 v0, 0xe

    :cond_16d
    return v0

    :cond_16e
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_2a

    :cond_172
    const/16 v0, 0x9

    return v0

    :cond_175
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_13

    :cond_179
    return v7
.end method

.method public final g(Lh1/a$f;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lh1/a;->j(Lh1/a$f;)V

    iget-object p1, p0, Lh1/a;->c:[Ljava/util/HashMap;

    const/4 v0, 0x1

    aget-object v1, p1, v0

    const-string v2, "MakerNote"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lh1/a$c;

    if-eqz v1, :cond_dd

    new-instance v2, Lh1/a$f;

    iget-object v1, v1, Lh1/a$c;->d:[B

    invoke-direct {v2, v1}, Lh1/a$f;-><init>([B)V

    iget-object v1, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    iput-object v1, v2, Lh1/a$b;->c:Ljava/nio/ByteOrder;

    sget-object v1, Lh1/a;->t:[B

    array-length v3, v1

    new-array v3, v3, [B

    invoke-virtual {v2, v3}, Lh1/a$b;->readFully([B)V

    const-wide/16 v4, 0x0

    invoke-virtual {v2, v4, v5}, Lh1/a$f;->b(J)V

    sget-object v4, Lh1/a;->u:[B

    array-length v5, v4

    new-array v5, v5, [B

    invoke-virtual {v2, v5}, Lh1/a$b;->readFully([B)V

    invoke-static {v3, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_3e

    const-wide/16 v3, 0x8

    invoke-virtual {v2, v3, v4}, Lh1/a$f;->b(J)V

    goto :goto_49

    :cond_3e
    invoke-static {v5, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_49

    const-wide/16 v3, 0xc

    invoke-virtual {v2, v3, v4}, Lh1/a$f;->b(J)V

    :cond_49
    :goto_49
    const/4 v1, 0x6

    invoke-virtual {p0, v2, v1}, Lh1/a;->s(Lh1/a$f;I)V

    const/4 v1, 0x7

    aget-object v2, p1, v1

    const-string v3, "PreviewImageStart"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lh1/a$c;

    aget-object v1, p1, v1

    const-string v3, "PreviewImageLength"

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lh1/a$c;

    if-eqz v2, :cond_75

    if-eqz v1, :cond_75

    const/4 v3, 0x5

    aget-object v4, p1, v3

    const-string v5, "JPEGInterchangeFormat"

    invoke-virtual {v4, v5, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    aget-object v2, p1, v3

    const-string v3, "JPEGInterchangeFormatLength"

    invoke-virtual {v2, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_75
    const/16 v1, 0x8

    aget-object v1, p1, v1

    const-string v2, "AspectFrame"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lh1/a$c;

    if-eqz v1, :cond_dd

    iget-object v2, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Lh1/a$c;->g(Ljava/nio/ByteOrder;)Ljava/io/Serializable;

    move-result-object v1

    check-cast v1, [I

    if-eqz v1, :cond_c6

    array-length v2, v1

    const/4 v3, 0x4

    if-eq v2, v3, :cond_92

    goto :goto_c6

    :cond_92
    const/4 v2, 0x2

    aget v2, v1, v2

    const/4 v3, 0x0

    aget v4, v1, v3

    if-le v2, v4, :cond_dd

    const/4 v5, 0x3

    aget v5, v1, v5

    aget v1, v1, v0

    if-le v5, v1, :cond_dd

    sub-int/2addr v2, v4

    add-int/2addr v2, v0

    sub-int/2addr v5, v1

    add-int/2addr v5, v0

    if-ge v2, v5, :cond_ab

    add-int/2addr v2, v5

    sub-int v5, v2, v5

    sub-int/2addr v2, v5

    :cond_ab
    iget-object v0, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-static {v2, v0}, Lh1/a$c;->c(ILjava/nio/ByteOrder;)Lh1/a$c;

    move-result-object v0

    iget-object v1, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-static {v5, v1}, Lh1/a$c;->c(ILjava/nio/ByteOrder;)Lh1/a$c;

    move-result-object v1

    aget-object v2, p1, v3

    const-string v4, "ImageWidth"

    invoke-virtual {v2, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    aget-object p1, p1, v3

    const-string v0, "ImageLength"

    invoke-virtual {p1, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_c6
    :goto_c6
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Invalid aspect frame values. frame="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ExifInterface"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_dd
    return-void
.end method

.method public final h(Lh1/a$b;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-boolean v0, Lh1/a;->k:Z

    if-eqz v0, :cond_7

    invoke-static {p1}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_7
    sget-object v0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    iput-object v0, p1, Lh1/a$b;->c:Ljava/nio/ByteOrder;

    sget-object v0, Lh1/a;->v:[B

    array-length v1, v0

    invoke-virtual {p1, v1}, Lh1/a$b;->a(I)V

    array-length v0, v0

    :goto_12
    :try_start_12
    invoke-virtual {p1}, Lh1/a$b;->readInt()I

    move-result v1

    const/4 v2, 0x4

    new-array v2, v2, [B

    invoke-virtual {p1, v2}, Lh1/a$b;->readFully([B)V

    add-int/lit8 v0, v0, 0x8

    const/16 v3, 0x10

    if-ne v0, v3, :cond_33

    sget-object v3, Lh1/a;->x:[B

    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_2b

    goto :goto_33

    :cond_2b
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Encountered invalid PNG file--IHDR chunk should appearas the first chunk"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_33
    :goto_33
    sget-object v3, Lh1/a;->y:[B

    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_3c

    return-void

    :cond_3c
    sget-object v3, Lh1/a;->w:[B

    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_94

    new-array v1, v1, [B

    invoke-virtual {p1, v1}, Lh1/a$b;->readFully([B)V

    invoke-virtual {p1}, Lh1/a$b;->readInt()I

    move-result p1

    new-instance v3, Ljava/util/zip/CRC32;

    invoke-direct {v3}, Ljava/util/zip/CRC32;-><init>()V

    invoke-virtual {v3, v2}, Ljava/util/zip/CRC32;->update([B)V

    invoke-virtual {v3, v1}, Ljava/util/zip/CRC32;->update([B)V

    invoke-virtual {v3}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v4

    long-to-int v2, v4

    if-ne v2, p1, :cond_71

    iput v0, p0, Lh1/a;->g:I

    const/4 p1, 0x0

    invoke-virtual {p0, p1, v1}, Lh1/a;->r(I[B)V

    invoke-virtual {p0}, Lh1/a;->x()V

    new-instance p1, Lh1/a$b;

    invoke-direct {p1, v1}, Lh1/a$b;-><init>([B)V

    invoke-virtual {p0, p1}, Lh1/a;->u(Lh1/a$b;)V

    return-void

    :cond_71
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Encountered invalid CRC value for PNG-EXIF chunk.\n recorded CRC value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", calculated CRC value: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_94
    add-int/lit8 v1, v1, 0x4

    invoke-virtual {p1, v1}, Lh1/a$b;->a(I)V
    :try_end_99
    .catch Ljava/io/EOFException; {:try_start_12 .. :try_end_99} :catch_9c

    add-int/2addr v0, v1

    goto/16 :goto_12

    :catch_9c
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Encountered corrupt PNG file."

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final i(Lh1/a$b;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-boolean v0, Lh1/a;->k:Z

    if-eqz v0, :cond_7

    invoke-static {p1}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_7
    const/16 v0, 0x54

    invoke-virtual {p1, v0}, Lh1/a$b;->a(I)V

    const/4 v0, 0x4

    new-array v1, v0, [B

    new-array v2, v0, [B

    new-array v0, v0, [B

    invoke-virtual {p1, v1}, Lh1/a$b;->readFully([B)V

    invoke-virtual {p1, v2}, Lh1/a$b;->readFully([B)V

    invoke-virtual {p1, v0}, Lh1/a$b;->readFully([B)V

    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    invoke-static {v2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    new-array v2, v2, [B

    iget v3, p1, Lh1/a$b;->b:I

    sub-int v3, v1, v3

    invoke-virtual {p1, v3}, Lh1/a$b;->a(I)V

    invoke-virtual {p1, v2}, Lh1/a$b;->readFully([B)V

    new-instance v3, Lh1/a$b;

    invoke-direct {v3, v2}, Lh1/a$b;-><init>([B)V

    const/4 v2, 0x5

    invoke-virtual {p0, v3, v1, v2}, Lh1/a;->e(Lh1/a$b;II)V

    iget v1, p1, Lh1/a$b;->b:I

    sub-int/2addr v0, v1

    invoke-virtual {p1, v0}, Lh1/a$b;->a(I)V

    sget-object v0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    iput-object v0, p1, Lh1/a$b;->c:Ljava/nio/ByteOrder;

    invoke-virtual {p1}, Lh1/a$b;->readInt()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_59
    if-ge v2, v0, :cond_94

    invoke-virtual {p1}, Lh1/a$b;->readUnsignedShort()I

    move-result v3

    invoke-virtual {p1}, Lh1/a$b;->readUnsignedShort()I

    move-result v4

    sget-object v5, Lh1/a;->F:Lh1/a$d;

    iget v5, v5, Lh1/a$d;->a:I

    if-ne v3, v5, :cond_8e

    invoke-virtual {p1}, Lh1/a$b;->readShort()S

    move-result v0

    invoke-virtual {p1}, Lh1/a$b;->readShort()S

    move-result p1

    iget-object v2, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-static {v0, v2}, Lh1/a$c;->c(ILjava/nio/ByteOrder;)Lh1/a$c;

    move-result-object v0

    iget-object v2, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-static {p1, v2}, Lh1/a$c;->c(ILjava/nio/ByteOrder;)Lh1/a$c;

    move-result-object p1

    iget-object v2, p0, Lh1/a;->c:[Ljava/util/HashMap;

    aget-object v3, v2, v1

    const-string v4, "ImageLength"

    invoke-virtual {v3, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    aget-object v0, v2, v1

    const-string v1, "ImageWidth"

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_8e
    invoke-virtual {p1, v4}, Lh1/a$b;->a(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_59

    :cond_94
    return-void
.end method

.method public final j(Lh1/a$f;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lh1/a;->o(Lh1/a$f;)V

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lh1/a;->s(Lh1/a$f;I)V

    invoke-virtual {p0, p1, v0}, Lh1/a;->w(Lh1/a$f;I)V

    const/4 v0, 0x5

    invoke-virtual {p0, p1, v0}, Lh1/a;->w(Lh1/a$f;I)V

    const/4 v0, 0x4

    invoke-virtual {p0, p1, v0}, Lh1/a;->w(Lh1/a$f;I)V

    invoke-virtual {p0}, Lh1/a;->x()V

    iget p1, p0, Lh1/a;->b:I

    const/16 v0, 0x8

    if-ne p1, v0, :cond_4f

    iget-object p1, p0, Lh1/a;->c:[Ljava/util/HashMap;

    const/4 v0, 0x1

    aget-object v1, p1, v0

    const-string v2, "MakerNote"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lh1/a$c;

    if-eqz v1, :cond_4f

    new-instance v2, Lh1/a$f;

    iget-object v1, v1, Lh1/a$c;->d:[B

    invoke-direct {v2, v1}, Lh1/a$f;-><init>([B)V

    iget-object v1, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    iput-object v1, v2, Lh1/a$b;->c:Ljava/nio/ByteOrder;

    const/4 v1, 0x6

    invoke-virtual {v2, v1}, Lh1/a$b;->a(I)V

    const/16 v1, 0x9

    invoke-virtual {p0, v2, v1}, Lh1/a;->s(Lh1/a$f;I)V

    aget-object v1, p1, v1

    const-string v2, "ColorSpace"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lh1/a$c;

    if-eqz v1, :cond_4f

    aget-object p1, p1, v0

    invoke-virtual {p1, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4f
    return-void
.end method

.method public final k(Lh1/a$f;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-boolean v0, Lh1/a;->k:Z

    if-eqz v0, :cond_7

    invoke-static {p1}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_7
    invoke-virtual {p0, p1}, Lh1/a;->j(Lh1/a$f;)V

    iget-object p1, p0, Lh1/a;->c:[Ljava/util/HashMap;

    const/4 v0, 0x0

    aget-object v1, p1, v0

    const-string v2, "JpgFromRaw"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lh1/a$c;

    if-eqz v1, :cond_27

    new-instance v2, Lh1/a$b;

    iget-object v3, v1, Lh1/a$c;->d:[B

    invoke-direct {v2, v3}, Lh1/a$b;-><init>([B)V

    iget-wide v3, v1, Lh1/a$c;->c:J

    long-to-int v1, v3

    const/4 v3, 0x5

    invoke-virtual {p0, v2, v1, v3}, Lh1/a;->e(Lh1/a$b;II)V

    :cond_27
    aget-object v0, p1, v0

    const-string v1, "ISO"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lh1/a$c;

    const/4 v1, 0x1

    aget-object v2, p1, v1

    const-string v3, "PhotographicSensitivity"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lh1/a$c;

    if-eqz v0, :cond_45

    if-nez v2, :cond_45

    aget-object p1, p1, v1

    invoke-virtual {p1, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_45
    return-void
.end method

.method public final l(Lh1/a$b;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-boolean v0, Lh1/a;->k:Z

    if-eqz v0, :cond_7

    invoke-static {p1}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_7
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    iput-object v0, p1, Lh1/a$b;->c:Ljava/nio/ByteOrder;

    sget-object v0, Lh1/a;->z:[B

    array-length v0, v0

    invoke-virtual {p1, v0}, Lh1/a$b;->a(I)V

    invoke-virtual {p1}, Lh1/a$b;->readInt()I

    move-result v0

    add-int/lit8 v0, v0, 0x8

    sget-object v1, Lh1/a;->A:[B

    array-length v2, v1

    invoke-virtual {p1, v2}, Lh1/a$b;->a(I)V

    array-length v1, v1

    add-int/lit8 v1, v1, 0x8

    :goto_20
    const/4 v2, 0x4

    :try_start_21
    new-array v2, v2, [B

    invoke-virtual {p1, v2}, Lh1/a$b;->readFully([B)V

    invoke-virtual {p1}, Lh1/a$b;->readInt()I

    move-result v3

    add-int/lit8 v1, v1, 0x8

    sget-object v4, Lh1/a;->B:[B

    invoke-static {v4, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_48

    new-array v0, v3, [B

    invoke-virtual {p1, v0}, Lh1/a$b;->readFully([B)V

    iput v1, p0, Lh1/a;->g:I

    const/4 p1, 0x0

    invoke-virtual {p0, p1, v0}, Lh1/a;->r(I[B)V

    new-instance p1, Lh1/a$b;

    invoke-direct {p1, v0}, Lh1/a$b;-><init>([B)V

    invoke-virtual {p0, p1}, Lh1/a;->u(Lh1/a$b;)V

    return-void

    :cond_48
    rem-int/lit8 v2, v3, 0x2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_4f

    add-int/lit8 v3, v3, 0x1

    :cond_4f
    add-int/2addr v1, v3

    if-ne v1, v0, :cond_53

    return-void

    :cond_53
    if-gt v1, v0, :cond_59

    invoke-virtual {p1, v3}, Lh1/a$b;->a(I)V

    goto :goto_20

    :cond_59
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Encountered WebP file with invalid chunk size"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_61
    .catch Ljava/io/EOFException; {:try_start_21 .. :try_end_61} :catch_61

    :catch_61
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Encountered corrupt WebP file."

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final m(Lh1/a$b;Ljava/util/HashMap;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "JPEGInterchangeFormat"

    invoke-virtual {p2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lh1/a$c;

    const-string v1, "JPEGInterchangeFormatLength"

    invoke-virtual {p2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lh1/a$c;

    if-eqz v0, :cond_38

    if-eqz p2, :cond_38

    iget-object v1, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Lh1/a$c;->e(Ljava/nio/ByteOrder;)I

    move-result v0

    iget-object v1, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-virtual {p2, v1}, Lh1/a$c;->e(Ljava/nio/ByteOrder;)I

    move-result p2

    iget v1, p0, Lh1/a;->b:I

    const/4 v2, 0x7

    if-ne v1, v2, :cond_28

    iget v1, p0, Lh1/a;->h:I

    add-int/2addr v0, v1

    :cond_28
    if-lez v0, :cond_38

    if-lez p2, :cond_38

    iget-object v1, p0, Lh1/a;->a:Ljava/io/FileDescriptor;

    if-nez v1, :cond_38

    new-array p2, p2, [B

    invoke-virtual {p1, v0}, Lh1/a$b;->a(I)V

    invoke-virtual {p1, p2}, Lh1/a$b;->readFully([B)V

    :cond_38
    return-void
.end method

.method public final n(Ljava/util/HashMap;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "ImageLength"

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lh1/a$c;

    const-string v1, "ImageWidth"

    invoke-virtual {p1, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lh1/a$c;

    if-eqz v0, :cond_28

    if-eqz p1, :cond_28

    iget-object v1, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Lh1/a$c;->e(Ljava/nio/ByteOrder;)I

    move-result v0

    iget-object v1, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v1}, Lh1/a$c;->e(Ljava/nio/ByteOrder;)I

    move-result p1

    const/16 v1, 0x200

    if-gt v0, v1, :cond_28

    if-gt p1, v1, :cond_28

    const/4 p1, 0x1

    return p1

    :cond_28
    const/4 p1, 0x0

    return p1
.end method

.method public final o(Lh1/a$f;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1}, Lh1/a;->q(Lh1/a$b;)Ljava/nio/ByteOrder;

    move-result-object v0

    iput-object v0, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    iput-object v0, p1, Lh1/a$b;->c:Ljava/nio/ByteOrder;

    invoke-virtual {p1}, Lh1/a$b;->readUnsignedShort()I

    move-result v0

    iget v1, p0, Lh1/a;->b:I

    const/4 v2, 0x7

    if-eq v1, v2, :cond_32

    const/16 v2, 0xa

    if-eq v1, v2, :cond_32

    const/16 v1, 0x2a

    if-ne v0, v1, :cond_1a

    goto :goto_32

    :cond_1a
    new-instance p1, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid start code: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_32
    :goto_32
    invoke-virtual {p1}, Lh1/a$b;->readInt()I

    move-result v0

    const/16 v1, 0x8

    if-lt v0, v1, :cond_42

    add-int/lit8 v0, v0, -0x8

    if-lez v0, :cond_41

    invoke-virtual {p1, v0}, Lh1/a$b;->a(I)V

    :cond_41
    return-void

    :cond_42
    new-instance p1, Ljava/io/IOException;

    const-string v1, "Invalid first Ifd offset: "

    invoke-static {v0, v1}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final p()V
    .registers 5

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lh1/a;->c:[Ljava/util/HashMap;

    array-length v2, v1

    if-ge v0, v2, :cond_39

    aget-object v2, v1, v0

    invoke-virtual {v2}, Ljava/util/HashMap;->size()I

    aget-object v1, v1, v0

    invoke-virtual {v1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_15
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_36

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lh1/a$c;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v3}, Lh1/a$c;->toString()Ljava/lang/String;

    iget-object v2, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-virtual {v3, v2}, Lh1/a$c;->f(Ljava/nio/ByteOrder;)Ljava/lang/String;

    goto :goto_15

    :cond_36
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_39
    return-void
.end method

.method public final r(I[B)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lh1/a$f;

    invoke-direct {v0, p2}, Lh1/a$f;-><init>([B)V

    invoke-virtual {p0, v0}, Lh1/a;->o(Lh1/a$f;)V

    invoke-virtual {p0, v0, p1}, Lh1/a;->s(Lh1/a$f;I)V

    return-void
.end method

.method public final s(Lh1/a$f;I)V
    .registers 36
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    iget v3, v1, Lh1/a$b;->b:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v4, v0, Lh1/a;->d:Ljava/util/HashSet;

    invoke-virtual {v4, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1}, Lh1/a$b;->readShort()S

    move-result v3

    if-gtz v3, :cond_19

    goto/16 :goto_297

    :cond_19
    const/4 v6, 0x0

    :goto_1a
    const/4 v7, 0x5

    sget-boolean v9, Lh1/a;->k:Z

    iget-object v12, v0, Lh1/a;->c:[Ljava/util/HashMap;

    if-ge v6, v3, :cond_24f

    invoke-virtual {v1}, Lh1/a$b;->readUnsignedShort()I

    move-result v14

    invoke-virtual {v1}, Lh1/a$b;->readUnsignedShort()I

    move-result v15

    const/16 v22, 0x0

    invoke-virtual {v1}, Lh1/a$b;->readInt()I

    move-result v5

    const-wide/16 v16, 0x0

    iget v10, v1, Lh1/a$b;->b:I

    int-to-long v10, v10

    const-wide/16 v18, 0x4

    add-long v10, v10, v18

    sget-object v20, Lh1/a;->I:[Ljava/util/HashMap;

    const/16 v21, 0x1

    aget-object v8, v20, v2

    const/16 v20, 0x4

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v8, v13}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lh1/a$d;

    const/16 v23, 0x2

    if-eqz v9, :cond_78

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v25

    const/16 v26, 0x3

    if-eqz v8, :cond_5d

    iget-object v13, v8, Lh1/a$d;->b:Ljava/lang/String;

    goto :goto_5e

    :cond_5d
    const/4 v13, 0x0

    :goto_5e
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v27

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v28

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v24, v7, v22

    aput-object v25, v7, v21

    aput-object v13, v7, v23

    aput-object v27, v7, v26

    aput-object v28, v7, v20

    const-string v13, "ifdType: %d, tagNumber: %d, tagName: %s, dataFormat: %d, numberOfComponents: %d"

    invoke-static {v13, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    goto :goto_7a

    :cond_78
    const/16 v26, 0x3

    :goto_7a
    if-nez v8, :cond_82

    :cond_7c
    :goto_7c
    move/from16 v28, v3

    move/from16 v29, v6

    goto/16 :goto_e4

    :cond_82
    if-lez v15, :cond_7c

    sget-object v7, Lh1/a;->D:[I

    array-length v13, v7

    if-lt v15, v13, :cond_8a

    goto :goto_7c

    :cond_8a
    iget v13, v8, Lh1/a$d;->c:I

    move/from16 v28, v3

    const/4 v3, 0x7

    if-eq v13, v3, :cond_9a

    if-ne v15, v3, :cond_94

    goto :goto_9a

    :cond_94
    if-eq v13, v15, :cond_9a

    iget v3, v8, Lh1/a$d;->d:I

    if-ne v3, v15, :cond_9d

    :cond_9a
    :goto_9a
    move/from16 v29, v6

    goto :goto_ab

    :cond_9d
    move/from16 v29, v6

    const/4 v6, 0x4

    if-eq v13, v6, :cond_a4

    if-ne v3, v6, :cond_a6

    :cond_a4
    const/4 v6, 0x3

    goto :goto_a9

    :cond_a6
    const/16 v6, 0x9

    goto :goto_ad

    :goto_a9
    if-ne v15, v6, :cond_a6

    :goto_ab
    const/4 v3, 0x7

    goto :goto_c8

    :goto_ad
    if-eq v13, v6, :cond_b1

    if-ne v3, v6, :cond_b6

    :cond_b1
    const/16 v6, 0x8

    if-ne v15, v6, :cond_b6

    goto :goto_ab

    :cond_b6
    const/16 v6, 0xc

    if-eq v13, v6, :cond_bc

    if-ne v3, v6, :cond_c1

    :cond_bc
    const/16 v3, 0xb

    if-ne v15, v3, :cond_c1

    goto :goto_ab

    :cond_c1
    if-eqz v9, :cond_e4

    sget-object v3, Lh1/a;->C:[Ljava/lang/String;

    aget-object v3, v3, v15

    goto :goto_e4

    :goto_c8
    if-ne v15, v3, :cond_cb

    move v15, v13

    :cond_cb
    move-object v3, v7

    int-to-long v6, v5

    aget v3, v3, v15

    move-wide/from16 v30, v6

    int-to-long v6, v3

    mul-long v6, v6, v30

    cmp-long v3, v6, v16

    if-ltz v3, :cond_e2

    const-wide/32 v30, 0x7fffffff

    cmp-long v3, v6, v30

    if-lez v3, :cond_e0

    goto :goto_e2

    :cond_e0
    const/4 v3, 0x1

    goto :goto_e7

    :cond_e2
    :goto_e2
    const/4 v3, 0x0

    goto :goto_e7

    :cond_e4
    :goto_e4
    move-wide/from16 v6, v16

    goto :goto_e2

    :goto_e7
    if-nez v3, :cond_ee

    invoke-virtual {v1, v10, v11}, Lh1/a$f;->b(J)V

    goto/16 :goto_248

    :cond_ee
    const-string v3, "Compression"

    cmp-long v13, v6, v18

    if-lez v13, :cond_15a

    invoke-virtual {v1}, Lh1/a$b;->readInt()I

    move-result v13

    move/from16 v18, v9

    iget v9, v0, Lh1/a;->b:I

    move-object/from16 v30, v12

    const/4 v12, 0x7

    if-ne v9, v12, :cond_10d

    const-string v9, "MakerNote"

    iget-object v12, v8, Lh1/a$d;->b:Ljava/lang/String;

    invoke-virtual {v9, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_112

    iput v13, v0, Lh1/a;->h:I

    :cond_10d
    move/from16 v19, v5

    move-wide/from16 v31, v6

    goto :goto_155

    :cond_112
    const/4 v9, 0x6

    if-ne v2, v9, :cond_10d

    const-string v12, "ThumbnailImage"

    iget-object v9, v8, Lh1/a$d;->b:Ljava/lang/String;

    invoke-virtual {v12, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_10d

    iput v13, v0, Lh1/a;->i:I

    iput v5, v0, Lh1/a;->j:I

    iget-object v9, v0, Lh1/a;->e:Ljava/nio/ByteOrder;

    const/4 v12, 0x6

    invoke-static {v12, v9}, Lh1/a$c;->c(ILjava/nio/ByteOrder;)Lh1/a$c;

    move-result-object v9

    iget v12, v0, Lh1/a;->i:I

    move/from16 v19, v5

    move-wide/from16 v31, v6

    int-to-long v5, v12

    iget-object v7, v0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-static {v5, v6, v7}, Lh1/a$c;->a(JLjava/nio/ByteOrder;)Lh1/a$c;

    move-result-object v5

    iget v6, v0, Lh1/a;->j:I

    int-to-long v6, v6

    iget-object v12, v0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-static {v6, v7, v12}, Lh1/a$c;->a(JLjava/nio/ByteOrder;)Lh1/a$c;

    move-result-object v6

    const/16 v20, 0x4

    aget-object v7, v30, v20

    invoke-virtual {v7, v3, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    aget-object v7, v30, v20

    const-string v9, "JPEGInterchangeFormat"

    invoke-virtual {v7, v9, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    aget-object v5, v30, v20

    const-string v7, "JPEGInterchangeFormatLength"

    invoke-virtual {v5, v7, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_155
    int-to-long v5, v13

    invoke-virtual {v1, v5, v6}, Lh1/a$f;->b(J)V

    goto :goto_162

    :cond_15a
    move/from16 v19, v5

    move-wide/from16 v31, v6

    move/from16 v18, v9

    move-object/from16 v30, v12

    :goto_162
    sget-object v5, Lh1/a;->L:Ljava/util/HashMap;

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    if-eqz v5, :cond_1dc

    const/4 v6, 0x3

    if-eq v15, v6, :cond_19c

    const/4 v6, 0x4

    if-eq v15, v6, :cond_190

    const/16 v6, 0x8

    if-eq v15, v6, :cond_18b

    const/16 v6, 0x9

    if-eq v15, v6, :cond_185

    const/16 v3, 0xd

    if-eq v15, v3, :cond_185

    const-wide/16 v6, -0x1

    goto :goto_1a1

    :cond_185
    invoke-virtual {v1}, Lh1/a$b;->readInt()I

    move-result v3

    :goto_189
    int-to-long v6, v3

    goto :goto_1a1

    :cond_18b
    invoke-virtual {v1}, Lh1/a$b;->readShort()S

    move-result v3

    goto :goto_189

    :cond_190
    invoke-virtual {v1}, Lh1/a$b;->readInt()I

    move-result v3

    int-to-long v6, v3

    const-wide v12, 0xffffffffL

    and-long/2addr v6, v12

    goto :goto_1a1

    :cond_19c
    invoke-virtual {v1}, Lh1/a$b;->readUnsignedShort()I

    move-result v3

    goto :goto_189

    :goto_1a1
    if-eqz v18, :cond_1b5

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    iget-object v8, v8, Lh1/a$d;->b:Ljava/lang/String;

    const/4 v9, 0x2

    new-array v9, v9, [Ljava/lang/Object;

    aput-object v3, v9, v22

    aput-object v8, v9, v21

    const-string v3, "Offset: %d, tagName: %s"

    invoke-static {v3, v9}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    :cond_1b5
    cmp-long v3, v6, v16

    if-lez v3, :cond_1d8

    iget v3, v1, Lh1/a$b;->e:I

    const/4 v8, -0x1

    if-eq v3, v8, :cond_1c3

    int-to-long v8, v3

    cmp-long v3, v6, v8

    if-gez v3, :cond_1d8

    :cond_1c3
    long-to-int v3, v6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1d8

    invoke-virtual {v1, v6, v7}, Lh1/a$f;->b(J)V

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v0, v1, v3}, Lh1/a;->s(Lh1/a$f;I)V

    :cond_1d8
    invoke-virtual {v1, v10, v11}, Lh1/a$f;->b(J)V

    goto :goto_248

    :cond_1dc
    iget v5, v1, Lh1/a$b;->b:I

    iget v6, v0, Lh1/a;->g:I

    add-int/2addr v5, v6

    move-wide/from16 v6, v31

    long-to-int v7, v6

    new-array v6, v7, [B

    invoke-virtual {v1, v6}, Lh1/a$b;->readFully([B)V

    new-instance v16, Lh1/a$c;

    int-to-long v12, v5

    move-wide/from16 v17, v12

    move/from16 v20, v15

    move/from16 v21, v19

    move-object/from16 v19, v6

    invoke-direct/range {v16 .. v21}, Lh1/a$c;-><init>(J[BII)V

    move-object/from16 v5, v16

    aget-object v6, v30, v2

    iget-object v7, v8, Lh1/a$d;->b:Ljava/lang/String;

    invoke-virtual {v6, v7, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v6, "DNGVersion"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_20b

    const/4 v6, 0x3

    iput v6, v0, Lh1/a;->b:I

    :cond_20b
    const-string v6, "Make"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_21b

    const-string v6, "Model"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_229

    :cond_21b
    iget-object v6, v0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-virtual {v5, v6}, Lh1/a$c;->f(Ljava/nio/ByteOrder;)Ljava/lang/String;

    move-result-object v6

    const-string v8, "PENTAX"

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_23a

    :cond_229
    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_23e

    iget-object v3, v0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-virtual {v5, v3}, Lh1/a$c;->e(Ljava/nio/ByteOrder;)I

    move-result v3

    const v5, 0xffff

    if-ne v3, v5, :cond_23e

    :cond_23a
    const/16 v6, 0x8

    iput v6, v0, Lh1/a;->b:I

    :cond_23e
    iget v3, v1, Lh1/a$b;->b:I

    int-to-long v5, v3

    cmp-long v3, v5, v10

    if-eqz v3, :cond_248

    invoke-virtual {v1, v10, v11}, Lh1/a$f;->b(J)V

    :cond_248
    :goto_248
    add-int/lit8 v6, v29, 0x1

    int-to-short v6, v6

    move/from16 v3, v28

    goto/16 :goto_1a

    :cond_24f
    move/from16 v18, v9

    move-object/from16 v30, v12

    const-wide/16 v16, 0x0

    const/16 v21, 0x1

    const/16 v22, 0x0

    invoke-virtual {v1}, Lh1/a$b;->readInt()I

    move-result v2

    if-eqz v18, :cond_26d

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v3, v5, v22

    const-string v3, "nextIfdOffset: %d"

    invoke-static {v3, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    :cond_26d
    int-to-long v5, v2

    cmp-long v3, v5, v16

    if-lez v3, :cond_297

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_297

    invoke-virtual {v1, v5, v6}, Lh1/a$f;->b(J)V

    const/4 v6, 0x4

    aget-object v2, v30, v6

    invoke-virtual {v2}, Ljava/util/HashMap;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_28c

    invoke-virtual {v0, v1, v6}, Lh1/a;->s(Lh1/a$f;I)V

    return-void

    :cond_28c
    aget-object v2, v30, v7

    invoke-virtual {v2}, Ljava/util/HashMap;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_297

    invoke-virtual {v0, v1, v7}, Lh1/a;->s(Lh1/a$f;I)V

    :cond_297
    :goto_297
    return-void
.end method

.method public final t(ILjava/lang/String;Ljava/lang/String;)V
    .registers 7

    iget-object v0, p0, Lh1/a;->c:[Ljava/util/HashMap;

    aget-object v1, v0, p1

    invoke-virtual {v1}, Ljava/util/HashMap;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_20

    aget-object v1, v0, p1

    invoke-virtual {v1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_20

    aget-object v1, v0, p1

    invoke-virtual {v1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, p3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    aget-object p1, v0, p1

    invoke-virtual {p1, p2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_20
    return-void
.end method

.method public final u(Lh1/a$b;)V
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lh1/a;->c:[Ljava/util/HashMap;

    const/4 v3, 0x4

    aget-object v2, v2, v3

    const-string v3, "Compression"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lh1/a$c;

    if-eqz v3, :cond_101

    iget-object v4, v0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-virtual {v3, v4}, Lh1/a$c;->e(Ljava/nio/ByteOrder;)I

    move-result v3

    const/4 v4, 0x6

    const/4 v5, 0x1

    if-eq v3, v5, :cond_28

    if-eq v3, v4, :cond_24

    const/4 v6, 0x7

    if-eq v3, v6, :cond_28

    goto/16 :goto_100

    :cond_24
    invoke-virtual {v0, v1, v2}, Lh1/a;->m(Lh1/a$b;Ljava/util/HashMap;)V

    return-void

    :cond_28
    const-string v3, "BitsPerSample"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lh1/a$c;

    if-eqz v3, :cond_100

    iget-object v6, v0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-virtual {v3, v6}, Lh1/a$c;->g(Ljava/nio/ByteOrder;)Ljava/io/Serializable;

    move-result-object v3

    check-cast v3, [I

    sget-object v6, Lh1/a;->n:[I

    invoke-static {v6, v3}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v7

    if-eqz v7, :cond_43

    goto :goto_6a

    :cond_43
    iget v7, v0, Lh1/a;->b:I

    const/4 v8, 0x3

    if-ne v7, v8, :cond_100

    const-string v7, "PhotometricInterpretation"

    invoke-virtual {v2, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lh1/a$c;

    if-eqz v7, :cond_100

    iget-object v8, v0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-virtual {v7, v8}, Lh1/a$c;->e(Ljava/nio/ByteOrder;)I

    move-result v7

    if-ne v7, v5, :cond_62

    sget-object v8, Lh1/a;->o:[I

    invoke-static {v3, v8}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v8

    if-nez v8, :cond_6a

    :cond_62
    if-ne v7, v4, :cond_100

    invoke-static {v3, v6}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v3

    if-eqz v3, :cond_100

    :cond_6a
    :goto_6a
    const-string v3, "StripOffsets"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lh1/a$c;

    const-string v4, "StripByteCounts"

    invoke-virtual {v2, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lh1/a$c;

    if-eqz v3, :cond_100

    if-eqz v2, :cond_100

    iget-object v4, v0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-virtual {v3, v4}, Lh1/a$c;->g(Ljava/nio/ByteOrder;)Ljava/io/Serializable;

    move-result-object v3

    invoke-static {v3}, Lh1/b;->a(Ljava/io/Serializable;)[J

    move-result-object v3

    iget-object v4, v0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-virtual {v2, v4}, Lh1/a$c;->g(Ljava/nio/ByteOrder;)Ljava/io/Serializable;

    move-result-object v2

    invoke-static {v2}, Lh1/b;->a(Ljava/io/Serializable;)[J

    move-result-object v2

    const-string v4, "ExifInterface"

    if-eqz v3, :cond_fb

    array-length v6, v3

    if-nez v6, :cond_9a

    goto :goto_fb

    :cond_9a
    if-eqz v2, :cond_f5

    array-length v6, v2

    if-nez v6, :cond_a0

    goto :goto_f5

    :cond_a0
    array-length v6, v3

    array-length v7, v2

    if-eq v6, v7, :cond_aa

    const-string v1, "stripOffsets and stripByteCounts should have same length."

    invoke-static {v4, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_100

    :cond_aa
    array-length v4, v2

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    :goto_af
    if-ge v9, v4, :cond_b7

    aget-wide v10, v2, v9

    add-long/2addr v7, v10

    add-int/lit8 v9, v9, 0x1

    goto :goto_af

    :cond_b7
    long-to-int v4, v7

    new-array v4, v4, [B

    iput-boolean v5, v0, Lh1/a;->f:Z

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_bf
    array-length v10, v3

    if-ge v7, v10, :cond_ee

    aget-wide v10, v3, v7

    long-to-int v11, v10

    aget-wide v12, v2, v7

    long-to-int v10, v12

    array-length v12, v3

    sub-int/2addr v12, v5

    if-ge v7, v12, :cond_d9

    add-int v12, v11, v10

    int-to-long v12, v12

    add-int/lit8 v14, v7, 0x1

    aget-wide v14, v3, v14

    cmp-long v16, v12, v14

    if-eqz v16, :cond_d9

    iput-boolean v6, v0, Lh1/a;->f:Z

    :cond_d9
    sub-int/2addr v11, v8

    if-gez v11, :cond_dd

    goto :goto_100

    :cond_dd
    :try_start_dd
    invoke-virtual {v1, v11}, Lh1/a$b;->a(I)V
    :try_end_e0
    .catch Ljava/io/EOFException; {:try_start_dd .. :try_end_e0} :catch_100

    add-int/2addr v8, v11

    new-array v11, v10, [B

    :try_start_e3
    invoke-virtual {v1, v11}, Lh1/a$b;->readFully([B)V
    :try_end_e6
    .catch Ljava/io/EOFException; {:try_start_e3 .. :try_end_e6} :catch_100

    add-int/2addr v8, v10

    invoke-static {v11, v6, v4, v9, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v9, v10

    add-int/lit8 v7, v7, 0x1

    goto :goto_bf

    :cond_ee
    iget-boolean v1, v0, Lh1/a;->f:Z

    if-eqz v1, :cond_100

    aget-wide v1, v3, v6

    goto :goto_100

    :cond_f5
    :goto_f5
    const-string v1, "stripByteCounts should not be null or have zero length."

    invoke-static {v4, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_100

    :cond_fb
    :goto_fb
    const-string v1, "stripOffsets should not be null or have zero length."

    invoke-static {v4, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :catch_100
    :cond_100
    :goto_100
    return-void

    :cond_101
    invoke-virtual {v0, v1, v2}, Lh1/a;->m(Lh1/a$b;Ljava/util/HashMap;)V

    return-void
.end method

.method public final v(II)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lh1/a;->c:[Ljava/util/HashMap;

    aget-object v1, v0, p1

    invoke-virtual {v1}, Ljava/util/HashMap;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_65

    aget-object v1, v0, p2

    invoke-virtual {v1}, Ljava/util/HashMap;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_13

    goto :goto_65

    :cond_13
    aget-object v1, v0, p1

    const-string v2, "ImageLength"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lh1/a$c;

    aget-object v3, v0, p1

    const-string v4, "ImageWidth"

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lh1/a$c;

    aget-object v5, v0, p2

    invoke-virtual {v5, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lh1/a$c;

    aget-object v5, v0, p2

    invoke-virtual {v5, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lh1/a$c;

    if-eqz v1, :cond_65

    if-nez v3, :cond_3c

    goto :goto_65

    :cond_3c
    if-eqz v2, :cond_65

    if-nez v4, :cond_41

    goto :goto_65

    :cond_41
    iget-object v5, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v5}, Lh1/a$c;->e(Ljava/nio/ByteOrder;)I

    move-result v1

    iget-object v5, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-virtual {v3, v5}, Lh1/a$c;->e(Ljava/nio/ByteOrder;)I

    move-result v3

    iget-object v5, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-virtual {v2, v5}, Lh1/a$c;->e(Ljava/nio/ByteOrder;)I

    move-result v2

    iget-object v5, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-virtual {v4, v5}, Lh1/a$c;->e(Ljava/nio/ByteOrder;)I

    move-result v4

    if-ge v1, v2, :cond_65

    if-ge v3, v4, :cond_65

    aget-object v1, v0, p1

    aget-object v2, v0, p2

    aput-object v2, v0, p1

    aput-object v1, v0, p2

    :cond_65
    :goto_65
    return-void
.end method

.method public final w(Lh1/a$f;I)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lh1/a;->c:[Ljava/util/HashMap;

    aget-object v1, v0, p2

    const-string v2, "DefaultCropSize"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lh1/a$c;

    aget-object v2, v0, p2

    const-string v3, "SensorTopBorder"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lh1/a$c;

    aget-object v3, v0, p2

    const-string v4, "SensorLeftBorder"

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lh1/a$c;

    aget-object v4, v0, p2

    const-string v5, "SensorBottomBorder"

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lh1/a$c;

    aget-object v5, v0, p2

    const-string v6, "SensorRightBorder"

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lh1/a$c;

    const-string v6, "ImageLength"

    const-string v7, "ImageWidth"

    if-eqz v1, :cond_b6

    iget p1, v1, Lh1/a$c;->a:I

    const/4 v2, 0x5

    const-string v3, "Invalid crop size values. cropSize="

    const-string v4, "ExifInterface"

    const/4 v5, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x2

    if-ne p1, v2, :cond_79

    iget-object p1, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-virtual {v1, p1}, Lh1/a$c;->g(Ljava/nio/ByteOrder;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, [Lh1/a$e;

    if-eqz p1, :cond_65

    array-length v1, p1

    if-eq v1, v9, :cond_54

    goto :goto_65

    :cond_54
    aget-object v1, p1, v8

    iget-object v2, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-static {v1, v2}, Lh1/a$c;->b(Lh1/a$e;Ljava/nio/ByteOrder;)Lh1/a$c;

    move-result-object v1

    aget-object p1, p1, v5

    iget-object v2, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-static {p1, v2}, Lh1/a$c;->b(Lh1/a$e;Ljava/nio/ByteOrder;)Lh1/a$c;

    move-result-object p1

    goto :goto_97

    :cond_65
    :goto_65
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_79
    iget-object p1, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-virtual {v1, p1}, Lh1/a$c;->g(Ljava/nio/ByteOrder;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, [I

    if-eqz p1, :cond_a2

    array-length v1, p1

    if-eq v1, v9, :cond_87

    goto :goto_a2

    :cond_87
    aget v1, p1, v8

    iget-object v2, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-static {v1, v2}, Lh1/a$c;->c(ILjava/nio/ByteOrder;)Lh1/a$c;

    move-result-object v1

    aget p1, p1, v5

    iget-object v2, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-static {p1, v2}, Lh1/a$c;->c(ILjava/nio/ByteOrder;)Lh1/a$c;

    move-result-object p1

    :goto_97
    aget-object v2, v0, p2

    invoke-virtual {v2, v7, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    aget-object p2, v0, p2

    invoke-virtual {p2, v6, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_a2
    :goto_a2
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_b6
    if-eqz v2, :cond_f3

    if-eqz v3, :cond_f3

    if-eqz v4, :cond_f3

    if-eqz v5, :cond_f3

    iget-object p1, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-virtual {v2, p1}, Lh1/a$c;->e(Ljava/nio/ByteOrder;)I

    move-result p1

    iget-object v1, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-virtual {v4, v1}, Lh1/a$c;->e(Ljava/nio/ByteOrder;)I

    move-result v1

    iget-object v2, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-virtual {v5, v2}, Lh1/a$c;->e(Ljava/nio/ByteOrder;)I

    move-result v2

    iget-object v4, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-virtual {v3, v4}, Lh1/a$c;->e(Ljava/nio/ByteOrder;)I

    move-result v3

    if-le v1, p1, :cond_13c

    if-le v2, v3, :cond_13c

    sub-int/2addr v1, p1

    sub-int/2addr v2, v3

    iget-object p1, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-static {v1, p1}, Lh1/a$c;->c(ILjava/nio/ByteOrder;)Lh1/a$c;

    move-result-object p1

    iget-object v1, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-static {v2, v1}, Lh1/a$c;->c(ILjava/nio/ByteOrder;)Lh1/a$c;

    move-result-object v1

    aget-object v2, v0, p2

    invoke-virtual {v2, v6, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    aget-object p1, v0, p2

    invoke-virtual {p1, v7, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_f3
    aget-object v1, v0, p2

    invoke-virtual {v1, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lh1/a$c;

    aget-object v2, v0, p2

    invoke-virtual {v2, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lh1/a$c;

    if-eqz v1, :cond_107

    if-nez v2, :cond_13c

    :cond_107
    aget-object v1, v0, p2

    const-string v2, "JPEGInterchangeFormat"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lh1/a$c;

    aget-object v0, v0, p2

    const-string v2, "JPEGInterchangeFormatLength"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lh1/a$c;

    if-eqz v1, :cond_13c

    if-eqz v0, :cond_13c

    iget-object v0, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v0}, Lh1/a$c;->e(Ljava/nio/ByteOrder;)I

    move-result v0

    iget-object v2, p0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Lh1/a$c;->e(Ljava/nio/ByteOrder;)I

    move-result v1

    int-to-long v2, v0

    invoke-virtual {p1, v2, v3}, Lh1/a$f;->b(J)V

    new-array v1, v1, [B

    invoke-virtual {p1, v1}, Lh1/a$b;->readFully([B)V

    new-instance p1, Lh1/a$b;

    invoke-direct {p1, v1}, Lh1/a$b;-><init>([B)V

    invoke-virtual {p0, p1, v0, p2}, Lh1/a;->e(Lh1/a$b;II)V

    :cond_13c
    return-void
.end method

.method public final x()V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x5

    invoke-virtual {p0, v0, v1}, Lh1/a;->v(II)V

    const/4 v2, 0x4

    invoke-virtual {p0, v0, v2}, Lh1/a;->v(II)V

    invoke-virtual {p0, v1, v2}, Lh1/a;->v(II)V

    iget-object v3, p0, Lh1/a;->c:[Ljava/util/HashMap;

    const/4 v4, 0x1

    aget-object v5, v3, v4

    const-string v6, "PixelXDimension"

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lh1/a$c;

    aget-object v4, v3, v4

    const-string v6, "PixelYDimension"

    invoke-virtual {v4, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lh1/a$c;

    const-string v6, "ImageLength"

    const-string v7, "ImageWidth"

    if-eqz v5, :cond_35

    if-eqz v4, :cond_35

    aget-object v8, v3, v0

    invoke-virtual {v8, v7, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    aget-object v5, v3, v0

    invoke-virtual {v5, v6, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_35
    aget-object v4, v3, v2

    invoke-virtual {v4}, Ljava/util/HashMap;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_50

    aget-object v4, v3, v1

    invoke-virtual {p0, v4}, Lh1/a;->n(Ljava/util/HashMap;)Z

    move-result v4

    if-eqz v4, :cond_50

    aget-object v4, v3, v1

    aput-object v4, v3, v2

    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    aput-object v4, v3, v1

    :cond_50
    aget-object v3, v3, v2

    invoke-virtual {p0, v3}, Lh1/a;->n(Ljava/util/HashMap;)Z

    const-string v3, "ThumbnailOrientation"

    const-string v4, "Orientation"

    invoke-virtual {p0, v0, v3, v4}, Lh1/a;->t(ILjava/lang/String;Ljava/lang/String;)V

    const-string v5, "ThumbnailImageLength"

    invoke-virtual {p0, v0, v5, v6}, Lh1/a;->t(ILjava/lang/String;Ljava/lang/String;)V

    const-string v8, "ThumbnailImageWidth"

    invoke-virtual {p0, v0, v8, v7}, Lh1/a;->t(ILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v1, v3, v4}, Lh1/a;->t(ILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v1, v5, v6}, Lh1/a;->t(ILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v1, v8, v7}, Lh1/a;->t(ILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v2, v4, v3}, Lh1/a;->t(ILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v2, v6, v5}, Lh1/a;->t(ILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v2, v7, v8}, Lh1/a;->t(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class h1.a.C0236a (h1.a$a)
.class public final Lh1/a$a;
.super Landroid/media/MediaDataSource;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public a:J

.field public final synthetic b:Lh1/a$f;


# direct methods
.method public constructor <init>(Lh1/a$f;)V
    .registers 2

    iput-object p1, p0, Lh1/a$a;->b:Lh1/a$f;

    invoke-direct {p0}, Landroid/media/MediaDataSource;-><init>()V

    return-void
.end method


# virtual methods
.method public final close()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public final getSize()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public final readAt(J[BII)I
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p5, :cond_4

    const/4 p1, 0x0

    return p1

    :cond_4
    const-wide/16 v0, 0x0

    const/4 v2, -0x1

    cmp-long v3, p1, v0

    if-gez v3, :cond_c

    return v2

    :cond_c
    :try_start_c
    iget-wide v3, p0, Lh1/a$a;->a:J

    cmp-long v5, v3, p1

    if-eqz v5, :cond_2c

    cmp-long v5, v3, v0

    if-ltz v5, :cond_25

    iget-object v0, p0, Lh1/a$a;->b:Lh1/a$f;

    iget-object v0, v0, Lh1/a$b;->a:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v0

    int-to-long v0, v0

    add-long/2addr v3, v0

    cmp-long v0, p1, v3

    if-ltz v0, :cond_25

    return v2

    :cond_25
    iget-object v0, p0, Lh1/a$a;->b:Lh1/a$f;

    invoke-virtual {v0, p1, p2}, Lh1/a$f;->b(J)V

    iput-wide p1, p0, Lh1/a$a;->a:J

    :cond_2c
    iget-object p1, p0, Lh1/a$a;->b:Lh1/a$f;

    iget-object p1, p1, Lh1/a$b;->a:Ljava/io/DataInputStream;

    invoke-virtual {p1}, Ljava/io/InputStream;->available()I

    move-result p1

    if-le p5, p1, :cond_3e

    iget-object p1, p0, Lh1/a$a;->b:Lh1/a$f;

    iget-object p1, p1, Lh1/a$b;->a:Ljava/io/DataInputStream;

    invoke-virtual {p1}, Ljava/io/InputStream;->available()I

    move-result p5

    :cond_3e
    iget-object p1, p0, Lh1/a$a;->b:Lh1/a$f;

    invoke-virtual {p1, p3, p4, p5}, Lh1/a$b;->read([BII)I

    move-result p1

    if-ltz p1, :cond_4d

    iget-wide p2, p0, Lh1/a$a;->a:J

    int-to-long p4, p1

    add-long/2addr p2, p4

    iput-wide p2, p0, Lh1/a$a;->a:J
    :try_end_4c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_4c} :catch_4d

    return p1

    :catch_4d
    :cond_4d
    const-wide/16 p1, -0x1

    iput-wide p1, p0, Lh1/a$a;->a:J

    return v2
.end method

###### Class h1.a.b (h1.a$b)
.class public Lh1/a$b;
.super Ljava/io/InputStream;

# interfaces
.implements Ljava/io/DataInput;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public final a:Ljava/io/DataInputStream;

.field public b:I

.field public c:Ljava/nio/ByteOrder;

.field public d:[B

.field public final e:I


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lh1/a$b;-><init>(Ljava/io/InputStream;I)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object p2, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    new-instance v0, Ljava/io/DataInputStream;

    invoke-direct {v0, p1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object v0, p0, Lh1/a$b;->a:Ljava/io/DataInputStream;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/io/InputStream;->mark(I)V

    iput v1, p0, Lh1/a$b;->b:I

    iput-object p2, p0, Lh1/a$b;->c:Ljava/nio/ByteOrder;

    instance-of p2, p1, Lh1/a$b;

    if-eqz p2, :cond_1d

    check-cast p1, Lh1/a$b;

    iget p1, p1, Lh1/a$b;->e:I

    goto :goto_1e

    :cond_1d
    const/4 p1, -0x1

    :goto_1e
    iput p1, p0, Lh1/a$b;->e:I

    return-void
.end method

.method public constructor <init>([B)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-direct {v0, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    sget-object v1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lh1/a$b;-><init>(Ljava/io/InputStream;I)V

    array-length p1, p1

    iput p1, p0, Lh1/a$b;->e:I

    return-void
.end method


# virtual methods
.method public final a(I)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    if-ge v1, p1, :cond_38

    sub-int v2, p1, v1

    int-to-long v3, v2

    iget-object v5, p0, Lh1/a$b;->a:Ljava/io/DataInputStream;

    invoke-virtual {v5, v3, v4}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v3

    long-to-int v4, v3

    if-gtz v4, :cond_36

    iget-object v3, p0, Lh1/a$b;->d:[B

    const/16 v4, 0x2000

    if-nez v3, :cond_1a

    new-array v3, v4, [B

    iput-object v3, p0, Lh1/a$b;->d:[B

    :cond_1a
    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    iget-object v3, p0, Lh1/a$b;->d:[B

    invoke-virtual {v5, v3, v0, v2}, Ljava/io/DataInputStream;->read([BII)I

    move-result v4

    const/4 v2, -0x1

    if-eq v4, v2, :cond_28

    goto :goto_36

    :cond_28
    new-instance v0, Ljava/io/EOFException;

    const-string v1, "Reached EOF while skipping "

    const-string v2, " bytes."

    invoke-static {p1, v1, v2}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_36
    :goto_36
    add-int/2addr v1, v4

    goto :goto_2

    :cond_38
    iget p1, p0, Lh1/a$b;->b:I

    add-int/2addr p1, v1

    iput p1, p0, Lh1/a$b;->b:I

    return-void
.end method

.method public final available()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lh1/a$b;->a:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v0

    return v0
.end method

.method public final mark(I)V
    .registers 3

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Mark is currently unsupported"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final read()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lh1/a$b;->b:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lh1/a$b;->b:I

    iget-object v0, p0, Lh1/a$b;->a:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    return v0
.end method

.method public final read([BII)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lh1/a$b;->a:Ljava/io/DataInputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/DataInputStream;->read([BII)I

    move-result p1

    iget p2, p0, Lh1/a$b;->b:I

    add-int/2addr p2, p1

    iput p2, p0, Lh1/a$b;->b:I

    return p1
.end method

.method public final readBoolean()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lh1/a$b;->b:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lh1/a$b;->b:I

    iget-object v0, p0, Lh1/a$b;->a:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readBoolean()Z

    move-result v0

    return v0
.end method

.method public final readByte()B
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lh1/a$b;->b:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lh1/a$b;->b:I

    iget-object v0, p0, Lh1/a$b;->a:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    if-ltz v0, :cond_10

    int-to-byte v0, v0

    return v0

    :cond_10
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0
.end method

.method public final readChar()C
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lh1/a$b;->b:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lh1/a$b;->b:I

    iget-object v0, p0, Lh1/a$b;->a:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readChar()C

    move-result v0

    return v0
.end method

.method public final readDouble()D
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lh1/a$b;->readLong()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v0

    return-wide v0
.end method

.method public final readFloat()F
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lh1/a$b;->readInt()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    return v0
.end method

.method public final readFully([B)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lh1/a$b;->b:I

    array-length v1, p1

    add-int/2addr v0, v1

    iput v0, p0, Lh1/a$b;->b:I

    iget-object v0, p0, Lh1/a$b;->a:Ljava/io/DataInputStream;

    invoke-virtual {v0, p1}, Ljava/io/DataInputStream;->readFully([B)V

    return-void
.end method

.method public final readFully([BII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lh1/a$b;->b:I

    add-int/2addr v0, p3

    iput v0, p0, Lh1/a$b;->b:I

    iget-object v0, p0, Lh1/a$b;->a:Ljava/io/DataInputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/DataInputStream;->readFully([BII)V

    return-void
.end method

.method public final readInt()I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lh1/a$b;->b:I

    add-int/lit8 v0, v0, 0x4

    iput v0, p0, Lh1/a$b;->b:I

    iget-object v0, p0, Lh1/a$b;->a:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v1

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v2

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v3

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    or-int v4, v1, v2

    or-int/2addr v4, v3

    or-int/2addr v4, v0

    if-ltz v4, :cond_52

    iget-object v4, p0, Lh1/a$b;->c:Ljava/nio/ByteOrder;

    sget-object v5, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    if-ne v4, v5, :cond_2e

    shl-int/lit8 v0, v0, 0x18

    shl-int/lit8 v3, v3, 0x10

    add-int/2addr v0, v3

    shl-int/lit8 v2, v2, 0x8

    add-int/2addr v0, v2

    add-int/2addr v0, v1

    return v0

    :cond_2e
    sget-object v5, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    if-ne v4, v5, :cond_3c

    shl-int/lit8 v1, v1, 0x18

    shl-int/lit8 v2, v2, 0x10

    add-int/2addr v1, v2

    shl-int/lit8 v2, v3, 0x8

    add-int/2addr v1, v2

    add-int/2addr v1, v0

    return v1

    :cond_3c
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid byte order: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lh1/a$b;->c:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_52
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0
.end method

.method public final readLine()Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public final readLong()J
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    iget v1, v0, Lh1/a$b;->b:I

    const/16 v2, 0x8

    add-int/2addr v1, v2

    iput v1, v0, Lh1/a$b;->b:I

    iget-object v1, v0, Lh1/a$b;->a:Ljava/io/DataInputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    move-result v3

    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    move-result v4

    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    move-result v5

    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    move-result v6

    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    move-result v7

    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    move-result v8

    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    move-result v9

    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    move-result v1

    or-int v10, v3, v4

    or-int/2addr v10, v5

    or-int/2addr v10, v6

    or-int/2addr v10, v7

    or-int/2addr v10, v8

    or-int/2addr v10, v9

    or-int/2addr v10, v1

    if-ltz v10, :cond_9c

    iget-object v10, v0, Lh1/a$b;->c:Ljava/nio/ByteOrder;

    sget-object v11, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    const/16 v14, 0x20

    const/16 v15, 0x28

    const/16 v16, 0x30

    const/16 v17, 0x38

    if-ne v10, v11, :cond_63

    int-to-long v10, v1

    shl-long v10, v10, v17

    const/16 v18, 0x10

    const/16 v19, 0x18

    int-to-long v12, v9

    shl-long v12, v12, v16

    add-long/2addr v10, v12

    int-to-long v8, v8

    shl-long/2addr v8, v15

    add-long/2addr v10, v8

    int-to-long v7, v7

    shl-long/2addr v7, v14

    add-long/2addr v10, v7

    int-to-long v6, v6

    shl-long v6, v6, v19

    add-long/2addr v10, v6

    int-to-long v5, v5

    shl-long v5, v5, v18

    add-long/2addr v10, v5

    int-to-long v4, v4

    shl-long v1, v4, v2

    add-long/2addr v10, v1

    int-to-long v1, v3

    :goto_61
    add-long/2addr v10, v1

    return-wide v10

    :cond_63
    const/16 v18, 0x10

    const/16 v19, 0x18

    sget-object v11, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    if-ne v10, v11, :cond_86

    int-to-long v10, v3

    shl-long v10, v10, v17

    int-to-long v3, v4

    shl-long v3, v3, v16

    add-long/2addr v10, v3

    int-to-long v3, v5

    shl-long/2addr v3, v15

    add-long/2addr v10, v3

    int-to-long v3, v6

    shl-long/2addr v3, v14

    add-long/2addr v10, v3

    int-to-long v3, v7

    shl-long v3, v3, v19

    add-long/2addr v10, v3

    int-to-long v3, v8

    shl-long v3, v3, v18

    add-long/2addr v10, v3

    int-to-long v3, v9

    shl-long v2, v3, v2

    add-long/2addr v10, v2

    int-to-long v1, v1

    goto :goto_61

    :cond_86
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid byte order: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v0, Lh1/a$b;->c:Ljava/nio/ByteOrder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_9c
    new-instance v1, Ljava/io/EOFException;

    invoke-direct {v1}, Ljava/io/EOFException;-><init>()V

    throw v1
.end method

.method public final readShort()S
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lh1/a$b;->b:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lh1/a$b;->b:I

    iget-object v0, p0, Lh1/a$b;->a:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v1

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    or-int v2, v1, v0

    if-ltz v2, :cond_3e

    iget-object v2, p0, Lh1/a$b;->c:Ljava/nio/ByteOrder;

    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    if-ne v2, v3, :cond_1f

    shl-int/lit8 v0, v0, 0x8

    add-int/2addr v0, v1

    int-to-short v0, v0

    return v0

    :cond_1f
    sget-object v3, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    if-ne v2, v3, :cond_28

    shl-int/lit8 v1, v1, 0x8

    add-int/2addr v1, v0

    int-to-short v0, v1

    return v0

    :cond_28
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid byte order: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lh1/a$b;->c:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3e
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0
.end method

.method public final readUTF()Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lh1/a$b;->b:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lh1/a$b;->b:I

    iget-object v0, p0, Lh1/a$b;->a:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final readUnsignedByte()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lh1/a$b;->b:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lh1/a$b;->b:I

    iget-object v0, p0, Lh1/a$b;->a:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v0

    return v0
.end method

.method public final readUnsignedShort()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lh1/a$b;->b:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lh1/a$b;->b:I

    iget-object v0, p0, Lh1/a$b;->a:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v1

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    or-int v2, v1, v0

    if-ltz v2, :cond_3c

    iget-object v2, p0, Lh1/a$b;->c:Ljava/nio/ByteOrder;

    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    if-ne v2, v3, :cond_1e

    shl-int/lit8 v0, v0, 0x8

    add-int/2addr v0, v1

    return v0

    :cond_1e
    sget-object v3, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    if-ne v2, v3, :cond_26

    shl-int/lit8 v1, v1, 0x8

    add-int/2addr v1, v0

    return v1

    :cond_26
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid byte order: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lh1/a$b;->c:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3c
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0
.end method

.method public final reset()V
    .registers 3

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Reset is currently unsupported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final skipBytes(I)I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "skipBytes is currently unsupported"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class h1.a.c (h1.a$c)
.class public final Lh1/a$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field public final a:I

.field public final b:I

.field public final c:J

.field public final d:[B


# direct methods
.method public constructor <init>(I[BI)V
    .registers 10

    const-wide/16 v1, -0x1

    move-object v0, p0

    move v4, p1

    move-object v3, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lh1/a$c;-><init>(J[BII)V

    return-void
.end method

.method public constructor <init>(J[BII)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p4, p0, Lh1/a$c;->a:I

    iput p5, p0, Lh1/a$c;->b:I

    iput-wide p1, p0, Lh1/a$c;->c:J

    iput-object p3, p0, Lh1/a$c;->d:[B

    return-void
.end method

.method public static a(JLjava/nio/ByteOrder;)Lh1/a$c;
    .registers 7

    const/4 v0, 0x1

    new-array v1, v0, [J

    const/4 v2, 0x0

    aput-wide p0, v1, v2

    sget-object p0, Lh1/a;->D:[I

    const/4 p1, 0x4

    aget p0, p0, p1

    new-array p0, p0, [B

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    aget-wide v2, v1, v2

    long-to-int p2, v2

    invoke-virtual {p0, p2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    new-instance p2, Lh1/a$c;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    invoke-direct {p2, p1, p0, v0}, Lh1/a$c;-><init>(I[BI)V

    return-object p2
.end method

.method public static b(Lh1/a$e;Ljava/nio/ByteOrder;)Lh1/a$c;
    .registers 6

    const/4 v0, 0x1

    new-array v1, v0, [Lh1/a$e;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object p0, Lh1/a;->D:[I

    const/4 v3, 0x5

    aget p0, p0, v3

    new-array p0, p0, [B

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    aget-object p1, v1, v2

    iget-wide v1, p1, Lh1/a$e;->a:J

    long-to-int v2, v1

    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    iget-wide v1, p1, Lh1/a$e;->b:J

    long-to-int p1, v1

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    new-instance p1, Lh1/a$c;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    invoke-direct {p1, v3, p0, v0}, Lh1/a$c;-><init>(I[BI)V

    return-object p1
.end method

.method public static c(ILjava/nio/ByteOrder;)Lh1/a$c;
    .registers 4

    filled-new-array {p0}, [I

    move-result-object p0

    sget-object v0, Lh1/a;->D:[I

    const/4 v1, 0x3

    aget v0, v0, v1

    new-array v0, v0, [B

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    const/4 p1, 0x0

    aget p0, p0, p1

    int-to-short p0, p0

    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    new-instance p0, Lh1/a$c;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    const/4 v0, 0x1

    invoke-direct {p0, v1, p1, v0}, Lh1/a$c;-><init>(I[BI)V

    return-object p0
.end method


# virtual methods
.method public final d(Ljava/nio/ByteOrder;)D
    .registers 6

    invoke-virtual {p0, p1}, Lh1/a$c;->g(Ljava/nio/ByteOrder;)Ljava/io/Serializable;

    move-result-object p1

    if-eqz p1, :cond_6e

    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_11

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    return-wide v0

    :cond_11
    instance-of v0, p1, [J

    const-string v1, "There are more than one component"

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_28

    check-cast p1, [J

    array-length v0, p1

    if-ne v0, v3, :cond_22

    aget-wide v0, p1, v2

    long-to-double v0, v0

    return-wide v0

    :cond_22
    new-instance p1, Ljava/lang/NumberFormatException;

    invoke-direct {p1, v1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_28
    instance-of v0, p1, [I

    if-eqz v0, :cond_3b

    check-cast p1, [I

    array-length v0, p1

    if-ne v0, v3, :cond_35

    aget p1, p1, v2

    int-to-double v0, p1

    return-wide v0

    :cond_35
    new-instance p1, Ljava/lang/NumberFormatException;

    invoke-direct {p1, v1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3b
    instance-of v0, p1, [D

    if-eqz v0, :cond_4d

    check-cast p1, [D

    array-length v0, p1

    if-ne v0, v3, :cond_47

    aget-wide v0, p1, v2

    return-wide v0

    :cond_47
    new-instance p1, Ljava/lang/NumberFormatException;

    invoke-direct {p1, v1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4d
    instance-of v0, p1, [Lh1/a$e;

    if-eqz v0, :cond_66

    check-cast p1, [Lh1/a$e;

    array-length v0, p1

    if-ne v0, v3, :cond_60

    aget-object p1, p1, v2

    iget-wide v0, p1, Lh1/a$e;->a:J

    long-to-double v0, v0

    iget-wide v2, p1, Lh1/a$e;->b:J

    long-to-double v2, v2

    div-double/2addr v0, v2

    return-wide v0

    :cond_60
    new-instance p1, Ljava/lang/NumberFormatException;

    invoke-direct {p1, v1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_66
    new-instance p1, Ljava/lang/NumberFormatException;

    const-string v0, "Couldn\'t find a double value"

    invoke-direct {p1, v0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6e
    new-instance p1, Ljava/lang/NumberFormatException;

    const-string v0, "NULL can\'t be converted to a double value"

    invoke-direct {p1, v0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final e(Ljava/nio/ByteOrder;)I
    .registers 6

    invoke-virtual {p0, p1}, Lh1/a$c;->g(Ljava/nio/ByteOrder;)Ljava/io/Serializable;

    move-result-object p1

    if-eqz p1, :cond_42

    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_11

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    return p1

    :cond_11
    instance-of v0, p1, [J

    const-string v1, "There are more than one component"

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_28

    check-cast p1, [J

    array-length v0, p1

    if-ne v0, v3, :cond_22

    aget-wide v0, p1, v2

    long-to-int p1, v0

    return p1

    :cond_22
    new-instance p1, Ljava/lang/NumberFormatException;

    invoke-direct {p1, v1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_28
    instance-of v0, p1, [I

    if-eqz v0, :cond_3a

    check-cast p1, [I

    array-length v0, p1

    if-ne v0, v3, :cond_34

    aget p1, p1, v2

    return p1

    :cond_34
    new-instance p1, Ljava/lang/NumberFormatException;

    invoke-direct {p1, v1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3a
    new-instance p1, Ljava/lang/NumberFormatException;

    const-string v0, "Couldn\'t find a integer value"

    invoke-direct {p1, v0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_42
    new-instance p1, Ljava/lang/NumberFormatException;

    const-string v0, "NULL can\'t be converted to a integer value"

    invoke-direct {p1, v0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final f(Ljava/nio/ByteOrder;)Ljava/lang/String;
    .registers 8

    invoke-virtual {p0, p1}, Lh1/a$c;->g(Ljava/nio/ByteOrder;)Ljava/io/Serializable;

    move-result-object p1

    if-nez p1, :cond_8

    goto/16 :goto_95

    :cond_8
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_f

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    instance-of v1, p1, [J

    const-string v2, ","

    const/4 v3, 0x0

    if-eqz v1, :cond_33

    check-cast p1, [J

    :cond_1d
    :goto_1d
    array-length v1, p1

    if-ge v3, v1, :cond_2e

    aget-wide v4, p1, v3

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    array-length v1, p1

    if-eq v3, v1, :cond_1d

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1d

    :cond_2e
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_33
    instance-of v1, p1, [I

    if-eqz v1, :cond_4f

    check-cast p1, [I

    :cond_39
    :goto_39
    array-length v1, p1

    if-ge v3, v1, :cond_4a

    aget v1, p1, v3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    array-length v1, p1

    if-eq v3, v1, :cond_39

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_39

    :cond_4a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4f
    instance-of v1, p1, [D

    if-eqz v1, :cond_6b

    check-cast p1, [D

    :cond_55
    :goto_55
    array-length v1, p1

    if-ge v3, v1, :cond_66

    aget-wide v4, p1, v3

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    array-length v1, p1

    if-eq v3, v1, :cond_55

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_55

    :cond_66
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_6b
    instance-of v1, p1, [Lh1/a$e;

    if-eqz v1, :cond_95

    check-cast p1, [Lh1/a$e;

    :cond_71
    :goto_71
    array-length v1, p1

    if-ge v3, v1, :cond_90

    aget-object v1, p1, v3

    iget-wide v4, v1, Lh1/a$e;->a:J

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v1, 0x2f

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    aget-object v1, p1, v3

    iget-wide v4, v1, Lh1/a$e;->b:J

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    array-length v1, p1

    if-eq v3, v1, :cond_71

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_71

    :cond_90
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_95
    :goto_95
    const/4 p1, 0x0

    return-object p1
.end method

.method public final g(Ljava/nio/ByteOrder;)Ljava/io/Serializable;
    .registers 15

    iget-object v0, p0, Lh1/a$c;->d:[B

    const-string v1, "IOException occurred while closing InputStream"

    const-string v2, "ExifInterface"

    const/4 v3, 0x0

    :try_start_7
    new-instance v4, Lh1/a$b;

    invoke-direct {v4, v0}, Lh1/a$b;-><init>([B)V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_c} :catch_11a
    .catchall {:try_start_7 .. :try_end_c} :catchall_118

    :try_start_c
    iput-object p1, v4, Lh1/a$b;->c:Ljava/nio/ByteOrder;

    iget p1, p0, Lh1/a$c;->a:I
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_10} :catch_35
    .catchall {:try_start_c .. :try_end_10} :catchall_31

    const-wide v5, 0xffffffffL

    const/4 v7, 0x0

    iget v8, p0, Lh1/a$c;->b:I

    packed-switch p1, :pswitch_data_138

    :try_start_1b
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_1b .. :try_end_1e} :catch_1f

    return-object v3

    :catch_1f
    move-exception p1

    invoke-static {v2, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v3

    :pswitch_24
    :try_start_24
    new-array p1, v8, [D

    :goto_26
    if-ge v7, v8, :cond_38

    invoke-virtual {v4}, Lh1/a$b;->readDouble()D

    move-result-wide v5

    aput-wide v5, p1, v7
    :try_end_2e
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_2e} :catch_35
    .catchall {:try_start_24 .. :try_end_2e} :catchall_31

    add-int/lit8 v7, v7, 0x1

    goto :goto_26

    :catchall_31
    move-exception p1

    move-object v3, v4

    goto/16 :goto_12c

    :catch_35
    move-exception p1

    goto/16 :goto_11c

    :cond_38
    :goto_38
    :try_start_38
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_3b
    .catch Ljava/io/IOException; {:try_start_38 .. :try_end_3b} :catch_3c

    return-object p1

    :catch_3c
    move-exception v0

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object p1

    :pswitch_41
    :try_start_41
    new-array p1, v8, [D

    :goto_43
    if-ge v7, v8, :cond_38

    invoke-virtual {v4}, Lh1/a$b;->readFloat()F

    move-result v0

    float-to-double v5, v0

    aput-wide v5, p1, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_43

    :pswitch_4f
    new-array p1, v8, [Lh1/a$e;

    :goto_51
    if-ge v7, v8, :cond_38

    invoke-virtual {v4}, Lh1/a$b;->readInt()I

    move-result v0

    int-to-long v5, v0

    invoke-virtual {v4}, Lh1/a$b;->readInt()I

    move-result v0

    int-to-long v9, v0

    new-instance v0, Lh1/a$e;

    invoke-direct {v0, v5, v6, v9, v10}, Lh1/a$e;-><init>(JJ)V

    aput-object v0, p1, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_51

    :pswitch_67
    new-array p1, v8, [I

    :goto_69
    if-ge v7, v8, :cond_38

    invoke-virtual {v4}, Lh1/a$b;->readInt()I

    move-result v0

    aput v0, p1, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_69

    :pswitch_74
    new-array p1, v8, [I

    :goto_76
    if-ge v7, v8, :cond_38

    invoke-virtual {v4}, Lh1/a$b;->readShort()S

    move-result v0

    aput v0, p1, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_76

    :pswitch_81
    new-array p1, v8, [Lh1/a$e;

    :goto_83
    if-ge v7, v8, :cond_38

    invoke-virtual {v4}, Lh1/a$b;->readInt()I

    move-result v0

    int-to-long v9, v0

    and-long/2addr v9, v5

    invoke-virtual {v4}, Lh1/a$b;->readInt()I

    move-result v0

    int-to-long v11, v0

    and-long/2addr v11, v5

    new-instance v0, Lh1/a$e;

    invoke-direct {v0, v9, v10, v11, v12}, Lh1/a$e;-><init>(JJ)V

    aput-object v0, p1, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_83

    :pswitch_9b
    new-array p1, v8, [J

    :goto_9d
    if-ge v7, v8, :cond_38

    invoke-virtual {v4}, Lh1/a$b;->readInt()I

    move-result v0

    int-to-long v9, v0

    and-long/2addr v9, v5

    aput-wide v9, p1, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_9d

    :pswitch_aa
    new-array p1, v8, [I

    :goto_ac
    if-ge v7, v8, :cond_38

    invoke-virtual {v4}, Lh1/a$b;->readUnsignedShort()I

    move-result v0

    aput v0, p1, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_ac

    :pswitch_b7
    sget-object p1, Lh1/a;->E:[B

    array-length p1, p1

    if-lt v8, p1, :cond_cd

    const/4 p1, 0x0

    :goto_bd
    sget-object v5, Lh1/a;->E:[B

    array-length v6, v5

    if-ge p1, v6, :cond_cc

    aget-byte v6, v0, p1

    aget-byte v5, v5, p1

    if-eq v6, v5, :cond_c9

    goto :goto_cd

    :cond_c9
    add-int/lit8 p1, p1, 0x1

    goto :goto_bd

    :cond_cc
    array-length v7, v5

    :cond_cd
    :goto_cd
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    :goto_d2
    if-ge v7, v8, :cond_ea

    aget-byte v5, v0, v7

    if-nez v5, :cond_d9

    goto :goto_ea

    :cond_d9
    const/16 v6, 0x20

    if-lt v5, v6, :cond_e2

    int-to-char v5, v5

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_e7

    :cond_e2
    const/16 v5, 0x3f

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_e7
    add-int/lit8 v7, v7, 0x1

    goto :goto_d2

    :cond_ea
    :goto_ea
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_38

    :pswitch_f0
    array-length p1, v0

    const/4 v5, 0x1

    if-ne p1, v5, :cond_10f

    aget-byte p1, v0, v7

    if-ltz p1, :cond_10f

    if-gt p1, v5, :cond_10f

    new-instance v0, Ljava/lang/String;

    add-int/lit8 p1, p1, 0x30

    int-to-char p1, p1

    new-array v5, v5, [C

    aput-char p1, v5, v7

    invoke-direct {v0, v5}, Ljava/lang/String;-><init>([C)V
    :try_end_106
    .catch Ljava/io/IOException; {:try_start_41 .. :try_end_106} :catch_35
    .catchall {:try_start_41 .. :try_end_106} :catchall_31

    :try_start_106
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_109
    .catch Ljava/io/IOException; {:try_start_106 .. :try_end_109} :catch_10a

    return-object v0

    :catch_10a
    move-exception p1

    invoke-static {v2, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0

    :cond_10f
    :try_start_10f
    new-instance p1, Ljava/lang/String;

    sget-object v5, Lh1/a;->M:Ljava/nio/charset/Charset;

    invoke-direct {p1, v0, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_116
    .catch Ljava/io/IOException; {:try_start_10f .. :try_end_116} :catch_35
    .catchall {:try_start_10f .. :try_end_116} :catchall_31

    goto/16 :goto_38

    :catchall_118
    move-exception p1

    goto :goto_12c

    :catch_11a
    move-exception p1

    move-object v4, v3

    :goto_11c
    :try_start_11c
    const-string v0, "IOException occurred during reading a value"

    invoke-static {v2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_121
    .catchall {:try_start_11c .. :try_end_121} :catchall_31

    if-eqz v4, :cond_12b

    :try_start_123
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_126
    .catch Ljava/io/IOException; {:try_start_123 .. :try_end_126} :catch_127

    goto :goto_12b

    :catch_127
    move-exception p1

    invoke-static {v2, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_12b
    :goto_12b
    return-object v3

    :goto_12c
    if-eqz v3, :cond_136

    :try_start_12e
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_131
    .catch Ljava/io/IOException; {:try_start_12e .. :try_end_131} :catch_132

    goto :goto_136

    :catch_132
    move-exception v0

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_136
    :goto_136
    throw p1

    nop

    :pswitch_data_138
    .packed-switch 0x1
        :pswitch_f0
        :pswitch_b7
        :pswitch_aa
        :pswitch_9b
        :pswitch_81
        :pswitch_f0
        :pswitch_b7
        :pswitch_74
        :pswitch_67
        :pswitch_4f
        :pswitch_41
        :pswitch_24
    .end packed-switch
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lh1/a;->C:[Ljava/lang/String;

    iget v2, p0, Lh1/a$c;->a:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", data length:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lh1/a$c;->d:[B

    array-length v1, v1

    const-string v2, ")"

    invoke-static {v0, v1, v2}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class h1.a.d (h1.a$d)
.class public final Lh1/a$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# instance fields
.field public final a:I

.field public final b:Ljava/lang/String;

.field public final c:I

.field public final d:I


# direct methods
.method public constructor <init>(ILjava/lang/String;II)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lh1/a$d;->b:Ljava/lang/String;

    iput p1, p0, Lh1/a$d;->a:I

    iput p3, p0, Lh1/a$d;->c:I

    iput p4, p0, Lh1/a$d;->d:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh1/a$d;->b:Ljava/lang/String;

    iput p2, p0, Lh1/a$d;->a:I

    iput p3, p0, Lh1/a$d;->c:I

    const/4 p1, -0x1

    iput p1, p0, Lh1/a$d;->d:I

    return-void
.end method

###### Class h1.a.e (h1.a$e)
.class public final Lh1/a$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "e"
.end annotation


# instance fields
.field public final a:J

.field public final b:J


# direct methods
.method public constructor <init>(JJ)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    cmp-long v2, p3, v0

    if-nez v2, :cond_10

    iput-wide v0, p0, Lh1/a$e;->a:J

    const-wide/16 p1, 0x1

    iput-wide p1, p0, Lh1/a$e;->b:J

    return-void

    :cond_10
    iput-wide p1, p0, Lh1/a$e;->a:J

    iput-wide p3, p0, Lh1/a$e;->b:J

    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v1, p0, Lh1/a$e;->a:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lh1/a$e;->b:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class h1.a.f (h1.a$f)
.class public final Lh1/a$f;
.super Lh1/a$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "f"
.end annotation


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lh1/a$b;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {p1}, Ljava/io/InputStream;->markSupported()Z

    move-result p1

    if-eqz p1, :cond_12

    iget-object p1, p0, Lh1/a$b;->a:Ljava/io/DataInputStream;

    const v0, 0x7fffffff

    invoke-virtual {p1, v0}, Ljava/io/InputStream;->mark(I)V

    return-void

    :cond_12
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Cannot create SeekableByteOrderedDataInputStream with stream that does not support mark/reset"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>([B)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lh1/a$b;-><init>([B)V

    iget-object p1, p0, Lh1/a$b;->a:Ljava/io/DataInputStream;

    const v0, 0x7fffffff

    invoke-virtual {p1, v0}, Ljava/io/InputStream;->mark(I)V

    return-void
.end method


# virtual methods
.method public final b(J)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lh1/a$b;->b:I

    int-to-long v1, v0

    cmp-long v3, v1, p1

    if-lez v3, :cond_10

    const/4 v0, 0x0

    iput v0, p0, Lh1/a$b;->b:I

    iget-object v0, p0, Lh1/a$b;->a:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->reset()V

    goto :goto_12

    :cond_10
    int-to-long v0, v0

    sub-long/2addr p1, v0

    :goto_12
    long-to-int p2, p1

    invoke-virtual {p0, p2}, Lh1/a$b;->a(I)V

    return-void
.end method
