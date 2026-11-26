###### Class e7.e (e7.e)
.class public Le7/e;
.super Lx5/f;


# static fields
.field public static final e1:[I

.field public static f1:Z

.field public static g1:Z


# instance fields
.field public final A0:Z

.field public B0:Le7/e$a;

.field public C0:Z

.field public D0:Z

.field public E0:Landroid/view/Surface;

.field public F0:Lcom/google/android/exoplayer2/video/DummySurface;

.field public G0:Z

.field public H0:I

.field public I0:Z

.field public J0:Z

.field public K0:Z

.field public L0:J

.field public M0:J

.field public N0:J

.field public O0:I

.field public P0:I

.field public Q0:I

.field public R0:J

.field public S0:J

.field public T0:J

.field public U0:I

.field public V0:I

.field public W0:I

.field public X0:I

.field public Y0:F

.field public Z0:Le7/q;

.field public a1:Z

.field public b1:I

.field public c1:Le7/e$b;

.field public d1:Le7/h;

.field public final v0:Landroid/content/Context;

.field public final w0:Le7/i;

.field public final x0:Le7/p;

.field public final y0:J

.field public final z0:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x9

    new-array v0, v0, [I

    fill-array-data v0, :array_a

    sput-object v0, Le7/e;->e1:[I

    return-void

    :array_a
    .array-data 4
        0x780
        0x640
        0x5a0
        0x500
        0x3c0
        0x356
        0x280
        0x21c
        0x1e0
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;ZLandroid/os/Handler;Lc5/n1$b;)V
    .registers 7

    const/4 v0, 0x2

    const/high16 v1, 0x41f00000    # 30.0f

    invoke-direct {p0, p2, v0, v1}, Lx5/f;-><init>(ZIF)V

    const-wide/16 v0, 0x1388

    iput-wide v0, p0, Le7/e;->y0:J

    const/16 p2, 0x32

    iput p2, p0, Le7/e;->z0:I

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Le7/e;->v0:Landroid/content/Context;

    new-instance p2, Le7/i;

    invoke-direct {p2, p1}, Le7/i;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Le7/e;->w0:Le7/i;

    new-instance p1, Le7/p;

    invoke-direct {p1, p3, p4}, Le7/p;-><init>(Landroid/os/Handler;Lc5/n1$b;)V

    iput-object p1, p0, Le7/e;->x0:Le7/p;

    const-string p1, "NVIDIA"

    sget-object p2, Ld7/j0;->c:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Le7/e;->A0:Z

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide p1, p0, Le7/e;->M0:J

    const/4 p1, -0x1

    iput p1, p0, Le7/e;->V0:I

    iput p1, p0, Le7/e;->W0:I

    const/high16 p1, -0x40800000    # -1.0f

    iput p1, p0, Le7/e;->Y0:F

    const/4 p1, 0x1

    iput p1, p0, Le7/e;->H0:I

    const/4 p1, 0x0

    iput p1, p0, Le7/e;->b1:I

    const/4 p1, 0x0

    iput-object p1, p0, Le7/e;->Z0:Le7/q;

    return-void
.end method

.method public static N(Ljava/lang/String;)Z
    .registers 14

    const-string v0, "OMX.google"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    const/4 v0, 0x0

    if-eqz p0, :cond_a

    return v0

    :cond_a
    const-class p0, Le7/e;

    monitor-enter p0

    :try_start_d
    sget-boolean v1, Le7/e;->f1:Z

    if-nez v1, :cond_87b

    sget v1, Ld7/j0;->a:I

    const/4 v2, 0x6

    const/4 v3, 0x5

    const/16 v4, 0x1c

    const/4 v5, 0x4

    const/4 v6, 0x3

    const/4 v7, 0x2

    const/4 v8, -0x1

    const/4 v9, 0x1

    if-gt v1, v4, :cond_7f

    sget-object v10, Ld7/j0;->b:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_23
    .catchall {:try_start_d .. :try_end_23} :catchall_879

    invoke-virtual {v10}, Ljava/lang/String;->hashCode()I

    move-result v11

    sparse-switch v11, :sswitch_data_882

    :goto_2a
    const/4 v10, -0x1

    goto :goto_78

    :sswitch_2c
    const-string v11, "machuca"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_35

    goto :goto_2a

    :cond_35
    const/4 v10, 0x6

    goto :goto_78

    :sswitch_37
    const-string v11, "once"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_40

    goto :goto_2a

    :cond_40
    const/4 v10, 0x5

    goto :goto_78

    :sswitch_42
    const-string v11, "magnolia"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_4b

    goto :goto_2a

    :cond_4b
    const/4 v10, 0x4

    goto :goto_78

    :sswitch_4d
    const-string v11, "oneday"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_56

    goto :goto_2a

    :cond_56
    const/4 v10, 0x3

    goto :goto_78

    :sswitch_58
    const-string v11, "dangalUHD"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_61

    goto :goto_2a

    :cond_61
    const/4 v10, 0x2

    goto :goto_78

    :sswitch_63
    const-string v11, "dangalFHD"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_6c

    goto :goto_2a

    :cond_6c
    const/4 v10, 0x1

    goto :goto_78

    :sswitch_6e
    const-string v11, "dangal"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_77

    goto :goto_2a

    :cond_77
    const/4 v10, 0x0

    :goto_78
    packed-switch v10, :pswitch_data_8a0

    goto :goto_7f

    :goto_7c
    :pswitch_7c
    const/4 v0, 0x1

    goto/16 :goto_874

    :cond_7f
    :goto_7f
    const/16 v10, 0x1b

    if-gt v1, v10, :cond_8e

    :try_start_83
    const-string v11, "HWEML"

    sget-object v12, Ld7/j0;->b:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_8e

    goto :goto_7c

    :cond_8e
    const/16 v11, 0x1a

    if-gt v1, v11, :cond_874

    sget-object v1, Ld7/j0;->b:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_97
    .catchall {:try_start_83 .. :try_end_97} :catchall_879

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v12

    sparse-switch v12, :sswitch_data_8b2

    :goto_9e
    const/4 v2, -0x1

    goto/16 :goto_82c

    :sswitch_a1
    const-string v2, "HWWAS-H"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_aa

    goto :goto_9e

    :cond_aa
    const/16 v2, 0x8b

    goto/16 :goto_82c

    :sswitch_ae
    const-string v2, "HWVNS-H"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b7

    goto :goto_9e

    :cond_b7
    const/16 v2, 0x8a

    goto/16 :goto_82c

    :sswitch_bb
    const-string v2, "ELUGA_Prim"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c4

    goto :goto_9e

    :cond_c4
    const/16 v2, 0x89

    goto/16 :goto_82c

    :sswitch_c8
    const-string v2, "ELUGA_Note"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d1

    goto :goto_9e

    :cond_d1
    const/16 v2, 0x88

    goto/16 :goto_82c

    :sswitch_d5
    const-string v2, "ASUS_X00AD_2"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_de

    goto :goto_9e

    :cond_de
    const/16 v2, 0x87

    goto/16 :goto_82c

    :sswitch_e2
    const-string v2, "HWCAM-H"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_eb

    goto :goto_9e

    :cond_eb
    const/16 v2, 0x86

    goto/16 :goto_82c

    :sswitch_ef
    const-string v2, "HWBLN-H"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f8

    goto :goto_9e

    :cond_f8
    const/16 v2, 0x85

    goto/16 :goto_82c

    :sswitch_fc
    const-string v2, "DM-01K"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_105

    goto :goto_9e

    :cond_105
    const/16 v2, 0x84

    goto/16 :goto_82c

    :sswitch_109
    const-string v2, "BRAVIA_ATV3_4K"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_112

    goto :goto_9e

    :cond_112
    const/16 v2, 0x83

    goto/16 :goto_82c

    :sswitch_116
    const-string v2, "Infinix-X572"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_120

    goto/16 :goto_9e

    :cond_120
    const/16 v2, 0x82

    goto/16 :goto_82c

    :sswitch_124
    const-string v2, "PB2-670M"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12e

    goto/16 :goto_9e

    :cond_12e
    const/16 v2, 0x81

    goto/16 :goto_82c

    :sswitch_132
    const-string v2, "santoni"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13c

    goto/16 :goto_9e

    :cond_13c
    const/16 v2, 0x80

    goto/16 :goto_82c

    :sswitch_140
    const-string v2, "iball8735_9806"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14a

    goto/16 :goto_9e

    :cond_14a
    const/16 v2, 0x7f

    goto/16 :goto_82c

    :sswitch_14e
    const-string v2, "CPH1715"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_158

    goto/16 :goto_9e

    :cond_158
    const/16 v2, 0x7e

    goto/16 :goto_82c

    :sswitch_15c
    const-string v2, "CPH1609"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_166

    goto/16 :goto_9e

    :cond_166
    const/16 v2, 0x7d

    goto/16 :goto_82c

    :sswitch_16a
    const-string v2, "woods_f"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_174

    goto/16 :goto_9e

    :cond_174
    const/16 v2, 0x7c

    goto/16 :goto_82c

    :sswitch_178
    const-string v2, "htc_e56ml_dtul"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_182

    goto/16 :goto_9e

    :cond_182
    const/16 v2, 0x7b

    goto/16 :goto_82c

    :sswitch_186
    const-string v2, "EverStar_S"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_190

    goto/16 :goto_9e

    :cond_190
    const/16 v2, 0x7a

    goto/16 :goto_82c

    :sswitch_194
    const-string v2, "hwALE-H"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_19e

    goto/16 :goto_9e

    :cond_19e
    const/16 v2, 0x79

    goto/16 :goto_82c

    :sswitch_1a2
    const-string v2, "itel_S41"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1ac

    goto/16 :goto_9e

    :cond_1ac
    const/16 v2, 0x78

    goto/16 :goto_82c

    :sswitch_1b0
    const-string v2, "LS-5017"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1ba

    goto/16 :goto_9e

    :cond_1ba
    const/16 v2, 0x77

    goto/16 :goto_82c

    :sswitch_1be
    const-string v2, "panell_d"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1c8

    goto/16 :goto_9e

    :cond_1c8
    const/16 v2, 0x76

    goto/16 :goto_82c

    :sswitch_1cc
    const-string v2, "j2xlteins"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d6

    goto/16 :goto_9e

    :cond_1d6
    const/16 v2, 0x75

    goto/16 :goto_82c

    :sswitch_1da
    const-string v2, "A7000plus"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1e4

    goto/16 :goto_9e

    :cond_1e4
    const/16 v2, 0x74

    goto/16 :goto_82c

    :sswitch_1e8
    const-string v2, "manning"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1f2

    goto/16 :goto_9e

    :cond_1f2
    const/16 v2, 0x73

    goto/16 :goto_82c

    :sswitch_1f6
    const-string v2, "GIONEE_WBL7519"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_200

    goto/16 :goto_9e

    :cond_200
    const/16 v2, 0x72

    goto/16 :goto_82c

    :sswitch_204
    const-string v2, "GIONEE_WBL7365"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_20e

    goto/16 :goto_9e

    :cond_20e
    const/16 v2, 0x71

    goto/16 :goto_82c

    :sswitch_212
    const-string v2, "GIONEE_WBL5708"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_21c

    goto/16 :goto_9e

    :cond_21c
    const/16 v2, 0x70

    goto/16 :goto_82c

    :sswitch_220
    const-string v2, "QM16XE_U"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22a

    goto/16 :goto_9e

    :cond_22a
    const/16 v2, 0x6f

    goto/16 :goto_82c

    :sswitch_22e
    const-string v2, "Pixi5-10_4G"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_238

    goto/16 :goto_9e

    :cond_238
    const/16 v2, 0x6e

    goto/16 :goto_82c

    :sswitch_23c
    const-string v2, "TB3-850M"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_246

    goto/16 :goto_9e

    :cond_246
    const/16 v2, 0x6d

    goto/16 :goto_82c

    :sswitch_24a
    const-string v2, "TB3-850F"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_254

    goto/16 :goto_9e

    :cond_254
    const/16 v2, 0x6c

    goto/16 :goto_82c

    :sswitch_258
    const-string v2, "TB3-730X"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_262

    goto/16 :goto_9e

    :cond_262
    const/16 v2, 0x6b

    goto/16 :goto_82c

    :sswitch_266
    const-string v2, "TB3-730F"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_270

    goto/16 :goto_9e

    :cond_270
    const/16 v2, 0x6a

    goto/16 :goto_82c

    :sswitch_274
    const-string v2, "A7020a48"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_27e

    goto/16 :goto_9e

    :cond_27e
    const/16 v2, 0x69

    goto/16 :goto_82c

    :sswitch_282
    const-string v2, "A7010a48"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_28c

    goto/16 :goto_9e

    :cond_28c
    const/16 v2, 0x68

    goto/16 :goto_82c

    :sswitch_290
    const-string v2, "griffin"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_29a

    goto/16 :goto_9e

    :cond_29a
    const/16 v2, 0x67

    goto/16 :goto_82c

    :sswitch_29e
    const-string v2, "marino_f"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2a8

    goto/16 :goto_9e

    :cond_2a8
    const/16 v2, 0x66

    goto/16 :goto_82c

    :sswitch_2ac
    const-string v2, "CPY83_I00"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2b6

    goto/16 :goto_9e

    :cond_2b6
    const/16 v2, 0x65

    goto/16 :goto_82c

    :sswitch_2ba
    const-string v2, "A2016a40"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2c4

    goto/16 :goto_9e

    :cond_2c4
    const/16 v2, 0x64

    goto/16 :goto_82c

    :sswitch_2c8
    const-string v2, "le_x6"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d2

    goto/16 :goto_9e

    :cond_2d2
    const/16 v2, 0x63

    goto/16 :goto_82c

    :sswitch_2d6
    const-string v2, "l5460"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2e0

    goto/16 :goto_9e

    :cond_2e0
    const/16 v2, 0x62

    goto/16 :goto_82c

    :sswitch_2e4
    const-string v2, "i9031"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2ee

    goto/16 :goto_9e

    :cond_2ee
    const/16 v2, 0x61

    goto/16 :goto_82c

    :sswitch_2f2
    const-string v2, "X3_HK"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2fc

    goto/16 :goto_9e

    :cond_2fc
    const/16 v2, 0x60

    goto/16 :goto_82c

    :sswitch_300
    const-string v2, "V23GB"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_30a

    goto/16 :goto_9e

    :cond_30a
    const/16 v2, 0x5f

    goto/16 :goto_82c

    :sswitch_30e
    const-string v2, "Q4310"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_318

    goto/16 :goto_9e

    :cond_318
    const/16 v2, 0x5e

    goto/16 :goto_82c

    :sswitch_31c
    const-string v2, "Q4260"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_326

    goto/16 :goto_9e

    :cond_326
    const/16 v2, 0x5d

    goto/16 :goto_82c

    :sswitch_32a
    const-string v2, "PRO7S"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_334

    goto/16 :goto_9e

    :cond_334
    const/16 v2, 0x5c

    goto/16 :goto_82c

    :sswitch_338
    const-string v2, "F3311"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_342

    goto/16 :goto_9e

    :cond_342
    const/16 v2, 0x5b

    goto/16 :goto_82c

    :sswitch_346
    const-string v2, "F3215"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_350

    goto/16 :goto_9e

    :cond_350
    const/16 v2, 0x5a

    goto/16 :goto_82c

    :sswitch_354
    const-string v2, "F3213"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_35e

    goto/16 :goto_9e

    :cond_35e
    const/16 v2, 0x59

    goto/16 :goto_82c

    :sswitch_362
    const-string v2, "F3211"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_36c

    goto/16 :goto_9e

    :cond_36c
    const/16 v2, 0x58

    goto/16 :goto_82c

    :sswitch_370
    const-string v2, "F3116"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_37a

    goto/16 :goto_9e

    :cond_37a
    const/16 v2, 0x57

    goto/16 :goto_82c

    :sswitch_37e
    const-string v2, "F3113"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_388

    goto/16 :goto_9e

    :cond_388
    const/16 v2, 0x56

    goto/16 :goto_82c

    :sswitch_38c
    const-string v2, "F3111"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_396

    goto/16 :goto_9e

    :cond_396
    const/16 v2, 0x55

    goto/16 :goto_82c

    :sswitch_39a
    const-string v2, "E5643"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3a4

    goto/16 :goto_9e

    :cond_3a4
    const/16 v2, 0x54

    goto/16 :goto_82c

    :sswitch_3a8
    const-string v2, "A1601"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3b2

    goto/16 :goto_9e

    :cond_3b2
    const/16 v2, 0x53

    goto/16 :goto_82c

    :sswitch_3b6
    const-string v2, "Aura_Note_2"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3c0

    goto/16 :goto_9e

    :cond_3c0
    const/16 v2, 0x52

    goto/16 :goto_82c

    :sswitch_3c4
    const-string v2, "602LV"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3ce

    goto/16 :goto_9e

    :cond_3ce
    const/16 v2, 0x51

    goto/16 :goto_82c

    :sswitch_3d2
    const-string v2, "601LV"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3dc

    goto/16 :goto_9e

    :cond_3dc
    const/16 v2, 0x50

    goto/16 :goto_82c

    :sswitch_3e0
    const-string v2, "MEIZU_M5"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3ea

    goto/16 :goto_9e

    :cond_3ea
    const/16 v2, 0x4f

    goto/16 :goto_82c

    :sswitch_3ee
    const-string v2, "p212"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3f8

    goto/16 :goto_9e

    :cond_3f8
    const/16 v2, 0x4e

    goto/16 :goto_82c

    :sswitch_3fc
    const-string v2, "mido"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_406

    goto/16 :goto_9e

    :cond_406
    const/16 v2, 0x4d

    goto/16 :goto_82c

    :sswitch_40a
    const-string v2, "kate"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_414

    goto/16 :goto_9e

    :cond_414
    const/16 v2, 0x4c

    goto/16 :goto_82c

    :sswitch_418
    const-string v2, "fugu"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_422

    goto/16 :goto_9e

    :cond_422
    const/16 v2, 0x4b

    goto/16 :goto_82c

    :sswitch_426
    const-string v2, "XE2X"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_430

    goto/16 :goto_9e

    :cond_430
    const/16 v2, 0x4a

    goto/16 :goto_82c

    :sswitch_434
    const-string v2, "Q427"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_43e

    goto/16 :goto_9e

    :cond_43e
    const/16 v2, 0x49

    goto/16 :goto_82c

    :sswitch_442
    const-string v2, "Q350"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_44c

    goto/16 :goto_9e

    :cond_44c
    const/16 v2, 0x48

    goto/16 :goto_82c

    :sswitch_450
    const-string v2, "P681"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_45a

    goto/16 :goto_9e

    :cond_45a
    const/16 v2, 0x47

    goto/16 :goto_82c

    :sswitch_45e
    const-string v2, "F04J"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_468

    goto/16 :goto_9e

    :cond_468
    const/16 v2, 0x46

    goto/16 :goto_82c

    :sswitch_46c
    const-string v2, "F04H"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_476

    goto/16 :goto_9e

    :cond_476
    const/16 v2, 0x45

    goto/16 :goto_82c

    :sswitch_47a
    const-string v2, "F03H"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_484

    goto/16 :goto_9e

    :cond_484
    const/16 v2, 0x44

    goto/16 :goto_82c

    :sswitch_488
    const-string v2, "F02H"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_492

    goto/16 :goto_9e

    :cond_492
    const/16 v2, 0x43

    goto/16 :goto_82c

    :sswitch_496
    const-string v2, "F01J"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4a0

    goto/16 :goto_9e

    :cond_4a0
    const/16 v2, 0x42

    goto/16 :goto_82c

    :sswitch_4a4
    const-string v2, "F01H"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4ae

    goto/16 :goto_9e

    :cond_4ae
    const/16 v2, 0x41

    goto/16 :goto_82c

    :sswitch_4b2
    const-string v2, "1714"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4bc

    goto/16 :goto_9e

    :cond_4bc
    const/16 v2, 0x40

    goto/16 :goto_82c

    :sswitch_4c0
    const-string v2, "1713"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4ca

    goto/16 :goto_9e

    :cond_4ca
    const/16 v2, 0x3f

    goto/16 :goto_82c

    :sswitch_4ce
    const-string v2, "1601"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4d8

    goto/16 :goto_9e

    :cond_4d8
    const/16 v2, 0x3e

    goto/16 :goto_82c

    :sswitch_4dc
    const-string v2, "flo"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4e6

    goto/16 :goto_9e

    :cond_4e6
    const/16 v2, 0x3d

    goto/16 :goto_82c

    :sswitch_4ea
    const-string v2, "deb"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4f4

    goto/16 :goto_9e

    :cond_4f4
    const/16 v2, 0x3c

    goto/16 :goto_82c

    :sswitch_4f8
    const-string v2, "cv3"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_502

    goto/16 :goto_9e

    :cond_502
    const/16 v2, 0x3b

    goto/16 :goto_82c

    :sswitch_506
    const-string v2, "cv1"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_510

    goto/16 :goto_9e

    :cond_510
    const/16 v2, 0x3a

    goto/16 :goto_82c

    :sswitch_514
    const-string v2, "Z80"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_51e

    goto/16 :goto_9e

    :cond_51e
    const/16 v2, 0x39

    goto/16 :goto_82c

    :sswitch_522
    const-string v2, "QX1"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_52c

    goto/16 :goto_9e

    :cond_52c
    const/16 v2, 0x38

    goto/16 :goto_82c

    :sswitch_530
    const-string v2, "PLE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_53a

    goto/16 :goto_9e

    :cond_53a
    const/16 v2, 0x37

    goto/16 :goto_82c

    :sswitch_53e
    const-string v2, "P85"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_548

    goto/16 :goto_9e

    :cond_548
    const/16 v2, 0x36

    goto/16 :goto_82c

    :sswitch_54c
    const-string v2, "MX6"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_556

    goto/16 :goto_9e

    :cond_556
    const/16 v2, 0x35

    goto/16 :goto_82c

    :sswitch_55a
    const-string v2, "M5c"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_564

    goto/16 :goto_9e

    :cond_564
    const/16 v2, 0x34

    goto/16 :goto_82c

    :sswitch_568
    const-string v2, "M04"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_572

    goto/16 :goto_9e

    :cond_572
    const/16 v2, 0x33

    goto/16 :goto_82c

    :sswitch_576
    const-string v2, "JGZ"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_580

    goto/16 :goto_9e

    :cond_580
    const/16 v2, 0x32

    goto/16 :goto_82c

    :sswitch_584
    const-string v2, "mh"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_58e

    goto/16 :goto_9e

    :cond_58e
    const/16 v2, 0x31

    goto/16 :goto_82c

    :sswitch_592
    const-string v2, "b5"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_59c

    goto/16 :goto_9e

    :cond_59c
    const/16 v2, 0x30

    goto/16 :goto_82c

    :sswitch_5a0
    const-string v2, "V5"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5aa

    goto/16 :goto_9e

    :cond_5aa
    const/16 v2, 0x2f

    goto/16 :goto_82c

    :sswitch_5ae
    const-string v2, "V1"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5b8

    goto/16 :goto_9e

    :cond_5b8
    const/16 v2, 0x2e

    goto/16 :goto_82c

    :sswitch_5bc
    const-string v2, "Q5"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5c6

    goto/16 :goto_9e

    :cond_5c6
    const/16 v2, 0x2d

    goto/16 :goto_82c

    :sswitch_5ca
    const-string v2, "C1"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5d4

    goto/16 :goto_9e

    :cond_5d4
    const/16 v2, 0x2c

    goto/16 :goto_82c

    :sswitch_5d8
    const-string v2, "woods_fn"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5e2

    goto/16 :goto_9e

    :cond_5e2
    const/16 v2, 0x2b

    goto/16 :goto_82c

    :sswitch_5e6
    const-string v2, "ELUGA_A3_Pro"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5f0

    goto/16 :goto_9e

    :cond_5f0
    const/16 v2, 0x2a

    goto/16 :goto_82c

    :sswitch_5f4
    const-string v2, "Z12_PRO"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5fe

    goto/16 :goto_9e

    :cond_5fe
    const/16 v2, 0x29

    goto/16 :goto_82c

    :sswitch_602
    const-string v2, "BLACK-1X"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_60c

    goto/16 :goto_9e

    :cond_60c
    const/16 v2, 0x28

    goto/16 :goto_82c

    :sswitch_610
    const-string v2, "taido_row"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_61a

    goto/16 :goto_9e

    :cond_61a
    const/16 v2, 0x27

    goto/16 :goto_82c

    :sswitch_61e
    const-string v2, "Pixi4-7_3G"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_628

    goto/16 :goto_9e

    :cond_628
    const/16 v2, 0x26

    goto/16 :goto_82c

    :sswitch_62c
    const-string v2, "GIONEE_GBL7360"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_636

    goto/16 :goto_9e

    :cond_636
    const/16 v2, 0x25

    goto/16 :goto_82c

    :sswitch_63a
    const-string v2, "GiONEE_CBL7513"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_644

    goto/16 :goto_9e

    :cond_644
    const/16 v2, 0x24

    goto/16 :goto_82c

    :sswitch_648
    const-string v2, "OnePlus5T"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_652

    goto/16 :goto_9e

    :cond_652
    const/16 v2, 0x23

    goto/16 :goto_82c

    :sswitch_656
    const-string v2, "whyred"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_660

    goto/16 :goto_9e

    :cond_660
    const/16 v2, 0x22

    goto/16 :goto_82c

    :sswitch_664
    const-string v2, "watson"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_66e

    goto/16 :goto_9e

    :cond_66e
    const/16 v2, 0x21

    goto/16 :goto_82c

    :sswitch_672
    const-string v2, "SVP-DTV15"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_67c

    goto/16 :goto_9e

    :cond_67c
    const/16 v2, 0x20

    goto/16 :goto_82c

    :sswitch_680
    const-string v2, "A7000-a"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_68a

    goto/16 :goto_9e

    :cond_68a
    const/16 v2, 0x1f

    goto/16 :goto_82c

    :sswitch_68e
    const-string v2, "nicklaus_f"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_698

    goto/16 :goto_9e

    :cond_698
    const/16 v2, 0x1e

    goto/16 :goto_82c

    :sswitch_69c
    const-string v2, "tcl_eu"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6a6

    goto/16 :goto_9e

    :cond_6a6
    const/16 v2, 0x1d

    goto/16 :goto_82c

    :sswitch_6aa
    const-string v2, "ELUGA_Ray_X"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6b4

    goto/16 :goto_9e

    :cond_6b4
    const/16 v2, 0x1c

    goto/16 :goto_82c

    :sswitch_6b8
    const-string v2, "s905x018"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6c2

    goto/16 :goto_9e

    :cond_6c2
    const/16 v2, 0x1b

    goto/16 :goto_82c

    :sswitch_6c6
    const-string v2, "A10-70L"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6d0

    goto/16 :goto_9e

    :cond_6d0
    const/16 v2, 0x1a

    goto/16 :goto_82c

    :sswitch_6d4
    const-string v2, "A10-70F"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6de

    goto/16 :goto_9e

    :cond_6de
    const/16 v2, 0x19

    goto/16 :goto_82c

    :sswitch_6e2
    const-string v2, "namath"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6ec

    goto/16 :goto_9e

    :cond_6ec
    const/16 v2, 0x18

    goto/16 :goto_82c

    :sswitch_6f0
    const-string v2, "Slate_Pro"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6fa

    goto/16 :goto_9e

    :cond_6fa
    const/16 v2, 0x17

    goto/16 :goto_82c

    :sswitch_6fe
    const-string v2, "iris60"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_708

    goto/16 :goto_9e

    :cond_708
    const/16 v2, 0x16

    goto/16 :goto_82c

    :sswitch_70c
    const-string v2, "BRAVIA_ATV2"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_716

    goto/16 :goto_9e

    :cond_716
    const/16 v2, 0x15

    goto/16 :goto_82c

    :sswitch_71a
    const-string v2, "GiONEE_GBL7319"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_724

    goto/16 :goto_9e

    :cond_724
    const/16 v2, 0x14

    goto/16 :goto_82c

    :sswitch_728
    const-string v2, "panell_dt"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_732

    goto/16 :goto_9e

    :cond_732
    const/16 v2, 0x13

    goto/16 :goto_82c

    :sswitch_736
    const-string v2, "panell_ds"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_740

    goto/16 :goto_9e

    :cond_740
    const/16 v2, 0x12

    goto/16 :goto_82c

    :sswitch_744
    const-string v2, "panell_dl"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_74e

    goto/16 :goto_9e

    :cond_74e
    const/16 v2, 0x11

    goto/16 :goto_82c

    :sswitch_752
    const-string v2, "vernee_M5"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_75c

    goto/16 :goto_9e

    :cond_75c
    const/16 v2, 0x10

    goto/16 :goto_82c

    :sswitch_760
    const-string v2, "pacificrim"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_76a

    goto/16 :goto_9e

    :cond_76a
    const/16 v2, 0xf

    goto/16 :goto_82c

    :sswitch_76e
    const-string v2, "Phantom6"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_778

    goto/16 :goto_9e

    :cond_778
    const/16 v2, 0xe

    goto/16 :goto_82c

    :sswitch_77c
    const-string v2, "ComioS1"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_786

    goto/16 :goto_9e

    :cond_786
    const/16 v2, 0xd

    goto/16 :goto_82c

    :sswitch_78a
    const-string v2, "XT1663"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_794

    goto/16 :goto_9e

    :cond_794
    const/16 v2, 0xc

    goto/16 :goto_82c

    :sswitch_798
    const-string v2, "RAIJIN"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7a2

    goto/16 :goto_9e

    :cond_7a2
    const/16 v2, 0xb

    goto/16 :goto_82c

    :sswitch_7a6
    const-string v2, "AquaPowerM"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7b0

    goto/16 :goto_9e

    :cond_7b0
    const/16 v2, 0xa

    goto/16 :goto_82c

    :sswitch_7b4
    const-string v2, "PGN611"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7be

    goto/16 :goto_9e

    :cond_7be
    const/16 v2, 0x9

    goto/16 :goto_82c

    :sswitch_7c2
    const-string v2, "PGN610"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7cc

    goto/16 :goto_9e

    :cond_7cc
    const/16 v2, 0x8

    goto :goto_82c

    :sswitch_7cf
    const-string v2, "PGN528"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7d9

    goto/16 :goto_9e

    :cond_7d9
    const/4 v2, 0x7

    goto :goto_82c

    :sswitch_7db
    const-string v3, "NX573J"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_82c

    goto/16 :goto_9e

    :sswitch_7e5
    const-string v2, "NX541J"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7ef

    goto/16 :goto_9e

    :cond_7ef
    const/4 v2, 0x5

    goto :goto_82c

    :sswitch_7f1
    const-string v2, "CP8676_I02"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7fb

    goto/16 :goto_9e

    :cond_7fb
    const/4 v2, 0x4

    goto :goto_82c

    :sswitch_7fd
    const-string v2, "K50a40"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_807

    goto/16 :goto_9e

    :cond_807
    const/4 v2, 0x3

    goto :goto_82c

    :sswitch_809
    const-string v2, "GIONEE_SWW1631"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_813

    goto/16 :goto_9e

    :cond_813
    const/4 v2, 0x2

    goto :goto_82c

    :sswitch_815
    const-string v2, "GIONEE_SWW1627"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_81f

    goto/16 :goto_9e

    :cond_81f
    const/4 v2, 0x1

    goto :goto_82c

    :sswitch_821
    const-string v2, "GIONEE_SWW1609"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_82b

    goto/16 :goto_9e

    :cond_82b
    const/4 v2, 0x0

    :cond_82c
    :goto_82c
    packed-switch v2, :pswitch_data_ae4

    :try_start_82f
    sget-object v1, Ld7/j0;->d:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_834
    .catchall {:try_start_82f .. :try_end_834} :catchall_879

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_c00

    :goto_83b
    const/4 v5, -0x1

    goto :goto_871

    :sswitch_83d
    const-string v2, "AFTN"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_871

    goto :goto_83b

    :sswitch_846
    const-string v2, "AFTA"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_84f

    goto :goto_83b

    :cond_84f
    const/4 v5, 0x3

    goto :goto_871

    :sswitch_851
    const-string v2, "AFTKMST12"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_85a

    goto :goto_83b

    :cond_85a
    const/4 v5, 0x2

    goto :goto_871

    :sswitch_85c
    const-string v2, "AFTJMST12"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_865

    goto :goto_83b

    :cond_865
    const/4 v5, 0x1

    goto :goto_871

    :sswitch_867
    const-string v2, "JSN-L21"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_870

    goto :goto_83b

    :cond_870
    const/4 v5, 0x0

    :cond_871
    :goto_871
    packed-switch v5, :pswitch_data_c16

    :cond_874
    :goto_874
    :try_start_874
    sput-boolean v0, Le7/e;->g1:Z

    sput-boolean v9, Le7/e;->f1:Z

    goto :goto_87b

    :catchall_879
    move-exception v0

    goto :goto_87f

    :cond_87b
    :goto_87b
    monitor-exit p0
    :try_end_87c
    .catchall {:try_start_874 .. :try_end_87c} :catchall_879

    sget-boolean p0, Le7/e;->g1:Z

    return p0

    :goto_87f
    :try_start_87f
    monitor-exit p0
    :try_end_880
    .catchall {:try_start_87f .. :try_end_880} :catchall_879

    throw v0

    nop

    :sswitch_data_882
    .sparse-switch
        -0x4fd0ea5f -> :sswitch_6e
        -0x48b8f57f -> :sswitch_63
        -0x48b8bd30 -> :sswitch_58
        -0x3c588c8a -> :sswitch_4d
        -0x3de1850 -> :sswitch_42
        0x341e81 -> :sswitch_37
        0x31316ffa -> :sswitch_2c
    .end sparse-switch

    :pswitch_data_8a0
    .packed-switch 0x0
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
    .end packed-switch

    :sswitch_data_8b2
    .sparse-switch
        -0x7fd6c3bd -> :sswitch_821
        -0x7fd6c381 -> :sswitch_815
        -0x7fd6c368 -> :sswitch_809
        -0x7d026749 -> :sswitch_7fd
        -0x78929d6a -> :sswitch_7f1
        -0x75f50a1e -> :sswitch_7e5
        -0x75f4fe9d -> :sswitch_7db
        -0x736f875c -> :sswitch_7cf
        -0x736f83c2 -> :sswitch_7c2
        -0x736f83c1 -> :sswitch_7b4
        -0x7327ce1c -> :sswitch_7a6
        -0x705c574b -> :sswitch_798
        -0x651ebb62 -> :sswitch_78a
        -0x6423293b -> :sswitch_77c
        -0x604f5117 -> :sswitch_76e
        -0x5f691e13 -> :sswitch_760
        -0x5ca40cc4 -> :sswitch_752
        -0x58520ec1 -> :sswitch_744
        -0x58520eba -> :sswitch_736
        -0x58520eb9 -> :sswitch_728
        -0x4eaed329 -> :sswitch_71a
        -0x4892fb4f -> :sswitch_70c
        -0x465b3df3 -> :sswitch_6fe
        -0x43e6c939 -> :sswitch_6f0
        -0x3ec0fcc5 -> :sswitch_6e2
        -0x3b33cca0 -> :sswitch_6d4
        -0x3b33cc9a -> :sswitch_6c6
        -0x398ae3f6 -> :sswitch_6b8
        -0x391f0fb4 -> :sswitch_6aa
        -0x346837ae -> :sswitch_69c
        -0x323788e3 -> :sswitch_68e
        -0x30f57652 -> :sswitch_680
        -0x2f88a116 -> :sswitch_672
        -0x2f61ed98 -> :sswitch_664
        -0x2efd0837 -> :sswitch_656
        -0x2e9e9441 -> :sswitch_648
        -0x2247b8b1 -> :sswitch_63a
        -0x1f0fa2b7 -> :sswitch_62c
        -0x19af3b41 -> :sswitch_61e
        -0x114fad3e -> :sswitch_610
        -0x10dae90b -> :sswitch_602
        -0x1084b7b7 -> :sswitch_5f4
        -0xa5988e9 -> :sswitch_5e6
        -0x35f9fbf -> :sswitch_5d8
        0x84e -> :sswitch_5ca
        0xa04 -> :sswitch_5bc
        0xa9b -> :sswitch_5ae
        0xa9f -> :sswitch_5a0
        0xc13 -> :sswitch_592
        0xd9b -> :sswitch_584
        0x11ebd -> :sswitch_576
        0x12711 -> :sswitch_568
        0x127db -> :sswitch_55a
        0x12beb -> :sswitch_54c
        0x1334d -> :sswitch_53e
        0x135c9 -> :sswitch_530
        0x13aea -> :sswitch_522
        0x158d2 -> :sswitch_514
        0x1821e -> :sswitch_506
        0x18220 -> :sswitch_4f8
        0x18401 -> :sswitch_4ea
        0x18c69 -> :sswitch_4dc
        0x1716e6 -> :sswitch_4ce
        0x171ac8 -> :sswitch_4c0
        0x171ac9 -> :sswitch_4b2
        0x208c61 -> :sswitch_4a4
        0x208c63 -> :sswitch_496
        0x208c80 -> :sswitch_488
        0x208c9f -> :sswitch_47a
        0x208cbe -> :sswitch_46c
        0x208cc0 -> :sswitch_45e
        0x252f5f -> :sswitch_450
        0x25981d -> :sswitch_442
        0x259b88 -> :sswitch_434
        0x290a13 -> :sswitch_426
        0x3021fd -> :sswitch_418
        0x321e47 -> :sswitch_40a
        0x332327 -> :sswitch_3fc
        0x33ab63 -> :sswitch_3ee
        0x27691fb -> :sswitch_3e0
        0x30f8881 -> :sswitch_3d2
        0x30f8c42 -> :sswitch_3c4
        0x349f581 -> :sswitch_3b6
        0x3ab0ea7 -> :sswitch_3a8
        0x3e53ea5 -> :sswitch_39a
        0x3f25a44 -> :sswitch_38c
        0x3f25a46 -> :sswitch_37e
        0x3f25a49 -> :sswitch_370
        0x3f25e05 -> :sswitch_362
        0x3f25e07 -> :sswitch_354
        0x3f25e09 -> :sswitch_346
        0x3f261c6 -> :sswitch_338
        0x48dce49 -> :sswitch_32a
        0x48dd589 -> :sswitch_31c
        0x48dd8af -> :sswitch_30e
        0x4d36832 -> :sswitch_300
        0x4f0b0e7 -> :sswitch_2f2
        0x5e2479e -> :sswitch_2e4
        0x60acc05 -> :sswitch_2d6
        0x6214744 -> :sswitch_2c8
        0x9d91379 -> :sswitch_2ba
        0xadc0551 -> :sswitch_2ac
        0xea056b3 -> :sswitch_29e
        0x1121dbc3 -> :sswitch_290
        0x1255818c -> :sswitch_282
        0x1263990d -> :sswitch_274
        0x12d90f3a -> :sswitch_266
        0x12d90f4c -> :sswitch_258
        0x12d98b1b -> :sswitch_24a
        0x12d98b22 -> :sswitch_23c
        0x1844c711 -> :sswitch_22e
        0x1e3e8044 -> :sswitch_220
        0x2f5336ed -> :sswitch_212
        0x2f54115e -> :sswitch_204
        0x2f541849 -> :sswitch_1f6
        0x31cf010e -> :sswitch_1e8
        0x36ad82f4 -> :sswitch_1da
        0x391a0b61 -> :sswitch_1cc
        0x3f3728cd -> :sswitch_1be
        0x448ec687 -> :sswitch_1b0
        0x46260f63 -> :sswitch_1a2
        0x4c505106 -> :sswitch_194
        0x4de67084 -> :sswitch_186
        0x506ac5a9 -> :sswitch_178
        0x5abad9cd -> :sswitch_16a
        0x64d2e6e9 -> :sswitch_15c
        0x64d2eac5 -> :sswitch_14e
        0x65e4085b -> :sswitch_140
        0x6f373556 -> :sswitch_132
        0x719f1dcb -> :sswitch_124
        0x75d9a0f0 -> :sswitch_116
        0x7796d144 -> :sswitch_109
        0x785bcb26 -> :sswitch_fc
        0x78fc0e50 -> :sswitch_ef
        0x790521fb -> :sswitch_e2
        0x7933207f -> :sswitch_d5
        0x7a05a409 -> :sswitch_c8
        0x7a0696bd -> :sswitch_bb
        0x7a16dfe7 -> :sswitch_ae
        0x7a1f0e95 -> :sswitch_a1
    .end sparse-switch

    :pswitch_data_ae4
    .packed-switch 0x0
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
    .end packed-switch

    :sswitch_data_c00
    .sparse-switch
        -0x236fe21d -> :sswitch_867
        -0x14d76e6c -> :sswitch_85c
        -0x132295cd -> :sswitch_851
        0x1e9d52 -> :sswitch_846
        0x1e9d5f -> :sswitch_83d
    .end sparse-switch

    :pswitch_data_c16
    .packed-switch 0x0
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
        :pswitch_7c
    .end packed-switch
.end method

.method public static O(Lx5/e;Lcom/google/android/exoplayer2/Format;)I
    .registers 12

    iget v0, p1, Lcom/google/android/exoplayer2/Format;->q:I

    iget v1, p1, Lcom/google/android/exoplayer2/Format;->r:I

    const/4 v2, -0x1

    if-eq v0, v2, :cond_c6

    if-ne v1, v2, :cond_b

    goto/16 :goto_c6

    :cond_b
    iget-object v3, p1, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    const-string v4, "video/dolby-vision"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v5, "video/avc"

    const/4 v6, 0x1

    const-string v7, "video/hevc"

    const/4 v8, 0x2

    if-eqz v4, :cond_34

    invoke-static {p1}, Lx5/i;->c(Lcom/google/android/exoplayer2/Format;)Landroid/util/Pair;

    move-result-object p1

    if-eqz p1, :cond_33

    iget-object p1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/16 v3, 0x200

    if-eq p1, v3, :cond_31

    if-eq p1, v6, :cond_31

    if-ne p1, v8, :cond_33

    :cond_31
    move-object v3, v5

    goto :goto_34

    :cond_33
    move-object v3, v7

    :cond_34
    :goto_34
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result p1

    const/4 v4, 0x4

    const/4 v9, 0x3

    sparse-switch p1, :sswitch_data_c8

    :goto_40
    const/4 v6, -0x1

    goto :goto_7d

    :sswitch_42
    const-string p1, "video/x-vnd.on2.vp9"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4b

    goto :goto_40

    :cond_4b
    const/4 v6, 0x5

    goto :goto_7d

    :sswitch_4d
    const-string p1, "video/x-vnd.on2.vp8"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_56

    goto :goto_40

    :cond_56
    const/4 v6, 0x4

    goto :goto_7d

    :sswitch_58
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5f

    goto :goto_40

    :cond_5f
    const/4 v6, 0x3

    goto :goto_7d

    :sswitch_61
    const-string p1, "video/mp4v-es"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6a

    goto :goto_40

    :cond_6a
    const/4 v6, 0x2

    goto :goto_7d

    :sswitch_6c
    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7d

    goto :goto_40

    :sswitch_73
    const-string p1, "video/3gpp"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7c

    goto :goto_40

    :cond_7c
    const/4 v6, 0x0

    :cond_7d
    :goto_7d
    packed-switch v6, :pswitch_data_e2

    return v2

    :pswitch_81
    mul-int v0, v0, v1

    :goto_83
    const/4 v4, 0x2

    goto :goto_c0

    :pswitch_85
    sget-object p1, Ld7/j0;->d:Ljava/lang/String;

    const-string v3, "BRAVIA 4K 2015"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_bd

    const-string v3, "Amazon"

    sget-object v4, Ld7/j0;->c:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_ae

    const-string v3, "KFSOWI"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_bd

    const-string v3, "AFTS"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_ae

    iget-boolean p0, p0, Lx5/e;->f:Z

    if-eqz p0, :cond_ae

    goto :goto_bd

    :cond_ae
    const/16 p0, 0x10

    invoke-static {v0, p0}, Ld7/j0;->g(II)I

    move-result p1

    invoke-static {v1, p0}, Ld7/j0;->g(II)I

    move-result p0

    mul-int p0, p0, p1

    mul-int/lit16 v0, p0, 0x100

    goto :goto_83

    :cond_bd
    :goto_bd
    return v2

    :pswitch_be
    mul-int v0, v0, v1

    :goto_c0
    mul-int/lit8 v0, v0, 0x3

    mul-int/lit8 v4, v4, 0x2

    div-int/2addr v0, v4

    return v0

    :cond_c6
    :goto_c6
    return v2

    nop

    :sswitch_data_c8
    .sparse-switch
        -0x63306f58 -> :sswitch_73
        -0x63185e82 -> :sswitch_6c
        0x46cdc642 -> :sswitch_61
        0x4f62373a -> :sswitch_58
        0x5f50bed8 -> :sswitch_4d
        0x5f50bed9 -> :sswitch_42
    .end sparse-switch

    :pswitch_data_e2
    .packed-switch 0x0
        :pswitch_81
        :pswitch_be
        :pswitch_81
        :pswitch_85
        :pswitch_81
        :pswitch_be
    .end packed-switch
.end method

.method public static Q(Lx5/g;Lcom/google/android/exoplayer2/Format;ZZ)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lx5/g;",
            "Lcom/google/android/exoplayer2/Format;",
            "ZZ)",
            "Ljava/util/List<",
            "Lx5/e;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lx5/i$b;
        }
    .end annotation

    iget-object v0, p1, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    if-nez v0, :cond_7

    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    :cond_7
    invoke-interface {p0, v0, p2, p3}, Lx5/g;->a(Ljava/lang/String;ZZ)Ljava/util/List;

    move-result-object v1

    sget-object v2, Lx5/i;->a:Ljava/util/regex/Pattern;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v1, Lcom/applovin/impl/sdk/nativeAd/d;

    invoke-direct {v1, p1}, Lcom/applovin/impl/sdk/nativeAd/d;-><init>(Ljava/lang/Object;)V

    new-instance v3, Lx5/h;

    invoke-direct {v3, v1}, Lx5/h;-><init>(Lx5/i$f;)V

    invoke-static {v2, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    const-string v1, "video/dolby-vision"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_55

    invoke-static {p1}, Lx5/i;->c(Lcom/google/android/exoplayer2/Format;)Landroid/util/Pair;

    move-result-object p1

    if-eqz p1, :cond_55

    iget-object p1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/16 v0, 0x10

    if-eq p1, v0, :cond_4c

    const/16 v0, 0x100

    if-ne p1, v0, :cond_3e

    goto :goto_4c

    :cond_3e
    const/16 v0, 0x200

    if-ne p1, v0, :cond_55

    const-string p1, "video/avc"

    invoke-interface {p0, p1, p2, p3}, Lx5/g;->a(Ljava/lang/String;ZZ)Ljava/util/List;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_55

    :cond_4c
    :goto_4c
    const-string p1, "video/hevc"

    invoke-interface {p0, p1, p2, p3}, Lx5/g;->a(Ljava/lang/String;ZZ)Ljava/util/List;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_55
    :goto_55
    invoke-static {v2}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static R(Lx5/e;Lcom/google/android/exoplayer2/Format;)I
    .registers 6

    iget v0, p1, Lcom/google/android/exoplayer2/Format;->m:I

    iget-object v1, p1, Lcom/google/android/exoplayer2/Format;->n:Ljava/util/List;

    const/4 v2, -0x1

    if-eq v0, v2, :cond_1e

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p0

    const/4 v0, 0x0

    const/4 v2, 0x0

    :goto_d
    if-ge v0, p0, :cond_1a

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    array-length v3, v3

    add-int/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    :cond_1a
    iget p0, p1, Lcom/google/android/exoplayer2/Format;->m:I

    add-int/2addr p0, v2

    return p0

    :cond_1e
    invoke-static {p0, p1}, Le7/e;->O(Lx5/e;Lcom/google/android/exoplayer2/Format;)I

    move-result p0

    return p0
.end method


# virtual methods
.method public final D()V
    .registers 2

    invoke-super {p0}, Lx5/f;->D()V

    const/4 v0, 0x0

    iput v0, p0, Le7/e;->Q0:I

    return-void
.end method

.method public final G(Lx5/e;)Z
    .registers 3

    iget-object v0, p0, Le7/e;->E0:Landroid/view/Surface;

    if-nez v0, :cond_d

    invoke-virtual {p0, p1}, Le7/e;->X(Lx5/e;)Z

    move-result p1

    if-eqz p1, :cond_b

    goto :goto_d

    :cond_b
    const/4 p1, 0x0

    return p1

    :cond_d
    :goto_d
    const/4 p1, 0x1

    return p1
.end method

.method public final I(La9/b;Lcom/google/android/exoplayer2/Format;)I
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lx5/i$b;
        }
    .end annotation

    iget-object v0, p2, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-static {v0}, Ld7/s;->l(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    :cond_a
    iget-object v0, p2, Lcom/google/android/exoplayer2/Format;->o:Lcom/google/android/exoplayer2/drm/DrmInitData;

    const/4 v2, 0x1

    if-eqz v0, :cond_11

    const/4 v0, 0x1

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    :goto_12
    invoke-static {p1, p2, v0, v1}, Le7/e;->Q(Lx5/g;Lcom/google/android/exoplayer2/Format;ZZ)Ljava/util/List;

    move-result-object v3

    if-eqz v0, :cond_22

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_22

    invoke-static {p1, p2, v1, v1}, Le7/e;->Q(Lx5/g;Lcom/google/android/exoplayer2/Format;ZZ)Ljava/util/List;

    move-result-object v3

    :cond_22
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_29

    return v2

    :cond_29
    iget-object v4, p2, Lcom/google/android/exoplayer2/Format;->E:Ljava/lang/Class;

    if-eqz v4, :cond_38

    const-class v5, Lh5/j;

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_36

    goto :goto_38

    :cond_36
    const/4 p1, 0x2

    return p1

    :cond_38
    :goto_38
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx5/e;

    invoke-virtual {v3, p2}, Lx5/e;->c(Lcom/google/android/exoplayer2/Format;)Z

    move-result v4

    invoke-virtual {v3, p2}, Lx5/e;->d(Lcom/google/android/exoplayer2/Format;)Z

    move-result v3

    if-eqz v3, :cond_4b

    const/16 v3, 0x10

    goto :goto_4d

    :cond_4b
    const/16 v3, 0x8

    :goto_4d
    if-eqz v4, :cond_6d

    invoke-static {p1, p2, v0, v2}, Le7/e;->Q(Lx5/g;Lcom/google/android/exoplayer2/Format;ZZ)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6d

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lx5/e;

    invoke-virtual {p1, p2}, Lx5/e;->c(Lcom/google/android/exoplayer2/Format;)Z

    move-result v0

    if-eqz v0, :cond_6d

    invoke-virtual {p1, p2}, Lx5/e;->d(Lcom/google/android/exoplayer2/Format;)Z

    move-result p1

    if-eqz p1, :cond_6d

    const/16 v1, 0x20

    :cond_6d
    if-eqz v4, :cond_71

    const/4 p1, 0x4

    goto :goto_72

    :cond_71
    const/4 p1, 0x3

    :goto_72
    or-int/2addr p1, v3

    or-int/2addr p1, v1

    return p1
.end method

.method public final M()V
    .registers 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Le7/e;->I0:Z

    sget v0, Ld7/j0;->a:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_18

    iget-boolean v0, p0, Le7/e;->a1:Z

    if-eqz v0, :cond_18

    iget-object v0, p0, Lx5/f;->z:Lx5/c;

    if-eqz v0, :cond_18

    new-instance v1, Le7/e$b;

    invoke-direct {v1, p0, v0}, Le7/e$b;-><init>(Le7/e;Lx5/c;)V

    iput-object v1, p0, Le7/e;->c1:Le7/e$b;

    :cond_18
    return-void
.end method

.method public P(Lx5/e;Lcom/google/android/exoplayer2/Format;[Lcom/google/android/exoplayer2/Format;)Le7/e$a;
    .registers 22

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    iget v3, v1, Lcom/google/android/exoplayer2/Format;->q:I

    iget-object v4, v1, Lcom/google/android/exoplayer2/Format;->x:Lcom/google/android/exoplayer2/video/ColorInfo;

    iget v5, v1, Lcom/google/android/exoplayer2/Format;->r:I

    invoke-static/range {p1 .. p2}, Le7/e;->R(Lx5/e;Lcom/google/android/exoplayer2/Format;)I

    move-result v6

    array-length v7, v2

    const/4 v8, -0x1

    const/4 v9, 0x1

    if-ne v7, v9, :cond_2d

    if-eq v6, v8, :cond_27

    invoke-static/range {p1 .. p2}, Le7/e;->O(Lx5/e;Lcom/google/android/exoplayer2/Format;)I

    move-result v0

    if-eq v0, v8, :cond_27

    int-to-float v1, v6

    const/high16 v2, 0x3fc00000    # 1.5f

    mul-float v1, v1, v2

    float-to-int v1, v1

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v6

    :cond_27
    new-instance v0, Le7/e$a;

    invoke-direct {v0, v3, v5, v6}, Le7/e$a;-><init>(III)V

    return-object v0

    :cond_2d
    array-length v7, v2

    const/4 v10, 0x0

    move v13, v5

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_32
    if-ge v11, v7, :cond_74

    aget-object v14, v2, v11

    if-eqz v4, :cond_48

    iget-object v15, v14, Lcom/google/android/exoplayer2/Format;->x:Lcom/google/android/exoplayer2/video/ColorInfo;

    if-nez v15, :cond_48

    invoke-virtual {v14}, Lcom/google/android/exoplayer2/Format;->a()Lcom/google/android/exoplayer2/Format$b;

    move-result-object v14

    iput-object v4, v14, Lcom/google/android/exoplayer2/Format$b;->w:Lcom/google/android/exoplayer2/video/ColorInfo;

    new-instance v15, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v15, v14}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    move-object v14, v15

    :cond_48
    invoke-virtual {v0, v1, v14}, Lx5/e;->b(Lcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/Format;)Lf5/h;

    move-result-object v15

    iget v9, v14, Lcom/google/android/exoplayer2/Format;->r:I

    iget v15, v15, Lf5/h;->d:I

    if-eqz v15, :cond_70

    iget v15, v14, Lcom/google/android/exoplayer2/Format;->q:I

    if-eq v15, v8, :cond_5c

    if-ne v9, v8, :cond_59

    goto :goto_5c

    :cond_59
    const/16 v17, 0x0

    goto :goto_5e

    :cond_5c
    :goto_5c
    const/16 v17, 0x1

    :goto_5e
    or-int v12, v12, v17

    invoke-static {v3, v15}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v13, v9}, Ljava/lang/Math;->max(II)I

    move-result v13

    invoke-static {v0, v14}, Le7/e;->R(Lx5/e;Lcom/google/android/exoplayer2/Format;)I

    move-result v9

    invoke-static {v6, v9}, Ljava/lang/Math;->max(II)I

    move-result v6

    :cond_70
    add-int/lit8 v11, v11, 0x1

    const/4 v9, 0x1

    goto :goto_32

    :cond_74
    if-eqz v12, :cond_16a

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Resolutions unknown. Codec max resolution: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "x"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v7, "MediaCodecVideoRenderer"

    invoke-static {v7, v2}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    iget v2, v1, Lcom/google/android/exoplayer2/Format;->q:I

    if-le v5, v2, :cond_97

    const/4 v9, 0x1

    goto :goto_98

    :cond_97
    const/4 v9, 0x0

    :goto_98
    if-eqz v9, :cond_9c

    move v8, v5

    goto :goto_9d

    :cond_9c
    move v8, v2

    :goto_9d
    if-eqz v9, :cond_a0

    move v5, v2

    :cond_a0
    int-to-float v2, v5

    int-to-float v11, v8

    div-float/2addr v2, v11

    :goto_a3
    const/16 v12, 0x9

    if-ge v10, v12, :cond_12f

    sget-object v12, Le7/e;->e1:[I

    aget v12, v12, v10

    int-to-float v14, v12

    mul-float v14, v14, v2

    float-to-int v14, v14

    if-le v12, v8, :cond_12f

    if-gt v14, v5, :cond_b5

    goto/16 :goto_12f

    :cond_b5
    sget v15, Ld7/j0;->a:I

    const/16 v11, 0x15

    if-lt v15, v11, :cond_fd

    if-eqz v9, :cond_bf

    move v11, v14

    goto :goto_c0

    :cond_bf
    move v11, v12

    :goto_c0
    if-eqz v9, :cond_c3

    goto :goto_c4

    :cond_c3
    move v12, v14

    :goto_c4
    iget-object v14, v0, Lx5/e;->d:Landroid/media/MediaCodecInfo$CodecCapabilities;

    if-nez v14, :cond_cc

    :goto_c8
    move/from16 v16, v2

    const/4 v11, 0x0

    goto :goto_ef

    :cond_cc
    invoke-virtual {v14}, Landroid/media/MediaCodecInfo$CodecCapabilities;->getVideoCapabilities()Landroid/media/MediaCodecInfo$VideoCapabilities;

    move-result-object v14

    if-nez v14, :cond_d3

    goto :goto_c8

    :cond_d3
    invoke-virtual {v14}, Landroid/media/MediaCodecInfo$VideoCapabilities;->getWidthAlignment()I

    move-result v15

    invoke-virtual {v14}, Landroid/media/MediaCodecInfo$VideoCapabilities;->getHeightAlignment()I

    move-result v14

    move/from16 v16, v2

    new-instance v2, Landroid/graphics/Point;

    invoke-static {v11, v15}, Ld7/j0;->g(II)I

    move-result v11

    mul-int v11, v11, v15

    invoke-static {v12, v14}, Ld7/j0;->g(II)I

    move-result v12

    mul-int v12, v12, v14

    invoke-direct {v2, v11, v12}, Landroid/graphics/Point;-><init>(II)V

    move-object v11, v2

    :goto_ef
    iget v2, v1, Lcom/google/android/exoplayer2/Format;->s:F

    iget v12, v11, Landroid/graphics/Point;->x:I

    iget v14, v11, Landroid/graphics/Point;->y:I

    float-to-double v1, v2

    invoke-virtual {v0, v12, v14, v1, v2}, Lx5/e;->e(IID)Z

    move-result v1

    if-eqz v1, :cond_127

    goto :goto_130

    :cond_fd
    move/from16 v16, v2

    const/16 v1, 0x10

    :try_start_101
    invoke-static {v12, v1}, Ld7/j0;->g(II)I

    move-result v2

    mul-int/lit8 v2, v2, 0x10

    invoke-static {v14, v1}, Ld7/j0;->g(II)I

    move-result v11

    mul-int/lit8 v11, v11, 0x10

    mul-int v1, v2, v11

    invoke-static {}, Lx5/i;->h()I

    move-result v12

    if-gt v1, v12, :cond_127

    new-instance v1, Landroid/graphics/Point;

    if-eqz v9, :cond_11b

    move v5, v11

    goto :goto_11c

    :cond_11b
    move v5, v2

    :goto_11c
    if-eqz v9, :cond_11f

    goto :goto_120

    :cond_11f
    move v2, v11

    :goto_120
    invoke-direct {v1, v5, v2}, Landroid/graphics/Point;-><init>(II)V
    :try_end_123
    .catch Lx5/i$b; {:try_start_101 .. :try_end_123} :catch_125

    move-object v11, v1

    goto :goto_130

    :catch_125
    nop

    goto :goto_12f

    :cond_127
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v1, p2

    move/from16 v2, v16

    goto/16 :goto_a3

    :cond_12f
    :goto_12f
    const/4 v11, 0x0

    :goto_130
    if-eqz v11, :cond_16a

    iget v1, v11, Landroid/graphics/Point;->x:I

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v3

    iget v1, v11, Landroid/graphics/Point;->y:I

    invoke-static {v13, v1}, Ljava/lang/Math;->max(II)I

    move-result v13

    invoke-virtual/range {p2 .. p2}, Lcom/google/android/exoplayer2/Format;->a()Lcom/google/android/exoplayer2/Format$b;

    move-result-object v1

    iput v3, v1, Lcom/google/android/exoplayer2/Format$b;->p:I

    iput v13, v1, Lcom/google/android/exoplayer2/Format$b;->q:I

    new-instance v2, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v2, v1}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    invoke-static {v0, v2}, Le7/e;->O(Lx5/e;Lcom/google/android/exoplayer2/Format;)I

    move-result v0

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Codec max resolution adjusted to: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    :cond_16a
    new-instance v0, Le7/e$a;

    invoke-direct {v0, v3, v13, v6}, Le7/e$a;-><init>(III)V

    return-object v0
.end method

.method public final S()V
    .registers 9

    iget v0, p0, Le7/e;->O0:I

    if-lez v0, :cond_21

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Le7/e;->N0:J

    sub-long v2, v0, v2

    iget v4, p0, Le7/e;->O0:I

    iget-object v5, p0, Le7/e;->x0:Le7/p;

    iget-object v6, v5, Le7/p;->a:Landroid/os/Handler;

    if-eqz v6, :cond_1c

    new-instance v7, Le7/k;

    invoke-direct {v7, v4, v2, v3, v5}, Le7/k;-><init>(IJLe7/p;)V

    invoke-virtual {v6, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1c
    const/4 v2, 0x0

    iput v2, p0, Le7/e;->O0:I

    iput-wide v0, p0, Le7/e;->N0:J

    :cond_21
    return-void
.end method

.method public final T()V
    .registers 8

    const/4 v0, 0x1

    iput-boolean v0, p0, Le7/e;->K0:Z

    iget-boolean v1, p0, Le7/e;->I0:Z

    if-nez v1, :cond_1f

    iput-boolean v0, p0, Le7/e;->I0:Z

    iget-object v1, p0, Le7/e;->E0:Landroid/view/Surface;

    iget-object v2, p0, Le7/e;->x0:Le7/p;

    iget-object v3, v2, Le7/p;->a:Landroid/os/Handler;

    if-eqz v3, :cond_1d

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    new-instance v6, Le7/l;

    invoke-direct {v6, v2, v1, v4, v5}, Le7/l;-><init>(Le7/p;Ljava/lang/Object;J)V

    invoke-virtual {v3, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1d
    iput-boolean v0, p0, Le7/e;->G0:Z

    :cond_1f
    return-void
.end method

.method public final U()V
    .registers 6

    iget v0, p0, Le7/e;->V0:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_9

    iget v2, p0, Le7/e;->W0:I

    if-eq v2, v1, :cond_41

    :cond_9
    iget-object v1, p0, Le7/e;->Z0:Le7/q;

    if-eqz v1, :cond_25

    iget v2, v1, Le7/q;->a:I

    if-ne v2, v0, :cond_25

    iget v2, v1, Le7/q;->b:I

    iget v3, p0, Le7/e;->W0:I

    if-ne v2, v3, :cond_25

    iget v2, v1, Le7/q;->c:I

    iget v3, p0, Le7/e;->X0:I

    if-ne v2, v3, :cond_25

    iget v1, v1, Le7/q;->d:F

    iget v2, p0, Le7/e;->Y0:F

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_41

    :cond_25
    new-instance v1, Le7/q;

    iget v2, p0, Le7/e;->W0:I

    iget v3, p0, Le7/e;->X0:I

    iget v4, p0, Le7/e;->Y0:F

    invoke-direct {v1, v0, v4, v2, v3}, Le7/q;-><init>(IFII)V

    iput-object v1, p0, Le7/e;->Z0:Le7/q;

    iget-object v0, p0, Le7/e;->x0:Le7/p;

    iget-object v2, v0, Le7/p;->a:Landroid/os/Handler;

    if-eqz v2, :cond_41

    new-instance v3, Lcom/applovin/adview/a;

    const/4 v4, 0x4

    invoke-direct {v3, v4, v0, v1}, Lcom/applovin/adview/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_41
    return-void
.end method

.method public final V(Lx5/c;I)V
    .registers 5

    invoke-virtual {p0}, Le7/e;->U()V

    const-string v0, "releaseOutputBuffer"

    invoke-static {v0}, La4/c;->c(Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Lx5/c;->l(IZ)V

    invoke-static {}, La4/c;->h()V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    const-wide/16 v0, 0x3e8

    mul-long p1, p1, v0

    iput-wide p1, p0, Le7/e;->S0:J

    iget-object p1, p0, Lx5/f;->q0:Lf5/e;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p1, 0x0

    iput p1, p0, Le7/e;->P0:I

    invoke-virtual {p0}, Le7/e;->T()V

    return-void
.end method

.method public W(Lx5/c;IJJ)V
    .registers 7

    invoke-virtual {p0}, Le7/e;->U()V

    const-string p3, "releaseOutputBuffer"

    invoke-static {p3}, La4/c;->c(Ljava/lang/String;)V

    invoke-interface {p1, p2, p5, p6}, Lx5/c;->i(IJ)V

    invoke-static {}, La4/c;->h()V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    const-wide/16 p3, 0x3e8

    mul-long p1, p1, p3

    iput-wide p1, p0, Le7/e;->S0:J

    iget-object p1, p0, Lx5/f;->q0:Lf5/e;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p1, 0x0

    iput p1, p0, Le7/e;->P0:I

    invoke-virtual {p0}, Le7/e;->T()V

    return-void
.end method

.method public final X(Lx5/e;)Z
    .registers 4

    sget v0, Ld7/j0;->a:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_20

    iget-boolean v0, p0, Le7/e;->a1:Z

    if-nez v0, :cond_20

    iget-object v0, p1, Lx5/e;->a:Ljava/lang/String;

    invoke-static {v0}, Le7/e;->N(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_20

    iget-boolean p1, p1, Lx5/e;->f:Z

    if-eqz p1, :cond_1e

    iget-object p1, p0, Le7/e;->v0:Landroid/content/Context;

    invoke-static {p1}, Lcom/google/android/exoplayer2/video/DummySurface;->c(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_20

    :cond_1e
    const/4 p1, 0x1

    return p1

    :cond_20
    const/4 p1, 0x0

    return p1
.end method

.method public final Y(Lx5/c;I)V
    .registers 4

    const-string v0, "skipVideoBuffer"

    invoke-static {v0}, La4/c;->c(Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-interface {p1, p2, v0}, Lx5/c;->l(IZ)V

    invoke-static {}, La4/c;->h()V

    iget-object p1, p0, Lx5/f;->q0:Lf5/e;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final Z(I)V
    .registers 4

    iget-object v0, p0, Lx5/f;->q0:Lf5/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v1, p0, Le7/e;->O0:I

    add-int/2addr v1, p1

    iput v1, p0, Le7/e;->O0:I

    iget v1, p0, Le7/e;->P0:I

    add-int/2addr v1, p1

    iput v1, p0, Le7/e;->P0:I

    iget p1, v0, Lf5/e;->a:I

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, v0, Lf5/e;->a:I

    iget p1, p0, Le7/e;->z0:I

    if-lez p1, :cond_22

    iget v0, p0, Le7/e;->O0:I

    if-lt v0, p1, :cond_22

    invoke-virtual {p0}, Le7/e;->S()V

    :cond_22
    return-void
.end method

.method public final a0(J)V
    .registers 5

    iget-object v0, p0, Lx5/f;->q0:Lf5/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-wide v0, p0, Le7/e;->T0:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Le7/e;->T0:J

    iget p1, p0, Le7/e;->U0:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Le7/e;->U0:I

    return-void
.end method

.method public final b(Lx5/e;Lcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/Format;)Lf5/h;
    .registers 12

    invoke-virtual {p1, p2, p3}, Lx5/e;->b(Lcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/Format;)Lf5/h;

    move-result-object v0

    iget v1, v0, Lf5/h;->e:I

    iget v2, p3, Lcom/google/android/exoplayer2/Format;->q:I

    iget-object v3, p0, Le7/e;->B0:Le7/e$a;

    iget v4, v3, Le7/e$a;->a:I

    if-gt v2, v4, :cond_14

    iget v2, p3, Lcom/google/android/exoplayer2/Format;->r:I

    iget v3, v3, Le7/e$a;->b:I

    if-le v2, v3, :cond_16

    :cond_14
    or-int/lit16 v1, v1, 0x100

    :cond_16
    invoke-static {p1, p3}, Le7/e;->R(Lx5/e;Lcom/google/android/exoplayer2/Format;)I

    move-result v2

    iget-object v3, p0, Le7/e;->B0:Le7/e$a;

    iget v3, v3, Le7/e$a;->c:I

    if-le v2, v3, :cond_22

    or-int/lit8 v1, v1, 0x40

    :cond_22
    move v7, v1

    new-instance v2, Lf5/h;

    iget-object v3, p1, Lx5/e;->a:Ljava/lang/String;

    if-eqz v7, :cond_2e

    const/4 p1, 0x0

    const/4 v6, 0x0

    :goto_2b
    move-object v4, p2

    move-object v5, p3

    goto :goto_32

    :cond_2e
    iget p1, v0, Lf5/h;->d:I

    move v6, p1

    goto :goto_2b

    :goto_32
    invoke-direct/range {v2 .. v7}, Lf5/h;-><init>(Ljava/lang/String;Lcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/Format;II)V

    return-object v2
.end method

.method public final c(Ljava/lang/IllegalStateException;Lx5/e;)Lx5/d;
    .registers 5

    new-instance v0, Le7/d;

    iget-object v1, p0, Le7/e;->E0:Landroid/view/Surface;

    invoke-direct {v0, p1, p2}, Lx5/d;-><init>(Ljava/lang/IllegalStateException;Lx5/e;)V

    invoke-static {v1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    if-eqz v1, :cond_f

    invoke-virtual {v1}, Landroid/view/Surface;->isValid()Z

    :cond_f
    return-object v0
.end method

.method public final getName()Ljava/lang/String;
    .registers 2

    const-string v0, "MediaCodecVideoRenderer"

    return-object v0
.end method

.method public final handleMessage(ILjava/lang/Object;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    const/4 v0, 0x1

    if-eq p1, v0, :cond_3a

    const/4 v0, 0x4

    if-eq p1, v0, :cond_2a

    const/4 v0, 0x6

    if-eq p1, v0, :cond_25

    const/16 v0, 0x66

    if-eq p1, v0, :cond_11

    invoke-super {p0, p1, p2}, Lcom/google/android/exoplayer2/a;->handleMessage(ILjava/lang/Object;)V

    return-void

    :cond_11
    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget p2, p0, Le7/e;->b1:I

    if-eq p2, p1, :cond_107

    iput p1, p0, Le7/e;->b1:I

    iget-boolean p1, p0, Le7/e;->a1:Z

    if-eqz p1, :cond_107

    invoke-virtual {p0}, Lx5/f;->B()V

    return-void

    :cond_25
    check-cast p2, Le7/h;

    iput-object p2, p0, Le7/e;->d1:Le7/h;

    return-void

    :cond_2a
    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Le7/e;->H0:I

    iget-object p2, p0, Lx5/f;->z:Lx5/c;

    if-eqz p2, :cond_107

    invoke-interface {p2, p1}, Lx5/c;->b(I)V

    return-void

    :cond_3a
    instance-of p1, p2, Landroid/view/Surface;

    const/4 v1, 0x0

    if-eqz p1, :cond_42

    check-cast p2, Landroid/view/Surface;

    goto :goto_43

    :cond_42
    move-object p2, v1

    :goto_43
    if-nez p2, :cond_5f

    iget-object p1, p0, Le7/e;->F0:Lcom/google/android/exoplayer2/video/DummySurface;

    if-eqz p1, :cond_4b

    move-object p2, p1

    goto :goto_5f

    :cond_4b
    iget-object p1, p0, Lx5/f;->G:Lx5/e;

    if-eqz p1, :cond_5f

    invoke-virtual {p0, p1}, Le7/e;->X(Lx5/e;)Z

    move-result v2

    if-eqz v2, :cond_5f

    iget-object p2, p0, Le7/e;->v0:Landroid/content/Context;

    iget-boolean p1, p1, Lx5/e;->f:Z

    invoke-static {p2, p1}, Lcom/google/android/exoplayer2/video/DummySurface;->e(Landroid/content/Context;Z)Lcom/google/android/exoplayer2/video/DummySurface;

    move-result-object p2

    iput-object p2, p0, Le7/e;->F0:Lcom/google/android/exoplayer2/video/DummySurface;

    :cond_5f
    :goto_5f
    iget-object p1, p0, Le7/e;->E0:Landroid/view/Surface;

    iget-object v2, p0, Le7/e;->x0:Le7/p;

    if-eq p1, p2, :cond_da

    iput-object p2, p0, Le7/e;->E0:Landroid/view/Surface;

    iget-object p1, p0, Le7/e;->w0:Le7/i;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v3, p2, Lcom/google/android/exoplayer2/video/DummySurface;

    if-eqz v3, :cond_72

    move-object v3, v1

    goto :goto_73

    :cond_72
    move-object v3, p2

    :goto_73
    iget-object v4, p1, Le7/i;->e:Landroid/view/Surface;

    if-ne v4, v3, :cond_78

    goto :goto_80

    :cond_78
    invoke-virtual {p1}, Le7/i;->a()V

    iput-object v3, p1, Le7/i;->e:Landroid/view/Surface;

    invoke-virtual {p1, v0}, Le7/i;->c(Z)V

    :goto_80
    const/4 p1, 0x0

    iput-boolean p1, p0, Le7/e;->G0:Z

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/a;->getState()I

    move-result p1

    iget-object v0, p0, Lx5/f;->z:Lx5/c;

    if-eqz v0, :cond_a1

    sget v3, Ld7/j0;->a:I

    const/16 v4, 0x17

    if-lt v3, v4, :cond_9b

    if-eqz p2, :cond_9b

    iget-boolean v3, p0, Le7/e;->C0:Z

    if-nez v3, :cond_9b

    invoke-interface {v0, p2}, Lx5/c;->d(Landroid/view/Surface;)V

    goto :goto_a1

    :cond_9b
    invoke-virtual {p0}, Lx5/f;->B()V

    invoke-virtual {p0}, Lx5/f;->q()V

    :cond_a1
    :goto_a1
    if-eqz p2, :cond_d4

    iget-object v0, p0, Le7/e;->F0:Lcom/google/android/exoplayer2/video/DummySurface;

    if-eq p2, v0, :cond_d4

    iget-object p2, p0, Le7/e;->Z0:Le7/q;

    if-eqz p2, :cond_b8

    iget-object v0, v2, Le7/p;->a:Landroid/os/Handler;

    if-eqz v0, :cond_b8

    new-instance v1, Lcom/applovin/adview/a;

    const/4 v3, 0x4

    invoke-direct {v1, v3, v2, p2}, Lcom/applovin/adview/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_b8
    invoke-virtual {p0}, Le7/e;->M()V

    const/4 p2, 0x2

    if-ne p1, p2, :cond_107

    const-wide/16 p1, 0x0

    iget-wide v0, p0, Le7/e;->y0:J

    cmp-long v2, v0, p1

    if-lez v2, :cond_cc

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    add-long/2addr p1, v0

    goto :goto_d1

    :cond_cc
    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    :goto_d1
    iput-wide p1, p0, Le7/e;->M0:J

    return-void

    :cond_d4
    iput-object v1, p0, Le7/e;->Z0:Le7/q;

    invoke-virtual {p0}, Le7/e;->M()V

    return-void

    :cond_da
    if-eqz p2, :cond_107

    iget-object p1, p0, Le7/e;->F0:Lcom/google/android/exoplayer2/video/DummySurface;

    if-eq p2, p1, :cond_107

    iget-object p1, p0, Le7/e;->Z0:Le7/q;

    if-eqz p1, :cond_f1

    iget-object p2, v2, Le7/p;->a:Landroid/os/Handler;

    if-eqz p2, :cond_f1

    new-instance v0, Lcom/applovin/adview/a;

    const/4 v1, 0x4

    invoke-direct {v0, v1, v2, p1}, Lcom/applovin/adview/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_f1
    iget-boolean p1, p0, Le7/e;->G0:Z

    if-eqz p1, :cond_107

    iget-object p1, p0, Le7/e;->E0:Landroid/view/Surface;

    iget-object p2, v2, Le7/p;->a:Landroid/os/Handler;

    if-eqz p2, :cond_107

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    new-instance v3, Le7/l;

    invoke-direct {v3, v2, p1, v0, v1}, Le7/l;-><init>(Le7/p;Ljava/lang/Object;J)V

    invoke-virtual {p2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_107
    return-void
.end method

.method public final isReady()Z
    .registers 10

    invoke-super {p0}, Lx5/f;->isReady()Z

    move-result v0

    const/4 v1, 0x1

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v0, :cond_23

    iget-boolean v0, p0, Le7/e;->I0:Z

    if-nez v0, :cond_20

    iget-object v0, p0, Le7/e;->F0:Lcom/google/android/exoplayer2/video/DummySurface;

    if-eqz v0, :cond_18

    iget-object v4, p0, Le7/e;->E0:Landroid/view/Surface;

    if-eq v4, v0, :cond_20

    :cond_18
    iget-object v0, p0, Lx5/f;->z:Lx5/c;

    if-eqz v0, :cond_20

    iget-boolean v0, p0, Le7/e;->a1:Z

    if-eqz v0, :cond_23

    :cond_20
    iput-wide v2, p0, Le7/e;->M0:J

    return v1

    :cond_23
    iget-wide v4, p0, Le7/e;->M0:J

    const/4 v0, 0x0

    cmp-long v6, v4, v2

    if-nez v6, :cond_2b

    return v0

    :cond_2b
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-wide v6, p0, Le7/e;->M0:J

    cmp-long v8, v4, v6

    if-gez v8, :cond_36

    return v1

    :cond_36
    iput-wide v2, p0, Le7/e;->M0:J

    return v0
.end method

.method public final j()Z
    .registers 3

    iget-boolean v0, p0, Le7/e;->a1:Z

    if-eqz v0, :cond_c

    sget v0, Ld7/j0;->a:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public final k(F[Lcom/google/android/exoplayer2/Format;)F
    .registers 9

    array-length v0, p2

    const/high16 v1, -0x40800000    # -1.0f

    const/4 v2, 0x0

    const/high16 v3, -0x40800000    # -1.0f

    :goto_6
    if-ge v2, v0, :cond_17

    aget-object v4, p2, v2

    iget v4, v4, Lcom/google/android/exoplayer2/Format;->s:F

    cmpl-float v5, v4, v1

    if-eqz v5, :cond_14

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    :cond_14
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_17
    cmpl-float p2, v3, v1

    if-nez p2, :cond_1c

    return v1

    :cond_1c
    mul-float v3, v3, p1

    return v3
.end method

.method public final l(Lx5/g;Lcom/google/android/exoplayer2/Format;Z)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lx5/g;",
            "Lcom/google/android/exoplayer2/Format;",
            "Z)",
            "Ljava/util/List<",
            "Lx5/e;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lx5/i$b;
        }
    .end annotation

    iget-boolean v0, p0, Le7/e;->a1:Z

    invoke-static {p1, p2, p3, v0}, Le7/e;->Q(Lx5/g;Lcom/google/android/exoplayer2/Format;ZZ)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final n(Lx5/e;Lcom/google/android/exoplayer2/Format;Landroid/media/MediaCrypto;F)Lx5/c$a;
    .registers 13
    .annotation build Landroid/annotation/TargetApi;
        value = 0x11
    .end annotation

    iget-object v0, p0, Le7/e;->F0:Lcom/google/android/exoplayer2/video/DummySurface;

    if-eqz v0, :cond_10

    iget-boolean v1, v0, Lcom/google/android/exoplayer2/video/DummySurface;->a:Z

    iget-boolean v2, p1, Lx5/e;->f:Z

    if-eq v1, v2, :cond_10

    invoke-virtual {v0}, Lcom/google/android/exoplayer2/video/DummySurface;->release()V

    const/4 v0, 0x0

    iput-object v0, p0, Le7/e;->F0:Lcom/google/android/exoplayer2/video/DummySurface;

    :cond_10
    iget-object v0, p1, Lx5/e;->c:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/a;->getStreamFormats()[Lcom/google/android/exoplayer2/Format;

    move-result-object v1

    invoke-virtual {p0, p1, p2, v1}, Le7/e;->P(Lx5/e;Lcom/google/android/exoplayer2/Format;[Lcom/google/android/exoplayer2/Format;)Le7/e$a;

    move-result-object v1

    iput-object v1, p0, Le7/e;->B0:Le7/e$a;

    iget-boolean v2, p0, Le7/e;->a1:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_24

    iget v2, p0, Le7/e;->b1:I

    goto :goto_25

    :cond_24
    const/4 v2, 0x0

    :goto_25
    new-instance v4, Landroid/media/MediaFormat;

    invoke-direct {v4}, Landroid/media/MediaFormat;-><init>()V

    const-string v5, "mime"

    invoke-virtual {v4, v5, v0}, Landroid/media/MediaFormat;->setString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "width"

    iget v5, p2, Lcom/google/android/exoplayer2/Format;->q:I

    invoke-virtual {v4, v0, v5}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v0, "height"

    iget v5, p2, Lcom/google/android/exoplayer2/Format;->r:I

    invoke-virtual {v4, v0, v5}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    iget-object v0, p2, Lcom/google/android/exoplayer2/Format;->n:Ljava/util/List;

    invoke-static {v4, v0}, Lcd/q0;->h(Landroid/media/MediaFormat;Ljava/util/List;)V

    iget v0, p2, Lcom/google/android/exoplayer2/Format;->s:F

    const/high16 v5, -0x40800000    # -1.0f

    cmpl-float v6, v0, v5

    if-eqz v6, :cond_4f

    const-string v6, "frame-rate"

    invoke-virtual {v4, v6, v0}, Landroid/media/MediaFormat;->setFloat(Ljava/lang/String;F)V

    :cond_4f
    const-string v0, "rotation-degrees"

    iget v6, p2, Lcom/google/android/exoplayer2/Format;->t:I

    invoke-static {v4, v0, v6}, Lcd/q0;->g(Landroid/media/MediaFormat;Ljava/lang/String;I)V

    iget-object v0, p2, Lcom/google/android/exoplayer2/Format;->x:Lcom/google/android/exoplayer2/video/ColorInfo;

    if-eqz v0, :cond_7c

    const-string v6, "color-transfer"

    iget v7, v0, Lcom/google/android/exoplayer2/video/ColorInfo;->c:I

    invoke-static {v4, v6, v7}, Lcd/q0;->g(Landroid/media/MediaFormat;Ljava/lang/String;I)V

    const-string v6, "color-standard"

    iget v7, v0, Lcom/google/android/exoplayer2/video/ColorInfo;->a:I

    invoke-static {v4, v6, v7}, Lcd/q0;->g(Landroid/media/MediaFormat;Ljava/lang/String;I)V

    const-string v6, "color-range"

    iget v7, v0, Lcom/google/android/exoplayer2/video/ColorInfo;->b:I

    invoke-static {v4, v6, v7}, Lcd/q0;->g(Landroid/media/MediaFormat;Ljava/lang/String;I)V

    iget-object v0, v0, Lcom/google/android/exoplayer2/video/ColorInfo;->d:[B

    if-eqz v0, :cond_7c

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    const-string v6, "hdr-static-info"

    invoke-virtual {v4, v6, v0}, Landroid/media/MediaFormat;->setByteBuffer(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    :cond_7c
    const-string v0, "video/dolby-vision"

    iget-object v6, p2, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_99

    invoke-static {p2}, Lx5/i;->c(Lcom/google/android/exoplayer2/Format;)Landroid/util/Pair;

    move-result-object p2

    if-eqz p2, :cond_99

    iget-object p2, p2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    const-string v0, "profile"

    invoke-static {v4, v0, p2}, Lcd/q0;->g(Landroid/media/MediaFormat;Ljava/lang/String;I)V

    :cond_99
    const-string p2, "max-width"

    iget v0, v1, Le7/e$a;->a:I

    invoke-virtual {v4, p2, v0}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string p2, "max-height"

    iget v0, v1, Le7/e$a;->b:I

    invoke-virtual {v4, p2, v0}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string p2, "max-input-size"

    iget v0, v1, Le7/e$a;->c:I

    invoke-static {v4, p2, v0}, Lcd/q0;->g(Landroid/media/MediaFormat;Ljava/lang/String;I)V

    sget p2, Ld7/j0;->a:I

    const/16 v0, 0x17

    if-lt p2, v0, :cond_c2

    const-string p2, "priority"

    invoke-virtual {v4, p2, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    cmpl-float p2, p4, v5

    if-eqz p2, :cond_c2

    const-string p2, "operating-rate"

    invoke-virtual {v4, p2, p4}, Landroid/media/MediaFormat;->setFloat(Ljava/lang/String;F)V

    :cond_c2
    iget-boolean p2, p0, Le7/e;->A0:Z

    const/4 p4, 0x1

    if-eqz p2, :cond_d1

    const-string p2, "no-post-process"

    invoke-virtual {v4, p2, p4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string p2, "auto-frc"

    invoke-virtual {v4, p2, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    :cond_d1
    if-eqz v2, :cond_dd

    const-string p2, "tunneled-playback"

    invoke-virtual {v4, p2, p4}, Landroid/media/MediaFormat;->setFeatureEnabled(Ljava/lang/String;Z)V

    const-string p2, "audio-session-id"

    invoke-virtual {v4, p2, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    :cond_dd
    iget-object p2, p0, Le7/e;->E0:Landroid/view/Surface;

    if-nez p2, :cond_100

    invoke-virtual {p0, p1}, Le7/e;->X(Lx5/e;)Z

    move-result p2

    if-eqz p2, :cond_fa

    iget-object p2, p0, Le7/e;->F0:Lcom/google/android/exoplayer2/video/DummySurface;

    if-nez p2, :cond_f5

    iget-object p2, p0, Le7/e;->v0:Landroid/content/Context;

    iget-boolean p4, p1, Lx5/e;->f:Z

    invoke-static {p2, p4}, Lcom/google/android/exoplayer2/video/DummySurface;->e(Landroid/content/Context;Z)Lcom/google/android/exoplayer2/video/DummySurface;

    move-result-object p2

    iput-object p2, p0, Le7/e;->F0:Lcom/google/android/exoplayer2/video/DummySurface;

    :cond_f5
    iget-object p2, p0, Le7/e;->F0:Lcom/google/android/exoplayer2/video/DummySurface;

    iput-object p2, p0, Le7/e;->E0:Landroid/view/Surface;

    goto :goto_100

    :cond_fa
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    :cond_100
    :goto_100
    new-instance p2, Lx5/c$a;

    iget-object p4, p0, Le7/e;->E0:Landroid/view/Surface;

    invoke-direct {p2, p1, v4, p4, p3}, Lx5/c$a;-><init>(Lx5/e;Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;)V

    return-object p2
.end method

.method public final o(Lf5/g;)V
    .registers 9
    .annotation build Landroid/annotation/TargetApi;
        value = 0x1d
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iget-boolean v0, p0, Le7/e;->D0:Z

    if-nez v0, :cond_5

    goto :goto_54

    :cond_5
    iget-object p1, p1, Lf5/g;->f:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    move-result v0

    const/4 v1, 0x7

    if-lt v0, v1, :cond_54

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/16 v6, -0x4b

    if-ne v0, v6, :cond_54

    const/16 v0, 0x3c

    if-ne v1, v0, :cond_54

    const/4 v0, 0x1

    if-ne v2, v0, :cond_54

    const/4 v0, 0x4

    if-ne v3, v0, :cond_54

    if-nez v4, :cond_54

    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    move-result v0

    new-array v0, v0, [B

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object p1, p0, Lx5/f;->z:Lx5/c;

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "hdr10-plus-info"

    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    invoke-interface {p1, v1}, Lx5/c;->g(Landroid/os/Bundle;)V

    :cond_54
    :goto_54
    return-void
.end method

.method public final onDisabled()V
    .registers 6

    iget-object v0, p0, Le7/e;->x0:Le7/p;

    const/4 v1, 0x0

    iput-object v1, p0, Le7/e;->Z0:Le7/q;

    invoke-virtual {p0}, Le7/e;->M()V

    const/4 v2, 0x0

    iput-boolean v2, p0, Le7/e;->G0:Z

    iget-object v2, p0, Le7/e;->w0:Le7/i;

    iget-object v3, v2, Le7/i;->b:Le7/i$a;

    if-eqz v3, :cond_1f

    invoke-interface {v3}, Le7/i$a;->a()V

    iget-object v2, v2, Le7/i;->c:Le7/i$d;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, v2, Le7/i$d;->b:Landroid/os/Handler;

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_1f
    iput-object v1, p0, Le7/e;->c1:Le7/e$b;

    :try_start_21
    invoke-super {p0}, Lx5/f;->onDisabled()V
    :try_end_24
    .catchall {:try_start_21 .. :try_end_24} :catchall_39

    iget-object v1, p0, Lx5/f;->q0:Lf5/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    monitor-enter v1

    monitor-exit v1

    iget-object v2, v0, Le7/p;->a:Landroid/os/Handler;

    if-eqz v2, :cond_38

    new-instance v3, Lcb/e;

    const/4 v4, 0x3

    invoke-direct {v3, v4, v0, v1}, Lcb/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_38
    return-void

    :catchall_39
    move-exception v1

    iget-object v2, p0, Lx5/f;->q0:Lf5/e;

    invoke-virtual {v0, v2}, Le7/p;->a(Lf5/e;)V

    throw v1
.end method

.method public final onEnabled(ZZ)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    invoke-super {p0, p1, p2}, Lx5/f;->onEnabled(ZZ)V

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/a;->getConfiguration()Lc5/l1;

    move-result-object p1

    iget-boolean p1, p1, Lc5/l1;->a:Z

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_14

    iget v2, p0, Le7/e;->b1:I

    if-eqz v2, :cond_12

    goto :goto_14

    :cond_12
    const/4 v2, 0x0

    goto :goto_15

    :cond_14
    :goto_14
    const/4 v2, 0x1

    :goto_15
    invoke-static {v2}, Ld7/a;->d(Z)V

    iget-boolean v2, p0, Le7/e;->a1:Z

    if-eq v2, p1, :cond_21

    iput-boolean p1, p0, Le7/e;->a1:Z

    invoke-virtual {p0}, Lx5/f;->B()V

    :cond_21
    iget-object p1, p0, Lx5/f;->q0:Lf5/e;

    iget-object v2, p0, Le7/e;->x0:Le7/p;

    iget-object v3, v2, Le7/p;->a:Landroid/os/Handler;

    if-eqz v3, :cond_32

    new-instance v4, Lcom/applovin/impl/mediation/ads/f;

    const/4 v5, 0x1

    invoke-direct {v4, v5, v2, p1}, Lcom/applovin/impl/mediation/ads/f;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_32
    iget-object p1, p0, Le7/e;->w0:Le7/i;

    iget-object v2, p1, Le7/i;->b:Le7/i$a;

    if-eqz v2, :cond_4b

    iget-object v3, p1, Le7/i;->c:Le7/i$d;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, v3, Le7/i$d;->b:Landroid/os/Handler;

    invoke-virtual {v3, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    new-instance v0, Lc5/d0;

    const/4 v3, 0x4

    invoke-direct {v0, p1, v3}, Lc5/d0;-><init>(Ljava/lang/Object;I)V

    invoke-interface {v2, v0}, Le7/i$a;->b(Lc5/d0;)V

    :cond_4b
    iput-boolean p2, p0, Le7/e;->J0:Z

    iput-boolean v1, p0, Le7/e;->K0:Z

    return-void
.end method

.method public final onPositionReset(JZ)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    invoke-super {p0, p1, p2, p3}, Lx5/f;->onPositionReset(JZ)V

    invoke-virtual {p0}, Le7/e;->M()V

    iget-object p1, p0, Le7/e;->w0:Le7/i;

    const-wide/16 v0, 0x0

    iput-wide v0, p1, Le7/i;->l:J

    const-wide/16 v2, -0x1

    iput-wide v2, p1, Le7/i;->o:J

    iput-wide v2, p1, Le7/i;->m:J

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide p1, p0, Le7/e;->R0:J

    iput-wide p1, p0, Le7/e;->L0:J

    const/4 v2, 0x0

    iput v2, p0, Le7/e;->P0:I

    if-eqz p3, :cond_2e

    iget-wide v2, p0, Le7/e;->y0:J

    cmp-long p3, v2, v0

    if-lez p3, :cond_2b

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    add-long/2addr p1, v2

    :cond_2b
    iput-wide p1, p0, Le7/e;->M0:J

    return-void

    :cond_2e
    iput-wide p1, p0, Le7/e;->M0:J

    return-void
.end method

.method public final onQueueInputBuffer(Lf5/g;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iget-boolean v0, p0, Le7/e;->a1:Z

    if-nez v0, :cond_a

    iget v1, p0, Le7/e;->Q0:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Le7/e;->Q0:I

    :cond_a
    sget v1, Ld7/j0;->a:I

    const/16 v2, 0x17

    if-ge v1, v2, :cond_25

    if-eqz v0, :cond_25

    iget-wide v0, p1, Lf5/g;->e:J

    invoke-virtual {p0, v0, v1}, Lx5/f;->L(J)V

    invoke-virtual {p0}, Le7/e;->U()V

    iget-object p1, p0, Lx5/f;->q0:Lf5/e;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Le7/e;->T()V

    invoke-virtual {p0, v0, v1}, Le7/e;->x(J)V

    :cond_25
    return-void
.end method

.method public final onReset()V
    .registers 5
    .annotation build Landroid/annotation/TargetApi;
        value = 0x11
    .end annotation

    const/4 v0, 0x0

    :try_start_1
    invoke-super {p0}, Lx5/f;->onReset()V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_14

    iget-object v1, p0, Le7/e;->F0:Lcom/google/android/exoplayer2/video/DummySurface;

    if-eqz v1, :cond_13

    iget-object v2, p0, Le7/e;->E0:Landroid/view/Surface;

    if-ne v2, v1, :cond_e

    iput-object v0, p0, Le7/e;->E0:Landroid/view/Surface;

    :cond_e
    invoke-virtual {v1}, Lcom/google/android/exoplayer2/video/DummySurface;->release()V

    iput-object v0, p0, Le7/e;->F0:Lcom/google/android/exoplayer2/video/DummySurface;

    :cond_13
    return-void

    :catchall_14
    move-exception v1

    iget-object v2, p0, Le7/e;->F0:Lcom/google/android/exoplayer2/video/DummySurface;

    if-eqz v2, :cond_26

    iget-object v2, p0, Le7/e;->E0:Landroid/view/Surface;

    iget-object v3, p0, Le7/e;->F0:Lcom/google/android/exoplayer2/video/DummySurface;

    if-ne v2, v3, :cond_21

    iput-object v0, p0, Le7/e;->E0:Landroid/view/Surface;

    :cond_21
    invoke-virtual {v3}, Lcom/google/android/exoplayer2/video/DummySurface;->release()V

    iput-object v0, p0, Le7/e;->F0:Lcom/google/android/exoplayer2/video/DummySurface;

    :cond_26
    throw v1
.end method

.method public final onStarted()V
    .registers 6

    const/4 v0, 0x0

    iput v0, p0, Le7/e;->O0:I

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, p0, Le7/e;->N0:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    mul-long v1, v1, v3

    iput-wide v1, p0, Le7/e;->S0:J

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Le7/e;->T0:J

    iput v0, p0, Le7/e;->U0:I

    const/4 v3, 0x1

    iget-object v4, p0, Le7/e;->w0:Le7/i;

    iput-boolean v3, v4, Le7/i;->d:Z

    iput-wide v1, v4, Le7/i;->l:J

    const-wide/16 v1, -0x1

    iput-wide v1, v4, Le7/i;->o:J

    iput-wide v1, v4, Le7/i;->m:J

    invoke-virtual {v4, v0}, Le7/i;->c(Z)V

    return-void
.end method

.method public final onStopped()V
    .registers 8

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Le7/e;->M0:J

    invoke-virtual {p0}, Le7/e;->S()V

    iget v0, p0, Le7/e;->U0:I

    const/4 v1, 0x0

    if-eqz v0, :cond_25

    iget-wide v2, p0, Le7/e;->T0:J

    iget-object v4, p0, Le7/e;->x0:Le7/p;

    iget-object v5, v4, Le7/p;->a:Landroid/os/Handler;

    if-eqz v5, :cond_1f

    new-instance v6, Le7/n;

    invoke-direct {v6, v0, v2, v3, v4}, Le7/n;-><init>(IJLe7/p;)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1f
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Le7/e;->T0:J

    iput v1, p0, Le7/e;->U0:I

    :cond_25
    iget-object v0, p0, Le7/e;->w0:Le7/i;

    iput-boolean v1, v0, Le7/i;->d:Z

    invoke-virtual {v0}, Le7/i;->a()V

    return-void
.end method

.method public final s(Ljava/lang/Exception;)V
    .registers 6

    const-string v0, "MediaCodecVideoRenderer"

    const-string v1, "Video codec error"

    invoke-static {v0, v1, p1}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v0, p0, Le7/e;->x0:Le7/p;

    iget-object v1, v0, Le7/p;->a:Landroid/os/Handler;

    if-eqz v1, :cond_16

    new-instance v2, Lcom/applovin/impl/ga;

    const/4 v3, 0x2

    invoke-direct {v2, v3, v0, p1}, Lcom/applovin/impl/ga;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_16
    return-void
.end method

.method public final setPlaybackSpeed(FF)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    invoke-super {p0, p1, p2}, Lx5/f;->setPlaybackSpeed(FF)V

    iget-object p2, p0, Le7/e;->w0:Le7/i;

    iput p1, p2, Le7/i;->i:F

    const-wide/16 v0, 0x0

    iput-wide v0, p2, Le7/i;->l:J

    const-wide/16 v0, -0x1

    iput-wide v0, p2, Le7/i;->o:J

    iput-wide v0, p2, Le7/i;->m:J

    const/4 p1, 0x0

    invoke-virtual {p2, p1}, Le7/i;->c(Z)V

    return-void
.end method

.method public final t(JJLjava/lang/String;)V
    .registers 14

    iget-object v1, p0, Le7/e;->x0:Le7/p;

    iget-object v7, v1, Le7/p;->a:Landroid/os/Handler;

    if-eqz v7, :cond_12

    new-instance v0, Le7/m;

    move-wide v3, p1

    move-wide v5, p3

    move-object v2, p5

    invoke-direct/range {v0 .. v6}, Le7/m;-><init>(Le7/p;Ljava/lang/String;JJ)V

    invoke-virtual {v7, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_13

    :cond_12
    move-object v2, p5

    :goto_13
    invoke-static {v2}, Le7/e;->N(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Le7/e;->C0:Z

    iget-object p1, p0, Lx5/f;->G:Lx5/e;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget p2, Ld7/j0;->a:I

    const/16 p3, 0x1d

    const/4 p4, 0x0

    if-lt p2, p3, :cond_4a

    const-string p2, "video/x-vnd.on2.vp9"

    iget-object p3, p1, Lx5/e;->b:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4a

    iget-object p1, p1, Lx5/e;->d:Landroid/media/MediaCodecInfo$CodecCapabilities;

    if-eqz p1, :cond_37

    iget-object p1, p1, Landroid/media/MediaCodecInfo$CodecCapabilities;->profileLevels:[Landroid/media/MediaCodecInfo$CodecProfileLevel;

    if-nez p1, :cond_39

    :cond_37
    new-array p1, p4, [Landroid/media/MediaCodecInfo$CodecProfileLevel;

    :cond_39
    array-length p2, p1

    const/4 p3, 0x0

    :goto_3b
    if-ge p3, p2, :cond_4a

    aget-object p5, p1, p3

    iget p5, p5, Landroid/media/MediaCodecInfo$CodecProfileLevel;->profile:I

    const/16 v0, 0x4000

    if-ne p5, v0, :cond_47

    const/4 p4, 0x1

    goto :goto_4a

    :cond_47
    add-int/lit8 p3, p3, 0x1

    goto :goto_3b

    :cond_4a
    :goto_4a
    iput-boolean p4, p0, Le7/e;->D0:Z

    sget p1, Ld7/j0;->a:I

    const/16 p2, 0x17

    if-lt p1, p2, :cond_62

    iget-boolean p1, p0, Le7/e;->a1:Z

    if-eqz p1, :cond_62

    new-instance p1, Le7/e$b;

    iget-object p2, p0, Lx5/f;->z:Lx5/c;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p1, p0, p2}, Le7/e$b;-><init>(Le7/e;Lx5/c;)V

    iput-object p1, p0, Le7/e;->c1:Le7/e$b;

    :cond_62
    return-void
.end method

.method public final u(Ljava/lang/String;)V
    .registers 6

    iget-object v0, p0, Le7/e;->x0:Le7/p;

    iget-object v1, v0, Le7/p;->a:Landroid/os/Handler;

    if-eqz v1, :cond_f

    new-instance v2, Lah/a2;

    const/4 v3, 0x3

    invoke-direct {v2, v3, v0, p1}, Lah/a2;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_f
    return-void
.end method

.method public final v(Lc5/p0;)Lf5/h;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    invoke-super {p0, p1}, Lx5/f;->v(Lc5/p0;)Lf5/h;

    move-result-object v0

    iget-object p1, p1, Lc5/p0;->b:Lcom/google/android/exoplayer2/Format;

    iget-object v1, p0, Le7/e;->x0:Le7/p;

    iget-object v2, v1, Le7/p;->a:Landroid/os/Handler;

    if-eqz v2, :cond_14

    new-instance v3, Le7/o;

    invoke-direct {v3, v1, p1, v0}, Le7/o;-><init>(Le7/p;Lcom/google/android/exoplayer2/Format;Lf5/h;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_14
    return-object v0
.end method

.method public final w(Lcom/google/android/exoplayer2/Format;Landroid/media/MediaFormat;)V
    .registers 10

    iget-object v0, p0, Lx5/f;->z:Lx5/c;

    if-eqz v0, :cond_9

    iget v1, p0, Le7/e;->H0:I

    invoke-interface {v0, v1}, Lx5/c;->b(I)V

    :cond_9
    iget-boolean v0, p0, Le7/e;->a1:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_17

    iget p2, p1, Lcom/google/android/exoplayer2/Format;->q:I

    iput p2, p0, Le7/e;->V0:I

    iget p2, p1, Lcom/google/android/exoplayer2/Format;->r:I

    iput p2, p0, Le7/e;->W0:I

    goto :goto_68

    :cond_17
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "crop-right"

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v2

    const-string v3, "crop-top"

    const-string v4, "crop-bottom"

    const-string v5, "crop-left"

    const/4 v6, 0x1

    if-eqz v2, :cond_3d

    invoke-virtual {p2, v5}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3d

    invoke-virtual {p2, v4}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3d

    invoke-virtual {p2, v3}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3d

    const/4 v2, 0x1

    goto :goto_3e

    :cond_3d
    const/4 v2, 0x0

    :goto_3e
    if-eqz v2, :cond_4b

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v5}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v5

    sub-int/2addr v0, v5

    add-int/2addr v0, v6

    goto :goto_51

    :cond_4b
    const-string v0, "width"

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    :goto_51
    iput v0, p0, Le7/e;->V0:I

    if-eqz v2, :cond_60

    invoke-virtual {p2, v4}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v3}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p2

    sub-int/2addr v0, p2

    add-int/2addr v0, v6

    goto :goto_66

    :cond_60
    const-string v0, "height"

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    :goto_66
    iput v0, p0, Le7/e;->W0:I

    :goto_68
    iget p2, p1, Lcom/google/android/exoplayer2/Format;->u:F

    iget v0, p1, Lcom/google/android/exoplayer2/Format;->t:I

    iput p2, p0, Le7/e;->Y0:F

    sget v2, Ld7/j0;->a:I

    const/16 v3, 0x15

    if-lt v2, v3, :cond_8a

    const/16 v2, 0x5a

    if-eq v0, v2, :cond_7c

    const/16 v2, 0x10e

    if-ne v0, v2, :cond_8c

    :cond_7c
    iget v0, p0, Le7/e;->V0:I

    iget v2, p0, Le7/e;->W0:I

    iput v2, p0, Le7/e;->V0:I

    iput v0, p0, Le7/e;->W0:I

    const/high16 v0, 0x3f800000    # 1.0f

    div-float/2addr v0, p2

    iput v0, p0, Le7/e;->Y0:F

    goto :goto_8c

    :cond_8a
    iput v0, p0, Le7/e;->X0:I

    :cond_8c
    :goto_8c
    iget p1, p1, Lcom/google/android/exoplayer2/Format;->s:F

    iget-object p2, p0, Le7/e;->w0:Le7/i;

    iput p1, p2, Le7/i;->f:F

    iget-object p1, p2, Le7/i;->a:Le7/b;

    iget-object v0, p1, Le7/b;->a:Le7/b$a;

    invoke-virtual {v0}, Le7/b$a;->c()V

    iget-object v0, p1, Le7/b;->b:Le7/b$a;

    invoke-virtual {v0}, Le7/b$a;->c()V

    iput-boolean v1, p1, Le7/b;->c:Z

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v2, p1, Le7/b;->d:J

    iput v1, p1, Le7/b;->e:I

    invoke-virtual {p2}, Le7/i;->b()V

    return-void
.end method

.method public final x(J)V
    .registers 3

    invoke-super {p0, p1, p2}, Lx5/f;->x(J)V

    iget-boolean p1, p0, Le7/e;->a1:Z

    if-nez p1, :cond_d

    iget p1, p0, Le7/e;->Q0:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Le7/e;->Q0:I

    :cond_d
    return-void
.end method

.method public final y()V
    .registers 1

    invoke-virtual {p0}, Le7/e;->M()V

    return-void
.end method

.method public final z(JJLx5/c;Ljava/nio/ByteBuffer;IIIJZZLcom/google/android/exoplayer2/Format;)Z
    .registers 45
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-object/from16 v3, p5

    move/from16 v4, p7

    move-wide/from16 v5, p10

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-wide v7, v0, Le7/e;->L0:J

    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v11, v7, v9

    if-nez v11, :cond_1a

    iput-wide v1, v0, Le7/e;->L0:J

    :cond_1a
    iget-wide v7, v0, Le7/e;->R0:J

    const-wide/16 v15, 0x3e8

    move-wide/from16 p8, v9

    const/4 v9, 0x0

    cmp-long v17, v5, v7

    if-eqz v17, :cond_be

    iget-object v7, v0, Le7/e;->w0:Le7/i;

    const-wide/16 v17, -0x1

    iget-wide v13, v7, Le7/i;->m:J

    cmp-long v8, v13, v17

    if-eqz v8, :cond_35

    iput-wide v13, v7, Le7/i;->o:J

    iget-wide v13, v7, Le7/i;->n:J

    iput-wide v13, v7, Le7/i;->p:J

    :cond_35
    iget-wide v13, v7, Le7/i;->l:J

    const-wide/16 v19, 0x1

    add-long v13, v13, v19

    iput-wide v13, v7, Le7/i;->l:J

    iget-object v8, v7, Le7/i;->a:Le7/b;

    mul-long v13, v5, v15

    move-wide/from16 v21, v15

    iget-object v15, v8, Le7/b;->a:Le7/b$a;

    invoke-virtual {v15, v13, v14}, Le7/b$a;->b(J)V

    iget-object v15, v8, Le7/b;->a:Le7/b$a;

    invoke-virtual {v15}, Le7/b$a;->a()Z

    move-result v15

    if-eqz v15, :cond_55

    iput-boolean v9, v8, Le7/b;->c:Z

    const-wide/16 v15, 0x0

    goto :goto_8f

    :cond_55
    const-wide/16 v15, 0x0

    iget-wide v11, v8, Le7/b;->d:J

    cmp-long v23, v11, p8

    if-eqz v23, :cond_8f

    iget-boolean v11, v8, Le7/b;->c:Z

    if-eqz v11, :cond_7b

    iget-object v11, v8, Le7/b;->b:Le7/b$a;

    iget-wide v9, v11, Le7/b$a;->d:J

    cmp-long v23, v9, v15

    if-nez v23, :cond_6b

    const/4 v9, 0x0

    goto :goto_76

    :cond_6b
    iget-object v11, v11, Le7/b$a;->g:[Z

    sub-long v9, v9, v19

    const-wide/16 v19, 0xf

    rem-long v9, v9, v19

    long-to-int v10, v9

    aget-boolean v9, v11, v10

    :goto_76
    if-eqz v9, :cond_79

    goto :goto_7b

    :cond_79
    :goto_79
    const/4 v12, 0x1

    goto :goto_88

    :cond_7b
    :goto_7b
    iget-object v9, v8, Le7/b;->b:Le7/b$a;

    invoke-virtual {v9}, Le7/b$a;->c()V

    iget-object v9, v8, Le7/b;->b:Le7/b$a;

    iget-wide v10, v8, Le7/b;->d:J

    invoke-virtual {v9, v10, v11}, Le7/b$a;->b(J)V

    goto :goto_79

    :goto_88
    iput-boolean v12, v8, Le7/b;->c:Z

    iget-object v9, v8, Le7/b;->b:Le7/b$a;

    invoke-virtual {v9, v13, v14}, Le7/b$a;->b(J)V

    :cond_8f
    :goto_8f
    iget-boolean v9, v8, Le7/b;->c:Z

    if-eqz v9, :cond_a6

    iget-object v9, v8, Le7/b;->b:Le7/b$a;

    invoke-virtual {v9}, Le7/b$a;->a()Z

    move-result v9

    if-eqz v9, :cond_a6

    iget-object v9, v8, Le7/b;->a:Le7/b$a;

    iget-object v10, v8, Le7/b;->b:Le7/b$a;

    iput-object v10, v8, Le7/b;->a:Le7/b$a;

    iput-object v9, v8, Le7/b;->b:Le7/b$a;

    const/4 v9, 0x0

    iput-boolean v9, v8, Le7/b;->c:Z

    :cond_a6
    iput-wide v13, v8, Le7/b;->d:J

    iget-object v9, v8, Le7/b;->a:Le7/b$a;

    invoke-virtual {v9}, Le7/b$a;->a()Z

    move-result v9

    if-eqz v9, :cond_b2

    const/4 v9, 0x0

    goto :goto_b6

    :cond_b2
    iget v9, v8, Le7/b;->e:I

    const/4 v12, 0x1

    add-int/2addr v9, v12

    :goto_b6
    iput v9, v8, Le7/b;->e:I

    invoke-virtual {v7}, Le7/i;->b()V

    iput-wide v5, v0, Le7/e;->R0:J

    goto :goto_c4

    :cond_be
    move-wide/from16 v21, v15

    const-wide/16 v15, 0x0

    const-wide/16 v17, -0x1

    :goto_c4
    iget-wide v7, v0, Lx5/f;->s0:J

    sub-long v24, v5, v7

    if-eqz p12, :cond_d1

    if-nez p13, :cond_d1

    invoke-virtual {v0, v3, v4}, Le7/e;->Y(Lx5/c;I)V

    :goto_cf
    const/4 v12, 0x1

    return v12

    :cond_d1
    iget v9, v0, Lx5/f;->x:F

    float-to-double v9, v9

    invoke-virtual {v0}, Lcom/google/android/exoplayer2/a;->getState()I

    move-result v11

    const/4 v13, 0x2

    if-ne v11, v13, :cond_dd

    const/4 v11, 0x1

    goto :goto_de

    :cond_dd
    const/4 v11, 0x0

    :goto_de
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v13

    mul-long v13, v13, v21

    sub-long/2addr v5, v1

    long-to-double v5, v5

    div-double/2addr v5, v9

    double-to-long v5, v5

    if-eqz v11, :cond_ed

    sub-long v9, v13, p3

    sub-long/2addr v5, v9

    :cond_ed
    iget-object v9, v0, Le7/e;->E0:Landroid/view/Surface;

    iget-object v10, v0, Le7/e;->F0:Lcom/google/android/exoplayer2/video/DummySurface;

    const-wide/16 v19, -0x7530

    if-ne v9, v10, :cond_109

    cmp-long v1, v5, v19

    if-gez v1, :cond_fb

    const/4 v1, 0x1

    goto :goto_fc

    :cond_fb
    const/4 v1, 0x0

    :goto_fc
    if-eqz v1, :cond_105

    invoke-virtual {v0, v3, v4}, Le7/e;->Y(Lx5/c;I)V

    invoke-virtual {v0, v5, v6}, Le7/e;->a0(J)V

    goto :goto_cf

    :cond_105
    move-object v7, v0

    :cond_106
    :goto_106
    const/4 v9, 0x0

    goto/16 :goto_300

    :cond_109
    iget-wide v9, v0, Le7/e;->S0:J

    sub-long/2addr v13, v9

    iget-boolean v9, v0, Le7/e;->K0:Z

    if-nez v9, :cond_11f

    if-nez v11, :cond_11b

    iget-boolean v9, v0, Le7/e;->J0:Z

    if-eqz v9, :cond_117

    goto :goto_11b

    :cond_117
    move-wide/from16 p10, v13

    const/4 v9, 0x0

    goto :goto_124

    :cond_11b
    :goto_11b
    move-wide/from16 p10, v13

    const/4 v9, 0x1

    goto :goto_124

    :cond_11f
    iget-boolean v9, v0, Le7/e;->I0:Z

    if-nez v9, :cond_117

    goto :goto_11b

    :goto_124
    iget-wide v12, v0, Le7/e;->M0:J

    cmp-long v10, v12, p8

    if-nez v10, :cond_149

    cmp-long v10, v1, v7

    if-ltz v10, :cond_149

    if-nez v9, :cond_147

    if-eqz v11, :cond_149

    cmp-long v7, v5, v19

    if-gez v7, :cond_138

    const/4 v7, 0x1

    goto :goto_139

    :cond_138
    const/4 v7, 0x0

    :goto_139
    if-eqz v7, :cond_144

    const-wide/32 v7, 0x186a0

    cmp-long v9, p10, v7

    if-lez v9, :cond_144

    const/4 v7, 0x1

    goto :goto_145

    :cond_144
    const/4 v7, 0x0

    :goto_145
    if-eqz v7, :cond_149

    :cond_147
    const/4 v7, 0x1

    goto :goto_14a

    :cond_149
    const/4 v7, 0x0

    :goto_14a
    const/16 v8, 0x15

    if-eqz v7, :cond_182

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v26

    iget-object v1, v0, Le7/e;->d1:Le7/h;

    if-eqz v1, :cond_161

    iget-object v2, v0, Lx5/f;->B:Landroid/media/MediaFormat;

    move-object/from16 v28, p14

    move-object/from16 v23, v1

    move-object/from16 v29, v2

    invoke-interface/range {v23 .. v29}, Le7/h;->a(JJLcom/google/android/exoplayer2/Format;Landroid/media/MediaFormat;)V

    :cond_161
    move-wide/from16 v1, v24

    sget v7, Ld7/j0;->a:I

    if-lt v7, v8, :cond_177

    move-object/from16 p8, v0

    move-wide/from16 p11, v1

    move-object/from16 p9, v3

    move/from16 p10, v4

    move-wide/from16 p13, v26

    invoke-virtual/range {p8 .. p14}, Le7/e;->W(Lx5/c;IJJ)V

    move-object/from16 v7, p8

    goto :goto_17d

    :cond_177
    move-object v7, v0

    move-object v9, v3

    move v10, v4

    invoke-virtual {v7, v9, v10}, Le7/e;->V(Lx5/c;I)V

    :goto_17d
    invoke-virtual {v7, v5, v6}, Le7/e;->a0(J)V

    goto/16 :goto_cf

    :cond_182
    move-object v7, v0

    move-object v9, v3

    move v10, v4

    if-eqz v11, :cond_106

    iget-wide v3, v7, Le7/e;->L0:J

    cmp-long v0, v1, v3

    if-nez v0, :cond_18f

    :goto_18d
    goto/16 :goto_106

    :cond_18f
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    mul-long v5, v5, v21

    add-long/2addr v5, v3

    iget-object v0, v7, Le7/e;->w0:Le7/i;

    iget-wide v13, v0, Le7/i;->o:J

    cmp-long v11, v13, v17

    if-eqz v11, :cond_1ef

    iget-object v11, v0, Le7/i;->a:Le7/b;

    iget-object v11, v11, Le7/b;->a:Le7/b$a;

    invoke-virtual {v11}, Le7/b$a;->a()Z

    move-result v11

    if-eqz v11, :cond_1ef

    iget-object v11, v0, Le7/i;->a:Le7/b;

    iget-object v13, v11, Le7/b;->a:Le7/b$a;

    invoke-virtual {v13}, Le7/b$a;->a()Z

    move-result v13

    if-eqz v13, :cond_1c3

    iget-object v11, v11, Le7/b;->a:Le7/b$a;

    iget-wide v13, v11, Le7/b$a;->e:J

    cmp-long v23, v13, v15

    if-nez v23, :cond_1bc

    move-wide v12, v15

    goto :goto_1c5

    :cond_1bc
    move-wide/from16 v26, v13

    iget-wide v12, v11, Le7/b$a;->f:J

    div-long v12, v12, v26

    goto :goto_1c5

    :cond_1c3
    move-wide/from16 v12, p8

    :goto_1c5
    iget-wide v8, v0, Le7/i;->p:J

    iget-wide v1, v0, Le7/i;->l:J

    move-wide/from16 v26, v1

    iget-wide v1, v0, Le7/i;->o:J

    sub-long v1, v26, v1

    mul-long v1, v1, v12

    long-to-float v1, v1

    iget v2, v0, Le7/i;->i:F

    div-float/2addr v1, v2

    float-to-long v1, v1

    add-long/2addr v8, v1

    sub-long v1, v5, v8

    invoke-static {v1, v2}, Ljava/lang/Math;->abs(J)J

    move-result-wide v1

    const-wide/32 v11, 0x1312d00

    cmp-long v13, v1, v11

    if-gtz v13, :cond_1e6

    move-wide v5, v8

    goto :goto_1ef

    :cond_1e6
    move-wide v1, v15

    iput-wide v1, v0, Le7/i;->l:J

    move-wide/from16 v1, v17

    iput-wide v1, v0, Le7/i;->o:J

    iput-wide v1, v0, Le7/i;->m:J

    :cond_1ef
    :goto_1ef
    iget-wide v1, v0, Le7/i;->l:J

    iput-wide v1, v0, Le7/i;->m:J

    iput-wide v5, v0, Le7/i;->n:J

    iget-object v1, v0, Le7/i;->c:Le7/i$d;

    if-eqz v1, :cond_226

    iget-wide v8, v0, Le7/i;->j:J

    cmp-long v2, v8, p8

    if-nez v2, :cond_200

    goto :goto_226

    :cond_200
    iget-wide v1, v1, Le7/i$d;->a:J

    cmp-long v8, v1, p8

    if-nez v8, :cond_207

    goto :goto_226

    :cond_207
    iget-wide v8, v0, Le7/i;->j:J

    sub-long v11, v5, v1

    div-long/2addr v11, v8

    mul-long v11, v11, v8

    add-long/2addr v11, v1

    cmp-long v1, v5, v11

    if-gtz v1, :cond_216

    sub-long v1, v11, v8

    goto :goto_219

    :cond_216
    add-long/2addr v8, v11

    move-wide v1, v11

    move-wide v11, v8

    :goto_219
    sub-long v8, v11, v5

    sub-long/2addr v5, v1

    cmp-long v13, v8, v5

    if-gez v13, :cond_221

    goto :goto_222

    :cond_221
    move-wide v11, v1

    :goto_222
    iget-wide v0, v0, Le7/i;->k:J

    sub-long v5, v11, v0

    :cond_226
    :goto_226
    sub-long v0, v5, v3

    div-long v8, v0, v21

    iget-wide v0, v7, Le7/e;->M0:J

    cmp-long v2, v0, p8

    if-eqz v2, :cond_232

    const/4 v0, 0x1

    goto :goto_233

    :cond_232
    const/4 v0, 0x0

    :goto_233
    const-wide/32 v1, -0x7a120

    cmp-long v3, v8, v1

    if-gez v3, :cond_23e

    if-nez p13, :cond_23e

    const/4 v1, 0x1

    goto :goto_23f

    :cond_23e
    const/4 v1, 0x0

    :goto_23f
    if-eqz v1, :cond_265

    invoke-virtual/range {p0 .. p2}, Lcom/google/android/exoplayer2/a;->skipSource(J)I

    move-result v1

    if-nez v1, :cond_249

    const/4 v1, 0x0

    goto :goto_261

    :cond_249
    iget-object v2, v7, Lx5/f;->q0:Lf5/e;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v2, v7, Le7/e;->Q0:I

    add-int/2addr v2, v1

    if-eqz v0, :cond_254

    goto :goto_257

    :cond_254
    invoke-virtual {v7, v2}, Le7/e;->Z(I)V

    :goto_257
    invoke-virtual {v7}, Lx5/f;->h()Z

    move-result v1

    if-eqz v1, :cond_260

    invoke-virtual {v7}, Lx5/f;->q()V

    :cond_260
    const/4 v1, 0x1

    :goto_261
    if-eqz v1, :cond_265

    goto/16 :goto_18d

    :cond_265
    cmp-long v1, v8, v19

    if-gez v1, :cond_26b

    const/4 v1, 0x1

    goto :goto_26c

    :cond_26b
    const/4 v1, 0x0

    :goto_26c
    if-eqz v1, :cond_272

    if-nez p13, :cond_272

    const/4 v1, 0x1

    goto :goto_273

    :cond_272
    const/4 v1, 0x0

    :goto_273
    if-eqz v1, :cond_294

    if-eqz v0, :cond_27e

    move-object/from16 v11, p5

    invoke-virtual {v7, v11, v10}, Le7/e;->Y(Lx5/c;I)V

    const/4 v12, 0x1

    goto :goto_290

    :cond_27e
    move-object/from16 v11, p5

    const-string v0, "dropVideoBuffer"

    invoke-static {v0}, La4/c;->c(Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-interface {v11, v10, v0}, Lx5/c;->l(IZ)V

    invoke-static {}, La4/c;->h()V

    const/4 v12, 0x1

    invoke-virtual {v7, v12}, Le7/e;->Z(I)V

    :goto_290
    invoke-virtual {v7, v8, v9}, Le7/e;->a0(J)V

    return v12

    :cond_294
    move-object/from16 v11, p5

    sget v0, Ld7/j0;->a:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_2cb

    const-wide/32 v0, 0xc350

    cmp-long v2, v8, v0

    if-gez v2, :cond_106

    iget-object v0, v7, Le7/e;->d1:Le7/h;

    if-eqz v0, :cond_2bc

    move-wide v3, v5

    iget-object v6, v7, Lx5/f;->B:Landroid/media/MediaFormat;

    move-object/from16 v5, p14

    move-wide/from16 v1, v24

    invoke-interface/range {v0 .. v6}, Le7/h;->a(JJLcom/google/android/exoplayer2/Format;Landroid/media/MediaFormat;)V

    move-wide/from16 p11, v1

    move-wide/from16 p13, v3

    :goto_2b5
    move-object/from16 p8, v7

    move/from16 p10, v10

    move-object/from16 p9, v11

    goto :goto_2c1

    :cond_2bc
    move-wide/from16 p13, v5

    move-wide/from16 p11, v24

    goto :goto_2b5

    :goto_2c1
    invoke-virtual/range {p8 .. p14}, Le7/e;->W(Lx5/c;IJJ)V

    move-object/from16 v7, p8

    invoke-virtual {v7, v8, v9}, Le7/e;->a0(J)V

    goto/16 :goto_cf

    :cond_2cb
    move-wide v3, v5

    move-wide/from16 v1, v24

    const-wide/16 v5, 0x7530

    cmp-long v0, v8, v5

    if-gez v0, :cond_106

    const-wide/16 v5, 0x2af8

    cmp-long v0, v8, v5

    if-lez v0, :cond_2ed

    const-wide/16 v5, 0x2710

    sub-long v5, v8, v5

    :try_start_2de
    div-long v5, v5, v21

    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2e3
    .catch Ljava/lang/InterruptedException; {:try_start_2de .. :try_end_2e3} :catch_2e4

    goto :goto_2ed

    :catch_2e4
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    const/4 v9, 0x0

    return v9

    :cond_2ed
    :goto_2ed
    iget-object v0, v7, Le7/e;->d1:Le7/h;

    if-eqz v0, :cond_2f8

    iget-object v6, v7, Lx5/f;->B:Landroid/media/MediaFormat;

    move-object/from16 v5, p14

    invoke-interface/range {v0 .. v6}, Le7/h;->a(JJLcom/google/android/exoplayer2/Format;Landroid/media/MediaFormat;)V

    :cond_2f8
    invoke-virtual {v7, v11, v10}, Le7/e;->V(Lx5/c;I)V

    invoke-virtual {v7, v8, v9}, Le7/e;->a0(J)V

    goto/16 :goto_cf

    :goto_300
    return v9
.end method

###### Class e7.e.a (e7.e$a)
.class public final Le7/e$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:I

.field public final b:I

.field public final c:I


# direct methods
.method public constructor <init>(III)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Le7/e$a;->a:I

    iput p2, p0, Le7/e$a;->b:I

    iput p3, p0, Le7/e$a;->c:I

    return-void
.end method

###### Class e7.e.b (e7.e$b)
.class public final Le7/e$b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "b"
.end annotation


# instance fields
.field public final a:Landroid/os/Handler;

.field public final synthetic b:Le7/e;


# direct methods
.method public constructor <init>(Le7/e;Lx5/c;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le7/e$b;->b:Le7/e;

    invoke-static {p0}, Ld7/j0;->n(Landroid/os/Handler$Callback;)Landroid/os/Handler;

    move-result-object p1

    iput-object p1, p0, Le7/e$b;->a:Landroid/os/Handler;

    invoke-interface {p2, p0, p1}, Lx5/c;->e(Le7/e$b;Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)Z
    .registers 8

    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_6

    const/4 p1, 0x0

    return p1

    :cond_6
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget p1, p1, Landroid/os/Message;->arg2:I

    sget v1, Ld7/j0;->a:I

    int-to-long v0, v0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    const/16 v4, 0x20

    shl-long/2addr v0, v4

    int-to-long v4, p1

    and-long/2addr v2, v4

    or-long/2addr v0, v2

    iget-object p1, p0, Le7/e$b;->b:Le7/e;

    iget-object v2, p1, Le7/e;->c1:Le7/e$b;

    const/4 v3, 0x1

    if-eq p0, v2, :cond_21

    goto :goto_42

    :cond_21
    const-wide v4, 0x7fffffffffffffffL

    cmp-long v2, v0, v4

    if-nez v2, :cond_2d

    iput-boolean v3, p1, Lx5/f;->o0:Z

    goto :goto_42

    :cond_2d
    :try_start_2d
    invoke-virtual {p1, v0, v1}, Lx5/f;->L(J)V

    invoke-virtual {p1}, Le7/e;->U()V

    iget-object v2, p1, Lx5/f;->q0:Lf5/e;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Le7/e;->T()V

    invoke-virtual {p1, v0, v1}, Le7/e;->x(J)V
    :try_end_3e
    .catch Lc5/m; {:try_start_2d .. :try_end_3e} :catch_3f

    goto :goto_42

    :catch_3f
    move-exception v0

    iput-object v0, p1, Lx5/f;->p0:Lc5/m;

    :goto_42
    return v3
.end method

###### Class e7.k (e7.k)
.class public final synthetic Le7/k;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Le7/p;

.field public final synthetic b:I

.field public final synthetic c:J


# direct methods
.method public synthetic constructor <init>(IJLe7/p;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p4, p0, Le7/k;->a:Le7/p;

    iput p1, p0, Le7/k;->b:I

    iput-wide p2, p0, Le7/k;->c:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    iget-object v0, p0, Le7/k;->a:Le7/p;

    iget-object v0, v0, Le7/p;->b:Lc5/n1$b;

    sget v1, Ld7/j0;->a:I

    iget-object v0, v0, Lc5/n1$b;->a:Lc5/n1;

    iget-object v0, v0, Lc5/n1;->l:Ld5/a;

    iget-object v1, v0, Ld5/a;->c:Ld5/a$a;

    iget-object v1, v1, Ld5/a$a;->e:Lg6/q$a;

    invoke-virtual {v0, v1}, Ld5/a;->c0(Lg6/q$a;)Ld5/b$a;

    move-result-object v1

    new-instance v2, Landroidx/appcompat/widget/y;

    iget v3, p0, Le7/k;->b:I

    iget-wide v4, p0, Le7/k;->c:J

    invoke-direct {v2, v3, v4, v5, v1}, Landroidx/appcompat/widget/y;-><init>(IJLd5/b$a;)V

    const/16 v3, 0x3ff

    invoke-virtual {v0, v1, v3, v2}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

###### Class e7.m (e7.m)
.class public final synthetic Le7/m;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Le7/p;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:J

.field public final synthetic d:J


# direct methods
.method public synthetic constructor <init>(Le7/p;Ljava/lang/String;JJ)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le7/m;->a:Le7/p;

    iput-object p2, p0, Le7/m;->b:Ljava/lang/String;

    iput-wide p3, p0, Le7/m;->c:J

    iput-wide p5, p0, Le7/m;->d:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 9

    iget-object v0, p0, Le7/m;->a:Le7/p;

    iget-object v0, v0, Le7/p;->b:Lc5/n1$b;

    sget v1, Ld7/j0;->a:I

    iget-object v0, v0, Lc5/n1$b;->a:Lc5/n1;

    iget-object v0, v0, Lc5/n1;->l:Ld5/a;

    invoke-virtual {v0}, Ld5/a;->e0()Ld5/b$a;

    move-result-object v2

    new-instance v1, Landroidx/appcompat/view/menu/r;

    iget-object v3, p0, Le7/m;->b:Ljava/lang/String;

    iget-wide v4, p0, Le7/m;->d:J

    iget-wide v6, p0, Le7/m;->c:J

    invoke-direct/range {v1 .. v7}, Landroidx/appcompat/view/menu/r;-><init>(Ld5/b$a;Ljava/lang/String;JJ)V

    const/16 v3, 0x3fd

    invoke-virtual {v0, v2, v3, v1}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

###### Class e7.n (e7.n)
.class public final synthetic Le7/n;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Le7/p;

.field public final synthetic b:J

.field public final synthetic c:I


# direct methods
.method public synthetic constructor <init>(IJLe7/p;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p4, p0, Le7/n;->a:Le7/p;

    iput-wide p2, p0, Le7/n;->b:J

    iput p1, p0, Le7/n;->c:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    iget-object v0, p0, Le7/n;->a:Le7/p;

    iget-object v0, v0, Le7/p;->b:Lc5/n1$b;

    sget v1, Ld7/j0;->a:I

    iget-object v0, v0, Lc5/n1$b;->a:Lc5/n1;

    iget-object v0, v0, Lc5/n1;->l:Ld5/a;

    iget-object v1, v0, Ld5/a;->c:Ld5/a$a;

    iget-object v1, v1, Ld5/a$a;->e:Lg6/q$a;

    invoke-virtual {v0, v1}, Ld5/a;->c0(Lg6/q$a;)Ld5/b$a;

    move-result-object v1

    new-instance v2, La0/a;

    iget v3, p0, Le7/n;->c:I

    iget-wide v4, p0, Le7/n;->b:J

    invoke-direct {v2, v3, v4, v5, v1}, La0/a;-><init>(IJLd5/b$a;)V

    const/16 v3, 0x402

    invoke-virtual {v0, v1, v3, v2}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

###### Class e7.o (e7.o)
.class public final synthetic Le7/o;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Le7/p;

.field public final synthetic b:Lcom/google/android/exoplayer2/Format;

.field public final synthetic c:Lf5/h;


# direct methods
.method public synthetic constructor <init>(Le7/p;Lcom/google/android/exoplayer2/Format;Lf5/h;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le7/o;->a:Le7/p;

    iput-object p2, p0, Le7/o;->b:Lcom/google/android/exoplayer2/Format;

    iput-object p3, p0, Le7/o;->c:Lf5/h;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    iget-object v0, p0, Le7/o;->a:Le7/p;

    iget-object v0, v0, Le7/p;->b:Lc5/n1$b;

    sget v1, Ld7/j0;->a:I

    iget-object v0, v0, Lc5/n1$b;->a:Lc5/n1;

    iget-object v1, p0, Le7/o;->b:Lcom/google/android/exoplayer2/Format;

    iput-object v1, v0, Lc5/n1;->s:Lcom/google/android/exoplayer2/Format;

    iget-object v0, v0, Lc5/n1;->l:Ld5/a;

    invoke-virtual {v0}, Ld5/a;->e0()Ld5/b$a;

    move-result-object v2

    new-instance v3, Landroidx/transition/j;

    iget-object v4, p0, Le7/o;->c:Lf5/h;

    invoke-direct {v3, v2, v1, v4}, Landroidx/transition/j;-><init>(Ld5/b$a;Lcom/google/android/exoplayer2/Format;Lf5/h;)V

    const/16 v1, 0x3fe

    invoke-virtual {v0, v2, v1, v3}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method
