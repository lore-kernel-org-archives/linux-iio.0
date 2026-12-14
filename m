Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797207239;
	b=VbIUOC2DJAAw/Sxmnj5jou+4myP7WMTZJnL+CUX06LbDJbBRvZuI9/OHmHqNSE7ZLlPo
	 TJE+IMZxTVhW5xDOfZJIYvWfHIM94KBCFs+E4WO+X4Yupf6qTSo4pXdytuAkoyJ0ANpQE
	 QRx/JWSxPt7d5dnz6I9bkBwsSOxfcMf5p3AV5XsbUgwA1W3xcGy/eoH4CN9x45EylQSAj
	 9WUF3seNCVIsEBm1c6lRAiAuLCTyBwBgq515DaQE2yTkZKdgvEMz1tnSzzjlc2DY3d3ZL
	 2AC3NEuWyBEJoEk2QS6RP1lby7XFtnmAhFgZxjptb6kxtC/hAwAjRl3+tjg/it/pvDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797207239;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dsIpqg8ZcfX+s+6hS3tK1C9N7pOLe3leYTMa8KIqhLo=;
	b=fmlQD5/L11f1rxLoafQiRVYDebvVxX4c+7jr7pgR9zxRRxNber7u91gqKzMye7zFR31G
	 LJ5RQukGrRp3sa4649SG3lm0yX1KBplMQ/FWyYv4zPZu2+YDqoyBRQ22DTBpMgHOf8YY5
	 MwS/ZD0hHotCBKrIBJw3u8rtBUNWwycxCncxbcCVXslJ9a8bEu0acxyI0EKVEdECRfUa+
	 KiKD1HFs+ROyIBaBgMnhk+9nlIMo9qSVXZT9KNKpKKH3YPCi1TIcy1pk1kbckbGY9l+lM
	 fZLAiPREX7QXMY4EgDQP9DqR6gozh+oxycmh5kBGeT8znCmamkPc6MSSh020IizOOAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=InnaxQNc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0DB8606A31D;
	Mon, 14 Dec 2026 00:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=InnaxQNc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 474F61F00936;
	Mon, 14 Dec 2026 00:13:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797207239;
	bh=dsIpqg8ZcfX+s+6hS3tK1C9N7pOLe3leYTMa8KIqhLo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=InnaxQNccoKWVf++kgQbsW47p+Bd0qUkZmZZv3G64ujrLb4rO+KL6WI3GMrOJ2NpM
	 g7Nwe7Q2+lEeBtD35KXfmMHftVVBSPgKE3fWNFrGKzTdhQcPa574BUDauUOJhwt3ND
	 ep6VMqDKoxNEh31CAF/o1Z65/GW1nK4jETgDd55DwILxxktnQj2psVmr9c+zE5Rrq6
	 JL1E6TymUVJgYW5gbYeLzeMLbzog6+WzqVAgh5i5EOoFXD/hqvsihCjW+bmnNFsY/e
	 pHG68+Nv7rJsrP5SJ3jSROqT5DiwEg5Nf5QqmqURn5B87B6boorxQ0z9uxdslanYbC
	 VyuNQrdAYQZpA==
Date: Mon, 14 Dec 2026 00:13:48 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Venkat Yadlapati via B4 Relay
 <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Cc: venkat.yadlapati@yahoo.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
 <angelogioacchino.delregno@collabora.com>, "=?UTF-8?B?TsOtY29sYXM=?= F. R.
 A. Prado" <nfraprado@collabora.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH v2 3/5] iio: adc: mt6359-auxadc: Fix the MT6363 and
 MT6373 VIN result register
Message-ID: <20261214001348.7b8e2af7@jic23-hlaptop>
In-Reply-To: <20261213-aries-auxadc-fixes-v2-3-ff69f02bb14d@yahoo.com>
References: <20261213-aries-auxadc-fixes-v2-0-ff69f02bb14d@yahoo.com>
	<20261213-aries-auxadc-fixes-v2-3-ff69f02bb14d@yahoo.com>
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

On Sun, 13 Dec 2026 22:20:45 +0530
Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:

> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> The result of the VIN channels is in ADC12, at 0x10d2, that is 37
> registers past ADC0, not 45.
> 
> Fixes: d6f49313272b ("iio: adc: mt6359: Add support for MediaTek MT6363 PMIC AUXADC")
> Fixes: 1a4deda6c68f ("iio: adc: mt6359: Add support for MediaTek MT6373 PMIC AUXADC")
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  drivers/iio/adc/mt6359-auxadc.c | 25 +++++++++++++------------
>  1 file changed, 13 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/iio/adc/mt6359-auxadc.c b/drivers/iio/adc/mt6359-auxadc.c
> index d15f78d7645f..d384615b6077 100644
> --- a/drivers/iio/adc/mt6359-auxadc.c
> +++ b/drivers/iio/adc/mt6359-auxadc.c
> @@ -51,6 +51,7 @@
>    #define MT6363_PULLUP_RES_100K	0
>    #define MT6363_PULLUP_RES_30K		1
>    #define MT6363_PULLUP_RES_OPEN	3
> +#define MT6363_VIN_ADC_OFFSET		37	/* ADC12 low byte at 0x10d2 */

Can we add defines for the registers in question then compute this from
the difference of the two register values?

>  
>  enum mtk_pmic_auxadc_regs {
>  	PMIC_AUXADC_ADC0,
> @@ -360,13 +361,13 @@ static const struct iio_chan_spec mt6363_auxadc_channels[] = {
>  	MTK_PMIC_IIO_CHAN(MT6363, vgpu_temp, VGPU_TEMP, 40, 12, IIO_VOLTAGE),
>  
>  	/* For VIN, ADC12 holds the result depending on which GPIO was activated */
> -	MTK_PMIC_IIO_CHAN(MT6363, in1_v, VIN1, 45, 15, IIO_VOLTAGE),
> -	MTK_PMIC_IIO_CHAN(MT6363, in2_v, VIN2, 45, 15, IIO_VOLTAGE),
> -	MTK_PMIC_IIO_CHAN(MT6363, in3_v, VIN3, 45, 15, IIO_VOLTAGE),
> -	MTK_PMIC_IIO_CHAN(MT6363, in4_v, VIN4, 45, 15, IIO_VOLTAGE),
> -	MTK_PMIC_IIO_CHAN(MT6363, in5_v, VIN5, 45, 15, IIO_VOLTAGE),
> -	MTK_PMIC_IIO_CHAN(MT6363, in6_v, VIN6, 45, 15, IIO_VOLTAGE),
> -	MTK_PMIC_IIO_CHAN(MT6363, in7_v, VIN7, 45, 15, IIO_VOLTAGE),
> +	MTK_PMIC_IIO_CHAN(MT6363, in1_v, VIN1, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
> +	MTK_PMIC_IIO_CHAN(MT6363, in2_v, VIN2, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
> +	MTK_PMIC_IIO_CHAN(MT6363, in3_v, VIN3, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
> +	MTK_PMIC_IIO_CHAN(MT6363, in4_v, VIN4, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
> +	MTK_PMIC_IIO_CHAN(MT6363, in5_v, VIN5, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
> +	MTK_PMIC_IIO_CHAN(MT6363, in6_v, VIN6, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
> +	MTK_PMIC_IIO_CHAN(MT6363, in7_v, VIN7, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
>  };
>  
>  static const struct mtk_pmic_auxadc_chan mt6363_auxadc_ch_desc[] = {
> @@ -420,11 +421,11 @@ static const struct iio_chan_spec mt6373_auxadc_channels[] = {
>  	MTK_PMIC_IIO_CHAN(MT6363, vgpu_temp, VGPU_TEMP, 40, 12, IIO_TEMP),
>  
>  	/* For VIN, ADC12 holds the result depending on which GPIO was activated */
> -	MTK_PMIC_IIO_CHAN(MT6363, in1_v, VIN1, 45, 15, IIO_VOLTAGE),
> -	MTK_PMIC_IIO_CHAN(MT6363, in2_v, VIN2, 45, 15, IIO_VOLTAGE),
> -	MTK_PMIC_IIO_CHAN(MT6363, in3_v, VIN3, 45, 15, IIO_VOLTAGE),
> -	MTK_PMIC_IIO_CHAN(MT6363, in4_v, VIN4, 45, 15, IIO_VOLTAGE),
> -	MTK_PMIC_IIO_CHAN(MT6363, in5_v, VIN5, 45, 15, IIO_VOLTAGE),
> +	MTK_PMIC_IIO_CHAN(MT6363, in1_v, VIN1, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
> +	MTK_PMIC_IIO_CHAN(MT6363, in2_v, VIN2, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
> +	MTK_PMIC_IIO_CHAN(MT6363, in3_v, VIN3, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
> +	MTK_PMIC_IIO_CHAN(MT6363, in4_v, VIN4, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
> +	MTK_PMIC_IIO_CHAN(MT6363, in5_v, VIN5, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
>  };
>  
>  static const struct mtk_pmic_auxadc_chan mt6373_auxadc_ch_desc[] = {
> 

