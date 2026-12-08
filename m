Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721208;
	b=ESNIy3+MSmpDza+QQ3WQdWB0U2IcBXBu6BdxWv685lLlj6b0QA00WMRL/PA96ctDoClL
	 QiARDoJvoz71xW2G/XMw9O9+eHKXIvlZG1ah+auMjjBgHwuD834yrA7SxZb9Yoa7jDnLQ
	 NuDi0Q88U3bxol0vjVjWYmbOHt+3+ZmCgvSGSZvZKsCj+8iiTiIZtKwuUsknyMouF/gNu
	 tX00Dhk1Cu4VZrqUAwVOlaTWVW+oRQRaO+69fhmWCDamHeh2bKgshHdZjt7nDosLe5Mps
	 wTpRK1aH4jDqADLukExaE158IODjl70xh7j43k5fKEkWyF8WW9ooBfp89+Uq0K+BdIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=s/MxnwGxXwt2VMutSLwwm1HH4bS7u4Vf5W/5GDekLjc=;
	b=e++N7/39ggqmpyMqA02zVFPAd0ptd9L0dok2W4vbqykNUC9UhhCbrva5rFu12tn7L06i
	 ApYk4/tO6MLgtvwVXjtCXzr+/SDo8hz55UQ3A3TO7gywndS3wOlpB6YCaXN6ekYMpYlA5
	 6wDOyBdDEvETjuN1sLPjILHc9ECFbkJYjPAoRyLU7wjWsKp9rsAXjtiTyOu+TaFc4n1ZO
	 tF/S9WhciKNbLR38TU+mhoJa7q7TwCirSul3RuM2D3fRg0dPJdFMNeWUENwkwQuwW9Tmy
	 73gHQi4nS7WYCXkR/MRzAPfQlWrPHeUU+igKBKlkPcvt/fpi5XW+JFsXHP24Dz0jODw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UgfrKnDf;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3988606A32D
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 09:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3988606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UgfrKnDf
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c3a2d841cdso1369579e87.2
        for <linux-iio@vger.kernel.org>; Tue, 08 Dec 2026 01:13:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796721206; x=1797326006; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s/MxnwGxXwt2VMutSLwwm1HH4bS7u4Vf5W/5GDekLjc=;
        b=UgfrKnDfLeK1NyBBsuDmtLK3J2Qarbay+0HOMc5VlpXCiGWQjgTR1ez/CjXH5abAMs
         7OcAmDrtdpR+QlrsijHqEjpgM7GunpNy9yDOHcVczLiqLKKQLJ9JUD9y3M4TX8xhQ8dm
         Nzuk47SG4Lp0SayYxxtfVMPFxgITYO7TKXTtIIYg64U8g5dZN8vM4rR5WeamMdtZDB7E
         DwnVhL8BtGIC9RBly9T2NsufT3kkmV1FZRvW4EA/Nsc9om51p3pS0e3J1+Tq1KV9d/zT
         8BsCwNkZ8md/gecxLCYdqEV1t7lsGi8asGVebG+/1l7nM7D/mUg4YYTqZL1vdIRNmePf
         xhiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721206; x=1797326006;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s/MxnwGxXwt2VMutSLwwm1HH4bS7u4Vf5W/5GDekLjc=;
        b=AyduhiMw28zMdKo9Fsv273fL+JtgBBk49aN2pDOhG1MzRN3BRJ2uLfpCdHNnuBu+ar
         mQsoBNifWcVSYWBBeHcdV7WGlt+YyIJzcrgeNChdgNhkK+SNDgCN19SAHoWQFZH2XF41
         Kl9dA4RfIWUVHVm6eCm1y+qrJPjxamsoJmMz6MLQ4Q4yRXjfk7KXm8i6beemQoFk3ofB
         /HqVz2ih58IId6Vys+7a7RdVasFCbpKbx2RuQEls5h82uz5Xd0ElmE3IvJLxAvcythdh
         DrV95zyvSaq/JQwHZZ68CMbMKHXni0nVZGHTwtX2LG7wggdgxRsvKVI+W5XSUqa1SOMY
         0Ndw==
