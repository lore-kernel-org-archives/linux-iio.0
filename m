Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117523;
	b=qbo4W7u0iC+5G0DaU0i4e2xhmLRvgCHNroMf0DUz+brkDRiL3v1lrQLD9xZHS/ASYIvL
	 ZY6IIbybsCRHS4QjCifMJ+IoRrZs1KP+a/DV/IdoVKkQkSoi4wWFaCBo4RYogzhvyFUp5
	 0HUfVZS/yz73IBs9bEJ/I6VJvMDcRxRAtKmBRmuVQC6AtUoD8ItMdWCGZU6JKmNTS4TtL
	 naZEQfzAgAB4m0b+SPq/ktPpFZBxQ7WM0WDPRZviMw0ZnWV9qpU+GlW59EwjS2F8PfePE
	 f2Nrtc5J9YPte7HGvC0AzPyMxfWsF6VrhCc+nGU33GsERAMs8oc+RdYCx8lTh5F6rdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117523;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CfTYHPjmqUymRx/UUFMuAC3UGGJCd1s+G6Um/TarsMo=;
	b=mTeIkLefDWPVSGd9iXfl92b+5rIdnANT/I0WZj8O3N7CjIp2uB4fN55sW+NzxhDGeLA5
	 bIsV9sv9sHthL8OAHKtzY/AKUE1YCBm89wGZsmoWBAGO9hyKiBIH1NVyDGxi+EU5y8U7/
	 /Nr3jrwGnyhLHURuuzwMLXESj0gc8h/ieWuch3GRL9/DfMmLbT/5+Sq/1skjWCBSUBFve
	 esQPfbcvgGgFKF9uXI5yWT+sF9JEveshFo9QYDKTyX+bQlU+KJyE5vrwkpys3BgPiZXnM
	 Op08HV1eeorJMW+kfzFjpYuQvbmpdpkY23/3BhRws3kzmNEvInUujbjFDenNaWjstfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b43zhV+H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0842F606A331;
	Sat, 12 Dec 2026 23:18:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b43zhV+H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C55D01F0156D;
	Sat, 12 Dec 2026 23:18:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797117522;
	bh=CfTYHPjmqUymRx/UUFMuAC3UGGJCd1s+G6Um/TarsMo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=b43zhV+HTXTQhg0z+ZhecRLhoeoYl0joyObJPYVTZwfSSZYGVNn4Czal4B1I1BdHg
	 meCzuIHfNzhCXph9sWaX49deRs4Cfvhwc9xWVdtzIlM7zwo6xPE3f085g+PX0HSpZc
	 0cFbYe+x3yaj9/CZI4H38oEJvj8PWZKaO9nDGeS37XwBjvEaOReESON1MVzsJaExxw
	 OGJqh58jF0GeytHCTI3ebKvvAp1PWOlBwYGbcNfZd6H01aaHSuTLU0I0SgF998RgH/
	 sx8q19x4jPcqTzG68r+uvFShfD7YyFBZ6pmqV0reCbzONLFdjvu65UturNWPpw2xvN
	 ZOG/SH4xtyqyg==
Date: Sat, 12 Dec 2026 23:18:38 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Cc: 3514767322@qq.com, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, Guenter Roeck <linux@roeck-us.net>, Aurelien
 Jarno <aurelien@aurel32.net>, Maxwell Doose <maxwell@maxwelld.cc>, Joshua
 Crofts <crofts@kernel.org>
Subject: Re: [PATCH v3 2/3] iio: adc: add NXP PCF8591 driver
Message-ID: <20261212231838.3f1ef716@jic23-hlaptop>
In-Reply-To: <20261212-iio-pcf8591-v1-v3-2-ea1c1e66044b@qq.com>
References: <20261212-iio-pcf8591-v1-v3-0-ea1c1e66044b@qq.com>
	<20261212-iio-pcf8591-v1-v3-2-ea1c1e66044b@qq.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Sat, 12 Dec 2026 23:24:44 +0800
Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org> wrote:

> From: Miao Tianzhong <3514767322@qq.com>
> 
> The PCF8591 is currently supported by the hwmon driver, although it is
> an A/D converter with a single D/A output. Add an IIO driver for it, so
> that the support can move to the IIO subsystem.
> 
> The driver is based on the old hwmon driver, which is referenced in the
> file header together with its copyright.
> 
> The driver exposes all input configurations as channels: the four
> single-ended inputs and the differential pairs AIN0-AIN1, AIN0-AIN3,
> AIN1-AIN3 and AIN2-AIN3. The analog output is exposed as an output
> voltage channel; its powerdown state is available as an attribute.
> 
> The reference voltage is taken from vref-supply; if it is not available
> (for example when the device is instantiated from sysfs), only raw
> values are exposed. The optional vdd-supply is enabled when present.
> 
> The module is named pcf8591-adc so that it does not conflict with the
> existing hwmon module, which is marked as deprecated in a following
> patch.
> 
> Signed-off-by: Miao Tianzhong <3514767322@qq.com>

