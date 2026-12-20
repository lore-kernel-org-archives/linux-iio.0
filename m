Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797792529;
	b=dUGiA0xmPlxJQSt9WU2ZwtH2Nf9aGDR8a3aQ4y0L4ERgh/gnw9P+4CSVus8x70GbEL5g
	 dhgH7O1D+yqid8UNgfFLwtuzwn9VD6wQB4+19N/8JczbVRjW9oic2Ww4YefKrLr8+Ai4J
	 SegpqmMY5rPatdqZ5ccJkyHp5LXIloHQ0alPF4TcWFuwpiAzijHFUZv7pcfC20cESemJW
	 CsEQ5vtlbGGkg+gH8WTYnPTNn0dH/WQT6vELnyEkDi0A5GjIWGH+dEHp0u/dc630bdFso
	 sp91cPx4MiMqdyXLcifQvefnVILcna6IzRpu35MNwKczH7UsSWkOW0CLFidpZwwiZKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797792529;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kaXosutrTDeadohwuYPtNpC8VPKX497LCKYJtY96yoo=;
	b=2HABujJxcSeGtAI7RD8AWenR5nnvUEpWR1S8fCcHb2HzPKJyWllDou+RbhUG7duRTogM
	 UeVfYFP+jI93F3GEld1g9bnO8hmdJndAMfXxlXyW56uFXT0udxJibGCOuiMsCn0TSadwW
	 OQaNERHS8s3KCJ9eQWobkYqpIqE6Bb8Szscfa2kLA7dV4mXZ9m7JNFbv04LZJe+qp0LG3
	 LVYbfKpNjmpKK4/4r24psjjyHFOvNhIDOyMTNOWWL71Ta5HwVHV8GX4lmUM+HCofX2byJ
	 gdlWUr3KuJvLVVitn5bCkmwyQVV9RTQvVd32iEt2sOpkG2MMYNFWENRdiaCESOSQcGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SabiR7sY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AFD9606A690;
	Sun, 20 Dec 2026 18:48:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SabiR7sY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7477C1F000DA;
	Sun, 20 Dec 2026 18:48:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797792528;
	bh=kaXosutrTDeadohwuYPtNpC8VPKX497LCKYJtY96yoo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=SabiR7sYBTdVmjrWdvv0TltK21lEyqzgc+LxehObB9G060TTHnDmoOv1RySJFIdhI
	 R67wA/CCbq9+G81wu0OjbQMPuK4Abqe8Rb3RUr2MOYr/JKg9Y16pQXBCRf20jwXaob
	 rc2weZQXr/uRS1QDmw/2GGzwHvNzX60Hl6SuPtGvRv8LBz5JfsqXsVXME51XFYE0o3
	 E3iN3OpFpj6EAxzqyA8fD/FWvCOlh4b/gwQ4EHbX6MmsLJildzWCsmgZx8iE2M4XlV
	 sX2ggNRZkNZ+mVMB9ShNbzyZJZeeRVH9zSeeIMmXYLmOOheNHH0VWX2Ezbk6zkexG4
	 FZ+uk9edgo7cw==
Date: Sun, 20 Dec 2026 18:48:36 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: =?UTF-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: Lee Jones <lee@kernel.org>, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Peter Griffin
 <peter.griffin@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, Alim
 Akhtar <alim.akhtar@samsung.com>, Joshua Crofts <crofts@kernel.org>, Juan
 Yescas <jyescas@google.com>, Vincent Guittot <vincent.guittot@linaro.org>,
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org,
 mfd@lists.linux.dev, linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 07/18] iio: adc: s2mpg10-meter: add external shunt
 channels
Message-ID: <20261220184836.15c0c386@jic23-hlaptop>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-7-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
	<20261217-s2mpg1x-odpm-v2-7-662d53412758@linaro.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Thu, 17 Dec 2026 22:34:08 +0000
Andr=C3=A9 Draszik <andre.draszik@linaro.org> wrote:

> Add support for the three external shunt-sensed rails described in
> devicetree via channel@[1-3] and shunt-resistor-micro-ohms, exposing
> their power, current and VSEN_P bus voltage channels.
>=20
> The datasheet gives a 5.4 V / 4095 bus-voltage LSB and a maximum shunt
> voltage of at least 30 mV, without printing the shunt or power LSB. Use
> a 32.5 mV / 4095 shunt LSB (matching the downstream driver and fuel
> gauge load-step measurements on Pixel 6/6 Pro) and the measured 3-bit
> right shift between I*V and the 21-bit power register.
>=20
> Whenever an external rail is measured, enable all three EXT_CH_EN bits:
> with only a single bit set, external load steps read 12-13 % lower and
> idle readings shift upward on Pixel 6/6 Pro.
>=20
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
A few minor comments from me.

Jonathan

> ---
>  drivers/iio/adc/s2mpg10-meter.c | 178 ++++++++++++++++++++++++++++++++++=
++----
>  1 file changed, 160 insertions(+), 18 deletions(-)
>=20
> diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-me=
ter.c
> index 43454ad430ed..3bdb4bc1ee60 100644
> --- a/drivers/iio/adc/s2mpg10-meter.c
> +++ b/drivers/iio/adc/s2mpg10-meter.c
> @@ -18,8 +18,10 @@
>  #include <linux/device-id/of.h>
>  #include <linux/errno.h>
>  #include <linux/lockdep.h>
> +#include <linux/math.h>
>  #include <linux/math64.h>
>  #include <linux/mfd/samsung/s2mpg10.h>
> +#include <linux/minmax.h>
>  #include <linux/module.h>
>  #include <linux/mutex.h>
>  #include <linux/platform_device.h>
> @@ -27,6 +29,7 @@
>  #include <linux/regmap.h>
>  #include <linux/string.h>
>  #include <linux/sysfs.h>
> +#include <linux/time64.h>

