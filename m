Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554758;
	b=wNqQSrCYwJwJEfwu5xkeT7z+e01ynsIW3U9nDWxHHbA/YD7W/BSSj6oI8VTemmLaRwrR
	 weHzhWFdPZNhNCQL8J5losHOkaeD+FmUbl0sdBRimspOpX0fC0z4Uj1kaizrims1B6zrD
	 oZhZa6hnhBUW3ERYpMppdY9goP2Ue/1qC5upbAN5LuvgQ98eO0ltNpvNdrNLiqz5ajQT1
	 TN/PvTxLNCwppXT53RfCSAJWWUlALDTRAjynrEjzE/+OW8y2zN6DyEl6kTEE4gGM3fzzb
	 xxP4XcZzoaNUZgN9YcQf+Bg+I6Q8oidW7P4KzCsVzYdJmUnI9TZVrchBmZ6nPbHhfVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554758;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bDAPJed4HX/6pk4zFpvKMSI03APEAa2DDQ+qWkkexRg=;
	b=PsxnRiKgVw5KUP2lr6ljjxrriB6YfdxzsuItcbTyAH8gbUN7+bExNkDnrzwBvpn5B65h
	 /uik1Ww9xk8KwE0W8wFdG3dzpFIAA3fNBm7u3KE2LyrtkPPm50kRKFNNyh9JagMVABoQI
	 GyKa1nrPtjTqXWmWwLxil5fTt9YtZY3WtpbNnRNpc/VaSQlnG8fLdtzucZrd1e/h0+NgI
	 nT4jT40NzYE2sM+QOruyYA7zyE6Ceiqlbv38tI8EgPOhDxz3DFYDg+SCp9APHcmxzodVs
	 awhN1HCXI2tfcLlxhTSHonZZXrAnDIYssqCK/IG3/7BpxML618bbdbHV+i01crnl26g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0NJS4dq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E638C606A31F;
	Tue, 29 Dec 2026 14:32:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0NJS4dq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 673D41F000D9;
	Tue, 29 Dec 2026 14:32:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798554757;
	bh=bDAPJed4HX/6pk4zFpvKMSI03APEAa2DDQ+qWkkexRg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=C0NJS4dq+OA6qUgbaSpV972gvfZKxOFQImJYn7lkkkU2ywxUNzceBSx7ezt2fqRNB
	 W/LN4As7Vcl55xLkBbVWEku6PfwufDMEPvZw7k1HthJD0bnkVpmQQUvO2MyXnsO/uF
	 muzxHKsnZk61pmbE3kKRCTlD9z0d4Lv9JSdIFdAONQh7b5AhEokt26vzcpcfUVh6No
	 NWizZfO7vrJ+WqLv/alGkvEfIQwnCsC68Z7pWXbojQmwrgzp+IQPjxZREab9H8hZuL
	 v6K+EvEbEI0kuX0iZUjB0zi0aXesyYPV6dhlgfSivO4LlC2OL5bIHustfqSyiUY7AA
	 pNOQFLyOev2Xw==
Date: Tue, 29 Dec 2026 14:32:28 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Keqin Zhang <2024302183046@whu.edu.cn>
Cc: Matti Vaittinen <mazziesaccount@gmail.com>, David Lechner
 <dlechner@baylibre.com>, "Nuno =?UTF-8?B?U8Oh?=" <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: accel: kionix-kx022a: disable IRQ outside
 data->mutex in kx022a_fifo_flush()
Message-ID: <20261229143228.2d6822c2@jic23-hlaptop>
In-Reply-To: <179788996581.243262.16158307742188111027@whu.edu.cn>
References: <179788996581.243262.16158307742188111027@whu.edu.cn>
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

On Tue, 22 Dec 2026 05:52:45 +0800
Keqin Zhang <2024302183046@whu.edu.cn> wrote:

> kx022a_fifo_flush() acquires data->mutex and calls
> __kx022a_fifo_flush(..., false), which calls disable_irq(data->irq)
> while still holding data->mutex.  Meanwhile, the threaded IRQ handler
> kx022a_irq_thread_handler() acquires data->mutex at entry.  If the IRQ
> thread is running concurrently with a userspace FIFO flush,
> disable_irq() waits for kx022a_irq_thread_handler() to finish while the
> IRQ thread blocks on data->mutex, causing a deadlock.
> 
> Move disable_irq(data->irq) before mutex_lock(&data->mutex) and
> enable_irq(data->irq) after mutex_unlock(&data->mutex) in
> kx022a_fifo_flush().  This preserves synchronization with hardirq
> timestamp updates while avoiding the deadlock.
> 
> Fixes: 7c1d1677b322 ("iio: accel: Support Kionix/ROHM KX022A accelerometer")
> Cc: stable@vger.kernel.org
> Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
> ---
> Hi maintainers,
> 
> I noticed this potential deadlock while reviewing the code paths on
> v7.4-rc4 and would appreciate your review on this minimal fix.  Please
> let me know if you prefer a different locking order or any adjustments
> to the commit message or Fixes tag.
There is indeed a bug here.

