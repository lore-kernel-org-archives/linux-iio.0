Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798743157;
	b=vA+n60qXVRLBPnq4/M4P1DneK5YJhTp+7MKTW2s5eKOKF0I6iFkGuWFtuCFU2cWBtHRt
	 /76z6MkZy67rmQHv2URcPl441wthYTArMpWL16FM/SyjOsOGkGjstAVzZ3QAYQcHBIWtr
	 EyP+CNlwAYB5UixvzuWWQVIt4uagSF36FUy2T4X+KSsZUBRofzhD+XJkt1xthBPSx4L6E
	 0kohEMeCtJFrDWOS0cWUfIv9kT/xXIwrhcxFgo7zesCWTGmsvSWp5Yl5/BT4h9mkWkhur
	 VfEucFbqyK3gCKg1uBN/vpXFeFnC28dJ263QQ5rfX89auTthqpzLul7gdJjbsAiR40g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743157;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OSDH33r+uV9gf+L/FEM+OV12Fi/RH+JIwFJszPqYHaQ=;
	b=I/TCatprLKs5I4tjjboO9Kq6REmPbosYC+/8pGphGg2PQBIfrNq4eOY784PRRtIEUJTN
	 sneuTwHXU2PT6AFuxdUK7HBAUCwjkb0vvHmWXaJr5H4w7to7rOMs61gzDh61hz8y+n9fW
	 AyLcIbuh1jJpJh6wMnE8UkTr1aCn9odn4QwhFA+cGAbZJ5qdURSKu6Vv0C22+A5+YnmbW
	 ZW2Mq58HJnHuS4vboJNPuvL9p/gAqW8/qJbs06Wjpfet2vHz/L3gA3fn4EJaW0LGvGMFB
	 rVOj955nYx2vQBJ1wJe1+u026KGc7MySYNGj3k4uy43IhMGgi0K9efLkMPbEpxKGZ2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mL3JK+HK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8317D606A31F;
	Thu, 31 Dec 2026 18:52:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mL3JK+HK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9D111F000C4;
	Thu, 31 Dec 2026 18:52:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798743157;
	bh=OSDH33r+uV9gf+L/FEM+OV12Fi/RH+JIwFJszPqYHaQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=mL3JK+HKcsbnMhS+GRS173fKuX3qXNtMV6J2oqiNMF6T129gkymMG0K8ctqIlASO/
	 jO+vWsze2anN752a+s7Ho2hP2/Q9IHIFjM2nFYuKR+Qs9bd+kaOFsBQMX2qO3FWsu3
	 zVrQQrPYIoXWUK+OSfymhpTTBoGAveEE3Auot5g3YxP97BqHd0qQRXqddCMF0wdXGF
	 EyDljLE6mjFEerSrAREAGhGwsDB3koIhaSZsHIGM0ApRazNv/wt5GFA3hM2HntFAPB
	 ZOgSS2v5WSWBWa68ScsKzwnIhwqg3gq86VEzPKPrLo7e2971lqmjsKPui15L1hHkK7
	 jK8aO9HpyDfhQ==
Date: Thu, 31 Dec 2026 18:52:21 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Olivier Moysan <olivier.moysan@foss.st.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>, Stephen Boyd
 <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet
 <jbrunet+clk@baylibre.com>, Philipp Zabel <p.zabel@pengutronix.de>, Sumit
 Semwal <sumit.semwal@linaro.org>, Christian =?UTF-8?B?S8O2bmln?=
 <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>, Arnaud
 Pouliquen <arnaud.pouliquen@foss.st.com>, "Liam Girdwood"
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, "Jaroslav Kysela"
 <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 <linux-iio@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
 <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <linux-clk@vger.kernel.org>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-sound@vger.kernel.org>
Subject: Re: [PATCH v3 02/12] iio: adc: stm32-mdf: add core registration
Message-ID: <20261231185221.62291b3b@jic23-hlaptop>
In-Reply-To: <20261215-upstream_mdf_v2-v3-2-62589170d6fd@foss.st.com>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
	<20261215-upstream_mdf_v2-v3-2-62589170d6fd@foss.st.com>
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

On Tue, 15 Dec 2026 18:38:07 +0100
Olivier Moysan <olivier.moysan@foss.st.com> wrote:

> The STM32 multifunction digital filter (MDF) shares its register bank,
> kernel clock and power resources between serial interfaces and digital
> filters. Add a core driver to manage these common resources on STM32MP2.
> 
> Check the number of filter actually supported from identification
> registers.
> 
> Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
Seems like this is going to remain in flux whilst dt bindings settle down.
So just a quick review for stuff that jumped out at me.

