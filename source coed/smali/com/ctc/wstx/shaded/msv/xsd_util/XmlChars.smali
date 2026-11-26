###### Class com.ctc.wstx.shaded.msv.xsd_util.XmlChars (com.ctc.wstx.shaded.msv.xsd_util.XmlChars)
.class public Lcom/ctc/wstx/shaded/msv/xsd_util/XmlChars;
.super Ljava/lang/Object;


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isChar(I)Z
    .registers 2

    const/16 v0, 0x20

    if-lt p0, v0, :cond_9

    const v0, 0xd7ff

    if-le p0, v0, :cond_2b

    :cond_9
    const/16 v0, 0xa

    if-eq p0, v0, :cond_2b

    const/16 v0, 0x9

    if-eq p0, v0, :cond_2b

    const/16 v0, 0xd

    if-eq p0, v0, :cond_2b

    const v0, 0xe000

    if-lt p0, v0, :cond_1f

    const v0, 0xfffd

    if-le p0, v0, :cond_2b

    :cond_1f
    const/high16 v0, 0x10000

    if-lt p0, v0, :cond_29

    const v0, 0x10ffff

    if-gt p0, v0, :cond_29

    goto :goto_2b

    :cond_29
    const/4 p0, 0x0

    return p0

    :cond_2b
    :goto_2b
    const/4 p0, 0x1

    return p0
.end method

