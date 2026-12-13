Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206269;
	b=1hNzXOiBrNR7luY5xvgm0XFqZfm71+2d6dyoJHV7u/Q6vfotYHRnqEysEPTBPX9xgYC+
	 N9qeOUlENuji2ROagDudbgLUTXUHSy5Xnm90Zzswj8V2ZQi5T2fHoauetdrRBP3yKf1uA
	 Ir/UnBrIZYqPIxywB9LgUEnAuKywcdiFca8rv0CkgZ1OZhcXW49vX6APumatgR14hGRzM
	 7XsBnxG0cX+TeHl9hnXLyLT/uRd/bhDU8IA1gQxrxQTxOzya196IkMwagEUg4/mrNBqbD
	 yjVyqnD3upQs2+qHNrcH0BZednVmXL5djGuG1L0fnRnzjhiSyLXSkARQzxjLjYhr44w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206269;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2iEM4YOTl5uoKUTHHWYkLesgNdb97Y+ParscXnsV3+0=;
	b=M2bzI3kz4B6ExNAUa6GFezUTRIv8c5hVJv6UpuWbTrWfeN2D2xlDUvXzd1qtQu85QXuU
	 C27FUbAKJzYUs8jE74iSNm5Rg8fASL04b8/byKYBJqwKnO+6gJQYWRzLBSWZG6+NwgHUz
	 M/3SSX96ZeucBF/3cKQHjYmJMsG14X4cobkQX3vrbzFGW0ZnNjI2B2XllPaYjxf01Q44P
	 z9OISMSz6WCQcnnPmDB/bMFS6e3cyibh4K4HaR7+qOYkoMPx5WSnUT4h7zqTzlF0JqRMA
	 0Tv/IOfw9jbr8k81fxQvcBjPakbJ/K66aPjellKONnQxkk+vP9FCgXhkzknKukPQ7QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmrr0QuD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2661606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 23:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmrr0QuD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 706281F01562;
	Sun, 13 Dec 2026 23:57:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206269;
	bh=2iEM4YOTl5uoKUTHHWYkLesgNdb97Y+ParscXnsV3+0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jmrr0QuDMRRuwNsQdxkvS0kup7MGD+b4oBwHocpaKnLhCg0EmQv8Odp8yy5ZlgJg1
	 OX5ajUuPfsrbbMyKp1ijYdtvQF1oFUdfV+gLGmD/ySO7VsquCrrg+PCXH8y6cYcfWW
	 tl1I1wkmpndfc84H/57yaAGOOUfsBpz8bt9/58v6MT96UNOXTzl3wDu3Ik0BeC35Y8
	 pfgOZ+8ka0YYKMbA3cSs/GYGgdT+HztB+JZbKpB2bCQr6pwfFlJOBVTFbDUsHVq3Ke
	 XlvMjPtpKaVqfomm57NAF9LNf1GargMR/3f7CEOGXqigeqqxjkA9grzdzJCXqKdTx2
	 nu7osz77XYUIw==
Date: Sun, 13 Dec 2026 23:57:42 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Cc: weidongw@illinois.edu, Crt Mori <cmo@melexis.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: temperature: mlx90632: Reject zero emissivity
Message-ID: <20261213235742.1d0f72b2@jic23-hlaptop>
In-Reply-To: <20261213-kbug-l2491-v1-1-142eceb8bbe1@illinois.edu>
References: <20261213-kbug-l2491-v1-1-142eceb8bbe1@illinois.edu>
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

On Sun, 13 Dec 2026 17:49:38 -0600
Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org> wrote:

> From: Weidong Wang <weidongw@illinois.edu>
> 
> mlx90632_write_raw() accepts emissivity values below 0.001, which are
> stored as 0. The object temperature calculation then divides by a
> value proportional to the emissivity, so the next object temperature
> read triggers a divide by zero and an oops.
> 
> Reject emissivity values that would be stored as 0.
> 
> Found by a static analysis tool.
> 
> Fixes: c87742abfc80 ("iio: temperature: Adding support for MLX90632")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>
> ---
> The fix and the changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
> 
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=1):
>   drivers/iio/temperature/mlx90632.o; no new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---
>  drivers/iio/temperature/mlx90632.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iio/temperature/mlx90632.c b/drivers/iio/temperature/mlx90632.c
> index 74ae36f74e8b..4ddce22046bf 100644
> --- a/drivers/iio/temperature/mlx90632.c
> +++ b/drivers/iio/temperature/mlx90632.c
> @@ -1058,9 +1058,9 @@ static int mlx90632_write_raw(struct iio_dev *indio_dev,
>  
>  	switch (mask) {
>  	case IIO_CHAN_INFO_CALIBEMISSIVITY:
> -		/* Confirm we are within 0 and 1.0 */
> +		/* Confirm we are within 0.001 and 1.0, zero is used as divisor */

Fix is fine, but the part of this comment about 'zero is used as a divisor'
is the opposite sense of the rest of the comment which is the 'good range'.

So that needs a rewording.

>  		if (val < 0 || val2 < 0 || val > 1 ||
> -		    (val == 1 && val2 != 0))
> +		    (val == 1 && val2 != 0) || (val == 0 && val2 < 1000))
>  			return -EINVAL;
>  		data->emissivity = val * 1000 + val2 / 1000;
>  		return 0;
> 
> ---
> base-commit: 440601bacbd62b066707d2ed517be311be9874d0
> change-id: 20261213-kbug-l2491-2e0b14a70c19
> 
> Best regards,
> --  
> Weidong Wang <weidongw@illinois.edu>
> 
> 

