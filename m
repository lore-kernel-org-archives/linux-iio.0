Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632177;
	b=wk5U2V94MyBBbJJExdj5+zyWhI/DYSV1CZM60YW0Ul7dNSom7JWin1+Xu3zS5G2YQxHf
	 giWG3lA8feLxAL0QzopoRV+ZmQYUC1Eba40arQOEHy6n272/6uhqzH5vNKPISSAUvqpep
	 MB0+oZsVxdzZa7HIM3sZw+rgqRrn7vFmtnQ/bAIlW9h0Ckr131+zasdZDIbHDyt+C/ByR
	 +SCk1ZVnNYtZoDvvCPjr0DKWpukt+0ST0ea2PQHFp54G61Mep6weHZEOcYufPRye4XuTN
	 T/pDEquagByQX3jj5t1pkJF8XdOSUiArFRQvzPZuLwR849jTN8AT9BijGnRUTeRUu+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632177;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CxUv1QVWbfUdPtpPHq53eYNEalYLfg50+qebGPb0D0s=;
	b=ZsQcz8ZGHsFB53XdaB4aiuWXtlwODAzVEkSb+FQ2H2NpK9A74GAvD8QSuSCJDGzlzMEp
	 kUWngo/OjBf0ymP9aSBRRW8R6f2I2sbET70pYQeqpVQb3J96iMjKaYGVtMwS4i9GbFMpW
	 ijaxwMw9nwvEst2nUJq8eHyLQqAZGJJS6T6cKoaJt+WGCxWO80u91u39MN2N+PqsVA6K2
	 dzHDqUK8+n1LLuF7zEwb5aMcUMJOfUPHBJyVoe09cxhBZnM8OoVkbnFLyP8bm5seaRINs
	 ucs/BYG0HXEd4JjFsZdqBSnbt05HftchDzKZ3ZUljWmF6xnvfLAFJa/5Av396PmfYtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHLr4hJR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0356606A31F;
	Wed, 30 Dec 2026 12:02:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHLr4hJR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8189B1F000D9;
	Wed, 30 Dec 2026 12:02:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798632177;
	bh=CxUv1QVWbfUdPtpPHq53eYNEalYLfg50+qebGPb0D0s=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=SHLr4hJRnM9TRI9bhTzzE7uqZZGi0gDlx82pNWoss46NFC7w0T161eQ9bTwbdm3Lk
	 /as6zhW+qW9EVgs+XUUGlXJDHDXi6GKHyLE/ri8lI04dbPrQMvfhAo3aMz6LW2SzU2
	 4FbCirT4MIWHm2JZhSfYlqYBm5W4pni09X22vMY8WaIoqJLiaI8n6B+pcupmuzs3Op
	 mX/C7a4OVTMoFFZyy8js0Yn8Phi2pbY9ZbS8luwYzmGjwidSgEHs9YbTnYufnL1FNk
	 i0Ohv2G0P6MyaM0Q8Jbn9+cZAWsI3nnj9E6brOt7t7nqurwDpJRpFpMVvqtYSJBnv9
	 am5jcgZX3czHA==
Date: Wed, 30 Dec 2026 12:02:49 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 linux-iio@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] iio: light: isl29018: reject negative and zero
 calibscale values
Message-ID: <20261230120249.3b5afe79@jic23-hlaptop>
In-Reply-To: <20261213105245.237804-1-vineet789thakran@gmail.com>
References: <20261213105245.237804-1-vineet789thakran@gmail.com>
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

On Sun, 13 Dec 2026 10:52:45 +0000
Vineet Thakran <vineet789thakran@gmail.com> wrote:

> isl29018_write_raw() stores the integer and fractional parts written to
> in_illuminance_calibscale in unsigned ints without checking them. A
> negative value such as -1.5 (val = -1) or -0.5 (val2 = -500000) is
> converted to a huge unsigned value, so isl29018_read_lux() returns a
> meaningless result, and reading the attribute back shows the negative
> value as if it had been accepted. A value of zero makes every lux
> reading zero.
> 
> The sysfs store that the driver used before the conversion to
> write_raw() rejected zero, and could not store a negative value.
> 
> Return -ERANGE for a value that is negative or zero.
> 
> Fixes: 01e57c5742fc ("staging:iio:light:isl29018: Convert some of the isl29018 driver to the new iio_chan_spec framework.")
> Cc: stable@vger.kernel.org
I'm treating this as a userspace interface improvement rather than a fix.
If the values are out of range then you currently get a silly answer, but
then 'garbage in, garbage out' applies.

This is different to many of the other cases you and others have been
fixing where we get a div 0 or similar.

As such applied to the testing branch of iio.git with the fixes + stable
markings dropped.

Jonathan

> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
> ---
> 
> Notes:
>     Large positive values can still overflow the 32-bit arithmetic in
>     isl29018_read_lux(); that is a separate problem and this patch does not
>     change it.
>     
>     Compile-tested only (W=1, sparse, checkpatch --strict); I don't have
>     ISL29018 hardware.
> 
>  drivers/iio/light/isl29018.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/iio/light/isl29018.c b/drivers/iio/light/isl29018.c
> index c9349250ecaf..ea18946f9710 100644
> --- a/drivers/iio/light/isl29018.c
> +++ b/drivers/iio/light/isl29018.c
> @@ -376,6 +376,10 @@ static int isl29018_write_raw(struct iio_dev *indio_dev,
>  	switch (mask) {
>  	case IIO_CHAN_INFO_CALIBSCALE:
>  		if (chan->type == IIO_LIGHT) {
> +			if (val < 0 || val2 < 0 || (val == 0 && val2 == 0)) {
> +				ret = -ERANGE;
> +				break;
> +			}
>  			chip->calibscale = val;
>  			chip->ucalibscale = val2;
>  			ret = 0;
> 
> base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1

