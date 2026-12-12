Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797114480;
	b=BObUFT+JfyzpNhl1dBJpYKVnVgMr21V+q/DL5RwG8StU0Swz+cPYYwlMWWuNdIlfEM8b
	 +lvMT7xam5AJ830Ve1Ua9JaR0cdo99uMtFpqmIvi/QANycOhF/jkXKfTXQvA9JtlXANSQ
	 HONIUOWSBE85cGhP5UzDcaE8yozLcrV3sz7UapkmVOMn/TgzBMSS/w2yjtdCUktg2Ivw3
	 mR/jRzL5TxFkdoBid86prRp8WzUiugqBt1cnszYI589LDdIhv6F4Gb8SSkkdiQtVafd/B
	 B8YDlXnFwbMzsGuNc04IRtOT9fhhVMCWV0HyFqL+Wf/7H17Eh/5ewOGv4BOqrQTMQCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797114480;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nIXo+ueTDxAsRdBcPkjz9+f2LfMZKliTyUfR79rQwio=;
	b=OKDqMcte/7XnDTu2YVdiFtA+MBmkK/JK2j/pp7TK37HNc8FiVUxlJW+2kOQI7NTf1J7w
	 BfXRZo3pZX1LFBBVEjGx3vJr/SqR+/2dm/+PZQKXceYMWTCmXc5QeczKHxpeOcahFE32M
	 bGJG/nT+7ftHEZjUjz7cDk1o6vDPpvs1VTNKjmfb48XU1QiAj9FbqTomcqOaDioaR1V0t
	 ICBE08+jONcisj/QxqWEIJWS/fFixDRMnlaUZA4iLSnEIAJ974agjTUXz2TDlA8evN6yl
	 uH8y2l9iuCqzt8hwKENEPrjoSxeGZzP29VSzKXRurdbpf3TtfWVkjtPR3uxvSWbk1/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oYIUdj8t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F244606A31A;
	Sat, 12 Dec 2026 22:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oYIUdj8t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62BAB1F00936;
	Sat, 12 Dec 2026 22:27:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797114480;
	bh=nIXo+ueTDxAsRdBcPkjz9+f2LfMZKliTyUfR79rQwio=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=oYIUdj8t7fyAB4btsVuHfX95LlrcO0FvbEjaF1mjsEp6SO6YCuyakQhCbX0MizrYc
	 WTXouEYQmFFZN+wBFIRzwUNZlmVlEPu28K0dpn2QlCigpCnkOvVoAVEsGfAQQswVre
	 obKekuHJDhwtPvF4w8P0tihz1MAmokNYscBHw0p3V5r5yxxrOp25MQM2mdXds7U2eq
	 BiTqsiz8UjaLvPI5nmPP7fogtvgXkEaWoB86wte9Lv3V2k97x99Z5N0TRnk1UkAI0+
	 lzjfYZCo/s+Iwfr68R9V1tH4djKVnguygxZsWIPCTXM4L7Ge/P/K92ktEUyx7Btf1i
	 33zzs+WfrbrLg==
Date: Sat, 12 Dec 2026 22:27:54 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Arnav Kapoor <kapoorarnav43@gmail.com>
Cc: Ivan Mikhaylov <fr0st61te@gmail.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Andy Shevchenko
 <andriy.shevchenko@intel.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: proximity: vcnl3020: reject out-of-range threshold
 values
Message-ID: <20261212222754.16216a77@jic23-hlaptop>
In-Reply-To: <20261212214501.20923-1-kapoorarnav43@gmail.com>
References: <20261212214501.20923-1-kapoorarnav43@gmail.com>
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

On Sun, 13 Dec 2026 03:14:59 +0530
Arnav Kapoor <kapoorarnav43@gmail.com> wrote:

> vcnl3020_write_event() passes the threshold straight to cpu_to_be16(),
> which keeps only the low 16 bits. Writing 65536 sets the threshold to
> 0, 70000 sets it to 4464 and -1 sets it to 65535, and the write still
> succeeds. The truncation is the same on 32-bit and 64-bit.
> 
> Return -EINVAL for values outside the 16-bit range of the threshold
> registers.
> 
> Fixes: 3363fbbe19e5 ("iio: proximity: vcnl3020: add periodic mode")
> Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>

Sashiko raises the question of val2 being set but I'm not sure I care a
lot.

It will round down with exception of -0.9999999..0 which will clamp to zero.
That's not too bad, but perhaps it does make sense to block that as well
given we are getting fussier about wrapping in this patch.

> ---
> Compile-tested only (W=1, checkpatch --strict clean); I don't have
> VCNL3020 hardware.
> 
>  drivers/iio/proximity/vcnl3020.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/iio/proximity/vcnl3020.c b/drivers/iio/proximity/vcnl3020.c
> index 768870127ff8..8cdea357e1da 100644
> --- a/drivers/iio/proximity/vcnl3020.c
> +++ b/drivers/iio/proximity/vcnl3020.c
> @@ -10,6 +10,7 @@
>  #include <linux/delay.h>
>  #include <linux/regmap.h>
>  #include <linux/interrupt.h>
> +#include <linux/limits.h>
>  
>  #include <linux/iio/iio.h>
>  #include <linux/iio/events.h>
> @@ -330,6 +331,9 @@ static int vcnl3020_write_event(struct iio_dev *indio_dev,
>  	int rc;
>  	struct vcnl3020_data *data = iio_priv(indio_dev);
>  
> +	if (val < 0 || val > U16_MAX)
> +		return -EINVAL;
> +
>  	mutex_lock(&data->lock);
>  
>  	switch (info) {
> 
> base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9

