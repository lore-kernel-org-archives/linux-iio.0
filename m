Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798736777;
	b=kfW0zj60CZBygv9hLlpPSv5QNfR+K5U7Vg1YcaO3FMPxuYchKWuzIHv8+YP6NnHIVFQ/
	 OpdEGx9n3NEEc9UVSOaYh1GaGhLLzwr0UT55lollY//r6a8Tay+XcesNq2C1tjB/xBHmO
	 2nmzGFh69zl6FMOD1drTfJ5xaulJlZye2KtcFzLSX32AtTjtFSkbcYQ+MCNwSn23uwScw
	 BhZSc2Q5Nhx0J7IetJ1hMt2v3iUFItuJf5YzJbOQJmEO48OCrC12T/flTEPq5fqrilfJB
	 5BYc4hoHcQ9W0MYUcN7Sw+heOqY7A9KY+3+OKzHIEOLyPgltqd2ntGQuOuPfAKmBLxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736777;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JKq2++2+Hl773Be2iZg9W0258RZzEpCITObPI9j24f4=;
	b=3HjotDMCSpDfiSXTYsCSBEd3EW0VbJZqa3yX4jPNKCH5gESjOcNTS09jxtveiqAPrx5M
	 h97CLc8apYMDYTNAqLMLF3FBX2TcHD+aFo+JtgJ2TrTpPI41GmOGFfj8y0mZdNkFAlf5j
	 wex1hdNA34fQF8JvjFL4MEGYC45BtxccHrbKCjG9inXF97Prex/Q8Dbra4FmJdqlb/9AI
	 J20h6gBRU8waDQzqXJ7Mo92MwVypPvEI18qzRb+Ktg+qQlSVut50eCXZDHc6S97Kmtpwl
	 jivRvgyA3A9363FLcvEj3ff/cjO6u35CwhifVJCbZFtqs6CdmLRSHoemGW3i/B3hmZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kIG78xGn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20277606A31F;
	Thu, 31 Dec 2026 17:06:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kIG78xGn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E2861F000C4;
	Thu, 31 Dec 2026 17:06:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798736777;
	bh=JKq2++2+Hl773Be2iZg9W0258RZzEpCITObPI9j24f4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=kIG78xGnje7moTOTJmhRVzgOXtoakOoxDWRHRz1hTZNhfW6iyBH4YZzfp9IfKUHeY
	 46vTRTH4eoCxcDoqunciywe2ZPV7HRETzz5wWu8/4uyYyASiGnwI5tJe+hloungbnF
	 pGEkcIP+rRVKApLPtK+uJtogLl8gyZfQlWiFxHDAVOpGEKiVHF3dnnk7DGt03PtHAB
	 NFOExUz6c7wafOHzAd8LdBh02KIJo4ChGg2/Py1St9k0QAcDgRNMV08iYgxJXD8biu
	 N1zv//bST5PG9hKsNrQ4YRpOIwKY3Iqe9AtjsZZjrvHMkDFegXZ9K8+Gk/Eh0w06Ij
	 PSt+Kz5vtpJow==
Date: Thu, 31 Dec 2026 17:06:09 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 05/12] iio: accel: bmi088: support INT1/INT2 interrupt
 pins
Message-ID: <20261231170609.4dd0c037@jic23-hlaptop>
In-Reply-To: <20261230082334.1664618-6-jerrysteve1101@gmail.com>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
	<20261230082334.1664618-6-jerrysteve1101@gmail.com>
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

On Wed, 30 Dec 2026 16:23:26 +0800
Jun Yan <jerrysteve1101@gmail.com> wrote:

> The BMI088 accelerometer can route its data-ready interrupt to either
> INT1 or INT2, and boards wire different pins.  Always configuring INT1
> means a board using INT2 gets no data-ready interrupts.
> 
> Select the wired pin through interrupt-names, defaulting to INT1, and
> map the data-ready interrupt to the selected pin.
> 
> Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
A few minor things inline.

thanks,
Jonathan

