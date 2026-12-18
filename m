Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587237;
	b=XpMOBMSrFe/Ld7pVGgcCS5pkZ7O8njQwuPrmiq2RLlNoVrY/0MZlWwddtEMECQZDdwEU
	 fqX1pwZlbzeGQCu3Tl5HN4pSvUvmqpOSXlGvVWJAd1VncnLyfhq2F99qV4+i3/EreNOxc
	 0nEPViVJ+U9qNvJdXsPBcupuid+/c2oZeaB82jaGWNYbVRWGYwT5ajBqYHSaL6J7+kjPR
	 1p5RSPBAIPQdJGWlQDBATNZzOpOb4iJy7z9E0CVJmK/4gKtrKtI5VvNa+wBpenlMX7hUG
	 xxbjq5lD1s5+GReNugZiimyJOxUKfRYj88Wg0ohi5oADS8vMPJSwNLq8oH0p/axUJ+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=VlGz5/yNhqwoqSJwQ3dSdmH9AZl6YRQzLlHVwWREa7U=;
	b=4NhoZ3QaOLfj8i93lVwO/EILYRmqDj00ToJorfzZmFP5ADkE1N//bMb1PqR4nBrB8iDK
	 SIiqgC8wQnDvoSBxTurryG2Q+N8vV27MoCjq8YRtQrEmkWcMq3sd7c8Rvq7Up873QMO4A
	 pNjwd3ZTlr7LEwKjV2xPhW2xWoqtI7COxudm9PW1N6lKbUkXQEzxEpMQ683OQFmT54EmE
	 sGkEJVjXHqIZ9DRCoBCqyzINj/c3jb6FOfehAAMzSqAOg3wuimnEIVilTRfvqWdi0e4QN
	 277keCSqDgeVqJLOq0XYq30mURIe5ueXTCql/y9LEUuxzwbJ62HOHspNcn56jpJlBpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tudLeZZD;
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B4E606A334
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 09:47:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02B4E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tudLeZZD
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c39f13dde3so1173310e87.1
        for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 01:47:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797587235; x=1798192035; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VlGz5/yNhqwoqSJwQ3dSdmH9AZl6YRQzLlHVwWREa7U=;
        b=tudLeZZDDnx1mNKsERGbw0mCTBW7ZYH9mV+NT+n+id8CfRjeBvzQPnsxFY0TWB4Ff8
         6zt/bAQ9GS2/SiDUNm+UXEnv02bzXX2/vssULbsK3XN8y5Ig8ITBBzwB4IuBgv1YVMzw
         Mprs81u8MzKBSI95zbNO4P4ee/lNJvDRqdB4RFy839ehog0GoDLl5y8AGBf9tfxXrqxZ
         BVTltz16t22K8xXCkdPKb/pB7VPNlTQGr5iqm0YPEpey2uD+/liSwmUZlsAwdjIKh7jX
         LULgArKSl++5I1nlz/N28LB4OnxtgwI/WtSkef2Ajjdlo38PZOjar4ZBtRl/ThpHlZ4X
         icQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587235; x=1798192035;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VlGz5/yNhqwoqSJwQ3dSdmH9AZl6YRQzLlHVwWREa7U=;
        b=z17O8oDAcDOiHkxeq4/bLLu0/BezFjfIKCA8LRcXkbhdCpJlrAy78OYBKSH4byL3th
         ip8AvD1AJPzrtEK3iJ9655ljiOHRQayVFXcbFFkDPjpBCoAu0dt6WhRCCxKZUgIEF4YN
         pLvp6y2h0Uiz3Kmm1Llhr2wDEQgug6i5vtfvv2l6F+je7ezpzNjyP+UAj1bC7g95zt0y
         CT0/wm7/hr2nxv07p1VrMQ6GD+IySBBnXMZ+FG9pqoIgWlYngJ388dCQsuY9UfZ1rB5i
         TvwhRBI/4/eLzs4e5WA1cBCpFXyXTZeWosULDRllhu9xvC7poP5Ao4Iwtddz8WXQ5iZO
         NMBw==
X-Gm-Message-State: AB4q+uHvzEx1I6eJ3q4x1NGGK3Bf4kdfj9zwX8/C3n9ObMF7wkvb/3rX
	sZhAGqflvamWy5DqoJ+5AfVl15/LD1t0chNPtqPdjkCMoPcnK1ep6mYc
