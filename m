Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573774;
	b=bGuUYcoY9l4EZjFTjSC+Q8XfsCByhIcKfZkRjlmLwhQEh5xRQsElwAyPMmDgrp7iZihS
	 NMNhyTrw5i+5ub2qKHsAAqJMtkUVNntlgEh5nR5GcdavfsVvXaeg/dHD4Un68fjbgPCue
	 bbRFzjMMlRMVng43dY3QYXFQIieggwqfHV7v8wR1uQMo9LdqX4qoNZQIw5sAvbzCCL1Bf
	 nrgGr/4Z0TllHGONMAUlUQw4WJjT1uWKg9z/8lsizCbJ25AdjQwuuH11NqRgl9NYODugD
	 s8hFqHhuZ6IPouxNwXMk9YhTadwaiT0Da1lDQ+S0IojqdDsBb9ukGcBIKkaSIb8oMqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573774;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9DN0EEBm0+0uvuv37AV+PRXlbjMoEYHVbRo2J8buGss=;
	b=ugt+5lTExyiP2WzmPlkchL8Z50DlMMiH0W9c9XXQEDbl8fuzlBiApLztRX1Z0eo5GOSu
	 KkTFiotEkbejXIX/ICNsBZ53zHCrwEvlwXbwITAoNxCppzZ3KB5EQAVeoFqcUFq7nVn58
	 r19NeanMouBtqzrc87YEL53j1nLZC5AGrQ3ecCxEUANzd1AX4SerniVIxN7PE2whosiAz
	 l2GcWyksShggHYUebB1RafWWR9DLr43Gsj1EDJSF3nyVSc20o2oEPnejPyuahJIrQpPzG
	 i6MmentqME7EbDy/nBARaKHsWhGa9Kd8NgjwRLBeXJC0wb89AZOCuXqNtf3ytiQRUQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0L1+4SC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8654D606A31F;
	Tue, 29 Dec 2026 19:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0L1+4SC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBAAC1F000DA;
	Tue, 29 Dec 2026 19:49:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798573774;
	bh=9DN0EEBm0+0uvuv37AV+PRXlbjMoEYHVbRo2J8buGss=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Q0L1+4SCDYEKdCo8K/w26M1Hd3j0lHVIIrhho4Ma7yNbe8I/GuljKjR/j5TAhOL5W
	 ztr+WME1D6Z+glK5w6jfDYVoTYKdvT8yUwz2YrL3GbRYV2AvUvKw0DLZM/olvoyloP
	 6OF2xSGsM7BFW2As9s+456PxiYpLz7H9tT6T0K9zcpJi8LgmnGD3rMvpVq6UYBlNTE
	 rg4KosBOPPB4vS8ck56cBQ86l6LBeMKiwSa/T3WWWrZi9+i92PQTDVUDrBKt2xmNJB
	 uh2HsKFmRsR2QVb1ayCRFmThCVVnDe62IH4RAMeBtPQdKcA6Rt59d/WdFLwS+WAYg6
	 JmvLA/5tt74DQ==
Date: Tue, 29 Dec 2026 19:49:23 +0000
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
Subject: Re: [PATCH v2 02/11] iio: frequency: admv1355: add driver
Message-ID: <20261229194923.3075c23a@jic23-hlaptop>
In-Reply-To: <20261221-admv1355-driver-v2-2-c8e081967204@analog.com>
References: <20261221-admv1355-driver-v2-0-c8e081967204@analog.com>
	<20261221-admv1355-driver-v2-2-c8e081967204@analog.com>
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

On Mon, 21 Dec 2026 10:15:57 +0000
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
> clock is absent. The clock notifier runs with the clock prepare lock
> held, which SPI transfers can need, so it defers the LO filter update to
> a work item.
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
Fairly minor stuff. For now the review is probably mainly going to be about
the ABI so I focused on the documentation patches rather than every detail in
here. I'm assuming you'll look at what sashiko had.

Jonathan