Just a couple of small additional things inline.

Thanks,

Jonathan



> diff --git a/drivers/iio/adc/pcf8591-adc.c b/drivers/iio/adc/pcf8591-adc.c
> new file mode 100644
> index 000000000000..2317e7fea985
> --- /dev/null
> +++ b/drivers/iio/adc/pcf8591-adc.c
> @@ -0,0 +1,358 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/*
> + * NXP PCF8591 8-bit A/D and D/A converter IIO driver
> + *
> + * Based on drivers/hwmon/pcf8591.c:
> + * Copyright (C) 2001-2004 Aurelien Jarno <aurelien@aurel32.net>
> + *
> + * Datasheet: https://www.nxp.com/docs/en/data-sheet/PCF8591.pdf
> + */
> +
> +#include <linux/array_size.h>
> +#include <linux/bitfield.h>
> +#include <linux/bitops.h>
> +#include <linux/cleanup.h>
> +#include <linux/dev_printk.h>
> +#include <linux/err.h>
> +#include <linux/i2c.h>
> +#include <linux/kstrtox.h>
> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/regulator/consumer.h>
> +#include <linux/sysfs.h>
> +#include <linux/types.h>
> +#include <linux/units.h>
> +
> +#include <linux/iio/iio.h>



> +
> +static int pcf8591_probe(struct i2c_client *client)
> +{
> +	struct device *dev = &client->dev;
> +	struct iio_dev *indio_dev;
> +	struct pcf8591_state *st;
> +	int ret;
> +
> +	if (!i2c_check_functionality(client->adapter,
> +				     I2C_FUNC_SMBUS_BYTE |
> +				     I2C_FUNC_SMBUS_BYTE_DATA))
> +		return -EOPNOTSUPP;
> +
> +	indio_dev = devm_iio_device_alloc(dev, sizeof(*st));
> +	if (!indio_dev)
> +		return -ENOMEM;
> +
> +	st = iio_priv(indio_dev);
> +	st->client = client;
> +
> +	ret = devm_mutex_init(dev, &st->lock);
> +	if (ret)
> +		return ret;
> +
> +	ret = devm_regulator_get_enable_optional(dev, "vdd");

vdd isn't optional. Device tends not to run well without power.

That's not to say the driver won't work with fallback stub regulators
if it is missing in DT.  I think the potential nagging message if that
happens is fine for this.

> +	if (ret < 0 && ret != -ENODEV)
> +		return dev_err_probe(dev, ret, "failed to enable vdd supply\n");
> +
> +	ret = devm_regulator_get_enable_read_voltage(dev, "vref");
> +	if (ret < 0 && ret != -ENODEV)
> +		return dev_err_probe(dev, ret, "failed to get vref voltage\n");
> +
> +	if (ret >= 0) {

Is this papering over historical lack of the vref-supply?
If so we need a comment so let people know that. I don't want this sort
of handling cut and paste into drivers where there isn't that history.

> +		st->vref_mv = ret / (MICRO / MILLI);
> +		if (!st->vref_mv)
> +			return dev_err_probe(dev, -EINVAL, "invalid vref voltage\n");
> +		indio_dev->channels = pcf8591_channels_with_scale;
> +		indio_dev->num_channels = ARRAY_SIZE(pcf8591_channels_with_scale);
> +	} else {
> +		indio_dev->channels = pcf8591_channels;
> +		indio_dev->num_channels = ARRAY_SIZE(pcf8591_channels);
> +	}
> +
> +	indio_dev->name = "pcf8591";
> +	indio_dev->modes = INDIO_DIRECT_MODE;
> +	indio_dev->info = &pcf8591_info;
> +
> +	/*
> +	 * Enable the analog output with an initial value of 0 and select
> +	 * single-ended channel 0.
> +	 */
> +	st->control = PCF8591_CONTROL_AOEF | PCF8591_MUX(PCF8591_AIP_4_SINGLE, 0);
> +	st->aout = 0;
> +
> +	ret = i2c_smbus_write_byte_data(client, st->control, st->aout);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to initialize chip\n");
> +
> +	return devm_iio_device_register(dev, indio_dev);
> +}

> 

