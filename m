Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546753;
	b=e0vXJ4+bI22zisbRkoiOm/dLos5L0bJP9Pvi6THlwLOcSgWbpLHGMnnI0o3aYwozX52n
	 Ovc2UVia+hYPfnxIAGTOtRqAxzYp037oxkEL8HlIamE8336PBl/rjmltdtR/vwj8qbhHd
	 akCX+/8HW84UXM5ma5HtTBi958H+R0LL9CZGDsOcsieTEwu3cwQEm1/doRtJ0Eyhs1nth
	 ToMpSDg1y/4Q0xeK6duG/qCWNSwoRsBwhMg+r4VjpTDrMN2Zpqt0Dx2lBXxMaNWe6Zdos
	 Vdw8X5D9Sh6qNxTkpRLigosE177vNLNuX/8QVd5hmqnNMh9rF5kU0bVfeGooZQEXaeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546753;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=t41jpO1Vvcx6Z3zvn/wJ7RBe/q4UY8gTL5TNGbmzcxU=;
	b=oKChwhJntMDmGPZ7FxHc1ZvMUnrnaW0zgshJwEKvHiNLj169FLF8Au0TOLodGfD4KsZm
	 K9qFy95JO9/l0FOVK8y3jeZp8v6XhconHyb8qsyo9wLrSur5GgoPiZQVbWL/ahy0rp3T/
	 U1jfZPEPCMqVVbhWTkMdP+uJCzSdUBbl8Vlfvb9Cwzyrt6CHDOwJ78YCq9WmTbQS3kBOG
	 o5HA7yM9dMELI0QZDF/ud1GCNSh1VGehMBQG3s8fETavhC7Azi8M0020KxgKU5Vtz2DaE
	 ye8c5KwQJ0puhYCdtbjWJdj0k7laVTGQKd40NPDxpQbK/8NJ3YgUdK7BzId6joLcACQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i4T9k3nF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB61606A31F;
	Tue, 29 Dec 2026 12:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i4T9k3nF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D5021F000D9;
	Tue, 29 Dec 2026 12:19:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546753;
	bh=t41jpO1Vvcx6Z3zvn/wJ7RBe/q4UY8gTL5TNGbmzcxU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=i4T9k3nFyn4UglhkebDYw3eKtoLa/BElpSnhu90PoDPGT45m4HhQZObI/KtkvG6qU
	 pNW5A9QyH6UCARmwofOt5Ba0YwIEgbsQAJASd09bzjLlB8zOOpFMDJxarBH+9KUZKQ
	 9UPcTb+KGCUXC5ZnBSNUI5Kj5ByEEOGCmt1y9TrmmWePS/dYzgBGznDmSaXvRURvHA
	 HE/138ZWnTspXNW7sVfJ90i+yySEP2zjHzQDCSBXN1Gy0N3T6SvzCQDT47HmvcixJl
	 AESpGxBb8hkKDHATJ3bjcDJH41Z1Ueg5yKHX+xCHrxp3HVF/817fm9fleJQN+UhxR2
	 CNIjAL5fDnyow==
Date: Tue, 29 Dec 2026 12:19:05 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v3] iio: trigger: loop: fix use-after-free on configfs
 removal
Message-ID: <20261229121905.3f20492b@jic23-hlaptop>
In-Reply-To: <20261229095310.2922822-1-0xbeac@gmail.com>
References: <20261229095310.2922822-1-0xbeac@gmail.com>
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

On Tue, 29 Dec 2026 17:53:10 +0800
Yuansheng Yang <0xbeac@gmail.com> wrote:

> Removing a loop trigger via configfs frees struct iio_loop_info in
> iio_loop_release() while the trigger is still referenced by an IIO
> device, and leaves any running loop kthread behind. Later disabling or
> re-enabling the buffer calls iio_loop_trigger_set_state(), dereferencing
> the freed iio_loop_info via iio_trigger_get_drvdata():
> 
>   BUG: KASAN: slab-use-after-free in iio_loop_trigger_set_state
>   Call Trace:
>    iio_loop_trigger_set_state
>    iio_trigger_detach_poll_func
>    iio_disable_buffers
>    __iio_update_buffers
>    enable_store
> 
> Serialize iio_loop_trigger_set_state() and iio_trig_loop_remove() with
> a mutex. In iio_trig_loop_remove(), stop any running kthread and clear
> the trigger's drvdata to NULL before calling iio_trigger_free(). In
> iio_loop_trigger_set_state(), return 0 on disable or -ENODEV on enable
> when drvdata is NULL, and avoid storing an ERR_PTR() in loop_trig->task
> if kthread_run() fails.
> 
> Fixes: bc2e1126eccb ("iio:trigger: Experimental kthread tight loop trigger (thread only)")
> Cc: stable@vger.kernel.org # prereq: 8fb20cdf9c86: iio: trigger: free hrtimer and loop triggers on configfs release
> Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>

A couple of comments inline and I'm fairly sure a higher level bug that
should be fixed and will remove the need for one of the checks in here

thanks,

Jonathan

