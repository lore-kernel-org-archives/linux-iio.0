Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899331;
	b=2ExA5jTK8bgttjL66DpW9UMwboJED5y2c5W2XN3YQlmfcD99AB0gdfTN3ITo2Npl6NUP
	 4efWOK26sTEedSzTF25WY6eDVrtlfuF6r7pErSnHUbN+OY+Oa6Gd+ech1hLXoL3EZ8kEG
	 cieFdB48zVuHEr2djNv5BV6sa8V7dgMSszz/dgU3C9zGFsp3yzWHR1+z0KQFixm6DwMsl
	 fxXuLLWZSF88bewrVkTiXn7vbKvAWkBEpn80tJ9WDh9+SPPdBqE8Vp99Pgxg2zGxDHDRY
	 22y4/DG+ETc5/Jo49/OmhNkxwJrwUc7V1ksPawk0LoDrudxUVvf7A9o++qbccxntzzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899331;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1fChtw0Xhmwa2AHT3W2DRRQljD6j4O29ICBh8ZJiIRA=;
	b=H1Wl/S3WNzANXSHnxQVJBP/25WGrOH4SR90zjI5w+uezPmFBf2diVYVDC4IkRQ/oiqJj
	 ResS3GZW0A9n/EqRo/0ppZWhfdcAK5zbibLtxyBBbsnPNHbpT8tYw2Xzkuui7fSBneO9G
	 Bbaqzgf02CZF1jqaBup+ekxOBgAJ2SEtmX6QJYzMCkyWQnwlJJYMiAQ6h1NApwScRT+pn
	 s9mvRF971J7Gti+E+qBr7ZnfAIufPdz0bOnWjhzMKrwguWHRZ1YFdUHdGNIHDatO+vbU+
	 12cAfTdEzU54olB3bCYC81sF9HE5wRolS6H4w4bdw6NlOKYMPCfMxgBHhIBWfiy8I5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kZ4/6FfV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95BE7606A31D;
	Thu, 10 Dec 2026 10:42:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZ4/6FfV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D4651F0092B;
	Thu, 10 Dec 2026 10:42:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796899331;
	bh=1fChtw0Xhmwa2AHT3W2DRRQljD6j4O29ICBh8ZJiIRA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kZ4/6FfVvmBWuXtYiHwrEoT9ROhUcBFkZtz98Ds99CZfVgottKDDTfF5N5U1J/SxS
	 x0dt7zF1ZwxI3/K296CAj0KM3WLq9kBQGVHtqwriZhssncZSrH0YcCgkHT3RXaqKtV
	 wL2iuT57y/KfpvkKvdjRmUwfx3Qwq7LK4O66HnHNzjegt9Cl53Fw/hPUqf8ph/niPs
	 rNquUWROpojMr/2pDhRAZwkgg5Kk3OSWLZ614lBjMWPTOMfk3gAWWqMSEXfabcxBWQ
	 /rEdY7l8luZ23P5bP9ad9kQaKvKjg/MEKMDMpVBbZfOF0fo+jdEC5VN0psdbaomZy9
	 3feYBUkwhBsVg==
Date: Thu, 10 Dec 2026 18:42:07 +0800
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Scott Collyer <scollyer@google.com>
Cc: Benson Leung <bleung@chromium.org>, Jonathan Cameron <jic23@kernel.org>,
	Guenter Roeck <groeck@chromium.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Gwendal Grignou <gwendal@chromium.org>,
	chrome-platform@lists.linux.dev, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] iio: cros_ec: Restore sensor configuration on
 EC_HOST_EVENT_INTERFACE_READY
Message-ID: <axqB_56vsFRNStsF@tzungbi-laptop>
References: <20261207232146.3649746-1-scollyer@google.com>
 <20261207232146.3649746-3-scollyer@google.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207232146.3649746-3-scollyer@google.com>

On Mon, Dec 07, 2026 at 03:21:46PM -0800, Scott Collyer wrote:
> +static int cros_ec_sensors_reset_event(struct notifier_block *nb,
> +				       unsigned long queued_during_suspend,
> +				       void *_notify)
> +{
> +	struct cros_ec_sensors_core_state *st =
> +		container_of(nb, struct cros_ec_sensors_core_state, notifier);
> +	u32 host_event = cros_ec_get_host_event(st->ec);
> +	int ret;
> +
> +	if (!(host_event & EC_HOST_EVENT_MASK(EC_HOST_EVENT_INTERFACE_READY)))
> +		return NOTIFY_DONE;

The function deserves code comments to explain what is happening and
what it tries to restore.

> +	mutex_lock(&st->cmd_lock);
> +	if (st->range_updated) {
> +		ret = cros_ec_sensors_restore_range(st);
> +		if (ret)
> +			dev_warn(st->ec->dev,
> +				 "Failed to restore sensor %u range: %d\n",
> +				 st->param.info.sensor_num, ret);
> +	}
> +	if (st->curr_ec_rate > 0 || st->curr_freq > 0) {

If EC firmware already resets ec_rate to 0, then `if (st->curr_ec_rate > 0)`
should be sufficient.  Why does it also check `st->curr_freq > 0` here when
the block doesn't use curr_freq?

> @@ -220,6 +275,8 @@ static void cros_ec_sensors_core_clean(void *arg)
>  	struct cros_ec_sensors_core_state *st = iio_priv(indio_dev);
>  	u8 sensor_num = st->param.info.sensor_num;
> 
> +	blocking_notifier_chain_unregister(&st->ec->event_notifier,
> +					   &st->notifier);
>  	cros_ec_sensorhub_unregister_push_data(sensor_hub, sensor_num);
>  }

The function has changed since 550e9a0b767a ("iio: cros_ec: Use platform
sensor_num to unregister FIFO callback").  Please rebase the patch to the
latest linux-next.
