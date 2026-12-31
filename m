Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798744395;
	b=k+IN0Lxyul+op11SlGFiPBOgv8gkel/cAUhmWd+rRnphAuEWSNExugnw4xAT9OqGLDyF
	 YCeSEGO5RB9/xV8pcjI6rUtiXC6GE0nKoGyAdrbC4QQV23tekCqtZ83Iv7pQLYxrlRZI4
	 xJERZ5o+Xtf9esBN/zIQhIKBuBDO/TpE7K19TZQOiU9vBJufvWNtO4NanUzMDOrg9kd/2
	 9GC3TNuH9G4vhXbODXL0SDNgk4VLB9C2FiOodXliJKLSHqefZZ8A93ECDvTFZ9AgGBbi7
	 M1idX2FzpQ7yK1D4gnh0z/8696N6lnjoY9PjHk0U16BdCVZV1GHHWeld4I+/1YqrGYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744395;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Swu5Bn8ZlWpvS+LdSVjmvxg8pvZ9oSRSh1Rn5QvfaOg=;
	b=PIBNVjuYucASjtecue0bqK3HTSQN1AhXNqJEL2yHsYS5IsLWGreDG+f/jDqtl66t6MPJ
	 IUmFHW0MhPQlFdO8FRdGj2Cf2DzrB1mWgZWgmmJoZCGcJLOFUmcUTani8DbJxNtxz9M2H
	 /PbIj1s03iGxDqLKmXFbVHPaRjgL3j3fCF6kFrdTiFKgP069kZYITn3INY7PFXqRxriFY
	 EIM70hLdzeK0xGfnba3jRjRCwVDGAuPR4gtiqhnkwCaP7izI86YtJdnNozOa+Bps+heSc
	 GUtTmuOdp3LLj4F1VtQITiqFCzujxGCo0xbSb5MN5V+URYFIGJvNpgjQUrg0lKLBUCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="M//BvHfx";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B50606A31F;
	Thu, 31 Dec 2026 19:13:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M//BvHfx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 654441F000C4;
	Thu, 31 Dec 2026 19:13:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798744395;
	bh=Swu5Bn8ZlWpvS+LdSVjmvxg8pvZ9oSRSh1Rn5QvfaOg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=M//BvHfxfhaZ1oX1nnesuU2dxgE3j/0vjXSHZLLevvAMUjs065FMH+u/NP/yBxe8N
	 Ro28jqxtYJaoozRP4cA/GHONRyROy1nIleD96uocuXQA8TfxZpbq+zw3ykaboF83We
	 6o6JwAeZ9ef6ohIfI1Zt7XpdUy9Gxejk1QOUMqAuz1QLIPivd9tb2D89ihS1KJmy88
	 TF/A9s1Po7I91HjwtNEx3AGBKVWeQ0Nc7/ii9wHN3OVaiKeWLwigMsXWb5VenO2D2O
	 XcggLIMqiRwqeu9ZiF/GJKlUcqljz9ZTxt9XWLShAqabdQKMQmK0NjZZusIpomaGMV
	 u6ZmiwGaTRmaQ==
Date: Thu, 31 Dec 2026 19:12:59 +0000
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
Subject: Re: [PATCH v3 05/12] iio: adc: stm32-mdf: add digital filter device
 support
Message-ID: <20261231191259.3f4af5bb@jic23-hlaptop>
In-Reply-To: <20261215-upstream_mdf_v2-v3-5-62589170d6fd@foss.st.com>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
	<20261215-upstream_mdf_v2-v3-5-62589170d6fd@foss.st.com>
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

On Tue, 15 Dec 2026 18:38:10 +0100
Olivier Moysan <olivier.moysan@foss.st.com> wrote:

> The digital filters ensure the decimation of the bitstream signal
> received from serial interfaces, through a bitstream matrix (BSMX).
> 
> Introduce the digital filter driver structures, register map and platform
> driver as the foundation for analog conversion and digital microphone
> support.
> 
> Manage configuration of digital filters such as the CIC mode, reshape
> filter bypass, high-pass cutoff, synchronization, interleave and
> acquisition delay.
> 
> Manage also connection beteween filters and serial interfaces through
> BSMX.
> 
> Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
> ---
Mostly repeats of comments on earlier patches. 