X-Gm-Gg: AZFdTZcVUUL4hw+ois26+8sqvv/B5UQizXwP0mCF4eDAqt5vQrfyn4YcBI2+xt6k9yd
	nny4EnrCQuTsNk+aVvCNnOkkVudZ5N2MhQNN6b+/kN0rmxvr0DLUbFLShc6cvM3vLUpccN+40BK
	xoJ7qoEwv12VXtj/yKkyEPeYikHDi6NokUaf7g+wjbleiUVVdIUpD2DY/89YoN2AVysrFfVO3ze
	T6TR+pVKu5C9ZKtJ+1kQge29696lS4ScAYYyM15AkCBJZ7VIBQuaVtFLr23VSlsssOFg3UQh5aj
	xHV8vsL4R4pBiNKiA0oGQZs6/lYzrJvtXGiA2oamrN6QGX+7OkGc7dK5Ng8iFWdzeshBfKFRsew
	mFt5S06C8KKddBzOX6ogEwm5n7r4HBtS4W9YD9epFEs2W20fSN25rjiHAaY6TV8UhHmV46rBHVv
	IawFFic8PLYvFtVVeUhofsMt69GlUfYbOEXzEIN2xEQlvTxBdZbMtFOA485eLByDS1sZKkld8cp
	WKg1/D9jiqOR4TbDE8IfZJIci7H8IAelZaqbzG6Yw1+3Xxcfa+pLEHXPy8yDFvMvtsfkOHHBdkq
	txMAwFjq67Czvlchwfn0VDqRMaquThjmytHhdeOh3LjSHzyTAED4pXag1n7ayGn/Adm8M9Z3nxy
	Ob1gRhr7ydmjYEh+vzBdF1Efzzg9v3As=
X-Received: by 2002:a05:6512:398c:b0:5c5:5c16:db84 with SMTP id 2adb3069b0e04-5c56cd6fb48mr368139e87.10.1797587234830;
        Fri, 18 Dec 2026 01:47:14 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f25b3sm2297847e87.24.2026.12.18.01.47.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:47:14 -0800 (PST)
Message-ID: <2a27beff-5f6e-4c87-a058-16f28d3b1584@gmail.com>
Date: Fri, 18 Dec 2026 11:47:13 +0200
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
Subject: Re: [PATCH 4/4] iio: accel: kx022a: add KX120-1089 support
To: rva333@protonmail.com, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org
References: <20261217-6768-kx022-v1-0-490d0ccd4c57@protonmail.com>
 <20261217-6768-kx022-v1-4-490d0ccd4c57@protonmail.com>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <20261217-6768-kx022-v1-4-490d0ccd4c57@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 15:31, Roman Vivchar via B4 Relay wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> The KX120-1089 is a 3-axis accelerometer found in smartphones such as
> Realme C3. It has chip ID 0x49, supports +/- 2G, 4G and 8G ranges, uses
> different ODR register encoding, and features a 2048 byte FIFO with an
> 11-bit sample level in BUF_STATUS_1/2 and 10-bit watermark split in
> BUF_CNTL{1,2} registers.
> 
> Add support for this chip.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> ---
>   drivers/iio/accel/Kconfig             |  4 +-
>   drivers/iio/accel/kionix-kx022a-i2c.c |  2 +
>   drivers/iio/accel/kionix-kx022a-spi.c |  2 +
>   drivers/iio/accel/kionix-kx022a.c     | 88 +++++++++++++++++++++++++++++++++++
>   drivers/iio/accel/kionix-kx022a.h     |  4 ++
>   5 files changed, 98 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iio/accel/Kconfig b/drivers/iio/accel/Kconfig
> index c6fce69ac470..e7c4d857ea4c 100644
> --- a/drivers/iio/accel/Kconfig
> +++ b/drivers/iio/accel/Kconfig
> @@ -480,7 +480,7 @@ config IIO_KX022A_SPI
>   	help
>   	  Enable support for the Kionix digital tri-axis accelerometers
>   	  connected to SPI interface. Supported devices are:
> -	    KX022A, KX132-1211, KX132ACR-LBZ
> +	    KX022A, KX120-1089, KX132-1211, KX132ACR-LBZ

Not directly related to this change but I see this list was not updated 
to contain the KX134 -variants. If you have extra energy, I'd appreciate 
adding them as well (visibile in DT bindings and compatible list).