.method private static isCompatibilityChar(C)Z
    .registers 5

    shr-int/lit8 v0, p0, 0x8

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_18f

    if-eq v0, v2, :cond_164

    const/4 v3, 0x2

    if-eq v0, v3, :cond_152

    const/4 v3, 0x3

    if-eq v0, v3, :cond_14c

    const/4 v3, 0x5

    if-eq v0, v3, :cond_146

    const/16 v3, 0xe

    if-eq v0, v3, :cond_13c

    const/16 v3, 0x11

    if-eq v0, v3, :cond_89

    const/16 v3, 0x20

    if-eq v0, v3, :cond_83

    const/16 v3, 0x21

    if-eq v0, v3, :cond_44

    const/16 v3, 0x30

    if-eq v0, v3, :cond_3a

    const/16 v3, 0x31

    if-eq v0, v3, :cond_30

    packed-switch v0, :pswitch_data_19e

    return v1

    :pswitch_2f
    return v2

    :cond_30
    const/16 v0, 0x3131

    if-lt p0, v0, :cond_39

    const/16 v0, 0x318e

    if-gt p0, v0, :cond_39

    return v2

    :cond_39
    return v1

    :cond_3a
    const/16 v0, 0x309b

    if-lt p0, v0, :cond_43

    const/16 v0, 0x309c

    if-gt p0, v0, :cond_43

    return v2

    :cond_43
    return v1

    :cond_44
    const/16 v0, 0x2102

    if-eq p0, v0, :cond_82

    const/16 v0, 0x2107

    if-eq p0, v0, :cond_82

    const/16 v0, 0x210a

    if-lt p0, v0, :cond_54

    const/16 v0, 0x2113

    if-le p0, v0, :cond_82

    :cond_54
    const/16 v0, 0x2115

    if-eq p0, v0, :cond_82

    const/16 v0, 0x2118

    if-lt p0, v0, :cond_60

    const/16 v0, 0x211d

    if-le p0, v0, :cond_82

    :cond_60
    const/16 v0, 0x2124

    if-eq p0, v0, :cond_82

    const/16 v0, 0x2128

    if-eq p0, v0, :cond_82

    const/16 v0, 0x212c

    if-lt p0, v0, :cond_70

    const/16 v0, 0x212d

    if-le p0, v0, :cond_82

    :cond_70
    const/16 v0, 0x212f

    if-lt p0, v0, :cond_78

    const/16 v0, 0x2138

    if-le p0, v0, :cond_82

    :cond_78
    const/16 v0, 0x2160

    if-lt p0, v0, :cond_81

    const/16 v0, 0x217f

    if-gt p0, v0, :cond_81

    goto :goto_82

    :cond_81
    return v1

    :cond_82
    :goto_82
    return v2

    :cond_83
    const/16 v0, 0x207f

    if-ne p0, v0, :cond_88

    return v2

    :cond_88
    return v1

    :cond_89
    const/16 v0, 0x1101

    if-eq p0, v0, :cond_13b

    const/16 v0, 0x1104

    if-eq p0, v0, :cond_13b

    const/16 v0, 0x1108

    if-eq p0, v0, :cond_13b

    const/16 v0, 0x110a

    if-eq p0, v0, :cond_13b

    const/16 v0, 0x110d

    if-eq p0, v0, :cond_13b

    const/16 v0, 0x1113

    if-lt p0, v0, :cond_a5

    const/16 v0, 0x113b

    if-le p0, v0, :cond_13b

    :cond_a5
    const/16 v0, 0x113d

    if-eq p0, v0, :cond_13b

    const/16 v0, 0x113f

    if-eq p0, v0, :cond_13b

    const/16 v0, 0x1141

    if-lt p0, v0, :cond_b5

    const/16 v0, 0x114b

    if-le p0, v0, :cond_13b

    :cond_b5
    const/16 v0, 0x114d

    if-eq p0, v0, :cond_13b

    const/16 v0, 0x114f

    if-eq p0, v0, :cond_13b

    const/16 v0, 0x1151

    if-lt p0, v0, :cond_c5

    const/16 v0, 0x1153

    if-le p0, v0, :cond_13b

    :cond_c5
    const/16 v0, 0x1156

    if-lt p0, v0, :cond_cd

    const/16 v0, 0x1158

    if-le p0, v0, :cond_13b

    :cond_cd
    const/16 v0, 0x1162

    if-eq p0, v0, :cond_13b

    const/16 v0, 0x1164

    if-eq p0, v0, :cond_13b

    const/16 v0, 0x1166

    if-eq p0, v0, :cond_13b

    const/16 v0, 0x1168

    if-eq p0, v0, :cond_13b

    const/16 v0, 0x116a

    if-lt p0, v0, :cond_e5

    const/16 v0, 0x116c

    if-le p0, v0, :cond_13b

    :cond_e5
    const/16 v0, 0x116f

    if-lt p0, v0, :cond_ed

    const/16 v0, 0x1171

    if-le p0, v0, :cond_13b

    :cond_ed
    const/16 v0, 0x1174

    if-eq p0, v0, :cond_13b

    const/16 v0, 0x1176

    if-lt p0, v0, :cond_f9

    const/16 v0, 0x119d

    if-le p0, v0, :cond_13b

    :cond_f9
    const/16 v0, 0x119f

    if-lt p0, v0, :cond_101

    const/16 v0, 0x11a2

    if-le p0, v0, :cond_13b

    :cond_101
    const/16 v0, 0x11a9

    if-lt p0, v0, :cond_109

    const/16 v0, 0x11aa

    if-le p0, v0, :cond_13b

    :cond_109
    const/16 v0, 0x11ac

    if-lt p0, v0, :cond_111

    const/16 v0, 0x11ad

    if-le p0, v0, :cond_13b

    :cond_111
    const/16 v0, 0x11b0

    if-lt p0, v0, :cond_119

    const/16 v0, 0x11b6

    if-le p0, v0, :cond_13b

    :cond_119
    const/16 v0, 0x11b9

    if-eq p0, v0, :cond_13b

    const/16 v0, 0x11bb

    if-eq p0, v0, :cond_13b

    const/16 v0, 0x11c3

    if-lt p0, v0, :cond_129

    const/16 v0, 0x11ea

    if-le p0, v0, :cond_13b

    :cond_129
    const/16 v0, 0x11ec

    if-lt p0, v0, :cond_131

    const/16 v0, 0x11ef

    if-le p0, v0, :cond_13b

    :cond_131
    const/16 v0, 0x11f1

    if-lt p0, v0, :cond_13a

    const/16 v0, 0x11f8

    if-gt p0, v0, :cond_13a

    goto :goto_13b

    :cond_13a
    return v1

    :cond_13b
    :goto_13b
    return v2

    :cond_13c
    const/16 v0, 0xedc

    if-lt p0, v0, :cond_145

    const/16 v0, 0xedd

    if-gt p0, v0, :cond_145

    return v2

    :cond_145
    return v1

    :cond_146
    const/16 v0, 0x587

    if-ne p0, v0, :cond_14b

    return v2

    :cond_14b
    return v1

    :cond_14c
    const/16 v0, 0x37a

    if-ne p0, v0, :cond_151

    return v2

    :cond_151
    return v1

    :cond_152
    const/16 v0, 0x2b0

    if-lt p0, v0, :cond_15a

    const/16 v0, 0x2b8

    if-le p0, v0, :cond_162

    :cond_15a
    const/16 v0, 0x2e0

    if-lt p0, v0, :cond_163

    const/16 v0, 0x2e4

    if-gt p0, v0, :cond_163

    :cond_162
    return v2

    :cond_163
    return v1

    :cond_164
    const/16 v0, 0x132

    if-lt p0, v0, :cond_16c

    const/16 v0, 0x133

    if-le p0, v0, :cond_18e

    :cond_16c
    const/16 v0, 0x13f

    if-lt p0, v0, :cond_174

    const/16 v0, 0x140

    if-le p0, v0, :cond_18e

    :cond_174
    const/16 v0, 0x149

    if-eq p0, v0, :cond_18e

    const/16 v0, 0x17f

    if-eq p0, v0, :cond_18e

    const/16 v0, 0x1c4

    if-lt p0, v0, :cond_184

    const/16 v0, 0x1cc

    if-le p0, v0, :cond_18e

    :cond_184
    const/16 v0, 0x1f1

    if-lt p0, v0, :cond_18d

    const/16 v0, 0x1f3

    if-gt p0, v0, :cond_18d

    goto :goto_18e

    :cond_18d
    return v1

    :cond_18e
    :goto_18e
    return v2

    :cond_18f
    const/16 v0, 0xaa

    if-eq p0, v0, :cond_19d

    const/16 v0, 0xb5

    if-eq p0, v0, :cond_19d

    const/16 v0, 0xba

    if-ne p0, v0, :cond_19c

    goto :goto_19d

    :cond_19c
    return v1

    :cond_19d
    :goto_19d
    return v2

    :pswitch_data_19e
    .packed-switch 0xf9
        :pswitch_2f
        :pswitch_2f
        :pswitch_2f
        :pswitch_2f
        :pswitch_2f
        :pswitch_2f
        :pswitch_2f
    .end packed-switch
