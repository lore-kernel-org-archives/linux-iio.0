Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798549833;
	b=h66aAfMDubtpP+jlXGBc9dATYSBX244AywY5IHPN1chZrcQ56rAGR0NLwTtOmvshc8bt
	 nJE6Sp/JrAGkkyYV8V0pjyywCitVhd4fUvhKQPnrzAQFXQphrOxh0M7NTF1o2K/wkZ+MA
	 cXL7uDmXlPQidPZ3cABNH6YnRlLeWMx+WM3+KZG15Cmz86eOEXAR0JBYx5YX59Xmv/hJR
	 tW/Z5O45UxtTfPSTPC4awZkzFd7wO5XpwbwOv82WP4n30lbde9WQSt1uGLmAiay8PIwkq
	 F8hyay+fkREJpw8CfxCKrrkJhMLnel/xFY+GJBPFrdl616cC3i0z8H3px4qcTdfc8ZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549833;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:CC:In-Reply-To:References:
	 Date:Message-ID:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=1dBLqublHrHb3aIR/Im/urQOW/ggHoXuDWU2AE/++eI=;
	b=Z+a+O/QZCw7lvr7ptQi/sjFxO412SZyA9AoUO1UGpdGkUa5TJb8oV5Vqh4R/LzfgR+Yw
	 cSG6e5tPS9ImwJMCO0z7VDiQpJkRewKrWPCCHPThMs1l5wD4x5l7LRS65L+R+LvzUhqKm
	 l7SBoP4zn3miCFLnx0aC7B3qpD7dJWMRYkOGkzGQQgtlLBWsvb/dkHIIr4IZaBZfi/KY1
	 aI0+rf/aS4a8CrzHoSa4NXtW66dvSxciD5v9SC68XJnMri4tAAB4ywFnUtCvskxQEoTT0
	 LOcPfSrnazQwHKITbIypi81F5R3bR0JKaMdSBrIReWGbliMHCrOseSGSunzD7s64ZOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=nBo9R269;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.37
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011037.outbound.protection.outlook.com [52.101.65.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10984606A31F;
	Tue, 29 Dec 2026 13:10:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10984606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=nBo9R269
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d5b2yf62Qzsu9920mfr9t+WhNb4vST3vlHKNb63DZKwFmJXoF1BgAKRnbPOxqdyrZfyJhttlDUyV0QVi9SkaGWc8CNfy8a5MUOmhH9Mi45W8EbY6dRQIb64GfYfhvIWpZUjsQSRF18iy2xC9zwmu5uBUxmKvjx29/HatHmQ2ENwzvyV9mwUapYO4r1AsXvulEeb7rQj7Am89i/uvxXWl3iGwBJaQkbWV0L8mnzQifFAkRENTKKUHgywnNPBKZuiU7BRQ2vdasvbzQhNXE7ZDiNt81j4dLN14loBl/j9gEO0cMKZdirurBXuhcHY8LgiRW3jk0Lrek7DVOZKGBVyxPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1dBLqublHrHb3aIR/Im/urQOW/ggHoXuDWU2AE/++eI=;
 b=WH+MasKwibrVnjX0a5fc7TvhLWNP/uYNjpFzmNQviAD2xjA0c2U2lWBxvmJ5ZVLqftNADIazMW0ROH416TtSWRLxx0urHcJszBP5foWZTi1weEhRutFq9qQZk+Tl8TliDFVtJ91I/SMuTWCNnbniTpXEh43Cv7dn4FFIyuNHknacdscJRRLQNMDXr5BcKK6MpQeIdvc7TJFXrSXdw7mKlTkLogxZ0uwbL2mEUAfsialmjCj6b0jpSqUGCgeB8KL6SVFDCBzZ/NapQEXmadm/bR1WcHTNEp/gwraraQaL0w052roHPuCv/RNmJBn2QbE8r5+DTeqoBm1090lhLlQygQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=analog.com smtp.mailfrom=axis.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=axis.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1dBLqublHrHb3aIR/Im/urQOW/ggHoXuDWU2AE/++eI=;
 b=nBo9R269AmAcU7v1INIwALt5lxGIR9txRvsA2wTb/dbJLF6OIQJOr/0jBN9DVSWx1J1gbFBshDkbCOXXUl8kDxQd0wxWkcij3bvvZ3rY2ev2UKcJxk8IUvHvKdbR89kEwGaXDhtnCLTCPTZnIQKHsK9YJ3TGmOEAumjyubLqffw=
Received: from DU6P191CA0062.EURP191.PROD.OUTLOOK.COM (2603:10a6:10:53e::11)
 by AMBPR02MB12113.eurprd02.prod.outlook.com (2603:10a6:20b:731::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 13:09:57 +0000
Received: from DU2PEPF00028D03.eurprd03.prod.outlook.com
 (2603:10a6:10:53e:cafe::c) by DU6P191CA0062.outlook.office365.com
 (2603:10a6:10:53e::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend Transport; Tue, 29
 Dec 2026 13:09:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 DU2PEPF00028D03.mail.protection.outlook.com (10.167.242.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Tue, 29 Dec 2026 13:09:56 +0000
Received: from se-mail10w.axis.com (10.20.40.10) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Tue, 29 Dec
 2026 14:09:56 +0100
Received: from se-intmail01x.se.axis.com (10.4.3.243) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Tue, 29 Dec 2026 14:09:56 +0100
Received: from pc66231-2602.sto.se.axis.com (pc66231-2602.sto.se.axis.com [10.133.4.42])
	by se-intmail01x.se.axis.com (Postfix) with ESMTP id 671843DED;
	Tue, 29 Dec 2026 14:09:56 +0100 (CET)
Received: by pc66231-2602.sto.se.axis.com (Postfix, from userid 21940)
	id 5AD32305D283; Tue, 29 Dec 2026 14:09:56 +0100 (CET)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/3] iio: chemical: Add support for Sensirion SGP41
From: Kanak Shilledar <kanak.shilledar@axis.com>
To: <jic23@kernel.org>, <linux-iio@vger.kernel.org>
CC: <dlechner@baylibre.com>, <nuno.sa@analog.com>, <andy@kernel.org>,
	<robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
	<devicetree@vger.kernel.org>, Akshat Chandra <notmissinge@gmail.com>,
	<kanak+lkml@shilledar.org>
In-Reply-To: <20261229094756.105166-3-notmissinge@gmail.com>
References: <20261229094756.105166-1-notmissinge@gmail.com>
 <20261229094756.105166-3-notmissinge@gmail.com>
Date: Tue, 29 Dec 2026 14:09:46 +0100
Message-ID: <179854978644.3600750.14007557451309469111.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=17278;
 i=kanak.shilledar@axis.com; h=from:subject:message-id;
 bh=ISHv0OssZfCZNJjO0W/XmmLWy4nprTS21Oc4lh1Pc3U=;
 b=owGbwMvMwCV2JPnG7+2HZqUznlZLYsg23qhwS+ZIyJrMqgqRK7cniDWZc3Ar5MysVp8u8eCq5
 YS3zonfOiayMIhxMViKKbKcM9oevT/5n+4caadLMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChY8TAxSkAUz1xNcP/yE9y5+pfvv6hrB4W+FHh6gzWHYcjRR6ncNufSxA79JTRkeGvtIe1Z9f
 Pc/nl2zMNqx7a7BU6ETR14bvfDnlPxXdlTO7iAAA=
X-Developer-Key: i=kanak.shilledar@axis.com; a=openpgp;
 fpr=CDB0F1C8EAD5B522C7B3A77928221FF065DB55F9
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D03:EE_|AMBPR02MB12113:EE_
X-MS-Office365-Filtering-Correlation-Id: b4cfcd3c-766a-497d-9b12-08df65ad0942
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|7416014|376014|23010399003|261223233116899003|1800799024|36860700016|11063799006|4143699003|56012099006|6133799003|3023799007|13003099007|18002099003|22082099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261021123027099003|261022075727099003|261102123227099003|261021121427099003|261009221727099003|261009223027099003|261009221227099003|261009223327099003|261009220027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	IUPE484KTGU76Rm8z5EFER6zzWPqThU09JHiu68gNQetU0N9BenFGT79mCNRizwtTORFPamV83ZkF37IPwAamaoOX0TPdeLjd3yCaQwBUsKMlSl5aHNdYMn8Lm+tNjo2prRz4eZYh0zcQMkIUdxFebKwTOnF7Sbh+af3TYkIfxIh5yFf4PgnJBU+4PClb5tvEhQKnuVHaQajyHYEVJuugzzosSJGSkKtXYsPhP8PirJ+zmiR3EmoG9/Tf1Agny/XR1xvQbUThR9pGmnP6TTRIH5J7cMTaVhLCSQbaBMJ2BL2ANMPYIChZP7LpnX8d7y07NnfHHw/pKVtEEd2ULub7To4dry5puKF8zM4Y0SAJ55q8LD9Jhna+bnVQqIDgYTNKmKMZny1qaVl9np7PPwmllr9BblAaaJyIFvG7V9Oj/+YlT9JZ0w7+HZs2FJ/lJQZp2OElHSoWBkr7yth7pVFM1vQiv7lxq0l2g2w6z5uMH1Vc1MwAGEtWg+SJ+TYhMTB72z1KtZn6iWEboYgG/WyBmkvXeU7SRVINOb5+b4n6t9g5HcOnhkh0cnviKUh4nGTRgmF00bJsUCr1qhzwaL4B1cYIgmlf9UoNMhvQw8qQHabAqRWnYwWhL4N6UHSpWjEQDomnOeN72ok3h/QFXqCuI8NgPSRCqSWFsptXsvQVkTfNhzonU/7iowjCuImoj+9pwvC+wlg1s0LeQOkrf+bIg==
X-Forefront-Antispam-Report:
	CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(7416014)(376014)(23010399003)(261223233116899003)(1800799024)(36860700016)(11063799006)(4143699003)(56012099006)(6133799003)(3023799007)(13003099007)(18002099003)(22082099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021123027099003)(261022075727099003)(261102123227099003)(261021121427099003)(261009221727099003)(261009223027099003)(261009221227099003)(261009223327099003)(261009220027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	6Ufw28VDCyropVb7e3CEp20LMugsvKi1kZ4Arbo0XSyVDW7iSA60/7yvfJTHViyZ6RSzDNlqj0AedgeoYKkP4b0MO+sA3l95/IbaIYH8SH8UcR93UrjsSBz/GmiVF70P9D/H1UVzzR3Eg7ypHqGPsZaiPOxUr0s/UY4BaP3L/YB2FNgCwwP320YfmJPmbR75B3RS9mruORdlnURQEAnkaiujyvqI63lFN1E6wjWUMm/xjaQV8jdk8atb9Ez68nkJY1vsnzm8WwRvlX9ZEhEuVN+TODIdU5gazhaY8qda9DgRlPZnQj3cYlDMNN0tE4BX7bERDk39HoO+nI8NmDmqlX8jBPzQI1nkAGseLGXAPukSo+SW3ahL8iDwBo0PCsZ17xu9a4elj76foscLzKAFhcuQ6jAh8WpJbPtlw7bW0EiI6BRW4VicYPMQdn7uC9i7
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 13:09:56.8506
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b4cfcd3c-766a-497d-9b12-08df65ad0942
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D03.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR02MB12113

Hi Akshat,

Thanks for the patch!

Please add datasheet link in the trailer of all commit messages in this
series. Please check the various comments below.

> Add an I2C IIO driver for the Sensirion SGP41 sensor.
> 
> Support raw VOC and NOx measurements, temperature and humidity
> compensation, sensor conditioning, CRC validation, and runtime
> power management.
> 
> Signed-off-by: Akshat Chandra <notmissinge@gmail.com>
>
> diff --git a/drivers/iio/chemical/Kconfig b/drivers/iio/chemical/Kconfig
> index b22afa1f6d594..43ef284c879c1 100644
> --- a/drivers/iio/chemical/Kconfig
> +++ b/drivers/iio/chemical/Kconfig
> @@ -210,6 +210,17 @@ config SENSIRION_SGP40
>  	  To compile this driver as module, choose M here: the
>  	  module will be called sgp40.
>  
> +config SENSIRION_SGP41
> +	tristate "Sensirion SGP41 gas sensor"
> +	depends on I2C
> +	select CRC8
> +	help
> +	  Say Y here to build I2C interface support for the
> +	  Sensirion SGP41 gas sensor.
> +
> +	  To compile this driver as a module, choose M here:
> +	  the module will be called sgp41.
> +
>  config SPS30
>  	tristate
>  	select IIO_BUFFER
> diff --git a/drivers/iio/chemical/Makefile b/drivers/iio/chemical/Makefile
> index 2287a00a6b751..7619aa3d2be7d 100644
> --- a/drivers/iio/chemical/Makefile
> +++ b/drivers/iio/chemical/Makefile
> @@ -25,6 +25,7 @@ obj-$(CONFIG_SEN0322)	+= sen0322.o
>  obj-$(CONFIG_SENSEAIR_SUNRISE_CO2) += sunrise_co2.o
>  obj-$(CONFIG_SENSIRION_SGP30)	+= sgp30.o
>  obj-$(CONFIG_SENSIRION_SGP40)	+= sgp40.o
> +obj-$(CONFIG_SENSIRION_SGP41) += sgp41.o
>  obj-$(CONFIG_SPS30) += sps30.o
>  obj-$(CONFIG_SPS30_I2C) += sps30_i2c.o
>  obj-$(CONFIG_SPS30_SERIAL) += sps30_serial.o
> diff --git a/drivers/iio/chemical/sgp41.c b/drivers/iio/chemical/sgp41.c
> new file mode 100644
> index 0000000000000..3f83be060dd9e
> --- /dev/null
> +++ b/drivers/iio/chemical/sgp41.c
> @@ -0,0 +1,571 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Sensirion SGP41 Gas Sensor
> + *
> + * Copyright (C) 2026 Akshat Chandra <notmissinge@gmail.com>
> + *
> + * I2C slave address: 0x59
> + *
> + * Datasheet can be found here:
> + * https://www.sensirion.com/file/datasheet_sgp41
> + *
> + * The driver supports the following functionalities:
> + *
> + * 1) Read raw logarithmic resistance values from sensor
> + *    --> useful to pass it to the algorithm of the sensor vendor for
> + *    measuring deteriorations and improvements of air quality.
> + *    The values can be read from the in_resistance_voc_raw and
> + *    in_resistance_nox_raw attributes.
> + *
> + * 2) Compensation values for relative humidity and temperature can be
> + *    configured through the output attributes out_humidityrelative_raw,
> + *    out_temp_raw.
> + *
> + * 3) Conditioning runs before the first raw measurement, once per second
> + *    for a total of 10 seconds.
> + *
> + * 4) The sensor heater is turned off when the device is removed or suspended.
> + *
> + * 5) Runtime PM suspend the device after 1s of inactivity.
> + */
> +
> +#include <linux/bits.h>
> +#include <linux/cleanup.h>
> +#include <linux/crc8.h>
> +#include <linux/delay.h>
> +#include <linux/device.h>
> +#include <linux/i2c.h>
> +#include <linux/iio/iio.h>
> +#include <linux/math64.h>
> +#include <linux/minmax.h>
> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/once.h>
> +#include <linux/pm_runtime.h>
> +#include <linux/regulator/consumer.h>
> +#include <linux/types.h>