> diff --git a/drivers/iio/adc/Makefile b/drivers/iio/adc/Makefile
> index 811ef85a88fb..028f33f3d15a 100644
> --- a/drivers/iio/adc/Makefile
> +++ b/drivers/iio/adc/Makefile
> @@ -146,6 +146,7 @@ obj-$(CONFIG_STM32_ADC_CORE) += stm32-adc-core.o
>  obj-$(CONFIG_STM32_ADC) += stm32-adc.o
>  obj-$(CONFIG_STM32_DFSDM_ADC) += stm32-dfsdm-adc.o
>  obj-$(CONFIG_STM32_DFSDM_CORE) += stm32-dfsdm-core.o
> +obj-$(CONFIG_STM32_MDF_ADC) += stm32-mdf-adc.o
>  obj-$(CONFIG_STM32_MDF_CORE) += stm32-mdf.o
>  stm32-mdf-y := stm32-mdf-core.o stm32-mdf-serial.o
>  obj-$(CONFIG_STMPE_ADC) += stmpe-adc.o
> diff --git a/drivers/iio/adc/stm32-mdf-adc.c b/drivers/iio/adc/stm32-mdf-adc.c
> new file mode 100644
> index 000000000000..e906bf727257
> --- /dev/null
> +++ b/drivers/iio/adc/stm32-mdf-adc.c

