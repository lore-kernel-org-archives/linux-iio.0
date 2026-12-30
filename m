Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619546;
	b=Fv9+UtgSNblo/HEG53Ucu99j1uVI4ZU+R/IZhtLRV0KPMeYj8GN5T8hAWDzpDG8hmieq
	 nuMzKXTRxk8f66yHSvnl7OBI6MD7wKPiBBxL7qlJebG5Te2I45BcuAQ97Y9gUgBnVVWAT
	 ERlHOUIkLTDzw1lfgbPS8mq06kYCufpu8Fqz8cDVREESk7prkQDf2J8rE8V6E+xVSzDIj
	 8b/l1L3Arh2jU+RszSjtqvhtHxZUCnvJ4IVFLqc1vMKt6J5z4/XBfhvd1f9FTtPLYk/IB
	 KXr8YXafmQQbKBWwbuVeszEBpWBCVMX/OuFVBrUB60Vm1Zvu+LGY5P/1sfPKvpF4NIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619546;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=M31sKPTxJq7K5sTc0Hp29Adbl/28g2Jqk7ujVG+0dqc=;
	b=mroUIzhB6K8X7Moj+jVDDedV18nYRYmtRCSTySHxOaQU7fu7+/vaRPoZz4IWixP15mOo
	 Jr8Zf3EYugOyRMz3KoWOZNAC2pf4pUorzIR8+z16AMtDlb5Sv8TxU+tHrSj1WnYOR8XVW
	 tfZn3r9oVr7I0QkEGMoCoPOEe8FO7Mio1Mlw433ylKfjRxdUpYYT09+yzdFFV+D6iMwBk
	 DBDbJAy8agbaO/73vqlYwi+3dt5W3L/7UBJoo7G5iN5iHpV7Ebl7Mip/A9NYqss9AUGSd
	 embHyuMybHTUtBca8k3hgG61eoLlIOrlsukRCDRzxz8p4FA2pK1AvuuGbCEMXxHHcXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONERP885;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 955EC606A31F;
	Wed, 30 Dec 2026 08:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONERP885
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49C801F000D9;
	Wed, 30 Dec 2026 08:32:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798619546;
	bh=M31sKPTxJq7K5sTc0Hp29Adbl/28g2Jqk7ujVG+0dqc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ONERP885U+Z+gBFKl26c30qjUoKc8HGkUdftRjvckR7fv7BePuuWNl49MCiiMn1X8
	 Hkxoj/8YtlXJCxOcYqfkV5rOTOaCdkIwWEIaDWN9HwD8Ma2hRibQuJINUQNFmmNlJG
	 GKKImAFh/k0GILHcLcOpfN2UhAILpqGFnGAzh0LmacoMV/GV+Jntg44jtfzZVhAc3/
	 5KLeDklGzSb9pEnOMXCJT974qfjjsRlR6MJEX1p+L5rIWB6Wkvrys5+51NeufqJELJ
	 RzuWw086KwsukAKjwcdIfaBcQC82HBH+U4T88P8KvVPZNQ3agRh/JKFQ9Ie5ddwCJ0
	 VCFRVrzBiXQ/w==
Message-ID: <e4f876cc-4553-4976-92a6-2d782500aafe@kernel.org>
Date: Wed, 30 Dec 2026 09:32:27 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v2 2/2] iio: imu: Add initial support for Bosch BMI423
To: Zhang Zichun <zichun.zhang.dev@gmail.com>, jic23@kernel.org,
 jagathjog1996@gmail.com
Cc: dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org
References: <20261230042634.107495-1-zichun.zhang.dev@gmail.com>
 <20261230042634.107495-3-zichun.zhang.dev@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261230042634.107495-3-zichun.zhang.dev@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 30-Dec-26 5:26, Zhang Zichun wrote:
> Add initial support for the Bosch BMI423 6-axis IMU over I2C.
> The driver provides basic accelerometer and gyroscope raw data
> reading and fixed scale values. The implementation is split into
> core and I2C modules to allow adding SPI support in the future.
> 
> BMI423 differs from BMI323 in register layout (two 16-bit registers
> per 24-bit axis), FIFO framing and extended register access,
> so add it as a separate driver instead of extending bmi323.
> 
> Tested on Raspberry Pi 4B over I2C.
> 
> Signed-off-by: Zhang Zichun <zichun.zhang.dev@gmail.com>
> ---

...

> +#endif  /* _BMI423_H_ */
> diff --git a/drivers/iio/imu/bmi423/bmi423_core.c b/drivers/iio/imu/bmi423/bmi423_core.c
> new file mode 100644
> index 000000000000..f39448b0c1e5
> --- /dev/null
> +++ b/drivers/iio/imu/bmi423/bmi423_core.c
> @@ -0,0 +1,311 @@
> +// SPDX-License-Identifier: GPL-2.0
> +
> +#include <linux/bitfield.h>
> +#include <linux/delay.h>
> +#include <linux/module.h>
> +#include <linux/regmap.h>
> +#include <linux/regulator/consumer.h>
> +

+ array_size.h, err.h, bits.h, types.h, asm/byteorder.h

> +#include <linux/iio/iio.h>
> +
> +#include "bmi423.h"
> +
> +#define BMI423_CHIP_ID_REG			0x00
> +#define   BMI423_CHIP_ID_MASK			GENMASK(7, 0)
> +#define     BMI423_CHIP_ID_VAL			0xAB
> +

...

> +const struct regmap_config bmi423_regmap_config = {
> +	.reg_bits = 8,
> +	.val_bits = 16,
> +	.val_format_endian = REGMAP_ENDIAN_LITTLE,
> +	.max_register = BMI423_CMD_REG,
> +};

Could a regcache be useful here?

> +EXPORT_SYMBOL_NS_GPL(bmi423_regmap_config, "IIO_BMI423");
> +
> +#define BMI423_ACCEL_CHANNEL(_axis) {					\
> +	.type = IIO_ACCEL,						\
> +	.modified = 1,							\
> +	.channel2 = IIO_MOD_##_axis,					\
> +	.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),			\
> +	.info_mask_shared_by_type = BIT(IIO_CHAN_INFO_SCALE),		\
> +}
> +
...

> diff --git a/drivers/iio/imu/bmi423/bmi423_i2c.c b/drivers/iio/imu/bmi423/bmi423_i2c.c
> new file mode 100644
> index 000000000000..d32db2269485
> --- /dev/null
> +++ b/drivers/iio/imu/bmi423/bmi423_i2c.c
> @@ -0,0 +1,132 @@
> +// SPDX-License-Identifier: GPL-2.0
> +
> +#include <linux/i2c.h>
> +#include <linux/module.h>
> +#include <linux/regmap.h>

+types.h, err.h, delay.h, array_size.h, dev_printk.h

-- 
Kind regards,
Joshua Crofts