.end method

.method private static isExtender(C)Z
    .registers 2

    const/16 v0, 0xb7

    if-eq p0, v0, :cond_3b

    const/16 v0, 0x2d0

    if-eq p0, v0, :cond_3b

    const/16 v0, 0x2d1

    if-eq p0, v0, :cond_3b

    const/16 v0, 0x387

    if-eq p0, v0, :cond_3b

    const/16 v0, 0x640

    if-eq p0, v0, :cond_3b

    const/16 v0, 0xe46

    if-eq p0, v0, :cond_3b

    const/16 v0, 0xec6

    if-eq p0, v0, :cond_3b

    const/16 v0, 0x3005

    if-eq p0, v0, :cond_3b

    const/16 v0, 0x3031

    if-lt p0, v0, :cond_28

    const/16 v0, 0x3035

    if-le p0, v0, :cond_3b

    :cond_28
    const/16 v0, 0x309d

    if-lt p0, v0, :cond_30

    const/16 v0, 0x309e

    if-le p0, v0, :cond_3b

    :cond_30
    const/16 v0, 0x30fc

    if-lt p0, v0, :cond_39

    const/16 v0, 0x30fe

    if-gt p0, v0, :cond_39

    goto :goto_3b

    :cond_39
    const/4 p0, 0x0

    return p0

    :cond_3b
    :goto_3b
    const/4 p0, 0x1

    return p0
.end method

.method public static isLetter(C)Z
    .registers 5

    const/16 v0, 0x61

    const/4 v1, 0x1

    if-lt p0, v0, :cond_a

    const/16 v0, 0x7a

    if-gt p0, v0, :cond_a

    return v1

    :cond_a
    const/16 v0, 0x2f

    const/4 v2, 0x0

    if-ne p0, v0, :cond_10

    return v2

    :cond_10
    const/16 v0, 0x41

    if-lt p0, v0, :cond_19

    const/16 v0, 0x5a

    if-gt p0, v0, :cond_19

    return v1

    :cond_19
    invoke-static {p0}, Ljava/lang/Character;->getType(C)I

    move-result v0

    if-eq v0, v1, :cond_43

    const/4 v3, 0x2

    if-eq v0, v3, :cond_43

    const/4 v3, 0x3

    if-eq v0, v3, :cond_43

    const/4 v3, 0x5

    if-eq v0, v3, :cond_43

    const/16 v3, 0xa

    if-eq v0, v3, :cond_43

    const/16 v0, 0x2bb

    if-lt p0, v0, :cond_34

    const/16 v0, 0x2c1

    if-le p0, v0, :cond_42

    :cond_34
    const/16 v0, 0x559

    if-eq p0, v0, :cond_42

    const/16 v0, 0x6e5

    if-eq p0, v0, :cond_42

    const/16 v0, 0x6e6

    if-ne p0, v0, :cond_41

    goto :goto_42

    :cond_41
    return v2

    :cond_42
    :goto_42
    return v1

    :cond_43
    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv/xsd_util/XmlChars;->isCompatibilityChar(C)Z

    move-result v0

    if-nez v0, :cond_52

    const/16 v0, 0x20dd

    if-lt p0, v0, :cond_51

    const/16 v0, 0x20e0

    if-le p0, v0, :cond_52

    :cond_51
    return v1

    :cond_52
    return v2
