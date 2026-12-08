Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697280;
	b=Y72AKJMi51rCg8LlilgnOxO0q+Xi+IUlS9WMKDGX3aUWXjKimXpvcKyr6RC+zak6bSkZ
	 hsgpI6ZdDr5nfjwRvDM/f5B9+EyqIRWJiJNDBFpc56wdbuTf6dM5M0UtegZnMQ8FYfM8H
	 jwrCe5ImXX4YOHgEEWDWQuY5VOT+hWxTPQcnZZkKnbsRd6wgp+Slk8HBDCrv926Ylx5tW
	 hFD2GXw80b1oUucGHS8jUO5eyAb9G/XNo7TP52tgyTnyq0dbAZGrg767ouEYZXI+3iAEa
	 kCtS2WVRonPNhGmMCXWRAXjQS3lF5kaG2aLXXkEeiE/IKVLfufPs0b0Nem2CBBtzyUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697280;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+T+t+32JP1GaJ0hnwlvazQZHizOwB3y+78T3eEJ4jDs=;
	b=FSHEHHxB9TQ5r06fx0nt+FyDIn7CzrAuPKVbf5DDLXdeM6vHDGOEvgWYoLL8Cbfnulsf
	 GDve3V5c3a5gSIAWe2HbDA1rwzvMxxLOlqJQkg2O8x74ZluloOzSEmEm7wGpmDrCQ+h3L
	 DKE3JqifPwRLVdEnXRf9Udrs6d47dQJi8SJStp92xTEy5P2BzCrQI21i2ddmu1d7aGBaY
	 dPogc9uwKkKQuf5EdLj03NO5AUJLRstPk6+bj3bVGTn8XuukY8dJWwVWAzKjXo1c6JBgW
	 dU7DUxKc0TN9IIYYCBLBmJwRGntkWyjKjLL91jgyblI4KaAesiVd5ugeopn4JyeycBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ey0dkqlw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D55F606A32F;
	Tue,  8 Dec 2026 02:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ey0dkqlw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F97B1F0092B;
	Tue,  8 Dec 2026 02:34:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796697279;
	bh=+T+t+32JP1GaJ0hnwlvazQZHizOwB3y+78T3eEJ4jDs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Ey0dkqlwOuqXX8up0dlifTQJhlP8MkWk5qzVqUQ+BOHhZKVWfRRpeDtfquwpTniZK
	 FEOJybg+7gTrY1/u9VHf5dwZDnaDYnqcLNVXmkucLSx1RMdqkpxi3WLU5+p0B1v1bf
	 gQYoNA8FKDwN5qdW8tDsSfm6qBUpnuCpCT7ZBny//utxYTd2s82u0sIHQDYp0TTTLQ
	 FrXwMY0dpHM9m6JZUkQO9ovDvSIcX3O6aO+EwtKNp3Ui6Hn3t8gCooZeHGiPpQBE85
	 l34XOwVwP7eFSd6z2Ns7a3enz7ywhkDXm1PrXOEeRbNXRL9dlo0VPJzpfn8jADEHY2
	 zIfWGPZDEEmuQ==
Date: Tue, 8 Dec 2026 02:34:32 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Aurelie Fontaine via B4 Relay
 <devnull+aurelie.fontaine.tdk.com@kernel.org>
Cc: aurelie.fontaine@tdk.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/6] iio: magnetometer: ict1531x: :add pulsed mode and
 sampling frequency attribute
Message-ID: <20261208023432.1dbf7960@jic23-hlaptop>
In-Reply-To: <20261207-iio-mag-ict1531x-v1-3-e64942d73e49@tdk.com>
References: <20261207-iio-mag-ict1531x-v1-0-e64942d73e49@tdk.com>
	<20261207-iio-mag-ict1531x-v1-3-e64942d73e49@tdk.com>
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

On Mon, 07 Dec 2026 15:17:11 +0100
Aurelie Fontaine via B4 Relay <devnull+aurelie.fontaine.tdk.com@kernel.org> wrote:

> From: Aurelie Fontaine <aurelie.fontaine@tdk.com>
> 
> Add Pulsed mode support for ICT-1531x. It configures sampling data rate
> with the available frequencies: 200Hz, 100Hz, 50Hz, 20Hz, 10Hz and 5Hz.
> The sampling frequency value 0 is kept for Single-Shot measurement mode.

