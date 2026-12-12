Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797114858;
	b=m5Py7L7Z5fbnCxQO2gCt7rYnGSi8Pjeart++wogaGUw0OJBuP01cDKom9I9ziiP5MeKo
	 S0WWdCMZc8tZyNFXXWtvzaNm4lIU7olzAYBzDt9+EB4TExhmQQ/QMPGECDc64D+APUGoA
	 ap6FiyrXHXRUGV+EpmeAevI4hXAC440DORoaTNCCERo35n/s1pJVZHTjUKBe0s4TihcVP
	 lBplRjG8TPYlb/IHCYi571yJH51tjoHfEQS72kyDtqzFdNUhSLyPuL8JTjmvJHpKTa+oZ
	 dQwtut7R9g6LOXp33eMuEEW4+K54m1vy5KbEe9gpnrZB17dU1t4S2BBe1qQSlqqOsrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797114858;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tmuuj271WaqnbZnyVkMI03PdqDMnBzwxcgU7Fn2TUac=;
	b=TB5hTmm7tVR05xSGz/aHlySxwm+dU+BY2En0G7O0niQC6G40KHa6qz0ic367z0lHUss1
	 PBnKR3Wqh9kQi+dC1JRO44O90LlZteVNKvB0qy641RYT4OSkqALXhD/ZSlpkFLyPvImBY
	 LBUPdMX2v0c7Y7spGyBragmph7SsYkKSp3vYbHAFWC/f4e3+fvYhCLg341rf1OcBxx7h5
	 MxIrhfROSrH0fFTO7JE6Rsen2i31WQig8lfNeAANDbMuKyfegRH0K57FauMNWkVMzq7Fl
	 HbSg6Zc42MgcHWtUbuOMDag8wFenc8+zkVZial1XzTunSXL4Xak9w/aPCa4uCIW+ijQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gz6TuiYR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B93FF606A325;
	Sat, 12 Dec 2026 22:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gz6TuiYR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDC411F00936;
	Sat, 12 Dec 2026 22:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797114858;
	bh=tmuuj271WaqnbZnyVkMI03PdqDMnBzwxcgU7Fn2TUac=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Gz6TuiYRcjwi+YoHtp9DEBKkk9TJk3jQMasA8E8LEjnjPy0eYcJXxvzKMPaMh2hCI
	 FJiKrGLkUSETPh7HmdUnAe8IIKXdztKRLHJ5DdL06sccQLq8im6dxB/OglBD1bmInh
	 X1CGRwP587pkxrd1xgDgLE9zp3ccTg3i5sB9WdXlyjgk/L77CkJySWIY99BTj2MtzN
	 doSV4Q6Onu+P+sycLO6eIggAxvhazsaBsUXb9c8libcjtYtUn4Z4bIKOJya7E/j7nq
	 AWP+Xzd4Tgay8V93EIHvp8bgvUOdjOltMEpmWUFVzLpbnnrWdobmZrERpY3YYBkj8M
	 AfhGjeLRZ9h2g==
Date: Sat, 12 Dec 2026 22:34:11 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Ayush Kumar <ayushkumar2.0ds@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] iio: light: tsl2583: load the defaults before
 registering
Message-ID: <20261212223411.77e676e4@jic23-hlaptop>
In-Reply-To: <20261212163144.98636-1-ayushkumar2.0ds@gmail.com>
References: <20261212163144.98636-1-ayushkumar2.0ds@gmail.com>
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

On Sat, 12 Dec 2026 22:01:44 +0530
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
> Fixes: 371894f5d1a0 ("iio: tsl2583: add runtime power management support")
> Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>

Applied to the fixes-togreg branch of iio.git. Note I'll be rebasing
this on rc1 before sending a pull request.

Thanks,

Jonathan

> ---
> 
> Notes:
>     Found by comparing the driver's bus traffic at probe with the settings
>     it reports, in a test harness that runs the driver's own source against
>     simulated chips.
>     
>     Tested on Linux 6.8 with the driver bound to a simulated chip, with and
>     without the fix: the first power-on writes ATIME 0xff without it and
>     0xdb with it. Not tested on hardware.
>     
>     The patch, and the harness that found the bug, were written with the
>     help of an AI coding assistant (Claude).
>     
>     Changes in v2:
>     - Moved the notes on how the bug was found and tested below the ---
>       line (Andy, Jonathan).
>     
>     v1: https://lore.kernel.org/all/20261211202731.72090-1-ayushkumar2.0ds@gmail.com/
> 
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

