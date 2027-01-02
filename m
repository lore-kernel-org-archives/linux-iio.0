Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897773;
	b=1qixK6Enl4IUnjExX+UiUth7vxWYPsGUCa+soI814UaKyIyaVN2hLLi4RVx4VduJFbPi
	 GhacRHVjUBGYrvkVbXLcjzS2mD4iaPj57HIl/W8hNtl5gK142n3HNJYsroDI3a09fc9Q8
	 jxK+65tlcsRSMuiRelpucW1BbYipvWx+fLXvmNKamygHURHWWQYP/knsKmAIb1+etYHOJ
	 YtByxW1D8sU2hHen7FAbS/66OjuaDZwiamGmzCnA+Zvc91CCiUHBOHieH0nOoCo4KWpWf
	 tDk+IEJIUXPoIL1ju8FBnMRuox/tSSIGpY3Ff7P9Lkv1hfZC1T1IK8HQRQESyCgE55A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897773;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=glCJk39OGc6nz0z2fLLleClIc7lNOFmp5TGbF+SavOI=;
	b=okRmgpdOMuHbrydfTNWIDWHsOvJ5kuQKCV/xyOxVMuotju5tki6lv1wPqv88Gd3+BLlb
	 RML/159r0GVoTPHGp3O2KK+GA4/mct2EHKQWKH77T7h1VOP/AMz4VEQr0UMsaxUZUSiIk
	 yAVVRFKEzwMBA64ARtkEN7ypWk8AQCKcSnYLrnL23YoXOdfhoUt5U47zB2JgDP3GZku9a
	 y7bwiNdqwmG76swGB0MoYa5HY6hmJGYZeFzEScfRoaRhgSz/LJMREVXBlc36Es44Fwi9t
	 eXsFGVcBKMqUoKQmFPMkUDm6tuFdmBPHtT6UBgDrUIKqZLtXoZXM0V2SPpgar7Imx5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DYcIeVCf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F4F606A31F
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 13:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DYcIeVCf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82FB51F000C4;
	Sat,  2 Jan 2027 13:49:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798897773;
	bh=glCJk39OGc6nz0z2fLLleClIc7lNOFmp5TGbF+SavOI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=DYcIeVCfRD6ByXqJaEpCkuuyTgQsUw5csj7/M+lP70jisi8tAHdm0qcspvtHKbp6L
	 xqcDywnV6ME+MAXr1E5F9P6lN0kVOQUIFzOCBF9ZrCUkmxVUFuWVmFmNKXs3MA/czw
	 ZNfZMk8IIW3cPCtT9vxg6/Wpv21WJeVlVIT2HNa4oPQE2Ucq3WHUV2RThicMNbM4VF
	 0G5dKH+DH55IKVM07bZg/HRUW0gZ5uBWCZiAexB8KS9sXuLP2eCKt5Wk4eKrd2ivEx
	 b3z+cQExBKP1OIBNntrO155h7/JE8LQycwvWoT/aghAN8o50yOE/Hxz8Xfcua0IMi7
	 4x0Km1MSk/lyA==
Date: Sat, 2 Jan 2027 13:49:24 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Linus Walleij
 <linusw@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: magnetometer: yas530: Handle runtime resume
 failures
Message-ID: <20270102134924.61ae6b11@jic23-hlaptop>
In-Reply-To: <20270101074557.408-1-liu1298662399@gmail.com>
References: <20270101074557.408-1-liu1298662399@gmail.com>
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

> YAS530 raw and buffered reads can measure after runtime resume
> fails to enable supplies or initialize the sensor. Remove can then
> disable regulator references already released by the failed resume.
> 
> Return resume errors before measurement and enable runtime PM before
> IIO registration. Add PM and supply cleanup on registration failure.
> If remove cannot resume a SUSPENDED device, skip its final bulk
> disable. Propagate a regulator disable error from runtime suspend.
> 
> AI helped review and draft the changes. QEMU/KUnit covered read, probe,
> remove and suspend faults with a shared supply counter; it did not test
> two-rail rollback or physical hardware.
> 
> Fixes: de8860b1ed47 ("iio: magnetometer: Add driver for Yamaha YAS530")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
A lot of feedback in here is similar to in earlier patches + you used
different solutions for some of the same problems here.

In general, when relatively new to a subsystem post just one patch of
a particular type and wait for review of that to complete before taking
what you learnt from that and applying it to other things you have queued up.