X-Gm-Message-State: AB4q+uEh4r4c4tvnsgtZrzcwGdzRW6v2w53ckQ7CqIMTjlbIH5ABLT43
	KmyRBkha3EC5OZeQDQ4JH7wdU28WPrHDoZ7KD9XIjNkkSXEs8vzlg+Oi
X-Gm-Gg: AZFdTZe/aVIvF715seDyG2FusH2dH/byBSPydEG2FHn2zuq3Dngt0MLJtgdfGU8kzXV
	/Zv3CX5kbm4a6mF62svnDDXmtMz1f1nk8Ehe0gwCv9YtSZrD/+MiA3fHt90v1ikbz7GxBjYqI3z
	xSzojmhcUspjKECwAUfvTveql+L/oZJA5k5z4ZGA0r/yiJAQ3TqBf/slZDT4yrl19n/ed4RXmwG
	CRmWpLO1gyGuPFe1ZxiDrRVVuOsErz7VN+XTKpM6iamsB6vyWbH68lTfds0z85OWow2Jfhw4Cb5
	S33ASAMloD8Kk9L18UrQ5EYnkWp6dd/1T4U9LqdapRUgzX+Qq1BGUsBDB3gB9RZHNZc95PnMw0k
	msDUM+qZlteuJ8K2vHwpxmMqYo+dxLbaqUMUeb5T+WUyeFYV+fUuZtwAnoxbAEmMt60co+E6y1k
	IbYFDSncnV2Iu/RFk5Nuglh1S2/VntI4SgxxNmAXizsV68UddWV6fS12LMSV+31jWxHuGfgtks1
	Hzp1w/1WbqR/TD8yEYVgFYV1ELJ+g+4BXJ2uyXqzn7ZCAFCI/1SBeNpGI+p8p9XocpyDOyGnTFl
	/e5FCRE95Wr9NqQjbA+k9n8z6X3bhniO67rNRMc4O4sCkqgIepismbmP4So1U+dqSia18LbLTN1
	aXi8YH9ESXw==
X-Received: by 2002:a05:6512:1317:b0:5c1:4beb:c7df with SMTP id 2adb3069b0e04-5c3861d9105mr3188609e87.62.1796721205504;
        Tue, 08 Dec 2026 01:13:25 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa2ad1sm3474820e87.64.2026.12.08.01.13.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 01:13:24 -0800 (PST)
Message-ID: <51834a4a-04be-4614-aecb-9df40ec52cdb@gmail.com>
Date: Tue, 8 Dec 2026 11:13:23 +0200
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/2] iio: light: add ams OSRAM TCS3430 XYZ and ambient
 light sensor driver
To: robertijtsma@gmail.com, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@intel.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261206-iio-tcs3430-v5-0-2b7a3318913a@gmail.com>
 <20261206-iio-tcs3430-v5-2-2b7a3318913a@gmail.com>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <20261206-iio-tcs3430-v5-2-2b7a3318913a@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 06/12/2026 21:31, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add an IIO driver for the ams OSRAM TCS3430 ambient light and CIE 1931
> XYZ tristimulus color sensor (found at I2C address 0x39 on devices such
> as the Microsoft Surface Pro X).
> 
> Unlike the older TAOS RGBC drivers (tcs3414, tcs3472) that use the 0x80
> COMMAND-bit SMBus protocol and RGBC channels, and unlike the banked
> MAZeT/JENCOLOR as73211 driver, the TCS3430 uses ams's direct-addressed
> 0x80..0xdd register map and exposes Z, Y, IR1, and X tristimulus channels.
> 
> The driver exposes:
> - Illuminance (photopic Y channel) with lux/count scale
> - Modified intensity channels for CIE 1931 X, Y, Z, and IR1 with
>    per-channel (nW/m^2)/count scales derived from datasheet Figure 8
> - Per-channel scale and shared integration time controls via the IIO GTS
>    helper across 1x/4x/16x/64x/128x gain and 50.04/100.08/200.16/400.32 ms
>    integration time settings
> - Regulator management and system sleep suspend/resume support
> 
> Tested on Microsoft Surface Pro X SQ2 (SC8180X).
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>

Hi deee Ho,

I know I am late. At this point of reviewing process and development 
cycle, all my comments are just suggestions, which are not meant to 
block merging. I still had a few remarks to do. Some which don't really 
consider this driver only, but would require somehting that can't be 
reasonably asked from a driver author.