Sashiko calls out that there are additional complexities in the flow though.
https://sashiko.dev/#/patchset/179788996581.243262.16158307742188111027%40whu.edu.cn

The suggestion to shortcut the flush of the hwfifo when it isn't in use
seems sensible to me. We don't mind if there are race conditions around switching
mode (unlikely to be hit in practice and it shouldn't break anything to briefly disable
the interrupt?) but good to avoid doing it under normal use of dataready.
 
i.e. add a check on iio_device_get_current_mode(idev) ==
INDIO_BUFFER_TRIGGERED to the kx022a_fifo_flush() before doing anything at all.

Makes me wonder how many other drivers that do optional use of fifo could do
with a similar short cut to avoid unnecessary chatting to the device when the
fifo is always empty.

Jonathan

> 
> Thank you very much for your time and review.
> 
> Best regards,
> Keqin Zhang
> 
>  drivers/iio/accel/kionix-kx022a.c | 30 +++++++++---------------------
>  1 file changed, 9 insertions(+), 21 deletions(-)
> 
> diff --git a/drivers/iio/accel/kionix-kx022a.c b/drivers/iio/accel/kionix-kx022a.c
> index add89512af79..142f1a938524 100644
> --- a/drivers/iio/accel/kionix-kx022a.c
> +++ b/drivers/iio/accel/kionix-kx022a.c
> @@ -782,7 +782,6 @@ static int __kx022a_fifo_flush(struct iio_dev *idev, unsigned int samples,
>  	struct kx022a_data *data = iio_priv(idev);
>  	uint64_t sample_period;
>  	int count, fifo_bytes;
> -	bool renable = false;
>  	int64_t tstamp;
>  	int ret, i;
>  
> @@ -804,18 +803,6 @@ static int __kx022a_fifo_flush(struct iio_dev *idev, unsigned int samples,
>  	 * case is at most one sample period.
>  	 */
>  	if (!irq) {
> -		/*
> -		 * We need to have the IRQ disabled or we risk of messing-up
> -		 * the timestamps. If we are ran from IRQ, then the
> -		 * IRQF_ONESHOT has us covered - but if we are ran by the
> -		 * user-space read we need to disable the IRQ to be on a safe
> -		 * side. We do this using synchronous disable so that if the
> -		 * IRQ thread is being ran on other CPU we wait for it to be
> -		 * finished.
> -		 */
> -		disable_irq(data->irq);
> -		renable = true;
> -
>  		data->old_timestamp = data->timestamp;
>  		data->timestamp = iio_get_time_ns(idev);
>  	}
> @@ -853,7 +840,7 @@ static int __kx022a_fifo_flush(struct iio_dev *idev, unsigned int samples,
>  	ret = regmap_noinc_read(data->regmap, data->chip_info->buf_read,
>  				data->fifo_buffer, fifo_bytes);
>  	if (ret)
> -		goto renable_out;
> +		return ret;
>  
>  	for (i = 0; i < count; i++) {
>  		__le16 *sam = &data->fifo_buffer[i * 3];
> @@ -870,13 +857,7 @@ static int __kx022a_fifo_flush(struct iio_dev *idev, unsigned int samples,
>  		tstamp += sample_period;
>  	}
>  
> -	ret = count;
> -
> -renable_out:
> -	if (renable)
> -		enable_irq(data->irq);
> -
> -	return ret;
> +	return count;
>  }
>  
>  static int kx022a_fifo_flush(struct iio_dev *idev, unsigned int samples)
> @@ -884,9 +865,16 @@ static int kx022a_fifo_flush(struct iio_dev *idev, unsigned int samples)
>  	struct kx022a_data *data = iio_priv(idev);
>  	int ret;
>  
> +	/*
> +	 * Disable the IRQ before acquiring data->mutex so we neither race with
> +	 * hardirq timestamp updates nor deadlock with kx022a_irq_thread_handler()
> +	 * waiting on data->mutex.
> +	 */
> +	disable_irq(data->irq);
>  	mutex_lock(&data->mutex);
>  	ret = __kx022a_fifo_flush(idev, samples, false);
>  	mutex_unlock(&data->mutex);
> +	enable_irq(data->irq);
>  
>  	return ret;
>  }
> 
> base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046

