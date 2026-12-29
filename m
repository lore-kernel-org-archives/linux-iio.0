Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798550098;
	b=xxUX+zckFpZX8O+EuUa9x98HAggnwYKTP4jl7De1UuVATZDqvM4KZQ7sF7DCcueiLZ//
	 ppxccrqNcXVfRqRzpCwLYGWK4MGcXS6yNrm9UiiKhftBi7GoOmTdHEWMT+T8+A6YXdTrJ
	 XPX+Ge5z2eE+Y+hk5a/JT92C3ADVCvvzi6F0ezxWaosaAEl4N5odX+Hjyw9FOZHnRG2o3
	 6jKWktsMxPIZx5FHT21v25EkQlh4rYMfYSomXVim7uZYhgP76uyRpecCkQWk6lbRzl9dp
	 1hZYn+5xrQEg+QJbTL8QupWsJtj7++b0Beaz/eY88P7pBSR+AtraumSxCgEKFCqdZAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550098;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=G5xlMYkct06kipHLXjiNexGqETYpGtx6m9lzlA02dzU=;
	b=OmQcefoh+Wi6W37LdUxQ1f+Dgnn+RC58mo8XrQWJujb1tRhlzwUYwrHgRfJoCbH882gx
	 Kj3iC7SkuKA9RkInehWazUUU7xOtMrD3vjpfnQGIFhuqitOEp0viSq8pMtdvqMZ2ssLG6
	 sIQtQrfu1VoWYdkMAnGV7VlU9n2XApSz+plP3XF7uU0wIzDfooOtTbIoDe+ZniQdUQ4yJ
	 1sySiwCh/CFutBm0biyFrmoAqBlAEcnqT6oRLi1uf8Zzn/1NXYaVPdZXivtyd83tWaU5L
	 glQ2yBYOp33cjisjIccTwD9dJbJZdEN5LcCbNkRyPzVZhaH4KOUH6PNF4/F3UK48bsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUfQel+f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25CD1606A31F
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 13:14:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUfQel+f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C05D71F000DA;
	Tue, 29 Dec 2026 13:14:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798550098;
	bh=G5xlMYkct06kipHLXjiNexGqETYpGtx6m9lzlA02dzU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=aUfQel+fQMuk0TaNtbIc+HIDAtrdgf6ybgf3qSWVpMUdi/aFMPu+5c5sCrVgDilZz
	 A310H8QYBVQcNe7o3Y39ynFlVBehpjCoGQDBoUQpRuJvfvgT4cP5hwt2ByGC5xyNG1
	 x5EXScQzY5QDfOzrkHAwOLdTNZkVtEGUHkYfmSWipb4JpPZnzcYh+9NEqsjJdgxGFT
	 anz5OBepiZ0OFqunPDrX/MdhzMgTxIig7KXc0cmlZbk0eZ0GJlFl7ruAdMEpwI94D0
	 nCqvvZ8oM6lPXVhMfeq6o6sQi39Et/b7hVnwe0nV+mUi9SD4cggqB44rUveBJASBx6
	 zm0/M/clp9lkw==
Date: Tue, 29 Dec 2026 13:14:51 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Vadim Fedorenko <vadim.fedorenko@linux.dev>
Cc: Roan van Dijk <roan@protonic.nl>, David Lechner <dlechner@baylibre.com>,
 Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko
 <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v3] iio: chemical: scd4x: cache measurements to improve
 performance
Message-ID: <20261229131451.434fc7ba@jic23-hlaptop>
In-Reply-To: <20261228213317.32187-1-vadim.fedorenko@linux.dev>
References: <20261228213317.32187-1-vadim.fedorenko@linux.dev>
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

On Mon, 28 Dec 2026 21:33:17 +0000
Vadim Fedorenko <vadim.fedorenko@linux.dev> wrote:

