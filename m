Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798481534;
	b=kFNWBstzbzVQ+EjicoI3wfgVNqhCLcSI+Wygva2k5vjTYQcxpJH28GnaKtAglkcG1CL0
	 +NaRXExj1PvyWHgp0BmK0G9MbhhEU7zNfZQvRMMbrId2BRpOb+Pxzo16RUhWHdGVFPOtC
	 VTdpInYD/YZAO74YDQZRV6M8daqtpoFOE2mbudrSUiCHrICt61fIm9EZy4//sY/aSxQTT
	 bzucDYjKsci+v8/u+mJp/he1jT9ja6gXvHqQwRGZs4kUKcf7BoN9TDwtBOtrurKbxKDhj
	 6pdssdioOwWYNwK3JnfGtsdI4l2gcArIuZxlFCgh4iaHPmjZqIxQtXWAQkXj7iNRonw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798481534;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5Cgq+IcFFYaHi7rHezaxBBC2lz0oPUBC6kKhgbqgUZY=;
	b=cvBH6cjL4mS3H7Lpk20HwalzfHmsn/79PhQWi5lwPAqn48vQ7jwrkB87/jEsYC7T0job
	 S4+FblM0QMv5zwjcTiVwHKXiVSHnn8QGjWSGF4xRGp2Mxv1JO9WG440qTlMwfuvEoEhTv
	 zTQuqVTGOvh+bNrsIMcPvHpzTUebfT77/2KwTLalZpJNKK6gRonXDtbVmaY2onzzhQ4yt
	 EV1zAQCDJzf4unKzlaDtUjE98I6UZ87GMyyaaMvmfylVGS0JNke1Zt2MXDLjmnnNU9doR
	 bv9p2Y4g5lDQsGMc+TKq+x9u+8j+T8+PHkWuOO84bqmrrvht32fuHviswEFIKcDXT2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g4k3gief;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 225BF606A31F;
	Mon, 28 Dec 2026 18:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g4k3gief
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E3071F000D9;
	Mon, 28 Dec 2026 18:12:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798481533;
	bh=5Cgq+IcFFYaHi7rHezaxBBC2lz0oPUBC6kKhgbqgUZY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=g4k3giefXprRygdQwcG2fM3NGtPpQ0lf+TtbOSK/JhmI/1kugOUr3JcjlTRKgUVVg
	 39L9nvaPeCmHbwdiZLz+RVnc8BQSLH9PpK7UpQyy9hjjCyVgjH4XMRAPGG8b1Drlln
	 mof5r6hS4tKZEpudlU1q8Wod3tIf9t2D8SAl23FVyFU2Q5wMz26a4EXz7rtGSmB3TO
	 MuG5nJfbiVCx74RodQz5f0LRAP2+Q05sRlQSPzEyzQ/jCla1JV1B4Y1yoZR/0/sF2V
	 okZuGUMUCPUUxkgj2X33TmKLvjPl5L0agMYZft8ngyAn6z7ahUdEMKnU4P2ufnhLRN
	 gnyijqXmgaO3Q==
Date: Mon, 28 Dec 2026 18:12:05 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: Kaixuan Li <kaixuan.li@ntu.edu.sg>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Lin Tzu Yang <rongh7426@gmail.com>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: trigger: hrtimer: fix use-after-free after
 configfs removal
Message-ID: <20261228181205.58cba8ce@jic23-hlaptop>
In-Reply-To: <20261222163327.302171-1-zhangjiayi1014@gmail.com>
References: <20261222163327.302171-1-zhangjiayi1014@gmail.com>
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

On Tue, 22 Dec 2026 16:33:27 +0000
Jiayi Zhang <zhangjiayi1014@gmail.com> wrote:

> rmdir of an hrtimer trigger in configfs frees struct iio_hrtimer_info. A
> device that uses the trigger still has a reference on the iio_trigger, so
> its buffer can be disabled or enabled later, or at the same time. Both
> call iio_trig_hrtimer_set_state(), which uses the freed structure:
> 
>   BUG: KASAN: slab-use-after-free in hrtimer_try_to_cancel
>    hrtimer_cancel
>    iio_trig_hrtimer_set_state
>    iio_trigger_detach_poll_func
>    iio_disable_buffers
>    __iio_update_buffers
>    enable_store
> 
> Enabling the buffer again starts the freed timer.
> 
> Clear the driver data of the trigger in iio_trig_hrtimer_remove() before
> the timer is cancelled, and check it in iio_trig_hrtimer_set_state().
> Disabling the buffer then has nothing left to do, and enabling it returns
> -ENODEV. A mutex keeps the check and the use of the timer together, so
> the timer cannot be started after the remove function has cancelled it.
> 
> Fixes: ac5006a2a558 ("iio: trigger: Introduce IIO hrtimer based trigger")
> Reported-by: Lin Tzu Yang <rongh7426@gmail.com>
> Closes: https://lore.kernel.org/all/20261201154946.904264-1-rongh7426@gmail.com/
> Cc: stable@vger.kernel.org # 5.15.x: 8fb20cdf9c86: iio: trigger: free hrtimer and loop triggers on configfs release
> Cc: stable@vger.kernel.org # 5.15.x
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>

