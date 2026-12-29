Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798550913;
	b=z/NLyTwbjV1c6thEKq39nlhEvfYw1X6y8qnplgBOUSOe13rLWlMKt5sg9AybC4z8KQ/g
	 FBsGwOYq8GLAgK9a0YyPZXmpG3S/BbXtiZHYl0LI/A2IFWq703EIdzh3hP4ujTA1yCuCs
	 /U6ja0LycQq6TtSfL+XmQc08zMsF4630GnDqegDCFixBx7y6Fq1cRmQKzbACab4g9jCdb
	 U8HuOpB0Z+JJiOTf5xKSyV7aqevdhhNXsmB+xRpIgCJgEWpvhOdWyX4Z4eU+q9UvYSb8e
	 eh2Ji5yriTYKcVnYceHEPw78KLsIDiUvQn4PxkWi18UxfUbzeEBLMcA9GpefdG4CJmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550913;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=41C8TXNIBQJHaQERHrthks1xhPfo0wJpwbpF2IPRJkk=;
	b=tS7w8S8dR4vHGSX61NOdiXmB0f8gro2cbRGQaJoR6ncmJDJnw1GLCYoW3SnClvHyfn4Q
	 ElGkqxNi41vELPenVnHV0io3SSZE9fNjRv5Qno79ow2zNgHtFHs35t0yifqd9GPeQkn5U
	 ksjamCHCTtzkSw2FbcvrCVvOO3FSjbZB5NZvZnszVUTGqRmTSeP+UfdvxHwE7LvFDKL0H
	 hreqbk/+48RLCVDSPXxkumWwJ78UXLS7kWjxLFgKqcB8fYQWl1iQcv2+dhmMfutRyLXap
	 c8bd1clOir2pywDLaf4jg6aSXc6DzKIA2Av3wQbJ9DfbQ/qsYQtOeQ7jjYytzVRV0Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mRipIN8M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A056606A682;
	Tue, 29 Dec 2026 13:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mRipIN8M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9CD41F000D9;
	Tue, 29 Dec 2026 13:28:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798550913;
	bh=41C8TXNIBQJHaQERHrthks1xhPfo0wJpwbpF2IPRJkk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=mRipIN8MMkfN4sb6K8VPGSZoUTgyrFv59IVyK4Egl8lAnLOBSRBwkoBTUpEm5nDUR
	 7jl+ZwVQu0Q+22p4mmWwViIfgLLSXGrx7uYWWl+dCEJIaz2BLhI135dLrrBRELR7Kz
	 b5dBy22d/dxGf0TaVYLC6Fnoo4pqZPdFl7kT2e/HTpAYsxGGn6ejobc3kN1o4hPc8v
	 D9YgeaYy4oBz+YB6vO1EMeqdkyKX9BKA/DhQgCY0vKoJXWG+UaNBbbrQyXG27L07Pl
	 X9ojG4maU5TBAybaKSzWUX9R8lkTZnVNnyuftMdCtmjFg5lUAzQRnfJUTgIlPsCMbx
	 hAwy4v98F+0QA==
Date: Tue, 29 Dec 2026 13:28:24 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Scott Collyer <scollyer@google.com>
Cc: Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>,
 Guenter Roeck <groeck@chromium.org>, David Lechner <dlechner@baylibre.com>,
 "Nuno =?UTF-8?B?U8Oh?=" <nuno.sa@analog.com>, Andy Shevchenko
 <andy@kernel.org>, Gwendal Grignou <gwendal@chromium.org>,
 chrome-platform@lists.linux.dev, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] iio: cros_ec: Restore sensor configuration on
 EC_HOST_EVENT_INTERFACE_READY
Message-ID: <20261229132824.04b36e6e@jic23-hlaptop>
In-Reply-To: <20261228190656.3444885-3-scollyer@google.com>
References: <20261228190656.3444885-1-scollyer@google.com>
	<20261228190656.3444885-3-scollyer@google.com>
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

On Mon, 28 Dec 2026 11:06:56 -0800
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
> cached range, and register an event_notifier callback at priority -2 via
> devm_blocking_notifier_chain_register() in
> cros_ec_sensors_core_register() for FIFO-backed sensors to replay the
> cached range, EC rate, and ODR back to the sensor hub after
> cros_ec_ready_event() (priority 0) and cros_ec_sensorhub_event()
> (priority -1) complete.
> 
> Signed-off-by: Scott Collyer <scollyer@google.com>

