###### Class j$.time.temporal.h (j$.time.temporal.h)
.class public abstract enum Lj$/time/temporal/h;
.super Ljava/lang/Enum;

# interfaces
.implements Lj$/time/temporal/q;


# static fields
.field public static final enum DAY_OF_QUARTER:Lj$/time/temporal/h;

.field public static final enum QUARTER_OF_YEAR:Lj$/time/temporal/h;

.field public static final enum WEEK_BASED_YEAR:Lj$/time/temporal/h;

.field public static final enum WEEK_OF_WEEK_BASED_YEAR:Lj$/time/temporal/h;

.field public static final a:[I

.field public static final synthetic b:[Lj$/time/temporal/h;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    new-instance v0, Lj$/time/temporal/d;

    invoke-direct {v0}, Lj$/time/temporal/d;-><init>()V

    sput-object v0, Lj$/time/temporal/h;->DAY_OF_QUARTER:Lj$/time/temporal/h;

    new-instance v1, Lj$/time/temporal/e;

    invoke-direct {v1}, Lj$/time/temporal/e;-><init>()V

    sput-object v1, Lj$/time/temporal/h;->QUARTER_OF_YEAR:Lj$/time/temporal/h;

    new-instance v2, Lj$/time/temporal/f;

    invoke-direct {v2}, Lj$/time/temporal/f;-><init>()V

    sput-object v2, Lj$/time/temporal/h;->WEEK_OF_WEEK_BASED_YEAR:Lj$/time/temporal/h;

    new-instance v3, Lj$/time/temporal/g;

    invoke-direct {v3}, Lj$/time/temporal/g;-><init>()V

    sput-object v3, Lj$/time/temporal/h;->WEEK_BASED_YEAR:Lj$/time/temporal/h;

    const/4 v4, 0x4

    new-array v4, v4, [Lj$/time/temporal/h;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    const/4 v0, 0x1

    aput-object v1, v4, v0

    const/4 v0, 0x2

    aput-object v2, v4, v0

    const/4 v0, 0x3

    aput-object v3, v4, v0

    sput-object v4, Lj$/time/temporal/h;->b:[Lj$/time/temporal/h;

    const/16 v0, 0x8

    new-array v0, v0, [I

    fill-array-data v0, :array_38

    sput-object v0, Lj$/time/temporal/h;->a:[I

    return-void

    nop

    :array_38
    .array-data 4
        0x0
        0x5a
        0xb5
        0x111
        0x0
        0x5b
        0xb6
        0x112
    .end array-data
.end method

.method public static C(I)I
    .registers 3

    const/4 v0, 0x1

    invoke-static {p0, v0, v0}, Lj$/time/f;->K(III)Lj$/time/f;

    move-result-object p0

    invoke-virtual {p0}, Lj$/time/f;->G()Lj$/time/c;

    move-result-object v0

    sget-object v1, Lj$/time/c;->THURSDAY:Lj$/time/c;

    if-eq v0, v1, :cond_1f

    invoke-virtual {p0}, Lj$/time/f;->G()Lj$/time/c;

    move-result-object v0

    sget-object v1, Lj$/time/c;->WEDNESDAY:Lj$/time/c;

    if-ne v0, v1, :cond_1c

    invoke-virtual {p0}, Lj$/time/f;->I()Z

    move-result p0

    if-eqz p0, :cond_1c

    goto :goto_1f

    :cond_1c
    const/16 p0, 0x34

    return p0

    :cond_1f
    :goto_1f
    const/16 p0, 0x35

    return p0
.end method

.method public static s(Lj$/time/f;)I
    .registers 6

    invoke-virtual {p0}, Lj$/time/f;->G()Lj$/time/c;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    invoke-virtual {p0}, Lj$/time/f;->H()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    rsub-int/lit8 v0, v0, 0x3

    add-int/2addr v0, v1

    div-int/lit8 v3, v0, 0x7

    mul-int/lit8 v3, v3, 0x7

    sub-int/2addr v0, v3

    add-int/lit8 v3, v0, -0x3

    const/4 v4, -0x3

    if-ge v3, v4, :cond_1d

    add-int/lit8 v3, v0, 0x4

    :cond_1d
    if-ge v1, v3, :cond_3e

    const/16 v0, 0xb4

    invoke-virtual {p0, v0}, Lj$/time/f;->T(I)Lj$/time/f;

    move-result-object p0

    const-wide/16 v0, -0x1

    invoke-virtual {p0, v0, v1}, Lj$/time/f;->P(J)Lj$/time/f;

    move-result-object p0

    invoke-static {p0}, Lj$/time/temporal/h;->w(Lj$/time/f;)I

    move-result p0

    invoke-static {p0}, Lj$/time/temporal/h;->C(I)I

    move-result p0

    int-to-long v0, p0

    const-wide/16 v2, 0x1

    invoke-static {v2, v3, v0, v1}, Lj$/time/temporal/u;->e(JJ)Lj$/time/temporal/u;

    move-result-object p0

    iget-wide v0, p0, Lj$/time/temporal/u;->d:J

    long-to-int p0, v0

    return p0

    :cond_3e
    sub-int/2addr v1, v3

    div-int/lit8 v1, v1, 0x7

    add-int/2addr v1, v2

    const/16 v0, 0x35

    if-ne v1, v0, :cond_53

    if-eq v3, v4, :cond_53

    const/4 v0, -0x2

    if-ne v3, v0, :cond_52

    invoke-virtual {p0}, Lj$/time/f;->I()Z

    move-result p0

    if-eqz p0, :cond_52

    goto :goto_53

    :cond_52
    return v2

    :cond_53
    :goto_53
    return v1
.end method

.method public static valueOf(Ljava/lang/String;)Lj$/time/temporal/h;
    .registers 2

    const-class v0, Lj$/time/temporal/h;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lj$/time/temporal/h;

    return-object p0
.end method

.method public static values()[Lj$/time/temporal/h;
    .registers 1

    sget-object v0, Lj$/time/temporal/h;->b:[Lj$/time/temporal/h;

    invoke-virtual {v0}, [Lj$/time/temporal/h;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lj$/time/temporal/h;

    return-object v0
.end method

.method public static w(Lj$/time/f;)I
    .registers 5

    iget v0, p0, Lj$/time/f;->a:I

    invoke-virtual {p0}, Lj$/time/f;->H()I

    move-result v1

    const/4 v2, 0x3

    if-gt v1, v2, :cond_18

    invoke-virtual {p0}, Lj$/time/f;->G()Lj$/time/c;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    sub-int/2addr v1, p0

    const/4 p0, -0x2

    if-ge v1, p0, :cond_2f

    add-int/lit8 v0, v0, -0x1

    return v0

    :cond_18
    const/16 v2, 0x16b

    if-lt v1, v2, :cond_2f

    invoke-virtual {p0}, Lj$/time/f;->G()Lj$/time/c;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lj$/time/f;->I()Z

    move-result p0

    sub-int/2addr v1, p0

    sub-int/2addr v1, v3

    if-ltz v1, :cond_2f

    add-int/lit8 v0, v0, 0x1

    :cond_2f
    return v0
.end method


# virtual methods
.method public final isDateBased()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

###### Class j$.time.temporal.d (j$.time.temporal.d)
.class public final enum Lj$/time/temporal/d;
.super Lj$/time/temporal/h;


# direct methods
.method public constructor <init>()V
    .registers 3

    const-string v0, "DAY_OF_QUARTER"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public final i(Lj$/time/temporal/n;)Z
    .registers 3

    sget-object v0, Lj$/time/temporal/a;->DAY_OF_YEAR:Lj$/time/temporal/a;

    invoke-interface {p1, v0}, Lj$/time/temporal/n;->e(Lj$/time/temporal/q;)Z

    move-result v0

    if-eqz v0, :cond_28

    sget-object v0, Lj$/time/temporal/a;->MONTH_OF_YEAR:Lj$/time/temporal/a;

    invoke-interface {p1, v0}, Lj$/time/temporal/n;->e(Lj$/time/temporal/q;)Z

    move-result v0

    if-eqz v0, :cond_28

    sget-object v0, Lj$/time/temporal/a;->YEAR:Lj$/time/temporal/a;

    invoke-interface {p1, v0}, Lj$/time/temporal/n;->e(Lj$/time/temporal/q;)Z

    move-result v0

    if-eqz v0, :cond_28

    sget-object v0, Lj$/time/temporal/j;->a:Lj$/time/temporal/h;

    invoke-static {p1}, Lj$/com/android/tools/r8/a;->u(Lj$/time/temporal/n;)Lj$/time/chrono/m;

    move-result-object p1

    sget-object v0, Lj$/time/chrono/t;->c:Lj$/time/chrono/t;

    invoke-interface {p1, v0}, Lj$/time/chrono/m;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_28

    const/4 p1, 0x1

    return p1

    :cond_28
    const/4 p1, 0x0

    return p1
.end method

.method public final j(Lj$/time/temporal/n;)Lj$/time/temporal/u;
    .registers 10

    invoke-virtual {p0, p1}, Lj$/time/temporal/d;->i(Lj$/time/temporal/n;)Z

    move-result v0

    if-eqz v0, :cond_55

    sget-object v0, Lj$/time/temporal/h;->QUARTER_OF_YEAR:Lj$/time/temporal/h;

    invoke-interface {p1, v0}, Lj$/time/temporal/n;->w(Lj$/time/temporal/q;)J

    move-result-wide v0

    const-wide/16 v2, 0x5b

    const-wide/16 v4, 0x1

    cmp-long v6, v0, v4

    if-nez v6, :cond_31

    sget-object v0, Lj$/time/temporal/a;->YEAR:Lj$/time/temporal/a;

    invoke-interface {p1, v0}, Lj$/time/temporal/n;->w(Lj$/time/temporal/q;)J

    move-result-wide v0

    sget-object p1, Lj$/time/chrono/t;->c:Lj$/time/chrono/t;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0, v1}, Lj$/time/chrono/t;->j(J)Z

    move-result p1

    if-eqz p1, :cond_2a

    invoke-static {v4, v5, v2, v3}, Lj$/time/temporal/u;->e(JJ)Lj$/time/temporal/u;

    move-result-object p1

    return-object p1

    :cond_2a
    const-wide/16 v0, 0x5a

    invoke-static {v4, v5, v0, v1}, Lj$/time/temporal/u;->e(JJ)Lj$/time/temporal/u;

    move-result-object p1

    return-object p1

    :cond_31
    const-wide/16 v6, 0x2

    cmp-long p1, v0, v6

    if-nez p1, :cond_3c

    invoke-static {v4, v5, v2, v3}, Lj$/time/temporal/u;->e(JJ)Lj$/time/temporal/u;

    move-result-object p1

    return-object p1

    :cond_3c
    const-wide/16 v2, 0x3

    cmp-long p1, v0, v2

    if-eqz p1, :cond_4e

    const-wide/16 v2, 0x4

    cmp-long p1, v0, v2

    if-nez p1, :cond_49

    goto :goto_4e

    :cond_49
    invoke-virtual {p0}, Lj$/time/temporal/d;->k()Lj$/time/temporal/u;

    move-result-object p1

    return-object p1

    :cond_4e
    :goto_4e
    const-wide/16 v0, 0x5c

    invoke-static {v4, v5, v0, v1}, Lj$/time/temporal/u;->e(JJ)Lj$/time/temporal/u;

    move-result-object p1

    return-object p1

    :cond_55
    new-instance p1, Lj$/time/temporal/t;

    const-string v0, "Unsupported field: DayOfQuarter"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final k()Lj$/time/temporal/u;
    .registers 5

    const-wide/16 v0, 0x5a

    const-wide/16 v2, 0x5c

    invoke-static {v0, v1, v2, v3}, Lj$/time/temporal/u;->f(JJ)Lj$/time/temporal/u;

    move-result-object v0

    return-object v0
.end method

.method public final l(Lj$/time/temporal/n;)J
    .registers 6

    invoke-virtual {p0, p1}, Lj$/time/temporal/d;->i(Lj$/time/temporal/n;)Z

    move-result v0

    if-eqz v0, :cond_32

    sget-object v0, Lj$/time/temporal/a;->DAY_OF_YEAR:Lj$/time/temporal/a;

    invoke-interface {p1, v0}, Lj$/time/temporal/n;->i(Lj$/time/temporal/q;)I

    move-result v0

    sget-object v1, Lj$/time/temporal/a;->MONTH_OF_YEAR:Lj$/time/temporal/a;

    invoke-interface {p1, v1}, Lj$/time/temporal/n;->i(Lj$/time/temporal/q;)I

    move-result v1

    sget-object v2, Lj$/time/temporal/a;->YEAR:Lj$/time/temporal/a;

    invoke-interface {p1, v2}, Lj$/time/temporal/n;->w(Lj$/time/temporal/q;)J

    move-result-wide v2

    add-int/lit8 v1, v1, -0x1

    div-int/lit8 v1, v1, 0x3

    sget-object p1, Lj$/time/chrono/t;->c:Lj$/time/chrono/t;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v3}, Lj$/time/chrono/t;->j(J)Z

    move-result p1

    if-eqz p1, :cond_29

    const/4 p1, 0x4

    goto :goto_2a

    :cond_29
    const/4 p1, 0x0

    :goto_2a
    add-int/2addr v1, p1

    sget-object p1, Lj$/time/temporal/h;->a:[I

    aget p1, p1, v1

    sub-int/2addr v0, p1

    int-to-long v0, v0

    return-wide v0

    :cond_32
    new-instance p1, Lj$/time/temporal/t;

    const-string v0, "Unsupported field: DayOfQuarter"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final o(Lj$/time/temporal/m;J)Lj$/time/temporal/m;
    .registers 9

    invoke-virtual {p0, p1}, Lj$/time/temporal/d;->l(Lj$/time/temporal/n;)J

    move-result-wide v0

    invoke-virtual {p0}, Lj$/time/temporal/d;->k()Lj$/time/temporal/u;

    move-result-object v2

    invoke-virtual {v2, p2, p3, p0}, Lj$/time/temporal/u;->b(JLj$/time/temporal/q;)V

    sget-object v2, Lj$/time/temporal/a;->DAY_OF_YEAR:Lj$/time/temporal/a;

    invoke-interface {p1, v2}, Lj$/time/temporal/n;->w(Lj$/time/temporal/q;)J

    move-result-wide v3

    sub-long/2addr p2, v0

    add-long/2addr p2, v3

    invoke-interface {p1, p2, p3, v2}, Lj$/time/temporal/m;->c(JLj$/time/temporal/q;)Lj$/time/temporal/m;

    move-result-object p1

    return-object p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    const-string v0, "DayOfQuarter"

    return-object v0
.end method

###### Class j$.time.temporal.e (j$.time.temporal.e)
.class public final enum Lj$/time/temporal/e;
.super Lj$/time/temporal/h;


# direct methods
.method public constructor <init>()V
    .registers 3

    const-string v0, "QUARTER_OF_YEAR"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public final i(Lj$/time/temporal/n;)Z
    .registers 3

    sget-object v0, Lj$/time/temporal/a;->MONTH_OF_YEAR:Lj$/time/temporal/a;

    invoke-interface {p1, v0}, Lj$/time/temporal/n;->e(Lj$/time/temporal/q;)Z

    move-result v0

    if-eqz v0, :cond_18

    sget-object v0, Lj$/time/temporal/j;->a:Lj$/time/temporal/h;

    invoke-static {p1}, Lj$/com/android/tools/r8/a;->u(Lj$/time/temporal/n;)Lj$/time/chrono/m;

    move-result-object p1

    sget-object v0, Lj$/time/chrono/t;->c:Lj$/time/chrono/t;

    invoke-interface {p1, v0}, Lj$/time/chrono/m;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_18

    const/4 p1, 0x1

    return p1

    :cond_18
    const/4 p1, 0x0

    return p1
.end method

.method public final j(Lj$/time/temporal/n;)Lj$/time/temporal/u;
    .registers 3

    invoke-virtual {p0, p1}, Lj$/time/temporal/e;->i(Lj$/time/temporal/n;)Z

    move-result p1

    if-eqz p1, :cond_b

    invoke-virtual {p0}, Lj$/time/temporal/e;->k()Lj$/time/temporal/u;

    move-result-object p1

    return-object p1

    :cond_b
    new-instance p1, Lj$/time/temporal/t;

    const-string v0, "Unsupported field: QuarterOfYear"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final k()Lj$/time/temporal/u;
    .registers 5

    const-wide/16 v0, 0x1

    const-wide/16 v2, 0x4

    invoke-static {v0, v1, v2, v3}, Lj$/time/temporal/u;->e(JJ)Lj$/time/temporal/u;

    move-result-object v0

    return-object v0
.end method

.method public final l(Lj$/time/temporal/n;)J
    .registers 6

    invoke-virtual {p0, p1}, Lj$/time/temporal/e;->i(Lj$/time/temporal/n;)Z

    move-result v0

    if-eqz v0, :cond_13

    sget-object v0, Lj$/time/temporal/a;->MONTH_OF_YEAR:Lj$/time/temporal/a;

    invoke-interface {p1, v0}, Lj$/time/temporal/n;->w(Lj$/time/temporal/q;)J

    move-result-wide v0

    const-wide/16 v2, 0x2

    add-long/2addr v0, v2

    const-wide/16 v2, 0x3

    div-long/2addr v0, v2

    return-wide v0

    :cond_13
    new-instance p1, Lj$/time/temporal/t;

    const-string v0, "Unsupported field: QuarterOfYear"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final o(Lj$/time/temporal/m;J)Lj$/time/temporal/m;
    .registers 9

    invoke-virtual {p0, p1}, Lj$/time/temporal/e;->l(Lj$/time/temporal/n;)J

    move-result-wide v0

    invoke-virtual {p0}, Lj$/time/temporal/e;->k()Lj$/time/temporal/u;

    move-result-object v2

    invoke-virtual {v2, p2, p3, p0}, Lj$/time/temporal/u;->b(JLj$/time/temporal/q;)V

    sget-object v2, Lj$/time/temporal/a;->MONTH_OF_YEAR:Lj$/time/temporal/a;

    invoke-interface {p1, v2}, Lj$/time/temporal/n;->w(Lj$/time/temporal/q;)J

    move-result-wide v3

    sub-long/2addr p2, v0

    const-wide/16 v0, 0x3

    mul-long p2, p2, v0

    add-long/2addr p2, v3

    invoke-interface {p1, p2, p3, v2}, Lj$/time/temporal/m;->c(JLj$/time/temporal/q;)Lj$/time/temporal/m;

    move-result-object p1

    return-object p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    const-string v0, "QuarterOfYear"

    return-object v0
.end method

###### Class j$.time.temporal.f (j$.time.temporal.f)
.class public final enum Lj$/time/temporal/f;
.super Lj$/time/temporal/h;


# direct methods
.method public constructor <init>()V
    .registers 3

    const-string v0, "WEEK_OF_WEEK_BASED_YEAR"

    const/4 v1, 0x2

    invoke-direct {p0, v0, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public final i(Lj$/time/temporal/n;)Z
    .registers 3

    sget-object v0, Lj$/time/temporal/a;->EPOCH_DAY:Lj$/time/temporal/a;

    invoke-interface {p1, v0}, Lj$/time/temporal/n;->e(Lj$/time/temporal/q;)Z

    move-result v0

    if-eqz v0, :cond_18

    sget-object v0, Lj$/time/temporal/j;->a:Lj$/time/temporal/h;

    invoke-static {p1}, Lj$/com/android/tools/r8/a;->u(Lj$/time/temporal/n;)Lj$/time/chrono/m;

    move-result-object p1

    sget-object v0, Lj$/time/chrono/t;->c:Lj$/time/chrono/t;

    invoke-interface {p1, v0}, Lj$/time/chrono/m;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_18

    const/4 p1, 0x1

    return p1

    :cond_18
    const/4 p1, 0x0

    return p1
.end method

.method public final j(Lj$/time/temporal/n;)Lj$/time/temporal/u;
    .registers 6

    invoke-virtual {p0, p1}, Lj$/time/temporal/f;->i(Lj$/time/temporal/n;)Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-static {p1}, Lj$/time/f;->E(Lj$/time/temporal/n;)Lj$/time/f;

    move-result-object p1

    invoke-static {p1}, Lj$/time/temporal/h;->w(Lj$/time/f;)I

    move-result p1

    invoke-static {p1}, Lj$/time/temporal/h;->C(I)I

    move-result p1

    int-to-long v0, p1

    const-wide/16 v2, 0x1

    invoke-static {v2, v3, v0, v1}, Lj$/time/temporal/u;->e(JJ)Lj$/time/temporal/u;

    move-result-object p1

    return-object p1

    :cond_1a
    new-instance p1, Lj$/time/temporal/t;

    const-string v0, "Unsupported field: WeekOfWeekBasedYear"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final k()Lj$/time/temporal/u;
    .registers 5

    const-wide/16 v0, 0x34

    const-wide/16 v2, 0x35

    invoke-static {v0, v1, v2, v3}, Lj$/time/temporal/u;->f(JJ)Lj$/time/temporal/u;

    move-result-object v0

    return-object v0
.end method

.method public final l(Lj$/time/temporal/n;)J
    .registers 4

    invoke-virtual {p0, p1}, Lj$/time/temporal/f;->i(Lj$/time/temporal/n;)Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-static {p1}, Lj$/time/f;->E(Lj$/time/temporal/n;)Lj$/time/f;

    move-result-object p1

    invoke-static {p1}, Lj$/time/temporal/h;->s(Lj$/time/f;)I

    move-result p1

    int-to-long v0, p1

    return-wide v0

    :cond_10
    new-instance p1, Lj$/time/temporal/t;

    const-string v0, "Unsupported field: WeekOfWeekBasedYear"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final o(Lj$/time/temporal/m;J)Lj$/time/temporal/m;
    .registers 6

    invoke-virtual {p0}, Lj$/time/temporal/f;->k()Lj$/time/temporal/u;

    move-result-object v0

    invoke-virtual {v0, p2, p3, p0}, Lj$/time/temporal/u;->b(JLj$/time/temporal/q;)V

    invoke-virtual {p0, p1}, Lj$/time/temporal/f;->l(Lj$/time/temporal/n;)J

    move-result-wide v0

    invoke-static {p2, p3, v0, v1}, Lj$/com/android/tools/r8/a;->B(JJ)J

    move-result-wide p2

    sget-object v0, Lj$/time/temporal/b;->WEEKS:Lj$/time/temporal/b;

    invoke-interface {p1, p2, p3, v0}, Lj$/time/temporal/m;->d(JLj$/time/temporal/s;)Lj$/time/temporal/m;

    move-result-object p1

    return-object p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    const-string v0, "WeekOfWeekBasedYear"

    return-object v0
.end method

###### Class j$.time.temporal.g (j$.time.temporal.g)
.class public final enum Lj$/time/temporal/g;
.super Lj$/time/temporal/h;


# direct methods
.method public constructor <init>()V
    .registers 3

    const-string v0, "WEEK_BASED_YEAR"

    const/4 v1, 0x3

    invoke-direct {p0, v0, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public final i(Lj$/time/temporal/n;)Z
    .registers 3

    sget-object v0, Lj$/time/temporal/a;->EPOCH_DAY:Lj$/time/temporal/a;

    invoke-interface {p1, v0}, Lj$/time/temporal/n;->e(Lj$/time/temporal/q;)Z

    move-result v0

    if-eqz v0, :cond_18

    sget-object v0, Lj$/time/temporal/j;->a:Lj$/time/temporal/h;

    invoke-static {p1}, Lj$/com/android/tools/r8/a;->u(Lj$/time/temporal/n;)Lj$/time/chrono/m;

    move-result-object p1

    sget-object v0, Lj$/time/chrono/t;->c:Lj$/time/chrono/t;

    invoke-interface {p1, v0}, Lj$/time/chrono/m;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_18

    const/4 p1, 0x1

    return p1

    :cond_18
    const/4 p1, 0x0

    return p1
.end method

.method public final j(Lj$/time/temporal/n;)Lj$/time/temporal/u;
    .registers 3

    invoke-virtual {p0, p1}, Lj$/time/temporal/g;->i(Lj$/time/temporal/n;)Z

    move-result p1

    if-eqz p1, :cond_b

    invoke-virtual {p0}, Lj$/time/temporal/g;->k()Lj$/time/temporal/u;

    move-result-object p1

    return-object p1

    :cond_b
    new-instance p1, Lj$/time/temporal/t;

    const-string v0, "Unsupported field: WeekBasedYear"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final k()Lj$/time/temporal/u;
    .registers 2

    sget-object v0, Lj$/time/temporal/a;->YEAR:Lj$/time/temporal/a;

    iget-object v0, v0, Lj$/time/temporal/a;->b:Lj$/time/temporal/u;

    return-object v0
.end method

.method public final l(Lj$/time/temporal/n;)J
    .registers 4

    invoke-virtual {p0, p1}, Lj$/time/temporal/g;->i(Lj$/time/temporal/n;)Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-static {p1}, Lj$/time/f;->E(Lj$/time/temporal/n;)Lj$/time/f;

    move-result-object p1

    invoke-static {p1}, Lj$/time/temporal/h;->w(Lj$/time/f;)I

    move-result p1

    int-to-long v0, p1

    return-wide v0

    :cond_10
    new-instance p1, Lj$/time/temporal/t;

    const-string v0, "Unsupported field: WeekBasedYear"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final o(Lj$/time/temporal/m;J)Lj$/time/temporal/m;
    .registers 8

    invoke-virtual {p0, p1}, Lj$/time/temporal/g;->i(Lj$/time/temporal/n;)Z

    move-result v0

    if-eqz v0, :cond_45

    sget-object v0, Lj$/time/temporal/a;->YEAR:Lj$/time/temporal/a;

    iget-object v0, v0, Lj$/time/temporal/a;->b:Lj$/time/temporal/u;

    sget-object v1, Lj$/time/temporal/h;->WEEK_BASED_YEAR:Lj$/time/temporal/h;

    invoke-virtual {v0, p2, p3, v1}, Lj$/time/temporal/u;->a(JLj$/time/temporal/q;)I

    move-result p2

    invoke-static {p1}, Lj$/time/f;->E(Lj$/time/temporal/n;)Lj$/time/f;

    move-result-object p3

    sget-object v0, Lj$/time/temporal/a;->DAY_OF_WEEK:Lj$/time/temporal/a;

    invoke-virtual {p3, v0}, Lj$/time/f;->i(Lj$/time/temporal/q;)I

    move-result v1

    invoke-static {p3}, Lj$/time/temporal/h;->s(Lj$/time/f;)I

    move-result p3

    const/16 v2, 0x35

    if-ne p3, v2, :cond_2c

    invoke-static {p2}, Lj$/time/temporal/h;->C(I)I

    move-result v2

    const/16 v3, 0x34

    if-ne v2, v3, :cond_2c

    const/16 p3, 0x34

    :cond_2c
    const/4 v2, 0x4

    const/4 v3, 0x1

    invoke-static {p2, v3, v2}, Lj$/time/f;->K(III)Lj$/time/f;

    move-result-object p2

    invoke-virtual {p2, v0}, Lj$/time/f;->i(Lj$/time/temporal/q;)I

    move-result v0

    sub-int/2addr v1, v0

    sub-int/2addr p3, v3

    mul-int/lit8 p3, p3, 0x7

    add-int/2addr p3, v1

    int-to-long v0, p3

    invoke-virtual {p2, v0, v1}, Lj$/time/f;->N(J)Lj$/time/f;

    move-result-object p2

    invoke-interface {p1, p2}, Lj$/time/temporal/m;->j(Lj$/time/f;)Lj$/time/temporal/m;

    move-result-object p1

    return-object p1

    :cond_45
    new-instance p1, Lj$/time/temporal/t;

    const-string p2, "Unsupported field: WeekBasedYear"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    const-string v0, "WeekBasedYear"

    return-object v0
.end method
