Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798737554;
	b=W5EyMCSjCkSM2jywMUG1sJrFD013l+hjLiqznkE0VTLYOP4cpsPilzXxTZ1WXsXnqfJE
	 VoueYF22XDl7bf+PFSKw6x07ANWo3KLYVtzbGJ2ncONR6FApKtilN6x3zJ1FSBPOgogYg
	 kFf4//ma6J7lD8g2e40vGy8hflMVBYlZwyPInCJ8oyHn8mIR8/iOnih9jBUSSIpYXnkvZ
	 skQo1BFDQT0rPH6bvq68mPQQooJIFe30lqFkB4m5LqC9l668gtUk/QMlpDO60iLXSpV3R
	 Adt6N5+cLXpjGVCqQCLkiM59oK7WL3fW8+s9Tz8Z8QItaZYcAgu6NkKYi8ZxGHKorzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737554;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=syPgXXKWE4+ep/C672Oorc0mnuOWKVZoU3A4WmGqtYU=;
	b=N0xQGjasVVjPdy2H4CFhRrQpMFM6b48fq1AvV5uhIPBEjWP2Iw7Z0CA/nhBGFF2OLztz
	 +ZvhMYHYS3OCQGYwJ01T5tE903vW8enNGbYsr10/WqTH4BxuGNyBjZYwEjENgLmkWWYKF
	 eOwiVfipWU/Glm2ZBeQVnGTB66zRsFDeHZCqTklLMIHAdx4EypJsDNupPKW9SXmkGmjbW
	 /JxJJt3DMf9hfkniRZ/WLVb5aZ0tCPmFHOF3kx9cWaNoJYM1mXhrgxaIty9MxDaLtWSKP
	 wF7GfPI7rLZhTNEVErzSFcXVNzKkKsm30tczoWvJGiC6s/qtsk28T2A8ZBBphlO8q9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvuZW98R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FBD1606A31F;
	Thu, 31 Dec 2026 17:19:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvuZW98R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E3E41F000C4;
	Thu, 31 Dec 2026 17:19:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798737554;
	bh=syPgXXKWE4+ep/C672Oorc0mnuOWKVZoU3A4WmGqtYU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=gvuZW98RUl7CgfY95K9RSWFGHE0pxP+MOU4yUDUawgYJ7jxohlLnThO0mF0uun6X8
	 CGa38AJnAdtTLBmPyDmX4P0fUc8c9CnaOR7KahrVtj/0QRWaMChC+gEOMvE/TN9SEh
	 Z1wzTSJYg5RctNucAXUoYkVwr9SQwWd/UE+FNKuhkOKpoazKblYb2InLAdkNyndBg2
	 ug6TnglotR48whU/mjP5dxDbbRQPTSWlEkjzAtDB1Iu1P/GcqhFXRbj0weqBLyirtw
	 y9A4U9sN1yjl89elHwrt1HX0WAxKA+E9ECQnXO6gxtIQWwqM/m4ZkldQ6Os04J1KWp
	 25emzudSzxJ1g==
Date: Thu, 31 Dec 2026 17:19:06 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v4 1/2] iio: trigger: serialize pollfunc attach and
 detach with pool_lock
Message-ID: <20261231171906.330c0ac4@jic23-hlaptop>
In-Reply-To: <20261230062749.1388607-2-0xbeac@gmail.com>
References: <20261230062749.1388607-1-0xbeac@gmail.com>
	<20261230062749.1388607-2-0xbeac@gmail.com>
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

On Wed, 30 Dec 2026 14:27:48 +0800
Yuansheng Yang <0xbeac@gmail.com> wrote:

> iio_trigger_attach_poll_func() and iio_trigger_detach_poll_func() only
> take trig->pool_lock inside iio_trigger_get_irq() and
> iio_trigger_put_irq(). Checking whether the trigger pool is empty or has
> a single remaining user, calling trig->ops->set_trigger_state(), and
> updating trig->attached_own_device are all performed outside
> trig->pool_lock.
> 
> Callers serialize per consumer device via iio_dev_opaque->mlock rather
> than per trigger. When two consumer devices share a trigger and attach
> or detach concurrently:
> 
> - Two attaches can both see bitmap_empty(trig->pool, ...) == true and
>   call set_trigger_state(trig, true) twice (for example, leaking a
>   running kthread in iio-trig-loop).
> - Two detaches from the last two consumers can both see
>   bitmap_weight(trig->pool, ...) == 2 and skip set_trigger_state(trig,
>   false), leaving the trigger active with no consumers attached.
> - Concurrent attach and detach can run set_trigger_state() transitions
>   out of order with respect to trig->pool updates.
> 
> Hold trig->pool_lock across iio_trigger_attach_poll_func() and
> iio_trigger_detach_poll_func(), moving the goto-based attach path into
> __iio_trigger_attach_poll_func() to avoid mixing guard() with goto, and
> replace the inner pool_lock guards in iio_trigger_get_irq() and
> iio_trigger_put_irq() with lockdep_assert_held().
> 
> Suggested-by: Jonathan Cameron <jic23@kernel.org>

