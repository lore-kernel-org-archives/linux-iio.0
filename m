Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045993;
	b=L9yVo/rfsfcBBS4ClczuhXIBPqFVSYGcYLHfpQZ23osoEVvbAXmTCQjJIfaghZQlw0BS
	 04leWhhEF+C11gd+rHlvy2d/IjkUTkoqHRgEUnBYfwkHY0osS9sYr3hQdhpmFl1q10YhR
	 QJDXhDTM55IxwWoSbyvLoG5L56ewIHKiILhPclyiArOazEOZBAjXRm04QCOXMm+2Ro1lx
	 BYvik5dinkNa2axJkZtjoAosW63nm2UVaZGidudQEmuPx8zfa0tAXRUOsIOMZrHVelIMT
	 a00cuSTxEnzE7I+O5wvmMUOYyjM08BpEIA1blPCI4f6fa8MwUSV2Hls7TFyGZg/EJVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045993;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=trKMNgbaC+yxi26W0tT4XaNMn6xgkwGtvs22OnPxlJ0=;
	b=a8G+m45iaDW3Tzd3+G6qdtenvWxPv3pMWvdbKNt01imvsJbHJTE/9eVf2i9tKTi5rtWu
	 Ggtui1x3weBgz+x7/wKchCqPcMY3fQQZeU4ccSA3+XH8yY4p+2Nu46CzKcIwguhNXwgbk
	 kDf0Am3L2JgfVyjlG2yWChF2vppphK2w//Oz/lbumLIsK/uuQ2FNeu2t9btklKQIVzMh4
	 BF9hmRSJyRhJboW14s/QgrII8g3DzgTtnpiEC4JP+wXINOdqJiXxxEGoWTHPs7lBxjdkD
	 M3+Lvy06hkrM+0UlHFTVP8E1YunRrtjgIj6EG3JbgM2uyHL94YvPoJvkicddZo267xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kxLcjqDf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F55606A33D;
	Wed, 23 Dec 2026 17:13:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kxLcjqDf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C94A01F000D9;
	Wed, 23 Dec 2026 17:13:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045993;
	bh=trKMNgbaC+yxi26W0tT4XaNMn6xgkwGtvs22OnPxlJ0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=kxLcjqDfvOwj080I0nXLC8WQgoFf8I0gwWynoPdgCZ3koVzs8khLnYKZfz19Nzh+d
	 Hs2vGoKn9azglW09Nzig5yPcw0Yub9mxHLliODTPHPTLEHozzsKRHfqBLJZhLDophz
	 wYoeZOETXL9GHhwc3/A34FiinMHtMUFMtzAsoXq6y337YHl8NKecDK3NHMHtnQikZg
	 t6JmdiXGJ8IK8lsbsrc7wDdQUXLuzNW1Aat3sRFtpHmBOX9c9JBB4CgpLPKhQbKMlP
	 WUJ9gNLl5In/rJsvid5r6xij6FdS2714f4g/nW4OJTqbIu5AX0eEblIqpvPQeDzfS9
	 vrIAYIwBeFTMQ==
Date: Wed, 23 Dec 2026 17:13:05 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Varun Singh <varun.singh10011@gmail.com>
Cc: akhilesh.patil@linux.dev, dlechner@baylibre.com, nuno.sa@analog.com,
 andy@kernel.org, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: pressure: adp810: Fix sign of pressure and
 temperature readings
Message-ID: <20261223171305.129cd276@jic23-hlaptop>
In-Reply-To: <20261223162908.5716-1-varun.singh10011@gmail.com>
References: <20261223162908.5716-1-varun.singh10011@gmail.com>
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

On Wed, 23 Dec 2026 21:59:08 +0530
Varun Singh <varun.singh10011@gmail.com> wrote:

> The ADP810 is a differential pressure sensor that returns pressure and
> temperature readings as signed 16-bit 2's complement values. But,
> the driver reads them as unsigned values, causing negative readings to
> appear as large positive numbers. For example, -10 Pa (raw -600) is
> reported as 64936.
> 
> Sign-extend both readings to handle negative values correctly.
> 
> Tested using an emulated ADP810 on User-Mode Linux, not on real
> hardware.
> 
> Fixes: bb578dd7a01e ("iio: pressure: adp810: Add driver for adp810 sensor")
> Signed-off-by: Varun Singh <varun.singh10011@gmail.com>
Looks correct to me. Will leave it on list for now though to give Akhilesh
time to take a look.

Thanks,

Jonathan

> ---
>  drivers/iio/pressure/adp810.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iio/pressure/adp810.c b/drivers/iio/pressure/adp810.c
> index 82aa433548d2..46eb215b74c2 100644
> --- a/drivers/iio/pressure/adp810.c
> +++ b/drivers/iio/pressure/adp810.c
> @@ -8,6 +8,7 @@
>   */
>  
>  #include <linux/array_size.h>
> +#include <linux/bitops.h>
>  #include <linux/cleanup.h>
>  #include <linux/crc8.h>
>  #include <linux/delay.h>
> @@ -125,10 +126,10 @@ static int adp810_read_raw(struct iio_dev *indio_dev,
>  	case IIO_CHAN_INFO_RAW:
>  		switch (chan->type) {
>  		case IIO_PRESSURE:
> -			*val = get_unaligned_be16(&buf.dp);
> +			*val = sign_extend32(get_unaligned_be16(&buf.dp), 15);
>  			return IIO_VAL_INT;
>  		case IIO_TEMP:
> -			*val = get_unaligned_be16(&buf.tmp);
> +			*val = sign_extend32(get_unaligned_be16(&buf.tmp), 15);
>  			return IIO_VAL_INT;
>  		default:
>  			return -EINVAL;