I messed around with other ways of doing this as I don't really like the
global lock but this indeed seems to be the neatest solution.
As it is only state changes that need the mutex, there should not be much
contention.

So applied to the fixes-togreg-for-7.5 temporary branch of iio.git.  Note that i would
ideally like more review of this if anyone has time to take a look.

> ---
> This needs commit 8fb20cdf9c86 ("iio: trigger: free hrtimer and loop
> triggers on configfs release") from fixes-togreg, also for stable.
> 
> The loop trigger has the same problem. A fix with the same approach is
> under review:
> https://lore.kernel.org/all/20261203193202.550807-1-0xbeac@gmail.com/
> 
> Tested on 7.4-rc6 and that commit with KASAN and lockdep, in QEMU, with
> iio_simple_dummy and without test-only delays.
> Steps of the report:
>   without this patch: 3 KASAN reports when the buffer is disabled, 2 when
>                       it is enabled again, then an ODEBUG warning
>   with this patch:    no report, enabling the buffer returns -ENODEV
> rmdir at the same time as disabling the buffer, for 40 s:
>   without this patch: 47 KASAN reports in 3038 rounds
>   with this patch:    no report in 1995 rounds
> 
> AI tools assisted with the analysis, the code and the changelog.
> 
>  drivers/iio/trigger/iio-trig-hrtimer.c |   31 ++++++++++++++++++++++++-------
>  1 file changed, 24 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/iio/trigger/iio-trig-hrtimer.c b/drivers/iio/trigger/iio-trig-hrtimer.c
> index 469bd83..a7105d8 100644
> --- a/drivers/iio/trigger/iio-trig-hrtimer.c
> +++ b/drivers/iio/trigger/iio-trig-hrtimer.c
> @@ -8,7 +8,9 @@
>   *	Author: Lars-Peter Clausen <lars@metafoo.de>
>   * Copyright (C) 2015, Intel Corporation
>   */
> +#include <linux/cleanup.h>
>  #include <linux/kernel.h>
> +#include <linux/mutex.h>
>  #include <linux/slab.h>
>  #include <linux/hrtimer.h>
>  
> @@ -29,6 +31,13 @@ struct iio_hrtimer_info {
>  	ktime_t period;
>  };
>  
> +/*
> + * Protects trigger driver data (struct iio_hrtimer_info) during state
> + * changes and trigger removal: an IIO device can still use the iio_trigger
> + * after its configfs item, and struct iio_hrtimer_info with it, is gone.
> + */
> +static DEFINE_MUTEX(iio_hrtimer_state_lock);
> +
>  static void iio_hrtimer_release(struct config_item *item)
>  {
>  	struct iio_sw_trigger *swt = to_iio_sw_trigger(item);
> @@ -123,13 +132,18 @@ static int iio_trig_hrtimer_set_state(struct iio_trigger *trig, bool state)
>  {
>  	struct iio_hrtimer_info *trig_info;
>  
> +	guard(mutex)(&iio_hrtimer_state_lock);
>  	trig_info = iio_trigger_get_drvdata(trig);
>  
> -	if (state)
> +	if (state) {
> +		if (!trig_info)
> +			return -ENODEV;
>  		hrtimer_start(&trig_info->timer, trig_info->period,
>  			      HRTIMER_MODE_REL_HARD);
> -	else
> -		hrtimer_cancel(&trig_info->timer);
> +	} else {
> +		if (trig_info)
> +			hrtimer_cancel(&trig_info->timer);
> +	}
>  
>  	return 0;
>  }
> @@ -181,12 +195,15 @@ static int iio_trig_hrtimer_remove(struct iio_sw_trigger *swt)
>  {
>  	struct iio_hrtimer_info *trig_info;
>  
> -	trig_info = iio_trigger_get_drvdata(swt->trigger);
> -
>  	iio_trigger_unregister(swt->trigger);
>  
> -	/* cancel the timer after unreg to make sure no one rearms it */
> -	hrtimer_cancel(&trig_info->timer);
> +	scoped_guard(mutex, &iio_hrtimer_state_lock) {
> +		trig_info = iio_trigger_get_drvdata(swt->trigger);
> +		iio_trigger_set_drvdata(swt->trigger, NULL);
> +
> +		/* cancel the timer after unreg to make sure no one rearms it */
> +		hrtimer_cancel(&trig_info->timer);
> +	}
>  	iio_trigger_free(swt->trigger);
>  
>  	return 0;

