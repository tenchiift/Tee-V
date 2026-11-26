###### Class ba.a (ba.a)
.class public final Lba/a;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/util/HashMap;

.field public final b:Ljava/util/HashMap;

.field public final c:Ljava/util/HashMap;

.field public final d:Ljava/util/ArrayList;

.field public final e:Ljava/util/ArrayList;

.field public f:Landroid/content/Context;

.field public g:Landroid/content/Intent;

.field public h:Lba/a$a;

.field public final i:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lba/a;->a:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lba/a;->b:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lba/a;->c:Ljava/util/HashMap;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lba/a;->d:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lba/a;->e:Ljava/util/ArrayList;

    const-string v0, "verify_match_property"

    iput-object v0, p0, Lba/a;->i:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    iget-object v0, p0, Lba/a;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    const/4 v2, 0x0

    if-nez v1, :cond_10

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object v1

    goto :goto_2a

    :cond_10
    array-length v3, v1

    const/4 v4, 0x0

    :goto_12
    if-ge v4, v3, :cond_20

    aget-object v5, v1, v4

    invoke-static {v5, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1d

    goto :goto_2a

    :cond_1d
    add-int/lit8 v4, v4, 0x1

    goto :goto_12

    :cond_20
    add-int/lit8 v4, v3, 0x1

    new-array v4, v4, [Ljava/lang/String;

    invoke-static {v1, v2, v4, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    aput-object p2, v4, v3

    move-object v1, v4

    :goto_2a
    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p2, p0, Lba/a;->c:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p2, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final b()Ljava/lang/String;
    .registers 33

    move-object/from16 v1, p0

    iget-object v2, v1, Lba/a;->f:Landroid/content/Context;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v0, "com.huawei.appgallery.fingerprint_signature"

    const-string v3, "com.huawei.appgallery.sign_certchain"

    iget-object v4, v1, Lba/a;->b:Ljava/util/HashMap;

    invoke-virtual {v4, v0, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, v1, Lba/a;->g:Landroid/content/Intent;

    iget-object v3, v1, Lba/a;->h:Lba/a$a;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    sget-object v8, Lba/a$a;->b:Lba/a$a;

    sget-object v9, Lba/a$a;->a:Lba/a$a;

    if-nez v3, :cond_40

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    :cond_3b
    invoke-virtual {v5, v0, v6}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    goto :goto_4d

    :cond_40
    if-ne v3, v9, :cond_47

    invoke-virtual {v5, v0, v6}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    goto :goto_4d

    :cond_47
    if-ne v3, v8, :cond_3b

    invoke-virtual {v5, v0, v6}, Landroid/content/pm/PackageManager;->queryBroadcastReceivers(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    :goto_4d
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v10

    const-string v12, ""

    const/4 v13, 0x1

    if-nez v10, :cond_5a

    move-object v15, v7

    :cond_57
    const/4 v9, 0x0

    goto/16 :goto_60a

    :cond_5a
    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    const-string v14, "MatchAppFinder"

    if-eqz v10, :cond_67

    sget-object v10, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    const/16 v16, 0x0

    goto :goto_99

    :cond_67
    const-string v10, "android.os.SystemProperties"

    :try_start_69
    invoke-static {v10}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v10
    :try_end_6d
    .catch Ljava/lang/ClassNotFoundException; {:try_start_69 .. :try_end_6d} :catch_92
    .catch Ljava/lang/Exception; {:try_start_69 .. :try_end_6d} :catch_87

    const-string v15, "get"

    const/16 v16, 0x0

    :try_start_71
    new-array v6, v13, [Ljava/lang/Class;

    const-class v17, Ljava/lang/String;

    aput-object v17, v6, v16

    invoke-virtual {v10, v15, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v10, v13, [Ljava/lang/Object;

    aput-object v7, v10, v16

    invoke-virtual {v6, v7, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;
    :try_end_85
    .catch Ljava/lang/ClassNotFoundException; {:try_start_71 .. :try_end_85} :catch_94
    .catch Ljava/lang/Exception; {:try_start_71 .. :try_end_85} :catch_89

    move-object v10, v6

    goto :goto_99

    :catch_87
    const/16 v16, 0x0

    :catch_89
    sget-object v6, Lda/b;->b:Lda/b;

    const-string v10, "getSystemProperties Exception while getting system property"

    :goto_8d
    invoke-virtual {v6, v14, v10}, Lda/b;->b(Ljava/lang/String;Ljava/lang/String;)V

    move-object v10, v12

    goto :goto_99

    :catch_92
    const/16 v16, 0x0

    :catch_94
    sget-object v6, Lda/b;->b:Lda/b;

    const-string v10, "getSystemProperties ClassNotFoundException"

    goto :goto_8d

    :goto_99
    const-string v6, "skip package "

    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v17

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    :goto_aa
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_57

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    if-eq v3, v9, :cond_c2

    if-ne v3, v8, :cond_bb

    goto :goto_c2

    :cond_bb
    iget-object v7, v0, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v7, v7, Landroid/content/pm/ServiceInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    :goto_bf
    iget-object v7, v7, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    goto :goto_c7

    :cond_c2
    :goto_c2
    iget-object v7, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v7, v7, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    goto :goto_bf

    :goto_c7
    const/16 v11, 0xc0

    :try_start_c9
    invoke-virtual {v5, v7, v11}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v11
    :try_end_cd
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_c9 .. :try_end_cd} :catch_5ee
    .catch Ljava/lang/Exception; {:try_start_c9 .. :try_end_cd} :catch_5c2

    iget-object v13, v11, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-nez v13, :cond_ea

    sget-object v0, Lda/b;->b:Lda/b;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " for ApplicationInfo is null"

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v14, v7}, Lda/b;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_e7
    const/4 v7, 0x0

    const/4 v13, 0x1

    goto :goto_aa

    :cond_ea
    iget-object v13, v11, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    move-object/from16 v22, v2

    if-eqz v13, :cond_f3

    array-length v2, v13

    if-gtz v2, :cond_102

    :cond_f3
    move-object/from16 v23, v3

    move-object/from16 v25, v4

    move-object/from16 v24, v5

    move-object/from16 v28, v8

    move-object/from16 v29, v9

    move-object/from16 v30, v10

    const/4 v9, 0x0

    goto/16 :goto_5b5

    :cond_102
    aget-object v2, v13, v16

    invoke-virtual {v2}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v2

    array-length v13, v2

    if-nez v13, :cond_124

    sget-object v0, Lda/b;->b:Lda/b;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " for sign is empty"

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v14, v2}, Lda/b;->b(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v2, v22

    goto :goto_e7

    :cond_124
    :try_start_124
    const-string v13, "SHA-256"

    invoke-static {v13}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v13

    invoke-virtual {v13, v2}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v2
    :try_end_12e
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_124 .. :try_end_12e} :catch_591

    new-instance v13, Ljava/lang/String;

    move-object/from16 v23, v3

    array-length v3, v2

    move-object/from16 v24, v2

    shl-int/lit8 v2, v3, 0x1

    new-array v2, v2, [C

    move-object/from16 v25, v4

    const/4 v4, 0x0

    const/16 v26, 0x0

    :goto_13e
    if-ge v4, v3, :cond_15f

    add-int/lit8 v27, v26, 0x1

    move/from16 v28, v3

    aget-byte v3, v24, v4

    move/from16 v29, v4

    and-int/lit16 v4, v3, 0xf0

    ushr-int/lit8 v4, v4, 0x4

    sget-object v30, Lca/b;->a:[C

    aget-char v4, v30, v4

    aput-char v4, v2, v26

    add-int/lit8 v26, v26, 0x2

    and-int/lit8 v3, v3, 0xf

    aget-char v3, v30, v3

    aput-char v3, v2, v27

    add-int/lit8 v4, v29, 0x1

    move/from16 v3, v28

    goto :goto_13e

    :cond_15f
    invoke-direct {v13, v2}, Ljava/lang/String;-><init>([C)V

    iget v2, v0, Landroid/content/pm/ResolveInfo;->priority:I

    iget-object v0, v11, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v3, v0, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    if-nez v3, :cond_176

    move-object/from16 v24, v5

    move-object/from16 v28, v8

    move-object/from16 v29, v9

    move-object/from16 v30, v10

    :goto_172
    const/4 v8, 0x0

    const/4 v9, 0x0

    goto/16 :goto_577

    :cond_176
    iget-object v0, v1, Lba/a;->i:Ljava/lang/String;

    invoke-virtual {v3, v0}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_19f

    invoke-virtual {v3, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19d

    sget-object v0, Lda/b;->b:Lda/b;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v11, "matchProp is 1, MetaDataKey is "

    invoke-direct {v4, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v14, v4}, Lda/b;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v4, 0x1

    goto :goto_1a0

    :cond_19d
    const/4 v4, -0x1

    goto :goto_1a0

    :cond_19f
    const/4 v4, 0x0

    :goto_1a0
    invoke-virtual/range {v25 .. v25}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_1a8
    :goto_1a8
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_47e

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v24

    move-object/from16 v26, v0

    move-object/from16 v0, v24

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v3, v0}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1d0

    invoke-interface/range {v26 .. v26}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v3, v0}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a8

    :cond_1d0
    invoke-interface/range {v26 .. v26}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface/range {v26 .. v26}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v24

    move/from16 v26, v2

    move-object/from16 v2, v24

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v3, v0}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result v24

    if-eqz v24, :cond_1ec

    invoke-virtual {v3, v2}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result v24

    if-nez v24, :cond_1f6

    :cond_1ec
    move-object/from16 v24, v5

    move-object/from16 v28, v8

    move-object/from16 v29, v9

    move-object/from16 v30, v10

    goto/16 :goto_442

    :cond_1f6
    move-object/from16 v24, v5

    const-string v5, "&"

    invoke-static {v7, v5, v13}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v27

    invoke-virtual {v3, v2}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "X509CertUtil"

    invoke-static/range {v27 .. v27}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v28

    if-nez v28, :cond_214

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v28

    if-eqz v28, :cond_21c

    :cond_214
    move-object/from16 v28, v8

    move-object/from16 v29, v9

    move-object/from16 v30, v10

    goto/16 :goto_42f

    :cond_21c
    move-object/from16 v28, v8

    :try_start_21e
    new-instance v8, Lorg/json/JSONArray;

    invoke-direct {v8, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v0
    :try_end_227
    .catch Lorg/json/JSONException; {:try_start_21e .. :try_end_227} :catch_253

    move-object/from16 v29, v9

    const/4 v9, 0x1

    if-gt v0, v9, :cond_235

    :try_start_22c
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    move-object/from16 v30, v10

    goto :goto_270

    :catch_231
    move-exception v0

    :goto_232
    move-object/from16 v30, v10

    goto :goto_257

    :cond_235
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v9

    invoke-direct {v0, v9}, Ljava/util/ArrayList;-><init>(I)V
    :try_end_23e
    .catch Lorg/json/JSONException; {:try_start_22c .. :try_end_23e} :catch_231

    move-object/from16 v30, v10

    const/4 v9, 0x0

    :goto_241
    :try_start_241
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v9, v10, :cond_270

    invoke-virtual {v8, v9}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_24e
    .catch Lorg/json/JSONException; {:try_start_241 .. :try_end_24e} :catch_251

    add-int/lit8 v9, v9, 0x1

    goto :goto_241

    :catch_251
    move-exception v0

    goto :goto_257

    :catch_253
    move-exception v0

    move-object/from16 v29, v9

    goto :goto_232

    :goto_257
    sget-object v8, Lda/b;->b:Lda/b;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "Failed to getCertChain: "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v2, v0}, Lda/b;->b(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    :cond_270
    :goto_270
    if-nez v0, :cond_280

    sget-object v0, Lda/b;->b:Lda/b;

    const-string v8, "base64 CertChain is null."

    invoke-virtual {v0, v8}, Lda/b;->d(Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v8, v0

    goto :goto_2ab

    :cond_280
    new-instance v8, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_28d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_2ab

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-static {v9}, Lca/c;->a(Ljava/lang/String;)Ljava/security/cert/X509Certificate;

    move-result-object v9

    if-nez v9, :cond_2a7

    sget-object v9, Lda/b;->b:Lda/b;

    const-string v10, "Failed to get cert from CertChain"

    invoke-virtual {v9, v2, v10}, Lda/b;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_28d

    :cond_2a7
    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_28d

    :cond_2ab
    :goto_2ab
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_2bb

    sget-object v0, Lda/b;->b:Lda/b;

    const-string v2, "certChain is empty"

    :goto_2b5
    invoke-virtual {v0, v14, v2}, Lda/b;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v9, 0x0

    goto/16 :goto_435

    :cond_2bb
    invoke-virtual/range {v22 .. v22}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    :try_start_2bf
    invoke-virtual/range {v22 .. v22}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v9

    const/16 v10, 0x80

    invoke-virtual {v0, v9, v10}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0
    :try_end_2c9
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_2bf .. :try_end_2c9} :catch_2cc
    .catch Ljava/lang/Exception; {:try_start_2bf .. :try_end_2c9} :catch_2ca

    goto :goto_2dc

    :catch_2ca
    move-exception v0

    goto :goto_2ce

    :catch_2cc
    move-exception v0

    goto :goto_2d6

    :goto_2ce
    sget-object v9, Lda/b;->b:Lda/b;

    const-string v10, "PackageInfo with Exception:"

    :goto_2d2
    invoke-virtual {v9, v0, v2, v10}, Lda/b;->a(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2db

    :goto_2d6
    sget-object v9, Lda/b;->b:Lda/b;

    const-string v10, "PackageInfo with NameNotFoundException:"

    goto :goto_2d2

    :goto_2db
    const/4 v0, 0x0

    :goto_2dc
    if-eqz v0, :cond_301

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    if-nez v0, :cond_2eb

    sget-object v0, Lda/b;->b:Lda/b;

    const-string v9, "failed getCBGRootCA metaData is null"

    :goto_2e6
    invoke-virtual {v0, v2, v9}, Lda/b;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    goto :goto_306

    :cond_2eb
    const-string v9, "componentverify_ag_cbg_root"

    invoke-virtual {v0, v9}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_2fc

    sget-object v0, Lda/b;->b:Lda/b;

    const-string v9, "failed getCBGRootCA sdkCbgRoot is null"

    goto :goto_2e6

    :cond_2fc
    invoke-static {v0}, Lca/c;->a(Ljava/lang/String;)Ljava/security/cert/X509Certificate;

    move-result-object v0

    goto :goto_306

    :cond_301
    sget-object v0, Lda/b;->b:Lda/b;

    const-string v9, "failed getCBGRootCA packageInfo is null"

    goto :goto_2e6

    :goto_306
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v9

    if-nez v9, :cond_30f

    :cond_30c
    :goto_30c
    const/4 v0, 0x0

    goto/16 :goto_3ac

    :cond_30f
    if-nez v0, :cond_319

    sget-object v0, Lda/b;->b:Lda/b;

    const-string v9, "rootCert is null,verify failed "

    invoke-virtual {v0, v2, v9}, Lda/b;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_30c

    :cond_319
    :try_start_319
    invoke-virtual {v0}, Ljava/security/cert/X509Certificate;->checkValidity()V
    :try_end_31c
    .catch Ljava/security/cert/CertificateExpiredException; {:try_start_319 .. :try_end_31c} :catch_390
    .catch Ljava/security/cert/CertificateNotYetValidException; {:try_start_319 .. :try_end_31c} :catch_38e

    invoke-virtual {v0}, Ljava/security/cert/Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v0

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v9

    const/16 v21, 0x1

    add-int/lit8 v9, v9, -0x1

    :goto_328
    if-ltz v9, :cond_362

    invoke-interface {v8, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/security/cert/X509Certificate;

    if-eqz v10, :cond_30c

    :try_start_332
    invoke-virtual {v10, v0}, Ljava/security/cert/Certificate;->verify(Ljava/security/PublicKey;)V

    invoke-virtual {v10}, Ljava/security/cert/X509Certificate;->checkValidity()V

    invoke-virtual {v10}, Ljava/security/cert/Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v0
    :try_end_33c
    .catch Ljava/security/cert/CertificateException; {:try_start_332 .. :try_end_33c} :catch_347
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_332 .. :try_end_33c} :catch_345
    .catch Ljava/security/InvalidKeyException; {:try_start_332 .. :try_end_33c} :catch_343
    .catch Ljava/security/NoSuchProviderException; {:try_start_332 .. :try_end_33c} :catch_341
    .catch Ljava/security/SignatureException; {:try_start_332 .. :try_end_33c} :catch_33f

    add-int/lit8 v9, v9, -0x1

    goto :goto_328

    :catch_33f
    move-exception v0

    goto :goto_348

    :catch_341
    move-exception v0

    goto :goto_348

    :catch_343
    move-exception v0

    goto :goto_348

    :catch_345
    move-exception v0

    goto :goto_348

    :catch_347
    move-exception v0

    :goto_348
    sget-object v9, Lda/b;->b:Lda/b;

    new-instance v10, Ljava/lang/StringBuilder;

    move-object/from16 v31, v0

    const-string v0, "verify failed "

    invoke-direct {v10, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {v31 .. v31}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v2, v0}, Lda/b;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_30c

    :cond_362
    const/4 v9, 0x1

    :goto_363
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v0

    if-ge v9, v0, :cond_38c

    invoke-interface {v8, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/security/cert/X509Certificate;

    if-nez v0, :cond_375

    move/from16 v31, v9

    :goto_373
    const/4 v0, 0x0

    goto :goto_386

    :cond_375
    invoke-virtual {v0}, Ljava/security/cert/X509Certificate;->getBasicConstraints()I

    move-result v10

    move/from16 v31, v9

    const/4 v9, -0x1

    if-ne v10, v9, :cond_37f

    goto :goto_373

    :cond_37f
    invoke-virtual {v0}, Ljava/security/cert/X509Certificate;->getKeyUsage()[Z

    move-result-object v0

    const/4 v9, 0x5

    aget-boolean v0, v0, v9

    :goto_386
    if-nez v0, :cond_389

    goto :goto_30c

    :cond_389
    add-int/lit8 v9, v31, 0x1

    goto :goto_363

    :cond_38c
    const/4 v0, 0x1

    goto :goto_3ac

    :catch_38e
    move-exception v0

    goto :goto_391

    :catch_390
    move-exception v0

    :goto_391
    sget-object v9, Lda/b;->b:Lda/b;

    new-instance v10, Ljava/lang/StringBuilder;

    move-object/from16 v31, v0

    const-string v0, "verifyCertChain Exception:"

    invoke-direct {v10, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {v31 .. v31}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v2, v0}, Lda/b;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_30c

    :goto_3ac
    if-nez v0, :cond_3b4

    sget-object v0, Lda/b;->b:Lda/b;

    const-string v2, "failed to verify cert chain"

    goto/16 :goto_2b5

    :cond_3b4
    const/4 v9, 0x0

    invoke-interface {v8, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Ljava/security/cert/X509Certificate;

    const-string v0, "CN"

    const-string v9, "AppGallery Verification"

    invoke-static {v8, v0, v9}, Lca/c;->b(Ljava/security/cert/X509Certificate;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3cc

    sget-object v0, Lda/b;->b:Lda/b;

    const-string v2, "CN is invalid"

    goto/16 :goto_2b5

    :cond_3cc
    const-string v0, "OU"

    const-string v9, "Huawei CBG Cloud Security Signer"

    invoke-static {v8, v0, v9}, Lca/c;->b(Ljava/security/cert/X509Certificate;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3dc

    sget-object v0, Lda/b;->b:Lda/b;

    const-string v2, "OU is invalid"

    goto/16 :goto_2b5

    :cond_3dc
    :try_start_3dc
    const-string v0, "UTF-8"

    invoke-virtual {v5, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0
    :try_end_3e2
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_3dc .. :try_end_3e2} :catch_3e3

    goto :goto_3ec

    :catch_3e3
    move-exception v0

    sget-object v5, Lda/b;->b:Lda/b;

    const-string v9, "checkCertChain UnsupportedEncodingException:"

    invoke-virtual {v5, v0, v14, v9}, Lda/b;->a(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    :goto_3ec
    invoke-static/range {v27 .. v27}, Lca/a;->a(Ljava/lang/String;)[B

    move-result-object v5

    if-eqz v8, :cond_41d

    if-eqz v0, :cond_41d

    array-length v9, v5

    if-nez v9, :cond_3f8

    goto :goto_41d

    :cond_3f8
    :try_start_3f8
    invoke-virtual {v8}, Ljava/security/cert/X509Certificate;->getSigAlgName()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    move-result-object v9

    invoke-virtual {v8}, Ljava/security/cert/Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/security/Signature;->initVerify(Ljava/security/PublicKey;)V

    invoke-virtual {v9, v0}, Ljava/security/Signature;->update([B)V

    invoke-virtual {v9, v5}, Ljava/security/Signature;->verify([B)Z

    move-result v9
    :try_end_40e
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_3f8 .. :try_end_40e} :catch_413
    .catch Ljava/security/SignatureException; {:try_start_3f8 .. :try_end_40e} :catch_411
    .catch Ljava/security/InvalidKeyException; {:try_start_3f8 .. :try_end_40e} :catch_40f

    goto :goto_425

    :catch_40f
    move-exception v0

    goto :goto_414

    :catch_411
    move-exception v0

    goto :goto_414

    :catch_413
    move-exception v0

    :goto_414
    sget-object v5, Lda/b;->b:Lda/b;

    const-string v8, "failed checkSignature,Exception:"

    invoke-virtual {v5, v0, v2, v8}, Lda/b;->a(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V

    :goto_41b
    const/4 v9, 0x0

    goto :goto_425

    :cond_41d
    :goto_41d
    sget-object v0, Lda/b;->b:Lda/b;

    const-string v2, "checkSignature parameter is null"

    invoke-virtual {v0, v2}, Lda/b;->d(Ljava/lang/String;)V

    goto :goto_41b

    :goto_425
    if-nez v9, :cond_42d

    sget-object v0, Lda/b;->b:Lda/b;

    const-string v2, "signature is invalid"

    goto/16 :goto_2b5

    :cond_42d
    const/4 v9, 0x1

    goto :goto_435

    :goto_42f
    sget-object v0, Lda/b;->b:Lda/b;

    const-string v2, "args is invalid"

    goto/16 :goto_2b5

    :goto_435
    if-nez v9, :cond_440

    sget-object v0, Lda/b;->b:Lda/b;

    const-string v2, "checkSinger failed"

    :goto_43b
    invoke-virtual {v0, v14, v2}, Lda/b;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v9, 0x0

    goto :goto_456

    :cond_440
    const/4 v9, 0x1

    goto :goto_456

    :goto_442
    sget-object v0, Lda/b;->b:Lda/b;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " for no signer or no certChain"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_43b

    :goto_456
    if-nez v9, :cond_479

    sget-object v0, Lda/b;->b:Lda/b;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "checkSinger failed, packageName is "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v14, v2}, Lda/b;->b(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v5, v24

    move/from16 v2, v26

    move-object/from16 v8, v28

    move-object/from16 v9, v29

    move-object/from16 v10, v30

    const/16 v16, 0x0

    goto/16 :goto_1a8

    :cond_479
    move/from16 v0, v26

    const/4 v2, 0x0

    :goto_47c
    const/4 v9, 0x1

    goto :goto_4d2

    :cond_47e
    move-object/from16 v24, v5

    move-object/from16 v28, v8

    move-object/from16 v29, v9

    move-object/from16 v30, v10

    iget-object v0, v1, Lba/a;->a:Ljava/util/HashMap;

    invoke-virtual {v0, v7}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4a7

    invoke-virtual {v0, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    if-eqz v0, :cond_4a7

    array-length v2, v0

    const/4 v9, 0x0

    :goto_498
    if-ge v9, v2, :cond_4a7

    aget-object v5, v0, v9

    invoke-virtual {v13, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4a4

    const/4 v9, 0x1

    goto :goto_4a8

    :cond_4a4
    add-int/lit8 v9, v9, 0x1

    goto :goto_498

    :cond_4a7
    const/4 v9, 0x0

    :goto_4a8
    if-eqz v9, :cond_4cd

    iget-object v0, v1, Lba/a;->c:Ljava/util/HashMap;

    invoke-virtual {v0, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v18

    sget-object v0, Lda/b;->b:Lda/b;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "Legacy is success, packageName is "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v14, v2}, Lda/b;->c(Ljava/lang/String;Ljava/lang/String;)V

    move/from16 v0, v18

    const/4 v2, 0x1

    goto :goto_47c

    :cond_4cd
    move/from16 v0, v18

    move/from16 v2, v19

    const/4 v9, 0x0

    :goto_4d2
    if-nez v9, :cond_4da

    move/from16 v18, v0

    move/from16 v19, v2

    goto/16 :goto_172

    :cond_4da
    iget-object v5, v1, Lba/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_4fc

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v9, 0x0

    const/16 v20, 0x0

    :cond_4e9
    :goto_4e9
    if-ge v9, v8, :cond_4fc

    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v9, v9, 0x1

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v10, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_4e9

    const/16 v20, 0x1

    goto :goto_4e9

    :cond_4fc
    move/from16 v5, v20

    iget-object v8, v1, Lba/a;->e:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_535

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v9

    const/4 v10, 0x0

    :goto_50b
    if-ge v10, v9, :cond_51d

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v10, v10, 0x1

    check-cast v11, Lba/b;

    sget-object v11, Lda/b;->b:Lda/b;

    const-string v13, "error input preferred package name"

    invoke-virtual {v11, v14, v13}, Lda/b;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_50b

    :cond_51d
    sget-object v8, Lda/b;->b:Lda/b;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "match conditions success, packageName is "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " condition type is 0 condition number is 0"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v14, v9}, Lda/b;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_535
    const-string v8, "ag.application.base_priority"

    invoke-virtual {v3, v8}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_55d

    :try_start_53d
    invoke-virtual {v3, v8}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v3
    :try_end_541
    .catch Ljava/lang/Exception; {:try_start_53d .. :try_end_541} :catch_543

    add-int/2addr v3, v0

    goto :goto_55f

    :catch_543
    sget-object v9, Lda/b;->b:Lda/b;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v8}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " is not number"

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v9, v14, v3}, Lda/b;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_55d
    add-int/lit16 v3, v0, 0x3e8

    :goto_55f
    new-instance v8, Laa/a;

    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    iput-object v7, v8, Laa/a;->a:Ljava/lang/String;

    iput v3, v8, Laa/a;->b:I

    iput v2, v8, Laa/a;->c:I

    iput v4, v8, Laa/a;->d:I

    iput v5, v8, Laa/a;->e:I

    const/4 v9, 0x0

    iput v9, v8, Laa/a;->f:I

    move/from16 v18, v0

    move/from16 v19, v2

    move/from16 v20, v5

    :goto_577
    if-nez v8, :cond_58d

    :goto_579
    move-object/from16 v2, v22

    move-object/from16 v3, v23

    move-object/from16 v5, v24

    move-object/from16 v4, v25

    move-object/from16 v8, v28

    move-object/from16 v9, v29

    move-object/from16 v10, v30

    :goto_587
    const/4 v7, 0x0

    const/4 v13, 0x1

    const/16 v16, 0x0

    goto/16 :goto_aa

    :cond_58d
    invoke-virtual {v15, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_579

    :catch_591
    move-object/from16 v23, v3

    move-object/from16 v25, v4

    move-object/from16 v24, v5

    move-object/from16 v28, v8

    move-object/from16 v29, v9

    move-object/from16 v30, v10

    const/4 v9, 0x0

    sget-object v0, Lda/b;->b:Lda/b;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " for AlgorithmException"

    :goto_5aa
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v14, v2}, Lda/b;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_579

    :goto_5b5
    sget-object v0, Lda/b;->b:Lda/b;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " for no sign"

    goto :goto_5aa

    :catch_5c2
    move-object/from16 v22, v2

    move-object/from16 v23, v3

    move-object/from16 v25, v4

    move-object/from16 v24, v5

    move-object/from16 v28, v8

    move-object/from16 v29, v9

    move-object/from16 v30, v10

    const/4 v9, 0x0

    sget-object v0, Lda/b;->b:Lda/b;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " for PackageInfo is null with Exception"

    :goto_5dd
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v14, v2}, Lda/b;->b(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v2, v22

    move-object/from16 v3, v23

    move-object/from16 v9, v29

    goto :goto_587

    :catch_5ee
    move-object/from16 v22, v2

    move-object/from16 v23, v3

    move-object/from16 v25, v4

    move-object/from16 v24, v5

    move-object/from16 v28, v8

    move-object/from16 v29, v9

    move-object/from16 v30, v10

    const/4 v9, 0x0

    sget-object v0, Lda/b;->b:Lda/b;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " for PackageInfo is null with NameNotFoundException"

    goto :goto_5dd

    :goto_60a
    if-eqz v15, :cond_6d4

    invoke-interface {v15}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_614

    goto/16 :goto_6d4

    :cond_614
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :cond_61e
    :goto_61e
    if-ge v3, v2, :cond_631

    invoke-virtual {v15, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Laa/a;

    iget v5, v4, Laa/a;->d:I

    const/4 v6, -0x1

    if-le v5, v6, :cond_61e

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_61e

    :cond_631
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_638

    move-object v15, v0

    :cond_638
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :cond_642
    :goto_642
    if-ge v3, v2, :cond_655

    invoke-virtual {v15, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Laa/a;

    iget v5, v4, Laa/a;->e:I

    const/4 v6, 0x1

    if-ne v5, v6, :cond_642

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_642

    :cond_655
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_65c

    move-object v15, v0

    :cond_65c
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :cond_666
    :goto_666
    if-ge v3, v2, :cond_678

    invoke-virtual {v15, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Laa/a;

    iget v5, v4, Laa/a;->c:I

    if-nez v5, :cond_666

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_666

    :cond_678
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_67f

    move-object v15, v0

    :cond_67f
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_68a
    if-ge v4, v2, :cond_6ae

    invoke-virtual {v15, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Laa/a;

    iget v6, v5, Laa/a;->f:I

    if-le v6, v3, :cond_6a1

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget v3, v5, Laa/a;->f:I

    :goto_69d
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_68a

    :cond_6a1
    if-ne v6, v3, :cond_6a4

    goto :goto_69d

    :cond_6a4
    sget-object v5, Lda/b;->b:Lda/b;

    const-string v6, "OptimizationCenter"

    const-string v7, "condition Low level"

    invoke-virtual {v5, v6, v7}, Lda/b;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_68a

    :cond_6ae
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6b5

    move-object v15, v0

    :cond_6b5
    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_6d2

    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v6, 0x0

    :cond_6c0
    :goto_6c0
    if-ge v9, v0, :cond_6d2

    invoke-virtual {v15, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v9, v9, 0x1

    check-cast v2, Laa/a;

    iget v3, v2, Laa/a;->b:I

    if-lt v3, v6, :cond_6c0

    iget-object v12, v2, Laa/a;->a:Ljava/lang/String;

    move v6, v3

    goto :goto_6c0

    :cond_6d2
    move-object v7, v12

    goto :goto_6d5

    :cond_6d4
    :goto_6d4
    const/4 v7, 0x0

    :goto_6d5
    return-object v7
.end method

###### Class ba.a.EnumC0048a (ba.a$a)
.class public final enum Lba/a$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lba/a$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lba/a$a;

.field public static final enum b:Lba/a$a;

.field public static final synthetic c:[Lba/a$a;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lba/a$a;

    const-string v1, "ACTIVITY"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lba/a$a;->a:Lba/a$a;

    new-instance v1, Lba/a$a;

    const-string v3, "SERVICE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v3, Lba/a$a;

    const-string v5, "BROADCAST"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lba/a$a;->b:Lba/a$a;

    const/4 v5, 0x3

    new-array v5, v5, [Lba/a$a;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lba/a$a;->c:[Lba/a$a;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lba/a$a;
    .registers 2

    const-class v0, Lba/a$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lba/a$a;

    return-object p0
.end method

.method public static values()[Lba/a$a;
    .registers 1

    sget-object v0, Lba/a$a;->c:[Lba/a$a;

    invoke-virtual {v0}, [Lba/a$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lba/a$a;

    return-object v0
.end method
