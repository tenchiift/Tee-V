###### Class m3.d (m3.d)
.class public final Lm3/d;
.super Ljava/lang/Object;


# static fields
.field public static final a:Z


# direct methods
.method static constructor <clinit>()V
    .registers 59

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v0, v1, :cond_8d

    const/16 v1, 0x1b

    if-eq v0, v1, :cond_e

    goto/16 :goto_fc

    :cond_e
    sget-object v0, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    if-nez v0, :cond_14

    goto/16 :goto_fc

    :cond_14
    const-string v57, "TECNO-CA8"

    const-string v58, "SHIFT6m"

    const-string v4, "mcv1s"

    const-string v5, "mcv3"

    const-string v6, "mcv5a"

    const-string v7, "mcv7a"

    const-string v8, "A30ATMO"

    const-string v9, "A70AXLTMO"

    const-string v10, "A3A_8_4G_TMO"

    const-string v11, "Edison_CKT"

    const-string v12, "EDISON_TF"

    const-string v13, "FERMI_TF"

    const-string v14, "U50A_ATT"

    const-string v15, "U50A_PLUS_ATT"

    const-string v16, "U50A_PLUS_TF"

    const-string v17, "U50APLUSTMO"

    const-string v18, "U5A_PLUS_4G"

    const-string v19, "RCT6513W87DK5e"

    const-string v20, "RCT6873W42BMF9A"

    const-string v21, "RCT6A03W13"

    const-string v22, "RCT6B03W12"

    const-string v23, "RCT6B03W13"

    const-string v24, "RCT6T06E13"

    const-string v25, "A3_Pro"

    const-string v26, "One"

    const-string v27, "One_Max"

    const-string v28, "One_Pro"

    const-string v29, "Z2"

    const-string v30, "Z2_PRO"

    const-string v31, "Armor_3"

    const-string v32, "Armor_6"

    const-string v33, "Blackview"

    const-string v34, "BV9500"

    const-string v35, "BV9500Pro"

    const-string v36, "A6L-C"

    const-string v37, "N5002LA"

    const-string v38, "N5501LA"

    const-string v39, "Power_2_Pro"

    const-string v40, "Power_5"

    const-string v41, "Z9"

    const-string v42, "V0310WW"

    const-string v43, "V0330WW"

    const-string v44, "A3"

    const-string v45, "ASUS_X018_4"

    const-string v46, "C210AE"

    const-string v47, "fireball"

    const-string v48, "ILA_X1"

    const-string v49, "Infinix-X605_sprout"

    const-string v50, "j7maxlte"

    const-string v51, "KING_KONG_3"

    const-string v52, "M10500"

    const-string v53, "S70"

    const-string v54, "S80Lite"

    const-string v55, "SGINO6"

    const-string v56, "st18c10bnn"

    filled-new-array/range {v4 .. v58}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Ldc/k;->y([Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    if-ltz v0, :cond_91

    goto :goto_fb

    :cond_8d
    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    if-nez v0, :cond_93

    :cond_91
    :goto_91
    const/4 v2, 0x0

    goto :goto_fb

    :cond_93
    const-string v1, "SAMSUNG-"

    invoke-static {v0, v1}, Lxc/n;->R(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "SM-"

    invoke-static {v0, v1, v3}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_a2

    goto :goto_fb

    :cond_a2
    sget-object v0, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    if-nez v0, :cond_a7

    goto :goto_91

    :cond_a7
    const-string v39, "manning"

    const-string v40, "N5702L"

    const-string v4, "nora"

    const-string v5, "nora_8917"

    const-string v6, "nora_8917_n"

    const-string v7, "james"

    const-string v8, "rjames_f"

    const-string v9, "rjames_go"

    const-string v10, "pettyl"

    const-string v11, "hannah"

    const-string v12, "ahannah"

    const-string v13, "rhannah"

    const-string v14, "ali"

    const-string v15, "ali_n"

    const-string v16, "aljeter"

    const-string v17, "aljeter_n"

    const-string v18, "jeter"

    const-string v19, "evert"

    const-string v20, "evert_n"

    const-string v21, "evert_nt"

    const-string v22, "G3112"

    const-string v23, "G3116"

    const-string v24, "G3121"

    const-string v25, "G3123"

    const-string v26, "G3125"

    const-string v27, "G3412"

    const-string v28, "G3416"

    const-string v29, "G3421"

    const-string v30, "G3423"

    const-string v31, "G3426"

    const-string v32, "G3212"

    const-string v33, "G3221"

    const-string v34, "G3223"

    const-string v35, "G3226"

    const-string v36, "BV6800Pro"

    const-string v37, "CatS41"

    const-string v38, "Hi9Pro"

    filled-new-array/range {v4 .. v40}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Ldc/k;->y([Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    if-ltz v0, :cond_91

    :goto_fb
    move v3, v2

    :goto_fc
    sput-boolean v3, Lm3/d;->a:Z

    return-void
.end method
