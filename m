Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796602480;
	b=SNoKmY335ySCtBdAziZE13mJbX5nrMP9egzSGaWqrnRJx6q9h5bWDuFwXFUMcR6vZSYG
	 jeBW/CuJbO9IA4dffkzX0Ri8lcalZ+LD9cyVe51j1O0oQRcv4+1/DyrhpuJBOHGNFh0iC
	 JdyWkQkn+3Rnavm1ApjGQpG/Oj0EYnP8gGD+MJpBwKOfhimQnF19w6Z+TiK/mqn1mcSkw
	 GBMETXKiZtKEQHTuIrGpG5LXf+ISiwh7G/G3hwKqLbdq7UJxuqacETiU5+QdJE3ybfxTL
	 d7+GEFpXuG+W1C9J8fDMqSQHVn163aiKwsFY2spyFq+8LmhnwWoaj9eJIYCXVPJfudA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796602480;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=c4sMz+JfZ00QLWS+OwGD8nEr4bU8i3yfOqjjmYDVhww=;
	b=ZSwwXPYoE15UwXYW6/OoKiD9Zci9mSv5XMlYYsbFSnLvbgcvA+47cICIemYNj6svVUUG
	 tyt2tr8pFKTxK1NXH30kettvKa6kWAIenjb1szcBtaqR/QDjOJo5ocQWTpP9smszcHede
	 k6NIWh4KiPU3X4/Mwtu1wX8oLgZCzJPwgPXLXbItd+WSN8FXPI+lD3quDfyG22wVoqckQ
	 J1X1WDZ4I2d6w9nm8HNCSZCzHOn3qki43btAq4cRT14dkuOqOsgrEhbtAUkvSCiBhStCJ
	 7h2uh+FFlf8M/vguvfdPnkhQ5yvcbNJ074ScQA5adNbSjqsLxjANRSog77S8rxDIIyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eFCRsKDv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43554606A31F
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 00:14:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eFCRsKDv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFFC41F0093B;
	Mon,  7 Dec 2026 00:14:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796602479;
	bh=c4sMz+JfZ00QLWS+OwGD8nEr4bU8i3yfOqjjmYDVhww=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=eFCRsKDvAT6s/Dnsk0s2Fxe1fI+DdyN1pUOqiEmbPVT/eNxQjjCAvH0UtFQEg7Rt8
	 FyQ1TiqNsNSF0Et2WUQc20OHox93zgfLOiM+e6pnEAwWGzd2NPP3rTumstXLXP80aU
	 fvbux3l6RoTvdRl1L5FDRulq2JRpD5z/GazT+lWqbwVxbID39vyVm3Uy8tsaTi6FQw
	 NymUflkBL3iIpOSnpV18yZgVRIlw2mb4onynIT8qWt/UW1U/23a75SGb/cOByNGDfA
	 R1dK7YLgW8TbYFraYHITj6Z+zB/QVDgkhSfn+MVvP6BJ2CEJ8J13DQDDvV4S1nxBUX
	 nqWLmmLGXZURQ==
Date: Mon, 7 Dec 2026 00:14:34 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Cc: maoyixie.tju@gmail.com, Lothar Rubusch <l.rubusch@gmail.com>,
 linux-iio@vger.kernel.org, David Lechner <dlechner@baylibre.com>,
 linux@analog.com, Andy Shevchenko <andy@kernel.org>, Michael Hennerich
 <Michael.Hennerich@analog.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>
Subject: Re: [PATCH] iio: accel: adxl345: prevent FIFO buffer overflow in
 adxl345_fifo_transfer()
Message-ID: <20261207001434.08af1352@jic23-hlaptop>
In-Reply-To: <20261206-adxl345-fifo-entries-v1-1-eb78a5a685d2@gmail.com>
References: <20261206-adxl345-fifo-entries-v1-1-eb78a5a685d2@gmail.com>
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

On Sun, 06 Dec 2026 01:03:39 +0800
Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org> wrote:

> From: Maoyi Xie <maoyixie.tju@gmail.com>
> 
> adxl345_get_samples() returns the 6-bit entries field of FIFO_STATUS.
> adxl345_fifo_transfer() then reads that many samples of three axes into
> fifo_buf. The data sheet says that up to 33 entries are available, 32 in
> the FIFO and one at the output filter. Because of missing parentheses,
> fifo_buf has 97 elements instead of 99. Reading 33 samples writes four
> bytes past it. A count above 33 needs a chip or bus that returns a value
> it should not.
> 
> Size fifo_buf for 33 samples and return -EIO for a larger count, as was
> done for adxl313 [1].
> 
> [1] https://lore.kernel.org/all/20261123075122.373060-3-lee@kernel.org/
> 
> Fixes: cf04212d1fe7 ("iio: accel: adxl345: add FIFO with watermark events")
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
Applied, with the link changed to a Link: tag with the #[1] after
to associate it with the text.

Thanks,

Jonathan

> ---
> Found with a CodeQL-based static analysis tool that we are developing.
> Reproduced in a userspace harness under ASan. Not tested on hardware.
> 
> The entries field may only count the 32 entries stored in the FIFO. If
> so, this is hardening only.
> 
> I used an LLM to help write the harness and this patch.
> ---
>  drivers/iio/accel/adxl345_core.c | 9 +++++++--
>  1 file changed, 7 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iio/accel/adxl345_core.c b/drivers/iio/accel/adxl345_core.c
> index bbefe3aa5ed4..dccb1b3745cd 100644
> --- a/drivers/iio/accel/adxl345_core.c
> +++ b/drivers/iio/accel/adxl345_core.c
> @@ -203,7 +203,7 @@ struct adxl345_state {
>  	u32 tap_latent_us;
>  	u32 tap_window_us;
>  
> -	__le16 fifo_buf[ADXL345_DIRS * ADXL345_FIFO_SIZE + 1] __aligned(IIO_DMA_MINALIGN);
> +	__le16 fifo_buf[ADXL345_DIRS * (ADXL345_FIFO_SIZE + 1)] __aligned(IIO_DMA_MINALIGN);
>  };
>  
>  static const struct iio_event_spec adxl345_events[] = {
> @@ -1599,7 +1599,12 @@ static int adxl345_get_samples(struct adxl345_state *st)
>  	if (ret)
>  		return ret;
>  
> -	return FIELD_GET(ADXL345_REG_FIFO_STATUS_MSK, regval);
> +	/* 32 FIFO entries plus 1 entry at the output filter */
> +	ret = FIELD_GET(ADXL345_REG_FIFO_STATUS_MSK, regval);
> +	if (ret > ADXL345_FIFO_SIZE + 1)
> +		return -EIO;
> +
> +	return ret;
>  }
>  
>  /**
> 
> ---
> base-commit: fba506008a5b548ad2708bc2765a039cb00a47ab
> change-id: 20261206-adxl345-fifo-entries-ce6c531f3292
> 
> Best regards,