> ---
> 
> diff --git a/drivers/iio/magnetometer/yamaha-yas530.c b/drivers/iio/magnetometer/yamaha-yas530.c
> index f9afe9a59464..6f695912c91b 100644
> --- a/drivers/iio/magnetometer/yamaha-yas530.c
> +++ b/drivers/iio/magnetometer/yamaha-yas530.c
> @@ -622,7 +622,9 @@ static int yas5xx_read_raw(struct iio_dev *indio_dev,
>  	switch (mask) {
>  	case IIO_CHAN_INFO_PROCESSED:
>  	case IIO_CHAN_INFO_RAW:
> -		pm_runtime_get_sync(yas5xx->dev);
> +		ret = pm_runtime_resume_and_get(yas5xx->dev);
> +		if (ret)
> +			return ret;
>  		ret = ci->get_measure(yas5xx, &t, &x, &y, &z);
>  		pm_runtime_put_autosuspend(yas5xx->dev);
>  		if (ret)
> @@ -662,7 +664,11 @@ static void yas5xx_fill_buffer(struct iio_dev *indio_dev)
>  	s32 t, x, y, z;
>  	int ret;
>  
> -	pm_runtime_get_sync(yas5xx->dev);
> +	ret = pm_runtime_resume_and_get(yas5xx->dev);
> +	if (ret) {
> +		dev_err(yas5xx->dev, "error resuming device\n");
> +		return;
> +	}
>  	ret = ci->get_measure(yas5xx, &t, &x, &y, &z);
>  	pm_runtime_put_autosuspend(yas5xx->dev);
>  	if (ret) {
> @@ -1394,6 +1400,7 @@ static int yas5xx_probe(struct i2c_client *i2c)
>  	struct device *dev = &i2c->dev;
>  	struct yas5xx *yas5xx;
>  	const struct yas5xx_chip_info *ci;
> +	bool pm_needs_suspend = false;
>  	int id_check;
>  	int ret;
>  
> @@ -1488,19 +1495,27 @@ static int yas5xx_probe(struct i2c_client *i2c)
>  		goto assert_reset;
>  	}
>  
> -	ret = iio_device_register(indio_dev);
> +	/* Take runtime PM online */
> +	pm_runtime_get_noresume(dev);

This dance is something we thought was needed a while back but really isn't.
There is no need to take a reference in probe at all.  The put is not needed
to drive an autosuspend decision.

You will need to potentially handle the corner case of a runtime suspend racing
with iio_device_register().  That particular one is a new bit of feedback from
Sashiko so I haven't looked at exactly how that would happen yet.


> +	ret = pm_runtime_set_active(dev);
>  	if (ret) {
> -		dev_err_probe(dev, ret, "device register failed\n");
> +		pm_runtime_put_noidle(dev);
>  		goto cleanup_buffer;
>  	}
> -
> -	/* Take runtime PM online */
> -	pm_runtime_get_noresume(dev);
> -	pm_runtime_set_active(dev);
>  	pm_runtime_enable(dev);
>  
>  	pm_runtime_set_autosuspend_delay(dev, YAS5XX_AUTOSUSPEND_DELAY_MS);
>  	pm_runtime_use_autosuspend(dev);
> +
> +	ret = iio_device_register(indio_dev);
> +	if (ret) {
> +		dev_err_probe(dev, ret, "device register failed\n");
> +		pm_runtime_disable(dev);
> +		pm_runtime_put_noidle(dev);
> +		pm_needs_suspend = true;
> +		goto cleanup_buffer;

For consistent style this lot should be in the goto below under a new label.

> +	}
> +
>  	pm_runtime_put(dev);
>  
>  	return 0;
> @@ -1511,6 +1526,8 @@ assert_reset:
>  	gpiod_set_value_cansleep(yas5xx->reset, 1);
>  reg_off:
>  	regulator_bulk_disable(ARRAY_SIZE(yas5xx->regs), yas5xx->regs);
> +	if (pm_needs_suspend)
> +		pm_runtime_set_suspended(dev);

This ordering should be reverse of calls to setup above. So move it up
in probe so that is true.

>  
>  	return ret;
>  }
> @@ -1520,6 +1537,7 @@ static void yas5xx_remove(struct i2c_client *i2c)
>  	struct iio_dev *indio_dev = i2c_get_clientdata(i2c);
>  	struct yas5xx *yas5xx = iio_priv(indio_dev);
>  	struct device *dev = &i2c->dev;
> +	int ret;
>  
>  	iio_device_unregister(indio_dev);
>  	iio_triggered_buffer_cleanup(indio_dev);
> @@ -1528,11 +1546,15 @@ static void yas5xx_remove(struct i2c_client *i2c)
>  	 * also call pm_runtime* functions and race with our disable
>  	 * code. Disable PM runtime in orderly fashion and power down.
>  	 */
> -	pm_runtime_get_sync(dev);
> -	pm_runtime_put_noidle(dev);
> +	ret = pm_runtime_resume_and_get(dev);
> +	if (ret)
> +		dev_warn(dev, "failed to resume before removal: %d\n", ret);
> +	else
> +		pm_runtime_put_noidle(dev);

Why do we need to get it at all? Just put the gpio under the status_suspended
check as well.

>  	pm_runtime_disable(dev);
>  	gpiod_set_value_cansleep(yas5xx->reset, 1);
> -	regulator_bulk_disable(ARRAY_SIZE(yas5xx->regs), yas5xx->regs);
> +	if (!pm_runtime_status_suspended(dev))
> +		regulator_bulk_disable(ARRAY_SIZE(yas5xx->regs), yas5xx->regs);
>  }
>  
>  static int yas5xx_runtime_suspend(struct device *dev)
> @@ -1541,9 +1563,7 @@ static int yas5xx_runtime_suspend(struct device *dev)
>  	struct yas5xx *yas5xx = iio_priv(indio_dev);
https://sashiko.dev/#/patchset/20270101074557.408-1-liu1298662399%40gmail.com

Calls out that you need to set the gpio back if suspend fails as everything
assumes not suspended so a subsequent resume path doesn't call the resume
callback.

>  
>  	gpiod_set_value_cansleep(yas5xx->reset, 1);
> -	regulator_bulk_disable(ARRAY_SIZE(yas5xx->regs), yas5xx->regs);
> -
> -	return 0;
> +	return regulator_bulk_disable(ARRAY_SIZE(yas5xx->regs), yas5xx->regs);
>  }
>  
>  static int yas5xx_runtime_resume(struct device *dev)

