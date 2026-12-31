Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798744111;
	b=OM/E1UZpwE1HX8Is24GuEmb2p6mDlCat8CG/TWeTBeGg3aUffyHs2jdOcDnN/CrEBwEg
	 wm+WgHD5FBWoxT3KyX+D4RowCm+6Q0XD6ah2QcjK0A4CRRSGF8e8t/+CrnFCDoV/AP03i
	 EpNwdayXGmDT/zk8gh+U4FRZi7VRbb3tDUyR2wuP6OzE1QCbbpi7TA1aQPcRikmZXIjcT
	 PY40MW5mAjyLQmhZlGTDIsNU5CXoINakaIqSsx2sgnO+3ZS+tYWepYg4u629Ng0GkE7Ny
	 G/g1d1e2/nx5O5+78m8Lt3NxHCf0wq+ZnxE8rCNH3nHBYGUshQOWyQEX5wrAnEsrxsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744111;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dAD7uCCcXQQQtB4cieHtydcUkzwD22kKTpe2+GgnDAE=;
	b=yvreNSuIbCxWqN7BDLY931ynD7zndFYG6zeJbaz4mKpPgpOS98hNhNh7hq3SQLHxhO/w
	 9Irdkua42SGovHAQXtwZUhgWwE6BdKC1KBP2txymUszh62KhtIAg5q96GDFpD7P9/ijBn
	 cMhb990M1EAD0IChb/HR9sa/nYLuNFv9xeD9jkmL2a7R+5vN8Srg8yDr4dsFLe3jM1Rv+
	 GQseJ58uUZOns6HJB089FmPxfEVaatHNAucUBXuMzsurgPLUJxlVjlX2W+aEwo/qjRjH3
	 NWduafJELA/8xNksX3CV85ycwag+UksfmFWk9GZ67N9ksAKaTTti+1K4r1Ig8X1j5+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TPtcTnd4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C21606A31F;
	Thu, 31 Dec 2026 19:08:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TPtcTnd4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F0AE1F000C4;
	Thu, 31 Dec 2026 19:08:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798744111;
	bh=dAD7uCCcXQQQtB4cieHtydcUkzwD22kKTpe2+GgnDAE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=TPtcTnd4TcESv5YAIk07V2oL3BFwRxj5yUu/42loTqo310tOccsCsgb9kOSgSGHGI
	 zsQ09YE8DOs0RvAVGy+XOvIOZ6u2VG5KYibK81RYjGjfm2LRVF94h+GWjkDqneRAYR
	 IYZh9k7kAlqNgh8bY5mKCH3MzJU0qxV2cI5QB9A2RRvIT2HfAMgn9ibtTFcnlLECwN
	 UErxMquOZHukCZzGRy1Tz+M0nfNiSX5b11qCZsh2u0piCHAX40dPm5j+g/r/492+0T
	 OxgWFWygyle363qMxu2UBlEzAHyJvxAgln/2Ez3LaCZgksEnRfGmPwqd8RbVjHW3u9
	 junGPeCazJ4IA==
Date: Thu, 31 Dec 2026 19:08:15 +0000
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
Subject: Re: [PATCH v3 04/12] iio: adc: stm32-mdf: add serial interfaces
 support
Message-ID: <20261231190815.29ae35f8@jic23-hlaptop>
In-Reply-To: <20261215-upstream_mdf_v2-v3-4-62589170d6fd@foss.st.com>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
	<20261215-upstream_mdf_v2-v3-4-62589170d6fd@foss.st.com>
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

On Tue, 15 Dec 2026 18:38:09 +0100
Olivier Moysan <olivier.moysan@foss.st.com> wrote:

> The MDF serial interfaces receive the bitstreams from external sigma delta
> modulators supporting SPI and Manchester protocols.
> 
> Select an external serial clock or an MDF CCK output, validate the clock
> requirements of each mode and program the serial interface.
> Expose reference-counted start and stop helpers so that multiple filters
> can share an interface.
> 
> Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>

A few things inline.

> diff --git a/drivers/iio/adc/stm32-mdf-serial.c b/drivers/iio/adc/stm32-mdf-serial.c
> new file mode 100644
> index 000000000000..58a1c69169b0
> --- /dev/null
> +++ b/drivers/iio/adc/stm32-mdf-serial.c
> @@ -0,0 +1,240 @@

