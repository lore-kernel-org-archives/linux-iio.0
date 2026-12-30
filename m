Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798658517;
	b=abFLNm0hmxFZ9g28wuLKPj2+i5WYcw50tvrem+AztFnrEUG+TdV3XaQ5NNHKehBJCRCT
	 rD7iE8GEktV9ZexypX+TQpkkLp+DYzFSLwJmRMXF7gBvUzzU7lZPlTpa0vnRj5d4SpIQu
	 N/rQl4xOU3pCJmuHolfZfhTkGQeeQ0LYf4xLyI8+NQqtRRC5g7LgSbUuzWWwmrntNT/SH
	 vf5WQQQIir4B/3GFVtJEWmziSe/Gh/UHT1vCEgLgf3yyov4i8Xd+NLl32uEfRTpMrJwtW
	 4jfu0ooqfXkrCyYJ20L5myjLRfsq9G4pr7eM0t08magBxBIEGmv0jXO3zFWYpPOY43w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658517;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=87DXCwb8WuuztLh0ZWdGDWVC2JQr9nAdatFrSspKA0I=;
	b=eBw2m78rfUpOi23nkIMHRzP82SQEDwS7gBcZUFrOkkcEf5IoDuMAseLD0FTS4uDkBZDO
	 xnj/dNDrPwSN5fKej/jK1iOriEZZJOEZFCoWVozl+Bp1qnGxJdwpyqcdH9T+gRkOMxfFy
	 QBMgd62J6VzJ//SLKKVKG+TS2luL5dGVkqFBnU7D1g2CzR4WPBWJtMmFwjMtW8uvPgHCm
	 vTIwq5jdYBK2ZuVwU0PP4rd7h9T/IouYtX+nVwq9hv7I/n3BVh0vA4/jiOr2J7cTQHNL5
	 dxAK3he1Cgp9/aTmqJlHn38p7Qvbv+k4Kv3QxUeNLMfYsv1Qeo6tfmeZ5+N4yQyGGpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="R/yp9QuS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 381EE606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 19:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R/yp9QuS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CD1D1F000DB;
	Wed, 30 Dec 2026 19:21:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798658517;
	bh=87DXCwb8WuuztLh0ZWdGDWVC2JQr9nAdatFrSspKA0I=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=R/yp9QuSnnWcrhGJHldBuOdqMJ512avg9sas5wjZnV9v1N84++1Wvjm/JNYorlqbt
	 eF6XFdoCgYh+uOiZWVvJUjlAq8erHpZvs8kEiPDkJSs1SXcO/P/5U9N/IIX42xtQe0
	 sPENAO6Qb5xIfyvZsLY3j72Wi+HVUoLPvHJ7LRrbJuHW6iuyEzBxEMrW9aLPRPhdim
	 WwURjphpQA9c/GoGAKID5IRNVozeBOD1lKkekysAuw9NQIqQlzqdH5c4sAfGUCt17n
	 xQX/CbNRtwmE5QGKshYXNsRYpe2wRn1US93wdL/qxhdfoyQM8PLRL0XJkpLWbPrVEJ
	 rjEdk/LhEsezg==
Date: Wed, 30 Dec 2026 19:21:49 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jeronimo Garcia via B4 Relay <devnull+garciaj.uk.gmail.com@kernel.org>
Cc: garciaj.uk@gmail.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Zhu Jun <zhujun2@cmss.chinamobile.com>, linux-iio@vger.kernel.org
Subject: Re: [PATCH] tools/iio: Fix memory leak of trig_dev_name in
 iio_generic_buffer
Message-ID: <20261230192149.610d04b7@jic23-hlaptop>
In-Reply-To: <20261220-iio-trig-leak-v1-1-9a8f6d7b3a05@gmail.com>
References: <20261220-iio-trig-leak-v1-1-9a8f6d7b3a05@gmail.com>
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

On Sun, 20 Dec 2026 15:19:53 +0000
Jeronimo Garcia via B4 Relay <devnull+garciaj.uk.gmail.com@kernel.org> wrote:

> From: Jeronimo Garcia <garciaj.uk@gmail.com>
> 
> When a trigger number is given, main() builds the trigger path with
> asprintf() and then allocates trigger_name with malloc(). If that
> malloc() fails, the code jumps to the error label without freeing
> trig_dev_name, so the string is leaked.
> 
> Free trig_dev_name before jumping to the error label.
> 
> I checked this by building the tool with AddressSanitizer and running it
> against a fake sysfs tree with the second malloc() of
> IIO_MAX_NAME_LENGTH forced to fail. Before the change LeakSanitizer
> reports a 25 byte leak from the asprintf() call, after the change it
> reports nothing.
> 
> Fixes: 3c6b818b097d ("tools/iio: Add memory allocation failure check for trigger_name")
> Signed-off-by: Jeronimo Garcia <garciaj.uk@gmail.com>
Applied to the testing branch of iio.git which means it's 7.6 material.

Good to cleanup up but I find it hard to care about a leak in the
tool that I hope is only used by driver developers or as inspiration for
those writing proper libraries!

Thanks,

Jonathan

> ---
>  tools/iio/iio_generic_buffer.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/tools/iio/iio_generic_buffer.c b/tools/iio/iio_generic_buffer.c
> index 000193612aad..78d0a29e04a1 100644
> --- a/tools/iio/iio_generic_buffer.c
> +++ b/tools/iio/iio_generic_buffer.c
> @@ -553,6 +553,7 @@ int main(int argc, char **argv)
>  		}
>  		trigger_name = malloc(IIO_MAX_NAME_LENGTH);
>  		if (!trigger_name) {
> +			free(trig_dev_name);
>  			ret = -ENOMEM;
>  			goto error;
>  		}
> 
> ---
> base-commit: 1e61db4fe7c354e8414e0ea90424301678ab0d41
> change-id: 20261220-iio-trig-leak-4e2f2fbe34d6
> 
> Best regards,
> --  
> Jeronimo Garcia <garciaj.uk@gmail.com>
> 
> 

