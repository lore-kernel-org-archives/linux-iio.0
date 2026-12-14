Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797207496;
	b=Bh/9lQ93BPnNSfQlaienZf70D/bgafaxzSpmijiTwcN3Y/eI/DWk5SCgKpVR7Y4acjeP
	 FosmWRRZwF2j9DQeHm4d5++T9pw408Pg+QDuQH4P5+3L/TycbSk0g7K5Ydlznzg3AKmkv
	 n6KuOB4LZ65rFonkvxmXEEWkaGD3za43L0ZjgBpiXz3Bv9eIhyb1D9UyXQgY79uPG/ybo
	 yD2/36ifIJ5gi3kW5/zmAS6yjwf/c/WEP6y6UmhBwJftvrCjyprNwjZLqzOi3bjkc9j4+
	 P65GmWMB+RmRtDaNN8iGNlHaaIBW47D+rF+izlkIqX/IJwRfVF4oCUy5Mo2msAyip1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797207496;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JddzJahZsdbODNchQ2c0IOZKgG3BlUVqu2pWHoU9Pno=;
	b=S94kce5+SfpPFNk8uemTiHQ9MM8iN44VdyIyF/mjbg9bGgY50GX04sUUCQJiyMj+d1RQ
	 aESNMMQHlos4apYEBgVT6qpBMF0RCX+XNLZ+icMUnZrjyKl9fiHbALhnYMiv4I7KG1B7q
	 +Zeh0r2u9P+Y7Hor6GyUiq2nkgLLFoHcERkquhu+4aBA/UbQYWg3SWqXvqxZrotlBMq2e
	 ZREVq6Q2f7Vwc1zU2vYV5nifdb7S4t/ooThuodyukjbY4nHUiUAuUpiVuGS3aYIYvb38E
	 SwqlCVa8Bm5DshSQLPM62+gUgm2qG+bXDuwmXohGQpSqVZUh8WLGaNkUbu7s0g3Fu5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eKk3k/ER";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72203606A31D;
	Mon, 14 Dec 2026 00:18:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eKk3k/ER
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42EEE1F00936;
	Mon, 14 Dec 2026 00:18:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797207496;
	bh=JddzJahZsdbODNchQ2c0IOZKgG3BlUVqu2pWHoU9Pno=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=eKk3k/ERqpc1zORmPBthG/yqMGeGy0teFc1W+1lb8OEDnRqA9MLmFKl7T73C1C771
	 UdsnONwtgtWlnzXdnI6UQncGtHsNxxIPkf0XA0FwLJcDwavrNJHCkFnVHlxFbqqGft
	 GSoREPktXBxo3KxJ4MIV8B44Rrbr2BCBinCmj+VNeLNx1xiBjgrFuek5g29o3SBxaB
	 qFnXlskP52sfS8LlAczJ50xnGRn/7OcGdMckvbi/6rX6CGfhP1km7QPcWr0GTjM3E5
	 v+At+MtK+xZc70zIwKLh1nprK+5zPBLiBPSCahLDTuiF+FOstJvo7Iu2Kh2vzSYXNJ
	 b4vBbLXbNjPuQ==
Date: Mon, 14 Dec 2026 00:18:07 +0000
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
Subject: Re: [PATCH v2 5/5] iio: adc: mt6359-auxadc: Disconnect the VIN
 pull-up on errors
Message-ID: <20261214001807.1fa42feb@jic23-hlaptop>
In-Reply-To: <20261213-aries-auxadc-fixes-v2-5-ff69f02bb14d@yahoo.com>
References: <20261213-aries-auxadc-fixes-v2-0-ff69f02bb14d@yahoo.com>
	<20261213-aries-auxadc-fixes-v2-5-ff69f02bb14d@yahoo.com>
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

On Sun, 13 Dec 2026 22:20:47 +0530
Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:

> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> When a VIN conversion fails, the pull-up stays connected to the input,
> loading what is connected to it. Disconnect it in all cases.

Is this expected to occur remotely often? I.e. does it happen in practice or
is this a theoretical fix only?

> 
> Fixes: d6f49313272b ("iio: adc: mt6359: Add support for MediaTek MT6363 PMIC AUXADC")
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  drivers/iio/adc/mt6359-auxadc.c | 19 +++++++++----------
>  1 file changed, 9 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/iio/adc/mt6359-auxadc.c b/drivers/iio/adc/mt6359-auxadc.c
> index a0f02a1acf8e..2a86b91121bd 100644
> --- a/drivers/iio/adc/mt6359-auxadc.c
> +++ b/drivers/iio/adc/mt6359-auxadc.c
> @@ -702,7 +702,7 @@ static int mt6359_auxadc_read_adc(struct mt6359_auxadc *adc_dev,
>  	const struct mtk_pmic_auxadc_info *cinfo = adc_dev->chip_info;
>  	const struct mtk_pmic_auxadc_chan *desc = &cinfo->desc[chan->scan_index];
>  	struct regmap *regmap = adc_dev->regmap;
> -	int ret, adc_stop_err;
> +	int ret, adc_stop_err, pullup_err = 0;

Trivial style thing: Mixing declarations with assignments with ones that don't
assign all on one line is not that easy to read. I'd either use a new line
with just the pullup_err one or just set it below instead.

>  	u8 ext_sel;
>  	u32 val;
>  
> @@ -736,20 +736,19 @@ static int mt6359_auxadc_read_adc(struct mt6359_auxadc *adc_dev,
>  		adc_dev->timed_out = true;
>  	}
>  
> -	/* If any sampling error occurred, the retrieved value is invalid */
> -	if (ret)
> -		return ret;
> -
> -	/* ...and deactivate the ADC GPIO if previously done */
> +	/* Disconnect the pull-up even if the ADC did not complete. */
>  	if (desc->ext_sel_idx >= 0) {
>  		ext_sel = FIELD_PREP(MT6363_EXT_PURES_MASK, MT6363_PULLUP_RES_OPEN);
>  
> -		ret = regmap_update_bits(regmap, cinfo->regs[desc->ext_sel_idx],
> -					 MT6363_EXT_PURES_MASK, ext_sel);
> -		if (ret)
> -			return ret;
> +		pullup_err = regmap_update_bits(regmap, cinfo->regs[desc->ext_sel_idx],
> +						MT6363_EXT_PURES_MASK, ext_sel);
>  	}

>  
> +	if (ret)
> +		return ret;
> +	if (pullup_err)
> +		return pullup_err;
> +
>  	/* Everything went fine, give back the ADC reading */
>  	*out = val & GENMASK(chan->scan_type.realbits - 1, 0);
>  	return 0;
> 

