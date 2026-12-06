Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796587069;
	b=Bn5pGmwcixNGEDQxrXXdRT8Iy8bf46wL/cxQknCD1cd9qQ1N0lP3zWZay7Y+kHihZnpC
	 OMvQ5h7AA9eD5u3vSpzw7eTo/MPi9CnkfG4FRQISBIq+0UnpqWqs6ZeIKiqBhYzxp32Gs
	 z45EuWP9j4N94S8wIE/XGA62buOC2RGxpQgaY+bH7L0Ec4WvGuTJlS5q+XIktkIkJj381
	 qrvrAajwvCfKxAKilaET1GWMm37pvPjSzcB9z5BjbuF9eI25K5ifWwtGw38kRlXncdn53
	 hLTVcJU8klApOaRXOveuSsyo5Q6s6GLx+cNupeOb0HcBDQOsYUDLfcCLy9GMOyAw6Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796587069;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vzwX5NoHh3aTHveKEEotrmkLtqBfMCiHZSXtl4w04W0=;
	b=OHQir+RSIoRIFdMuRKSifw8sEH93edquCKrFSgWnXOKEH9X0zBUeLYuIkcYj1ipVLOk2
	 9sUmy6zec6MpsRb2g7JgiWhlKELy3CEDEwHPqzpPnIGrdsykyL0ofbMNzOkVVPwFm3L4Z
	 Jl67fxpBljOvdqiU/I5QzWIUPKS8XOJiSAfIwe0A99cHellPowCrPxwnEUIgWyt/THSSB
	 Sn92Srx33HnDLSQTsnu7Q3wGEcjkAQj58nhEicVuEapLOdI/wgAWC+39MI/Ahc4kOoEI9
	 ohSH981KVA/KCjvVXi0Tql8z9yC5KcbTa6nCUy6ek48LzrQriVQ7PDTgzXb2TReYBRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gC38aZ+/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 041C8606A31F;
	Sun,  6 Dec 2026 19:57:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gC38aZ+/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DC6F1F0093B;
	Sun,  6 Dec 2026 19:57:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796587068;
	bh=vzwX5NoHh3aTHveKEEotrmkLtqBfMCiHZSXtl4w04W0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=gC38aZ+/oMcVYyJ0kEgZWBxGMGVm9c+QUtMdPkVAsScVVTzyLjZu3B0jg92+4Hdg0
	 LBSaQxbk45IqqSKubC7oL1a0UWVvzh2tNyJyyLhYTKASKtG/i9xnB/Xg07bMFNxmRP
	 Pn9LErmqvS5z1Rfsem7NGrUJz9U99L/HFRoEbOoevNsPvCyubfXS0NcSiZzdyykW5g
	 +J9H9gmsYHjHALDLSKyuVuTODrmeK+zUi8TN/33AV1R/19EfYufvVMMOqjprBmK+Te
	 OaLAr1ye7CHACWfq7RSnyA24deiOTRpTOUJYoWKgZ8m7XdXMVKu4O6EHrDZUsL6Rok
	 HMLrVHbxJGClg==
Date: Sun, 6 Dec 2026 19:57:40 +0000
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
Subject: Re: [PATCH 06/18] iio: adc: ad4170-4: Fix voltage bias programming
Message-ID: <20261206195740.15b82b79@jic23-hlaptop>
In-Reply-To: <20261203-ad419x-release-v1-6-18578ab50524@analog.com>
References: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
	<20261203-ad419x-release-v1-6-18578ab50524@analog.com>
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

On Thu, 3 Dec 2026 16:19:46 +0100
Janani Sunil <janani.sunil@analog.com> wrote:

> The adi,vbias-pins are recorded in pins_fn[] when parsing the firmware,
> but V_BIAS is only written while setting up a thermocouple with
> excitation properties. The bias is therefore never applied for other
> channels, each thermocouple write replaces the whole register so a

Does the bias make sense for non thermocouple channels?
That information would provide the 'why' to support this patch.

> later channel clears the bias of an earlier one, and a write failure is
> logged and then discarded.
> 
> Program V_BIAS once with all the listed pins after parsing them, and
> fail probe if the write fails.
> 
> Fixes: 6098df897d13 ("iio: adc: ad4170-4: Add support for weigh scale, thermocouple, and RTD sens")
> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
> ---
>  drivers/iio/adc/ad4170-4.c | 18 +++++++-----------
>  1 file changed, 7 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/iio/adc/ad4170-4.c b/drivers/iio/adc/ad4170-4.c
> index 9bad480e69d7..f353b630834e 100644
> --- a/drivers/iio/adc/ad4170-4.c
> +++ b/drivers/iio/adc/ad4170-4.c
> @@ -2114,7 +2114,7 @@ static int ad4170_parse_external_sensor(struct ad4170_state *st,
>  					struct iio_chan_spec *chan,
>  					unsigned int s_type)
>  {
> -	unsigned int num_exc_pins, reg_val;
> +	unsigned int num_exc_pins;
>  	struct device *dev = &st->spi->dev;
>  	u32 pins[2], exc_pins[4], exc_curs[4];
>  	bool ac_excited;
> @@ -2144,15 +2144,6 @@ static int ad4170_parse_external_sensor(struct ad4170_state *st,
>  
>  	ac_excited = fwnode_property_read_bool(child, "adi,excitation-ac");
>  
> -	if (s_type == AD4170_THERMOCOUPLE_SENSOR) {
> -		if (chan->channel2 < AD4170_NUM_ANALOG_PINS &&
> -		    st->pins_fn[chan->channel2] & AD4170_PIN_VBIAS) {
> -			reg_val = BIT(chan->channel2);
> -			ret = regmap_write(st->regmap, AD4170_V_BIAS_REG, reg_val);
> -			if (ret)
> -				dev_err_probe(dev, ret, "Failed to set vbias\n");
> -		}
> -	}
>  	if (s_type == AD4170_WEIGH_SCALE_SENSOR)
>  		ret = ad4170_setup_bridge(st, child, setup, exc_pins, exc_curs,
>  					  num_exc_pins, ac_excited);
> @@ -2521,7 +2512,7 @@ static int ad4170_parse_firmware(struct iio_dev *indio_dev)
>  	unsigned int vbias_pins[AD4170_MAX_ANALOG_PINS];
>  	struct ad4170_state *st = iio_priv(indio_dev);
>  	struct device *dev = &st->spi->dev;
> -	unsigned int num_vbias_pins;
> +	unsigned int num_vbias_pins, vbias_mask = 0;
>  	int reg_data, ret;
>  	u32 int_pin_sel;
>  	unsigned int i;
> @@ -2577,7 +2568,12 @@ static int ad4170_parse_firmware(struct iio_dev *indio_dev)
>  						     vbias_pins[i]);
>  
>  			st->pins_fn[vbias_pins[i]] |= AD4170_PIN_VBIAS;
> +			vbias_mask |= BIT(vbias_pins[i]);
>  		}
> +
> +		ret = regmap_write(st->regmap, AD4170_V_BIAS_REG, vbias_mask);
> +		if (ret)
> +			return dev_err_probe(dev, ret, "Failed to set vbias\n");
>  	}
>  
>  	ret = ad4170_parse_channels(indio_dev);
> 

