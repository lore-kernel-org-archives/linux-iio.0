Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797222215;
	b=lP9BglDw6IMVoL8ogTVIBNc3+nyh4dqb/SsMfA5k7Xb76n3KgmqiqHuBszs/9fpZzHY6
	 LUIrp3hkdBuS9P/CS9LFzjjaA1rb9V7UkTvScLI7mdedFuxEYJYUimsKNvm3Ys5i2hhuY
	 FYsOfNaJ3SnrBVv+LR8TNPfVPmGpmnvdPx8WwtD9PUC2zpoYUuv0cSd1GXEmYSp1A7Heo
	 RSRKWw9ba8MMcdSRUNd9GHZGWP0JsiBYGBQ0teTCu7CqrKvtEc8auU1AYn9T2LgowZ0UZ
	 czyzFsjgWZiOkjHOf6KjEGinKt9ZUauVLVI3JkPo/mj5NVG88wNNYXv42ToYckHL4xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222215;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=B7MGJq82CzdzX38dlXh6ML86CaF41XHn2CVDfttR+wc=;
	b=fhfMr4+8q1mp6e//YRcPZigAZ1gQkRLWgF6KgyEscRtpa/32OawjF0J87iSP7wLSWqRr
	 2R52PX6EmLvISW9Ad9pGmseO36Vs5EsI7GC/LZTFjCDomLsq0fjiWpmmrsTB2sn4MXY8y
	 QIQlWvIRBJhYLT5Ij5IU5B2tlWL6WaFN6cdWhwOXlQWH1ohv3VPyH+rYsPeWlIPjDANcQ
	 A+6aB6bC6AkuNX13x7TLyaP1dHpiYMRSuwTakf0iJU4kfL5blSinfE4boN9a/wByljkb5
	 S1TC/OLqWI45gckbPhJrDm9u79L4odoE0drdppsasvDqRFW52ylrb3smuCH1MgsNOuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DACIbjss;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B9E606A31D;
	Mon, 14 Dec 2026 04:23:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DACIbjss
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E26F1F01563;
	Mon, 14 Dec 2026 04:23:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797222214;
	bh=B7MGJq82CzdzX38dlXh6ML86CaF41XHn2CVDfttR+wc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=DACIbjsscKUiDtltKb8vp/hRmSSwo7sX9s4KnK8Xi7WGAS7ue6uqq3XQprZvsj3YQ
	 cOzpuxUzKGmVqLTSDP5Cq0CuN90lFpKvKD4y9+AmQfN3Le3iYumAXIl7QoygnFAxoZ
	 KzLWDNCr8pOQhzJkgveRnVPZoNfUyFlfzCrbokacTchIVEWRZPwz/f1S1B5iRTBawA
	 LOKqMyczhiQT3vn5uBvtLQx7Hpx3Mkjb/vbVvnr0R5BXI9ykMBAUpP8bGBcnNN5Pzj
	 msCJWjD6UK0AoPSwfWBVP0tIof6TUnnwG3PZ4mOKDeTK5jOc3CMsfuK9BkDB4S6gIH
	 AP66I7dLi5+JQ==
Date: Mon, 14 Dec 2026 04:23:25 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Rodrigo Alencar via B4 Relay
 <devnull+rodrigo.alencar.analog.com@kernel.org>
Cc: rodrigo.alencar@analog.com, George Mois <george.mois@analog.com>,
 linux-iio@vger.kernel.org, linux@analog.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 02/11] iio: frequency: admv1355: add driver
Message-ID: <20261214042325.3af02a1e@jic23-hlaptop>
In-Reply-To: <20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
	<20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 07 Dec 2026 20:07:14 -0600
Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org> wrote:

> From: Rodrigo Alencar <rodrigo.alencar@analog.com>
> 
> Add support for the Analog Devices ADMV1355, a 17.7 GHz to 55 GHz
> wideband microwave upconverter.
> 
> The driver follows the datasheet power-up sequence: the device is reset
> and configured with CEN low, the factory calibration is reloaded from
> NVM if the health check fails, the minimum recommended settings are
> applied, and only then CEN is set. The LO tunable filters are configured
> from the LO input frequency: the rate of the LO input clock, followed
> through a clock notifier, or, as the LO source is not always a clock
> provider, the value written to the LO frequency attribute when the
> clock is absent.
> 
> The channels follow the signal chain:
> 
>   out_altvoltage0    RF output, with "band" selecting the low band
>                      (17.7 GHz to 34 GHz) or high band (30 GHz to 55 GHz)
>                      RF chain, and the RF attenuators DSA1/DSA2 combined
>                      (hardwaregain)
>   in_altvoltage0     LO input: frequency and mixer "sideband"
>   in_altvoltage0_i/q LO I/Q phase trim (calibphase) and LO nulling
>                      offsets (calibbias)
>   in_altvoltage1     complex IF input, with "band" selecting the
>                      1 GHz to 4 GHz or 3 GHz to 12 GHz path
>   in_altvoltage1_i/q IF fine-adjust attenuators DSAI/DSAQ (hardwaregain)
> 
> Child channels point to their parent through the channel parent
> attribute. The RF attenuators DSA1 and DSA2 are in the same RF signal
> path, so they are set as a single gain of the RF output, following the
> datasheet RF gain policy: attenuate with DSA1 first, then DSA2, to
> optimize the output P1dB and IP3.
> 
> The attributes read the settings back from the readback registers,
> which hold the values applied by the device.
> 
> Only one input can feed the mixer, and which one depends on how the
> board is wired, so the input is selected by the adi,input-mode
> property, and enabled at probe. The complex IF input channel carries
> the attributes of the IF signal chain: its band only applies to the
> complex IF input, returning -EOPNOTSUPP otherwise, while DSAI/DSAQ are
> fed by the IF hybrid input as well. The baseband input bypasses the IF
> signal chain, so the IF channels, which come last, are left out.
> 
> The sideband is left to userspace, as it depends on the IF frequency
> plan, which is unknown to the driver.
> 
> The LO input runs at 8.85 GHz to 27.5 GHz, which does not fit the
> unsigned long clock rates of 32-bit platforms, so an LO input clock is
> rejected there, and the LO frequency has to be written instead.
> 
> Co-developed-by: George Mois <george.mois@analog.com>
> Signed-off-by: George Mois <george.mois@analog.com>
> Signed-off-by: Rodrigo Alencar <rodrigo.alencar@analog.com>
A few quick comments inline as I'm running out of stamina
for reviewing today and clearly the big questions on this driver
are all around the ABI.  I'll aim to get to that a bit later
in the week.

> diff --git a/drivers/iio/frequency/admv1355.c b/drivers/iio/frequency/admv1355.c
> new file mode 100644
> index 000000000000..bd2f4ceeed0d
> --- /dev/null
> +++ b/drivers/iio/frequency/admv1355.c
> @@ -0,0 +1,1335 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * ADMV1355 17.7 GHz to 55 GHz Wideband Microwave Upconverter
> + *
> + * Copyright (C) 2026 Analog Devices, Inc.
> + */
> +
> +#include <linux/array_size.h>
> +#include <linux/bitfield.h>
> +#include <linux/bitops.h>
> +#include <linux/bits.h>
> +#include <linux/cleanup.h>
> +#include <linux/clk.h>
> +#include <linux/container_of.h>
> +#include <linux/delay.h>
> +#include <linux/device.h>
> +#include <linux/device-id/of.h>
> +#include <linux/device-id/spi.h>

Look at the many replies from Uwe to folk
doing this.

> +#include <linux/err.h>
> +#include <linux/gpio/consumer.h>
> +#include <linux/kstrtox.h>
> +#include <linux/limits.h>
> +#include <linux/math.h>
> +#include <linux/math64.h>
> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/notifier.h>
> +#include <linux/regmap.h>
> +#include <linux/regulator/consumer.h>
> +#include <linux/spi/spi.h>
> +#include <linux/sysfs.h>
> +#include <linux/types.h>
> +#include <linux/unaligned.h>
> +#include <linux/units.h>
> +
> +#include <linux/iio/iio.h>

