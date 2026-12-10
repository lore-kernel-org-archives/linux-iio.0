Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899321;
	b=vlbdAFQIKhHr0xKyPUAvdzb+jMIHo2xXceIyhV6J0iRtlr+/NteqiM87IMBNbCVvFgg7
	 jRWDWXjt+bq1M5Vthh9y3R2GBl3+Kmgdj0lKIMbOYkeOOGZeo8Qj/BsfPS8mmTRn9mDmA
	 IlVoQG5LFrvFn7f9BSJ93OIEZwj3D2/AiNOBfUP6BAgE9jdY3kBjO/LAp4cg2qzKh6VQa
	 apd8MW9Bw3GiifQYSpre6BMMCRKKyirDVD5avleTgbttvZH2bwYS+qTi5zd/jG2xEqW1G
	 6GKX2ax59eS9c9ejZ1Koly3spAl0Y2ayTgpJ87jDNJ7s6yjrAj8FMIeg8IKg07PtAJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899321;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3C23xm1T4A6UtZPrNQD9vom32I78WEOmWSEz1A3e5qU=;
	b=5dMRUkdLF4+rtnkFkgdq2j0fuRuL1OGetcDg/fUn7O4AAXA96UhNX4lT0i7PCKtSgNRu
	 Ulm5ROPOEph+6iAGjlT77R3KbwHt+g1FKrdMw5JVhq4QvKFYGjojG8jppCAnX5MlTiYhq
	 vUogGAvm+biOcl9Sn2wZC2yYHN5JvCwhPFS34ROLBcq7ZoMKif1lyPKefxL/bj/DGS7mw
	 NrSNOFpG+W3D6vTc29rfBju6TVSbEo6mqsmpb5al9mF/YFaVVIpkreA8NtNWCcvgAijJY
	 0Xs9Uz+vg8qUKbqAAOaSO8f7sNTCgRgbfCNOnRdXk3mfXe6OjoAyWYEeqyjldtUjlmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgXzFoPF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED47C606A31A;
	Thu, 10 Dec 2026 10:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgXzFoPF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF7581F00A06;
	Thu, 10 Dec 2026 10:41:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796899320;
	bh=3C23xm1T4A6UtZPrNQD9vom32I78WEOmWSEz1A3e5qU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YgXzFoPF9TSz0/xY5/stTgx2j7Vzg7pocmk7+mYhLhCOnExAn5bO9C/KP9DMDwgV7
	 8WKOXpGaJLm1Gl47CfHihgWo7iNGxOja+qR72n4LQUCzyhwR0ofjRR93rdl7UlXNTB
	 nnoiiYIVampFRM+Fr3+fk9MDG2kgXXMz93d/x971mGSe+d0hxZIWAjBQzWyK2D75nl
	 wGKRZZr6vCuMlSwKLY2cgpUYnXqgT1J8eKgPFNMaOpCYOpBCa3v5GF1+7wgp0ZE0Hx
	 cLa0FL8HMWD8esiYkwEF4MEgFYccOO0o2hZDXWJY9C4NMOGk9DKWp6xomdsjCqHMBx
	 rylKUTTVH+ViQ==
Date: Thu, 10 Dec 2026 18:41:56 +0800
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
Subject: Re: [PATCH 1/2] platform/chrome: sensorhub: Reset FIFO state on
 EC_HOST_EVENT_INTERFACE_READY
Message-ID: <axqB9JUegkd4YRq3@tzungbi-laptop>
References: <20261207232146.3649746-1-scollyer@google.com>
 <20261207232146.3649746-2-scollyer@google.com>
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
In-Reply-To: <20261207232146.3649746-2-scollyer@google.com>

On Mon, Dec 07, 2026 at 03:21:45PM -0800, Scott Collyer wrote:
> Handle EC_HOST_EVENT_INTERFACE_READY in cros_ec_sensorhub_event() by
> clearing the overflow, filter, batch, and future-timestamp tracking
> state, resetting CROS_EC_SENSOR_LAST_TS, and re-enabling the sensor FIFO
> interrupt via cros_ec_sensorhub_ring_fifo_enable(). Set
> notifier.priority to -1 so cros_ec_ready_event() (priority 0) refreshes
> EC protocol state first while the FIFO is still reset and re-enabled
> before individual IIO sensor drivers restore their configuration.

Please drop the forward references to IIO sensor drivers.  They don't
exist for this commit.

The patch overall looks good to me but it seems it isn't based on the
latest linux-next.  Please rebase.

> diff --git a/drivers/platform/chrome/cros_ec_sensorhub_ring.c b/drivers/platform/chrome/cros_ec_sensorhub_ring.c
> index 448f11ba5e62..9409633f1665 100644
> --- a/drivers/platform/chrome/cros_ec_sensorhub_ring.c
> +++ b/drivers/platform/chrome/cros_ec_sensorhub_ring.c
> @@ -978,6 +978,32 @@ static int cros_ec_sensorhub_event(struct notifier_block *nb,
>  	sensorhub = container_of(nb, struct cros_ec_sensorhub, notifier);
>  	ec_dev = sensorhub->ec->ec_dev;
>  
> +	if (cros_ec_get_host_event(ec_dev) &
> +	    EC_HOST_EVENT_MASK(EC_HOST_EVENT_INTERFACE_READY)) {

It deserves a line of code comment.

> +		int ret;
> +
> +		mutex_lock(&sensorhub->cmd_lock);
> +		memset(&sensorhub->overflow_a, 0, sizeof(sensorhub->overflow_a));

overflow_a was removed since 5d4991976df2 ("platform/chrome:
cros_ec_sensorhub: Unwrap sample TS relative to FIFO TS").

> @@ -1082,8 +1108,15 @@ int cros_ec_sensorhub_ring_add(struct cros_ec_sensorhub *sensorhub)
>  	sensorhub->fifo_timestamp[CROS_EC_SENSOR_LAST_TS] =
>  		cros_ec_get_time_ns();
> 
> -	/* Register the notifier that will act as a top half interrupt. */
> +	/*
> +	 * Register the notifier that will act as a top half interrupt.
> +	 * Use priority -1 so cros_ec_ready_event() (priority 0) refreshes EC
> +	 * protocol state first, while FIFO state is still reset and re-enabled
> +	 * before individual IIO sensor drivers (priority -2) restore their
> +	 * configuration on reset.
> +	 */

Same here, drop the forward references to priority -2.
