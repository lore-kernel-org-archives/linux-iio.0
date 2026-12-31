Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798726688;
	b=urZFtFVjvsxVX+2EcXeiDHCRETpdi7hmsBmV3hdOeXK8ZjB8bAUnbonJ6E3pmEZDzh1p
	 b/j5GqPjyQl07UiiICGyiAHGf5yKtdiYroI/bPu2DXvbGf0W97olUSTRGWZwREu7Bz5Ww
	 2RjgHo/biiAzr2M8StRjF2gfqZ3g33Dw+10rTH3MkwQsAfYUV7jD+fYp+Ia75tc7D7WyX
	 zOiaIaPt5tGeRcTzvYke92r2A+EnhSoOX7c19MqEsCVaOxnCJvGqGKbqp4miuoo55jEei
	 Vwcuke7/biFcwD1ngi2pONVofvEFt7fdk7rJEcpj0xnKAPy7v4wv6atqlfrvr095fyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798726688;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JEehCZ023u7gwgq3DdlosKLip+JLEMtr6TCd6EfPWsE=;
	b=ZzG1svR+Ix4SjHG2OPqv4VIO4kE+cW+ObSpVSTSyc1T8KfOCrZnWKI0qPqh5RvkSeRUF
	 TRqvzH8U2p2Lnh8u8Axj2J97Ueydp10jN4QRSiQtmQjBuXhqXPK7xP3E16bdkbNqnuNYL
	 1ia8BSYpEI1BIna00fXqIxg+sGLTgS5WMtnf9XhHEj6aM8h9RwBJoU+da4UlZaa+QQAF+
	 iE3rRqpYvr6xXZr1tvzmZ6cXjlZPY+NwQlB/ebH/4mq52LhK+9CkGdPM3WoBn46rF14j/
	 2uNMZVGzrrulSZlWoV93ONTc24c93JlFycTNtLUKD6e5Tmz3FBZpFq6dk/KbUclBdWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nUEgaQdT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DCA6606A31F;
	Thu, 31 Dec 2026 14:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nUEgaQdT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 299A11F000DB;
	Thu, 31 Dec 2026 14:18:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798726687;
	bh=JEehCZ023u7gwgq3DdlosKLip+JLEMtr6TCd6EfPWsE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=nUEgaQdTQas0AioChZBIqc0XC8CL90MfAVGSlz0AvVmXpFR/3FE0LcplBNf+4XFh+
	 aav/GLujtGSYAS7MgieuLlxrnSdA1QxDChrbRdtVZlhvkTZC+rP5LW7ytIFY8dKf8B
	 krWnucK8KQpc506DQDBreKwGen+DIebulG4J8Zz29I/y+Ac3mqNZeZpBTefAU649KZ
	 JAsnjLC5d+rQTxZQBiQOrh9DbAhux6aLAauvuVHgeQqrCrRFi0hSVrbVjoCdI8k2OM
	 onlF95cFDuyvRJ2GqCc/iEJgneqbZh7lITefpzlqiHugr0pIand8qtI5ESexqNKZlf
	 JmzqMVLkiMFxw==
Date: Thu, 31 Dec 2026 14:17:59 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jakkapong Saksrisuwan <me@jakkapong.dev>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org
Subject: Re: [PATCH v2 2/2] iio: magnetometer: Add Bosch BMM350 driver
Message-ID: <20261231141759.7107423c@jic23-hlaptop>
In-Reply-To: <20261230095035.33492-3-me@jakkapong.dev>
References: <20261230095035.33492-1-me@jakkapong.dev>
	<20261230095035.33492-3-me@jakkapong.dev>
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

On Wed, 30 Dec 2026 16:50:35 +0700
Jakkapong Saksrisuwan <me@jakkapong.dev> wrote:

> Add a driver for the Bosch BMM350 three-axis magnetometer on I2C.
> 
> I2C reads of this chip return two dummy bytes before the data, so the
> registers are accessed through regmap with a small custom bus.
> 
> The factory calibration is read from the OTP at probe and applied with the
> same fixed-point arithmetic as the Bosch SensorAPI v1.10.0. Neither the OTP
> layout nor the arithmetic is in the datasheet, hence the dual
> GPL-2.0-only OR BSD-3-Clause license and the Bosch copyright.
> 
> This first version supports direct reads of the X, Y and Z axes at a fixed
> 100 Hz output data rate with two-sample averaging.
> 
> Datasheet: https://www.bosch-sensortec.com/media/boschsensortec/downloads/datasheets/bst-bmm350-ds001.pdf
> Signed-off-by: Jakkapong Saksrisuwan <me@jakkapong.dev>

Just one question.  Why did you choose not to provide a temperature channel?
That can be useful data for checking calibration code etc is working as expected.

Other than that, only thing I know of that is oustanding is the question sashiko
raised about a commit register for ODR and averaging parameters.

>  obj-$(CONFIG_HID_SENSOR_MAGNETOMETER_3D) += hid-sensor-magn-3d.o
> diff --git a/drivers/iio/magnetometer/bmm350.c b/drivers/iio/magnetometer/bmm350.c
> new file mode 100644
> index 0000000000000..89039362b602f
> --- /dev/null
> +++ b/drivers/iio/magnetometer/bmm350.c


> +/* Read one compensated X, Y, Z sample in nT. */
> +static int bmm350_read_xyz(struct bmm350_data *data, s32 values[3])
> +{
> +	static const s64 factor[3] = {
> +		BMM350_Q16_XY_X4, BMM350_Q16_XY_X4, BMM350_Q16_Z_X4,
> +	};
> +	const struct bmm350_comp *comp = &data->comp;
> +	u8 buf[BMM350_MAX_DATA_LEN];
> +	s64 axis[3], xyz[3], temp;
> +	s32 raw[4];
> +	int ret;
> +
> +	ret = regmap_bulk_read(data->regmap, BMM350_REG_MAG_X_XLSB, buf, sizeof(buf));
> +	if (ret)
> +		return ret;
> +
> +	/* Four signed 24-bit little-endian values: X, Y, Z and temperature. */

No temperature channel? If it is fairly easy to support nice to have that from
the start.  You are doing the compensation in driver so not vital but nice to
make it available anyway as can help with external calibrations and similar.



> +	for (unsigned int i = 0; i < 4; i++)
> +		raw[i] = sign_extend32(get_unaligned_le24(&buf[i * 3]), 23);
> +
> +	temp = bmm350_comp_temp(comp, raw[3]);
> +	for (unsigned int i = 0; i < 3; i++) {
> +		ret = bmm350_comp_axis(comp, i,
> +				       bmm350_raw_to_q16(raw[i], factor[i]),
> +				       temp, &axis[i]);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	ret = bmm350_comp_cross(comp, axis, xyz);
> +	if (ret)
> +		return ret;
> +
> +	return bmm350_to_nanotesla(xyz, values);
> +}


