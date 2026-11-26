###### Class p7.b (p7.b)
.class public final Lp7/b;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lo7/b;

.field public static final b:[Ljava/lang/String;

.field public static final c:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Lo7/b;

    const-string v1, "MetadataUtils"

    invoke-direct {v0, v1}, Lo7/b;-><init>(Ljava/lang/String;)V

    sput-object v0, Lp7/b;->a:Lo7/b;

    const-string v0, "+hhmm"

    const-string v1, "+hh:mm"

    const-string v2, "Z"

    const-string v3, "+hh"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lp7/b;->b:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const-string v2, "yyyyMMdd\'T\'HHmmss"

    if-eqz v1, :cond_2b

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_30

    :cond_2b
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    :goto_30
    sput-object v0, Lp7/b;->c:Ljava/lang/String;

    return-void
.end method

.method public static a(Ljava/lang/String;)Ljava/util/Calendar;
    .registers 10

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "Input string is empty or null"

    const/4 v2, 0x0

    const/4 v3, 0x0

    sget-object v4, Lp7/b;->a:Lo7/b;

    if-eqz v0, :cond_12

    new-array p0, v3, [Ljava/lang/Object;

    invoke-virtual {v4, v1, p0}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v2

    :cond_12
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/16 v5, 0x8

    if-nez v0, :cond_2f

    :try_start_1a
    invoke-virtual {p0, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0
    :try_end_1e
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_1a .. :try_end_1e} :catch_1f

    goto :goto_35

    :catch_1f
    move-exception v0

    new-array v1, v3, [Ljava/lang/Object;

    iget-object v6, v4, Lo7/b;->a:Ljava/lang/String;

    const-string v7, "Error extracting the date"

    invoke-virtual {v4, v7, v1}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_2d
    move-object v0, v2

    goto :goto_35

    :cond_2f
    new-array v0, v3, [Ljava/lang/Object;

    invoke-virtual {v4, v1, v0}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_2d

    :goto_35
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_43

    const-string p0, "Invalid date format"

    new-array v0, v3, [Ljava/lang/Object;

    invoke-virtual {v4, p0, v0}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v2

    :cond_43
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v6, 0x6

    const/4 v7, 0x1

    if-eqz v1, :cond_55

    const-string p0, "string is empty or null"

    new-array v1, v3, [Ljava/lang/Object;

    invoke-virtual {v4, p0, v1}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_52
    :goto_52
    move-object p0, v2

    goto/16 :goto_e2

    :cond_55
    const/16 v1, 0x54

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    add-int/lit8 v8, v1, 0x1

    if-eq v1, v5, :cond_67

    const-string p0, "T delimeter is not found"

    new-array v1, v3, [Ljava/lang/Object;

    invoke-virtual {v4, p0, v1}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_52

    :cond_67
    :try_start_67
    invoke-virtual {p0, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0
    :try_end_6b
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_67 .. :try_end_6b} :catch_d2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ne v1, v6, :cond_73

    goto/16 :goto_e2

    :cond_73
    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v5, 0x2b

    sget-object v8, Lp7/b;->b:[Ljava/lang/String;

    if-eq v1, v5, :cond_a8

    const/16 v5, 0x2d

    if-eq v1, v5, :cond_a8

    const/16 v5, 0x5a

    if-eq v1, v5, :cond_86

    goto :goto_52

    :cond_86
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    aget-object v5, v8, v3

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    add-int/2addr v5, v6

    if-ne v1, v5, :cond_52

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "+0000"

    invoke-virtual {p0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_e2

    :cond_a8
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    aget-object v5, v8, v7

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    add-int/2addr v5, v6

    if-eq v1, v5, :cond_c9

    const/4 v5, 0x2

    aget-object v5, v8, v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    add-int/2addr v5, v6

    if-eq v1, v5, :cond_c9

    const/4 v5, 0x3

    aget-object v5, v8, v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    add-int/2addr v5, v6

    if-ne v1, v5, :cond_52

    :cond_c9
    const-string v1, "([\\+\\-]\\d\\d):(\\d\\d)"

    const-string v5, "$1$2"

    invoke-virtual {p0, v1, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_e2

    :catch_d2
    move-exception p0

    new-array v1, v3, [Ljava/lang/Object;

    iget-object v5, v4, Lo7/b;->a:Ljava/lang/String;

    const-string v8, "Error extracting the time substring: %s"

    invoke-virtual {v4, v8, v1}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto/16 :goto_52

    :goto_e2
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_111

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    new-instance v8, Ljava/lang/StringBuilder;

    add-int/2addr v1, v7

    add-int/2addr v1, v5

    invoke-direct {v8, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "T"

    invoke-static {v8, v0, v1, p0}, Landroidx/appcompat/app/q;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-ne p0, v6, :cond_10e

    const-string p0, "yyyyMMdd\'T\'HHmmss"

    goto :goto_113

    :cond_10e
    sget-object p0, Lp7/b;->c:Ljava/lang/String;

    goto :goto_113

    :cond_111
    const-string p0, "yyyyMMdd"

    :goto_113
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    :try_start_117
    new-instance v5, Ljava/text/SimpleDateFormat;

    invoke-direct {v5, p0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0
    :try_end_120
    .catch Ljava/text/ParseException; {:try_start_117 .. :try_end_120} :catch_124

    invoke-virtual {v1, p0}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    return-object v1

    :catch_124
    move-exception p0

    new-array v0, v3, [Ljava/lang/Object;

    iget-object v1, v4, Lo7/b;->a:Ljava/lang/String;

    const-string v3, "Error parsing string"

    invoke-virtual {v4, v3, v0}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v2
.end method

.method public static b(Lorg/json/JSONArray;Ljava/util/List;)V
    .registers 5

    :try_start_0
    invoke-interface {p1}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    :goto_4
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_19

    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_e
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_e} :catch_19

    :try_start_e
    new-instance v2, Lcom/google/android/gms/common/images/WebImage;

    invoke-direct {v2, v1}, Lcom/google/android/gms/common/images/WebImage;-><init>(Lorg/json/JSONObject;)V

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_16
    .catch Ljava/lang/IllegalArgumentException; {:try_start_e .. :try_end_16} :catch_16
    .catch Lorg/json/JSONException; {:try_start_e .. :try_end_16} :catch_19

    :catch_16
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :catch_19
    :cond_19
    return-void
.end method