I'd still appreciate if I saw clarifying comments here and there, and if 
necessity of caching the time selector in private data was considered - 
assuming a new version is to be sent.

All in all, this looks like a nice driver!

Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>

> ---
>   MAINTAINERS                 |   1 +
>   drivers/iio/light/Kconfig   |  12 +
>   drivers/iio/light/Makefile  |   1 +
>   drivers/iio/light/tcs3430.c | 601 ++++++++++++++++++++++++++++++++++++++++++++
>   4 files changed, 615 insertions(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index ea8ebd8ccd84..0534464e1d5d 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -1493,6 +1493,7 @@ AMS TCS3430 DRIVER
>   M:	Robert Ijtsma <robertijtsma@gmail.com>
>   S:	Maintained
>   F:	Documentation/devicetree/bindings/iio/light/ams,tcs3430.yaml
> +F:	drivers/iio/light/tcs3430.c
>   
>   AMT (Automatic Multicast Tunneling)
>   M:	Taehee Yoo <ap420073@gmail.com>
> diff --git a/drivers/iio/light/Kconfig b/drivers/iio/light/Kconfig
> index 462fff1ddef2..10723c9fc1fc 100644
> --- a/drivers/iio/light/Kconfig
> +++ b/drivers/iio/light/Kconfig
> @@ -609,6 +609,18 @@ config TCS3414
>   	  This driver can also be built as a module.  If so, the module
>   	  will be called tcs3414.
>   
> +config TCS3430
> +	tristate "ams OSRAM TCS3430 ambient light and CIE 1931 XYZ sensor"
> +	depends on I2C
> +	select IIO_GTS_HELPER
> +	select REGMAP_I2C
> +	help
> +	  If you say yes here you get support for the ams OSRAM TCS3430
> +	  ambient light and CIE 1931 XYZ tristimulus color sensor.
> +
> +	  This driver can also be built as a module.  If so, the module
> +	  will be called tcs3430.
> +
>   config TCS3472
>   	tristate "TAOS TCS3472 color light-to-digital converter"
>   	depends on I2C
> diff --git a/drivers/iio/light/Makefile b/drivers/iio/light/Makefile
> index 6672ed01a819..cd7b42e55246 100644
> --- a/drivers/iio/light/Makefile
> +++ b/drivers/iio/light/Makefile
> @@ -56,6 +56,7 @@ obj-$(CONFIG_ST_UVIS25)		+= st_uvis25_core.o
>   obj-$(CONFIG_ST_UVIS25_I2C)	+= st_uvis25_i2c.o
>   obj-$(CONFIG_ST_UVIS25_SPI)	+= st_uvis25_spi.o
>   obj-$(CONFIG_TCS3414)		+= tcs3414.o
> +obj-$(CONFIG_TCS3430)		+= tcs3430.o
>   obj-$(CONFIG_TCS3472)		+= tcs3472.o
>   obj-$(CONFIG_SENSORS_TSL2563)	+= tsl2563.o
>   obj-$(CONFIG_TSL2583)		+= tsl2583.o
> diff --git a/drivers/iio/light/tcs3430.c b/drivers/iio/light/tcs3430.c
> new file mode 100644
> index 000000000000..d0bac19696b4
> --- /dev/null
> +++ b/drivers/iio/light/tcs3430.c
> @@ -0,0 +1,601 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * ams OSRAM TCS3430 ambient light and CIE 1931 XYZ sensor driver
> + *
> + * Copyright (C) 2026 Robert Ijtsma <robertijtsma@gmail.com>
> + *
> + * Datasheet:
> + *   https://look.ams-osram.com/m/43d518b4cd81e3f2/original/TCS3430-DS000539.pdf
> + */
> +
> +#include <linux/array_size.h>
> +#include <linux/bitfield.h>
> +#include <linux/bits.h>
> +#include <linux/cleanup.h>
> +#include <linux/dev_printk.h>
> +#include <linux/device/devres.h>
> +#include <linux/err.h>
> +#include <linux/i2c.h>
> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/pm.h>
> +#include <linux/regmap.h>
> +#include <linux/regulator/consumer.h>
> +#include <linux/types.h>
> +
> +#include <asm/byteorder.h>
> +
> +#include <linux/iio/iio.h>
> +#include <linux/iio/iio-gts-helper.h>
> +
> +#define TCS3430_REG_ENABLE		0x80
> +#define   TCS3430_ENABLE_PON		BIT(0)
> +#define   TCS3430_ENABLE_AEN		BIT(1)
> +#define TCS3430_REG_ATIME		0x81
> +#define TCS3430_REG_CFG1		0x90
> +#define   TCS3430_CFG1_AGAIN_MASK	GENMASK(1, 0)
> +#define TCS3430_REG_ID			0x92
> +#define   TCS3430_ID_MASK		GENMASK(7, 2)
> +#define   TCS3430_ID_VAL		0xdc
> +#define TCS3430_REG_CH0DATAL		0x94
> +#define TCS3430_REG_CH1DATAL		0x96
> +#define TCS3430_REG_CH2DATAL		0x98
> +#define TCS3430_REG_CH3DATAL		0x9a
> +#define TCS3430_REG_CH3DATAH		0x9b
> +#define TCS3430_REG_CFG2		0x9f
> +#define   TCS3430_CFG2_DEFAULT		0x04
> +#define   TCS3430_CFG2_HGAIN		BIT(4)
> +#define TCS3430_REG_CFG3		0xab
> +#define   TCS3430_CFG3_DEFAULT		0x0c
> +#define TCS3430_REG_INTENAB		0xdd
> +
> +#define TCS3430_DEFAULT_GAIN_SEL	2	/* 16x */
> +#define TCS3430_DEFAULT_ATIME_SEL	71	/* 72 * 2.78 ms = 200.16 ms */
> +
> +enum tcs3430_chan_idx {
> +	TCS3430_CHAN_LIGHT,
> +	TCS3430_CHAN_Z,
> +	TCS3430_CHAN_Y,
> +	TCS3430_CHAN_IR1,
> +	TCS3430_CHAN_X,
> +	TCS3430_NUM_CHANS
> +};
> +
> +struct tcs3430_scale_spec {
> +	int max_scale_int;
> +	int max_scale_nano;
> +};
> +
> +/*
> + * Typical bare-sensor sensitivities from datasheet Figure 8 at AGAIN = 16x
> + * and ATIME = 400 ms (144 cycles = 400.32 ms, total_gain = 16 * 8 = 128):
> + *
> + * Warm-white 2700 K LED (Ee = 25 uW/cm^2, ~330 lm/W => 82.5 lux; CIE 1931
> + * chromaticity x = 0.4599, y = 0.4106, z = 0.1295):
> + *   CH3 (X):   74 counts/(uW/cm^2)   -> 1850 counts @ 135.29 mW/m^2 CIE X
> + *   CH1 (Y):   62 counts/(uW/cm^2)   -> 1550 counts @ 120.79 mW/m^2 CIE Y
> + *   CH0 (Z):   12.2 counts/(uW/cm^2) ->  305 counts @  38.10 mW/m^2 CIE Z
> + * Far-red 730 nm LED (Ee = 11.6 uW/cm^2):
> + *   CH2 (IR1): 135 counts/(uW/cm^2)
> + *
> + * Per Documentation/ABI/testing/sysfs-bus-iio, illuminance scale is in lux
> + * per count and CIE 1931 XYZ / intensity scales are in nW/m^2 per count.
> + * At minimum total_gain = 1 (AGAIN = 1x, ATIME = 50.04 ms):
> + *   Illuminance (CH1): 128 * 82.5 / 1550      = 6.812903424 lux/count
> + *   CIE X (CH3):       128 * 135290000 / 1850 = 9361108 (nW/m^2)/count
> + *   CIE Y (CH1):       128 * 120790000 / 1550 = 9974940 (nW/m^2)/count
> + *   CIE Z (CH0):       128 *  38100000 /  305 = 15988354 (nW/m^2)/count
> + *   IR1 (CH2):         128 *  10000000 /  135 = 9481482 (nW/m^2)/count
> + */
> +static const struct tcs3430_scale_spec tcs3430_max_scales[TCS3430_NUM_CHANS] = {
> +	[TCS3430_CHAN_LIGHT] = { 6, 812903424 },
> +	[TCS3430_CHAN_Z]     = { 15988354, 0 },
> +	[TCS3430_CHAN_Y]     = { 9974940, 0 },
> +	[TCS3430_CHAN_IR1]   = { 9481482, 0 },
> +	[TCS3430_CHAN_X]     = { 9361108, 0 },
> +};
> +
> +static const struct iio_gain_sel_pair tcs3430_gain_sel[] = {
> +	GAIN_SCALE_GAIN(1, 0),
> +	GAIN_SCALE_GAIN(4, 1),
> +	GAIN_SCALE_GAIN(16, 2),
> +	GAIN_SCALE_GAIN(64, 3),
> +	GAIN_SCALE_GAIN(128, 4),
> +};
> +
> +/*
> + * Integration time = (ATIME + 1) * 2.78 ms.
> + * Default 200.16 ms (72 cycles, ATIME = 71) is placed first so
> + * iio_gts_find_gain_time_sel_for_scale() prefers it when possible.
> + */
> +static const struct iio_itime_sel_mul tcs3430_itime_sel[] = {
> +	GAIN_SCALE_ITIME_US(200160, 71, 4),
> +	GAIN_SCALE_ITIME_US(100080, 35, 2),
> +	GAIN_SCALE_ITIME_US(50040, 17, 1),
> +	GAIN_SCALE_ITIME_US(400320, 143, 8),
> +};
> +
> +struct tcs3430_data {
> +	struct regmap *regmap;
> +	struct iio_gts gts[TCS3430_NUM_CHANS];

The reason for per/channel gts structs is that each channel has 
different max_scale, right? Duplicating all the pointers to scales, 
times and operations just because of this is a bit 'meh'. I am not 
requesting these changes for this driver submission, it would be a bit 
too much at this point, but do you see a problem with:

- Having just single gts entry matching one of the channel
- Having scale-multipliers for other channels
- Building the available-scales tables using different max_scales

Question being, should the gts_helper really support multiple max_scales 
and available_scales tables for each of the max_scales - or would the 
added complexity just exceed the benefits?

> +	/* Protects device configuration across multi-register updates */
> +	struct mutex lock;
> +	u8 gain_sel;
> +	u8 atime;

Please, explain why 'gain_sel' and 'atime' need to be cached here? Why 
we don't just leave it to regmap to cache and always read fresh values 
from regmap instead of keeping this one in sync?

> +};
> +
> +static const struct regmap_range tcs3430_volatile_ranges[] = {
> +	regmap_reg_range(TCS3430_REG_ID, TCS3430_REG_CH3DATAH),
> +};
> +
> +static const struct regmap_access_table tcs3430_volatile_table = {
> +	.yes_ranges = tcs3430_volatile_ranges,
> +	.n_yes_ranges = ARRAY_SIZE(tcs3430_volatile_ranges),
> +};
> +
> +static const struct regmap_config tcs3430_regmap_config = {
> +	.name = "tcs3430",
> +	.reg_bits = 8,
> +	.val_bits = 8,
> +	.max_register = TCS3430_REG_INTENAB,
> +	.volatile_table = &tcs3430_volatile_table,
> +	.cache_type = REGCACHE_MAPLE,
> +};
> +
> +static struct iio_gts *tcs3430_chan_gts(struct tcs3430_data *data,
> +					const struct iio_chan_spec *chan)
> +{
> +	if (chan->type == IIO_LIGHT)
> +		return &data->gts[TCS3430_CHAN_LIGHT];
> +
> +	switch (chan->channel2) {
> +	case IIO_MOD_Z:
> +		return &data->gts[TCS3430_CHAN_Z];
> +	case IIO_MOD_Y:
> +		return &data->gts[TCS3430_CHAN_Y];
> +	case IIO_MOD_LIGHT_IR:
> +		return &data->gts[TCS3430_CHAN_IR1];
> +	case IIO_MOD_X:
> +		return &data->gts[TCS3430_CHAN_X];
> +	default:
> +		return NULL;
> +	}
> +}
> +
> +static int tcs3430_apply_gain(struct tcs3430_data *data, u8 gain_sel)
> +{
> +	struct regmap *map = data->regmap;
> +	u8 cfg1, cfg2;
> +	int ret;
> +
> +	if (gain_sel == 4) {
> +		cfg1 = FIELD_PREP(TCS3430_CFG1_AGAIN_MASK, 3);
> +		cfg2 = TCS3430_CFG2_DEFAULT | TCS3430_CFG2_HGAIN;
> +	} else {
> +		cfg1 = FIELD_PREP(TCS3430_CFG1_AGAIN_MASK, gain_sel);
> +		cfg2 = TCS3430_CFG2_DEFAULT;
> +	}

To my uneducated eyes, this looks a bit peculiar. I suppose this 
explains why the gain_sel is cached(?) A comment about that might make 
also this a tad more obvious.

> +
> +	ret = regmap_write(map, TCS3430_REG_CFG1, cfg1);
> +	if (ret)
> +		return ret;
> +
> +	ret = regmap_write(map, TCS3430_REG_CFG2, cfg2);
> +	if (ret)
> +		return ret;
> +
> +	data->gain_sel = gain_sel;
> +
> +	return 0;
> +}
> +
> +static int tcs3430_apply_itime(struct tcs3430_data *data, u8 atime)
> +{
> +	int ret;
> +
> +	ret = regmap_write(data->regmap, TCS3430_REG_ATIME, atime);
> +	if (ret)
> +		return ret;
> +
> +	data->atime = atime;
> +
> +	return 0;
> +}
> +
> +static int tcs3430_init_hw(struct tcs3430_data *data)
> +{
> +	struct regmap *map = data->regmap;
> +	int ret;
> +
> +	ret = regmap_write(map, TCS3430_REG_ENABLE, 0x00);
> +	if (ret)
> +		return ret;
> +
> +	ret = tcs3430_apply_itime(data, data->atime);
> +	if (ret)
> +		return ret;
> +
> +	ret = tcs3430_apply_gain(data, data->gain_sel);
> +	if (ret)
> +		return ret;
> +
> +	ret = regmap_write(map, TCS3430_REG_CFG3, TCS3430_CFG3_DEFAULT);
> +	if (ret)
> +		return ret;
> +
> +	ret = regmap_write(map, TCS3430_REG_INTENAB, 0x00);
> +	if (ret)
> +		return ret;
> +
> +	return regmap_write(map, TCS3430_REG_ENABLE,
> +			    TCS3430_ENABLE_PON | TCS3430_ENABLE_AEN);
> +}
> +
> +static void tcs3430_power_off(void *priv)
> +{
> +	struct tcs3430_data *data = priv;
> +
> +	regmap_write(data->regmap, TCS3430_REG_ENABLE, 0x00);
> +}
> +
> +static int tcs3430_read_raw(struct iio_dev *indio_dev,
> +			    const struct iio_chan_spec *chan,
> +			    int *val, int *val2, long mask)
> +{
> +	struct tcs3430_data *data = iio_priv(indio_dev);
> +	int ret;
> +
> +	switch (mask) {
> +	case IIO_CHAN_INFO_RAW: {
> +		struct regmap *map = data->regmap;
> +		__le16 raw;
> +
> +		guard(mutex)(&data->lock);
> +
> +		ret = regmap_bulk_read(map, chan->address, &raw, sizeof(raw));
> +		if (ret)
> +			return ret;
> +
> +		*val = le16_to_cpu(raw);
> +
> +		return IIO_VAL_INT;
> +	}
> +
> +	case IIO_CHAN_INFO_SCALE: {
> +		struct iio_gts *gts = tcs3430_chan_gts(data, chan);
> +		int gain, itime;
> +
> +		if (!gts)
> +			return -EINVAL;
> +
> +		guard(mutex)(&data->lock);
> +
> +		gain = iio_gts_find_gain_by_sel(gts, data->gain_sel);
> +		if (gain < 0)
> +			return gain;
> +
> +		itime = iio_gts_find_int_time_by_sel(gts, data->atime);
> +		if (itime < 0)
> +			return itime;
> +
> +		ret = iio_gts_get_scale(gts, gain, itime, val, val2);
> +		if (ret)
> +			return ret;
> +
> +		return IIO_VAL_INT_PLUS_NANO;
> +	}
> +
> +	case IIO_CHAN_INFO_INT_TIME: {
> +		struct iio_gts *gts = &data->gts[TCS3430_CHAN_LIGHT];

Is there a reason why we always use the light channel gts for 
integration time? I guess all channels should have same times? I might 
consider just picking the first entry and not explicitly the light 
channel gts as this gives an impression that it matters.

> +		int itime;
> +
> +		guard(mutex)(&data->lock);
> +
> +		itime = iio_gts_find_int_time_by_sel(gts, data->atime);
> +		if (itime < 0)
> +			return itime;
> +
> +		*val = 0;
> +		*val2 = itime;
> +
> +		return IIO_VAL_INT_PLUS_MICRO;
> +	}
> +
> +	default:
> +		return -EINVAL;
> +	}
> +}
> +
> +static int tcs3430_set_scale(struct tcs3430_data *data, struct iio_gts *gts,
> +			     int val, int val2)
> +{
> +	int gain_sel, time_sel, ret;
> +
> +	if (!gts)
> +		return -EINVAL;
> +
> +	ret = iio_gts_find_gain_sel_for_scale_using_time(gts, data->atime,
> +							 val, val2, &gain_sel);
> +	if (ret) {
> +		ret = iio_gts_find_gain_time_sel_for_scale(gts, val, val2,
> +							   &gain_sel, &time_sel);
> +		if (ret)
> +			return ret;
> +
> +		ret = tcs3430_apply_itime(data, time_sel);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return tcs3430_apply_gain(data, gain_sel);

Do I read this right. Does this change gain which is common for all 
channels, causing the scale to be also changed for all of the channels?

(I suppose this is unavoidable when time and gain are common for all 
channels. It just bothers me that the user probably has no way to 
distinguish between a case where scale can be truly changed for each 
channel individually, from a case where gain and time are common 
settings, and while scaling is different from all channels, it can't be 
changed per channel. I don't know if this is a real peroblem, or how it 
should be tackled - but it is probably not a topic of this review.)

> +}
> +
> +static int tcs3430_set_itime(struct tcs3430_data *data, int val, int val2)
> +{
> +	struct device *dev = regmap_get_device(data->regmap);
> +	struct iio_gts *gts = &data->gts[TCS3430_CHAN_LIGHT];

Again, if I understand it right, it doesn't really matter which 
channel's gts we use? Time and gain being common, same compensation 
should be working for all the channels, right? Maybe use the first 
channel and add a comment about same compensation working for all the 
channels?

> +	int prev_gain, prev_time, new_gain, gain_sel, time_sel, ret;
> +	bool gain_in_range;
> +
> +	if (val || !iio_gts_valid_time(gts, val2))
> +		return -EINVAL;
> +
> +	prev_time = iio_gts_find_int_time_by_sel(gts, data->atime);
> +	if (prev_time < 0)
> +		return prev_time;
> +	if (prev_time == val2)
> +		return 0;
> +
> +	prev_gain = iio_gts_find_gain_by_sel(gts, data->gain_sel);
> +	if (prev_gain < 0)
> +		return prev_gain;
> +
> +	ret = iio_gts_find_new_gain_by_gain_time_min(gts, prev_gain,
> +						     prev_time, val2,
> +						     &new_gain, &gain_in_range);
> +	if (ret)
> +		return ret;
> +	if (!gain_in_range)
> +		dev_dbg(dev, "optimal gain out of range for integration time %d\n", val2);
> +
> +	time_sel = iio_gts_find_sel_by_int_time(gts, val2);
> +	if (time_sel < 0)
> +		return time_sel;
> +
> +	gain_sel = iio_gts_find_sel_by_gain(gts, new_gain);
> +	if (gain_sel < 0)
> +		return gain_sel;
> +
> +	ret = tcs3430_apply_itime(data, time_sel);
> +	if (ret)
> +		return ret;
> +
> +	return tcs3430_apply_gain(data, gain_sel);
> +}
> +
> +static int tcs3430_write_raw(struct iio_dev *indio_dev,
> +			     const struct iio_chan_spec *chan,
> +			     int val, int val2, long mask)
> +{
> +	struct tcs3430_data *data = iio_priv(indio_dev);
> +
> +	guard(mutex)(&data->lock);
> +
> +	switch (mask) {
> +	case IIO_CHAN_INFO_SCALE:
> +		return tcs3430_set_scale(data, tcs3430_chan_gts(data, chan),
> +					 val, val2);
> +	case IIO_CHAN_INFO_INT_TIME:
> +		return tcs3430_set_itime(data, val, val2);
> +	default:
> +		return -EINVAL;
> +	}
> +}
> +
> +static int tcs3430_write_raw_get_fmt(struct iio_dev *indio_dev,
> +				     const struct iio_chan_spec *chan,
> +				     long mask)
> +{
> +	switch (mask) {
> +	case IIO_CHAN_INFO_SCALE:
> +		return IIO_VAL_INT_PLUS_NANO;
> +	case IIO_CHAN_INFO_INT_TIME:
> +		return IIO_VAL_INT_PLUS_MICRO;
> +	default:
> +		return -EINVAL;
> +	}
> +}
> +
> +static int tcs3430_read_avail(struct iio_dev *indio_dev,
> +			      const struct iio_chan_spec *chan,
> +			      const int **vals, int *type, int *length,
> +			      long mask)
> +{
> +	struct tcs3430_data *data = iio_priv(indio_dev);
> +	struct iio_gts *gts;
> +
> +	switch (mask) {
> +	case IIO_CHAN_INFO_SCALE:
> +		gts = tcs3430_chan_gts(data, chan);
> +		if (!gts)
> +			return -EINVAL;
> +
> +		return iio_gts_all_avail_scales(gts, vals, type, length);
> +	case IIO_CHAN_INFO_INT_TIME:
> +		return iio_gts_avail_times(&data->gts[TCS3430_CHAN_LIGHT],
> +					   vals, type, length);
> +	default:
> +		return -EINVAL;
> +	}
> +}
> +
> +#define TCS3430_INTENSITY_CHANNEL(_mod, _addr) {			\
> +	.type = IIO_INTENSITY,						\
> +	.modified = 1,							\
> +	.channel2 = (_mod),						\
> +	.address = (_addr),						\
> +	.info_mask_separate = BIT(IIO_CHAN_INFO_RAW) |			\
> +			      BIT(IIO_CHAN_INFO_SCALE),			\
> +	.info_mask_separate_available = BIT(IIO_CHAN_INFO_SCALE),	\
> +	.info_mask_shared_by_all = BIT(IIO_CHAN_INFO_INT_TIME),		\
> +	.info_mask_shared_by_all_available =				\
> +		BIT(IIO_CHAN_INFO_INT_TIME),				\
> +}
> +
> +static const struct iio_chan_spec tcs3430_channels[] = {
> +	{
> +		.type = IIO_LIGHT,
> +		.address = TCS3430_REG_CH1DATAL,
> +		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW) |
> +				      BIT(IIO_CHAN_INFO_SCALE),
> +		.info_mask_separate_available = BIT(IIO_CHAN_INFO_SCALE),
> +		.info_mask_shared_by_all = BIT(IIO_CHAN_INFO_INT_TIME),
> +		.info_mask_shared_by_all_available =
> +			BIT(IIO_CHAN_INFO_INT_TIME),
> +	},
> +	TCS3430_INTENSITY_CHANNEL(IIO_MOD_Z, TCS3430_REG_CH0DATAL),
> +	TCS3430_INTENSITY_CHANNEL(IIO_MOD_Y, TCS3430_REG_CH1DATAL),
> +	TCS3430_INTENSITY_CHANNEL(IIO_MOD_LIGHT_IR, TCS3430_REG_CH2DATAL),
> +	TCS3430_INTENSITY_CHANNEL(IIO_MOD_X, TCS3430_REG_CH3DATAL),
> +};

I might consider adding a (read-only as Jonathan probably objects 
writable) gain information. It could help debugging. I'm not requiring 
it though. To me this is up to driver author.

> +
> +static const struct iio_info tcs3430_info = {
> +	.read_raw = tcs3430_read_raw,
> +	.write_raw = tcs3430_write_raw,
> +	.write_raw_get_fmt = tcs3430_write_raw_get_fmt,
> +	.read_avail = tcs3430_read_avail,
> +};
> +
> 



-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
