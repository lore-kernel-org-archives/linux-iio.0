Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654776;
	b=a+ZtqM5eXjzRg8ZmPvAs17wOgClQX5zVitSZ35z4y8FwnTF1IAndxXvClcJ+nmWAXZpH
	 JhKFwvQ2UvYHUllmh3c+IYWFPhsNkFzojc1UCnv7J4x8aWAW/u3LKDyJ0B8euTcCcBKXC
	 OgJRcA6X6gijXxiK7hM/pACe0C06hutEnnnB8v/7OB4dwWKS1zFQHp8lSr1D20Jl3hCA9
	 LyvxLACZUbI0uOH0decFiMeV6SbePjg7/JhN00mx01dA9Kti3Y7jgrNWePRSaFcMNr9Wi
	 IybXtg5OVkA1D5zsX5wUcykT8CE3K7KSVHGNnmGKfYX8ubXDDxiZjJPKoGJKCfTfZlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654776;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mhqOjgZ1aBfmY4cueaa5/LPBC/qH2iXTloZ8j9TLvIs=;
	b=wpSBjp34seq0jUxVI+xChuVjSohvJ1cpVonnlm2PNWD2Z65R2Z9utT31cdSp149mXt8J
	 Rxt97YnWeluNiSmmhwXo9+C/brJCtaoXzkvqXXuU3T7SLodeJIIE/QauZGF5px67u/JDu
	 EU9jKgvgIUJb7YJ6c9H0c5mf6C7YmHt5jbcI/8IYrB6WF5gvcsvINMzlGY/ejCV1jmEyb
	 Q6GJhu83yb9ZGxA/mRBeXSHDI7FaTTM48IIoatq2JeMb3RlpbOluF1BHXI5Lz0grjBJiD
	 /WxtZQVVNPyVCJGE62h2+ksuCZOvKyGgvGH/pCHxHP+VTIgUGKKey6w76opfbvePA0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XySmirVh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB7D3606A334;
	Mon,  7 Dec 2026 14:46:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XySmirVh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8086D1F00A13;
	Mon,  7 Dec 2026 14:46:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654775;
	bh=mhqOjgZ1aBfmY4cueaa5/LPBC/qH2iXTloZ8j9TLvIs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XySmirVh0gXccXUZjoQNulOOt8OHS/qSX84uQ56MGMrteiqBEDwGKrrMuN71z4ge/
	 2B+jHJk1sC7twbtgyX5zZfaTnIwijF5iMOcZpb27zbWaNsDD7aiCs5HRmTAuBxmgCZ
	 i6zh6FgTTTyi9qlMVx2WAaIYX1/ALmFC/TfXA84OAUGEQYIssJYqRWQOVWP3dbbrKu
	 C4qgRNLpQlcKvq5bAC9Q4aKDf2/n0m2UJkm9HzFZBdYtoJjk2Oy06ECDP/aWb6mni1
	 4GbtwfJixXPy7UTHrlnOPasN/4aJIQ4syaBCWxv3EWpsGSVG+gWPT99o2E46QMS2DM
	 UbMDKRFSlbUdA==
Date: Mon, 7 Dec 2026 22:46:11 +0800
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Daniel Balint <dbalint@google.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Lee Jones <lee@kernel.org>,
	Benson Leung <bleung@chromium.org>,
	Guenter Roeck <groeck@chromium.org>,
	Gwendal Grignou <gwendal@chromium.org>, mwojtas@google.com,
	linux-iio@vger.kernel.org, chrome-platform@lists.linux.dev,
	mfd@lists.linux.dev, linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] iio: adc: add cros_ec_pwrmon driver
Message-ID: <axbGs0ZZAqMAOyba@tzungbi-laptop>
References: <20261130201635.3600292-1-dbalint@google.com>
 <20261130201635.3600292-2-dbalint@google.com>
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
In-Reply-To: <20261130201635.3600292-2-dbalint@google.com>

