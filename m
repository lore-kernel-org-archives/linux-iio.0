Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796517914;
	b=3aBOFYRVtz6n39dNg6B0JCSe738BD0bF1Bz/Y73mRWJPYy4K8v8d3AAh90Z3zr++5USS
	 WQsB97KrA8T+djtXzBAYh1VSEx0ufm+gfMGa69rBoRE1It3oYbdM5uiiJI8aIf+C5W9QG
	 zX9gxtRtOAFp+svz1a+OVOjBJkY8a4H5Fv3NwjzAfKQhXE8izdil1LJpRCyadrJ5uV7Fs
	 BfPHpNCa2WOmhMGmxZAw6DaXreQdycc/xz/MljWNBZMOooPGiO7WEBEbJubvs/Ws7GwKS
	 bIr1gWGZCsG72BlplqWfIdIt6qOfh3sMKHeXXNpxHLG2RvYVi4ZyM30jNY/Mqkqrarw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796517914;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Zobq68zWJgpAyD6Hri0npJa7OxaQsPMSGNydyxHV8c0=;
	b=PlXNBDzAGVu2Wl3ddYi7nZ2jZY5n2W5ZyU34EqsVIRJZxhVdhFIBrukRzFHzCpYlcsZq
	 MPEnQ+/2ZBMFc8X8z0sPwFFxkeFZ/0D5++vjh47bD73/3D5z3/YTpZH7RRsr4nDXWRyP1
	 u+n8yfichqtkRDxP6f/+fNZb9g+mMMuawjOZLaxDTVfFSYWiiaXxw5viWEHBTmqu3E/uq
	 7Lz8yq4IeuovnskjtmNgu3hugZhfUhKiu1P04cLzgTK5ivz9c0bDR9CLHaDCBeojH08z4
	 LfIQk3EWm9NHJXQ0YmpPT/MUG+OecAG8r83Y3nBAW7c+4JjnyFCKP/tdcSxVp9/e/mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MI4n9te8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4060E606A31F;
	Sun,  6 Dec 2026 00:45:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MI4n9te8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C7DE1F0092B;
	Sun,  6 Dec 2026 00:45:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796517914;
	bh=Zobq68zWJgpAyD6Hri0npJa7OxaQsPMSGNydyxHV8c0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=MI4n9te8wX/1DdOfzkbI0wMQwlWWIlOEFu2lRXK10rBbs8+A/QflQXnBlRWZeKg6m
	 RziwIM1YMJ3v43Rsdf458+Wvo2eV34pY5ZtTbd2Z70SgBy4zn8xrgzNEHpNmGQR7yG
	 reyCbE1nLm1K1FgIp6q6kpHdly254+ToJ/a79KnJXgpnRfIGEJ8z6dHL58G5pipit+
	 9Y76QD8P7/Usfo7/6ncYY0UCaB/oc8ZP/4M2kU5VDA/rRWRhE/HZIWDpmhcBknJNsf
	 9sfNbzuLBJBZ0Tv1EZzfSqTHMPrrw3PXsyj+SQyGW5xTGsJLDbuVDK49M7UnvRNBSy
	 uhQiKm76FcPjg==
Date: Sun, 6 Dec 2026 00:45:10 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Donggeun Yoo <donggeunyoo.kernel@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, David Lechner <dlechner@baylibre.com>,
 Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko
 <andy@kernel.org>, linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] iio: proximity: Add driver for ST STHS34PF80
Message-ID: <20261206004510.27b1157b@jic23-hlaptop>
In-Reply-To: <20261203005055.26666-3-donggeunyoo.kernel@gmail.com>
References: <20261203005055.26666-1-donggeunyoo.kernel@gmail.com>
	<20261203005055.26666-3-donggeunyoo.kernel@gmail.com>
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

On Thu,  3 Dec 2026 09:50:55 +0900
Donggeun Yoo <donggeunyoo.kernel@gmail.com> wrote:

> Add a driver for the STMicroelectronics STHS34PF80, an infrared sensor
> for presence and motion detection, connected over I2C.
> 
> Each read triggers a one-shot measurement. The driver exposes the
> ambient temperature and the object temperature. The object temperature
> is not linear in the raw readings. The driver computes it from the raw
> object and ambient readings and the sensitivity stored in the device,
> as described in AN5867, and reports it as a processed value.
> 
> Presence and motion detection, the interrupt, buffered capture and SPI
> are not supported yet.
> 
> Datasheet: https://www.st.com/resource/en/datasheet/sths34pf80.pdf
> Assisted-by: LLM
> Signed-off-by: Donggeun Yoo <donggeunyoo.kernel@gmail.com>
Very nice.  Just a couple of small comments inline.