> ---
> Changes in v3:
> - Fold the NULL checks on loop_trig into the existing if (state) / else
>   branches while keeping iio_trigger_get_drvdata(trig) inside
>   guard(mutex)(&iio_loop_lock) to avoid a TOCTOU UAF against concurrent
>   iio_trig_loop_remove() and iio_loop_release().
> - Move the AI-assistance note below the '---' line.
> - Annotate Cc: stable with prerequisite commit 8fb20cdf9c86 and rebase
>   onto mainline (which now includes 8fb20cdf9c86).
> 
> Changes in v2:
> - Rewrite the commit message to be concise and document the ERR_PTR()
>   handling in iio_loop_trigger_set_state().
> - Trim the KASAN backtrace per Documentation/process/submitting-patches.rst.
> 
> v2: https://lore.kernel.org/r/20261203193202.550807-1-0xbeac@gmail.com
> v1: https://lore.kernel.org/r/20261202034718.2917551-1-0xbeac@gmail.com
> 
> Related hrtimer trigger UAF report:
>   https://lore.kernel.org/lkml/20261201154946.904264-1-rongh7426@gmail.com/
> 
> Gemini was used to assist with code path verification, QEMU KASAN
> reproduction, and drafting the initial patch; the final code and this
> changelog were reviewed and edited by me.
> 
> Notes:
>   Compile-tested with `make W=1 drivers/iio/trigger/iio-trig-loop.o`
>   (0 warnings). Verified 10/10 iterations of the configfs mkdir/bind/
>   enable/rmdir/disable/re-enable sequence in an x86_64 KASAN QEMU guest
>   with 0 KASAN/BUG/WARNING diagnostics.
> 
>  drivers/iio/trigger/iio-trig-loop.c | 42 ++++++++++++++++++++++++-----
>  1 file changed, 36 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/iio/trigger/iio-trig-loop.c b/drivers/iio/trigger/iio-trig-loop.c
> index e6bea96cc565..29f57da59e73 100644
> --- a/drivers/iio/trigger/iio-trig-loop.c
> +++ b/drivers/iio/trigger/iio-trig-loop.c
> @@ -18,8 +18,10 @@
>   * element kfifo buffer.
>   */
>  
> +#include <linux/cleanup.h>
>  #include <linux/kernel.h>
>  #include <linux/module.h>
> +#include <linux/mutex.h>
>  #include <linux/platform_device.h>
>  #include <linux/slab.h>
>  #include <linux/irq_work.h>
> @@ -35,6 +37,12 @@ struct iio_loop_info {
>  	struct task_struct *task;
>  };
>  
> +/*
> + * Serializes set_trigger_state() and remove(): iio_loop_info may be freed on
> + * configfs release while a consumer still holds a reference to iio_trigger.
> + */
> +static DEFINE_MUTEX(iio_loop_lock);
> +
>  static void iio_loop_release(struct config_item *item)
>  {
>  	struct iio_sw_trigger *swt = to_iio_sw_trigger(item);
> @@ -66,18 +74,28 @@ static int iio_loop_thread(void *data)
>  
>  static int iio_loop_trigger_set_state(struct iio_trigger *trig, bool state)
>  {
> -	struct iio_loop_info *loop_trig = iio_trigger_get_drvdata(trig);
> +	struct iio_loop_info *loop_trig;
> +	struct task_struct *task;
> +
> +	guard(mutex)(&iio_loop_lock);
>  
> +	loop_trig = iio_trigger_get_drvdata(trig);
>  	if (state) {
> -		loop_trig->task = kthread_run(iio_loop_thread,
> -					      trig, trig->name);
> -		if (IS_ERR(loop_trig->task)) {
> +		if (!loop_trig)
> +			return -ENODEV;
> +		if (loop_trig->task)
> +			return -EBUSY;

What is the path to this condition?  Is it papering over a race? If so
add a comment on what that race is.  A bit of ai exploration suggests
that taking the trig->pool_lock up at the level of iio_trigger_attach_pollfunc
/ iio_trigger_detach_pollfunc is the best way to close that race.

If you want to take on that fix go ahead, otherwise I'll get to it sometime
soonish (361 emails to read in my iio folder first!)

> +
> +		task = kthread_run(iio_loop_thread, trig, trig->name);
> +		if (IS_ERR(task)) {
>  			dev_err(&trig->dev,
>  				"failed to create trigger loop thread\n");
> -			return PTR_ERR(loop_trig->task);
> +			return PTR_ERR(task);
>  		}
> -	} else {
> +		loop_trig->task = task;
> +	} else if (loop_trig && loop_trig->task) {
>  		kthread_stop(loop_trig->task);
> +		loop_trig->task = NULL;
>  	}
>  
>  	return 0;
> @@ -123,7 +141,19 @@ err_free_trig_info:
>  
>  static int iio_trig_loop_remove(struct iio_sw_trigger *swt)
>  {
> +	struct iio_loop_info *trig_info;
> +
>  	iio_trigger_unregister(swt->trigger);
> +
> +	scoped_guard(mutex, &iio_loop_lock) {
> +		trig_info = iio_trigger_get_drvdata(swt->trigger);

Given scope of trig_info is in scoped_guard, move the declaration in here
as well.

> +		if (trig_info && trig_info->task) {

How do we get here with trig_info == NULL?
If there isn't a clear path to that I'd rather not imply one by adding
the cehck.


> +			kthread_stop(trig_info->task);
> +			trig_info->task = NULL;
> +		}
> +		iio_trigger_set_drvdata(swt->trigger, NULL);
> +	}
> +
>  	iio_trigger_free(swt->trigger);
>  
>  	return 0;
> 
> base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7