Thanks,

Jonathan

> diff --git a/drivers/iio/adc/stm32-mdf-core.c b/drivers/iio/adc/stm32-mdf-core.c
> new file mode 100644
> index 000000000000..3a66a86f0aef
> --- /dev/null
> +++ b/drivers/iio/adc/stm32-mdf-core.c

> +#include <linux/types.h>

> +
> +/*

Smells like kernel doc so why not
/** ?

Then the scripts will shout at you if you is documenting something new.

> + * struct stm32_mdf_priv - STM32 MDF private data
> + * @mdf: mdf common data
> + * @dev: MDF core device
> + * @regmap: regmap for register read/write
> + * @kclk: mdf kernel clock handle
> + * @kclk_rate_hz: kernel clock rate at probe, in Hz
> + * @n_active_ch: number of active channels
> + * @state_lock: serialize channel startup and shutdown
> + * @lock: lock to manage common resources
> + */
> +struct stm32_mdf_priv {
> +	struct stm32_mdf mdf;
> +	struct device *dev;
> +	struct regmap *regmap;
> +	struct clk *kclk;
> +	unsigned long kclk_rate_hz;
> +	int n_active_ch;
> +	struct mutex state_lock; /* Protect channel startup and shutdown */
> +	spinlock_t lock; /* Manage common resources race conditions */
> +};

> +/**
> + * stm32_mdf_core_start_mdf() - Start the MDF clock generator
> + * @mdf: MDF instance
> + *
> + * Enable the MDF clocks on first active channel. The kernel clock rate is made exclusive while
> + * channels are active.
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int stm32_mdf_core_start_mdf(struct stm32_mdf *mdf)
> +{
> +	struct stm32_mdf_priv *priv = to_stm32_mdf_priv(mdf);
> +	struct device *dev = priv->dev;
> +	unsigned int val;
> +	int ret;
> +
> +	guard(mutex)(&priv->state_lock);

See cleanup.h. Mixing stuff form there with gotos is not a good plan.
This is probably fine in practice, but Linus has made it very clear he
considers mixing the two to be bad practice.  In this case, just do
it the old fashioned way.

> +	if (++priv->n_active_ch == 1) {
> +		ret = pm_runtime_resume_and_get(dev);
> +		if (ret < 0)
> +			goto err;
> +
> +		/* Enable PROCDIV and CCKDIV clock dividers */
> +		ret = regmap_set_bits(priv->regmap, MDF_CKGCR_REG, MDF_CKG_CKGDEN);
> +		if (ret < 0)
> +			goto pm_put;
> +
> +		/* Read the live CKGACTIVE bit without changing the cached configuration. */
> +		ret = regmap_read_bypassed(priv->regmap, MDF_CKGCR_REG, &val);
> +		if (ret)
> +			goto disable_ckg;
> +		if (!(val & MDF_CKG_ACTIVE)) {
> +			ret = -EINVAL;
> +			dev_err(dev, "MDF clock not active\n");
> +			goto disable_ckg;
> +		}
> +
> +		ret = clk_rate_exclusive_get(priv->kclk);
> +		if (ret)
> +			goto disable_ckg;
> +	}
> +
> +	return 0;
> +
> +disable_ckg:
> +	regmap_clear_bits(priv->regmap, MDF_CKGCR_REG, MDF_CKG_CKGDEN);
> +pm_put:
> +	pm_runtime_put_sync(dev);
> +err:
> +	priv->n_active_ch--;
> +
> +	return ret;
> +}
> +EXPORT_SYMBOL_FOR_MODULES(stm32_mdf_core_start_mdf, "stm32-mdf-adc");

> +static int stm32_mdf_core_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	struct stm32_mdf_priv *priv;
> +	void __iomem *base;
> +	int ret;
> +
> +	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);

devm_kzalloc_obj() is now used tree wide for this sort of thing.

> +	if (!priv)
> +		return -ENOMEM;
> +	priv->dev = dev;
> +	mutex_init(&priv->state_lock);

devm_mutex_init() appropriate?  Small gain in debugging but if it is easy to
do it's a nice to have.

> +	spin_lock_init(&priv->lock);
> +
> +	base = devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(base))
> +		return PTR_ERR(base);
> +
> +	priv->kclk = devm_clk_get(dev, NULL);
> +	if (IS_ERR(priv->kclk))
> +		return dev_err_probe(dev, PTR_ERR(priv->kclk), "Failed to get kernel clock\n");
> +	priv->mdf.kclk = priv->kclk;