> +/**
> + * stm32_mdf_sitf_start() - Enable an MDF serial interface
> + * @sitf: Serial interface to enable
> + *
> + * Enable the serial interface and increment its active-user count on success. Each successful call
> + * must be balanced by stm32_mdf_sitf_stop().
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int stm32_mdf_sitf_start(struct stm32_mdf_sitf *sitf)
> +{
> +	int ret;
> +
> +	guard(spinlock)(&sitf->lock);
> +
> +	ret = regmap_set_bits(sitf->regmap, MDF_SITFCR_REG, MDF_SITFCR_SITFEN);
> +	if (!ret)
> +		sitf->refcnt++;
I'd prefer
	if (ret)
		return ret;

	sitf->refcnt++;

	return 0;

as then easier to spot good and bad paths.
Generally errors out of line is where we expect to see them.

> +
> +	return ret;
> +}
> +EXPORT_SYMBOL_FOR_MODULES(stm32_mdf_sitf_start, "stm32-mdf-adc");

...

> +static const struct clk_ops stm32_mdf_sitf_clk_ops = {
> +	.get_parent = stm32_mdf_sitf_clk_get_parent,
> +	.set_parent = stm32_mdf_sitf_clk_set_parent,
> +	.determine_rate = clk_hw_determine_rate_no_reparent,
> +};
> +
> +static int stm32_mdf_sitf_register_clk(struct device *dev, struct stm32_mdf_sitf *sitf)
> +{
> +	static const char *const parents[] = { STM32_MDF_CCK0, STM32_MDF_CCK1 };
> +
> +	char *name __free(kfree) = NULL;

See below.

> +	int ret;
> +
> +	name = kasprintf(GFP_KERNEL, "%s-sitf%u", dev_name(dev), sitf->id);
> +	if (!name)
> +		return -ENOMEM;
> +
> +	sitf->mux.init =
> +		CLK_HW_INIT_PARENTS(name, parents, &stm32_mdf_sitf_clk_ops, CLK_SET_PARENT_GATE);
> +	ret = devm_clk_hw_register(dev, &sitf->mux);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to register %s\n", name);
> +
> +	sitf->sck = devm_clk_hw_get_clk(dev, &sitf->mux, NULL);
> +
> +	return PTR_ERR_OR_ZERO(sitf->sck);
> +}


> +int stm32_mdf_sitf_init(struct device *dev, struct stm32_mdf *mdf)
> +{
> +	struct stm32_mdf_sitf *sitf;
> +	void __iomem *base;
> +	int ret;
> +
> +	for_each_available_child_of_node_scoped(dev_of_node(dev), child) {
> +		char *name __free(kfree) = NULL;

See cleanup.h and follow all the comments in here on how to do this...

> +
> +		if (!of_node_name_eq(child, "sitf"))
> +			continue;
> +
> +		name = kasprintf(GFP_KERNEL, "%pOFP", child);

		char *name __free(kfree) = kasprintf();

> +		if (!name)
> +			return -ENOMEM;
> +
> +		sitf = devm_kzalloc(dev, sizeof(*sitf), GFP_KERNEL);

devm_kzalloc_obj()

> +		if (!sitf)
> +			return -ENOMEM;
> +		sitf->dev = dev;
> +		sitf->mdf = mdf;
> +
> +		base = devm_of_iomap(dev, child, 0, NULL);
> +		if (IS_ERR(base))
> +			return PTR_ERR(base);
> +
> +		sitf->regmap = stm32_mdf_sitf_regmap_init(dev, mdf->kclk, base, name);
> +		if (IS_ERR(sitf->regmap))
> +			return dev_err_probe(dev, PTR_ERR(sitf->regmap),
> +					     "Failed to init SITF regmap\n");
> +
> +		ret = stm32_mdf_sitf_parse(dev, child, sitf);
> +		if (ret)
> +			return ret;
> +
> +		ret = stm32_mdf_sitf_register_clk(dev, sitf);
> +		if (ret)
> +			return ret;
> +
> +		list_add(&sitf->entry, &mdf->sitf_list);
> +	}
> +
> +	return 0;
> +}
> diff --git a/drivers/iio/adc/stm32-mdf.h b/drivers/iio/adc/stm32-mdf.h
> index f870d9c81169..7371e4227875 100644
> --- a/drivers/iio/adc/stm32-mdf.h
> +++ b/drivers/iio/adc/stm32-mdf.h
> @@ -11,6 +11,7 @@
>  
>  #include <linux/bitfield.h>
>  #include <linux/clk.h>
> +#include <linux/clk-provider.h>
>  #include <linux/err.h>
>  #include <linux/regmap.h>
>  
> @@ -22,6 +23,9 @@
>  #define MDF_IPIDR_REG 0xff8
>  #define MDF_SIDR_REG 0xffc
>  
> +/* Registers offsets relative to sitf base address */
> +#define MDF_SITFCR_REG 0x00 /* 0x80 * x + offset */
> +
>  /* Registers offsets relative to filter base address */
>  #define MDF_BSMXCR_REG 0x00 /* 0x84 * x + offset */
>  #define MDF_DFLTCR_REG 0x04
> @@ -180,8 +184,45 @@
>  #define STM32_MDF_CCK0 "clk_cck0"
>  #define STM32_MDF_CCK1 "clk_cck1"
>  
> +enum stm32_sitf_mode {
> +	STM32_MDF_MODE_LF_SPI,
> +	STM32_MDF_MODE_SPI,
> +	STM32_MDF_MODE_MANCHESTER_R,
> +	STM32_MDF_MODE_MANCHESTER_F,
> +	STM32_MDF_MODE_NB,
> +};
> +
> +/*
I'd make all these kernel doc just for the tools coverage.

> + * struct stm32_mdf_sitf - STM32 MDF serial interface data
> + * @entry: serial interface list head
> + * @dev: pointer to parent device
> + * @regmap: regmap for register read/write
> + * @mdf: mdf common data pointer
> + * @node: serial interface node handle
> + * @mux: serial clock mux hardware
> + * @sck: sitf clock handle
> + * @lock: sitf state manegement lock
> + * @refcnt: sitf usage reference counter
> + * @id: serial interface index
> + * @mode: sitf mode
> + */
> +struct stm32_mdf_sitf {
> +	struct list_head entry;