> +/* ADMV1355_REG_RF_BAND_PHASE_Q */
> +#define ADMV1355_RF_BAND_SELECT_MSK	BIT(7)
> +#define ADMV1355_LO_PHASE_Q_MSK		GENMASK(6, 2)
> +#define ADMV1355_LO_TRAP_H_MSK		GENMASK(1, 0)
> +
> +/* ADMV1355_REG_LO_BAND_PHASE_I */
> +#define ADMV1355_LO_BAND_MSK		BIT(7)
> +#define ADMV1355_MIXER_BAND_MSK		BIT(6)
> +#define ADMV1355_LO_SIDEBAND_MSK	BIT(5)
> +#define ADMV1355_LO_PHASE_I_MSK		GENMASK(4, 0)
> +
> +/* ADMV1355_REG_IF_DSA */
> +#define ADMV1355_DSAQ_MSK		GENMASK(7, 4)
> +#define ADMV1355_DSAI_MSK		GENMASK(3, 0)

Just moving these field definitions to under the reg one would
avoid the need for the comment. Use a bit of extra space
so we can separate visually registers and fields.


> +
> +#define ADMV1355_LO_IQ_CHAN(_idx, _mod) {				\
> +	.type = IIO_ALTVOLTAGE,						\
> +	.indexed = 1,							\
> +	.modified = 1,							\
> +	.channel = 0,							\
> +	.channel2 = _mod,						\
> +	.address = _idx,						\
> +	.info_mask_separate = BIT(IIO_CHAN_INFO_CALIBBIAS),		\
> +	.info_mask_separate_available = BIT(IIO_CHAN_INFO_CALIBBIAS),	\
> +	.ext_info = admv1355_lo_iq_ext_info,				\
> +	.parent = &admv1355_channels[ADMV1355_CHAN_LO],			\
> +}
> +
> +#define ADMV1355_IF_IQ_CHAN(_idx, _mod) {				\
> +	.type = IIO_ALTVOLTAGE,						\
> +	.indexed = 1,							\
> +	.modified = 1,							\
> +	.channel = 1,							\
> +	.channel2 = _mod,						\
> +	.address = _idx,						\
> +	.info_mask_separate = BIT(IIO_CHAN_INFO_HARDWAREGAIN),		\
> +	.info_mask_separate_available = BIT(IIO_CHAN_INFO_HARDWAREGAIN),\
> +	.parent = &admv1355_channels[ADMV1355_CHAN_IF_COMPLEX],		\
> +}
> +
> +static const struct iio_chan_spec admv1355_channels[] = {
> +	[ADMV1355_CHAN_RF] = {
> +		.type = IIO_ALTVOLTAGE,
> +		.indexed = 1,
> +		.output = 1,
> +		.channel = 0,
> +		.address = ADMV1355_CHAN_RF,
> +		.info_mask_separate = BIT(IIO_CHAN_INFO_HARDWAREGAIN),

It's a voltage channel, so why is hardwaregain appropriate rather than
scale?

> +		.info_mask_separate_available = BIT(IIO_CHAN_INFO_HARDWAREGAIN),
> +		.ext_info = admv1355_rf_ext_info,
> +	},
> +	[ADMV1355_CHAN_LO] = {
> +		.type = IIO_ALTVOLTAGE,
> +		.indexed = 1,
> +		.channel = 0,
> +		.address = ADMV1355_CHAN_LO,
> +		.info_mask_separate = BIT(IIO_CHAN_INFO_FREQUENCY),
> +		.ext_info = admv1355_lo_ext_info,

So this is the control if we have no clock?

> +	},
> +	[ADMV1355_CHAN_LO_I] = ADMV1355_LO_IQ_CHAN(ADMV1355_CHAN_LO_I, IIO_MOD_I),
> +	[ADMV1355_CHAN_LO_Q] = ADMV1355_LO_IQ_CHAN(ADMV1355_CHAN_LO_Q, IIO_MOD_Q),
> +	[ADMV1355_CHAN_IF_COMPLEX] = {
> +		.type = IIO_ALTVOLTAGE,
> +		.indexed = 1,
> +		.channel = 1,
> +		.address = ADMV1355_CHAN_IF_COMPLEX,
> +		.ext_info = admv1355_if_complex_ext_info,
> +	},
> +	[ADMV1355_CHAN_IF_I] = ADMV1355_IF_IQ_CHAN(ADMV1355_CHAN_IF_I, IIO_MOD_I),
> +	[ADMV1355_CHAN_IF_Q] = ADMV1355_IF_IQ_CHAN(ADMV1355_CHAN_IF_Q, IIO_MOD_Q),
> +};

