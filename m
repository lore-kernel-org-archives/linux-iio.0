Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702711;
	b=5c0+419+WRcuzRU7++8NCg4+86AM+45kYlWnPwDwPNSJRj7e4elIuGSrbotB8PwX/rIM
	 bHhNIvT7mQlasDC1eHtgxIHw4KOkfh3YP/GUPFjJr5vj+Nd7Xc0xF4Vo3VWc+fft4Ayd3
	 lPmcXy19g2MPRdMG0ghBokXjkQ4Snr7KfKhVScE1YevWWcDzZol+n9s6SelUxGi1yAvH8
	 +h7g3wxY7ZmualFOmqy+XDSXo7w5tj1k6kCim26IRMDTsfCumRFk38hNCMxmwPl2BIsC+
	 yKCy6B4JTSIv/6dGHNmYsXaeJY4D+Ebmlz5s4Jq+CPwuyL6mGIY5yzpCqVpl+zj8NHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702711;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NZ28Clv334qL29CcnEZHxuYDAgeXBlnrt+G35GqhwNM=;
	b=ZgGxU2vvbIvuqCKJW3++byYdZ3pvZdLU7ZlOWqwpqcG/eghUijAr4dIWXuRTYPtRSGVx
	 tRRCdW+omdSIYuNU5jiqjRCg0+cPgJmNBJ2/D4+wnLT4j7DCBxCTSfT+0bFzwJNwAjMl9
	 Q14Gr81Gu9eUkJ3SVYV6lAJMMj0eSZB1985Dk3RRwWhzWvwO7TvCCygUsZeRC+7157kCT
	 A9LwtkWm10vFng6qPcmTVnqIBahgKi9YHWiM2y4lswvXpXlEDRAZ47I7C5E+fjgeJwhOA
	 qC8Sbh5PfzVgzKaJLZMQp2oJh5NVT62nCAKgB9+kzrUO1hbqx4ehETDps48+uHAr4mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F0/i3fUX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1284D606A31F;
	Thu, 31 Dec 2026 07:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0/i3fUX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43DA91F000DA;
	Thu, 31 Dec 2026 07:38:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798702710;
	bh=NZ28Clv334qL29CcnEZHxuYDAgeXBlnrt+G35GqhwNM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=F0/i3fUXvjlqHeFi0VhJtfaqUqFAL4xvHDM4clHElV3EOjSHqLBE1faMoZhgzar/Z
	 ryL97Mt1KGLBYCik1PMdB6FihkGIXAUMKOzRF+084H9fGVtfHICXm8FTvfJKjQPspN
	 1AK/rE+2TMlrIeyamn68YkbzBMjpQPwTxzWg8KJydpjEnJmOa8zGTLQe4jhPSdB6r0
	 Y5lceFD5ODehvC1tCGGKh/B+8JHam6Itey0u7LWu0KYYMRjmBjmEuQGacPaxtMY4Wj
	 5izG0vX7JFjky10Rf27V15AhWwbt/v+nf6NuAsTh+Ul+HDstHaXPMfnsYkjh6WQkbq
	 64zLLkvQifzrg==
Date: Thu, 31 Dec 2026 07:38:27 +0000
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
Subject: Re: [PATCH v3 1/2] platform/chrome: sensorhub: Reset FIFO state on
 EC_HOST_EVENT_INTERFACE_READY
Message-ID: <azYGc4A2Rl1FzoEw@google.com>
References: <20261229210923.3313101-1-scollyer@google.com>
 <20261229210923.3313101-2-scollyer@google.com>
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
In-Reply-To: <20261229210923.3313101-2-scollyer@google.com>

On Tue, Dec 29, 2026 at 01:09:22PM -0800, Scott Collyer wrote:
> Handle EC_HOST_EVENT_INTERFACE_READY in cros_ec_sensorhub_event() under
> sensorhub->cmd_lock:

The patch mixes several independent fixes with the reset handling.  Please
split them into separate patches.

