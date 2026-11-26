###### Class com.huawei.openalliance.ad.ppskit.db.bean.a (com.huawei.openalliance.ad.ppskit.db.bean.a)
.class public Lcom/huawei/openalliance/ad/ppskit/db/bean/a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/openalliance/ad/ppskit/db/bean/a$a;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field public static final ID:Ljava/lang/String; = "_id"

.field public static final TAG:Ljava/lang/String; = "RecordBean"

.field private static dbTypeMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private key:[B
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/e;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->dbTypeMap:Ljava/util/Map;

    const-class v1, Ljava/lang/String;

    const-string v2, "TEXT"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->dbTypeMap:Ljava/util/Map;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-string v3, "INTEGER"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->dbTypeMap:Ljava/util/Map;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->dbTypeMap:Ljava/util/Map;

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const-string v3, "REAL"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->dbTypeMap:Ljava/util/Map;

    const-class v1, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-string v0, "_"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/z;->d(IILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_e
    return-object p1
.end method

.method private a(Ljava/lang/String;Ljava/lang/reflect/Field;)V
    .registers 8

    invoke-virtual {p2}, Ljava/lang/reflect/Field;->getGenericType()Ljava/lang/reflect/Type;

    move-result-object v0

    instance-of v1, v0, Ljava/lang/reflect/ParameterizedType;

    const/4 v2, 0x0

    if-eqz v1, :cond_25

    check-cast v0, Ljava/lang/reflect/ParameterizedType;

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cs;->a(ILjava/lang/reflect/ParameterizedType;)Ljava/lang/reflect/Type;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cs;->a(Ljava/lang/reflect/Type;)Ljava/lang/Class;

    move-result-object v3

    instance-of v4, v0, Ljava/lang/reflect/ParameterizedType;

    if-eqz v4, :cond_22

    check-cast v0, Ljava/lang/reflect/ParameterizedType;

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cs;->a(ILjava/lang/reflect/ParameterizedType;)Ljava/lang/reflect/Type;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cs;->a(Ljava/lang/reflect/Type;)Ljava/lang/Class;

    move-result-object v2

    :cond_22
    move-object v0, v2

    move-object v2, v3

    goto :goto_26

    :cond_25
    move-object v0, v2

    :goto_26
    if-eqz v2, :cond_34

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;

    invoke-direct {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;-><init>(Ljava/lang/Class;Ljava/lang/Class;)V

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->a(Ljava/lang/String;)V

    invoke-virtual {p2, p0, v1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_34
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Cannot find member class from "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "RecordBean"

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/reflect/Field;Ljava/lang/Class;)V
    .registers 7

    :try_start_0
    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/cs;->a(Ljava/lang/reflect/Field;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    invoke-static {p1, p3, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->a(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p2, p0, p1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_11
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_11} :catch_19
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_11} :catch_12

    return-void

    :catch_12
    const-string p1, "RecordBean"

    const-string p2, "toBean - other field injection Exception"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :catch_19
    return-void
.end method

.method private a(Ljava/lang/reflect/Field;)Z
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->b(Ljava/lang/reflect/Field;)Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->c(Ljava/lang/reflect/Field;)Z

    move-result p1

    if-eqz p1, :cond_d

    goto :goto_f

    :cond_d
    const/4 p1, 0x0

    return p1

    :cond_f
    :goto_f
    const/4 p1, 0x1

    return p1
.end method

.method private b(Ljava/lang/reflect/Field;)Z
    .registers 5

    const/4 v0, 0x0

    if-eqz p1, :cond_25

    invoke-virtual {p1}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v2

    invoke-static {v2}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v2

    if-nez v2, :cond_25

    if-eqz v1, :cond_25

    const-string v2, "$"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_25

    const-class v1, Lcom/huawei/openalliance/ad/ppskit/annotations/e;

    invoke-virtual {p1, v1}, Ljava/lang/reflect/Field;->isAnnotationPresent(Ljava/lang/Class;)Z

    move-result p1

    if-nez p1, :cond_25

    const/4 p1, 0x1

    return p1

    :cond_25
    return v0
.end method

.method private c(Ljava/lang/reflect/Field;)Z
    .registers 5

    const/4 v0, 0x0

    if-eqz p1, :cond_25

    invoke-virtual {p1}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v2

    invoke-static {v2}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v2

    if-nez v2, :cond_25

    if-eqz v1, :cond_25

    const-string v2, "$"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_25

    const-class v1, Lcom/huawei/openalliance/ad/ppskit/annotations/c;

    invoke-virtual {p1, v1}, Ljava/lang/reflect/Field;->isAnnotationPresent(Ljava/lang/Class;)Z

    move-result p1

    if-eqz p1, :cond_25

    const/4 p1, 0x1

    return p1

    :cond_25
    return v0
.end method

.method private d(Ljava/lang/reflect/Field;)Ljava/lang/String;
    .registers 4

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/annotations/b;

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/annotations/b;

    if-eqz v0, :cond_19

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/annotations/b;->a()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_19

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/annotations/b;->a()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_19
    invoke-virtual {p1}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public A()Ljava/lang/String;
    .registers 2

    const-string v0, ""

    return-object v0
.end method

.method public Y(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cs;->a(Ljava/lang/Class;)[Ljava/lang/reflect/Field;

    move-result-object v0

    const-string v1, "create table "

    const-string v2, " ( _id INTEGER primary key autoincrement "

    invoke-static {v1, p1, v2}, Landroidx/appcompat/app/r;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    array-length v1, v0

    const/4 v2, 0x0

    :goto_12
    if-ge v2, v1, :cond_64

    aget-object v3, v0, v2

    const/4 v4, 0x1

    invoke-static {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/cs;->a(Ljava/lang/reflect/Field;Z)Ljava/lang/reflect/Field;

    move-result-object v3

    aput-object v3, v0, v2

    invoke-direct {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->a(Ljava/lang/reflect/Field;)Z

    move-result v3

    if-eqz v3, :cond_24

    goto :goto_61

    :cond_24
    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->dbTypeMap:Ljava/util/Map;

    aget-object v4, v0, v2

    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-nez v3, :cond_36

    const-string v3, "TEXT"

    :cond_36
    aget-object v4, v0, v2

    invoke-direct {p0, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->d(Ljava/lang/reflect/Field;)Ljava/lang/String;

    move-result-object v4

    const-string v5, " , "

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v5, 0x20

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->A()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_61

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->A()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_61

    const-string v3, " unique"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_61
    :goto_61
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    :cond_64
    const-string v0, " ) "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public a(Landroid/content/Context;)Landroid/content/ContentValues;
    .registers 9

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cs;->a(Ljava/lang/Class;)[Ljava/lang/reflect/Field;

    move-result-object v0

    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    array-length v2, v0

    const/4 v3, 0x0

    :goto_f
    if-ge v3, v2, :cond_7b

    :try_start_11
    aget-object v4, v0, v3

    const/4 v5, 0x1

    invoke-static {v4, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/cs;->a(Ljava/lang/reflect/Field;Z)Ljava/lang/reflect/Field;

    move-result-object v4

    aput-object v4, v0, v3

    invoke-direct {p0, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->a(Ljava/lang/reflect/Field;)Z

    move-result v4

    if-eqz v4, :cond_21

    goto :goto_78

    :cond_21
    aget-object v4, v0, v3

    invoke-virtual {v4, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_27
    .catch Ljava/lang/IllegalAccessException; {:try_start_11 .. :try_end_27} :catch_71

    aget-object v5, v0, v3

    invoke-direct {p0, v5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->d(Ljava/lang/reflect/Field;)Ljava/lang/String;

    move-result-object v5

    instance-of v6, v4, Ljava/lang/String;

    if-eqz v6, :cond_37

    check-cast v4, Ljava/lang/String;

    :goto_33
    invoke-virtual {v1, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_78

    :cond_37
    instance-of v6, v4, Ljava/lang/Integer;

    if-eqz v6, :cond_41

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v1, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_78

    :cond_41
    instance-of v6, v4, Ljava/lang/Long;

    if-eqz v6, :cond_4b

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v1, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    goto :goto_78

    :cond_4b
    instance-of v6, v4, Ljava/lang/Float;

    if-eqz v6, :cond_55

    check-cast v4, Ljava/lang/Float;

    invoke-virtual {v1, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    goto :goto_78

    :cond_55
    instance-of v6, v4, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;

    if-eqz v6, :cond_6c

    check-cast v4, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->key:[B

    if-nez v6, :cond_65

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Landroid/content/Context;)[B

    move-result-object v6

    iput-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->key:[B

    :cond_65
    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->key:[B

    invoke-virtual {v4, v6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->b([B)Ljava/lang/String;

    move-result-object v4

    goto :goto_33

    :cond_6c
    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    goto :goto_33

    :catch_71
    const-string v4, "RecordBean"

    const-string v5, "toRecord IllegalAccessException"

    invoke-static {v4, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :goto_78
    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    :cond_7b
    return-object v1
.end method

.method public a(Landroid/database/Cursor;)V
    .registers 8

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cs;->a(Ljava/lang/Class;)[Ljava/lang/reflect/Field;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v1, :cond_bd

    :try_start_c
    aget-object v3, v0, v2

    const/4 v4, 0x1

    invoke-static {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/cs;->a(Ljava/lang/reflect/Field;Z)Ljava/lang/reflect/Field;

    move-result-object v3

    aput-object v3, v0, v2

    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v3

    aget-object v4, v0, v2

    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v4

    invoke-static {v4}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v4

    const/4 v5, -0x1

    if-nez v4, :cond_42

    const-string v4, "_id"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_42

    invoke-interface {p1, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    if-eq v3, v5, :cond_b9

    aget-object v4, v0, v2

    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, p0, v3}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_b9

    :catchall_3f
    move-exception v3

    goto/16 :goto_b2

    :cond_42
    aget-object v3, v0, v2

    invoke-direct {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->b(Ljava/lang/reflect/Field;)Z

    move-result v3

    if-nez v3, :cond_4c

    goto/16 :goto_b9

    :cond_4c
    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v3

    aget-object v4, v0, v2

    invoke-direct {p0, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->d(Ljava/lang/reflect/Field;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    if-ne v4, v5, :cond_5f

    goto :goto_b9

    :cond_5f
    const-class v5, Ljava/lang/String;

    if-ne v5, v3, :cond_6d

    aget-object v3, v0, v2

    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    :goto_69
    invoke-virtual {v3, p0, v4}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_b9

    :cond_6d
    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v5, v3, :cond_7c

    aget-object v3, v0, v2

    invoke-interface {p1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    goto :goto_69

    :cond_7c
    sget-object v5, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne v5, v3, :cond_8b

    aget-object v3, v0, v2

    invoke-interface {p1, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    goto :goto_69

    :cond_8b
    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    if-ne v5, v3, :cond_9a

    aget-object v3, v0, v2

    invoke-interface {p1, v4}, Landroid/database/Cursor;->getFloat(I)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    goto :goto_69

    :cond_9a
    const-class v5, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;

    if-ne v5, v3, :cond_a8

    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    aget-object v4, v0, v2

    invoke-direct {p0, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->a(Ljava/lang/String;Ljava/lang/reflect/Field;)V

    goto :goto_b9

    :cond_a8
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    aget-object v5, v0, v2

    invoke-direct {p0, v4, v5, v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->a(Ljava/lang/String;Ljava/lang/reflect/Field;Ljava/lang/Class;)V
    :try_end_b1
    .catchall {:try_start_c .. :try_end_b1} :catchall_3f

    goto :goto_b9

    :goto_b2
    const-string v4, "RecordBean"

    const-string v5, "toBean "

    invoke-static {v5, v4, v3}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_b9
    :goto_b9
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_a

    :cond_bd
    return-void
.end method

.method public a([B)V
    .registers 5

    if-nez p1, :cond_6

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->key:[B

    return-void

    :cond_6
    array-length v0, p1

    new-array v0, v0, [B

    array-length v1, p1

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->key:[B

    return-void
.end method

.method public bm()[B
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->key:[B

    return-object v0
.end method

.method public bn()Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cs;->a(Ljava/lang/Class;)[Ljava/lang/reflect/Field;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    array-length v2, v0

    const/4 v3, 0x0

    :goto_f
    if-ge v3, v2, :cond_2d

    aget-object v4, v0, v3

    const/4 v5, 0x1

    invoke-static {v4, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/cs;->a(Ljava/lang/reflect/Field;Z)Ljava/lang/reflect/Field;

    move-result-object v4

    aput-object v4, v0, v3

    invoke-direct {p0, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->a(Ljava/lang/reflect/Field;)Z

    move-result v4

    if-eqz v4, :cond_21

    goto :goto_2a

    :cond_21
    aget-object v4, v0, v3

    invoke-direct {p0, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->d(Ljava/lang/reflect/Field;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_2a
    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    :cond_2d
    return-object v1
.end method

.method public bo()Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->bp()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->Y(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bp()Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.db.bean.a.InterfaceC0150a (com.huawei.openalliance.ad.ppskit.db.bean.a$a)
.class interface abstract Lcom/huawei/openalliance/ad/ppskit/db/bean/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# static fields
.field public static final a:Ljava/lang/String; = "TEXT"

.field public static final b:Ljava/lang/String; = "INTEGER"

.field public static final c:Ljava/lang/String; = "REAL"
