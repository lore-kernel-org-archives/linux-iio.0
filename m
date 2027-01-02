Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898407;
	b=yi6RrIYtEnyCSuDcZ403E7b3yDgxiSrR2c0B572EYQRLPjeuPukAWvKjiUCl9b9Ma7lY
	 gvmwDHWMk0ivIm9+zKT2ALG0VTfqBc9dpRRXUTrI8N3t8Zt/6xZjz0Dnq7+VUFR128KVq
	 DKIm62AKMnfjHQB4wUCtVzpX6TkNq64aKEwoFKRbRF8W5jFIp8IAQUoIozIY//QGIFCdW
	 DJdbmOM/o9VJBqbOMBO0TLdq1OpFFK4BAeHSRZGHeSyHwd35RaDogyAKMVQUcpnoDFDHR
	 ZqYGGq1eRkXjAC1OvcgGaQswGCxdg7+RJArgdey13Ts+T0IRESc9cjR+OCFDomDMIbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898407;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Z8zzmKD6DJ+ffme4uQsAlSHM+ARermleLtq19tY8ni4=;
	b=X91ihGGb9tP5fmsSKBVVPyuTbQJTZxzbdNbJG/mgfSjD3EubUlEGDqzeMCZwx+vQ2SjR
	 +tlMpjn/0ZWwF/WdvlfHFVZ6qGSM6sI54tAepfMa52VF9mFv/9Sh6SdlKAxAB2Va7ZVP6
	 9AEAgGkWvHmxq8tiPb/L68VDdZwPBfPpLp0lbnKAQ7WCKie0fZbZALdJALKPJwMKvNHu4
	 hGFMNerIe7NZuQOTCWu0G6JcyU5NeyQAL9FN9W/r5vTvwCtslfqgy2AeW7xoQQl/LL0rT
	 R7fKy3Zf7cdo+9X9lfIWc3O3DIwLWxk3GL/FsUOeFgjm0e6M1TbUEinmDCsY8johjzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fuWilc8y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF3C606A31F
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 14:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fuWilc8y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 481861F000CA;
	Sat,  2 Jan 2027 14:00:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798898407;
	bh=Z8zzmKD6DJ+ffme4uQsAlSHM+ARermleLtq19tY8ni4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=fuWilc8yWayBx5XF0G2hD/v4URjlu8QDl2Hkacv6O3t1DaklsR5nmbSc0H/6qBYnI
	 5OVVQQcrcOt7BDkCovaZHMTF+RBwNx4bMRRdMxtgG/MJPImPPhXbVnlSbfuliNeciC
	 LhLMvFtkTaxX0B20nKdvephwY0mC1bFPYUON59voq4PjTe/Tw+dNlGW64Sqb/4K0LZ
	 TdCjTtNqawZOBhexYc3YGDlYDIHr0KnKwCael2EriAOKGzmQ6kKSGinoHXEcoPbuwr
	 0Y0jRpYSYOjtQPbAvAdcrmqndEKsh2sBG13/dG6M6585WLmxMU24+jyYsIvNPlEr6I
	 w+pq+aGqQWEeQ==
Date: Sat, 2 Jan 2027 13:59:59 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Ulf Hansson
 <ulfh@kernel.org>, Linus Walleij <linusw@kernel.org>,
 linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: magnetometer: ak8975: handle runtime resume
 failures
Message-ID: <20270102135959.0b03e043@jic23-hlaptop>
In-Reply-To: <20270101074558.534-1-liu1298662399@gmail.com>
References: <20270101074558.534-1-liu1298662399@gmail.com>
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

On Fri,  1 Jan 2027 11:45:58 +0400
Jiawen Liu <liu1298662399@gmail.com> wrote:

> AK8975 runtime resume enables Vdd and Vid before writing the
> power-down mode. If that I2C write fails, the callback leaves both
> regulator references held while PM keeps the device suspended. A later
> resume can acquire them again.
> 
> Attempt to disable the regulators when the mode write fails. Direct
> reads also ignore a failed runtime resume; use
> pm_runtime_resume_and_get() to return that error before measurement.
> 
> AI helped review and draft the changes. QEMU injected resume and
> mode-write failures without a magnetometer.
I think this one is fine other than this needing bit about aI usage
and testing moving below the ---

> 
> Fixes: cde4cb5dd422 ("iio: magn: ak8975: deploy runtime and system PM")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
> 
> diff --git a/drivers/iio/magnetometer/ak8975.c b/drivers/iio/magnetometer/ak8975.c
> index 5e32a61aedb4..c18844d919fd 100644
> --- a/drivers/iio/magnetometer/ak8975.c
> +++ b/drivers/iio/magnetometer/ak8975.c
> @@ -742,7 +742,9 @@ static int ak8975_read_axis(struct iio_dev *indio_dev, int index, int *val)
>  	__le16 rval;
>  	int ret;
>  
> -	pm_runtime_get_sync(dev);
> +	ret = pm_runtime_resume_and_get(dev);
> +	if (ret < 0)
> +		return ret;
>  
>  	mutex_lock(&data->lock);
>  
> @@ -1094,7 +1096,10 @@ static int ak8975_runtime_resume(struct device *dev)
>  	int ret;
>  
>  	/* Take up the regulators */
> -	ak8975_power_on(data);
> +	ret = ak8975_power_on(data);
> +	if (ret)
> +		return ret;
> +
>  	/*
>  	 * We come up in powered down mode, the reading routines will
>  	 * put us in the mode to read values later.
> @@ -1102,6 +1107,7 @@ static int ak8975_runtime_resume(struct device *dev)
>  	ret = ak8975_set_mode(data, POWER_DOWN);
>  	if (ret < 0) {
>  		dev_err(dev, "Error in setting power-down mode\n");
> +		ak8975_power_off(data);
>  		return ret;
>  	}
>  
> 
> 