What got added in here that needs that header?  I probably missed something.

>  #include <linux/types.h>
>  #include <linux/unaligned.h>
>  #include <linux/units.h>

> @@ -239,17 +297,35 @@ static int s2mpg10_meter_start(struct s2mpg10_meter=
 *st,
>  	if (ret)
>  		goto err_stop;
> =20
> -	/* Never write CTRL1 whole: preserve NTC_SAMP_RATE bits */
> +	/* Never write CTRL1/CTRL2 whole: preserve NTC_SAMP_RATE / trigger bits=
 */

Not sure the Never write bit is useful vs just stating what is preserved.

> +	ret =3D regmap_update_bits(st->regmap, S2MPG10_METER_CTRL2,
> +				 S2MPG10_METER_CTRL2_EXT_CH_EN |
> +				 S2MPG10_METER_CTRL2_EXT_SAMP_RATE,
> +				 FIELD_PREP(S2MPG10_METER_CTRL2_EXT_CH_EN,
> +					    ext_en) |
> +				 FIELD_PREP(S2MPG10_METER_CTRL2_EXT_SAMP_RATE,
> +					    S2MPG10_METER_EXT_RATE_DEFAULT));
> +	if (ret)
> +		goto err_stop;
> +
>  	ctrl1 =3D FIELD_PREP(S2MPG10_METER_CTRL1_INT_SAMP_RATE,
>  			   S2MPG10_METER_INT_RATE_DEFAULT) |
>  		S2MPG10_METER_CTRL1_METER_EN;
> +	if (ext_en)
> +		ctrl1 |=3D S2MPG10_METER_CTRL1_EXT_METER_EN;
> +
>  	ret =3D regmap_update_bits(st->regmap, S2MPG10_METER_CTRL1,
>  				 S2MPG10_METER_CTRL1_INT_SAMP_RATE |
> +				 S2MPG10_METER_CTRL1_EXT_METER_EN |
>  				 S2MPG10_METER_CTRL1_METER_EN, ctrl1);
>  	if (ret)
>  		goto err_stop;
> =20
> -	fsleep(S2MPG10_METER_INT_SETTLE_DEFAULT_US);
> +	settle_us =3D S2MPG10_METER_INT_SETTLE_DEFAULT_US;
> +	if (ext_en)
> +		settle_us =3D max(settle_us, S2MPG10_METER_EXT_SETTLE_DEFAULT_US);
> +
> +	fsleep(settle_us);
>  	return 0;

>  static int s2mpg10_meter_parse_dt(struct s2mpg10_meter *st)
>  {
> +	struct s2mpg10_meter_rail ext[S2MPG10_METER_NUM_EXT] =3D { };
>  	struct device *dev =3D st->dev;
>  	u64 seen_int =3D 0;
> =20
>  	st->rails =3D devm_kzalloc_objs(dev, *st->rails,
> -				      ARRAY_SIZE(s2mpg10_meter_inputs));
> +				      ARRAY_SIZE(s2mpg10_meter_inputs) +
> +				      S2MPG10_METER_NUM_EXT);
>  	if (!st->rails)
>  		return -ENOMEM;
> =20
> @@ -440,25 +550,44 @@ static int s2mpg10_meter_parse_dt(struct s2mpg10_me=
ter *st)
> =20
>  	device_for_each_child_node_scoped(dev, child) {
>  		struct s2mpg10_meter_rail *r;
> -		int idx, ret;
>  		u32 reg;
> +		int ret;
> =20
>  		ret =3D fwnode_property_read_u32(child, "reg", &reg);
>  		if (ret)
>  			return dev_err_probe(dev, ret,
>  					     "failed to read channel reg\n");
> =20
> -		idx =3D s2mpg10_meter_find_input_idx(reg);
> -		if (idx < 0)
> -			return dev_err_probe(dev, -EINVAL,
> -					     "invalid input %#x\n", reg);
> +		if (reg >=3D S2MPG10_METER_EXT1 &&
> +		    reg <=3D S2MPG10_METER_EXT3) {

Maybe a switch with ranges will end up clearer for these?  If not feel free
to go a little longer where it helps readability.  80 chars is no longer
a hard limit though it is a general good thing to aim for.

See if you can reorganize in general to avoid the indent change below.
Switch might get you there, or a match covering that else.


> +			unsigned int idx =3D reg - S2MPG10_METER_EXT1;
> +
> +			r =3D &ext[idx];
> +			if (r->muxsel)
> +				return dev_err_probe(dev, -EINVAL,
> +						     "duplicate channel %#x\n",
> +						     reg);
> +
> +			ret =3D s2mpg10_meter_init_ext_rail(st, child, r, reg);
> +			if (ret)
> +				return ret;
> +		} else {
> +			int idx =3D s2mpg10_meter_find_input_idx(reg);
> +
> +			if (idx < 0)
> +				return dev_err_probe(dev, -EINVAL,
> +						     "invalid input %#x\n",
> +						     reg);
> +
> +			if (seen_int & BIT_ULL(idx))
> +				return dev_err_probe(dev, -EINVAL,
> +						     "duplicate channel %#x\n",
> +						     reg);
> +			seen_int |=3D BIT_ULL(idx);
> =20
> -		if (seen_int & BIT_ULL(idx))
> -			return dev_err_probe(dev, -EINVAL,
> -					     "duplicate channel %#x\n", reg);
> -		seen_int |=3D BIT_ULL(idx);
> +			r =3D &st->rails[idx];
> +		}
> =20
> -		r =3D &st->rails[idx];
>  		if (fwnode_property_present(child, "label")) {
>  			ret =3D fwnode_property_read_string(child, "label",
>  							  &r->label);
