Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899086;
	b=r272rNKs2ku2EEcs/LaP5cdrkobhpy36i28SxOYKKZFRX8niig190GbazGF/UPKkQ76r
	 DifCQk2jq/xkW5IB79I9/eOxIuMKhaOXll2KGF7JRNgvV/66bUfuslqpLZMtF7D7rfE5x
	 24KxA7Zbc+5WK/FDArJfkYJh6va5CGN8l0A3yMECKH2E+hh+Ck084ryjKyzhAyNHvOjKk
	 /cluyLXnGNkIYrkftXgv2zvs0rXfbpwu5JsVM5K3fhoyCwLUPMu04rYmU/sTweZ9jpdGs
	 6mngITxHvBeZyGJMGfdnwBAJ+6SIPGzQjAeiuDTZZfpWaDf9smCaLqJ2wqWkERozxQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899086;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9JjgrJxnxD5pVXB3S8dgS1QcSd/uGlvUtbwDy+lpWlg=;
	b=WLnWxdLcUlFwgOdTKnWfb7kIBcGWbKsBDvTUJoCoaQHvB30m3iV8JUUqgSVfXAobVbsa
	 Z+VxFNbUklBO2+YZEbkJkT5lDae+IQJufnAOMv1/0G+4HHBPkO0QTDPiI6/FVA1juxzuw
	 +0CTyNOtsZuL+4fzHfKZwYRPYMKaPTl3gJQKm/xhp0N41EE0XZ+FJSe/Z5uaJgQIiTjJ7
	 qndq20C3j0pknpZ4pcSMazer25zayf6KwHzCLVpvRZMaPrV2ANNXiLl1xp2mDSmtAFf2S
	 Kx8TfakYQq30fKEKEmi9jQRVubkpSUSLfpMdBA+ou5xlISI40CdTX+pcq1nFd2sGYMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJA6JpV0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48CAC606A31F;
	Sat,  2 Jan 2027 14:11:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJA6JpV0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82C741F000C4;
	Sat,  2 Jan 2027 14:11:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798899086;
	bh=9JjgrJxnxD5pVXB3S8dgS1QcSd/uGlvUtbwDy+lpWlg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=oJA6JpV0nkARBNPQPGprMhSOzi0Kg1IlbSyq4yt7wxFEWkTgtAUrjPmmxID3g8jy/
	 g+BwLGpFJSeO5xXO7f9DxtaJoYVNA1byehJDJLSn8GHdRIxYQHVEJL8YujquJfI5Mw
	 fwMLwShXzsJ3dVcpV0H0y6ReOobZA8w/L1ZjeYkSs0hq1AkrtHy5DtwayA1T86jUap
	 cUztrVvlSbOXmgibLu6cprQq2v9WNwro/zrZlJp18NiBOz4b88Hj0t1FCymYKXvoSB
	 TYtMKVgFyj3VOVOpxcuWjS6p13mlXejaBY/S9NicEcdxnweht2OQ635YTE1metFAFn
	 /lHySJW9SZ+2A==
Date: Sat, 2 Jan 2027 14:11:14 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Albert Wong via B4 Relay <devnull+nanami.yosoro.hk@kernel.org>
Cc: nanami@yosoro.hk, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Conor Dooley <conor@kernel.org>, Paul Walmsley <pjw@kernel.org>, Palmer
 Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre
 Ghiti <alex@ghiti.fr>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-riscv@lists.infradead.org
Subject: Re: [PATCH 2/3] iio: adc: canaan-k230: Add Canaan Kendryte K230 SAR
 ADC driver
Message-ID: <20270102141114.55b7ce66@jic23-hlaptop>
In-Reply-To: <20270101-k230-adc-v1-v1-2-44bda47fdd35@yosoro.hk>
References: <20270101-k230-adc-v1-v1-0-44bda47fdd35@yosoro.hk>
	<20270101-k230-adc-v1-v1-2-44bda47fdd35@yosoro.hk>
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

On Fri, 01 Jan 2027 18:14:24 +0800
Albert Wong via B4 Relay <devnull+nanami.yosoro.hk@kernel.org> wrote:

> From: Albert Wong <nanami@yosoro.hk>
> 
> Add an IIO driver for the 6-channel 12-bit low-speed SAR ADC integrated
> in the Canaan Kendryte K230 SoC, supporting single-shot direct reads and
> voltage scaling from the external AVDD1P8_ADC reference supply.
> 
> Datasheet: https://kendryte-download.canaan-creative.com/developer/k230/HDK/K230%E7%A1%AC%E4%BB%B6%E6%96%87%E6%A1%A3/K230_Technical_Reference_Manual_V0.3.1_20241118.pdf
> Signed-off-by: Albert Wong <nanami@yosoro.hk>

Very nice. My one comment is really trivial so if nothing else
comes in I'll probably tweak that whilst applying.

Thanks,

Jonathan

> diff --git a/drivers/iio/adc/canaan-k230-adc.c b/drivers/iio/adc/canaan-k230-adc.c
> new file mode 100644
> index 000000000..2e9a55c4e
> --- /dev/null
> +++ b/drivers/iio/adc/canaan-k230-adc.c
...



> +
> +static const struct of_device_id k230_adc_of_match[] = {
> +	{ .compatible = "canaan,k230-adc", },

No need for the comma after the "

> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, k230_adc_of_match);