> +
> +static int stm32_mdf_adc_parse_properties(struct device *dev, struct stm32_mdf_adc *adc)
> +{
> +	struct stm32_mdf_adc *adcm;
> +	struct fwnode_handle *sitf_node;
> +	struct fwnode_handle *filt_node;
> +	struct fwnode_reference_args args;
> +	int ret, stream, buf_size = 1;
> +	u32 idx, bsmx, val;
> +
> +	ret = device_property_read_u32(dev, "reg", &idx);
> +	if (ret) {
> +		dev_err(dev, "Could not get filter index: %d\n", ret);
> +		return ret;

I guess only going to be called from probe? Use dev_err_probe() if so.

> +	}
> +
> +	if ((idx - 4) % 0x80) {
> +		dev_err(dev, "Unexpected reg property value [%x]\n", idx);
> +		return -EINVAL;
> +	}
> +
> +	adc->fl_id = (idx >> 7) - 1;
> +	if (adc->fl_id >= adc->mdf->nbf) {
> +		dev_err(dev, "Wrong filter index [%d]\n", adc->fl_id);
> +		return -EINVAL;
> +	}
> +	adc->node = dev_fwnode(dev);
> +
> +	if (device_property_present(dev, "st,sync")) {
> +		filt_node = fwnode_find_reference(dev_fwnode(dev), "st,sync", 0);
> +		if (IS_ERR(filt_node)) {
> +			dev_err(dev, "Failed to get filter sync handle %ld\n", PTR_ERR(filt_node));
> +			return PTR_ERR(filt_node);
> +		}
> +		adc->synced = true;
> +
> +		adcm = stm32_mdf_get_filter_by_handle(adc->mdf, filt_node);
> +		fwnode_handle_put(filt_node);
> +		if (!adcm)
> +			return dev_err_probe(dev, -EPROBE_DEFER, "Failed to get filter synchro\n");
> +
> +		/* The Synchronized master filter is the TRGO trigger source */
> +		adcm->trgo = true;
> +	}
> +
> +	if (device_property_present(dev, "st,delay")) {
> +		ret = device_property_read_u32(dev, "st,delay", &val);
> +		if (ret) {
> +			dev_err(dev, "Could not get filter delay: %d\n", ret);
> +			return ret;
> +		}
> +		adc->delay = val;
> +	}
> +
> +	/*
> +	 * In interleave mode, filters [1..n] reuse filter 0's configuration instead of parsing
> +	 * their own filter properties.
> +	 */
> +	if (!MDF_IS_FILTER0(adc) && adc->fl_id < adc->mdf->nb_interleave) {
> +		adc->interleaved = true;
> +	} else {
> +		ret = stm32_mdf_get_filters_config(dev, adc);
> +		if (ret)
> +			return ret;
> +
> +		if (MDF_IS_FILTER0(adc) && adc->mdf->nb_interleave) {
> +			/* Filter 0 is the TRGO trigger source in interleave mode */
> +			adc->trgo = true;
> +			adc->interleaved = true;
> +			buf_size = adc->mdf->nb_interleave;
> +		}
> +	}
> +
> +	adc->buffer = devm_kcalloc(dev, buf_size, sizeof(u32), GFP_KERNEL);

dev_kzalloc_objs()

> +	if (!adc->buffer)
> +		return -ENOMEM;
> +
> +	/* Retrieve serial interface */
> +	ret = fwnode_property_get_reference_args(dev_fwnode(dev), "st,sitf", NULL, 1, 0, &args);
> +	if (ret) {
> +		dev_err(dev, "Serial interface node not found: %d\n", ret);
> +		return ret;
> +	}
> +	sitf_node = args.fwnode;
> +
> +	/* Get stream index */
> +	if (args.nargs != 1) {
> +		dev_err(dev, "Failed to get stream index in st,sitf property\n");
> +		fwnode_handle_put(sitf_node);
> +		return -EINVAL;
> +	}
> +	stream = args.args[0];
> +
> +	/* Retrieve SITF data from the firmware node. */
> +	ret = stm32_mdf_get_sitf(dev, adc, sitf_node);
> +	fwnode_handle_put(sitf_node);
> +	if (ret)
> +		return ret;
> +
> +	bsmx = adc->sitf->id * 2 + stream;
> +
> +	dev_dbg(dev, "Digital filter [%d] linked to sitf [%d]\n", adc->fl_id, adc->sitf->id);
> +
> +	/* Only support BSMX filter source right now */
> +	adc->datsrc = STM32_MDF_DATSRC_BSMX;
> +
> +	/* Configure BSMXCR */
> +	ret = regmap_update_bits(adc->regmap, MDF_BSMXCR_REG, MDF_BSMXCR_BSSEL_MASK,
> +				 FIELD_PREP(MDF_BSMXCR_BSSEL_MASK, bsmx));
> +	if (ret)
> +		return ret;
> +
> +	list_add(&adc->entry, &adc->mdf->filter_list);
> +
> +	return 0;
> +}
> +
> +static int stm32_mdf_adc_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	struct stm32_mdf_adc *adc;
> +	struct iio_dev *iio;
> +	struct resource *res;
> +	void __iomem *base;
> +	int ret;
> +
> +	iio = devm_iio_device_alloc(dev, sizeof(*adc));
> +	if (!iio) {
> +		dev_err(dev, "Failed to allocate IIO device\n");

Hmm. Given this is basically a memory allocation + init that shouldn't
fail we should be able to rely on usual case of don't print additional
errors on -ENOMEM. So drop that. Or point out where we need more info
to be printed in the core!

> +		return -ENOMEM;
> +	}
> +	iio->modes = INDIO_DIRECT_MODE;
> +
> +	adc = iio_priv(iio);
> +	adc->mdf = dev_get_drvdata(dev->parent);
> +
> +	platform_set_drvdata(pdev, iio);
> +
> +	base = devm_platform_get_and_ioremap_resource(pdev, 0, &res);
> +	if (IS_ERR(base))
> +		return dev_err_probe(dev, PTR_ERR(base), "Failed to get resource\n");
> +	adc->phys_addr = res->start;
> +
> +	adc->regmap = stm32_mdf_regmap_init(dev, adc->mdf->kclk, base, &stm32_mdf_regmap_cfg);
> +	if (IS_ERR(adc->regmap))
> +		return dev_err_probe(dev, PTR_ERR(adc->regmap), "Failed to init regmap\n");
> +
> +	ret = stm32_mdf_adc_parse_properties(dev, adc);
> +	if (ret)
> +		return ret;
> +
> +	adc->dev = dev;
> +
> +	return 0;
> +}
> +
> +static void stm32_mdf_adc_remove(struct platform_device *pdev)
> +{
> +	struct iio_dev *indio_dev = platform_get_drvdata(pdev);
> +	struct stm32_mdf_adc *adc = iio_priv(indio_dev);
> +
> +	if (!MDF_IS_INTERLEAVED_FILT_NOT_0(adc))
> +		iio_device_unregister(indio_dev);
> +
> +	list_del(&adc->entry);
> +}
