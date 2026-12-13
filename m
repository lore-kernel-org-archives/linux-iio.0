Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190203;
	b=gn/qHko4jFwq6KyE190DlGv7dBnq6XWQEiln+Nu5xQ8ojcQL86DuaRajOP5y2bahuJ0M
	 mT92UAtEEw8SHxBGUuaXCB2Yq+kcBkLTqkzWSIX3+5Ke/eYxoMdDXgX31V68qxpccDRWF
	 F4wXFGyp7fpzix3M/LHvFqvDNNvhf3n2mQKxmspS6NeHN6XAB3r2esITB7W/E7INiihUB
	 W8A0SI0kJC+tG0XvfZRU6gWKlbHTpiaSCn6VhhtATz48uYqs0AmGe3fXPytsngjZ+xoNv
	 NIBv2b+GuOrzfIMTaW2SPYWRX+U7Q1HwW+Y5dbfoeF2a8+xvj9Hnk5J/Hiic3BHr5Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190203;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OdGm5RhyTq4NCCIBqAzh0sWXFsPiA2B6hO7D2lKY7V8=;
	b=p+0DBYVzzy7d+/LQzjp7TfDaB+yscnfpNOHvRGydPzYk4qzVEZ3T27/ZvDUdTfr+SyyT
	 7c64s1msLQ+DZJR37uvWiu9yRuc6r6pt4rFJBaJrqHaDcIxMp4yT+up9egehuTNVkeOcK
	 ENE62+KgPsP6tAzzQgXSFysHj+IlmjLzzGAtIdQMI7o/Me0iCQQM/5keWGEENzuNJczkx
	 aRse5CikbWvrOvNJVg/lQ8DR4b62JRTS+/SGxZCI48dMEklRdJmmAVmRmmmXmke7uy7yH
	 MDRZp4t6I3eoYgE8TL2A89IgOGM7IweN/+vjkG+ucWnOfrtaF41tyS9ksPaqeMBSWpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fduUn8I6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4EEC606A31D;
	Sun, 13 Dec 2026 19:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fduUn8I6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08F211F00936;
	Sun, 13 Dec 2026 19:30:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797190203;
	bh=OdGm5RhyTq4NCCIBqAzh0sWXFsPiA2B6hO7D2lKY7V8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=fduUn8I6qaoJNL4si+AnrSgXOYDcNcX4NAKUX3f+Jg5bgvHM6FgMSTOmaB9ffUKfu
	 VOsVrrHnd0WclHRVXv4gcutcQw/WH8pwOlob3owIfGJNVO0e6mItuDLjEVpwr6c9o6
	 fz6KD5LSSVZwzUa+E/IIDxW+SXbKbramhZniWvJCfE1QyUr0f05fjrkRACfPAbFHx9
	 Qowp82T1ZEf5/H1yJbcZum8vX5cddgFc16wbahhaBmrBFPIHawE+YOC3SHPbns4frA
	 A24YKKIC2fMuAbz9CpLU7dy6hCbTC9BxWp3Eu/1I9RjXXpDxKpGxc0DhIvNaI7Gv/l
	 4xG3S796Me7kQ==
Date: Sun, 13 Dec 2026 19:29:55 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, "Ana-Maria Cusco"
 <ana-maria.cusco@analog.com>, Conor Dooley <conor.dooley@microchip.com>,
 <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux@analog.com>, <devicetree@vger.kernel.org>, Janani Sunil
 <jananisunil.dev@gmail.com>
Subject: Re: [PATCH v2 18/18] iio: adc: ad4170-4: Add support for AD4171-8,
 AD4190-8 and AD4195-8
Message-ID: <20261213192955.10fe7432@jic23-hlaptop>
In-Reply-To: <20261210-ad419x-release-v2-18-f51041539ebe@analog.com>
References: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
	<20261210-ad419x-release-v2-18-f51041539ebe@analog.com>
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

On Thu, 10 Dec 2026 16:52:30 +0100
Janani Sunil <janani.sunil@analog.com> wrote:

> The AD4171-8, AD4190-8, and AD4195-8 are eight differential input members
> of the AD4170 family. They expose analog inputs AIN0 to AIN15 plus a
> dedicated AINCOM pin. The AD4190-8 and AD4195-8 have no integrated DAC and
> share the AD4190-4 sinc5 FS range and clock divider, while the AD4171-8
> keeps the AD4170-4 feature set, so its maximum output data rate is
> 500 kSPS.
> 
> Move the remaining per-device difference, the analog pin count, into
> chip_info so input validation adapts at runtime. That also lifts the
> adi,vbias-pins count limit to the nine analog input pins the four input
> devices actually have.

Whilst it is fairly small, I generally prefer to see noop refactor
patch first that adds the flexibility + sets all existing devices to
whatever was the only supported value before.  Then a second patch
just adding the new device support.  The reformatting of the Kconfig
could be split as well though that's a much more minor thing.

One minor comment on why that particularly helps inline.

> 
> AINCOM (input number 16) can be the positive or negative input of a
> channel on these parts. Accept it during channel input validation, and
> track its use separately from pins_fn[], which only tracks the regular
> analog input pins, so that AINCOM follows the same rules as those pins
> when shared between channel inputs and excitation current outputs.
> 
> CURRENT_SOURCEn I_OUT_PIN accepts the same set of inputs, so excitation
> pin validation follows the analog pin count as well and accepts AINCOM
> where it exists.
> 
> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
> ---
>  drivers/iio/adc/Kconfig    | 10 ++++--
>  drivers/iio/adc/ad4170-4.c | 90 ++++++++++++++++++++++++++++++++++++++--------
>  2 files changed, 84 insertions(+), 16 deletions(-)
> 
> diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
> index 82e2eb652e16..8721a5383d14 100644
> --- a/drivers/iio/adc/Kconfig
> +++ b/drivers/iio/adc/Kconfig
> @@ -149,8 +149,14 @@ config AD4170_4
>  	depends on COMMON_CLK
>  	depends on GPIOLIB
>  	help
> -	  Say yes here to build support for Analog Devices AD4170-4 SPI analog
> -	  to digital converters (ADC).
> +	  This driver supports the following Analog Devices SPI ADCs.
> +
> +	    - AD4170-4
> +	    - AD4171-8
> +	    - AD4190-4
> +	    - AD4190-8
> +	    - AD4195-4
> +	    - AD4195-8
>  
>  	  To compile this driver as a module, choose M here: the module will be
>  	  called ad4170-4.
> diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
> index aea4e74b9e53..96e4aff8d9b5 100644
> --- a/drivers/iio/adc/ad4170-4.c
> +++ b/drivers/iio/adc/ad4170-4.c
> @@ -139,6 +139,7 @@
>  
>  /* AD4170_CHAN_MAP_REG constants */
>  #define AD4170_CHAN_MAP_AIN(x)			(x)
> +#define AD4170_CHAN_MAP_AINCOM			16
>  #define AD4170_CHAN_MAP_TEMP_SENSOR		17
>  #define AD4170_CHAN_MAP_AVDD_AVSS_P		18
>  #define AD4170_CHAN_MAP_AVDD_AVSS_N		18
> @@ -184,11 +185,10 @@
>  
>  /* Device properties and auxiliary constants */
>  
> -#define AD4170_NUM_ANALOG_PINS				9
>  #define AD4170_NUM_GPIO_PINS				4
>  #define AD4170_MAX_ADC_CHANNELS				16
>  #define AD4170_MAX_IIO_CHANNELS				(AD4170_MAX_ADC_CHANNELS + 1)
> -#define AD4170_MAX_ANALOG_PINS				8
> +#define AD4170_MAX_ANALOG_PINS				16
>  #define AD4170_MAX_SETUPS				8
>  #define AD4170_INVALID_SETUP				9
>  #define AD4170_SPI_INST_PHASE_LEN			2
> @@ -363,8 +363,10 @@ struct ad4170_chip_info {
>  	const char *name;
>  	const unsigned int *sinc5_filt_fs_tbl;
>  	unsigned int sinc5_filt_fs_tbl_size;
> +	unsigned int num_analog_pins;
>  	unsigned int clock_div;
>  	unsigned int num_current_src;
> +	bool has_aincom;
>  	bool has_gpio_ac_excitation;
>  };
>  
> @@ -372,15 +374,28 @@ static const struct ad4170_chip_info ad4170_chip_info = {
>  	.name = "ad4170-4",
>  	.sinc5_filt_fs_tbl = ad4170_sinc5_filt_fs_tbl,
>  	.sinc5_filt_fs_tbl_size = ARRAY_SIZE(ad4170_sinc5_filt_fs_tbl),
> +	.num_analog_pins = 9,
>  	.clock_div = 1,
>  	.num_current_src = 4,
>  	.has_gpio_ac_excitation = true,
>  };
>  
> +static const struct ad4170_chip_info ad4171_8_chip_info = {
> +	.name = "ad4171-8",
> +	.sinc5_filt_fs_tbl = ad4170_sinc5_filt_fs_tbl,
> +	.sinc5_filt_fs_tbl_size = ARRAY_SIZE(ad4170_sinc5_filt_fs_tbl),
> +	.num_analog_pins = 16,
> +	.clock_div = 1,
> +	.num_current_src = 4,
> +	.has_aincom = true,
> +	.has_gpio_ac_excitation = true,
> +};
> +
>  static const struct ad4170_chip_info ad4190_chip_info = {
>  	.name = "ad4190-4",
>  	.sinc5_filt_fs_tbl = ad4190_sinc5_filt_fs_tbl,
>  	.sinc5_filt_fs_tbl_size = ARRAY_SIZE(ad4190_sinc5_filt_fs_tbl),
> +	.num_analog_pins = 9,
>  	.clock_div = 2,
>  	.num_current_src = 2,
>  };
> @@ -389,8 +404,29 @@ static const struct ad4170_chip_info ad4195_chip_info = {
>  	.name = "ad4195-4",
>  	.sinc5_filt_fs_tbl = ad4190_sinc5_filt_fs_tbl,
>  	.sinc5_filt_fs_tbl_size = ARRAY_SIZE(ad4190_sinc5_filt_fs_tbl),
> +	.num_analog_pins = 9,
> +	.clock_div = 2,
> +	.num_current_src = 2,
> +};
> +
> +static const struct ad4170_chip_info ad4190_8_chip_info = {
> +	.name = "ad4190-8",
> +	.sinc5_filt_fs_tbl = ad4190_sinc5_filt_fs_tbl,
> +	.sinc5_filt_fs_tbl_size = ARRAY_SIZE(ad4190_sinc5_filt_fs_tbl),
> +	.num_analog_pins = 16,
> +	.clock_div = 2,
> +	.num_current_src = 2,
> +	.has_aincom = true,
> +};
> +
> +static const struct ad4170_chip_info ad4195_8_chip_info = {
> +	.name = "ad4195-8",
> +	.sinc5_filt_fs_tbl = ad4190_sinc5_filt_fs_tbl,
> +	.sinc5_filt_fs_tbl_size = ARRAY_SIZE(ad4190_sinc5_filt_fs_tbl),
> +	.num_analog_pins = 16,
>  	.clock_div = 2,
>  	.num_current_src = 2,

One reason for splitting the noop part and new stuff is avoiding
confusing diff like this!

> +	.has_aincom = true,
>  };
>  
>  /*
> @@ -458,7 +494,8 @@ struct ad4170_state {
>  	struct iio_trigger *trig;
>  	struct clk_hw int_clk_hw;
>  	unsigned int clock_ctrl;
> -	unsigned int pins_fn[AD4170_NUM_ANALOG_PINS];
> +	unsigned int pins_fn[AD4170_MAX_ANALOG_PINS];
> +	unsigned int aincom_fn;
>  	int gpio_fn[AD4170_NUM_GPIO_PINS];
>  	unsigned int cur_src_pins[AD4170_NUM_CURRENT_SRC];
>  	struct gpio_chip gpiochip;

> 