Perhaps a comment to justify the two copies?

> +
> +	ret = stm32_mdf_core_reset(dev);
> +	if (ret)
> +		return ret;
> +
> +	priv->regmap = stm32_mdf_regmap_init(dev, priv->kclk, base, &stm32_mdf_regmap_cfg);
> +	if (IS_ERR(priv->regmap))
> +		return dev_err_probe(dev, PTR_ERR(priv->regmap), "Regmap init error\n");
> +
> +	ret = stm32_mdf_core_identification(pdev, priv);
> +	if (ret)
> +		return ret;
> +
> +	priv->kclk_rate_hz = clk_get_rate(priv->kclk);
> +
> +	INIT_LIST_HEAD(&priv->mdf.filter_list);
> +
> +	platform_set_drvdata(pdev, &priv->mdf);
> +
> +	pm_runtime_get_noresume(dev);

Why do we need this? If we exit with device set_active() and no reference held
I think the core turns us off anyway (it definitely does when autosuspend is
in use, but I think it was more general last time I checked).

Is it just so we can balance with the calls in remove, or do we need
an elevated reference count for some reason?  Could something else trigger
a suspend otherwise?

> +	pm_runtime_set_active(dev);
> +	pm_runtime_enable(dev);
> +
> +	ret = of_platform_populate(dev_of_node(dev), NULL, NULL, dev);
> +	if (ret)
> +		goto pm_put;
> +
> +	pm_runtime_put(dev);
> +
> +	return 0;
> +
> +pm_put:
> +	pm_runtime_disable(dev);
> +	pm_runtime_set_suspended(dev);
> +	pm_runtime_put_noidle(dev);
> +
> +	return ret;
> +}
> +
> +static void stm32_mdf_core_remove(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +
> +	pm_runtime_get_sync(dev);
> +	of_platform_depopulate(dev);
> +	pm_runtime_disable(dev);
> +	pm_runtime_set_suspended(dev);

I'm curious that we claim it's suspended, but nothing in here current
turns anything off.  Maybe that's in later patches?  

> +	pm_runtime_put_noidle(dev);
> +}
> +
> +static int stm32_mdf_core_suspend(struct device *dev)
> +{
> +	struct stm32_mdf *mdf = dev_get_drvdata(dev);
> +	struct stm32_mdf_priv *priv = to_stm32_mdf_priv(mdf);
> +	int ret;
> +
> +	ret = pm_runtime_force_suspend(dev);
> +	if (ret)
> +		return ret;
> +
> +	ret = pinctrl_pm_select_sleep_state(dev);

Could we do this after the regcache calls?
if possible I'd prefer to see the suspend and resume being mirror images
of each other.  Until that cache_only() in theory writes can still occur
and I have no idea if that is safe in sleep state.  So I'd kind of
expect flipping to cache only to be before this anyway. 

> +	if (ret) {
> +		pm_runtime_force_resume(dev);
> +		return ret;
> +	}
> +
> +	regcache_cache_only(priv->regmap, true);
> +	regcache_mark_dirty(priv->regmap);
> +
> +	/* Leave the clock prepared for the lifetime of the core regmap. */
> +	return 0;
> +}
> +
> +static int stm32_mdf_core_resume(struct device *dev)
> +{
> +	struct stm32_mdf *mdf = dev_get_drvdata(dev);
> +	struct stm32_mdf_priv *priv = to_stm32_mdf_priv(mdf);
> +	int ret;
> +
> +	ret = pinctrl_pm_select_default_state(dev);
> +	if (ret) {
> +		dev_err(dev, "Failed to set pins default state: %d\n", ret);
> +		goto out_runtime;
> +	}
> +
> +	regcache_cache_only(priv->regmap, false);
> +	ret = regcache_sync(priv->regmap);
> +	if (ret) {
> +		dev_err(dev, "Failed to sync cache: %d\n", ret);
> +		goto err_cache;
> +	}
> +
> +	return pm_runtime_force_resume(dev);
> +
> +err_cache:
> +	regcache_cache_only(priv->regmap, true);
> +	regcache_mark_dirty(priv->regmap);
> +	pinctrl_pm_select_sleep_state(dev);
> +out_runtime:
> +	pm_runtime_force_resume(dev);
> +
> +	return ret;
> +}