On Mon, Nov 30, 2026 at 08:16:34PM +0000, Daniel Balint wrote:
> diff --git a/drivers/iio/adc/cros_ec_pwrmon.c b/drivers/iio/adc/cros_ec_pwrmon.c
...
> +static int cros_ec_pwrmon_notify(struct notifier_block *nb,
> +				 unsigned long queued_during_suspend,
> +				 void *data)
> +{
...
> +	if (ch < st->num_channels && !st->chans[ch].valid) {
> +		st->chans[ch].latched_power = val;
> +		st->chans[ch].valid = true;
> +		st->results_received++;
> +		if (st->results_received == st->num_channels)
> +			complete(&st->comp);
> +	}
> +
> +	return NOTIFY_OK;
> +}
> +
> +static int cros_ec_pwrmon_latch(struct iio_dev *indio_dev, s64 *timestamp_ns)
> +{
> +	struct cros_ec_pwrmon_state *st = iio_priv(indio_dev);
> +	struct cros_ec_dev *ec_dev = st->ec_dev;
> +	struct cros_ec_device *cros_ec = ec_dev->ec_dev;
> +	const struct ec_params_pwrmon params = {
> +		.cmd = EC_PWRMON_LATCH,
> +	};
> +	unsigned int received;
> +	u64 current_time_ms;
> +	u64 duration_ms;
> +	int ret;
> +
> +	/* Reset results and prepare for MKBP events */
> +	scoped_guard(spinlock, &st->event_lock) {
> +		for (unsigned int i = 0; i < st->num_channels; i++)
> +			st->chans[i].valid = false;
> +		st->results_received = 0;
> +		reinit_completion(&st->comp);
> +		st->collecting = true;
> +	}
> +
> +	/* Latch all PACs -- this also triggers async MKBP delivery. */
> +	ret = cros_ec_cmd(cros_ec, 0, EC_CMD_PWRMON + ec_dev->cmd_offset,
> +			  &params, sizeof(params), NULL, 0);
> +	if (ret < 0) {
> +		scoped_guard(spinlock, &st->event_lock)
> +			st->collecting = false;
> +		dev_warn(st->dev, "Failed to latch PAC accumulators: %d\n", ret);
> +		return ret;
> +	}
> +
> +	current_time_ms = ktime_to_ms(ktime_get_boottime());
> +	*timestamp_ns = iio_get_time_ns(indio_dev);
> +
> +	/* Wait for all MKBP events to arrive from the EC */
> +	ret = wait_for_completion_timeout(&st->comp,
> +					  msecs_to_jiffies(PWRMON_MKBP_TIMEOUT_MS));
> +
> +	scoped_guard(spinlock, &st->event_lock) {
> +		st->collecting = false;
> +		received = st->results_received;
> +	}

More of an architectural question: why does this have to rely on MKBP
events to retrieve the data?  Couldn't the EC gather the data and return
it in a synchronous host command response?

> +	for (unsigned int i = 0; i < st->num_channels; i++) {
> +		/* The EC reports average power in microwatts over the latch window. */
> +		if (st->chans[i].latched_power <= 0)
> +			continue;
> +
> +		st->chans[i].accumulated_energy +=

`accumulated_energy` is never reset to 0.  Is it intended?

> +			div_u64((u64)st->chans[i].latched_power * duration_ms,
> +				MSEC_PER_SEC);

Consider using `mul_u64_u64_div_u64()` to avoid any potential overflow in
the multiplication.

> +static irqreturn_t cros_ec_pwrmon_trigger_handler(int irq, void *p)
> +{
> +	struct iio_poll_func *pf = p;
> +	struct iio_dev *indio_dev = pf->indio_dev;
> +	struct cros_ec_pwrmon_state *st = iio_priv(indio_dev);
> +	s64 timestamp_ns;
> +
> +	scoped_guard(mutex, &st->lock) {

`st->lock` looks redundant:
- This handler runs in a threaded IRQ, so it won't be called concurrently.
- `cros_ec_pwrmon_stop()` is called via devm after IIO resources have been
  cleaned up (LIFO), so it cannot race with this handler either.

> +static void cros_ec_pwrmon_stop(void *data)
> +{
> +	struct cros_ec_pwrmon_state *st = data;
> +	struct cros_ec_dev *ec_dev = st->ec_dev;
> +	struct cros_ec_device *cros_ec = ec_dev->ec_dev;
> +	const struct ec_params_pwrmon params = {
> +		.cmd = EC_PWRMON_STOP,
> +	};
> +	int ret;
> +
> +	guard(mutex)(&st->lock);

`st->lock` looks redundant.  See comment above.
