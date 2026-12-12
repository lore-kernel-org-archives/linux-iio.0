Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036802;
	b=NYZaOb5sZ02s+hMtKJk+EqI9IHuUS8CLmyh4u5mrbw7jNpYlzeTbl5OCtbb21KPo0tW9
	 H8jF64WUSni08Tbtv8DzbvWG9VhTxtgH+xsg+jnppfycgnR2oqNapwRZBP7kRPNOO3OlD
	 5dYjyul27eSRJH8RFSwRVNi8/mLnBM0C+9PT0GGxtVL29bH0iTgCzcx2JSWbtmSOghhGo
	 q41lfdAjTT4IsVHjyP87dsKeGiM9I0Oz6kFPKSbdY6tXu3wRYdkq1uGy7EftTISp7227C
	 EAZQfROlbBstzK5e9iwE8CNNut+ANmeAsQGqAv1gJ42m3f2PVcYFAOzdoZkLENjyglg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036802;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZFnxYYapFafD4hWfWlqh3HuiRMJRTZ407Q/kSjsR5xQ=;
	b=MIxS+qJeuNxAuEbHn+KdQbbJTIHHafoO7zlPQ1MMALIpYReGa+cWppmpYl6bNRZ3QgLD
	 P/SYcrnAc4GGwHX/szsWTfKzDiEoReU/skeSK49+NnbfpHwf6zzCJ5tkyQkemvnkBZqWA
	 wORuZQdq8r13DpiOCvEWNri2dGTvJ5GlS0Dw81/AC6QylGwkTicOvfZW16cCOsk5tvZV/
	 XWYNnQLlyAWyFi7WWymodJuCb8ZeG9jLxm9pM0DD1kel689pm6Vhy71XnyhQHfJM0OrDx
	 /Ll76Ow4garerMzfMCR/B6aT/zaUQ762AzCGT88u5bqJjzqhbsNIFl2ZGHIapw0SUQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OM7cNE5U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B45606A31A;
	Sat, 12 Dec 2026 00:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OM7cNE5U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2DC11F01562;
	Sat, 12 Dec 2026 00:53:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797036801;
	bh=ZFnxYYapFafD4hWfWlqh3HuiRMJRTZ407Q/kSjsR5xQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=OM7cNE5UXK6veId0NphHvPNGHrgDmM8mn+Hippl5Zr7YYVPyXDUOAgh9gVTcqoeXG
	 YBCZ/zNUtInMVQr7qgLGRLf7QRppqNxRenK7jDFWqEYuIuTuhcPRljarXJEpqpwABF
	 ayBsoJoy9XghAVZjq12mqzB+d5788mBzJqsFNXh2EgCV701i33//RXiawuGux5GWW2
	 MAps5pZwYTIhKO55CuQ2LCvfanj2csFfEVp0WjXsJRUybl4IhiVT7EaZdfSO8hMGVA
	 Kz79TkTWwcdMzltdVt1TGh6eGhZ67nsYlGu22lN/wH8nA5vNRlBoVYXwJeT/jrLFys
	 VhIW61lmXIKgQ==
Date: Sat, 12 Dec 2026 00:53:15 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Ayush Kumar <ayushkumar2.0ds@gmail.com>
Cc: dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: light: tsl2583: load the defaults before
 registering
Message-ID: <20261212005315.5a60e8f6@jic23-hlaptop>
In-Reply-To: <20261211202731.72090-1-ayushkumar2.0ds@gmail.com>
References: <20261211202731.72090-1-ayushkumar2.0ds@gmail.com>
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

On Sat, 12 Dec 2026 01:57:30 +0530
Ayush Kumar <ayushkumar2.0ds@gmail.com> wrote:

> tsl2583_probe() enables runtime PM and registers the IIO device before
> it loads the default settings. Registering the device resumes its
> parent, the I2C client, so the chip is first powered on with the
> zeroed settings: tsl2583_chip_init_and_power_on() writes an ALS timing
> of 0xff (a 2.7 ms integration) where the default of 100 ms is 0xdb.
> Userspace can also read and write the settings in that window.
> 
> Load the defaults before enabling runtime PM and registering the
> device.
> 
> Found by comparing the driver's bus traffic at probe with the settings
> it reports.
> 
> Tested on Linux 6.8 with the driver bound to a simulated chip, with and
> without the fix; not tested on hardware.
> 
> The patch was written with the help of an AI coding assistant (Claude),
> which also found the bug with a test harness that runs the driver's
> own source against simulated chips.

This one looks good to me.  

Move the testing and AI stuff below the ---

Useful info for now to understand a bit about how you found it etc, but
not useful in the git log long term.#

Thanks,
Jonathan


> 
> Fixes: 371894f5d1a0 ("iio: tsl2583: add runtime power management support")
> Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
> ---
>  drivers/iio/light/tsl2583.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/iio/light/tsl2583.c b/drivers/iio/light/tsl2583.c
> index 2d041b753..564d75ff2 100644
> --- a/drivers/iio/light/tsl2583.c
> +++ b/drivers/iio/light/tsl2583.c
> @@ -841,6 +841,9 @@ static int tsl2583_probe(struct i2c_client *clientp)
>  	indio_dev->modes = INDIO_DIRECT_MODE;
>  	indio_dev->name = chip->client->name;
>  
> +	/* Load up the V2 defaults (these are hard coded defaults for now) */
> +	tsl2583_defaults(chip);
> +
>  	pm_runtime_enable(&clientp->dev);
>  	pm_runtime_set_autosuspend_delay(&clientp->dev,
>  					 TSL2583_POWER_OFF_DELAY_MS);
> @@ -853,9 +856,6 @@ static int tsl2583_probe(struct i2c_client *clientp)
>  		return ret;
>  	}
>  
> -	/* Load up the V2 defaults (these are hard coded defaults for now) */
> -	tsl2583_defaults(chip);
> -
>  	dev_info(&clientp->dev, "Light sensor found.\n");
>  
>  	return 0;