> +/**
> + * cros_ec_sensorhub_ring_fifo_enable() - Enable or disable interrupt generation
> + *					  for FIFO events.
> + * @sensorhub: Sensor Hub object
> + * @on: true when events are requested.
> + *
> + * To be called before sleeping or when no one is listening.
> + * Return: 0 on success, or an error when we can not communicate with the EC.
> + *
> + */
> +int cros_ec_sensorhub_ring_fifo_enable(struct cros_ec_sensorhub *sensorhub,
> +				       bool on)
> +{
> +	int ret;
> +
> +	mutex_lock(&sensorhub->cmd_lock);
> +	ret = cros_ec_sensorhub_ring_fifo_enable_locked(sensorhub, on);
> +	if (on || !ret)
> +		sensorhub->fifo_enabled = on;

Why the check?  Need a code comment.

> @@ -297,10 +313,32 @@ cros_ec_sensor_ring_ts_filter_update(struct cros_ec_sensors_ts_filter_state
>  	/* y is the offset between AP and EC times, in ns */
>  	y = c - b * 1000;
>  
> +	if (state->history_len == 0) {
> +		dx = 0;
> +		dy = 0;
> +		m = 0;
> +		goto seed_history;
> +	}

This looks like an independent fix.

>  	dx = (state->x_history[0] + state->x_offset) - x;
>  	if (dx == 0)
>  		return; /* we already have this irq in the history */
>  	dy = (state->y_history[0] + state->y_offset) - y;
> +
> +	/*
> +	 * Empty filter if we haven't seen any action in a while or if the EC
> +	 * and the AP disagree on the elapsed time (dy, in ns), for instance
> +	 * when b was unwrapped to the wrong overflow period after a long gap
> +	 * without events. Check before computing dy * M_PRECISION to avoid
> +	 * signed 64-bit overflow when dy is large.
> +	 */
> +	if (-dx > TS_HISTORY_BORED_US ||
> +	    abs(dy) > TS_HISTORY_BORED_US * NSEC_PER_USEC) {
> +		state->history_len = 0;
> +		m = 0;
> +		goto seed_history;
> +	}
> +
>  	m = div64_s64(dy * M_PRECISION, dx);
>  	/*
>  	 * Clamp the slope to the maximum expected clock drift. Interrupt
> @@ -323,18 +361,7 @@ cros_ec_sensor_ring_ts_filter_update(struct cros_ec_sensors_ts_filter_state
>  			state->history_len = 0;
>  	}
>  
> -	/* Empty filter if we haven't seen any action in a while. */
> -	if (-dx > TS_HISTORY_BORED_US)
> -		state->history_len = 0;
> -
> -	/*
> -	 * Also empty it if the EC and the AP disagree on the elapsed time
> -	 * (dy, in ns), for instance when b was unwrapped to the wrong
> -	 * overflow period after a long gap without events.
> -	 */
> -	if (abs(dy) > TS_HISTORY_BORED_US * NSEC_PER_USEC)
> -		state->history_len = 0;
> -
> +seed_history:

Same here: this looks like an independent fix.

> @@ -882,10 +909,15 @@ cros_ec_sensor_ring_spread_add_legacy(struct cros_ec_sensorhub *sensorhub,
>   * cros_ec_sensorhub_ring_handler() - The trigger handler function
>   *
>   * @sensorhub: Sensor Hub object.
> + * @info: FIFO info snapshot from the MKBP sensor FIFO event.
> + * @new_ts: AP timestamp when the FIFO event arrived.
>   *
>   * Called by the notifier, process the EC sensor FIFO queue.
>   */
> -static void cros_ec_sensorhub_ring_handler(struct cros_ec_sensorhub *sensorhub)
> +static void
> +cros_ec_sensorhub_ring_handler(struct cros_ec_sensorhub *sensorhub,
> +			       const struct ec_response_motion_sense_fifo_info *info,
> +			       ktime_t new_ts)
>  {
>  	struct ec_response_motion_sense_fifo_info *fifo_info =
>  		sensorhub->fifo_info;
> @@ -898,6 +930,9 @@ static void cros_ec_sensorhub_ring_handler(struct cros_ec_sensorhub *sensorhub)
>  
>  	mutex_lock(&sensorhub->cmd_lock);
>  
> +	memcpy(fifo_info, info, sizeof(*fifo_info));
> +	sensorhub->fifo_timestamp[CROS_EC_SENSOR_NEW_TS] = new_ts;
> +

Why do they need to be copied inside cros_ec_sensorhub_ring_handler()?

>  	/* Get FIFO information if there are lost vectors. */
>  	if (fifo_info->total_lost) {
>  		int fifo_info_length =
> @@ -998,7 +1033,6 @@ static void cros_ec_sensorhub_ring_handler(struct cros_ec_sensorhub *sensorhub)
>  			}
>  		}
>  	}
> -	mutex_unlock(&sensorhub->cmd_lock);
>  	last_out = out;
>  
>  	if (out == sensorhub->ring)
> @@ -1042,8 +1076,6 @@ static void cros_ec_sensorhub_ring_handler(struct cros_ec_sensorhub *sensorhub)
>  
>  ring_handler_end:
>  	sensorhub->fifo_timestamp[CROS_EC_SENSOR_LAST_TS] = current_timestamp;
> -	return;
> -
>  error:
>  	mutex_unlock(&sensorhub->cmd_lock);
>  }

I don't understand the change.  What concurrent path can actually race
with the reset path?  If extending cmd_lock across the whole handler is
needed, please split it into a separate patch with the exact race explained.

> @@ -1069,11 +1143,9 @@ static int cros_ec_sensorhub_event(struct notifier_block *nb,
>  	if (queued_during_suspend)
>  		return NOTIFY_OK;
>  
> -	memcpy(sensorhub->fifo_info, &ec_dev->event_data.data.sensor_fifo.info,
> -	       sizeof(*sensorhub->fifo_info));
> -	sensorhub->fifo_timestamp[CROS_EC_SENSOR_NEW_TS] =
> -		ec_dev->last_event_time;
> -	cros_ec_sensorhub_ring_handler(sensorhub);
> +	fifo_info = ec_dev->event_data.data.sensor_fifo.info;
> +	new_ts = ec_dev->last_event_time;
> +	cros_ec_sensorhub_ring_handler(sensorhub, &fifo_info, new_ts);

Why copy fifo_info here instead of passing
&ec_dev->event_data.data.sensor_fifo.info directly?

>  	/* Start collection samples. */
> -	return cros_ec_sensorhub_ring_fifo_enable(sensorhub, true);
> +	ret = cros_ec_sensorhub_ring_fifo_enable(sensorhub, true);
> +	if (ret < 0) {
> +		blocking_notifier_chain_unregister(&ec->ec_dev->event_notifier,
> +						   &sensorhub->notifier);
> +		return ret;
> +	}

This also fixes a pre-existing issue and should be sent separately.

> @@ -1178,8 +1262,12 @@ void cros_ec_sensorhub_ring_remove(void *arg)
>  	struct cros_ec_sensorhub *sensorhub = arg;
>  	struct cros_ec_device *ec_dev = sensorhub->ec->ec_dev;
>  
> -	/* Disable the ring, prevent EC interrupt to the AP for nothing. */
> -	cros_ec_sensorhub_ring_fifo_enable(sensorhub, false);
> +	/*
> +	 * Unregister the notifier first so no in-flight reset event can
> +	 * re-enable FIFO interrupts after we disable them.
> +	 */
>  	blocking_notifier_chain_unregister(&ec_dev->event_notifier,
>  					   &sensorhub->notifier);
> +	/* Disable the ring, prevent EC interrupt to the AP for nothing. */
> +	cros_ec_sensorhub_ring_fifo_enable(sensorhub, false);

This looks like an independent fix.

> diff --git a/include/linux/platform_data/cros_ec_sensorhub.h b/include/linux/platform_data/cros_ec_sensorhub.h
> index 96eaad22bae2..e9ee7934b6c7 100644
> --- a/include/linux/platform_data/cros_ec_sensorhub.h
> +++ b/include/linux/platform_data/cros_ec_sensorhub.h
> @@ -126,6 +126,8 @@ struct cros_ec_sensors_ts_batch_state {
>   * @fifo_timestamp: Array for event timestamp and spreading.
>   * @fifo_info: Copy of FIFO information coming from the EC.
>   * @fifo_size: Size of the ring.
> + * @fifo_enabled: True when FIFO interrupts should be enabled (tracks active
> + *		  state across suspend/resume).

Is it "across suspend/resume"?
