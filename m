Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797191197;
	b=d+hZ5eaXxGhyPO+LZDnydVzs4TU9PIv0c2zEk2yLhpOubFx1ZadWk60nojErDNwMjjUs
	 poP7+iiO/Y6jCoLIgJOLiwiIaqliA89MzXxUbhFxNZ3MiBS69KME928n1i1I3qfBZgNQT
	 YtuBKa1315vhd0GdpOpZZ0/+lt1vfQE3lErrVbtKahlNg1GLyo/V5+LqkHfz9wFkVJZMe
	 iTsvXc41junP1Xq+868aVmEM5f28XisMOeWr+l2xVYev0HPSh+6tr78bmbW/3XUQkhTr2
	 Rh34ANPbMbNFOZJ21s4pMRJspOiIocg8L4+PTIRLw0dQyt2MlIITNBzlCmH/ZRyylsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797191197;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=efcSSxbJZFQigKvG9pia5FWfWmpXB473hTgJThiYcJk=;
	b=OljBPi+0MR4ryVoPtVCMkAWdk3SmKjX9HUKFsOgUYgr1BTlIMx0K+PEpU1DBSUlVvWf5
	 tGRWwEbytW9p0nFosh2FX37ohs0ZLUJMo7Z8lqqZaKnAMIKdIDnFv8WT0aheCWzarplCE
	 bdKBRGPQ6+jnUq0nA9J/qYn1/7TsKTrd7xzF8nhUTVULiz1vXyDRLrJkbyth/ScuP1d1S
	 HloqrA7AlQKqrMPBXpr9Aj79uLNqbR8/gDjYIrtGd1dUQKt4E5Hl5kimKcrBnaZco04FY
	 CU3bWqXtuIa6mg1uh9S7Hq21dQggEpClVfGcMtaQHxa8eEhOcl2SqXE6Sohhqer2iBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhAcryrI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52FDE606A327;
	Sun, 13 Dec 2026 19:46:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhAcryrI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1AF81F01562;
	Sun, 13 Dec 2026 19:46:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797191197;
	bh=efcSSxbJZFQigKvG9pia5FWfWmpXB473hTgJThiYcJk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=mhAcryrIRR9L2K3Z6cA76N3qSxXmcUX4tc0GGFiOd4pxbDGZvubG6Xw7ZfUU7DxWl
	 1xE14JPvZghu3+Ch9EbtiW254Is9kLlziMA97M+Xk5iYjJyOuSi8WiQvlSxRU6gmg7
	 TUdcVyXJ483S6Hpxhcb887WNtYkBTkMPfSbNmWrmWrv7Y92kJzi7QFNySs461fkJIK
	 RO6gFfuLmnK0yx4HD+SIgJchuHdO5fRQBbBgYrUslot4tx/nmVCWJZmTdGq3xZUomz
	 ioyYijmeJJXDaGPsDgfgxw81pfRpTIqat12R3/qi2VbOYQMWcKxZTfJAndVRmpbJAj
	 KWQjKtNnObn8A==
Date: Sun, 13 Dec 2026 19:46:32 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Ariana Lazar <ariana.lazar@microchip.com>
Cc: Guenter Roeck <linux@roeck-us.net>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 <linux-iio@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-hwmon@vger.kernel.org>, Neil
 Armstrong <neil.armstrong@linaro.org>, Marius Cristea
 <marius.cristea@microchip.com>
Subject: Re: [PATCH v6 4/4] iio: adc: add support for PAC1711
Message-ID: <20261213194632.50c06b92@jic23-hlaptop>
In-Reply-To: <20261210-pac1711-v6-4-2be708c1376d@microchip.com>
References: <20261210-pac1711-v6-0-2be708c1376d@microchip.com>
	<20261210-pac1711-v6-4-2be708c1376d@microchip.com>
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

On Thu, 10 Dec 2026 16:34:08 +0200
Ariana Lazar <ariana.lazar@microchip.com> wrote:

> This is the iio driver for Microchip PAC1711, PAC1721, PAC1811 and
> PAC1821 single-channel power monitors with accumulator. The PAC1711 and
> PAC1721 devices use 12-bit resolution for voltage and current measurements
> and 24 bits for power calculations, while PAC1811 and PAC1821 have 16-bit
> resolution and use 32 bits for power calculations. The 56-bit accumulator
> register accumulates power (energy) or current (Coulomb counter).
> 
> PAC1711 and PAC1811 measure up to 42V Full-Scale Range, respectively 9V for
> PAC1721 and PAC1821.
https://sashiko.dev/#/patchset/20261210-pac1711-v6-0-2be708c1376d%40microchip.com
Has quite a bit to say on this one.  I wasn't entirely convinced by some
of the points, but I didn't look into them in much detail.

Other than that I only spotted a few minor things to add to Andy's more
thorough review.

> diff --git a/drivers/iio/adc/pac1711.c b/drivers/iio/adc/pac1711.c
> new file mode 100644
> index 0000000000000000000000000000000000000000..162432724ff4af5c5e421dcee777f8005286281c
> --- /dev/null
> +++ b/drivers/iio/adc/pac1711.c