Really it was a sashiko suggestion IIRC.  I just commented that it was a good one :)

> Fixes: d96d1337e339 ("staging:iio: Add infrastructure for irq_chip based triggers")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>

Other than preferring the __must_hold() style lock markings this looks good to me.
However it is in code that affects pretty much everyone using IIO so it is definitely one
I'd like more eyes on!

> ---
> Changes in v4:
> - New patch to close the pollfunc attach/detach race at the IIO trigger
>   core level, removing the need for the -EBUSY check in iio-trig-loop.
> 
> Gemini was used to assist with code path verification, QEMU KASAN
> testing, and drafting this patch; the final code and changelog were
> reviewed and edited by me.
> 
>  drivers/iio/industrialio-trigger.c | 45 ++++++++++++++++++++----------
>  1 file changed, 31 insertions(+), 14 deletions(-)
> 
> diff --git a/drivers/iio/industrialio-trigger.c b/drivers/iio/industrialio-trigger.c
> index edd00eeaddae..e89014a4e478 100644
> --- a/drivers/iio/industrialio-trigger.c
> +++ b/drivers/iio/industrialio-trigger.c
> @@ -11,6 +11,8 @@
>  #include <linux/device.h>
>  #include <linux/interrupt.h>
>  #include <linux/list.h>
> +#include <linux/lockdep.h>
> +#include <linux/mutex.h>
>  #include <linux/slab.h>
>  
>  #include <linux/iio/iio.h>
> @@ -252,20 +254,21 @@ static int iio_trigger_get_irq(struct iio_trigger *trig)
>  {
>  	int ret;
>  
> -	scoped_guard(mutex, &trig->pool_lock) {
> -		ret = bitmap_find_free_region(trig->pool,
> -					      CONFIG_IIO_CONSUMERS_PER_TRIGGER,
> -					      ilog2(1));
> -		if (ret < 0)
> -			return ret;
> -	}
> +	lockdep_assert_held(&trig->pool_lock);

Can we use __must_hold()?   Good to catch this stuff at compile time
if we can and that stuff is all enabled for recent clang for all IIO.

> +
> +	ret = bitmap_find_free_region(trig->pool,
> +				      CONFIG_IIO_CONSUMERS_PER_TRIGGER,
> +				      ilog2(1));
> +	if (ret < 0)
> +		return ret;
>  
>  	return ret + trig->subirq_base;
>  }
>  
>  static void iio_trigger_put_irq(struct iio_trigger *trig, int irq)
>  {
> -	guard(mutex)(&trig->pool_lock);
> +	lockdep_assert_held(&trig->pool_lock);

likewise.

> +
>  	clear_bit(irq - trig->subirq_base, trig->pool);
>  }
>  
> @@ -276,14 +279,17 @@ static void iio_trigger_put_irq(struct iio_trigger *trig, int irq)
>   * the relevant function is in there may be the best option.
>   */
>  /* Worth protecting against double additions? */
> -int iio_trigger_attach_poll_func(struct iio_trigger *trig,
> -				 struct iio_poll_func *pf)
> +static int __iio_trigger_attach_poll_func(struct iio_trigger *trig,
> +					  struct iio_poll_func *pf)
>  {
>  	struct iio_dev_opaque *iio_dev_opaque = to_iio_dev_opaque(pf->indio_dev);
> -	bool notinuse =
> -		bitmap_empty(trig->pool, CONFIG_IIO_CONSUMERS_PER_TRIGGER);
> +	bool notinuse;
>  	int ret = 0;
>  
> +	lockdep_assert_held(&trig->pool_lock);

and here.  Basically if we can do it at compile time I'm not sure lockdep
adds much value.

> +
> +	notinuse = bitmap_empty(trig->pool, CONFIG_IIO_CONSUMERS_PER_TRIGGER);
> +
>  	/* Prevent the module from being removed whilst attached to a trigger */
>  	__module_get(iio_dev_opaque->driver_module);
>  
> @@ -329,14 +335,25 @@ out_put_module:
>  	return ret;
>  }
>  
> +int iio_trigger_attach_poll_func(struct iio_trigger *trig,
> +				 struct iio_poll_func *pf)
> +{
> +	guard(mutex)(&trig->pool_lock);
> +
> +	return __iio_trigger_attach_poll_func(trig, pf);
> +}
> +
>  int iio_trigger_detach_poll_func(struct iio_trigger *trig,
>  				 struct iio_poll_func *pf)
>  {
>  	struct iio_dev_opaque *iio_dev_opaque = to_iio_dev_opaque(pf->indio_dev);
> -	bool no_other_users =
> -		bitmap_weight(trig->pool, CONFIG_IIO_CONSUMERS_PER_TRIGGER) == 1;
> +	bool no_other_users;
>  	int ret = 0;
>  
> +	guard(mutex)(&trig->pool_lock);
> +
> +	no_other_users =
> +		bitmap_weight(trig->pool, CONFIG_IIO_CONSUMERS_PER_TRIGGER) == 1;
>  	if (trig->ops && trig->ops->set_trigger_state && no_other_users) {
>  		ret = trig->ops->set_trigger_state(trig, false);
>  		if (ret)

