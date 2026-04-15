.class public Lcn/hutool/core/date/DatePattern;
.super Ljava/lang/Object;
.source "DatePattern.java"


# static fields
.field public static final CHINESE_DATE_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

.field public static final CHINESE_DATE_FORMATTER:Ljava/time/format/DateTimeFormatter;

.field public static final CHINESE_DATE_PATTERN:Ljava/lang/String;

.field public static final CHINESE_DATE_TIME_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

.field public static final CHINESE_DATE_TIME_FORMATTER:Ljava/time/format/DateTimeFormatter;

.field public static final CHINESE_DATE_TIME_PATTERN:Ljava/lang/String;

.field public static final HTTP_DATETIME_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

.field public static final HTTP_DATETIME_PATTERN:Ljava/lang/String;

.field public static final ISO8601_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

.field public static final ISO8601_FORMATTER:Ljava/time/format/DateTimeFormatter;

.field public static final ISO8601_PATTERN:Ljava/lang/String;

.field public static final JDK_DATETIME_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

.field public static final JDK_DATETIME_PATTERN:Ljava/lang/String;

.field public static final NORM_DATETIME_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

.field public static final NORM_DATETIME_FORMATTER:Ljava/time/format/DateTimeFormatter;

.field public static final NORM_DATETIME_MINUTE_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

.field public static final NORM_DATETIME_MINUTE_FORMATTER:Ljava/time/format/DateTimeFormatter;

.field public static final NORM_DATETIME_MINUTE_PATTERN:Ljava/lang/String;

.field public static final NORM_DATETIME_MS_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

.field public static final NORM_DATETIME_MS_FORMATTER:Ljava/time/format/DateTimeFormatter;

.field public static final NORM_DATETIME_MS_PATTERN:Ljava/lang/String;

.field public static final NORM_DATETIME_PATTERN:Ljava/lang/String;

.field public static final NORM_DATE_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

.field public static final NORM_DATE_FORMATTER:Ljava/time/format/DateTimeFormatter;

.field public static final NORM_DATE_PATTERN:Ljava/lang/String;

.field public static final NORM_MONTH_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

.field public static final NORM_MONTH_FORMATTER:Ljava/time/format/DateTimeFormatter;

.field public static final NORM_MONTH_PATTERN:Ljava/lang/String;

.field public static final NORM_TIME_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

.field public static final NORM_TIME_FORMATTER:Ljava/time/format/DateTimeFormatter;

.field public static final NORM_TIME_PATTERN:Ljava/lang/String;

.field public static final NORM_YEAR_PATTERN:Ljava/lang/String;

.field public static final PURE_DATETIME_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

.field public static final PURE_DATETIME_FORMATTER:Ljava/time/format/DateTimeFormatter;

.field public static final PURE_DATETIME_MS_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

.field public static final PURE_DATETIME_MS_FORMATTER:Ljava/time/format/DateTimeFormatter;

.field public static final PURE_DATETIME_MS_PATTERN:Ljava/lang/String;

.field public static final PURE_DATETIME_PATTERN:Ljava/lang/String;

.field public static final PURE_DATE_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

.field public static final PURE_DATE_FORMATTER:Ljava/time/format/DateTimeFormatter;

.field public static final PURE_DATE_PATTERN:Ljava/lang/String;

.field public static final PURE_TIME_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

.field public static final PURE_TIME_FORMATTER:Ljava/time/format/DateTimeFormatter;

.field public static final PURE_TIME_PATTERN:Ljava/lang/String;

.field public static final REGEX_NORM:Ljava/util/regex/Pattern;

.field public static final SIMPLE_MONTH_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

.field public static final SIMPLE_MONTH_FORMATTER:Ljava/time/format/DateTimeFormatter;

.field public static final SIMPLE_MONTH_PATTERN:Ljava/lang/String;

.field public static final UTC_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

.field public static final UTC_MS_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

.field public static final UTC_MS_PATTERN:Ljava/lang/String;

.field public static final UTC_MS_WITH_XXX_OFFSET_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

.field public static final UTC_MS_WITH_XXX_OFFSET_PATTERN:Ljava/lang/String;

.field public static final UTC_MS_WITH_ZONE_OFFSET_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

.field public static final UTC_MS_WITH_ZONE_OFFSET_PATTERN:Ljava/lang/String;

.field public static final UTC_PATTERN:Ljava/lang/String;

.field public static final UTC_SIMPLE_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

.field public static final UTC_SIMPLE_MS_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

.field public static final UTC_SIMPLE_MS_PATTERN:Ljava/lang/String;