> +static int pac1711_read_regs(struct pac1711_chip_info *info)
> +{
> +	struct i2c_client *client = info->client;
> +	struct device *dev = &client->dev;
> +	u8 *offset_reg_data_p;
> +	int ret;
> +
> +	ret = i2c_smbus_read_word_swapped(client, PAC1711_CTRL_LAT_REG_ADDR);
> +	if (ret < 0) {
> +		dev_err(dev, "cannot read latched control register\n");
> +		return ret;
> +	}
> +
> +	info->chip_reg_data.ctrl_lat_reg = ret;
> +
> +	ret = i2c_smbus_read_i2c_block_data(client, PAC1711_ACC_COUNT_REG_ADDR,
> +					    PAC1711_MEAS_REG_SNAPSHOT_LEN,
> +					    info->chip_reg_data.meas_regs);
> +	if (ret < 0)
> +		return ret;
> +
> +	if (ret != PAC1711_MEAS_REG_SNAPSHOT_LEN) {
> +		dev_err(dev, "cannot read measurement registers\n");
> +		return -EIO;
> +	}
> +
> +	offset_reg_data_p = &info->chip_reg_data.meas_regs[PAC1711_ACC_REG_LEN];
> +
> +	ret = pac1711_update_acc(info, offset_reg_data_p);
> +	if (ret < 0)
> +		return ret;
> +
> +	offset_reg_data_p += PAC1711_VACC_REG_LEN;
> +
> +	/* VBUS */

The variable names make these obvious. Are the comments useful?

> +	info->chip_reg_data.vbus = get_unaligned_be16(offset_reg_data_p);
> +
> +	if (info->vbus_mode != PAC1711_FULL_RANGE_UNIPOLAR)
> +		info->chip_reg_data.vbus = sign_extend32(info->chip_reg_data.vbus, 15);
> +
> +	offset_reg_data_p += PAC1711_VBUS_SENSE_REG_LEN;
> +
> +	/* VSENSE */
> +	info->chip_reg_data.vsense = get_unaligned_be16(offset_reg_data_p);
> +
> +	if (info->vsense_mode != PAC1711_FULL_RANGE_UNIPOLAR)
> +		info->chip_reg_data.vsense = sign_extend32(info->chip_reg_data.vsense, 15);
> +
> +	/* Skip VBUS_AVG and VSENSE_AVG registers */
This one seems much more useful than the others.
> +	offset_reg_data_p += PAC1711_VBUS_SENSE_REG_LEN * 3;
> +
> +	/* VPOWER */
> +	info->chip_reg_data.vpower = get_unaligned_be32(offset_reg_data_p);
> +
> +	if (info->vbus_mode != PAC1711_FULL_RANGE_UNIPOLAR ||
> +	    info->vsense_mode != PAC1711_FULL_RANGE_UNIPOLAR)
> +		info->chip_reg_data.vpower = sign_extend64(info->chip_reg_data.vpower, 31);
> +
> +	/* Register data retrieval timestamp */
> +	info->chip_reg_data.jiffies_tstamp = jiffies;
> +	info->snapshot_is_read = true;
> +
> +	return 0;
> +}

> +
> +static int pac1711_reg_snapshot(struct pac1711_chip_info *info, bool *refreshed)
> +{
> +	u32 sample_rate;
> +	int ret;
> +
> +	if (refreshed)
> +		*refreshed = false;

This seems more painful than just adding a throwaway variable at the
one call site that passes NULL.

> +
> +	if (!time_after(jiffies, info->chip_reg_data.jiffies_tstamp +
> +					msecs_to_jiffies(PAC1711_MIN_POLLING_TIME_MS)))
> +		return 0;
> +
> +	sample_rate = pac1711_samp_rate_map_tbl[info->sample_rate_idx];
> +	ret = pac1711_send_refresh(info, pac1711_compute_wait_time_us(sample_rate));
> +	if (ret < 0)
> +		return ret;
> +
> +	ret = pac1711_read_regs(info);
> +	if (ret < 0)
> +		return ret;
> +
> +	if (refreshed)
> +		*refreshed = true;
> +
> +	return 0;
> +}


> +static ssize_t pac1711_write_shunt_resistor(struct iio_dev *indio_dev, uintptr_t private,
> +					    const struct iio_chan_spec *ch, const char *buf,
> +					    size_t len)

I can't really remember why we concluded it made sense on any of
the previous drivers to allow shunt resistor to be written.
Why does it make sense here given it 'should' be a fixed property
of the board and coming from firmware?

> +{
> +	struct pac1711_chip_info *info = iio_priv(indio_dev);
> +	int ret, val, val_fract;
> +	u64 sh_val_uohm;
> +
> +	ret = iio_str_to_fixpoint(buf, MICRO / 10, &val, &val_fract);
> +	if (ret < 0)
> +		return ret;
> +
> +	if (val < 0 || val_fract < 0)
> +		return -EINVAL;
> +
> +	sh_val_uohm = (u64)val * MICRO + val_fract;
> +	if (!sh_val_uohm || sh_val_uohm > INT_MAX)
> +		return -EINVAL;
> +
> +	guard(mutex)(&info->lock);
> +
> +	if (info->shunt == sh_val_uohm)
> +		return len;
> +
> +	info->shunt = sh_val_uohm;
> +
> +	return len;
> +}