.end method

.method private static isLetter2(C)Z
    .registers 5

    const/16 v0, 0x61

    const/4 v1, 0x1

    if-lt p0, v0, :cond_a

    const/16 v0, 0x7a

    if-gt p0, v0, :cond_a

    return v1

    :cond_a
    const/16 v0, 0x3e

    const/4 v2, 0x0

    if-ne p0, v0, :cond_10

    return v2

    :cond_10
    const/16 v0, 0x41

    if-lt p0, v0, :cond_19

    const/16 v0, 0x5a

    if-gt p0, v0, :cond_19

    return v1

    :cond_19
    invoke-static {p0}, Ljava/lang/Character;->getType(C)I

    move-result v0

    const/16 v3, 0x10

    if-eq v0, v3, :cond_3f

    packed-switch v0, :pswitch_data_46

    const/16 v0, 0x387

    if-eq p0, v0, :cond_2e

    const/16 v0, 0x212e

    if-ne p0, v0, :cond_2d

    goto :goto_2e

    :cond_2d
    return v2

    :cond_2e
    :goto_2e
    return v1

    :pswitch_2f
    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv/xsd_util/XmlChars;->isCompatibilityChar(C)Z

    move-result v0

    if-nez v0, :cond_3e

    const/16 v0, 0x20dd

    if-lt p0, v0, :cond_3d

    const/16 v0, 0x20e0

    if-le p0, v0, :cond_3e

    :cond_3d
    return v1

    :cond_3e
    return v2

    :cond_3f
    const/16 v0, 0x6dd

    if-ne p0, v0, :cond_44

    return v1

    :cond_44
    return v2

    nop

    :pswitch_data_46
    .packed-switch 0x1
        :pswitch_2f
        :pswitch_2f
        :pswitch_2f
        :pswitch_2f
        :pswitch_2f
        :pswitch_2f
        :pswitch_2f
        :pswitch_2f
        :pswitch_2f
        :pswitch_2f
    .end packed-switch
.end method

.method public static isNCNameChar(C)Z
    .registers 2

    const/16 v0, 0x3a

    if-eq p0, v0, :cond_c

    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv/xsd_util/XmlChars;->isNameChar(C)Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public static isNameChar(C)Z
    .registers 4

    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv/xsd_util/XmlChars;->isLetter2(C)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    :cond_8
    const/16 v0, 0x3e

    const/4 v2, 0x0

    if-ne p0, v0, :cond_e

    return v2

    :cond_e
    const/16 v0, 0x2e

    if-eq p0, v0, :cond_26

    const/16 v0, 0x2d

    if-eq p0, v0, :cond_26

    const/16 v0, 0x5f

    if-eq p0, v0, :cond_26

    const/16 v0, 0x3a

    if-eq p0, v0, :cond_26

    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv/xsd_util/XmlChars;->isExtender(C)Z

    move-result p0

    if-eqz p0, :cond_25

    goto :goto_26

    :cond_25
    return v2

    :cond_26
    :goto_26
    return v1
.end method

.method public static isSpace(C)Z
    .registers 2

    const/16 v0, 0x20

    if-eq p0, v0, :cond_13

    const/16 v0, 0x9

    if-eq p0, v0, :cond_13

    const/16 v0, 0xa

    if-eq p0, v0, :cond_13

    const/16 v0, 0xd

    if-ne p0, v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    return p0

    :cond_13
    :goto_13
    const/4 p0, 0x1

    return p0
.end method