> SCD4x sensors cannot update measurement values immediately, and it takes
> up to 15 seconds to sequentially read all 3 values. Actually, the sensor
> returns all values in one command, but only 1 value is consumed at once.
> 
> Cache all values for 15 seconds to avoid extensive readings. The basic
> usecase is to report last measurements to sequential reads of channels.
Why 15 given you can now read in 5 seconds? (Sashiko pointed me at that!)

> 
> Signed-off-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
> ---

There should be a change log here. Reply to this email to provide one
rather than resending.

One comment inline + a bunch of stuff from sashiko
https://sashiko.dev/#/patchset/20261228213317.32187-1-vadim.fedorenko%40linux.dev

Beware of the locking suggestion. Setting a flag that indicates invalid
data as suggested for the other case below would be simpler.




>  drivers/iio/chemical/scd4x.c | 26 +++++++++++++++++++++++++-
>  1 file changed, 25 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/iio/chemical/scd4x.c b/drivers/iio/chemical/scd4x.c
> index 23a326fb62a7..6db8b648d049 100644
> --- a/drivers/iio/chemical/scd4x.c
> +++ b/drivers/iio/chemical/scd4x.c
> @@ -28,6 +28,7 @@
>  #include <linux/string.h>
>  #include <linux/sysfs.h>
>  #include <linux/types.h>
> +#include <linux/timekeeping.h>
>  
>  #define SCD4X_CRC8_POLYNOMIAL 0x31
>  #define SCD4X_TIMEOUT_ERR 1000
> @@ -68,6 +69,9 @@ struct scd4x_state {
>  	/* maintain access to device, to prevent concurrent reads/writes */
>  	struct mutex lock;
>  	struct regulator *vdd;
> +	/* time of last readings in jiffies */
> +	ktime_t readings_time;
> +	u16 buf[3];
>  };
>  
>  DECLARE_CRC8_TABLE(scd4x_crc8_table);
> @@ -114,6 +118,9 @@ static int scd4x_send_command(struct scd4x_state *state, enum scd4x_cmd cmd)
>  
>  		/* execution time for stopping measurement */
>  		msleep_interruptible(500);
> +	} else {
> +		/* invalidate cached values on stop/start measurements */
> +		state->readings_time = ns_to_ktime(0);
>  	}
>  
>  	put_unaligned_be16(cmd, buf);
> @@ -317,13 +324,29 @@ static int scd4x_wait_meas_poll(struct scd4x_state *state)
>  
>  static int scd4x_read_poll(struct scd4x_state *state, uint16_t *buf)
>  {
> +	ktime_t readings_stale;
>  	int ret;
>  
> +	readings_stale = state->readings_time ?
> +			 ktime_add_ms(state->readings_time, 15000) : 0;
> +	if (ktime_after(readings_stale, ktime_get_boottime())) {
> +		memcpy(buf, state->buf, sizeof(state->buf));
> +		return 0;
> +	}
> +
>  	ret = scd4x_wait_meas_poll(state);
>  	if (ret)
>  		return ret;
>  
> -	return scd4x_read_meas(state, buf);
> +	ret = scd4x_read_meas(state, state->buf);
> +	if (ret)
> +		return ret;
> +
> +	state->readings_time = ktime_get_boottime();
> +	memcpy(buf, state->buf, sizeof(state->buf));
> +
> +	return 0;
> +
>  }
>  
>  static int scd4x_read_channel(struct scd4x_state *state, int chan)
> @@ -672,6 +695,7 @@ static irqreturn_t scd4x_trigger_handler(int irq, void *p)
>  	int ret;
>  
>  	mutex_lock(&state->lock);
> +	state->readings_time = ns_to_ktime(0);

Why?  + in theory time 0 might occur, so this isn't a good way to indicate
invalid timestamp.  I'd add a flag alongside the timestamp for that.


>  	ret = scd4x_read_poll(state, scan.data);
>  	mutex_unlock(&state->lock);
>  	if (ret)

