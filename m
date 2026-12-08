Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698327;
	b=5qC3sw30ClRRMCiD3TTFEeFW4h4ermPIaFxQ+2VyPAT+lsh5mHxrW7oqK6EjYqZJps7S
	 yvU2vZfgcy/kb6SAnNlpXWvRTUYTmXFsJCR3d4ghr60NSVv34bbyncGFGZe7GyRV/FbGH
	 Nk8c/udJOnOyS8AxrawKjiJvrbliuDnwsdwKzUQdHPF8pxMo0jK8mDFeTQdDZMJojdLQy
	 kOZaHy6lbNR2X+rOj5UEtr91H0lPjij/+ucxFBC86tvEbhwhCi5fJfu+4YAeIwAdRITl3
	 /Za5p9TulczeVZglJVbifBCC9cIslhIsjcGvIdorNsj++XodppS1InGFnwUL/YKpoIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698327;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KXR/KkUTxylnZVH3vz8n/dh+u54ABGhjNOU+mN3YdV8=;
	b=ezlPBkv7V4EG1bezZCP2YAQGlBmXAO80npWrcF+yUCrguNKTGk4DaYc66DVoiXPh/8EW
	 UKfPJ2iPBi1yG2QURRWvaDpIq/e7ctb97GZHSMClYWLga0Fx94GERJqqFXyOVk/8KXVm3
	 4xAFNR/3BZzUJ8fYYb3KCx/EVCHBzPMLRsEiBh/mka9iEdbpTHpjVu/xNNDQzAYPS5jCy
	 uIe7NlSYnCHcHUd6aGVuLCPI2fu6ClRRhbcLDmB0i7a7f+Ge+q8KDBqGzjY22P/vghimA
	 PDkjyf4oIQ+FzIJJ9aMhhPZPRESmEqfAlvpxz7kqGzyzkJ/aoFALeFBcS3eP7J0esMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmWNoM0v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDA1D606A32D;
	Tue,  8 Dec 2026 02:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmWNoM0v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A3471F0092B;
	Tue,  8 Dec 2026 02:52:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796698326;
	bh=KXR/KkUTxylnZVH3vz8n/dh+u54ABGhjNOU+mN3YdV8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jmWNoM0vkcshnNlye34izhpGGFsYSjYf9ahA6sMruesns+k4zin+o8+DWvLDYazPf
	 wOqiR6KE5ezX1MmJZKQHBQCtLHIb7uCHlY/X2G4+N7SyAFCqcZth5owv/VRNukWo2g
	 Dqrk6J+EZCk35CL6OL3N3AC5EEnqDtNLzu0L5+eP2M9QsjiEpOkZs8hUVYM0jXosog
	 mI3/oXKSazZ4crZ7y36m8xF7RQC24L8nwX/j3NDqzsfZbN5KQPM8rq8j+IVejLoMsb
	 beSRe7QuXM+V00GOGCcVZptxGQ4TAEWCWbq3cF6yMkB+FNBP8wabg0tG6JseELCu9n
	 wXrsYVNGBspjg==
Date: Tue, 8 Dec 2026 02:51:59 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Scott Collyer <scollyer@google.com>
Cc: Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>,
 Guenter Roeck <groeck@chromium.org>, David Lechner <dlechner@baylibre.com>,
 "Nuno =?UTF-8?B?U8Oh?=" <nuno.sa@analog.com>, Andy Shevchenko
 <andy@kernel.org>, Gwendal Grignou <gwendal@chromium.org>,
 chrome-platform@lists.linux.dev, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] iio: cros_ec: Restore sensor configuration on
 EC_HOST_EVENT_INTERFACE_READY
Message-ID: <20261208025159.43a3b976@jic23-hlaptop>
In-Reply-To: <20261207232146.3649746-3-scollyer@google.com>
References: <20261207232146.3649746-1-scollyer@google.com>
	<20261207232146.3649746-3-scollyer@google.com>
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

