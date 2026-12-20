Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797798602;
	b=e9PeODzHPciBUaD7wQGWpvGteD/RlW6OSCif09uAhw1xQ56s1HIWpDVWDbo+5Q+Cb0Kx
	 6Y/6Eb2reIuwDbyTJ7vjUKI/2JI2dzuoe6pMpG7/TrkrqoSgErUlH7SZkEjChk0wjZO4m
	 +vFxJW9vZsc3r+9kvHLFS/eT1oOwGyl/52Q1b8x/PEYTfRLoO5j2C9tfk7fGHXNgGKS/5
	 oo6FPq9fqE1jJPNDEVs4anSdQfuCu7aB5MSChAk+9QmgttHNPb45cYy0nFV1jT93AQa2+
	 IsWOW3W9qosYgc5Ubs3+Hu+8dlz/RVdNnTGJkCmI9/jN9+y1p88U2lZ71hOqfVEfcbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797798602;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2xEZ0zMB8pe2J8M5sHQuAQowzZ8lU87eG8Afj5+i9HY=;
	b=HDpKgjh8vyLzIPopUKwIuypBhWgIgAd3xMjTADSYVnop5kzKrplmF/7dI9YKHPVh/x/I
	 inu4FjtCPcisSsxxrcYfdfazkZ9fTLHKxFHiMWUesB/k+DXoJg02up3EgO93ks+ao6LOT
	 Q5SmaPf4sGx8tbthp1NvWFyoWps6TEeLNFJHPaYorcDt5OWQ0HzeTOz4LfDpMkwFgBTR9
	 WcNh2DFFyPsNuTXpFQ6VcDSAZDUFmJbYdEb8SAF8kZDeMTjbjcsx0Q3rB3qX8M4xUbRQh
	 U6EX493e+XA7mSCU4LurxK47kUmRMmyZcJbDDcHNWb8zUGbOt1JSLkmMIYtHUMUco0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MNclcuwE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB576606A31A
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 20:30:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MNclcuwE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAA341F000D9;
	Sun, 20 Dec 2026 20:29:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797798602;
	bh=2xEZ0zMB8pe2J8M5sHQuAQowzZ8lU87eG8Afj5+i9HY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=MNclcuwEQ+BvdQH4ShITBrhhK+naVlV0/xXw4ZP61KDxb7N7ehUNM2sgDf/ZTmnoh
	 0XPFU1yI6ePd33LlUqI95A93XEIkFYceQrwNgMzqACOl26/boNEKjoMTfRnqLsqHXt
	 Y4811xgZdHq/7K/1UA44vCHU/MTjJqceBUq+5/5p5PEJlYHlNxlZCDcqFJxIpFxgz3
	 y15sW8rPXOsEcXROE3ClsupL2p+55EOVg1zG+otG1h+VVX1pxXIhgS/0H2xnY05bhX
	 qFHgSKwvbLY8FWU/5pFgqzKyBcDKFALFVKE4bikIk1weNoT8xQ2z4FWK+lVwLZ3JzX
	 bCmyr6WaPlDRQ==
Date: Sun, 20 Dec 2026 20:29:54 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
Cc: Marius Cristea <marius.cristea@microchip.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v2] iio: adc: mcp3564: Fix command byte corruption in
 mcp3564_write_24bits()
Message-ID: <20261220202954.224a637e@jic23-hlaptop>
In-Reply-To: <20261217-mcp3564-fixes-v2-1-aba03dd9fb43@gmail.com>
References: <20261217-mcp3564-fixes-v2-1-aba03dd9fb43@gmail.com>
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

On Thu, 17 Dec 2026 23:50:32 +0530
Vaibhav Chahar <vaibhav.chahar26@gmail.com> wrote:

> In mcp3564_write_24bits(), the 8 bit SPI command byte is placed into
> bits [31:24].
> 
> As negative calibration bias in IIO_CHAN_INFO_CALIBBIAS valid range
> is -8388608 to 8388607 the signed int value is converted to u32 with
> bits [31:24], sign extended to 0xff. Because of this extension in val,
> ORing the command byte into bits [31:24] leaves them set to 0xff,
> corrupting the command byte.
> 
> mcp3564_cmd_write() returns u8, which is converted to signed int before
> bitwise left shifting by 24. Due to this if dev_addr is 2 or 3 the bit 7
> gets shifted into bit 31 which is sign bit causing undefined behaviour.
> 
> Use FIELD_MODIFY(GENMASK(31,24), ...) to clear bits [31:24] of val and
> insert the command byte as an unsigned value, preventing both command
> byte corruption and undefined behaviour.
> 
> Fixes: 33ec3e5fc1ea ("iio: adc: adding support for MCP3564 ADC")
> Signed-off-by: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
> ---
> Changes in v2:
> Use FIELD_MODIFY(GENMASK(31, 24), ...) instead of FIELD_PREP() and
> manual masking. (Andy Shevchenko)
> 
> Note: Not hardware tested.
> ---
>  drivers/iio/adc/mcp3564.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/iio/adc/mcp3564.c b/drivers/iio/adc/mcp3564.c
> index 494b5d1c13..3f6bdf94ef 100644
> --- a/drivers/iio/adc/mcp3564.c
> +++ b/drivers/iio/adc/mcp3564.c
> @@ -456,7 +456,7 @@ static int mcp3564_write_24bits(struct mcp3564_state *adc, u8 reg, u32 val)
>  {
>  	__be32 val_be;
>  
> -	val |= (mcp3564_cmd_write(adc->dev_addr, reg) << 24);
> +	FIELD_MODIFY(GENMASK(31, 24), &val, mcp3564_cmd_write(adc->dev_addr, reg));


Whilst I agree this works, it feels backwards as it first lets in some incorrect
data then fixes it. 

So purely to help explain what is going on I'd have preferred to see the other
bits masked.

>  	val_be = cpu_to_be32(val);

This is also dubious.  So let us write what is actually going on and stop pretending
it's a 32 bit big endian value.


	u8 buf[4];

	buf[0] = mcp3564_cmd_write(adc->dev_addr, reg);
	put_unaligned_be24(val, &buf[1]);

	return spi_write_then_read(adc->spi, buf, sizeof(buf), NULL, 0);
>  
>  	return spi_write_then_read(adc->spi, &val_be, sizeof(val_be), NULL, 0);
> 
> ---
> base-commit: 440601bacbd62b066707d2ed517be311be9874d0
> change-id: 20261217-mcp3564-fixes-7630916c8c26
> 
> Best regards,
> --  
> Vaibhav Chahar <vaibhav.chahar26@gmail.com>
> 