> ---
>  MAINTAINERS                      |    1 +
>  drivers/iio/frequency/Kconfig    |   15 +
>  drivers/iio/frequency/Makefile   |    1 +
>  drivers/iio/frequency/admv1355.c | 1381 ++++++++++++++++++++++++++++++++++++++
>  4 files changed, 1398 insertions(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 4990c4430bc8..aa81bd248658 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -1898,6 +1898,7 @@ M:	Rodrigo Alencar <rodrigo.alencar@analog.com>
>  S:	Supported
>  W:	https://ez.analog.com/linux-software-drivers
>  F:	Documentation/devicetree/bindings/iio/frequency/adi,admv1355.yaml
> +F:	drivers/iio/frequency/admv1355.c
>  
>  ANALOG DEVICES INC ADMV8818 DRIVER
>  M:	Antoniu Miclaus <antoniu.miclaus@analog.com>
> diff --git a/drivers/iio/frequency/Kconfig b/drivers/iio/frequency/Kconfig
> index b3ed2e39e2fb..6f9b79885827 100644
> --- a/drivers/iio/frequency/Kconfig
> +++ b/drivers/iio/frequency/Kconfig
> @@ -141,6 +141,21 @@ config ADMV1014
>  	  To compile this driver as a module, choose M here: the
>  	  module will be called admv1014.
>  
> +config ADMV1355
> +	tristate "Analog Devices ADMV1355 Microwave Upconverter"
> +	depends on SPI && COMMON_CLK
> +	select REGMAP
> +	help
> +	  Say yes here to build support for Analog Devices ADMV1355
> +	  17.7 GHz to 55 GHz, Wideband, Microwave Upconverter.
> +
> +	  The LO input runs at 8.85 GHz to 27.5 GHz, so it can only be
> +	  described as a clock on 64-bit platforms. Without an LO input
> +	  clock, the LO frequency is set through sysfs.

I'm still a little confused by this.  Seems like it is all about the filters
and in practice those can be configure from the LUT.  Perhaps this description
changes in a later patch. If it does ignore this comment.

> +
> +	  To compile this driver as a module, choose M here: the
> +	  module will be called admv1355.
> +

> diff --git a/drivers/iio/frequency/admv1355.c b/drivers/iio/frequency/admv1355.c
> new file mode 100644
> index 000000000000..81c313f556cb
> --- /dev/null
> +++ b/drivers/iio/frequency/admv1355.c
> @@ -0,0 +1,1381 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * ADMV1355 17.7 GHz to 55 GHz Wideband Microwave Upconverter
> + *
> + * Copyright (C) 2026 Analog Devices, Inc.
> + */
> +
> +#include <asm/byteorder.h>

That normally comes after main bock of linux headers
as in some sense more specific (arch specific in this case).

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
> +#include <linux/devm-helpers.h>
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
> +#include <linux/workqueue.h>
> +
> +#include <linux/iio/iio.h>
> +
> +#define ADMV1355_REG_SPI_CONFIG			0x000
> +/* Each field is mirrored in the upper nibble */
> +#define   ADMV1355_SOFT_RESET_MSK		(BIT(7) | BIT(0))
> +#define   ADMV1355_SDO_ACTIVE_MSK		(BIT(4) | BIT(3))
This second one isn't a 2 bit field?  It's used as a value rather htan
a mask which is unusual.



> +
> +static const char * const admv1355_bands[] = {
> +	[ADMV1355_BAND_LOW] = "low",
> +	[ADMV1355_BAND_HIGH] = "high",
I talked about this in one of the docs patches.  For now let us keep
ABI related discussion there.

> +};

> +static int admv1355_write_rf_gain(struct admv1355_state *st, int val,
> +				  int val2)
> +{
> +	unsigned int atten, dsa1;
> +	int ret, atten_udb;
> +
> +	ret = admv1355_gain_to_atten(val, val2, ADMV1355_RF_ATTEN_MAX_DB,
> +				     &atten_udb);
> +	if (ret)
> +		return ret;
> +
> +	atten = DIV_ROUND_CLOSEST(atten_udb, ADMV1355_DSA_STEP_UDB);
> +	if (atten > ADMV1355_RF_ATTEN_MAX_DB)
> +		return -EINVAL;
> +
> +	dsa1 = min_t(unsigned int, atten, FIELD_MAX(ADMV1355_DSA1_MSK));

Do you need to force the type?  I'd assume the last parameter is fairly small constant?
Wherever possible just us min().


> +
> +	guard(mutex)(&st->lock);
> +
> +	return regmap_update_bits(st->regmap, ADMV1355_REG_DSA_BYPASS,
> +				  ADMV1355_DSA1_MSK | ADMV1355_DSA2_MSK,
> +				  FIELD_PREP(ADMV1355_DSA1_MSK, dsa1) |
> +				  FIELD_PREP(ADMV1355_DSA2_MSK, atten - dsa1));
> +}


> +static int admv1355_nvm_init(struct admv1355_state *st)
> +{
> +	struct device *dev = &st->spi->dev;
> +	bool loaded;
> +	int ret;
> +
> +	ret = admv1355_nvm_loaded(st, &loaded);
> +	if (ret || loaded)
> +		return ret;

Split that so it is obvious there is one good and one bad exit path here.

> +
> +	ret = regmap_multi_reg_write(st->regmap, admv1355_nvm_load_seq,
> +				     ARRAY_SIZE(admv1355_nvm_load_seq));
> +	if (ret)
> +		return ret;
> +
> +	ret = admv1355_nvm_loaded(st, &loaded);
> +	if (ret)
> +		return ret;
> +
> +	if (!loaded)
> +		return dev_err_probe(dev, -EIO, "NVM calibration not loaded\n");
> +
> +	return 0;
> +}

> +static int admv1355_get_chip_addr(struct admv1355_state *st)
> +{
> +	struct device *dev = &st->spi->dev;
> +	u32 addr = 0;

Does this need initializing?  If the compiler isn't complaining without
then drop this as you correctly handle the error that would indicate
it hasn't been written.

> +	int ret;
> +
> +	if (!device_property_present(dev, "spi-device-addr"))
> +		return 0;
> +
> +	ret = device_property_read_u32(dev, "spi-device-addr", &addr);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to read spi-device-addr\n");
> +
> +	if (addr > ADMV1355_SPI_CHIP_ADDR_MAX)
> +		return dev_err_probe(dev, -EINVAL,
> +				     "spi-device-addr %u out of range [0, %u]\n",
> +				     addr, ADMV1355_SPI_CHIP_ADDR_MAX);
> +
> +	st->chip_addr = addr;
> +
> +	return 0;
> +}

> +
> +static int admv1355_probe(struct spi_device *spi)
> +{

> +	if (clk) {
> +		/* The LO input rates do not fit in an unsigned long */
> +		if (!IS_ENABLED(CONFIG_64BIT))
> +			return dev_err_probe(dev, -EOPNOTSUPP,
> +					     "LO input clock not supported on 32-bit platforms\n");
> +
> +		rate = clk_get_rate(clk);
> +		if (!admv1355_lo_rate_valid(rate))
> +			return dev_err_probe(dev, -EINVAL,
> +					     "LO input rate %lu Hz out of range\n",
> +					     rate);
> +
> +		st->lo_clk = devm_kzalloc(dev, sizeof(*st->lo_clk), GFP_KERNEL);

devm_kzalloc_obj()

> +		if (!st->lo_clk)
> +			return -ENOMEM;
> +
> +		st->lo_clk->st = st;
> +		st->lo_clk->clk = clk;
> +		st->lo_rate = rate;
> +	}
> +
> +	/* Release reset, then wait for the digital logic to settle (t3) */
> +	gpiod_set_value_cansleep(st->reset_gpio, 0);
> +	fsleep(1);
> +
> +	ret = admv1355_setup(st);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to set up device\n");
> +
> +	/* The RF circuits are enabled only after the initialization (t16) */
> +	gpiod_set_value_cansleep(st->enable_gpio, 1);
> +
> +	if (st->lo_clk) {
> +		ret = devm_work_autocancel(dev, &st->lo_clk->work,
> +					   admv1355_lo_clk_work);
> +		if (ret)
> +			return ret;
> +
> +		st->lo_clk->nb.notifier_call = admv1355_lo_clk_notifier;
> +		ret = devm_clk_notifier_register(dev, clk, &st->lo_clk->nb);
> +		if (ret)
> +			return dev_err_probe(dev, ret,
> +					     "failed to register clock notifier\n");
> +
> +		/* Follow a rate change from before the notifier registration */
> +		admv1355_lo_clk_work(&st->lo_clk->work);
> +	}
> +
> +	indio_dev->name = "admv1355";
> +	indio_dev->info = &admv1355_info;
> +	indio_dev->channels = admv1355_channels;
> +	/* The baseband input bypasses the IF signal chain */
> +	if (st->input_mode == ADMV1355_INPUT_BASEBAND)
> +		indio_dev->num_channels = ADMV1355_CHAN_IF_COMPLEX;
> +	else
> +		indio_dev->num_channels = ARRAY_SIZE(admv1355_channels);
> +
> +	return devm_iio_device_register(dev, indio_dev);
> +}
 

