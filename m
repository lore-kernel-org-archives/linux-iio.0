Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036302;
	b=je+bZKZvvv2ZxIe9y9hGyXOs+8aWWGLkjiYkh11zTdLPOXhEaIjxSIWpZVJOEJqchF44
	 OdLiAWSVbS4c9FFLmd3XYt5l/f9sAhbYacVmFMF3mxe06LZ3NpvNrl+TfCk5IwMisvlLL
	 py5rlZbye476B23bxZXmbkIOWfVq4Y3hKu5ItUgRF3cP19m0m3Ob4kDlc6SdlfhGJ/QOF
	 8QBD+SKy7xd8yccnOAtK0I69OOFD/BxUg2m+zDrKU7dtlHJYuMt9gf1lK1Fqf85u4O0s7
	 MCqbPmWLcWfopRHfpLIh96Ce3XqWRKkPoW+en+LaKyK4HSqfwX1DAEB7xpmrvtfrW0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036302;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CRlFsC+F+DlwEwhKyDop56LR6Q+YTax/qxW6c9MBp90=;
	b=h7PAOxlK9/BZ4A22M5qVEbf8ZB5E9b4TCg+TeQLuNNO6TpkdCfMRsDS3O54qlEstVQdO
	 ehEENsR5Ql17aV8XRzWEO+MeI5SkqUIxGAWQlE8GG16OvW7FTj0VwIaQN4W/Ron+V4uXa
	 YG2uekZSxTb7M5XORV4Er9BOC/gQt4Nh8VW10fKw9Mo8kTW4nWY3b8RXYI7iG7uqYnVO5
	 7uyz3EDXwb8Mxdmy4OyYiLP1qMnc6O1b/A3RiRoTsU5acSxjSzmaMdXzLMFarpq+76ce5
	 EBbURv2NkbaG+qBhlA604Zp8JExNPUPw/+rbgSTCFbDzJKkYfZd578dg1RoSi9APR0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LV25NHpP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D9A606A325;
	Sat, 12 Dec 2026 00:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LV25NHpP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 169CC1F00936;
	Sat, 12 Dec 2026 00:44:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797036302;
	bh=CRlFsC+F+DlwEwhKyDop56LR6Q+YTax/qxW6c9MBp90=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=LV25NHpPfnorZiyB0zBn1svY/udT3Pvn7XK1XdQAF5H3JJsb67ITuVC48nJ3h1zqs
	 y46O3rADIdtwDzY/AYjw16D3jhsl+4VTcB/uXsjeSzoh0l+zZZjlK13te4MuOIQ4gP
	 9WbFUYoC6sty4KUYvDMfljtkNvR38Bwds51uHZbiIq2aD0WbFL/jcnJ2XgkTOPwNgr
	 4NKXsndejyZRW81v5R9UBQVuKGhtYFxnbhgt+1xLawCaSpbl/UhbkvnBvFX9I3i+iX
	 o0xYBKA5wJnhMQKpuRN3fldI7jKxr5pyMcwwc3BwY3j/dFUPo5KCJGmMlIaG2cSZw7
	 iL0yLm6YI5fFw==
Date: Sat, 12 Dec 2026 00:44:54 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Ayush Kumar <ayushkumar2.0ds@gmail.com>
Cc: lucas.p.stankus@gmail.com, dlechner@baylibre.com, nuno.sa@analog.com,
 andy@kernel.org, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: accel: adxl313: fix out-of-bounds read of
 sampling_frequency
Message-ID: <20261212004454.18773a0b@jic23-hlaptop>
In-Reply-To: <20261211202743.72134-1-ayushkumar2.0ds@gmail.com>
References: <20261211202743.72134-1-ayushkumar2.0ds@gmail.com>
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

On Sat, 12 Dec 2026 01:57:43 +0530
Ayush Kumar <ayushkumar2.0ds@gmail.com> wrote:

> adxl313_read_raw() subtracts ADXL313_RATE_BASE (6) from the 4-bit rate
> field of BW_RATE and uses the result to index adxl313_odr_freqs[],
> whose first row is rate code 6. A chip whose rate code is 0 to 5 sends
> a read of sampling_frequency before the start of the table (6.8 line
> numbers):
> 
>   UBSAN: array-index-out-of-bounds in drivers/iio/accel/adxl313_core.c:291:27
>   index -3 is out of range for type 'int [10][2]'
> 
> and sysfs reports whatever precedes it.
> 
> Return -EINVAL for a rate code below the table.
> 
> Found by running the driver against random register contents with
> UBSAN enabled.
> 
> Tested on Linux 6.8 with a simulated chip, with and without the fix:
> the file now fails with -EINVAL for those rate codes and UBSAN stays
> quiet. Not tested on hardware.
> 
> The patch was written with the help of an AI coding assistant (Claude),
> which also found the bug with a test harness that runs the driver's
> own source against simulated chips.
> 
> Fixes: 636d44633039 ("iio: accel: Add driver support for ADXL313")
> Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
Already have a fix applied for this from Lee Jones.

Makes sure to do a quick query of lore.kernel.org before posting.

Jonathan

> ---
>  drivers/iio/accel/adxl313_core.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/iio/accel/adxl313_core.c b/drivers/iio/accel/adxl313_core.c
> index 6dc918c4a..d9483f57d 100644
> --- a/drivers/iio/accel/adxl313_core.c
> +++ b/drivers/iio/accel/adxl313_core.c
> @@ -648,6 +648,8 @@ static int adxl313_read_raw(struct iio_dev *indio_dev,
>  			return ret;
>  
>  		ret = FIELD_GET(ADXL313_RATE_MSK, regval) - ADXL313_RATE_BASE;
> +		if (ret < 0)
> +			return -EINVAL;
>  		*val = adxl313_odr_freqs[ret][0];
>  		*val2 = adxl313_odr_freqs[ret][1];
>  		return IIO_VAL_INT_PLUS_MICRO;

