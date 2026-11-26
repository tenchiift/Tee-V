###### Class r0.a (r0.a)
.class public final Lr0/a;
.super Ljava/lang/Object;


# static fields
.field public static final b:Ljava/lang/String;

.field public static final c:Ljava/lang/String;

.field public static final d:Lr0/a;

.field public static final e:Lr0/a;


# instance fields
.field public final a:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    sget-object v0, Lr0/c;->c:Lr0/c$d;

    const/16 v0, 0x200e

    invoke-static {v0}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lr0/a;->b:Ljava/lang/String;

    const/16 v0, 0x200f

    invoke-static {v0}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lr0/a;->c:Ljava/lang/String;

    new-instance v0, Lr0/a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lr0/a;-><init>(Z)V

    sput-object v0, Lr0/a;->d:Lr0/a;

    new-instance v0, Lr0/a;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lr0/a;-><init>(Z)V

    sput-object v0, Lr0/a;->e:Lr0/a;

    return-void
.end method

.method public constructor <init>(Z)V
    .registers 3

    sget-object v0, Lr0/c;->a:Lr0/c$d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lr0/a;->a:Z

    return-void
.end method

.method public static a(Ljava/lang/CharSequence;)I
    .registers 10

    new-instance v0, Lr0/a$a;

    invoke-direct {v0, p0}, Lr0/a$a;-><init>(Ljava/lang/CharSequence;)V

    const/4 p0, 0x0

    iput p0, v0, Lr0/a$a;->c:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :cond_b
    :goto_b
    iget v4, v0, Lr0/a$a;->c:I

    iget v5, v0, Lr0/a$a;->b:I

    const/4 v6, -0x1

    const/4 v7, 0x1

    if-ge v4, v5, :cond_6e

    if-nez v1, :cond_6e

    iget-object v5, v0, Lr0/a$a;->a:Ljava/lang/CharSequence;

    invoke-interface {v5, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    iput-char v4, v0, Lr0/a$a;->d:C

    invoke-static {v4}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v4

    if-eqz v4, :cond_37

    iget v4, v0, Lr0/a$a;->c:I

    invoke-static {v5, v4}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v4

    iget v5, v0, Lr0/a$a;->c:I

    invoke-static {v4}, Ljava/lang/Character;->charCount(I)I

    move-result v8

    add-int/2addr v8, v5

    iput v8, v0, Lr0/a$a;->c:I

    invoke-static {v4}, Ljava/lang/Character;->getDirectionality(I)B

    move-result v4

    goto :goto_4b

    :cond_37
    iget v4, v0, Lr0/a$a;->c:I

    add-int/2addr v4, v7

    iput v4, v0, Lr0/a$a;->c:I

    iget-char v4, v0, Lr0/a$a;->d:C

    const/16 v5, 0x700

    if-ge v4, v5, :cond_47

    sget-object v5, Lr0/a$a;->e:[B

    aget-byte v4, v5, v4

    goto :goto_4b

    :cond_47
    invoke-static {v4}, Ljava/lang/Character;->getDirectionality(C)B

    move-result v4

    :goto_4b
    if-eqz v4, :cond_69

    if-eq v4, v7, :cond_66

    const/4 v5, 0x2

    if-eq v4, v5, :cond_66

    const/16 v5, 0x9

    if-eq v4, v5, :cond_b

    packed-switch v4, :pswitch_data_8e

    goto :goto_6c

    :pswitch_5a
    add-int/lit8 v3, v3, -0x1

    const/4 v2, 0x0

    goto :goto_b

    :pswitch_5e
    add-int/lit8 v3, v3, 0x1

    const/4 v2, 0x1

    goto :goto_b

    :pswitch_62
    add-int/lit8 v3, v3, 0x1

    const/4 v2, -0x1

    goto :goto_b

    :cond_66
    if-nez v3, :cond_6c

    goto :goto_85

    :cond_69
    if-nez v3, :cond_6c

    goto :goto_8b

    :cond_6c
    :goto_6c
    move v1, v3

    goto :goto_b

    :cond_6e
    if-nez v1, :cond_71

    goto :goto_8c

    :cond_71
    if-eqz v2, :cond_74

    return v2

    :cond_74
    :goto_74
    iget v2, v0, Lr0/a$a;->c:I

    if-lez v2, :cond_8c

    invoke-virtual {v0}, Lr0/a$a;->a()B

    move-result v2

    packed-switch v2, :pswitch_data_9c

    goto :goto_74

    :pswitch_80
    add-int/lit8 v3, v3, 0x1

    goto :goto_74

    :pswitch_83
    if-ne v1, v3, :cond_86

    :goto_85
    return v7

    :cond_86
    add-int/lit8 v3, v3, -0x1

    goto :goto_74

    :pswitch_89
    if-ne v1, v3, :cond_86

    :goto_8b
    return v6

    :cond_8c
    :goto_8c
    return p0

    nop

    :pswitch_data_8e
    .packed-switch 0xe
        :pswitch_62
        :pswitch_62
        :pswitch_5e
        :pswitch_5e
        :pswitch_5a
    .end packed-switch

    :pswitch_data_9c
    .packed-switch 0xe
        :pswitch_89
        :pswitch_89
        :pswitch_83
        :pswitch_83
        :pswitch_80
    .end packed-switch
.end method

.method public static b(Ljava/lang/CharSequence;)I
    .registers 7

    new-instance v0, Lr0/a$a;

    invoke-direct {v0, p0}, Lr0/a$a;-><init>(Ljava/lang/CharSequence;)V

    iget p0, v0, Lr0/a$a;->b:I

    iput p0, v0, Lr0/a$a;->c:I

    const/4 p0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :cond_c
    :goto_c
    iget v3, v0, Lr0/a$a;->c:I

    if-lez v3, :cond_40

    invoke-virtual {v0}, Lr0/a$a;->a()B

    move-result v3

    if-eqz v3, :cond_38

    const/4 v4, 0x1

    if-eq v3, v4, :cond_32

    const/4 v5, 0x2

    if-eq v3, v5, :cond_32

    const/16 v5, 0x9

    if-eq v3, v5, :cond_c

    packed-switch v3, :pswitch_data_42

    if-nez v2, :cond_c

    goto :goto_3e

    :pswitch_26
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    :pswitch_29
    if-ne v2, v1, :cond_2c

    goto :goto_34

    :cond_2c
    add-int/lit8 v1, v1, -0x1

    goto :goto_c

    :pswitch_2f
    if-ne v2, v1, :cond_2c

    goto :goto_3a

    :cond_32
    if-nez v1, :cond_35

    :goto_34
    return v4

    :cond_35
    if-nez v2, :cond_c

    goto :goto_3e

    :cond_38
    if-nez v1, :cond_3c

    :goto_3a
    const/4 p0, -0x1

    return p0

    :cond_3c
    if-nez v2, :cond_c

    :goto_3e
    move v2, v1

    goto :goto_c

    :cond_40
    return p0

    nop

    :pswitch_data_42
    .packed-switch 0xe
        :pswitch_2f
        :pswitch_2f
        :pswitch_29
        :pswitch_29
        :pswitch_26
    .end packed-switch
.end method


# virtual methods
.method public final c(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;
    .registers 12

    sget-object v0, Lr0/c;->c:Lr0/c$d;

    if-nez p1, :cond_6

    const/4 p1, 0x0

    return-object p1

    :cond_6
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lr0/c$c;->b(Ljava/lang/CharSequence;I)Z

    move-result v0

    new-instance v1, Landroid/text/SpannableStringBuilder;

    invoke-direct {v1}, Landroid/text/SpannableStringBuilder;-><init>()V

    if-eqz v0, :cond_18

    sget-object v2, Lr0/c;->b:Lr0/c$d;

    goto :goto_1a

    :cond_18
    sget-object v2, Lr0/c;->a:Lr0/c$d;

    :goto_1a
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v3

    invoke-virtual {v2, p1, v3}, Lr0/c$c;->b(Ljava/lang/CharSequence;I)Z

    move-result v2

    const-string v3, ""

    sget-object v4, Lr0/a;->c:Ljava/lang/String;

    const/4 v5, -0x1

    sget-object v6, Lr0/a;->b:Ljava/lang/String;

    const/4 v7, 0x1

    iget-boolean v8, p0, Lr0/a;->a:Z

    if-nez v8, :cond_38

    if-nez v2, :cond_36

    invoke-static {p1}, Lr0/a;->a(Ljava/lang/CharSequence;)I

    move-result v9

    if-ne v9, v7, :cond_38

    :cond_36
    move-object v2, v6

    goto :goto_45

    :cond_38
    if-eqz v8, :cond_44

    if-eqz v2, :cond_42

    invoke-static {p1}, Lr0/a;->a(Ljava/lang/CharSequence;)I

    move-result v2

    if-ne v2, v5, :cond_44

    :cond_42
    move-object v2, v4

    goto :goto_45

    :cond_44
    move-object v2, v3

    :goto_45
    invoke-virtual {v1, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    if-eq v0, v8, :cond_5d

    if-eqz v0, :cond_4f

    const/16 v2, 0x202b

    goto :goto_51

    :cond_4f
    const/16 v2, 0x202a

    :goto_51
    invoke-virtual {v1, v2}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    invoke-virtual {v1, p1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    const/16 v2, 0x202c

    invoke-virtual {v1, v2}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    goto :goto_60

    :cond_5d
    invoke-virtual {v1, p1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    :goto_60
    if-eqz v0, :cond_65

    sget-object v0, Lr0/c;->b:Lr0/c$d;

    goto :goto_67

    :cond_65
    sget-object v0, Lr0/c;->a:Lr0/c$d;

    :goto_67
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    invoke-virtual {v0, p1, v2}, Lr0/c$c;->b(Ljava/lang/CharSequence;I)Z

    move-result v0

    if-nez v8, :cond_7b

    if-nez v0, :cond_79

    invoke-static {p1}, Lr0/a;->b(Ljava/lang/CharSequence;)I

    move-result v2

    if-ne v2, v7, :cond_7b

    :cond_79
    move-object v3, v6

    goto :goto_86

    :cond_7b
    if-eqz v8, :cond_86

    if-eqz v0, :cond_85

    invoke-static {p1}, Lr0/a;->b(Ljava/lang/CharSequence;)I

    move-result p1

    if-ne p1, v5, :cond_86

    :cond_85
    move-object v3, v4

    :cond_86
    :goto_86
    invoke-virtual {v1, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    return-object v1
.end method

###### Class r0.a.C0322a (r0.a$a)
.class public final Lr0/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field public static final e:[B


# instance fields
.field public final a:Ljava/lang/CharSequence;

.field public final b:I

.field public c:I

.field public d:C


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const/16 v0, 0x700

    new-array v1, v0, [B

    sput-object v1, Lr0/a$a;->e:[B

    const/4 v1, 0x0

    :goto_7
    if-ge v1, v0, :cond_14

    sget-object v2, Lr0/a$a;->e:[B

    invoke-static {v1}, Ljava/lang/Character;->getDirectionality(I)B

    move-result v3

    aput-byte v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_14
    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lr0/a$a;->a:Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    iput p1, p0, Lr0/a$a;->b:I

    return-void
.end method


# virtual methods
.method public final a()B
    .registers 4

    iget v0, p0, Lr0/a$a;->c:I

    add-int/lit8 v0, v0, -0x1

    iget-object v1, p0, Lr0/a$a;->a:Ljava/lang/CharSequence;

    invoke-interface {v1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    iput-char v0, p0, Lr0/a$a;->d:C

    invoke-static {v0}, Ljava/lang/Character;->isLowSurrogate(C)Z

    move-result v0

    if-eqz v0, :cond_26

    iget v0, p0, Lr0/a$a;->c:I

    invoke-static {v1, v0}, Ljava/lang/Character;->codePointBefore(Ljava/lang/CharSequence;I)I

    move-result v0

    iget v1, p0, Lr0/a$a;->c:I

    invoke-static {v0}, Ljava/lang/Character;->charCount(I)I

    move-result v2

    sub-int/2addr v1, v2

    iput v1, p0, Lr0/a$a;->c:I

    invoke-static {v0}, Ljava/lang/Character;->getDirectionality(I)B

    move-result v0

    return v0

    :cond_26
    iget v0, p0, Lr0/a$a;->c:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lr0/a$a;->c:I

    iget-char v0, p0, Lr0/a$a;->d:C

    const/16 v1, 0x700

    if-ge v0, v1, :cond_37

    sget-object v1, Lr0/a$a;->e:[B

    aget-byte v0, v1, v0

    goto :goto_3b

    :cond_37
    invoke-static {v0}, Ljava/lang/Character;->getDirectionality(C)B

    move-result v0

    :goto_3b
    return v0
.end method