On Mon,  7 Dec 2026 15:21:46 -0800
Scott Collyer <scollyer@google.com> wrote:

> When an integrated sensor hub running ChromeOS EC firmware (such as an
> Intel ISH or similar auxiliary sensor coprocessor) resets in-place while
> the AP stays running (for example, following a firmware panic or a
> host-initiated ISHTP reset), the firmware reinitializes its motion
> sensors to default settings with sampling disabled (ODR = 0), then emits
> EC_HOST_EVENT_INTERFACE_READY. Active userspace sensor streams stall
> until clients close and reconfigure the sensors.
> 
> Cache each sensor's sampling frequency (ODR) and report latency
> (EC rate) in struct cros_ec_sensors_core_state alongside the existing
> cached range, and register an event_notifier callback at priority -2 in
> cros_ec_sensors_core_register() for FIFO-backed sensors to replay the
> cached range, EC rate, and ODR back to the sensor hub after
> cros_ec_ready_event() (priority 0) and cros_ec_sensorhub_event()
> (priority -1) complete. Unregister the notifier in
> cros_ec_sensors_core_clean().
> 
> Signed-off-by: Scott Collyer <scollyer@google.com>
Only real comment is a naming question.

You could refactor stuff to make more re use of code, but it is perhaps
not worth it.  To me this looks fine but I'll want input from those
more familiar with cros_ec than I am.

I'm also curious as to whether similar applies to the cros_ec
power monitor driver that is currently under review.

> ---
>  .../cros_ec_sensors/cros_ec_sensors_core.c    | 80 ++++++++++++++++++-
>  .../linux/iio/common/cros_ec_sensors_core.h   | 10 +++
>  2 files changed, 86 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/iio/common/cros_ec_sensors/cros_ec_sensors_core.c b/drivers/iio/common/cros_ec_sensors/cros_ec_sensors_core.c
> index d03e40c91582..3fbb9ea80161 100644
> --- a/drivers/iio/common/cros_ec_sensors/cros_ec_sensors_core.c
> +++ b/drivers/iio/common/cros_ec_sensors/cros_ec_sensors_core.c

> @@ -211,6 +214,58 @@ int cros_ec_sensors_push_data(struct iio_dev *indio_dev,
>  }
>  EXPORT_SYMBOL_GPL(cros_ec_sensors_push_data);
>  
> +static int cros_ec_sensors_restore_range(struct cros_ec_sensors_core_state *st)

See below. Perhaps needs a rename given how it is used.

> +{
> +	st->param.cmd = MOTIONSENSE_CMD_SENSOR_RANGE;
> +	st->param.sensor_range.data = st->curr_range;
> +	st->param.sensor_range.roundup = 1;
> +	return cros_ec_motion_send_host_cmd(st, 0);
> +}
> +


> @@ -843,6 +916,8 @@ int cros_ec_sensors_core_write(struct cros_ec_sensors_core_state *st,
>  		ret = cros_ec_motion_send_host_cmd(st, 0);
>  		if (ret)
>  			break;
> +		if (frequency >= 0)
> +			st->curr_freq = frequency;
>  
>  		/* Flush the FIFO when a sensor is stopped.
>  		 * If the FIFO has just been emptied, pending samples will be
> @@ -870,10 +945,7 @@ static int cros_ec_sensors_resume(struct device *dev)
>  
>  	if (st->range_updated) {
>  		mutex_lock(&st->cmd_lock);
> -		st->param.cmd = MOTIONSENSE_CMD_SENSOR_RANGE;
> -		st->param.sensor_range.data = st->curr_range;
> -		st->param.sensor_range.roundup = 1;
> -		ret = cros_ec_motion_send_host_cmd(st, 0);
> +		ret = cros_ec_sensors_restore_range(st);

Given here it isn't being used to restore anything that was set
previously, perhaps rename to _set_range()?

>  		mutex_unlock(&st->cmd_lock);
>  	}
>  	return ret;