Thanks,

Jonathan

> diff --git a/drivers/iio/proximity/sths34pf80.c b/drivers/iio/proximity/sths34pf80.c
> new file mode 100644
> index 0000000000000..a32e0c920a0c9
> --- /dev/null
> +++ b/drivers/iio/proximity/sths34pf80.c

> +
> +static const struct iio_chan_spec sths34pf80_channels[] = {
> +	{
> +		.type = IIO_TEMP,
> +		.modified = 1,
> +		.channel2 = IIO_MOD_TEMP_AMBIENT,
> +		.address = STHS34PF80_REG_TAMBIENT_L,
> +		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW) |
> +				      BIT(IIO_CHAN_INFO_SCALE),
> +	},
> +	{
> +		.type = IIO_TEMP,
> +		.modified = 1,
> +		.channel2 = IIO_MOD_TEMP_OBJECT,
> +		.info_mask_separate = BIT(IIO_CHAN_INFO_PROCESSED),
> +	},
> +};

> +
> +static int sths34pf80_read_s16(struct sths34pf80_data *data, unsigned int reg,
> +			       int *val)
> +{
> +	struct regmap *map = data->regmap;
> +	__le16 raw;
> +	int ret;
> +
> +	ret = regmap_bulk_read(map, reg, &raw, sizeof(raw));
> +	if (ret)
> +		return ret;
> +
> +	*val = (s16)le16_to_cpu(raw);

As below. Slight preference for an explicit sign_extend32();

> +
> +	return 0;
> +}

> +
> +static int sths34pf80_read_object(struct sths34pf80_data *data, int *val)
> +{
> +	struct regmap *map = data->regmap;
> +	int tobject, tambient;
> +	/* TOBJECT and TAMBIENT are adjacent */
> +	__le16 raw[2];
> +	int ret;
> +
> +	guard(mutex)(&data->lock);
> +
> +	ret = sths34pf80_one_shot(data);
> +	if (ret)
> +		return ret;
> +
> +	ret = regmap_bulk_read(map, STHS34PF80_REG_TOBJECT_L, raw, sizeof(raw));
> +	if (ret)
> +		return ret;
> +
> +	tobject = (s16)le16_to_cpu(raw[0]);
> +	tambient = (s16)le16_to_cpu(raw[1]);
For these, generally prefer the documentation advantage of

	tobject = sign_extend32(le16_to_cpu(raw[0]), 15);
over casting to s16 to force the sign extend.

> +
> +	return sths34pf80_calc_object_temp(data, tobject, tambient, val);
> +}
> +
> +static int sths34pf80_read_raw(struct iio_dev *indio_dev,
> +			       struct iio_chan_spec const *chan,
> +			       int *val, int *val2, long mask)
> +{
> +	struct sths34pf80_data *data = iio_priv(indio_dev);
> +	int ret;
> +
> +	switch (mask) {
> +	case IIO_CHAN_INFO_RAW: {
> +		IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
> +		if (IIO_DEV_ACQUIRE_FAILED(claim))
Claiming direct mode doesn't make sense until you add support
for buffered mode.

If this is being used to serialize some of the accesses, that should
be done with a separate driver local lock instead.  A driver should
not assume any particular implementation of core locking.

> +			return -EBUSY;
> +
> +		ret = sths34pf80_read_channel(data, chan->address, val);
> +		if (ret)
> +			return ret;
> +
> +		return IIO_VAL_INT;
> +	}
> +	case IIO_CHAN_INFO_PROCESSED: {
> +		IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
> +		if (IIO_DEV_ACQUIRE_FAILED(claim))
> +			return -EBUSY;
> +
> +		ret = sths34pf80_read_object(data, val);
> +		if (ret)
> +			return ret;
> +
> +		return IIO_VAL_INT;
> +	}
> +	case IIO_CHAN_INFO_SCALE:
> +		*val = MILLIDEGREE_PER_DEGREE / STHS34PF80_TAMBIENT_LSB_PER_DEG;
> +		return IIO_VAL_INT;
> +	default:
> +		return -EINVAL;
> +	}
> +}