.field public static final UTC_SIMPLE_PATTERN:Ljava/lang/String;

.field public static final UTC_WITH_XXX_OFFSET_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

.field public static final UTC_WITH_XXX_OFFSET_PATTERN:Ljava/lang/String;

.field public static final UTC_WITH_ZONE_OFFSET_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

.field public static final UTC_WITH_ZONE_OFFSET_PATTERN:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const v0, 0x162

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->CHINESE_DATE_PATTERN:Ljava/lang/String;

    const v0, 0x163

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->CHINESE_DATE_TIME_PATTERN:Ljava/lang/String;

    const v0, 0x169

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->HTTP_DATETIME_PATTERN:Ljava/lang/String;

    const v0, 0x161

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->ISO8601_PATTERN:Ljava/lang/String;

    const v0, 0x16a

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->JDK_DATETIME_PATTERN:Ljava/lang/String;

    const v0, 0x15e

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->NORM_DATETIME_MINUTE_PATTERN:Ljava/lang/String;

    const v0, 0x160

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->NORM_DATETIME_MS_PATTERN:Ljava/lang/String;

    const v0, 0x15f

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->NORM_DATETIME_PATTERN:Ljava/lang/String;

    const v0, 0x15c

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->NORM_DATE_PATTERN:Ljava/lang/String;

    const v0, 0x15a

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->NORM_MONTH_PATTERN:Ljava/lang/String;

    const v0, 0x15d

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->NORM_TIME_PATTERN:Ljava/lang/String;

    const v0, 0x174

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->NORM_YEAR_PATTERN:Ljava/lang/String;

    const v0, 0x167

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->PURE_DATETIME_MS_PATTERN:Ljava/lang/String;

    const v0, 0x166

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->PURE_DATETIME_PATTERN:Ljava/lang/String;

    const v0, 0x164

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->PURE_DATE_PATTERN:Ljava/lang/String;

    const v0, 0x165

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->PURE_TIME_PATTERN:Ljava/lang/String;

    const v0, 0x15b

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->SIMPLE_MONTH_PATTERN:Ljava/lang/String;

    const v0, 0x171

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->UTC_MS_PATTERN:Ljava/lang/String;

    const v0, 0x173

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->UTC_MS_WITH_XXX_OFFSET_PATTERN:Ljava/lang/String;

    const v0, 0x172

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->UTC_MS_WITH_ZONE_OFFSET_PATTERN:Ljava/lang/String;

    const v0, 0x16e

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->UTC_PATTERN:Ljava/lang/String;

    const v0, 0x16c

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->UTC_SIMPLE_MS_PATTERN:Ljava/lang/String;

    const v0, 0x16b

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->UTC_SIMPLE_PATTERN:Ljava/lang/String;

    const v0, 0x170

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->UTC_WITH_XXX_OFFSET_PATTERN:Ljava/lang/String;

    const v0, 0x16f

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->UTC_WITH_ZONE_OFFSET_PATTERN:Ljava/lang/String;

    const v0, 0x159

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->REGEX_NORM:Ljava/util/regex/Pattern;

    const v0, 0x15a

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/core/date/format/FastDateFormat;->getInstance(Ljava/lang/String;)Lcn/hutool/core/date/format/FastDateFormat;

    move-result-object v1

    sput-object v1, Lcn/hutool/core/date/DatePattern;->NORM_MONTH_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

    invoke-static {v0}, Lcn/hutool/core/date/DatePattern;->createFormatter(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->NORM_MONTH_FORMATTER:Ljava/time/format/DateTimeFormatter;

    const v0, 0x15b

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/core/date/format/FastDateFormat;->getInstance(Ljava/lang/String;)Lcn/hutool/core/date/format/FastDateFormat;

    move-result-object v1

    sput-object v1, Lcn/hutool/core/date/DatePattern;->SIMPLE_MONTH_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

    invoke-static {v0}, Lcn/hutool/core/date/DatePattern;->createFormatter(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->SIMPLE_MONTH_FORMATTER:Ljava/time/format/DateTimeFormatter;

    const v0, 0x15c

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/core/date/format/FastDateFormat;->getInstance(Ljava/lang/String;)Lcn/hutool/core/date/format/FastDateFormat;

    move-result-object v1

    sput-object v1, Lcn/hutool/core/date/DatePattern;->NORM_DATE_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

    invoke-static {v0}, Lcn/hutool/core/date/DatePattern;->createFormatter(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->NORM_DATE_FORMATTER:Ljava/time/format/DateTimeFormatter;

    const v0, 0x15d

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/core/date/format/FastDateFormat;->getInstance(Ljava/lang/String;)Lcn/hutool/core/date/format/FastDateFormat;

    move-result-object v1

    sput-object v1, Lcn/hutool/core/date/DatePattern;->NORM_TIME_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

    invoke-static {v0}, Lcn/hutool/core/date/DatePattern;->createFormatter(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->NORM_TIME_FORMATTER:Ljava/time/format/DateTimeFormatter;

    const v0, 0x15e

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/core/date/format/FastDateFormat;->getInstance(Ljava/lang/String;)Lcn/hutool/core/date/format/FastDateFormat;

    move-result-object v1

    sput-object v1, Lcn/hutool/core/date/DatePattern;->NORM_DATETIME_MINUTE_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

    invoke-static {v0}, Lcn/hutool/core/date/DatePattern;->createFormatter(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->NORM_DATETIME_MINUTE_FORMATTER:Ljava/time/format/DateTimeFormatter;

    const v0, 0x15f

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/core/date/format/FastDateFormat;->getInstance(Ljava/lang/String;)Lcn/hutool/core/date/format/FastDateFormat;

    move-result-object v1

    sput-object v1, Lcn/hutool/core/date/DatePattern;->NORM_DATETIME_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

    invoke-static {v0}, Lcn/hutool/core/date/DatePattern;->createFormatter(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->NORM_DATETIME_FORMATTER:Ljava/time/format/DateTimeFormatter;

    const v0, 0x160

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/core/date/format/FastDateFormat;->getInstance(Ljava/lang/String;)Lcn/hutool/core/date/format/FastDateFormat;

    move-result-object v1

    sput-object v1, Lcn/hutool/core/date/DatePattern;->NORM_DATETIME_MS_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

    invoke-static {v0}, Lcn/hutool/core/date/DatePattern;->createFormatter(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->NORM_DATETIME_MS_FORMATTER:Ljava/time/format/DateTimeFormatter;

    const v0, 0x161

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/core/date/format/FastDateFormat;->getInstance(Ljava/lang/String;)Lcn/hutool/core/date/format/FastDateFormat;

    move-result-object v1

    sput-object v1, Lcn/hutool/core/date/DatePattern;->ISO8601_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

    invoke-static {v0}, Lcn/hutool/core/date/DatePattern;->createFormatter(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->ISO8601_FORMATTER:Ljava/time/format/DateTimeFormatter;

    const v0, 0x162

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/core/date/format/FastDateFormat;->getInstance(Ljava/lang/String;)Lcn/hutool/core/date/format/FastDateFormat;

    move-result-object v1

    sput-object v1, Lcn/hutool/core/date/DatePattern;->CHINESE_DATE_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

    invoke-static {v0}, Lcn/hutool/core/date/DatePattern;->createFormatter(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->CHINESE_DATE_FORMATTER:Ljava/time/format/DateTimeFormatter;

    const v0, 0x163

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/core/date/format/FastDateFormat;->getInstance(Ljava/lang/String;)Lcn/hutool/core/date/format/FastDateFormat;

    move-result-object v1

    sput-object v1, Lcn/hutool/core/date/DatePattern;->CHINESE_DATE_TIME_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

    invoke-static {v0}, Lcn/hutool/core/date/DatePattern;->createFormatter(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->CHINESE_DATE_TIME_FORMATTER:Ljava/time/format/DateTimeFormatter;

    const v0, 0x164

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/core/date/format/FastDateFormat;->getInstance(Ljava/lang/String;)Lcn/hutool/core/date/format/FastDateFormat;

    move-result-object v1

    sput-object v1, Lcn/hutool/core/date/DatePattern;->PURE_DATE_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

    invoke-static {v0}, Lcn/hutool/core/date/DatePattern;->createFormatter(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->PURE_DATE_FORMATTER:Ljava/time/format/DateTimeFormatter;

    const v0, 0x165

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/core/date/format/FastDateFormat;->getInstance(Ljava/lang/String;)Lcn/hutool/core/date/format/FastDateFormat;

    move-result-object v1

    sput-object v1, Lcn/hutool/core/date/DatePattern;->PURE_TIME_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

    invoke-static {v0}, Lcn/hutool/core/date/DatePattern;->createFormatter(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->PURE_TIME_FORMATTER:Ljava/time/format/DateTimeFormatter;

    const v0, 0x166

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/core/date/format/FastDateFormat;->getInstance(Ljava/lang/String;)Lcn/hutool/core/date/format/FastDateFormat;

    move-result-object v1

    sput-object v1, Lcn/hutool/core/date/DatePattern;->PURE_DATETIME_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

    invoke-static {v0}, Lcn/hutool/core/date/DatePattern;->createFormatter(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->PURE_DATETIME_FORMATTER:Ljava/time/format/DateTimeFormatter;

    const v0, 0x167

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/core/date/format/FastDateFormat;->getInstance(Ljava/lang/String;)Lcn/hutool/core/date/format/FastDateFormat;

    move-result-object v1

    sput-object v1, Lcn/hutool/core/date/DatePattern;->PURE_DATETIME_MS_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

    invoke-static {v0}, Lcn/hutool/core/date/DatePattern;->createFormatter(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->PURE_DATETIME_MS_FORMATTER:Ljava/time/format/DateTimeFormatter;

    const v0, 0x168

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const v2, 0x169

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0, v1}, Lcn/hutool/core/date/format/FastDateFormat;->getInstance(Ljava/lang/String;Ljava/util/TimeZone;Ljava/util/Locale;)Lcn/hutool/core/date/format/FastDateFormat;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->HTTP_DATETIME_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

    const v0, 0x16a

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v0, v1}, Lcn/hutool/core/date/format/FastDateFormat;->getInstance(Ljava/lang/String;Ljava/util/Locale;)Lcn/hutool/core/date/format/FastDateFormat;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->JDK_DATETIME_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

    const v0, 0x16b

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/core/date/format/FastDateFormat;->getInstance(Ljava/lang/String;)Lcn/hutool/core/date/format/FastDateFormat;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->UTC_SIMPLE_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

    const v0, 0x16c

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/core/date/format/FastDateFormat;->getInstance(Ljava/lang/String;)Lcn/hutool/core/date/format/FastDateFormat;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->UTC_SIMPLE_MS_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

    const v0, 0x16d

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    const v2, 0x16e

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Lcn/hutool/core/date/format/FastDateFormat;->getInstance(Ljava/lang/String;Ljava/util/TimeZone;)Lcn/hutool/core/date/format/FastDateFormat;

    move-result-object v1

    sput-object v1, Lcn/hutool/core/date/DatePattern;->UTC_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

    const v1, 0x16f

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v2

    invoke-static {v1, v2}, Lcn/hutool/core/date/format/FastDateFormat;->getInstance(Ljava/lang/String;Ljava/util/TimeZone;)Lcn/hutool/core/date/format/FastDateFormat;

    move-result-object v1

    sput-object v1, Lcn/hutool/core/date/DatePattern;->UTC_WITH_ZONE_OFFSET_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

    const v1, 0x170

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/hutool/core/date/format/FastDateFormat;->getInstance(Ljava/lang/String;)Lcn/hutool/core/date/format/FastDateFormat;

    move-result-object v1

    sput-object v1, Lcn/hutool/core/date/DatePattern;->UTC_WITH_XXX_OFFSET_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

    const v1, 0x171

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v2

    invoke-static {v1, v2}, Lcn/hutool/core/date/format/FastDateFormat;->getInstance(Ljava/lang/String;Ljava/util/TimeZone;)Lcn/hutool/core/date/format/FastDateFormat;

    move-result-object v1

    sput-object v1, Lcn/hutool/core/date/DatePattern;->UTC_MS_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

    const v1, 0x172

    invoke-static {v1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v0

    invoke-static {v1, v0}, Lcn/hutool/core/date/format/FastDateFormat;->getInstance(Ljava/lang/String;Ljava/util/TimeZone;)Lcn/hutool/core/date/format/FastDateFormat;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->UTC_MS_WITH_ZONE_OFFSET_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

    const v0, 0x173

    invoke-static {v0}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/hutool/core/date/format/FastDateFormat;->getInstance(Ljava/lang/String;)Lcn/hutool/core/date/format/FastDateFormat;

    move-result-object v0

    sput-object v0, Lcn/hutool/core/date/DatePattern;->UTC_MS_WITH_XXX_OFFSET_FORMAT:Lcn/hutool/core/date/format/FastDateFormat;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createFormatter(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;
    .locals 1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {p0, v0}, Ljava/time/format/DateTimeFormatter;->ofPattern(Ljava/lang/String;Ljava/util/Locale;)Ljava/time/format/DateTimeFormatter;

    move-result-object p0

    invoke-static {}, Ljava/time/ZoneId;->systemDefault()Ljava/time/ZoneId;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/time/format/DateTimeFormatter;->withZone(Ljava/time/ZoneId;)Ljava/time/format/DateTimeFormatter;

    move-result-object p0

    return-object p0
.end method
