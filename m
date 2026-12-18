Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620415;
	b=AQF9+xcARCnA1mn/nzQHtGiHtuS4z0+Hg+8BgvFqZdPnjX3kcwcX4/WVnaqh8OeMmwcQ
	 xSEkOfK+2LXt7NyvEVLbF5KoB59pUpTOTtTRdZk5Dj25uct6jxRVrcoqBvZOXUEx3pgt/
	 VjIVCHCKTl22uAiRzi/VySNbrnyfu9GRM5gr/nu5Zh/Wnl3sOK3c6ni6S1HaM+zZoTuNZ
	 UEiQH0HzffVct7U1CwCO8MpXbDkE4/tm2fyp2KQOhNdI03O7YsY4XtCb1SawAGkP0BtS9
	 3gZOV4dPW0ybwZJ+1NuFqJleluD+wT+JMHyVWiSyx9Jx5BoooT2ecZCRHcV54dEZqVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620415;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XaqDgo8xeiQoQ+YUN+CM3ynwwaGFk8oX62zZKJmD6eM=;
	b=U/qR+SUt5aQUXmxNCRWPG9taWEok6/XzqQu+jHuq4EvWA1q/yJ3rxvC2wkB/0iHnUezs
	 VAwJEK8EgGUFWHLLtIFhuyRBgWzEdSMxliMVmwEAlYBa2w9scoJfyMR3/OKTWeXu2Y4T/
	 N8ZRemmBgOi7PZ+40n2RGSaDqPgSzxBBgLmIMT+CMb0bKnguO/RlZko7rNxxrLNyrygKV
	 X0AjJcFfwxU+x6pLmNkym240cRbWLwr4RcUEUMuHveUpvudq/PmwjMhlYLbxVfJ3xEZZu
	 urZEhZJltmHcyZ1z3CSwaSVc1JNfVSjzPveI/c874bm2fHSIsj27dHCE9P4T3KTyHsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ovi/aiId";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67D0C606A331;
	Fri, 18 Dec 2026 19:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ovi/aiId
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 646AE1F000D9;
	Fri, 18 Dec 2026 19:00:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797620415;
	bh=XaqDgo8xeiQoQ+YUN+CM3ynwwaGFk8oX62zZKJmD6eM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Ovi/aiIdCxlHqpKdD99yY5NAIbz59bQrOO5JK6k1pWyEmj9t65PTcwkFBMFBZRjO0
	 KWvlOTxOp70Gab9elKvHXFWrLJZbEJYRP4yzSDsA1KyS8t1xX7VMibX7naDpmZTdei
	 KGlwm1fNvWjE+Kh6gcBT0V9Aq/dO1H4dH8TgCYsHzKHJ3CPQEnQNfgqd3XJLcIpRK8
	 HXfCsChC9USjeRIT5R+DhiPywRgJ63FRmA82OXDVj1alkXyv5oOjcPKSyUeOmRDFkQ
	 YwCkiu8UkEUFhVTBuDBi1fg1So8VG4UBK6qb0VoPDDe5Rzl2QKNk6oaAHXTqIDHwET
	 l6zaQNRIKCFBg==
Date: Fri, 18 Dec 2026 19:00:08 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Ayush Kumar <ayushkumar2.0ds@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] iio: adc: ti-ads1100: fix unbalanced regulator
 disable at unbind
Message-ID: <20261218190008.16f6e01c@jic23-hlaptop>
In-Reply-To: <20261213033613.14295-1-ayushkumar2.0ds@gmail.com>
References: <20261213033613.14295-1-ayushkumar2.0ds@gmail.com>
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

On Sun, 13 Dec 2026 09:06:13 +0530
Ayush Kumar <ayushkumar2.0ds@gmail.com> wrote:

> At unbind, the action of devm_pm_runtime_enable() calls
> pm_runtime_dont_use_autosuspend(), which runtime suspends the device if
> it is still active, and then disables runtime PM. Either way vdd is off

There is also the path were runtime pm isn't even built and
all this stuff does nothing at all.  In that case vdd isn't off.
Code is fine wrt that corner, but the description maybe needs tweaking
to not be so certain that the power is off.


> by the time the actions registered before it run, so
> ads1100_disable_continuous() writes to a powered-down chip and
> ads1100_reg_disable() disables vdd a second time:
> 
>   unbalanced disables for regulator-dummy
>   WARNING: ... at drivers/regulator/core.c:3027 _regulator_disable+0x164/0x2a8
> 
> Keep track of vdd in the runtime PM callbacks, and skip both actions
> when runtime suspend has already done their work.
> 
> Fixes: 541880542f2b ("iio: adc: Add TI ADS1100 and ADS1000")
> Suggested-by: Jonathan Cameron <jic23@kernel.org>
> Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>

