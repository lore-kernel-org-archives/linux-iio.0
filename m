Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206913;
	b=j4KfDfFVln9JzFxJWznTZ8zcbkVIiDcJwkuwBANZW2c8azRov77C8HICT10ob9RjUGOL
	 OamgahxvkpgkE1FW1PxFZtiEyuZmIsvd9QsebLZ6gMGfyFkBIaGA3/lzb9rfMW1BZY9bP
	 Km5J0m9JqxNEnC1Z4+NHrk/mDfMwOwhcpbP636c5mmIJAACaG9vKSy33+17MD6kbtcl78
	 TXsqjjtbGKAE0NqiHXnkbJKSuOmQ85nwTItKpMTHEyiHBJIW9pvAyEMdgNEIe6aUtKg1N
	 OAFhRfUxrW3Mhur4okLDPKl9jTFhz/ZdqFbsNMJxmN5hf1nUMO7v0hr8y438StVPztQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206913;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qZjiG91qRyYftcxQxZKKvDgBSzC1s3cOGaLET8Cqhg4=;
	b=g52uKXCRUQsmwefadINzaNTB/Nmzo1QWdoFJCCkO5H0ZXQ6Z2525+V4excwyG9ZDVkT+
	 PHIn5tfAQPAPsXsHFfuBRUo/MQ4DVKwFFe88g8xrIhAuXoNMW1u34f2wndPtQo/tsZazQ
	 CNPuW/qhl4Khc+ZvTegqZCP1fEyYg7oF2bm60oekn8vRMNbLEepAoynFJl3qdK5+bFAvs
	 JWonIlETW+RSz9b6Q6nC2Ah8lBs280Ts9LVgo3DoSM1J2q+PIMBuFL22JjhxOCFyyUJaz
	 2vutS+h2HuS0BsuNSGN1n7z2tl5HqSFMUwAAUE7p6Y3rVNGjCJKcmwGBNSf/31aTV4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QqTzCE62;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4573606A31D;
	Mon, 14 Dec 2026 00:08:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QqTzCE62
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C9821F00936;
	Mon, 14 Dec 2026 00:08:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206913;
	bh=qZjiG91qRyYftcxQxZKKvDgBSzC1s3cOGaLET8Cqhg4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=QqTzCE62AS7ydYv3Pwzm4ebSaMg5+zroG8vwd4PDpoqRP9xPrjerLiBdMJXtCInhT
	 gbtSvrWg82mH837N8Uu+nUAyzdksJruRZt/NN6pSP/Wq2MZH4W8RffyJzAU4MHZ8G9
	 v0ATinJib95VrEYNdoq/IE3phC5Dm9ZKbvqoWIgCHBsZEofkDPiW5WjAfGNYLwO9L3
	 2TYE7REH+NPWe3Bzoli+N2gTb9aPfkut1ulTFIY67X5YzRLbNwEYe0bsh5F833Xo1V
	 5tGwUiLfD8qiXLhy4KlEeBEZz8k2s9vPCupVF1rdj/NtLm/+y1muyHrcvWWOCtm2O+
	 y+nJKkyi2I4rg==
Date: Mon, 14 Dec 2026 00:08:26 +0000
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
Subject: Re: [PATCH v2 1/5] iio: adc: mt6359-auxadc: Reject channels without
 a descriptor
Message-ID: <20261214000826.56a7b780@jic23-hlaptop>
In-Reply-To: <20261213-aries-auxadc-fixes-v2-1-ff69f02bb14d@yahoo.com>
References: <20261213-aries-auxadc-fixes-v2-0-ff69f02bb14d@yahoo.com>
	<20261213-aries-auxadc-fixes-v2-1-ff69f02bb14d@yahoo.com>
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

On Sun, 13 Dec 2026 22:20:43 +0530
Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:

> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> The MT6357 channel table has a dcxo_v channel, but the descriptor table
> has no VDCXO entry; the MT6357 has no such ADC channel. The zeroed
> descriptor makes a raw read write the request bit to register index 0,
> which resets the AUXADC, and a scale read divide by zero.

ok. So issue is it's in the chan_spec array but not the match desc one.

> 
> The channel numbers are the DT ABI, so the channel can't be removed from
> the table. Reject reads of channels without a descriptor instead.

If the channel doesn't exist, add a quirk to stop it ever being registered.
Userspace and in kernel consumers should never be given the impression this
exists.

What goes wrong if you just remove the iio_chan_spec entry for it?
phandle lookup?  If you need to add a fwnode_xlate to fix that.


> 
> Fixes: 3587914bf61d ("iio: adc: Add support for MediaTek MT6357/8/9 Auxiliary ADC")
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  drivers/iio/adc/mt6359-auxadc.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/iio/adc/mt6359-auxadc.c b/drivers/iio/adc/mt6359-auxadc.c
> index 433af32a9381..180159f3ce52 100644
> --- a/drivers/iio/adc/mt6359-auxadc.c
> +++ b/drivers/iio/adc/mt6359-auxadc.c
> @@ -768,6 +768,10 @@ static int mt6359_auxadc_read_raw(struct iio_dev *indio_dev,
>  	const struct mtk_pmic_auxadc_chan *desc = &cinfo->desc[chan->scan_index];
>  	int ret;
>  
> +	/* A channel the PMIC does not have */
> +	if (!desc->r_ratio.denominator)
> +		return -EOPNOTSUPP;
> +
>  	if (mask == IIO_CHAN_INFO_SCALE) {
>  		*val = desc->r_ratio.numerator * cinfo->vref_mV;
>  		*val2 = desc->r_ratio.denominator << chan->scan_type.realbits;
> 

