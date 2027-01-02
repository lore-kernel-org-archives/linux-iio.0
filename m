Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898193;
	b=xAKbpxqDzANe8OO0tUlvshOxTomaStutXYosMtigQs6RLrUIw5DI+xNRzZcOTCR8Lqsf
	 nT9n37YEcYzz2DMpkAwARU0A99W0+qSRksADynRA/zBc8n9V9KWN1/OoC6WsaWybcaJ8r
	 e16NIk8+JBPweNoMiPy7vK2V9ckzIV8OCh11VaPUYC+2nu260NaydfIvDyinYAw9NDu/r
	 TVrX5dFVR0tPZghnfKTtvf8gzuppp3TBypZFf1ZsmmpgM/IM5D6kLAMgepBoAPS4ZoDqw
	 /KYIMEsLrOiHBU2v5oAAYO/Hiw5bJLtOpb9hlgJV8SJ5pDtxthS3BhIBxMVhxeT4f/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898193;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OgJCaPGE9TGqvBwOyV3aVyWQefsPNzToGcwZWDfThLU=;
	b=SlI0gvJI81Rc74bWF046SQ6tCLwwBaeCAtGyX98jYDwQFXfY8JoEndp2R06uQTwgtbL6
	 f5WHELa4hsruvNgHs4PfTI8RoNvopLkakXKirXe6VoJzlxpAATZ/orcXFadh4zCgw2NS5
	 /6NRGNnA3nVjyOKq6tXAyreQFaxWiEVKjLe6DOktu1riKhoONZdY2aEQ7x7wB6chR2Y6q
	 p7izo78vkQDH1fiv5unxGs/gKwbfHj9r7Q14w0DkFVDYQDoZCwDxZQgX4wlx1x0CDQ5hV
	 zBv32qrReSy/Z2A1yn26v5UeHcLw1iAfY+HfPpph//ZnYaFx3o1iXJ+xAJnCI+lmIjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FOYo7BU6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 788E5606A31F
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 13:56:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FOYo7BU6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE3211F000C4;
	Sat,  2 Jan 2027 13:56:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798898192;
	bh=OgJCaPGE9TGqvBwOyV3aVyWQefsPNzToGcwZWDfThLU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=FOYo7BU6Wy03H8WWG3WKutt7RNp9T8lqdBn5WMAdue6/8ga37bgWFmRFkxDfx9JSR
	 MzWw3s85KhBbX/XhEPupQ/jGb4XK3sUdf7ALiqHozJI/wyJ9PfWAd8yKCWTJ2XMDUc
	 FKBzbCq7GLMeOI9DJx/enVp48/n239FNYTlo+e8Ry5bRPInwPdYyn2gvLDyJ4SloD1
	 m4OpBHka/EgYyEFI4PhOo1YUXbXsM8EXFcKKrOvnKqVmwx7IWudKDwSf4jmho5YFPi
	 gn6mzQIILFiHwYgIP+ZXo/kVib40XwVSgC8rtwiVHF/3/QdEU3rAMioqFWbnphwyS4
	 AulCJxMSXS3Ow==
Date: Sat, 2 Jan 2027 13:56:24 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: Gregor Boirie <gregor.boirie@parrot.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: pressure: zpa2326: Propagate enable errors from
 resume
Message-ID: <20270102135624.0a829d73@jic23-hlaptop>
In-Reply-To: <20270101074557.492-1-liu1298662399@gmail.com>
References: <20270101074557.492-1-liu1298662399@gmail.com>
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

On Fri,  1 Jan 2027 11:45:57 +0400
Jiawen Liu <liu1298662399@gmail.com> wrote:

> zpa2326_resume() ignores an error while taking an already
> powered device out of low power mode. The !CONFIG_PM branch ignores
> the same write error. Direct and buffered reads can then continue
> while the device may still be asleep.
> 
> Return the write error. In the runtime PM branch, release the
> reference acquired by pm_runtime_get_sync() on failure because the
> callers skip zpa2326_suspend() in that case.
> 
> AI helped review and draft the changes. QEMU injected the enable write
> error without a barometer.
> 
> Fixes: 03b262f2bbf4 ("iio:pressure: initial zpa2326 barometer support")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>

This code is rather odd.  When we want to ensure a runtime pm state
from system suspend / resume, it should be using
pm_runtime_force_suspend / resume()

Otherwise the handling looks correct.    I think you may be
able to drop the !CONFIG_PM cases but I haven't checked carefully.

> ---
> 
> diff --git a/drivers/iio/pressure/zpa2326.c b/drivers/iio/pressure/zpa2326.c
> index b38493ff3b8b..b0014cfb4372 100644
> --- a/drivers/iio/pressure/zpa2326.c
> +++ b/drivers/iio/pressure/zpa2326.c
> @@ -675,7 +675,11 @@ static int zpa2326_resume(const struct iio_dev *indio_dev)
>  		 * Device was already power supplied: get it out of low power
>  		 * mode and inform caller.
>  		 */
> -		zpa2326_enable_device(indio_dev);
> +		err = zpa2326_enable_device(indio_dev);
> +		if (err) {
> +			pm_runtime_put(indio_dev->dev.parent);
> +			return err;
> +		}
>  		return 1;
>  	}
>  
> @@ -718,9 +722,7 @@ static void zpa2326_fini_runtime(struct device *parent)
>  #else /* !CONFIG_PM */
>  static int zpa2326_resume(const struct iio_dev *indio_dev)
>  {
> -	zpa2326_enable_device(indio_dev);
> -
> -	return 0;
> +	return zpa2326_enable_device(indio_dev);
>  }
>  
>  static void zpa2326_suspend(struct iio_dev *indio_dev)