https://sashiko.dev/#/patchset/20261213033613.14295-1-ayushkumar2.0ds%40gmail.com
I'd ignore the corner of regulator_disable failing in suspend
causing a warning. That's fine if it happens.

The first bit might be true. I didn't check but is only about
whether the write actually goes anywhere or not.

One other thing inline. 

> ---
> 
> Notes:
>     Changes in v2:
>     - Keep track of vdd in the runtime PM callbacks and skip what runtime
>       suspend has already done, instead of resuming the device before
>       runtime PM is disabled at unbind (Jonathan).
>     - Moved the notes on how the bug was found and tested below the ---
>       line (Andy, Jonathan).
>     
>     Tested on Linux 6.8 with the same change to the driver's v6.8 source,
>     bound to a simulated chip: unbound after autosuspend, unbound right
>     after a read (device active), and bound where no chip answers (probe
>     fails in ads1100_setup()). None of them warns "unbalanced disables",
>     and the regulator's user count comes back to where it was; without the
>     change both unbinds warn. Not tested on hardware.
>     
>     Found by a test harness that runs the driver's own source against
>     simulated chips. The patch, and the harness, were written with the
>     help of an AI coding assistant (Claude).
>     
>     v1: https://lore.kernel.org/all/20261211202724.72070-1-ayushkumar2.0ds@gmail.com/
> 
>  drivers/iio/adc/ti-ads1100.c | 22 +++++++++++++++++-----
>  1 file changed, 17 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/iio/adc/ti-ads1100.c b/drivers/iio/adc/ti-ads1100.c
> index 9957c4d81..1cddfbd0b 100644
> --- a/drivers/iio/adc/ti-ads1100.c
> +++ b/drivers/iio/adc/ti-ads1100.c
> @@ -79,6 +79,7 @@ struct ads1100_data {
>  	const struct ads1100_config *chip_info;
>  	u8 config;
>  	bool supports_data_rate;
> +	bool vdd_enabled;
>  };
>  
>  static const struct iio_chan_spec ads1100_channel = {
> @@ -425,14 +426,22 @@ static int ads1100_setup(struct ads1100_data *data)
>  	return 0;
>  }
>  
> -static void ads1100_reg_disable(void *reg)
> +static void ads1100_reg_disable(void *arg)
>  {
> -	regulator_disable(reg);
> +	struct ads1100_data *data = arg;
> +
> +	/* Runtime suspend may have disabled vdd already */
> +	if (data->vdd_enabled)
> +		regulator_disable(data->reg_vdd);
>  }
>  
> -static void ads1100_disable_continuous(void *data)
> +static void ads1100_disable_continuous(void *arg)
>  {
> -	ads1100_set_config_bits(data, ADS1100_CFG_SC, ADS1100_SINGLESHOT);
> +	struct ads1100_data *data = arg;
> +
> +	/* Runtime suspend has already selected single-shot mode */
> +	if (data->vdd_enabled)
> +		ads1100_set_config_bits(data, ADS1100_CFG_SC, ADS1100_SINGLESHOT);

If this is idempotent (which I'd expect) just call in unconditionally.

>  }
>  
>  static int ads1100_probe(struct i2c_client *client)
> @@ -471,8 +480,9 @@ static int ads1100_probe(struct i2c_client *client)
>  	if (ret < 0)
>  		return dev_err_probe(dev, ret,
>  				     "Failed to enable vdd regulator\n");
> +	data->vdd_enabled = true;
>  
> -	ret = devm_add_action_or_reset(dev, ads1100_reg_disable, data->reg_vdd);
> +	ret = devm_add_action_or_reset(dev, ads1100_reg_disable, data);
>  	if (ret)
>  		return ret;
>  
> @@ -508,6 +518,7 @@ static int ads1100_runtime_suspend(struct device *dev)
>  
>  	ads1100_set_config_bits(data, ADS1100_CFG_SC, ADS1100_SINGLESHOT);
>  	regulator_disable(data->reg_vdd);
> +	data->vdd_enabled = false;
>  
>  	return 0;
>  }
> @@ -522,6 +533,7 @@ static int ads1100_runtime_resume(struct device *dev)
>  		dev_err(&data->client->dev, "Failed to enable Vdd\n");
>  		return ret;
>  	}
> +	data->vdd_enabled = true;
>  
>  	/*
>  	 * We'll always change the mode bit in the config register, so there is