Good, so we have a self clocked mode, but have to poll for data ready?
I guess that is why we have the hrtimer trigger complexity.

Don't do that, use a local timer to poll at a suitably faster rate
than we expect new data.  I guess you want a trigger here to be able
to also use other triggers like the sysfs one?  That is fine, it is
easy enough to check if it is your own trigger or not and change
behaviour to match.  Note you will have to register a custom
trigger that polls the data ready register.

Various related comments inline.

Thanks,

Jonathan


> 
> Signed-off-by: Aurelie Fontaine <aurelie.fontaine@tdk.com>
> ---
>  drivers/iio/magnetometer/ict1531x.c | 136 ++++++++++++++++++++++++++++++++++--
>  1 file changed, 130 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/iio/magnetometer/ict1531x.c b/drivers/iio/magnetometer/ict1531x.c
> index bc7ea859998b..82379cd8135c 100644
> --- a/drivers/iio/magnetometer/ict1531x.c
> +++ b/drivers/iio/magnetometer/ict1531x.c
> @@ -93,6 +93,7 @@ struct ict1531x_state {
>  	struct regulator *vdd;
>  	struct iio_mount_matrix orientation;
>  	struct iio_sw_trigger *sw_trig;
> +	int odr;
>  	int frame_cnt;
>  	struct ict1531x_data sample __aligned(IIO_DMA_MINALIGN);
>  };
> @@ -112,6 +113,15 @@ static int ict1531x_do_single_meas(struct ict1531x_state *st)
>  	return 0;
>  }
>  
> +static int ict1531x_start_pulsed(struct ict1531x_state *st)
> +{
> +	unsigned int val;
> +
> +	val = ICT1531X_MODE_CTRL_MODE(ICT1531X_MODE_CTRL_MODE_PULSED) |
> +		      ICT1531X_MODE_CTRL_ODR(st->odr);
> +	return regmap_write(st->map, ICT1531X_REG_MODE_CTRL, val);
> +}
> +
>  static irqreturn_t ict1531x_read_data(int irq, void *handle)
>  {
>  	struct iio_poll_func *pf = handle;
> @@ -126,11 +136,13 @@ static irqreturn_t ict1531x_read_data(int irq, void *handle)
>  
>  	guard(mutex)(&st->lock);
>  
> -	/* launch single measurement */
> -	ret = ict1531x_do_single_meas(st);
> -	if (ret) {
> -		dev_err(regmap_get_device(st->map), "single measurement error %d\n", ret);
> -		goto exit;
> +	/* launch single measurement if pulsed mode off */
> +	if (st->odr < 0) {
> +		ret = ict1531x_do_single_meas(st);
this will depend on the trigger selection rather than odr.
> +		if (ret) {
> +			dev_err(regmap_get_device(st->map), "single measurement error %d\n", ret);
> +			goto exit;
> +		}
>  	}
>  
>  	ret = regmap_bulk_read(st->map, ICT1531X_REG_FRAME_CNT, &st->sample, sizeof(st->sample));
> @@ -232,8 +244,92 @@ static const struct iio_chan_spec_ext_info ict1531x_ext_info[] = {
>  	{ },
>  };
>  
> +static const unsigned int ict1531x_mode_freqs[] = {
> +	[ICT1531X_MODE_CTRL_ODR_100Hz] = 100,
> +	[ICT1531X_MODE_CTRL_ODR_50HZ] = 50,
> +	[ICT1531X_MODE_CTRL_ODR_20HZ] = 20,
> +	[ICT1531X_MODE_CTRL_ODR_10HZ] = 10,
> +	[ICT1531X_MODE_CTRL_ODR_5HZ] = 5,
> +	[ICT1531X_MODE_CTRL_ODR_320HZ] = 320,
> +	[ICT1531X_MODE_CTRL_ODR_200HZ] = 200,
> +};
> +
> +static ssize_t ict1531x_samp_freq_show(struct device *dev,
> +				       struct device_attribute *attr, char *buf)
> +{
> +	struct ict1531x_state *st = iio_priv(dev_to_iio_dev(dev));
> +	unsigned int freq;
> +
> +	scoped_guard(mutex, &st->lock) {
> +		if (st->odr < 0)
> +			freq = 0;
> +		else
> +			freq = ict1531x_mode_freqs[st->odr];
> +	}
> +
> +	return sysfs_emit(buf, "%u\n", freq);
> +}
> +
> +static ssize_t ict1531x_samp_freq_store(struct device *dev,
> +					struct device_attribute *attr,
> +					const char *buf, size_t count)
> +{
> +	struct iio_dev *indio_dev = dev_to_iio_dev(dev);
> +	struct ict1531x_state *st = iio_priv(indio_dev);
> +	unsigned int sampling_frequency;
> +	int odr;
> +	unsigned int i;
> +	int ret;
> +
> +	if (kstrtouint(buf, 10, &sampling_frequency))
> +		return -EINVAL;
This will all change when you base decision on which trigger is selected.
The one that is running of the data_ready status bit (and polling for that)
or an external trigger.

> +
> +	/* set odr to -1 if sampling frequency is 0 for single shot in trigger */
> +	odr = -1;
> +	if (sampling_frequency == 0)
> +		goto exit;
> +
> +	for (i = 0; i < ARRAY_SIZE(ict1531x_mode_freqs); ++i) {
> +		if (ict1531x_mode_freqs[i] == sampling_frequency) {
> +			odr = i;
> +			break;
> +		}
> +	}
> +	if (odr == -1)
> +		return -EINVAL;
> +
> +exit:
> +	scoped_guard(mutex, &st->lock) {
> +		st->odr = odr;
> +		if (iio_buffer_enabled(indio_dev) && st->odr >= 0) {
> +			ret = ict1531x_start_pulsed(st);
> +			if (ret)
> +				return ret;
> +			/* init frame count for ignoring 1st value */
> +			st->frame_cnt = -1;
> +		}
> +	}
> +
> +	return count;
> +}
> +
> +/* do not advertise 320Hz because it is not possible with single measurement */
> +static IIO_CONST_ATTR_SAMP_FREQ_AVAIL("0 5 10 20 50 100 200");
> +static IIO_DEV_ATTR_SAMP_FREQ(0644, ict1531x_samp_freq_show, ict1531x_samp_freq_store);
> +
> +static struct attribute *ict1531x_attributes[] = {
> +	&iio_const_attr_sampling_frequency_available.dev_attr.attr,
> +	&iio_dev_attr_sampling_frequency.dev_attr.attr,

These need to become trigger characteristics given how this device works
and your desire to support other triggers effectively (the 0 case).

If they were staying here though you'd use read_raw_avail() callback
and appropriate bits to have the core register them.

> +	NULL,
No comma for a terminating entry. We never want anything after this.
> +};
> +
> +static const struct attribute_group ict1531x_attribute_group = {
> +	.attrs = ict1531x_attributes,
> +};
> +
>  static const struct iio_info ict1531x_info = {
>  	.read_raw = &ict1531x_read_raw,
> +	.attrs = &ict1531x_attribute_group,
>  };
>  
>  #define ICT1531X_CHANNEL_TEMP(_index, _addr)				\
> @@ -294,17 +390,43 @@ static const unsigned long ict1531x_scan_masks[] = {
>  static int ict1531x_enable_buffer(struct iio_dev *indio_dev)
>  {
>  	struct ict1531x_state *st = iio_priv(indio_dev);
> +	int ret;
>  
>  	guard(mutex)(&st->lock);
>  
> +	/* start pulsed mode if odr is configured */
> +	ret = 0;
> +	if (st->odr >= 0)
> +		ret = ict1531x_start_pulsed(st);

As below. Base it on the trigger set, not a magic odr value.

> +
>  	/* init frame count for ignoring 1st value */
>  	st->frame_cnt = -1;
>  
> -	return 0;
> +	return ret;
> +}
> +
> +static int ict1531x_disable_buffer(struct iio_dev *indio_dev)
> +{
> +	struct ict1531x_state *st = iio_priv(indio_dev);
> +	unsigned int val;
> +	int ret;
> +
> +	guard(mutex)(&st->lock);
> +
> +	ret = 0;
> +	/* stop pulsed mode if odr is configured */
> +	if (st->odr >= 0) {

See above, this will be based on which trigger not the magic value of 0.

> +		val = ICT1531X_MODE_CTRL_MODE(ICT1531X_MODE_CTRL_MODE_SLEEP) |
> +		      ICT1531X_MODE_CTRL_ODR(st->odr);
> +		ret = regmap_write(st->map, ICT1531X_REG_MODE_CTRL, val);
> +	}
> +
> +	return ret;
>  }