>   
>   config IIO_KX022A_I2C
>   	tristate "Kionix KX022A tri-axis digital accelerometer I2C interface"
> @@ -490,7 +490,7 @@ config IIO_KX022A_I2C
>   	help
>   	  Enable support for the Kionix digital tri-axis accelerometers
>   	  connected to I2C interface. Supported devices are:
> -	    KX022A, KX132-1211, KX132ACR-LBZ
> +	    KX022A, KX120-1089, KX132-1211, KX132ACR-LBZ
>   
>   config KXSD9
>   	tristate "Kionix KXSD9 Accelerometer Driver"
> diff --git a/drivers/iio/accel/kionix-kx022a-i2c.c b/drivers/iio/accel/kionix-kx022a-i2c.c
> index 42388636ca31..62eb6b24476a 100644
> --- a/drivers/iio/accel/kionix-kx022a-i2c.c
> +++ b/drivers/iio/accel/kionix-kx022a-i2c.c
> @@ -37,6 +37,7 @@ static int kx022a_i2c_probe(struct i2c_client *i2c)
>   
>   static const struct i2c_device_id kx022a_i2c_id[] = {
>   	{ .name = "kx022a", .driver_data = (kernel_ulong_t)&kx022a_chip_info },
> +	{ .name = "kx120-1089", .driver_data = (kernel_ulong_t)&kx120_chip_info },
>   	{ .name = "kx132-1211", .driver_data = (kernel_ulong_t)&kx132_chip_info },
>   	{ .name = "kx134-1211", .driver_data = (kernel_ulong_t)&kx134_chip_info },
>   	{ .name = "kx132acr-lbz", .driver_data = (kernel_ulong_t)&kx132acr_chip_info },
> @@ -47,6 +48,7 @@ MODULE_DEVICE_TABLE(i2c, kx022a_i2c_id);
>   
>   static const struct of_device_id kx022a_of_match[] = {
>   	{ .compatible = "kionix,kx022a", .data = &kx022a_chip_info },
> +	{ .compatible = "kionix,kx120-1089", .data = &kx120_chip_info },
>   	{ .compatible = "kionix,kx132-1211", .data = &kx132_chip_info },
>   	{ .compatible = "kionix,kx134-1211", .data = &kx134_chip_info },
>   	{ .compatible = "rohm,kx132acr-lbz", .data = &kx132acr_chip_info },
> diff --git a/drivers/iio/accel/kionix-kx022a-spi.c b/drivers/iio/accel/kionix-kx022a-spi.c
> index e30d21083dc8..f8f5836e0e75 100644
> --- a/drivers/iio/accel/kionix-kx022a-spi.c
> +++ b/drivers/iio/accel/kionix-kx022a-spi.c
> @@ -37,6 +37,7 @@ static int kx022a_spi_probe(struct spi_device *spi)
>   
>   static const struct spi_device_id kx022a_id[] = {
>   	{ .name = "kx022a", .driver_data = (kernel_ulong_t)&kx022a_chip_info },
> +	{ .name = "kx120-1089", .driver_data = (kernel_ulong_t)&kx120_chip_info },
>   	{ .name = "kx132-1211", .driver_data = (kernel_ulong_t)&kx132_chip_info },
>   	{ .name = "kx134-1211", .driver_data = (kernel_ulong_t)&kx134_chip_info },
>   	{ .name = "kx132acr-lbz", .driver_data = (kernel_ulong_t)&kx132acr_chip_info },
> @@ -47,6 +48,7 @@ MODULE_DEVICE_TABLE(spi, kx022a_id);
>   
>   static const struct of_device_id kx022a_of_match[] = {
>   	{ .compatible = "kionix,kx022a", .data = &kx022a_chip_info },
> +	{ .compatible = "kionix,kx120-1089", .data = &kx120_chip_info },
>   	{ .compatible = "kionix,kx132-1211", .data = &kx132_chip_info },
>   	{ .compatible = "kionix,kx134-1211", .data = &kx134_chip_info },
>   	{ .compatible = "rohm,kx132acr-lbz", .data = &kx132acr_chip_info },
> diff --git a/drivers/iio/accel/kionix-kx022a.c b/drivers/iio/accel/kionix-kx022a.c
> index 870729cfeef0..ee772fc244dd 100644
> --- a/drivers/iio/accel/kionix-kx022a.c
> +++ b/drivers/iio/accel/kionix-kx022a.c
> @@ -6,6 +6,7 @@
>    */
>   
>   #include <linux/array_size.h>
> +#include <linux/bitfield.h>
>   #include <linux/bitmap.h>
>   #include <linux/cleanup.h>
>   #include <linux/delay.h>
> @@ -55,6 +56,9 @@
>   #define KX022A_FIFO_MAX_BYTES					\
>   	(KX022A_FIFO_LENGTH * KX022A_FIFO_SAMPLES_SIZE_BYTES)
>   
> +/* The KX120 has FIFO which can store 340 samples of HiRes data. */
> +#define KX120_FIFO_LENGTH			340
> +
>   enum {
>   	KX022A_STATE_SAMPLE,
>   	KX022A_STATE_FIFO,
> @@ -162,6 +166,33 @@ static const struct regmap_config kx022a_regmap_config = {
>   	.cache_type = REGCACHE_MAPLE,
>   };
>   
> +static const struct regmap_range kx120_write_only_ranges[] = {
> +	{
> +		.range_min = KX022A_REG_SELF_TEST,
> +		.range_max = KX022A_REG_SELF_TEST,
> +	}, {
> +		.range_min = KX022A_REG_BUF_CLEAR,
> +		.range_max = KX022A_REG_BUF_CLEAR,
> +	},
> +};
> +
> +static const struct regmap_access_table kx120_wo_regs = {
> +	.no_ranges = &kx120_write_only_ranges[0],
> +	.n_no_ranges = ARRAY_SIZE(kx120_write_only_ranges),
> +};
> +
> +static const struct regmap_config kx120_regmap_config = {
> +	.reg_bits = 8,
> +	.val_bits = 8,
> +	.volatile_table = &kx022a_volatile_regs,
> +	.rd_table = &kx120_wo_regs,
> +	.wr_table = &kx022a_ro_regs,
> +	.rd_noinc_table = &kx022a_nir_regs,
> +	.precious_table = &kx022a_precious_regs,
> +	.max_register = KX022A_MAX_REGISTER,
> +	.cache_type = REGCACHE_MAPLE,
> +};
> +
>   /* Regmap configs kx132 */
>   static const struct regmap_range kx132_volatile_ranges[] = {
>   	{
> @@ -402,6 +433,10 @@ static const u8 kx022a_odr_regvals[] = {
>   	0x0, 0x1, 0x2, 0x3, 0x4, 0x5, 0x6, 0x7, 0x8,
>   };
>   
> +static const u8 kx120_odr_regvals[] = {
> +	0x8, 0x9, 0xa, 0xb, 0x0, 0x1, 0x2, 0x3, 0x4,
> +};

As I mentioned in review of patch 3/4, I'd like to not have to add this. 
Maybe we could expose also regvals 5, 6, 7 and support corresponding 
ODRs 400, 800 and 1600 Hz? It might even make sense for the kx120 with 
larger FIFO. If this is done, we need to ensure (or change to) the 
correct resolution and power mode.

> +
>   /*
>    * range is typically +-2G/4G/8G/16G, distributed over the amount of bits.
>    * The scale table can be calculated using
> @@ -421,6 +456,13 @@ static const int kx022a_scale_table[][2] = {
>   	{ 0, 4788403 },
>   };
>   
> +/* KX120 ranges are (+/-) 2, 4, 8 G */
> +static const int kx120_scale_table[][2] = {
> +	{ 0, 598550 },
> +	{ 0, 1197101 },
> +	{ 0, 2394202 },
> +};
> +
>   /* KX134ACR-LBZ ranges are (+/-) 8, 16, 32, 64 G */
>   static const int kx134acr_lbz_scale_table[][2] = {
>   	{ 0, 2394202 },
> @@ -633,6 +675,21 @@ static int kx022a_fifo_set_wmi(struct kx022a_data *data)
>   				  KX022A_MASK_WM_TH, threshold);
>   }
>   
> +static int kx120_fifo_set_wmi(struct kx022a_data *data)
> +{
> +	int ret;
> +
> +	ret = regmap_write(data->regmap, data->chip_info->buf_cntl1,
> +			   data->watermark & 0xff);

I love the fact you use 0xff here instead of some mysterious define :) 
That nicely shows we write full 8-bit register!

> +	if (ret)
> +		return ret;
> +
> +	return regmap_update_bits(data->regmap, data->chip_info->buf_cntl2,
> +				  KX120_MASK_WM_TH_HI,
> +				  FIELD_PREP(KX120_MASK_WM_TH_HI,
> +					     data->watermark >> 8));

I like this plain >> 8 here as well.

> +}
> +
>   static int kx022a_get_axis(struct kx022a_data *data,
>   			   struct iio_chan_spec const *chan,
>   			   int *val)
> @@ -1239,6 +1296,37 @@ const struct kx022a_chip_info kx022a_chip_info = {
>   };
>   EXPORT_SYMBOL_NS_GPL(kx022a_chip_info, "IIO_KX022A");
>   
> +const struct kx022a_chip_info kx120_chip_info = {
> +	.name				= "kx120-1089",
> +	.regmap_config			= &kx120_regmap_config,
> +	.channels			= kx022a_channels,
> +	.num_channels			= ARRAY_SIZE(kx022a_channels),
> +	.scale_table			= kx120_scale_table,
> +	.scale_table_size		= ARRAY_SIZE(kx120_scale_table) *
> +					  ARRAY_SIZE(kx120_scale_table[0]),
> +	.odr_regvals			= kx120_odr_regvals,

You know what I am thinking :)

> +	.fifo_length			= KX120_FIFO_LENGTH,
> +	.who				= KX022A_REG_WHO,
> +	.id				= KX120_ID,
> +	.cntl				= KX022A_REG_CNTL,
> +	.cntl2				= KX022A_REG_CNTL2,
> +	.odcntl				= KX022A_REG_ODCNTL,
> +	.buf_cntl1			= KX022A_REG_BUF_CNTL1,
> +	.buf_cntl2			= KX022A_REG_BUF_CNTL2,
> +	.buf_clear			= KX022A_REG_BUF_CLEAR,
> +	.buf_status1			= KX022A_REG_BUF_STATUS_1,
> +	.buf_smp_lvl_mask		= KX120_MASK_BUF_SMP_LVL,
> +	.buf_read			= KX022A_REG_BUF_READ,
> +	.inc1				= KX022A_REG_INC1,
> +	.inc4				= KX022A_REG_INC4,
> +	.inc5				= KX022A_REG_INC5,
> +	.inc6				= KX022A_REG_INC6,
> +	.xout_l				= KX022A_REG_XOUT_L,
> +	.get_fifo_bytes_available	= kx132_get_fifo_bytes_available,
> +	.fifo_set_wmi			= kx120_fifo_set_wmi,
> +};
> +EXPORT_SYMBOL_NS_GPL(kx120_chip_info, "IIO_KX022A");
> +
>   const struct kx022a_chip_info kx132_chip_info = {
>   	.name			  = "kx132-1211",
>   	.regmap_config		  = &kx132_regmap_config,
> diff --git a/drivers/iio/accel/kionix-kx022a.h b/drivers/iio/accel/kionix-kx022a.h
> index 3d1149fcdd4c..dc11026a2fb3 100644
> --- a/drivers/iio/accel/kionix-kx022a.h
> +++ b/drivers/iio/accel/kionix-kx022a.h
> @@ -13,6 +13,7 @@
>   
>   #define KX022A_REG_WHO		0x0f
>   #define KX022A_ID		0xc8
> +#define KX120_ID		0x49
>   #define KX132ACR_LBZ_ID		0xd8
>   #define KX134ACR_LBZ_ID		0xcc
>   
> @@ -51,8 +52,10 @@
>   #define KX022A_REG_BUF_CNTL2	0x3b
>   #define KX022A_MASK_BUF_EN	BIT(7)
>   #define KX022A_MASK_BRES16	BIT(6)
> +#define KX120_MASK_WM_TH_HI	GENMASK(3, 2)
>   #define KX022A_REG_BUF_STATUS_1	0x3c
>   #define KX022A_REG_BUF_STATUS_2	0x3d
> +#define KX120_MASK_BUF_SMP_LVL	GENMASK(10, 0)
>   #define KX022A_REG_BUF_CLEAR	0x3e
>   #define KX022A_REG_BUF_READ	0x3f
>   #define KX022A_MASK_ODR		GENMASK(3, 0)
> @@ -204,6 +207,7 @@ struct kx022a_chip_info {
>   int kx022a_probe_internal(struct device *dev, const struct kx022a_chip_info *chip_info);
>   
>   extern const struct kx022a_chip_info kx022a_chip_info;
> +extern const struct kx022a_chip_info kx120_chip_info;
>   extern const struct kx022a_chip_info kx132_chip_info;
>   extern const struct kx022a_chip_info kx134_chip_info;
>   extern const struct kx022a_chip_info kx132acr_chip_info;


Overall, this looks very nice to me! It's nice to get this IC covered. 
Thanks for all the work!

Yours,
	-- Matti


-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