> ---
>  drivers/iio/accel/bmi088-accel-core.c | 70 ++++++++++++++++++++++++---
>  1 file changed, 63 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/iio/accel/bmi088-accel-core.c b/drivers/iio/accel/bmi088-accel-core.c
> index ea4c4acc5eed..e428c0b52f1b 100644
> --- a/drivers/iio/accel/bmi088-accel-core.c
> +++ b/drivers/iio/accel/bmi088-accel-core.c
> @@ -20,6 +20,7 @@
>  #include <linux/module.h>
>  #include <linux/pm.h>
>  #include <linux/pm_runtime.h>
> +#include <linux/property.h>
>  #include <linux/regmap.h>
>  #include <linux/slab.h>
>  #include <linux/unaligned.h>
> @@ -40,6 +41,7 @@
>  
>  #define BMI088_ACCEL_REG_INT_MAP_DATA			0x58
>  #define BMI088_ACCEL_INT_MAP_DATA_BIT_INT1_DRDY		BIT(2)
> +#define BMI088_ACCEL_INT_MAP_DATA_BIT_INT2_DRDY		BIT(6)
>  #define BMI088_ACCEL_INT_MAP_DATA_BIT_INT2_FWM		BIT(5)
>  
>  #define BMI088_ACCEL_REG_INT1_IO_CONF			0x53
> @@ -88,6 +90,16 @@ enum bmi088_accel_axis {
>  	AXIS_Z,
>  };
>  
> +enum bmi088_accel_int_pin {
> +	BMI088_ACCEL_PIN_INT1,
> +	BMI088_ACCEL_PIN_INT2,
> +};
> +
> +static const char * const bmi088_accel_int_pin_names[] = {
> +	[BMI088_ACCEL_PIN_INT1] = "INT1",
> +	[BMI088_ACCEL_PIN_INT2] = "INT2",
> +};
> +
>  static const int bmi088_sample_freqs[] = {
>  	12, 500000,
>  	25, 0,
> @@ -135,6 +147,7 @@ struct bmi088_accel_data {
>  		aligned_s64 timestamp;
>  	} scan;
>  	struct iio_trigger *dready_trig;
> +	enum bmi088_accel_int_pin irq_pin;
>  	bool dready_trigger_on;
>  };
>  
> @@ -513,22 +526,61 @@ static const unsigned long bmi088_accel_scan_masks[] = {
>  static int bmi088_accel_set_new_data_irq(struct bmi088_accel_data *data,
>  					 bool status)
>  {
> +	unsigned int mask;
> +
> +	/* Map the data ready interrupt to the selected INT1/INT2 pin */
> +	mask = (data->irq_pin == BMI088_ACCEL_PIN_INT1) ?
> +		BMI088_ACCEL_INT_MAP_DATA_BIT_INT1_DRDY :
> +		BMI088_ACCEL_INT_MAP_DATA_BIT_INT2_DRDY;
> +
>  	return regmap_update_bits(data->regmap, BMI088_ACCEL_REG_INT_MAP_DATA,
> -				  BMI088_ACCEL_INT_MAP_DATA_BIT_INT1_DRDY,
> -				  status ?
> -				  BMI088_ACCEL_INT_MAP_DATA_BIT_INT1_DRDY : 0);
> +				  mask, status ? mask : 0);
Now the function does have some shared code so makes sense in earlier patch
as well.  Use regmap_assign_bits() though to simplify it a bit.

> +}
> +
> +static int bmi088_accel_get_irq(struct device *dev, int irq,
> +				enum bmi088_accel_int_pin *pin)
> +{
> +	int pin_irq;
> +
> +	*pin = BMI088_ACCEL_PIN_INT1;
> +
> +	/*
> +	 * Prefer INT1, then INT2.  Without interrupt-names, keep the bus
> +	 * IRQ and default to INT1.
> +	 */
> +	pin_irq = fwnode_irq_get_byname(dev_fwnode(dev), "INT1");
> +	if (pin_irq == -EPROBE_DEFER)
> +		return pin_irq;
> +	if (pin_irq > 0)
> +		return pin_irq;
> +
> +	pin_irq = fwnode_irq_get_byname(dev_fwnode(dev), "INT2");
> +	if (pin_irq == -EPROBE_DEFER)
> +		return pin_irq;
> +	if (pin_irq > 0) {
> +		*pin = BMI088_ACCEL_PIN_INT2;
> +		return pin_irq;
> +	}
> +
> +	return irq;

Add a comment about this fallback. It rather looks like you are ignoring
errors by accident, but I think it is intentional.

>  }
>  
>  static int bmi088_accel_config_irq(struct bmi088_accel_data *data)
>  {
> -	unsigned int mask;
> +	struct device *dev = regmap_get_device(data->regmap);
> +	unsigned int reg, mask;
> +
> +	dev_dbg(dev, "using interrupt pin %s\n",
> +		bmi088_accel_int_pin_names[data->irq_pin]);
>  
> -	/* Enable the INT1 output driver, active high push-pull */
> +	reg = (data->irq_pin == BMI088_ACCEL_PIN_INT1) ?
> +		BMI088_ACCEL_REG_INT1_IO_CONF : BMI088_ACCEL_REG_INT2_IO_CONF;
> +
> +	/* Enable the interrupt output driver, active high push-pull */
>  	mask = BMI088_ACCEL_INT1_IO_CONF_BIT_ENABLE_OUT |
>  	       BMI088_ACCEL_INT1_IO_CONF_BIT_LVL;
>  
> -	return regmap_update_bits(data->regmap, BMI088_ACCEL_REG_INT1_IO_CONF,
> -				  mask, mask);
> +	return regmap_update_bits(data->regmap, reg, mask, mask);

regmap_set_bits()

>  }

