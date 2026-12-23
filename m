Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048608;
	b=Vl1vltqShFC64nFOs5JGsKwKbzPlVlqvZAtFK3lamYR2+Y2GHy3fob5AmPVEtPXDWwRU
	 hqeO6DxTVjncy/n1QsoC4bBs1j5CLdgI0rhautbnvHS1akijFTk0+jqYcpPGEwyufoIui
	 9GnAOWJRs0hco7LRibboL2nphwDJy8fncGQ509GMMRV9CATHwV+vJv0hOae2HpiRNyaHK
	 gmKMeHcBt0lHt6pkcaIK4OGoCC4Q/RYS7dC8nB1BiGYkB3aDG+Qvv+IRYxHWBB5n9fvfo
	 sPxLxsnaGNVeZUaQ/T4QKS0whcBfFdfFcZa8YlDGGYpMkfknpQezWufJuztInAnnH4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048608;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=n3sCtpSfJBIFPvKtLmT/Jj9+WRhtslL92GhaU+noYhU=;
	b=BMuHN4Ar4R9YMoKcdh2KpUvX8TGj+G+7pbVxzBd4epj7eDgAAkn314KTqrKEsR98nqbT
	 excDUh+l9Jgzidv27Yp+NicsR3PXjMANau2mT0D04fSa2OObpO+ODmX4aC5Hfvn8zjgcz
	 KvZQy86pGUw77iCZ2YbLG3bQvYw8/tG+l0CS8rpbtWB87J7Vml1R47RG1RtQvsXIHZGQ1
	 T+CfjLjUzq8Sl5SsMxNGx/lL7um7/ug0PN9EHdkTbWTW9uPypZNwuVZ9GPk9ALAYE7Mdw
	 MuCoXdw7SvwCeO2EtbdVXU01o5g+iM5eLCou0ALN3FoAkev598Nu9auPa+kW1ao1dNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YXVBYIA4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B507606A31A;
	Wed, 23 Dec 2026 17:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YXVBYIA4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B07A1F000DB;
	Wed, 23 Dec 2026 17:56:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798048608;
	bh=n3sCtpSfJBIFPvKtLmT/Jj9+WRhtslL92GhaU+noYhU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=YXVBYIA4IrHJPMBk8xWlXAo+AnaU3n0gpJMjo4Jq5kmaqA5iQX1mFXT7FCVCEcn+0
	 lueShxnbOQrhJhTKPopqwwapRnxqs2svGsgt41CmoAqbYAgeytVmk+tdJGvI83fEP6
	 fE+D1rwkLpin5veHPaf6o/xBY6x0HZDF1sGhznzUBnJ3e4r6tzIWR9V3mscA2lS2vj
	 n7PFcuqqkgQpUjwnkk3/68Ubqp+AF+u3ktQ2CW3Wb5dqHV/Xhijv2Fw2QF12lj0xKh
	 lHkrIBE+9UKXICickj8/gq37IuWgo811R8JjuGDjFwcIj0MQYq1PXENpcOZCUv9gTT
	 q8zIjbV6fQemg==
Date: Wed, 23 Dec 2026 17:56:37 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Marcelo Schmitt <marcelo.schmitt@analog.com>
Cc: <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux@analog.com>,
 <Michael.Hennerich@analog.com>, <nuno.sa@analog.com>,
 <eblanc@baylibre.com>, <dlechner@baylibre.com>, <andy@kernel.org>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <olivier.moysan@foss.st.com>, <marcelo.schmitt1@gmail.com>
Subject: Re: [PATCH v3 5/5] iio: adc: Add support for ADA4355 and similar
 ADCs
Message-ID: <20261223175637.1bb23667@jic23-hlaptop>
In-Reply-To: <1dea198b957440a86489e1848600dd419bf87d74.1797961545.git.marcelo.schmitt@analog.com>
References: <cover.1797961545.git.marcelo.schmitt@analog.com>
	<1dea198b957440a86489e1848600dd419bf87d74.1797961545.git.marcelo.schmitt@analog.com>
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

On Tue, 22 Dec 2026 15:01:09 -0300
Marcelo Schmitt <marcelo.schmitt@analog.com> wrote:

> The ADA4355 and AD4356 are 14-bit, 125 MSPS, analog-to-digital converters
> with integrated analog front-end. These chips can be embedded in different
> applications and mainly operate as programmable transimpedance, current to
> bits receiver micro modules. Device configuration is made over SPI while
> conversion data is streamed over a serial LVDS interface handled by an IIO
> backend.
> 
> Add an IIO device driver for ADA4355 and similar designs, providing device
> configuration, debugfs register access and buffered captures through the
> IIO backend framework.
> 
> Signed-off-by: Marcelo Schmitt <marcelo.schmitt@analog.com>
Our old friend sashiko found various things I missed such as the naming
being out of sync for gpios here and in the dt binding.
https://sashiko.dev/#/patchset/cover.1797961545.git.marcelo.schmitt%40analog.com


A few other things inline from me.

> diff --git a/drivers/iio/adc/ada4355.c b/drivers/iio/adc/ada4355.c
> new file mode 100644
> index 000000000000..c4462f57ca26
> --- /dev/null
> +++ b/drivers/iio/adc/ada4355.c
> @@ -0,0 +1,823 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +/*
> + * Analog Devices ADA4355 device driver
> + *
> + * Copyright (C) 2026 Analog Devices, Inc.
> + * Author: Marcelo Schmitt <marcelo.schmitt@analog.com>
> + *
> + * Expanded and improved version made on top of preliminary code from:
> + *	Antoniu Miclaus <antoniu.miclaus@analog.com>
> + *	Pop Ioan Daniel <pop.ioan-daniel@analog.com>
> + */
> +
> +#include <linux/bitfield.h>
> +#include <linux/bitmap.h>
> +#include <linux/bitops.h>
> +#include <linux/cleanup.h>
> +#include <linux/clk.h>
> +#include <linux/debugfs.h>

Needed?  I only spot the IIO callback that doesn't need this header.
Check all these includes one more time to make sure they are in use.

> +#include <linux/delay.h>
> +#include <linux/device.h>

Do we need device.h?  Generally there are more specific headers that are
a better choice but I haven't checked carefully enough to be sure here.

> +#include <linux/err.h>
> +#include <linux/gpio/consumer.h>
> +#include <linux/minmax.h>
> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/property.h>
> +#include <linux/regmap.h>
> +#include <linux/regulator/consumer.h>
> +#include <linux/seq_file.h>
> +#include <linux/slab.h>
> +#include <linux/spi/spi.h>
> +#include <linux/units.h>
> +
> +#include <linux/iio/backend.h>
> +#include <linux/iio/iio.h>
> +
> +#define ADA4355_CHIP_CONFIG_REG			0x00
> +#define ADA4355_CHIP_ID_REG			0x01
> +#define ADA4355_CHIP_ID				0x8B
> +
> +#define ADA4355_DEVICE_INDEX_REG		0x05
> +#define ADA4355_TRANSFER_REG			0xFF
> +#define ADA4355_TRANSFER_OVERRIDE		BIT(0)
I'm a big fan of indenting _REG and the fields differently to make the
difference stand out a little. E.g.

#define ADA4355_TRANSFER_REG			0xFF
#define   ADA4355_TRANSFER_OVERRIDE		BIT(0)

But this one is up to you if you strongly prefer to not do that for some
reason.


> +
> +#define ADA4355_USER_PATT1_LSB_REG		0x19
> +#define ADA4355_USER_PATT1_MSB_REG		0x1A
> +#define ADA4355_USER_PATT2_LSB_REG		0x1B
> +#define ADA4355_USER_PATT2_MSB_REG		0x1C

These are treated as a 32 bit value for the pattern later. I'd treat
it as a pair of 16bit to match the register definitions.

> +#define ADA4355_USER_PATT_LSB_MASK		GENMASK(7, 0)
> +#define ADA4355_USER_PATT_MSB_MASK		GENMASK(15, 8)

That sounds like an endian conversion being hand coded. Better to just
do the endian conversions.


