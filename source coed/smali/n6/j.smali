###### Class n6.j (n6.j)
.class public final Ln6/j;
.super Ljava/lang/Object;


# static fields
.field public static final c:Ln6/j;

.field public static final d:Ljava/util/regex/Pattern;


# instance fields
.field public final a:J

.field public final b:J


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Ln6/j;

    const-wide/16 v1, 0x0

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct {v0, v1, v2, v3, v4}, Ln6/j;-><init>(JJ)V

    sput-object v0, Ln6/j;->c:Ln6/j;

    const-string v0, "npt=([.\\d]+|now)\\s?-\\s?([.\\d]+)?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ln6/j;->d:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>(JJ)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Ln6/j;->a:J

    iput-wide p3, p0, Ln6/j;->b:J

    return-void
.end method

.method public static a(Ljava/lang/String;)Ln6/j;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    sget-object v0, Ln6/j;->d:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    invoke-static {v0}, Ld7/a;->b(Z)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "now"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/high16 v3, 0x447a0000    # 1000.0f

    if-eqz v2, :cond_22

    const-wide/16 v1, 0x0

    goto :goto_29

    :cond_22
    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    mul-float v1, v1, v3

    float-to-long v1, v1

    :goto_29
    const/4 v4, 0x2

    invoke-virtual {p0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_47

    :try_start_30
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_34
    .catch Ljava/lang/NumberFormatException; {:try_start_30 .. :try_end_34} :catch_41

    mul-float p0, p0, v3

    float-to-long v3, p0

    cmp-long p0, v3, v1

    if-lez p0, :cond_3c

    goto :goto_3d

    :cond_3c
    const/4 v0, 0x0

    :goto_3d
    invoke-static {v0}, Ld7/a;->b(Z)V

    goto :goto_4c

    :catch_41
    move-exception v0

    invoke-static {v0, p0}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object p0

    throw p0

    :cond_47
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    :goto_4c
    new-instance p0, Ln6/j;

    invoke-direct {p0, v1, v2, v3, v4}, Ln6/j;-><init>(JJ)V

    return-object p0
.end method
