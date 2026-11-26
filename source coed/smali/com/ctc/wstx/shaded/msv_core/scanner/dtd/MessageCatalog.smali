###### Class com.ctc.wstx.shaded.msv_core.scanner.dtd.MessageCatalog (com.ctc.wstx.shaded.msv_core.scanner.dtd.MessageCatalog)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;
.super Ljava/lang/Object;


# instance fields
.field private bundleName:Ljava/lang/String;

.field private cache:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/Class;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    const-string v0, "Messages"

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/Class;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->cache:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->bundleName:Ljava/lang/String;

    const/16 v0, 0x2e

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_1e

    const-string p1, ""

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->bundleName:Ljava/lang/String;

    goto :goto_38

    :cond_1e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->bundleName:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->bundleName:Ljava/lang/String;

    :goto_38
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->bundleName:Ljava/lang/String;

    const-string v1, "resources."

    invoke-static {p1, v0, v1, p2}, Landroidx/appcompat/app/q;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->bundleName:Ljava/lang/String;

    return-void
.end method

.method private canonicalize([Ljava/lang/String;)[Ljava/lang/String;
    .registers 15

    if-nez p1, :cond_3

    return-object p1

    :cond_3
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_7
    array-length v4, p1

    if-ge v1, v4, :cond_7f

    aget-object v4, p1, v1

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x5

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-eq v5, v7, :cond_26

    if-eq v5, v6, :cond_26

    if-nez v3, :cond_20

    invoke-virtual {p1}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    const/4 v3, 0x1

    :cond_20
    const/4 v4, 0x0

    aput-object v4, p1, v1

    add-int/lit8 v2, v2, 0x1

    goto :goto_7c

    :cond_26
    if-ne v5, v7, :cond_3c

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    aget-object v5, p1, v1

    if-eq v4, v5, :cond_7c

    if-nez v3, :cond_39

    invoke-virtual {p1}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    const/4 v3, 0x1

    :cond_39
    aput-object v4, p1, v1

    goto :goto_7c

    :cond_3c
    invoke-virtual {v4, v0}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v5

    invoke-virtual {v4, v8}, Ljava/lang/String;->charAt(I)C

    move-result v9

    invoke-static {v9}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v9

    const/4 v10, 0x3

    invoke-virtual {v4, v10}, Ljava/lang/String;->charAt(I)C

    move-result v11

    invoke-static {v11}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v11

    const/4 v12, 0x4

    invoke-virtual {v4, v12}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v4

    new-array v6, v6, [C

    aput-char v5, v6, v0

    aput-char v9, v6, v8

    const/16 v5, 0x5f

    aput-char v5, v6, v7

    aput-char v11, v6, v10

    aput-char v4, v6, v12

    if-nez v3, :cond_75

    invoke-virtual {p1}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    const/4 v3, 0x1

    :cond_75
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v6}, Ljava/lang/String;-><init>([C)V

    aput-object v4, p1, v1

    :cond_7c
    :goto_7c
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_7f
    if-eqz v2, :cond_97

    array-length v1, p1

    sub-int/2addr v1, v2

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    :goto_86
    if-ge v0, v1, :cond_96

    :goto_88
    add-int v4, v0, v3

    aget-object v4, p1, v4

    if-nez v4, :cond_91

    add-int/lit8 v3, v3, 0x1

    goto :goto_88

    :cond_91
    aput-object v4, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_86

    :cond_96
    return-object v2

    :cond_97
    return-object p1
.end method

.method private getLocale(Ljava/lang/String;)Ljava/util/Locale;
    .registers 4

    const/16 v0, 0x5f

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_59

    const-string v0, "de"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    sget-object p1, Ljava/util/Locale;->GERMAN:Ljava/util/Locale;

    return-object p1

    :cond_14
    const-string v0, "en"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    sget-object p1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    return-object p1

    :cond_1f
    const-string v0, "fr"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    sget-object p1, Ljava/util/Locale;->FRENCH:Ljava/util/Locale;

    return-object p1

    :cond_2a
    const-string v0, "it"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_35

    sget-object p1, Ljava/util/Locale;->ITALIAN:Ljava/util/Locale;

    return-object p1

    :cond_35
    const-string v0, "ja"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_40

    sget-object p1, Ljava/util/Locale;->JAPANESE:Ljava/util/Locale;

    return-object p1

    :cond_40
    const-string v0, "ko"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4b

    sget-object p1, Ljava/util/Locale;->KOREAN:Ljava/util/Locale;

    return-object p1

    :cond_4b
    const-string v0, "zh"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_56

    sget-object p1, Ljava/util/Locale;->CHINESE:Ljava/util/Locale;

    return-object p1

    :cond_56
    const-string v0, ""

    goto :goto_7b

    :cond_59
    const-string v1, "zh_CN"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_64

    sget-object p1, Ljava/util/Locale;->SIMPLIFIED_CHINESE:Ljava/util/Locale;

    return-object p1

    :cond_64
    const-string v1, "zh_TW"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6f

    sget-object p1, Ljava/util/Locale;->TRADITIONAL_CHINESE:Ljava/util/Locale;

    return-object p1

    :cond_6f
    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    move-object p1, v1

    :goto_7b
    new-instance v1, Ljava/util/Locale;

    invoke-direct {v1, p1, v0}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method


# virtual methods
.method public chooseLocale([Ljava/lang/String;)Ljava/util/Locale;
    .registers 4

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->canonicalize([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1c

    const/4 v0, 0x0

    :goto_7
    array-length v1, p1

    if-ge v0, v1, :cond_1c

    aget-object v1, p1, v0

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->isLocaleSupported(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_19

    aget-object p1, p1, v0

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->getLocale(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object p1

    return-object p1

    :cond_19
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_1c
    const/4 p1, 0x0

    return-object p1
.end method

.method public getMessage(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    if-nez p1, :cond_6

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p1

    :cond_6
    :try_start_6
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->bundleName:Ljava/lang/String;

    invoke-static {v0, p1}, Ljava/util/ResourceBundle;->getBundle(Ljava/lang/String;Ljava/util/Locale;)Ljava/util/ResourceBundle;

    move-result-object p1
    :try_end_c
    .catch Ljava/util/MissingResourceException; {:try_start_6 .. :try_end_c} :catch_d

    goto :goto_15

    :catch_d
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->bundleName:Ljava/lang/String;

    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-static {p1, v0}, Ljava/util/ResourceBundle;->getBundle(Ljava/lang/String;Ljava/util/Locale;)Ljava/util/ResourceBundle;

    move-result-object p1

    :goto_15
    invoke-virtual {p1, p2}, Ljava/util/ResourceBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getMessage(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 8

    if-nez p3, :cond_7

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->getMessage(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_7
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_9
    array-length v2, p3

    if-ge v1, v2, :cond_2a

    aget-object v2, p3, v1

    instance-of v3, v2, Ljava/lang/String;

    if-nez v3, :cond_27

    instance-of v3, v2, Ljava/lang/Number;

    if-nez v3, :cond_27

    instance-of v3, v2, Ljava/util/Date;

    if-nez v3, :cond_27

    if-nez v2, :cond_21

    const-string v2, "(null)"

    aput-object v2, p3, v1

    goto :goto_27

    :cond_21
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, p3, v1

    :cond_27
    :goto_27
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_2a
    if-nez p1, :cond_30

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p1

    :cond_30
    :try_start_30
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->bundleName:Ljava/lang/String;

    invoke-static {v1, p1}, Ljava/util/ResourceBundle;->getBundle(Ljava/lang/String;Ljava/util/Locale;)Ljava/util/ResourceBundle;

    move-result-object v1
    :try_end_36
    .catch Ljava/util/MissingResourceException; {:try_start_30 .. :try_end_36} :catch_37

    goto :goto_3f

    :catch_37
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->bundleName:Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-static {v1, v2}, Ljava/util/ResourceBundle;->getBundle(Ljava/lang/String;Ljava/util/Locale;)Ljava/util/ResourceBundle;

    move-result-object v1

    :goto_3f
    new-instance v2, Ljava/text/MessageFormat;

    invoke-virtual {v1, p2}, Ljava/util/ResourceBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v2, p2}, Ljava/text/MessageFormat;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/text/MessageFormat;->setLocale(Ljava/util/Locale;)V

    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    new-instance p2, Ljava/text/FieldPosition;

    invoke-direct {p2, v0}, Ljava/text/FieldPosition;-><init>(I)V

    invoke-virtual {v2, p3, p1, p2}, Ljava/text/MessageFormat;->format([Ljava/lang/Object;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public isLocaleSupported(Ljava/lang/String;)Z
    .registers 7

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->cache:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_f
    const/4 v0, 0x0

    :goto_10
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->bundleName:Ljava/lang/String;

    const-string v3, "_"

    invoke-static {v1, v2, v3, p1}, Landroidx/appcompat/app/q;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    :try_start_1e
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->cache:Ljava/util/HashMap;

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v3, p1, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_28} :catch_29

    return v2

    :catch_29
    nop

    if-nez v0, :cond_34

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    :cond_34
    const/16 v3, 0x2e

    const/16 v4, 0x2f

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    const-string v3, ".properties"

    invoke-static {v1, v3}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v0, :cond_49

    invoke-static {v1}, Ljava/lang/ClassLoader;->getSystemResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    goto :goto_4d

    :cond_49
    invoke-virtual {v0, v1}, Ljava/lang/ClassLoader;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    :goto_4d
    if-eqz v1, :cond_57

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->cache:Ljava/util/HashMap;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return v2

    :cond_57
    const/16 v1, 0x5f

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_65

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    goto :goto_10

    :cond_65
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->cache:Ljava/util/HashMap;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return v2
.end method
