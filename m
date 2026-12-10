Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915977;
	b=zhh30w222d/laIeyOQ4uNtAgypTbg8BhKkTQY9IA/QHDpd88eIH6W0hk+o5BY/Uu8/fF
	 LPHfBYPB0uOcc8OzltTSnMjQMaUC6B6W9ba7bhL5MxY3XUToj87jDXn5NY+pY4MdnTmb2
	 PrZFhhGQwbqIv6Z0TjS7tDLNAQJxlYuAT9na78dfO2FscYIcFBVhYDpnxZFTsDcX8ZWzB
	 EGwEkp03GpWmgd1h3BoX9MwwZ3mQ+WAhsSkZJD0dNQneqSqA6nCgZbmTYpdI78J1UvHo4
	 DiPpzt/4LkR+DwNLOWjO0xgMASj50F5aHI6SmBXv7SGiBAkeemBi+K/Tu60AMfE/CRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915977;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6mNyXO7eZ8eRz2gFcfX7skE0joNodXAvcQmVY6i9KBg=;
	b=WMkqdH+vHVEkYQDR+OYft6qE3IdshN6H1uAi92bAWVkJQrGfZSizRLzFIcws/dIreD35
	 gv4lwpSvIDo37FsIJCgqlDtcUP9HlHslLUIuc+2q7SH55pBZf8eVvlrJVJXc9c0gFMYog
	 55v/Wu3PfXsMhSS//AxyhMVVnODL+d6hFqhwobD9zkanhuEhDp/fC3T/GWxfUoqwDv+4f
	 qDVQ6mP9XaLkZl5Q8K0k5FH0C/K9QzeeVDo1rbOjFYxmGQYGSGo1pKycs/rRPm+NRu8+h
	 XsYvwmqlax0XyPUKLxfdwR7EC1eIv4/3Cc/mvZPlh515cycAzQGn+ATwKomAyzDRe0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SMgUZgYh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AEB4606A31A;
	Thu, 10 Dec 2026 15:19:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SMgUZgYh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EB691F00A06;
	Thu, 10 Dec 2026 15:19:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796915977;
	bh=6mNyXO7eZ8eRz2gFcfX7skE0joNodXAvcQmVY6i9KBg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=SMgUZgYh/hqiGSqiDb20KY+aQPHwSoiq7L4PCXnoW+Maw2zpW0Jb7eKQVS/plCnZs
	 xW9b7RnWSSZjlP01fYTdIK7mfF+cXLPTB4GDPAYlJoJTlfNSWrUjB1nZ5CAF1yenzL
	 i9tQ8eeyGBeyNM85TymnRs5JngZ4GICoIPTYxsvNMR7g0cS42Wry+JZq90p9l5eejO
	 dsvY/CcIOmqDP7fwdQ7Lc3QU8dGk+Rria9ugSzvM+t86l+H1B76okaH+3Hs84OX1pv
	 bB1YYJOl5NScsJhWJba+Juo3JGQj7U067A/y4CTCLyw4YXhGurpgLVMf2o4EJw3vlG
	 izavTP6ox58iw==
Message-ID: <2f53e053-357c-4387-9763-a6ae03fa210e@kernel.org>
Date: Thu, 10 Dec 2026 16:19:31 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v3 2/6] iio: chemical: sgp40: Add missing header files
To: Jaakko Koivisto <jmatko@utu.fi>, Andreas Klinger <ak@it-klinger.de>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261210133756.1122466-1-jmatko@utu.fi>
 <20261210133756.1122466-3-jmatko@utu.fi>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261210133756.1122466-3-jmatko@utu.fi>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 10-Dec-26 14:37, Jaakko Koivisto wrote:
> Include missing header files to conform with include what you use
> (IWYU) principle, and sort includes in alphabetic order. Missing
> headers identified with the help of iwyu-tool.
> 
> Signed-off-by: Jaakko Koivisto <jmatko@utu.fi>
> ---
>  drivers/iio/chemical/sgp40.c | 17 ++++++++++++++---
>  1 file changed, 14 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/iio/chemical/sgp40.c b/drivers/iio/chemical/sgp40.c
> index 3a239fb6847f..c9e5a9b24a00 100644
> --- a/drivers/iio/chemical/sgp40.c
> +++ b/drivers/iio/chemical/sgp40.c
> @@ -29,12 +29,23 @@
>   * by writing to the out values of temp and humidityrelative.
>   */
>  
> -#include <linux/delay.h>
> +#include <asm/byteorder.h>

Ideally asm/ headers should go after the linux/ headers and grouped
separately.

> +#include <linux/array_size.h>
> +#include <linux/bits.h>
> +#include <linux/compiler_attributes.h>

Don't need this one.

>  #include <linux/crc8.h>
> -#include <linux/module.h>
> -#include <linux/mutex.h>
> +#include <linux/delay.h>
> +#include <linux/dev_printk.h>
> +#include <linux/device-id/i2c.h>
> +#include <linux/device-id/of.h>

Up to you if you want to include these. The majority of IIO drivers just
rely on the specific bus header to include linux/device-id stuff.

The IWYU principle is a *little* bit loose when it comes to minuscule stuff.

-- 
Kind regards,
Joshua Crofts