I think you are missing <linux/err.h> please run IWYU to get the missing
includes as pointed out by @Andy.

> +
> +#define SGP41_CRC8_POLYNOMIAL	0x31
> +#define SGP41_CRC8_INIT		0xff
> +
> +#define SGP41_COND_ITERATIONS	10
> +
> +#define SRAW_VOC	1
> +#define SRAW_NOX	2
> +
> +/* The datasheet defined a maximum power-up time of 0.6ms. */
> +#define SGP41_POWER_UP_DELAY_US	600
> +
> +/*
> + * Command definitions for sgp41.
> + * sgp41_common_msb represent the common msb of
> + * both execute_conditioning and measure_raw commands.
> + */
> +#define SGP41_COMMON_MSB		0x26
> +#define SGP41_EXECUTE_CONDITIONING_LSB	0x12
> +#define SGP41_MEASURE_RAW_LSB		0x19
> +#define SGP41_TURN_HEATER_OFF_MSB	0x36
> +#define SGP41_TURN_HEATER_OFF_LSB	0x15
> +
> +DECLARE_CRC8_TABLE(sgp41_crc8_table);
> +
> +struct sgp41_data {
> +	struct i2c_client *client;
> +
> +	/* Device has a single external voltage source vdd. */
> +	struct regulator *vdd;
> +
> +	/* Protects sensor state and I2C transaction. */
> +	struct mutex lock;
> +
> +	/* Prevents repeated sensor conditioning after successful completion. */
> +	bool conditioned;
> +
> +	int rht;
> +	int temp;
> +};
> +
> +/*
> + * Measurement command payload containing humidity
> + * and temperature compensation values with CRC bytes.
> + */
> +struct sgp41_tg_measure {
> +	u8 command[2];
> +	__be16 rht_ticks;
> +	u8 rht_crc;
> +	__be16 temp_ticks;
> +	u8 temp_crc;
> +} __packed;
> +
> +/*
> + * SGP41 measurement response containing VOC and NOx
> + * resistance values with CRC bytes.
> + */
> +struct sgp41_tg_result {
> +	__be16 voc_res_ticks;
> +	u8 voc_res_crc;
> +	__be16 nox_res_ticks;
> +	u8 nox_res_crc;
> +} __packed;
> +
> +static const struct iio_chan_spec sgp41_channels[] = {
> +	{
> +		.type = IIO_RESISTANCE,
> +		.channel = SRAW_VOC,
> +		.extend_name = "voc",
> +		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),
> +	},
> +	{
> +		.type = IIO_RESISTANCE,
> +		.channel = SRAW_NOX,
> +		.extend_name = "nox",
> +		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),
> +	},
> +	{
> +		.type = IIO_TEMP,
> +		.output = 1,
> +		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),
> +	},
> +	{
> +		.type = IIO_HUMIDITYRELATIVE,
> +		.output = 1,
> +		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),
> +	},
> +};
> +
> +/*
> + * Provides the sensor with needed humidity,temperature
> + * compensation values using the formula described in datasheet
> + */
> +static void temp_rht_payload(struct sgp41_data *data,
> +			     struct sgp41_tg_measure *tg)
> +	__must_hold(&data->lock)
> +{
> +	u64 ticks;
> +	u16 ticks16;

Please use reverse x-mas tree notation at all places.

> +
> +	ticks = div_u64((u64)data->rht * 65535, 100000);
> +	ticks16 = (u16)clamp(ticks, 0u, 65535u);
> +	tg->rht_ticks = cpu_to_be16(ticks16);
> +	tg->rht_crc = crc8(sgp41_crc8_table, (u8 *)&tg->rht_ticks, 2,
> +			   SGP41_CRC8_INIT);
> +
> +	ticks = div_u64((u64)(data->temp + 45000) * 65535, 175000);
> +	ticks16 = (u16)clamp(ticks, 0u, 65535u);
> +	tg->temp_ticks = cpu_to_be16(ticks16);
> +	tg->temp_crc = crc8(sgp41_crc8_table, (u8 *)&tg->temp_ticks, 2,
> +			    SGP41_CRC8_INIT);
> +}
> +
> +/*
> + * SGP41 has an integrated hotplates that must be
> + * turned off when no longer in use.
> + */
> +static int sgp41_heater_off(struct sgp41_data *data)
> +	__must_hold(&data->lock)
> +{
> +	u8 heater_off_cmd[2] = { SGP41_TURN_HEATER_OFF_MSB, SGP41_TURN_HEATER_OFF_LSB };
> +	int ret;
> +
> +	ret = i2c_master_send(data->client, heater_off_cmd,
> +			      sizeof(heater_off_cmd));
> +	if (ret != sizeof(heater_off_cmd)) {
> +		dev_warn(&data->client->dev,
> +			 "i2c_master_send ret: %d sizeof: %zu\n",
> +			 ret, sizeof(heater_off_cmd));
> +		return ret < 0 ? ret : -EIO;
> +	}
> +	data->conditioned = false;
> +
> +	dev_dbg(&data->client->dev, "heater turned off\n");
> +
> +	return 0;
> +}
> +
> +static int sgp41_run_conditioning(struct sgp41_data *data)
> +	__must_hold(&data->lock)
> +{
> +	struct sgp41_tg_measure tg = {
> +		.command = { SGP41_COMMON_MSB,
> +			SGP41_EXECUTE_CONDITIONING_LSB },
> +	};
> +	int i;
> +	int ret;

Fold in variable declarations on a single line
	int i, ret;

> +
> +	for (i = 0; i < SGP41_COND_ITERATIONS; i++) {
> +		temp_rht_payload(data, &tg);
> +		ret = i2c_master_send(data->client, (const char *)&tg,
> +				      sizeof(tg));
> +		if (ret != sizeof(tg)) {
> +			dev_warn(&data->client->dev,
> +				 "i2c_master_send ret: %d sizeof: %zu\n",
> +				 ret, sizeof(tg));
> +			return ret < 0 ? ret : -EIO;
> +		}
> +	/*
> +	 * Delay for every conditioning cmd execution: 50ms.
> +	 * For maintaining the 1sec gap we add 950ms delay.
> +	 */

The delay comment should be with same indentation of msleep.

> +		msleep(50);
> +
> +		if (i != SGP41_COND_ITERATIONS - 1)
> +			msleep(950);
> +	}
> +
> +	data->conditioned = true;
> +
> +	return 0;
> +}
> +
> +static int sgp41_measure_raw(struct sgp41_data *data,
> +			     u16 *voc_raw, u16 *nox_raw)
> +{
> +	struct sgp41_tg_measure tg = {
> +		.command = { SGP41_COMMON_MSB,
> +			SGP41_MEASURE_RAW_LSB },
> +	};
> +	struct sgp41_tg_result tgres;
> +	u8 crc;
> +	int ret;

Reverse x-mas tree indentation here as well.

> +
> +	guard(mutex)(&data->lock);
> +
> +	temp_rht_payload(data, &tg);
> +
> +	if (!data->conditioned) {
> +		ret = sgp41_run_conditioning(data);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	ret = i2c_master_send(data->client, (const char *)&tg, sizeof(tg));
> +	if (ret != sizeof(tg)) {
> +		dev_warn(&data->client->dev,
> +			 "i2c_master_send ret: %d sizeof: %zu\n",
> +			 ret, sizeof(tg));
> +		return ret < 0 ? ret : -EIO;
> +	}
> +
> +	msleep(50);

It will be good to have a comment stating why sleep is required here.

> +
> +	ret = i2c_master_recv(data->client, (u8 *)&tgres, sizeof(tgres));
> +	if (ret < 0)
> +		return ret;
> +
> +	if (ret != sizeof(tgres)) {
> +		dev_warn(&data->client->dev,
> +			 "i2c_master_recv ret: %d sizeof: %zu\n",
> +			 ret, sizeof(tgres));
> +		return -EIO;
> +	}
> +
> +	crc = crc8(sgp41_crc8_table, (u8 *)&tgres.voc_res_ticks, 2,
> +		   SGP41_CRC8_INIT);
> +	if (crc != tgres.voc_res_crc) {
> +		dev_err(&data->client->dev, "CRC error during voc measurement\n");
> +		return -EIO;
> +	}
> +
> +	crc = crc8(sgp41_crc8_table, (u8 *)&tgres.nox_res_ticks, 2,
> +		   SGP41_CRC8_INIT);
> +	if (crc != tgres.nox_res_crc) {
> +		dev_err(&data->client->dev, "CRC error while nox measurement\n");
> +		return -EIO;
> +	}
> +
> +	*voc_raw = be16_to_cpu(tgres.voc_res_ticks);
> +	*nox_raw = be16_to_cpu(tgres.nox_res_ticks);
> +
> +	return 0;
> +}
> +
> +static int sgp41_read_pm_managed(struct sgp41_data *data,
> +				 u16 *voc_raw, u16 *nox_raw)
> +{
> +	int ret;
> +
> +	ret = pm_runtime_resume_and_get(&data->client->dev);
> +	if (ret)
> +		return ret;
> +
> +	ret = sgp41_measure_raw(data, voc_raw, nox_raw);
> +	if (ret) {
> +		pm_runtime_put_autosuspend(&data->client->dev);
> +		return ret;
> +	}
> +
> +	ret = pm_runtime_put_autosuspend(&data->client->dev);
> +	if (ret)
> +		return ret;
> +
> +	return 0;
> +}
> +
> +static int sgp41_read_raw(struct iio_dev *indio_dev,
> +			  struct iio_chan_spec const *chan, int *val,
> +			  int *val2, long mask)
> +{
> +	struct sgp41_data *data = iio_priv(indio_dev);
> +	u16 voc_raw;
> +	u16 nox_raw;

Fold the two u16 declares in single line.

> +	int ret;
> +
> +	switch (mask) {
> +	case IIO_CHAN_INFO_RAW:
> +		switch (chan->type) {
> +		case IIO_RESISTANCE: {
> +			ret = sgp41_read_pm_managed(data, &voc_raw, &nox_raw);
> +			if (ret)
> +				return ret;
> +			switch (chan->channel) {
> +			case SRAW_VOC:
> +				*val = voc_raw;
> +				return IIO_VAL_INT;
> +			case SRAW_NOX:
> +				*val = nox_raw;
> +				return IIO_VAL_INT;
> +			default:
> +				return -EINVAL;
> +			}
> +		}
> +		case IIO_TEMP: {
> +			guard(mutex)(&data->lock);
> +			*val = data->temp;
> +			return IIO_VAL_INT;
> +		}
> +		case IIO_HUMIDITYRELATIVE: {
> +			guard(mutex)(&data->lock);
> +			*val = data->rht;
> +			return IIO_VAL_INT;
> +		}
> +		default:
> +			return -EINVAL;
> +		}
> +	default:
> +		return -EINVAL;
> +	}
> +}
> +
> +/*
> + * Allow userspace to configure the relative humidity and
> + * temperature compensation values through the IIO sysfs
> + * interface. These values are used during sensor measurements.
> + */
> +static int sgp41_write_raw(struct iio_dev *indio_dev,
> +			   struct iio_chan_spec const *chan, int val,
> +			   int val2, long mask)
> +{
> +	struct sgp41_data *data = iio_priv(indio_dev);
> +
> +	switch (mask) {
> +	case IIO_CHAN_INFO_RAW:
> +		switch (chan->type) {
> +		case IIO_TEMP: {
> +			if (val < -45000 || val > 130000)
> +				return -EINVAL;
> +
> +			guard(mutex)(&data->lock);
> +			data->temp = val;
> +			return 0;
> +		}
> +		case IIO_HUMIDITYRELATIVE: {
> +			if (val < 0 || val > 100000)
> +				return -EINVAL;
> +
> +			guard(mutex)(&data->lock);
> +			data->rht = val;
> +			return 0;
> +		}
> +		default:
> +			return -EINVAL;
> +		}
> +	default:
> +		return -EINVAL;
> +	}
> +}
> +
> +static const struct iio_info sgp41_info = {
> +	.read_raw = sgp41_read_raw,
> +	.write_raw = sgp41_write_raw,
> +};
> +
> +static int sgp41_suspend(struct device *dev)
> +{
> +	struct i2c_client *client = to_i2c_client(dev);
> +	struct iio_dev *indio_dev = i2c_get_clientdata(client);
> +	struct sgp41_data *data = iio_priv(indio_dev);
> +
> +	int ret;
> +
> +	guard(mutex)(&data->lock);
> +
> +	ret = sgp41_heater_off(data);
> +	if (ret)
> +		return ret;
> +
> +	if (data->vdd) {
> +		ret = regulator_disable(data->vdd);
> +		if (ret)
> +			return ret;
> +	}

One blank line before all the return statements. Please look at other
drivers how they are formatted.

> +	return 0;
> +}
> +
> +static void sgp41_cleanup(void *arg)
> +{
> +	struct sgp41_data *data = arg;
> +
> +	sgp41_suspend(&data->client->dev);
> +}
> +
> +static int sgp41_probe(struct i2c_client *client)
> +{
> +	struct device *dev = &client->dev;
> +	struct iio_dev *indio_dev;
> +	struct sgp41_data *data;
> +	int ret;
> +
> +	indio_dev = devm_iio_device_alloc(dev, sizeof(*data));
> +	if (!indio_dev)
> +		return -ENOMEM;
> +
> +	i2c_set_clientdata(client, indio_dev);
> +
> +	data = iio_priv(indio_dev);
> +	data->client = client;
> +
> +	DO_ONCE(crc8_populate_msb, sgp41_crc8_table, SGP41_CRC8_POLYNOMIAL);
> +
> +	ret = devm_mutex_init(dev, &data->lock);
> +	if (ret)
> +		return ret;
> +
> +	/* Default values for rht and temp. */
> +	data->rht = 50000;
> +	data->temp = 25000;
> +
> +	/*
> +	 * VDD is the only managed supply and may optionally be
> +	 * controlled through a regulator.
> +	 */
> +	data->vdd = devm_regulator_get_optional(dev, "vdd");
> +	if (IS_ERR(data->vdd)) {
> +		ret = PTR_ERR(data->vdd);
> +		if (ret == -ENODEV) {
> +			data->vdd = NULL;
> +		} else {
> +			return dev_err_probe(dev, ret,
> +					     "failed to get VDD regulator\n");
> +		}
> +	}
> +
> +	/* As per datasheet the vdd,vddh must be between 1.7 V to 3.6 V */

It will be good to have the section of the datasheet as well which
mentions this.

> +	if (data->vdd) {
> +		ret = regulator_set_voltage(data->vdd, 1700000, 3600000);
> +		if (ret) {
> +			dev_err(dev, "failed to set VDD voltage\n");

Shouldn't this be dev_err_probe()?

> +			return ret;
> +		}
> +
> +		ret = regulator_enable(data->vdd);
> +		if (ret)
> +			return dev_err_probe(dev, ret,
> +					"failed to enable VDD\n");
> +	}
> +	fsleep(SGP41_POWER_UP_DELAY_US);
> +
> +	pm_runtime_get_noresume(dev);
> +	ret = devm_pm_runtime_set_active_enabled(dev);
> +	if (ret)
> +		return dev_err_probe(dev, ret,
> +			     "failed to activate/enable runtime PM\n");
> +
> +	ret = devm_add_action_or_reset(dev, sgp41_cleanup, data);
> +	if (ret)
> +		return ret;
> +
> +	pm_runtime_set_autosuspend_delay(dev, 1000);
> +	pm_runtime_use_autosuspend(dev);
> +	pm_runtime_put(dev);
> +
> +	indio_dev->info = &sgp41_info;
> +	indio_dev->name = "sgp41";
> +
> +	indio_dev->modes = INDIO_DIRECT_MODE;
> +	indio_dev->channels = sgp41_channels;
> +	indio_dev->num_channels = ARRAY_SIZE(sgp41_channels);
> +
> +	ret = devm_iio_device_register(dev, indio_dev);
> +	if (ret) {
> +		dev_err(dev, "failed to register iio device\n");

Shouldn't this be dev_err_probe()?

> +		return ret;
> +	}
> +	return 0;
> +}
> +
> +/*
> + * If the regulator is available, transition the sensor to
> + * idle mode before disabling its power supply.
> + * Otherwise the sensor just goes into idle mode.
> + */
> +static int sgp41_runtime_suspend(struct device *dev)

I think this function is redundant to sgp41_suspend(), why not just call
sgp41_suspend wherever required instead of this?

> +{
> +	int ret;
> +
> +	ret = sgp41_suspend(dev);
> +	if (ret)
> +		return ret;
> +
> +	return 0;
> +}
> +
> +static int sgp41_runtime_resume(struct device *dev)
> +{
> +	struct i2c_client *client = to_i2c_client(dev);
> +	struct iio_dev *indio_dev = i2c_get_clientdata(client);
> +	struct sgp41_data *data = iio_priv(indio_dev);
> +	int ret;
> +
> +	if (data->vdd) {
> +		ret = regulator_enable(data->vdd);
> +		if (ret) {
> +			dev_err(dev, "failed to enable VDD regulator\n");
> +			return ret;
> +		}
> +	}
> +	fsleep(SGP41_POWER_UP_DELAY_US);

One blank line before all the return statements.

-- 
Kanak Shilledar <kanak.shilledar@axis.com>
