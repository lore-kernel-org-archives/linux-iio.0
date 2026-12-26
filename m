Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798269563;
	b=iq/bXWxtH6DPn6WwnuTF9GJ0Bf1B8AR950Xqd4XjFCiO+7BE0cH6dhpZ7mmHhGEBH/t1
	 QMM3J9Tuybs8uLEkfbdkCSFcjQGEzJIUaUNbHfoBTFAN1d1rqOiVmIDGQ0ZRdoftzfw8r
	 +BZn8XhDoPA155fU+a3utFCWAUFvf/Lq7gSXaHnCi31HR/LHujAdAak4JmorCK9wNLXRq
	 /22cOb6tQ4vk1BhQnFnnqLF55czS1mxOAGKs0GHeCEL65cm+O6xxb89A03vpToakIqRja
	 0btXZ3NMiw7/DNg8TTnKCUauq4EE4LRqseWLaEeB/siA3/EZQfKGC1skVgGzyxd5Flg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798269563;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3U6rqm/Vw5zjvJuZEKAdCn99qEtTXevFGPZIW72y210=;
	b=hovK7COdceY5AiqOuUvoMtJAxzKyV9AuuW9/mNKsrO8u8dRH36rIGACVVRn0p0VIHkul
	 JQXehyZWINPZyoEYfPhsOEbGK52k7CkK7Geoxmzf2w3wauyXyQEsEvOJeRLLOzwKZdsJ2
	 H9tcHPv1tgrIX8qmURJjivFU4mIgNJByB2dBh+I45+ecvQW/8ydfF4mMtDsfwjJW/7UZv
	 ZF5o0EXhvXDjO+XCsZbkbAB6EjYPvq8DNWh9bh6GwTrkvju6hZSCp4Vj9rrwOESZVv3vp
	 7OmsxLVDJTP3j51r7q2W3qT5PAsAQoSSgMtKW3b5oT/YL6pKWRhpgOvGGeFoshdUk7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=baM7RM9W;
	arc=none smtp.remote-ip=91.218.175.20
Received: from out-20.mta0.migadu.com (out-20.mta0.migadu.com [91.218.175.20])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E7FD606A31F
	for <linux-iio@vger.kernel.org>; Sat, 26 Dec 2026 07:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E7FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=baM7RM9W
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=LTUSheTdE4ylJUq60jPoIUH/7pSLMWjVZp2oWZyytJs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798269560; v=1; x=1798874360;
 b=baM7RM9WESOg6Jzsg9xMYzlFrqw5QTbZlp6DJXzERhVAtwk3/dfbS6zMERCfz3OkxxwiD1kc
 LoEbYE/VTZhvfAyTG52dpVD/PiyQHluw8fGnBUS1lSkaLsMxIZIT/CR2LsQLoJ67pw7FBb1bV2p
 PgfOa7DAgFPpe5Goug/p+4Ss=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7e77ca0a853200f3;
	Sat, 26 Dec 2026 07:19:20 +0000
X-Mizu-Trace-ID: 7e77ca0a853200f3
X-Migadu-Flow: FLOW_OUT
Date: Sat, 26 Dec 2026 07:19:16 +0000
From: Akhilesh Patil <akhilesh.patil@linux.dev>
To: Varun Singh <varun.singh10011@gmail.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
	andy@kernel.org, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: pressure: adp810: Fix sign of pressure and
 temperature readings
Message-ID: <20261226071916.GA1688444@u5ce4748bae3b54.ant.amazon.com>
References: <20261223162908.5716-1-varun.singh10011@gmail.com>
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
In-Reply-To: <20261223162908.5716-1-varun.singh10011@gmail.com>

On Wed, Dec 23, 2026 at 09:59:08PM +0530, Varun Singh wrote:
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

LGTM. Thanks for the fix.

Reviewed-by: Akhilesh Patil <akhilesh.patil@linux.dev>

>  			return IIO_VAL_INT;
>  		default:
>  			return -EINVAL;
> -- 
> 2.34.1
> 