I don't know this particular driver well enough to review in detail, but
sashiko had a bunch of feedback. For that if you disagree reply in this
thread with the feedback and why it is wrong.  Otherwise, fix it for next
version.

FWIW to me this looked fine!

Thanks,

Jonathan


> ---
>  .../cros_ec_sensors/cros_ec_sensors_core.c    | 86 +++++++++++++++++--
>  .../linux/iio/common/cros_ec_sensors_core.h   | 10 +++
>  2 files changed, 90 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/iio/common/cros_ec_sensors/cros_ec_sensors_core.c b/drivers/iio/common/cros_ec_sensors/cros_ec_sensors_core.c
> index b0204f34b702..7d1df568a390 100644
> --- a/drivers/iio/common/cros_ec_sensors/cros_ec_sensors_core.c
> +++ b/drivers/iio/common/cros_ec_sensors/cros_ec_sensors_core.c
> @@ -17,6 +17,7 @@
>  #include <linux/iio/triggered_buffer.h>
>  #include <linux/kernel.h>
>  #include <linux/module.h>
> +#include <linux/notifier.h>
>  #include <linux/slab.h>
>  #include <linux/platform_data/cros_ec_commands.h>
>  #include <linux/platform_data/cros_ec_proto.h>
> @@ -115,6 +116,8 @@ static ssize_t cros_ec_sensor_set_report_latency(struct device *dev,
>  		mutex_unlock(&st->cmd_lock);
>  		return ret;
>  	}
> +	if (st->param.ec_rate.data >= 0)
> +		st->curr_ec_rate = st->param.ec_rate.data;
>  
>  	/*
>  	 * Flush samples currently in the FIFO, especially when the new latency
> @@ -207,6 +210,65 @@ int cros_ec_sensors_push_data(struct iio_dev *indio_dev,
>  }
>  EXPORT_SYMBOL_GPL(cros_ec_sensors_push_data);
>  
> +static int cros_ec_sensors_set_range(struct cros_ec_sensors_core_state *st)
> +{
> +	st->param.cmd = MOTIONSENSE_CMD_SENSOR_RANGE;
> +	st->param.sensor_range.data = st->curr_range;
> +	st->param.sensor_range.roundup = 1;
> +	return cros_ec_motion_send_host_cmd(st, 0);
> +}
> +
> +/*
> + * Restore cached sensor configuration after an in-place sensor hub reset.
> + * When the sensor hub restarts, its firmware resets sensors to default range,
> + * zero report latency (EC rate), and sampling disabled (ODR = 0), then emits
> + * EC_HOST_EVENT_INTERFACE_READY. Reapply range and EC rate before ODR so the
> + * sensor resumes streaming with the expected settings.
> + */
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
> +
> +	mutex_lock(&st->cmd_lock);
> +	if (st->range_updated) {
> +		ret = cros_ec_sensors_set_range(st);
> +		if (ret)
> +			dev_warn(st->ec->dev,
> +				 "Failed to restore sensor %u range: %d\n",
> +				 st->param.info.sensor_num, ret);
> +	}
> +	if (st->curr_ec_rate > 0) {
> +		st->param.cmd = MOTIONSENSE_CMD_EC_RATE;
> +		st->param.ec_rate.data = st->curr_ec_rate;
> +		ret = cros_ec_motion_send_host_cmd(st, 0);
> +		if (ret)
> +			dev_warn(st->ec->dev,
> +				 "Failed to restore sensor %u EC rate: %d\n",
> +				 st->param.info.sensor_num, ret);
> +	}
> +	if (st->curr_freq > 0) {
> +		st->param.cmd = MOTIONSENSE_CMD_SENSOR_ODR;
> +		st->param.sensor_odr.data = st->curr_freq;
> +		st->param.sensor_odr.roundup = 1;
> +		ret = cros_ec_motion_send_host_cmd(st, 0);
> +		if (ret)
> +			dev_warn(st->ec->dev,
> +				 "Failed to restore sensor %u ODR: %d\n",
> +				 st->param.info.sensor_num, ret);
> +	}
> +	mutex_unlock(&st->cmd_lock);
> +
> +	return NOTIFY_OK;
> +}
> +
>  static void cros_ec_sensors_core_clean(void *arg)
>  {
>  	struct device *dev = arg;
> @@ -365,6 +427,7 @@ int cros_ec_sensors_core_register(struct device *dev,
>  {
>  	struct cros_ec_sensor_platform *sensor_platform = dev_get_platdata(dev);
>  	struct cros_ec_sensorhub *sensor_hub = dev_get_drvdata(dev->parent);
> +	struct cros_ec_sensors_core_state *st = iio_priv(indio_dev);
>  	struct cros_ec_dev *ec = sensor_hub->ec;
>  	int ret;
>  
> @@ -382,8 +445,20 @@ int cros_ec_sensors_core_register(struct device *dev,
>  	if (ret)
>  		return ret;
>  
> -	return devm_add_action_or_reset(
> -			dev, cros_ec_sensors_core_clean, dev);
> +	ret = devm_add_action_or_reset(dev, cros_ec_sensors_core_clean, dev);
> +	if (ret)
> +		return ret;
> +
> +	/*
> +	 * Run after cros_ec_ready_event() (priority 0) and
> +	 * cros_ec_sensorhub_event() (priority -1) so protocol state and
> +	 * FIFO interrupts are restored before re-enabling sensors.
> +	 */
> +	st->notifier.notifier_call = cros_ec_sensors_reset_event;
> +	st->notifier.priority = -2;
> +	return devm_blocking_notifier_chain_register(dev,
> +						     &st->ec->event_notifier,
> +						     &st->notifier);
>  }
>  EXPORT_SYMBOL_GPL(cros_ec_sensors_core_register);
>  
> @@ -835,6 +910,8 @@ int cros_ec_sensors_core_write(struct cros_ec_sensors_core_state *st,
>  		ret = cros_ec_motion_send_host_cmd(st, 0);
>  		if (ret)
>  			break;
> +		if (frequency >= 0)
> +			st->curr_freq = frequency;
>  
>  		/* Flush the FIFO when a sensor is stopped.
>  		 * If the FIFO has just been emptied, pending samples will be
> @@ -862,10 +939,7 @@ static int cros_ec_sensors_resume(struct device *dev)
>  
>  	if (st->range_updated) {
>  		mutex_lock(&st->cmd_lock);
> -		st->param.cmd = MOTIONSENSE_CMD_SENSOR_RANGE;
> -		st->param.sensor_range.data = st->curr_range;
> -		st->param.sensor_range.roundup = 1;
> -		ret = cros_ec_motion_send_host_cmd(st, 0);
> +		ret = cros_ec_sensors_set_range(st);
>  		mutex_unlock(&st->cmd_lock);
>  	}
>  	return ret;
> diff --git a/include/linux/iio/common/cros_ec_sensors_core.h b/include/linux/iio/common/cros_ec_sensors_core.h
> index 25af3bfbef42..97bb6e16e88b 100644
> --- a/include/linux/iio/common/cros_ec_sensors_core.h
> +++ b/include/linux/iio/common/cros_ec_sensors_core.h
> @@ -10,6 +10,7 @@
>  
>  #include <linux/iio/iio.h>
>  #include <linux/irqreturn.h>
> +#include <linux/notifier.h>
>  #include <linux/platform_data/cros_ec_commands.h>
>  #include <linux/platform_data/cros_ec_proto.h>
>  #include <linux/platform_data/cros_ec_sensorhub.h>
> @@ -39,6 +40,12 @@ typedef irqreturn_t (*cros_ec_sensors_capture_t)(int irq, void *p);
>   *				updated.
>   * @curr_range:			If updated, the current range value.
>   *				It will be reapplied at every resume.
> + * @curr_freq:			Current sampling frequency in mHz, reapplied
> + *				after a sensor hub reset.
> + * @curr_ec_rate:		Current report latency in ms, reapplied after
> + *				a sensor hub reset.
> + * @notifier:			Notifier to restore sensor state after a
> + *				sensor hub reset.
>   * @calib:			calibration parameters. Note that trigger
>   *				captured data will always provide the calibrated
>   *				data
> @@ -62,6 +69,9 @@ struct cros_ec_sensors_core_state {
>  
>  	bool range_updated;
>  	int curr_range;
> +	int curr_freq;
> +	int curr_ec_rate;
> +	struct notifier_block notifier;
>  
>  	struct calib_data {
>  		s16 offset;

