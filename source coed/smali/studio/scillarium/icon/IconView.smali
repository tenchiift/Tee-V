###### Class studio.scillarium.icon.IconView (studio.scillarium.icon.IconView)
.class public final Lstudio/scillarium/icon/IconView;
.super Landroidx/appcompat/widget/AppCompatImageView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x4

    invoke-direct {p0, p1, p2, v0}, Lstudio/scillarium/icon/IconView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_5

    const/4 p2, 0x0

    :cond_5
    const/4 p3, 0x0

    invoke-direct {p0, p1, p2, p3}, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    sget-object p1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    return-void
.end method


# virtual methods
.method public final setIcon-gaSuzFI(Lgg/a;)V
    .registers 5

    if-nez p1, :cond_3

    goto :goto_d

    :cond_3
    iget v0, p1, Lgg/a;->a:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_d

    const p1, 0x7f08020e

    goto/16 :goto_5c1

    :cond_d
    :goto_d
    if-nez p1, :cond_10

    goto :goto_1a

    :cond_10
    iget v0, p1, Lgg/a;->a:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1a

    const p1, 0x7f080213

    goto/16 :goto_5c1

    :cond_1a
    :goto_1a
    if-nez p1, :cond_1d

    goto :goto_27

    :cond_1d
    iget v0, p1, Lgg/a;->a:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_27

    const p1, 0x7f080302

    goto/16 :goto_5c1

    :cond_27
    :goto_27
    if-nez p1, :cond_2a

    goto :goto_34

    :cond_2a
    iget v0, p1, Lgg/a;->a:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_34

    const p1, 0x7f080304

    goto/16 :goto_5c1

    :cond_34
    :goto_34
    if-nez p1, :cond_37

    goto :goto_41

    :cond_37
    iget v0, p1, Lgg/a;->a:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_41

    const p1, 0x7f080305

    goto/16 :goto_5c1

    :cond_41
    :goto_41
    if-nez p1, :cond_44

    goto :goto_4e

    :cond_44
    iget v0, p1, Lgg/a;->a:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_4e

    const p1, 0x7f080306

    goto/16 :goto_5c1

    :cond_4e
    :goto_4e
    if-nez p1, :cond_51

    goto :goto_5b

    :cond_51
    iget v0, p1, Lgg/a;->a:I

    const/4 v1, 0x7

    if-ne v0, v1, :cond_5b

    const p1, 0x7f080307

    goto/16 :goto_5c1

    :cond_5b
    :goto_5b
    if-nez p1, :cond_5e

    goto :goto_69

    :cond_5e
    iget v0, p1, Lgg/a;->a:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_69

    const p1, 0x7f080308

    goto/16 :goto_5c1

    :cond_69
    :goto_69
    if-nez p1, :cond_6c

    goto :goto_77

    :cond_6c
    iget v0, p1, Lgg/a;->a:I

    const/16 v1, 0x9

    if-ne v0, v1, :cond_77

    const p1, 0x7f080309

    goto/16 :goto_5c1

    :cond_77
    :goto_77
    if-nez p1, :cond_7a

    goto :goto_85

    :cond_7a
    iget v0, p1, Lgg/a;->a:I

    const/16 v1, 0xa

    if-ne v0, v1, :cond_85

    const p1, 0x7f08030a

    goto/16 :goto_5c1

    :cond_85
    :goto_85
    if-nez p1, :cond_88

    goto :goto_93

    :cond_88
    iget v0, p1, Lgg/a;->a:I

    const/16 v1, 0xb

    if-ne v0, v1, :cond_93

    const p1, 0x7f08030b

    goto/16 :goto_5c1

    :cond_93
    :goto_93
    if-nez p1, :cond_96

    goto :goto_a1

    :cond_96
    iget v0, p1, Lgg/a;->a:I

    const/16 v1, 0xc

    if-ne v0, v1, :cond_a1

    const p1, 0x7f080303

    goto/16 :goto_5c1

    :cond_a1
    :goto_a1
    if-nez p1, :cond_a4

    goto :goto_af

    :cond_a4
    iget v0, p1, Lgg/a;->a:I

    const/16 v1, 0xd

    if-ne v0, v1, :cond_af

    const p1, 0x7f08022a

    goto/16 :goto_5c1

    :cond_af
    :goto_af
    if-nez p1, :cond_b2

    goto :goto_bd

    :cond_b2
    iget v0, p1, Lgg/a;->a:I

    const/16 v1, 0xe

    if-ne v0, v1, :cond_bd

    const p1, 0x7f08025c

    goto/16 :goto_5c1

    :cond_bd
    :goto_bd
    if-nez p1, :cond_c0

    goto :goto_cb

    :cond_c0
    iget v0, p1, Lgg/a;->a:I

    const/16 v1, 0xf

    if-ne v0, v1, :cond_cb

    const p1, 0x7f08032c

    goto/16 :goto_5c1

    :cond_cb
    :goto_cb
    if-nez p1, :cond_ce

    goto :goto_d9

    :cond_ce
    iget v0, p1, Lgg/a;->a:I

    const/16 v1, 0x10

    if-ne v0, v1, :cond_d9

    const p1, 0x7f080314

    goto/16 :goto_5c1

    :cond_d9
    :goto_d9
    if-nez p1, :cond_dc

    goto :goto_e7

    :cond_dc
    iget v0, p1, Lgg/a;->a:I

    const/16 v1, 0x11

    if-ne v0, v1, :cond_e7

    const p1, 0x7f08026a

    goto/16 :goto_5c1

    :cond_e7
    :goto_e7
    if-nez p1, :cond_ea

    goto :goto_f5

    :cond_ea
    iget v0, p1, Lgg/a;->a:I

    const/16 v1, 0x12

    if-ne v0, v1, :cond_f5

    const p1, 0x7f080214

    goto/16 :goto_5c1

    :cond_f5
    :goto_f5
    if-nez p1, :cond_f8

    goto :goto_103

    :cond_f8
    iget v0, p1, Lgg/a;->a:I

    const/16 v1, 0x13

    if-ne v0, v1, :cond_103

    const p1, 0x7f08021d

    goto/16 :goto_5c1

    :cond_103
    :goto_103
    if-nez p1, :cond_106

    goto :goto_111

    :cond_106
    iget v0, p1, Lgg/a;->a:I

    const/16 v1, 0x14

    if-ne v0, v1, :cond_111

    const p1, 0x7f08021f

    goto/16 :goto_5c1

    :cond_111
    :goto_111
    if-nez p1, :cond_114

    goto :goto_11f

    :cond_114
    iget v0, p1, Lgg/a;->a:I

    const/16 v1, 0x15

    if-ne v0, v1, :cond_11f

    const p1, 0x7f08026c

    goto/16 :goto_5c1

    :cond_11f
    :goto_11f
    if-nez p1, :cond_122

    goto :goto_12d

    :cond_122
    iget v0, p1, Lgg/a;->a:I

    const/16 v1, 0x16

    if-ne v0, v1, :cond_12d

    const p1, 0x7f080224

    goto/16 :goto_5c1

    :cond_12d
    :goto_12d
    if-nez p1, :cond_130

    goto :goto_13b

    :cond_130
    iget v0, p1, Lgg/a;->a:I

    const/16 v1, 0x17

    if-ne v0, v1, :cond_13b

    const p1, 0x7f080222

    goto/16 :goto_5c1

    :cond_13b
    :goto_13b
    if-nez p1, :cond_13e

    goto :goto_149

    :cond_13e
    iget v0, p1, Lgg/a;->a:I

    const/16 v1, 0x18

    if-ne v0, v1, :cond_149

    const p1, 0x7f080225

    goto/16 :goto_5c1

    :cond_149
    :goto_149
    if-nez p1, :cond_14c

    goto :goto_157

    :cond_14c
    iget v0, p1, Lgg/a;->a:I

    const/16 v1, 0x19

    if-ne v0, v1, :cond_157

    const p1, 0x7f08026d

    goto/16 :goto_5c1

    :cond_157
    :goto_157
    if-nez p1, :cond_15a

    goto :goto_165

    :cond_15a
    iget v0, p1, Lgg/a;->a:I

    const/16 v1, 0x1a

    if-ne v0, v1, :cond_165

    const p1, 0x7f080221

    goto/16 :goto_5c1

    :cond_165
    :goto_165
    if-nez p1, :cond_168

    goto :goto_173

    :cond_168
    iget v0, p1, Lgg/a;->a:I

    const/16 v1, 0x1b

    if-ne v0, v1, :cond_173

    const p1, 0x7f080266

    goto/16 :goto_5c1

    :cond_173
    :goto_173
    if-nez p1, :cond_176

    goto :goto_181

    :cond_176
    iget v0, p1, Lgg/a;->a:I

    const/16 v1, 0x1c

    if-ne v0, v1, :cond_181

    const p1, 0x7f080267

    goto/16 :goto_5c1

    :cond_181
    :goto_181
    if-nez p1, :cond_184

    goto :goto_18f

    :cond_184
    iget v0, p1, Lgg/a;->a:I

    const/16 v1, 0x1d

    if-ne v0, v1, :cond_18f

    const p1, 0x7f080268

    goto/16 :goto_5c1

    :cond_18f
    :goto_18f
    if-nez p1, :cond_192

    goto :goto_19d

    :cond_192
    iget v0, p1, Lgg/a;->a:I

    const/16 v1, 0x1e

    if-ne v0, v1, :cond_19d

    const p1, 0x7f080209

    goto/16 :goto_5c1

    :cond_19d
    :goto_19d
    if-nez p1, :cond_1a0

    goto :goto_1ab

    :cond_1a0
    iget v0, p1, Lgg/a;->a:I

    const/16 v1, 0x1f

    if-ne v0, v1, :cond_1ab

    const p1, 0x7f080235

    goto/16 :goto_5c1

    :cond_1ab
    :goto_1ab
    if-nez p1, :cond_1ae

    goto :goto_1b9

    :cond_1ae
    iget v0, p1, Lgg/a;->a:I

    const/16 v1, 0x20

    if-ne v0, v1, :cond_1b9

    const p1, 0x7f08032a

    goto/16 :goto_5c1

    :cond_1b9
    :goto_1b9
    if-nez p1, :cond_1bc

    goto :goto_1c7

    :cond_1bc
    iget v0, p1, Lgg/a;->a:I

    const/16 v1, 0x21

    if-ne v0, v1, :cond_1c7

    const p1, 0x7f08032b

    goto/16 :goto_5c1

    :cond_1c7
    :goto_1c7
    if-nez p1, :cond_1ca

    goto :goto_1d5

    :cond_1ca
    iget v0, p1, Lgg/a;->a:I

    const/16 v1, 0x22

    if-ne v0, v1, :cond_1d5

    const p1, 0x7f08030d

    goto/16 :goto_5c1

    :cond_1d5
    :goto_1d5
    if-nez p1, :cond_1d8

    goto :goto_1e3

    :cond_1d8
    iget v0, p1, Lgg/a;->a:I

    const/16 v1, 0x23

    if-ne v0, v1, :cond_1e3

    const p1, 0x7f08033b

    goto/16 :goto_5c1

    :cond_1e3
    :goto_1e3
    const v0, 0x7f08021c

    if-nez p1, :cond_1e9

    goto :goto_1f4

    :cond_1e9
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x24

    if-ne v1, v2, :cond_1f4

    :cond_1ef
    :goto_1ef
    const p1, 0x7f08021c

    goto/16 :goto_5c1

    :cond_1f4
    :goto_1f4
    if-nez p1, :cond_1f7

    goto :goto_202

    :cond_1f7
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x25

    if-ne v1, v2, :cond_202

    const p1, 0x7f080315

    goto/16 :goto_5c1

    :cond_202
    :goto_202
    if-nez p1, :cond_205

    goto :goto_210

    :cond_205
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x26

    if-ne v1, v2, :cond_210

    const p1, 0x7f080260

    goto/16 :goto_5c1

    :cond_210
    :goto_210
    if-nez p1, :cond_213

    goto :goto_21e

    :cond_213
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x27

    if-ne v1, v2, :cond_21e

    const p1, 0x7f08022e

    goto/16 :goto_5c1

    :cond_21e
    :goto_21e
    if-nez p1, :cond_221

    goto :goto_22c

    :cond_221
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x28

    if-ne v1, v2, :cond_22c

    const p1, 0x7f080210

    goto/16 :goto_5c1

    :cond_22c
    :goto_22c
    if-nez p1, :cond_22f

    goto :goto_23a

    :cond_22f
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x29

    if-ne v1, v2, :cond_23a

    const p1, 0x7f080232

    goto/16 :goto_5c1

    :cond_23a
    :goto_23a
    if-nez p1, :cond_23d

    goto :goto_248

    :cond_23d
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x2a

    if-ne v1, v2, :cond_248

    const p1, 0x7f080312

    goto/16 :goto_5c1

    :cond_248
    :goto_248
    if-nez p1, :cond_24b

    goto :goto_256

    :cond_24b
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x2b

    if-ne v1, v2, :cond_256

    const p1, 0x7f08022f

    goto/16 :goto_5c1

    :cond_256
    :goto_256
    if-nez p1, :cond_259

    goto :goto_264

    :cond_259
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x2c

    if-ne v1, v2, :cond_264

    const p1, 0x7f080262

    goto/16 :goto_5c1

    :cond_264
    :goto_264
    if-nez p1, :cond_267

    goto :goto_272

    :cond_267
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x2d

    if-ne v1, v2, :cond_272

    const p1, 0x7f080269

    goto/16 :goto_5c1

    :cond_272
    :goto_272
    if-nez p1, :cond_275

    goto :goto_280

    :cond_275
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x2e

    if-ne v1, v2, :cond_280

    const p1, 0x7f080316

    goto/16 :goto_5c1

    :cond_280
    :goto_280
    if-nez p1, :cond_283

    goto :goto_28e

    :cond_283
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x2f

    if-ne v1, v2, :cond_28e

    const p1, 0x7f080263

    goto/16 :goto_5c1

    :cond_28e
    :goto_28e
    if-nez p1, :cond_291

    goto :goto_29c

    :cond_291
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x30

    if-ne v1, v2, :cond_29c

    const p1, 0x7f080257

    goto/16 :goto_5c1

    :cond_29c
    :goto_29c
    if-nez p1, :cond_29f

    goto :goto_2aa

    :cond_29f
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x31

    if-ne v1, v2, :cond_2aa

    const p1, 0x7f08025a

    goto/16 :goto_5c1

    :cond_2aa
    :goto_2aa
    if-nez p1, :cond_2ad

    goto :goto_2b8

    :cond_2ad
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x32

    if-ne v1, v2, :cond_2b8

    const p1, 0x7f080258

    goto/16 :goto_5c1

    :cond_2b8
    :goto_2b8
    if-nez p1, :cond_2bb

    goto :goto_2c6

    :cond_2bb
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x33

    if-ne v1, v2, :cond_2c6

    const p1, 0x7f080259

    goto/16 :goto_5c1

    :cond_2c6
    :goto_2c6
    if-nez p1, :cond_2c9

    goto :goto_2d4

    :cond_2c9
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x34

    if-ne v1, v2, :cond_2d4

    const p1, 0x7f080212

    goto/16 :goto_5c1

    :cond_2d4
    :goto_2d4
    if-nez p1, :cond_2d7

    goto :goto_2e2

    :cond_2d7
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x35

    if-ne v1, v2, :cond_2e2

    const p1, 0x7f080211

    goto/16 :goto_5c1

    :cond_2e2
    :goto_2e2
    if-nez p1, :cond_2e5

    goto :goto_2f0

    :cond_2e5
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x36

    if-ne v1, v2, :cond_2f0

    const p1, 0x7f080236

    goto/16 :goto_5c1

    :cond_2f0
    :goto_2f0
    if-nez p1, :cond_2f3

    goto :goto_2fe

    :cond_2f3
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x37

    if-ne v1, v2, :cond_2fe

    const p1, 0x7f080261

    goto/16 :goto_5c1

    :cond_2fe
    :goto_2fe
    if-nez p1, :cond_301

    goto :goto_30c

    :cond_301
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x38

    if-ne v1, v2, :cond_30c

    const p1, 0x7f080234

    goto/16 :goto_5c1

    :cond_30c
    :goto_30c
    if-nez p1, :cond_30f

    goto :goto_31a

    :cond_30f
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x39

    if-ne v1, v2, :cond_31a

    const p1, 0x7f080311

    goto/16 :goto_5c1

    :cond_31a
    :goto_31a
    if-nez p1, :cond_31d

    goto :goto_328

    :cond_31d
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x3a

    if-ne v1, v2, :cond_328

    const p1, 0x7f080278

    goto/16 :goto_5c1

    :cond_328
    :goto_328
    if-nez p1, :cond_32b

    goto :goto_336

    :cond_32b
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x3b

    if-ne v1, v2, :cond_336

    const p1, 0x7f08033d

    goto/16 :goto_5c1

    :cond_336
    :goto_336
    if-nez p1, :cond_339

    goto :goto_344

    :cond_339
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x3c

    if-ne v1, v2, :cond_344

    const p1, 0x7f080310

    goto/16 :goto_5c1

    :cond_344
    :goto_344
    if-nez p1, :cond_347

    goto :goto_352

    :cond_347
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x3d

    if-ne v1, v2, :cond_352

    const p1, 0x7f080317

    goto/16 :goto_5c1

    :cond_352
    :goto_352
    if-nez p1, :cond_355

    goto :goto_360

    :cond_355
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x3e

    if-ne v1, v2, :cond_360

    const p1, 0x7f08033c

    goto/16 :goto_5c1

    :cond_360
    :goto_360
    if-nez p1, :cond_363

    goto :goto_36e

    :cond_363
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x3f

    if-ne v1, v2, :cond_36e

    const p1, 0x7f08020f

    goto/16 :goto_5c1

    :cond_36e
    :goto_36e
    if-nez p1, :cond_371

    goto :goto_37c

    :cond_371
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x40

    if-ne v1, v2, :cond_37c

    const p1, 0x7f080229

    goto/16 :goto_5c1

    :cond_37c
    :goto_37c
    if-nez p1, :cond_37f

    goto :goto_38a

    :cond_37f
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x41

    if-ne v1, v2, :cond_38a

    const p1, 0x7f08030f

    goto/16 :goto_5c1

    :cond_38a
    :goto_38a
    if-nez p1, :cond_38d

    goto :goto_398

    :cond_38d
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x42

    if-ne v1, v2, :cond_398

    const p1, 0x7f08025d

    goto/16 :goto_5c1

    :cond_398
    :goto_398
    if-nez p1, :cond_39b

    goto :goto_3a6

    :cond_39b
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x43

    if-ne v1, v2, :cond_3a6

    const p1, 0x7f08031b

    goto/16 :goto_5c1

    :cond_3a6
    :goto_3a6
    if-nez p1, :cond_3a9

    goto :goto_3b4

    :cond_3a9
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x44

    if-ne v1, v2, :cond_3b4

    const p1, 0x7f080215

    goto/16 :goto_5c1

    :cond_3b4
    :goto_3b4
    if-nez p1, :cond_3b7

    goto :goto_3c2

    :cond_3b7
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x45

    if-ne v1, v2, :cond_3c2

    const p1, 0x7f08031e

    goto/16 :goto_5c1

    :cond_3c2
    :goto_3c2
    if-nez p1, :cond_3c5

    goto :goto_3d0

    :cond_3c5
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x46

    if-ne v1, v2, :cond_3d0

    const p1, 0x7f08030e

    goto/16 :goto_5c1

    :cond_3d0
    :goto_3d0
    if-nez p1, :cond_3d3

    goto :goto_3de

    :cond_3d3
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x47

    if-ne v1, v2, :cond_3de

    const p1, 0x7f08022b

    goto/16 :goto_5c1

    :cond_3de
    :goto_3de
    if-nez p1, :cond_3e1

    goto :goto_3ec

    :cond_3e1
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x48

    if-ne v1, v2, :cond_3ec

    const p1, 0x7f080320

    goto/16 :goto_5c1

    :cond_3ec
    :goto_3ec
    if-nez p1, :cond_3ef

    goto :goto_3fa

    :cond_3ef
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x49

    if-ne v1, v2, :cond_3fa

    const p1, 0x7f080323

    goto/16 :goto_5c1

    :cond_3fa
    :goto_3fa
    if-nez p1, :cond_3fd

    goto :goto_408

    :cond_3fd
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x4a

    if-ne v1, v2, :cond_408

    const p1, 0x7f080321

    goto/16 :goto_5c1

    :cond_408
    :goto_408
    if-nez p1, :cond_40b

    goto :goto_416

    :cond_40b
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x4b

    if-ne v1, v2, :cond_416

    const p1, 0x7f080322

    goto/16 :goto_5c1

    :cond_416
    :goto_416
    if-nez p1, :cond_419

    goto :goto_424

    :cond_419
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x4c

    if-ne v1, v2, :cond_424

    const p1, 0x7f080313

    goto/16 :goto_5c1

    :cond_424
    :goto_424
    if-nez p1, :cond_427

    goto :goto_432

    :cond_427
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x4d

    if-ne v1, v2, :cond_432

    const p1, 0x7f080329

    goto/16 :goto_5c1

    :cond_432
    :goto_432
    if-nez p1, :cond_435

    goto :goto_440

    :cond_435
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x4e

    if-ne v1, v2, :cond_440

    const p1, 0x7f080328

    goto/16 :goto_5c1

    :cond_440
    :goto_440
    if-nez p1, :cond_443

    goto :goto_44e

    :cond_443
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x4f

    if-ne v1, v2, :cond_44e

    const p1, 0x7f08031a

    goto/16 :goto_5c1

    :cond_44e
    :goto_44e
    if-nez p1, :cond_451

    goto :goto_45c

    :cond_451
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x50

    if-ne v1, v2, :cond_45c

    const p1, 0x7f080300

    goto/16 :goto_5c1

    :cond_45c
    :goto_45c
    if-nez p1, :cond_45f

    goto :goto_46a

    :cond_45f
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x51

    if-ne v1, v2, :cond_46a

    const p1, 0x7f080318

    goto/16 :goto_5c1

    :cond_46a
    :goto_46a
    if-nez p1, :cond_46d

    goto :goto_478

    :cond_46d
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x52

    if-ne v1, v2, :cond_478

    const p1, 0x7f080330

    goto/16 :goto_5c1

    :cond_478
    :goto_478
    if-nez p1, :cond_47b

    goto :goto_486

    :cond_47b
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x53

    if-ne v1, v2, :cond_486

    const p1, 0x7f080331

    goto/16 :goto_5c1

    :cond_486
    :goto_486
    if-nez p1, :cond_489

    goto :goto_494

    :cond_489
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x54

    if-ne v1, v2, :cond_494

    const p1, 0x7f080332

    goto/16 :goto_5c1

    :cond_494
    :goto_494
    if-nez p1, :cond_497

    goto :goto_4a2

    :cond_497
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x55

    if-ne v1, v2, :cond_4a2

    const p1, 0x7f080319

    goto/16 :goto_5c1

    :cond_4a2
    :goto_4a2
    if-nez p1, :cond_4a5

    goto :goto_4b0

    :cond_4a5
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x56

    if-ne v1, v2, :cond_4b0

    const p1, 0x7f080208

    goto/16 :goto_5c1

    :cond_4b0
    :goto_4b0
    if-nez p1, :cond_4b3

    goto :goto_4be

    :cond_4b3
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x57

    if-ne v1, v2, :cond_4be

    const p1, 0x7f08021e

    goto/16 :goto_5c1

    :cond_4be
    :goto_4be
    if-nez p1, :cond_4c1

    goto :goto_4cc

    :cond_4c1
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x58

    if-ne v1, v2, :cond_4cc

    const p1, 0x7f080223

    goto/16 :goto_5c1

    :cond_4cc
    :goto_4cc
    if-nez p1, :cond_4cf

    goto :goto_4da

    :cond_4cf
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x59

    if-ne v1, v2, :cond_4da

    const p1, 0x7f080279

    goto/16 :goto_5c1

    :cond_4da
    :goto_4da
    if-nez p1, :cond_4dd

    goto :goto_4e8

    :cond_4dd
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x5a

    if-ne v1, v2, :cond_4e8

    const p1, 0x7f08031f

    goto/16 :goto_5c1

    :cond_4e8
    :goto_4e8
    if-nez p1, :cond_4eb

    goto :goto_4f6

    :cond_4eb
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x5b

    if-ne v1, v2, :cond_4f6

    const p1, 0x7f080271

    goto/16 :goto_5c1

    :cond_4f6
    :goto_4f6
    if-nez p1, :cond_4f9

    goto :goto_504

    :cond_4f9
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x5c

    if-ne v1, v2, :cond_504

    const p1, 0x7f08032e

    goto/16 :goto_5c1

    :cond_504
    :goto_504
    if-nez p1, :cond_507

    goto :goto_512

    :cond_507
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x5d

    if-ne v1, v2, :cond_512

    const p1, 0x7f08032d

    goto/16 :goto_5c1

    :cond_512
    :goto_512
    if-nez p1, :cond_515

    goto :goto_520

    :cond_515
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x5e

    if-ne v1, v2, :cond_520

    const p1, 0x7f080228

    goto/16 :goto_5c1

    :cond_520
    :goto_520
    if-nez p1, :cond_523

    goto :goto_52e

    :cond_523
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x5f

    if-ne v1, v2, :cond_52e

    const p1, 0x7f080265

    goto/16 :goto_5c1

    :cond_52e
    :goto_52e
    if-nez p1, :cond_531

    goto :goto_53c

    :cond_531
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x60

    if-ne v1, v2, :cond_53c

    const p1, 0x7f080301

    goto/16 :goto_5c1

    :cond_53c
    :goto_53c
    if-nez p1, :cond_53f

    goto :goto_54a

    :cond_53f
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x61

    if-ne v1, v2, :cond_54a

    const p1, 0x7f08025e

    goto/16 :goto_5c1

    :cond_54a
    :goto_54a
    if-nez p1, :cond_54d

    goto :goto_558

    :cond_54d
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x62

    if-ne v1, v2, :cond_558

    const p1, 0x7f08025f

    goto/16 :goto_5c1

    :cond_558
    :goto_558
    if-nez p1, :cond_55b

    goto :goto_566

    :cond_55b
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x63

    if-ne v1, v2, :cond_566

    const p1, 0x7f080327

    goto/16 :goto_5c1

    :cond_566
    :goto_566
    if-nez p1, :cond_569

    goto :goto_573

    :cond_569
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x64

    if-ne v1, v2, :cond_573

    const p1, 0x7f080326

    goto :goto_5c1

    :cond_573
    :goto_573
    if-nez p1, :cond_576

    goto :goto_580

    :cond_576
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x65

    if-ne v1, v2, :cond_580

    const p1, 0x7f08026b

    goto :goto_5c1

    :cond_580
    :goto_580
    if-nez p1, :cond_583

    goto :goto_58d

    :cond_583
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x66

    if-ne v1, v2, :cond_58d

    const p1, 0x7f080324

    goto :goto_5c1

    :cond_58d
    :goto_58d
    if-nez p1, :cond_590

    goto :goto_59a

    :cond_590
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x67

    if-ne v1, v2, :cond_59a

    const p1, 0x7f080233

    goto :goto_5c1

    :cond_59a
    :goto_59a
    if-nez p1, :cond_59d

    goto :goto_5a7

    :cond_59d
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x68

    if-ne v1, v2, :cond_5a7

    const p1, 0x7f08025b

    goto :goto_5c1

    :cond_5a7
    :goto_5a7
    if-nez p1, :cond_5aa

    goto :goto_5b4

    :cond_5aa
    iget v1, p1, Lgg/a;->a:I

    const/16 v2, 0x69

    if-ne v1, v2, :cond_5b4

    const p1, 0x7f08031c

    goto :goto_5c1

    :cond_5b4
    :goto_5b4
    if-nez p1, :cond_5b8

    goto/16 :goto_1ef

    :cond_5b8
    iget p1, p1, Lgg/a;->a:I

    const/16 v1, 0x6a

    if-ne p1, v1, :cond_1ef

    const p1, 0x7f080325

    :goto_5c1
    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    return-void
.end method