> +
> +/* NVM health check, see datasheet Rev. A p. 66 */
> +static int admv1355_nvm_loaded(struct admv1355_state *st, bool *loaded)
> +{
> +	static const u8 shadow_regs[] = { 0x33, 0x34, 0x37, 0x38 };
> +	struct device *dev = &st->spi->dev;
> +	unsigned int val, i;
> +	int ret;
> +
> +	*loaded = false;
> +
> +	for (i = 0; i < ARRAY_SIZE(shadow_regs); i++) {

	for (unsigned int i = 0;...

> +		ret = regmap_write(st->regmap, ADMV1355_REG_NVM_READ_ADDR,
> +				   shadow_regs[i]);
> +		if (ret)
> +			return ret;
> +
> +		ret = regmap_read(st->regmap, ADMV1355_REG_NVM_READ_ADDR, &val);
> +		if (ret)
> +			return ret;
> +
> +		if (val != shadow_regs[i])
> +			return dev_err_probe(dev, -EIO,
> +					     "NVM address 0x%02x readback mismatch: 0x%02x\n",
> +					     shadow_regs[i], val);
> +
> +		ret = regmap_read(st->regmap, ADMV1355_REG_NVM_READ_DATA, &val);
> +		if (ret)
> +			return ret;
> +
> +		if (!val)
> +			return 0;
> +	}
> +
> +	*loaded = true;
> +
> +	return 0;
> +}

> +static int admv1355_setup(struct admv1355_state *st)
> +{
> +	unsigned int id_l, id_h;
> +	int ret;
> +
> +	/* Soft reset self-clears */
> +	ret = regmap_write(st->regmap, ADMV1355_REG_SPI_CONFIG,
> +			   ADMV1355_SOFT_RESET_MSK);
> +	if (ret)
> +		return ret;
> +
> +	fsleep(1000);
> +
> +	if (!(st->spi->mode & SPI_3WIRE)) {
> +		ret = regmap_write(st->regmap, ADMV1355_REG_SPI_CONFIG,
> +				   ADMV1355_SDO_ACTIVE_MSK);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	ret = admv1355_check_spi(st);
> +	if (ret)
> +		return ret;
> +
> +	ret = regmap_read(st->regmap, ADMV1355_REG_PRODUCT_ID_L, &id_l);
> +	if (ret)
> +		return ret;
> +
> +	ret = regmap_read(st->regmap, ADMV1355_REG_PRODUCT_ID_H, &id_h);
> +	if (ret)
> +		return ret;
No bulk read support?  If without hardware support regmap should be able
to do it for you.
> +
> +	dev_dbg(&st->spi->dev, "product ID: 0x%04x\n", id_h << 8 | id_l);

Which would then make that an endian conversion.

> +
> +	ret = admv1355_nvm_init(st);
> +	if (ret)
> +		return ret;
> +
> +	ret = regmap_multi_reg_write(st->regmap, admv1355_init_seq,
> +				     ARRAY_SIZE(admv1355_init_seq));
> +	if (ret)
> +		return ret;
> +
> +	ret = admv1355_set_lo_filters(st, st->lo_rate);
> +	if (ret)
> +		return ret;
> +
> +	return regmap_write(st->regmap, ADMV1355_REG_IF_ENABLE,
> +			    admv1355_input_en[st->input_mode]);
> +}


> +
> +static const struct spi_device_id admv1355_id[] = {
> +	{ "admv1355" },

Named initializers for these.

> +	{ }
> +};
> +MODULE_DEVICE_TABLE(spi, admv1355_id);


