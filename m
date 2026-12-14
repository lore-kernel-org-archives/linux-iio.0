Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797213161;
	b=EPj+zpUtw4ICszFH/JdURmuRl2b/xzLWhEpCMGa70BhG4AeHoKgzllNOjcfwekAvzyvG
	 71vBvmlYAKF3CjtCySHoRWASXlhlzh5RK9fHpTNEG0OD5USQV9t8ivzTGVWSxlPM6k2wD
	 GkdoO4MCc8vlje0ogHUElIHnubU8JqBAAuCqnTNRNOZHeK05qbp/MS82D1i9P3dBmseQs
	 aepbkDsYFxbM0CAB1QSvj2Rs2/UnerZ9M0zUkxLYDm5cFOiwu30NWH0xwihqZJAmYFuRr
	 Xw0OQOeV83qbY0RlQfG2eCXe83r9cEQNlZmog75sh04v/riBOjMfDt7TDyiO/+iS8Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797213161;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=H6SCVMxaeTOOeIw+shqlb8xbfwYz4CCb+cfVcPQl2IA=;
	b=hb3lpcCOf9p7jiSrVjqyweqSEB1/urrdE6Al5lsSuB/bK6yBpLKJm0kMuswtygzKkXU3
	 ijRV/K2IJPXasnPvUjvJEtXdVAKOkNuVOCrQU3p30lLJC8Rr05jNyd8RzYUmjGYDrrwoH
	 4mtdG+vzEpcKccX3DWzwgK8oSS64TQGzMIq13BC3Lgeme6hEpVaRVJ3NbMOXV0IEI4+x7
	 WycDW7yaJcOtqlTmg1oREWjXLj6Q+SAYmELBSgLMolAyhiOlUZ5Oz7QCNrNW4HxR81JMS
	 T2FVLS6EXRSt2s+88hS3U+Hq7NiMO5j5c2KAntFTNzqFeZQNRPlJp5lyZwi3e3qCuMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8MSzgoN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CC07606A31D;
	Mon, 14 Dec 2026 01:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8MSzgoN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 996D11F00936;
	Mon, 14 Dec 2026 01:52:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797213161;
	bh=H6SCVMxaeTOOeIw+shqlb8xbfwYz4CCb+cfVcPQl2IA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Y8MSzgoNwuN3QR1UO1NsV8R8ooVRmbFqwkPzDhTTwdeuPvgtw+YycT8NpyF0TQPkP
	 IqfSX8YHReqcUMhenpO2gWuQLgeXZF2QsygcCkptMackhTFZxczI/oSn7095C28+8o
	 4cuqWR1bPEqB3imnvD9oGWhDrH//RbTySK6CvdFojOTygLTFep2Fi/BuCA8xbTT1s8
	 3gFQ7Z5iAJt9fu3KpCx0rdoSzpqHAcheBvs8cfjJusRz1q1j8NP6wI3aG/cUKaOstF
	 Tx5TOTnYESQ9W2XDinkqQAj/PdpCvuvyMotBtAFdQGm9PtOgOtiF0v6jREQNRAo+uU
	 ydX/0B3xq4kTQ==
Date: Mon, 14 Dec 2026 01:52:34 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 linux-iio@vger.kernel.org, petre.rodan@subdimension.ro,
 stable@vger.kernel.org
Subject: Re: [PATCH] iio: accel: bma220: notify trigger when reading data
 fails
Message-ID: <20261214015234.31a429e0@jic23-hlaptop>
In-Reply-To: <20261213104937.232440-1-vineet789thakran@gmail.com>
References: <20261213104937.232440-1-vineet789thakran@gmail.com>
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

On Sun, 13 Dec 2026 10:49:37 +0000
Vineet Thakran <vineet789thakran@gmail.com> wrote:

> If regmap_bulk_read() fails, bma220_trigger_handler() returns IRQ_NONE
> without calling iio_trigger_notify_done(). The trigger's use_count then
> never drops back to zero, so iio_trigger_poll() and
> iio_trigger_poll_nested() ignore every later trigger event, and buffered
> capture stops after a single failed bus read.
> 
> Skip pushing the sample on error, but still notify the trigger and
> return IRQ_HANDLED, as the handler did before the conversion to regmap.
> 
> Fixes: 5c27f1332282 ("iio: accel: bma220: migrate to regmap API")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>

Some recent discussion (look for a thread with Matti and I)
There are advantages to returning IRQ_NONE.
We were also discussing more about when iio_trigger_notify_done
should be called (the case here falls into that discussion).

So I 'almost' agree with your fix, but not completely.

> ---
> 
> Notes:
>     This is the same bug as the vl6180 one fixed in
>     https://lore.kernel.org/linux-iio/20261129-messing-fixes3323-v1-3-f01aa73aa628@oss.qualcomm.com/
>     
>     Compile-tested only (W=1, sparse, checkpatch --strict); I don't have
>     BMA220 hardware.
> 
>  drivers/iio/accel/bma220_core.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/iio/accel/bma220_core.c b/drivers/iio/accel/bma220_core.c
> index 23eff578158c..f1855643d6ab 100644
> --- a/drivers/iio/accel/bma220_core.c
> +++ b/drivers/iio/accel/bma220_core.c
> @@ -235,10 +235,11 @@ static irqreturn_t bma220_trigger_handler(int irq, void *p)
>  			       &data->scan.chans,
>  			       sizeof(data->scan.chans));
>  	if (ret < 0)
> -		return IRQ_NONE;
> +		goto done;
>  
>  	iio_push_to_buffers_with_ts(indio_dev, &data->scan, sizeof(data->scan),
>  				    iio_get_time_ns(indio_dev));
> +done:
>  	iio_trigger_notify_done(indio_dev->trig);
>  
>  	return IRQ_HANDLED;
> 
> base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1

