Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586977;
	b=2xv+c0tIDeZKAlL3DHIXTJwrd0jQo0wtHi5s5ft53RQvD/6WvL8tOK7BFmcL2qSukoTs
	 vHIiDAhC58ckVKriSmsxzTz+bwLctjwD7pSMDD33cFtZNx1IlqHHkRAY5u+vAJPF8FLvN
	 k57EGsWn6oGwHxvWdlaqk9e5/GQFsylja/Rt5SQeaupw9yJtzcaBYuuWxK2d15dU9/PRE
	 AzonwK2rSFBoLrDCo7lOXyrA0qy19bE+1G20ZUJ3nNPfOR2h+9JbsraCyEx751eAOo6p/
	 nuvFnuuh7qwVfzrYCBL0XkIn3sX8+f7z2hlUFAQ6Wyu9CJRazNJEBTi6QgGcR/Wmw8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586977;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MPjPxgFbgloEqdFalFSyJYqWnJSU1iM+3qnCdjrZ0RY=;
	b=TcRmTdEzA02iR92N4U1e7zjEWvGZOU0eTsvg1TeG7joyUR4MPSQo0Zq9qMIzmBNrxPSk
	 oWwlqSJuOSdBVMAbPbvG29P/FMehTgDhUU0UBCuU6HZYRpF1RPaHQsixEOwL4/3pn4LOB
	 Vq/5fbi1IonjnEFDLlSA2KpBXl66JTARyt+rfFI2NSLxqNuAU5KLsRjt1VgV+1hib6HSx
	 9imATnzuzEm6JvtrXtJkKj5K01Q4zqPqjZYhxMunXrSk9BLaDlkYhvteDau+Hhol79WnF
	 SX3hRc+24EbAjXMrY6zIbYJu/HmjoFxx9zIF5qRAhBgxUsD6NzP54bI+d4igw7AnLkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YNXq/vqO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A221606A31F;
	Sun,  6 Dec 2026 19:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YNXq/vqO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07AE81F0092B;
	Sun,  6 Dec 2026 19:56:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796586977;
	bh=MPjPxgFbgloEqdFalFSyJYqWnJSU1iM+3qnCdjrZ0RY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=YNXq/vqOiwKHW7ZtyuD3HYT0KjRHDepBvZMNl3ArZikdMcccPvB9fly31+Su/xUUR
	 Q+pvRwrbGTz9YxCSvL8JbESSd/Nc73lHdjMOhOFdQXiKfHo2Y6cpLHWC7vJfQfqWa1
	 9sgsJ834m8FwrXUa6ccZ0MtRoRtiQzjaRkgzXfawgOq69q07vwNXMqDp6Hm2c4iGVb
	 mNbkCM/yBlub+JCEnPmi2m1rl7ktxZbTYyo1AP5pgla+vsEOLmmr1tx5fU8McGb2Xf
	 0ZV79tTbqe5hQ84/q1VOaIsfzTWWqZGDhbtXSFV/5Q6yjGb2avCqUslfIW2P3bkldi
	 4psH26Yt+PH6g==
Date: Sun, 6 Dec 2026 19:56:09 +0000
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
Subject: Re: [PATCH 05/18] iio: adc: ad4170-4: Fix out-of-bounds accesses to
 pins_fn[]
Message-ID: <20261206195609.125562a3@jic23-hlaptop>
In-Reply-To: <20261203-ad419x-release-v1-5-18578ab50524@analog.com>
References: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
	<20261203-ad419x-release-v1-5-18578ab50524@analog.com>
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

On Thu, 3 Dec 2026 16:19:45 +0100
Janani Sunil <janani.sunil@analog.com> wrote:

> pins_fn[] has one entry per analog input pin, but it is indexed with
> unchecked devicetree values. Special inputs such as AVSS and REFOUT are
> encoded as 17 to 29, so the VBIAS tests in ad4170_get_ain_voltage_uv()
> and ad4170_parse_external_sensor() read past the end of the array
> whenever a channel uses one.

I'm  a little unclear on this.  Are those special values things that are
allowed by the dt-binding?  If this is protecting against values
we never expect to see then make that clear. It may affect decisions on 
whether people backport this or not. It is also a bit borderline for those
cases whether we consider it a fix or hardening against bad firmware.


Thanks,

Jonathan

> 
> Bound the two VBIAS tests and reject out-of-range adi,vbias-pins.
> 
> Fixes: 6098df897d13 ("iio: adc: ad4170-4: Add support for weigh scale, thermocouple, and RTD sens")
> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
> ---
>  drivers/iio/adc/ad4170-4.c | 14 +++++++++++---
>  1 file changed, 11 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
> index a04ab03f3938..9bad480e69d7 100644
> --- a/drivers/iio/adc/ad4170-4.c
> +++ b/drivers/iio/adc/ad4170-4.c
> @@ -984,7 +984,8 @@ static int ad4170_get_ain_voltage_uv(struct ad4170_state *st, int ain_n,
>  	 * So, we do AVDD - AVSS to compute the DC voltage generated by the bias
>  	 * voltage generator.
>  	 */
> -	if (st->pins_fn[ain_n] & AD4170_PIN_VBIAS) {
> +	if (ain_n < AD4170_NUM_ANALOG_PINS &&
> +	    st->pins_fn[ain_n] & AD4170_PIN_VBIAS) {
>  		int v_diff = st->vrefs_uv[AD4170_AVDD_SUP] - st->vrefs_uv[AD4170_AVSS_SUP];
>  		*ain_voltage = v_diff / 2;
>  		return 0;
> @@ -2144,7 +2145,8 @@ static int ad4170_parse_external_sensor(struct ad4170_state *st,
>  	ac_excited = fwnode_property_read_bool(child, "adi,excitation-ac");
>  
>  	if (s_type == AD4170_THERMOCOUPLE_SENSOR) {
> -		if (st->pins_fn[chan->channel2] & AD4170_PIN_VBIAS) {
> +		if (chan->channel2 < AD4170_NUM_ANALOG_PINS &&
> +		    st->pins_fn[chan->channel2] & AD4170_PIN_VBIAS) {
>  			reg_val = BIT(chan->channel2);
>  			ret = regmap_write(st->regmap, AD4170_V_BIAS_REG, reg_val);
>  			if (ret)
> @@ -2568,8 +2570,14 @@ static int ad4170_parse_firmware(struct iio_dev *indio_dev)
>  			return dev_err_probe(dev, ret,
>  					     "Failed to read vbias pins\n");
>  
> -		for (i = 0; i < num_vbias_pins; i++)
> +		for (i = 0; i < num_vbias_pins; i++) {
> +			if (vbias_pins[i] >= AD4170_NUM_ANALOG_PINS)
> +				return dev_err_probe(dev, -EINVAL,
> +						     "Invalid vbias pin %u\n",
> +						     vbias_pins[i]);
> +
>  			st->pins_fn[vbias_pins[i]] |= AD4170_PIN_VBIAS;
> +		}
>  	}
>  
>  	ret = ad4170_parse_channels(indio_dev);
> 