> +#define ADA4355_SERIAL_OUT_DATA_CNTRL_REG	0x21
> +#define ADA4355_SERIAL_OUT_LANE_MODE_MASK	GENMASK(6, 4)
> +#define ADA4355_DDR_ONE_LANE_WORDWISE		0x4
> +#define ADA4355_DDR_TWO_LANE_BITWISE		0x2
> +
> +#define ADA4355_SERIAL_CHANNEL_STATUS_REG	0x22
> +#define ADA4355_RESOLUTION_SAMPLE_RATE_REG	0x100
> +#define ADA4355_125_RATE			0x06

> +
> +static int ada4355_calibrate_prepare(struct ada4355_state *st)
> +{
> +	unsigned int reg_vals[ADA4355_USER_PATT2_MSB_REG - ADA4355_USER_PATT1_LSB_REG];
> +	struct iio_backend_data_fmt data = {
> +		.enable = false,
> +	};
> +	int ret;
> +
> +	/*
> +	 * The channel spec already accounts for the 14-bit sample being left
> +	 * aligned in a 16-bit word, so the backend format conversion stays off
> +	 * both during and after the calibration.
> +	 */
> +	ret = iio_backend_data_format_set(st->back, 0, &data);
> +	if (ret)
> +		return ret;
> +
> +	ret = ada4355_testmode_set(st, ADA4355_TEST_MODE_USER);
> +	if (ret)
> +		return ret;
> +
> +	reg_vals[0] = FIELD_GET(ADA4355_USER_PATT_LSB_MASK, ADA4355_CALIB_PATTERN);
> +	reg_vals[1] = FIELD_GET(ADA4355_USER_PATT_MSB_MASK, ADA4355_CALIB_PATTERN);
> +	reg_vals[2] = FIELD_GET(ADA4355_USER_PATT_LSB_MASK, ADA4355_CALIB_PATTERN);
> +	reg_vals[3] = FIELD_GET(ADA4355_USER_PATT_MSB_MASK, ADA4355_CALIB_PATTERN);


For SPI we are still assuming (I think) that regmap might require dma
safe buffers and the reg_vals here isn't DMA safe.  In practice regmap might
always copy them but we shouldn't assume it does as maybe that will change in future.

These seem to be a pair of endian conversions of 16bit values.  Use that rather
than FIELD_GET() with 8 bit masks.  Sure endian conversion is a bit odd for
a pattern, but then the registers are called MSB and LSb so I think it makes sense anyway.


> +
> +	ret = regmap_bulk_write(st->regmap, ADA4355_USER_PATT1_LSB_REG, reg_vals,
> +				ARRAY_SIZE(reg_vals));
> +	if (ret)
> +		return ret;
> +
> +	return iio_backend_chan_enable(st->back, 0);
> +}


> +static int ada4355_setup(struct ada4355_state *st,
> +			 struct ada4355_chip_info const *chip_info)
> +{
> +	struct device *dev = &st->spi->dev;
> +	struct gpio_desc *gpio_vld_en;
> +	struct gpio_desc *gpio_lfp;
> +	unsigned int id;
> +	int ret;
> +
> +	gpio_vld_en = devm_gpiod_get(dev, "adi,vld-en", GPIOD_OUT_LOW);
> +	if (IS_ERR(gpio_vld_en))
> +		return dev_err_probe(dev, PTR_ERR(gpio_vld_en),
> +				     "Failed to find adi,vld-en-gpios\n");
> +
> +	if (gpio_vld_en) {
> +		gpiod_set_value_cansleep(gpio_vld_en, 1);
> +		fsleep(1000);
> +	}
> +
> +	gpio_lfp = devm_gpiod_get(dev, "adi,lfp", GPIOD_OUT_LOW);

Seems to be fsel now... (sashiko actually caught this, not me! :)

> +	if (IS_ERR(gpio_lfp))
> +		return dev_err_probe(dev, PTR_ERR(gpio_lfp),
> +				     "Failed to find adi,lfp-gpios\n");

> +
> +static int ada4355_interface_setup(struct ada4355_state *st)
> +{
> +	int ret;
> +
> +	ret = iio_backend_num_lanes_set(st->back, ADA4355_MAX_DATA_LANES);
> +	if (ret)
> +		return ret;
> +
> +	return iio_backend_interface_data_align(st->back,
> +						ADA4355_SYNC_TIMEOUT_US);

Things are getting more relaxed about line lengths in IIO over time and
this sort of thing where it goes a bit over is now fine one line.

> +}

