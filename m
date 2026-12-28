Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482561;
	b=23xmdRCkCMWqq//rBIUcH81Cg6g9ufHrO2Fd73di5FIlJ/PjyPj42s+xYxw0YafGsUfQ
	 SbGzDOmAGwJWRg2CCnyCK5mS70+EsQ5sOKQwJSktfVElZtXrlmBZ6nJdjD2xaxwLfi8Lr
	 eopOzynE7UIMDTV29nilYxBxTyV+/bIkTfufhgodgTd0GpqSckhRc2mQX05DQvn4TY28w
	 JHA1+Tx6NrxgbXkakf8nX4h/IOnfaPe1SpS7ulF1jQdAAM4Tf8bs18SLHK11UlcCdvrUC
	 mzQlpI2KE0oFchuyt2lfSySgDhv5pmPGMPxoSlcsE7jpl0jq1xefNRkzWvWB5n2EY8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482561;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mCXrFRebpVXrSpM+hR+/WAfAatg9JOEl3wbPoWfc2go=;
	b=vsPPn2q+ONrUxcYWLjpNQNCM6gekkErUCf++iV7r0rQEv0Olhsv9kdHZM1FEvcv+0cjQ
	 ue+UPZpeGxq6hnuvUmiL2E65ZrkUmF5eVTblp1grGxSiZ3muVdkuIMKGpzDefr+ehxWV9
	 zH5JLmLncnah752ht3/JgwQHUEN8s2Qtk3EHx5MKpa5sTxzG9Xfb12W+rv/5AojVtoYE0
	 flXNi4MgPbwrDywGD8R0LgrnpK5SNM810Iy/SFNbqLo9I0IwH4zV69mvrOw3bS6HKo6Ms
	 QOgYxYWFvYSdZIlNxRXNV/DNuGLynL7foqH5xr7C/ivBIy7ROXL+r1KE5ELC3hgYRjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwW7jlCr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F4B606A31F;
	Mon, 28 Dec 2026 18:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwW7jlCr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 481441F000DB;
	Mon, 28 Dec 2026 18:29:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798482561;
	bh=mCXrFRebpVXrSpM+hR+/WAfAatg9JOEl3wbPoWfc2go=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=TwW7jlCrje3EU6ZucJRoLNl7a3fkFpWuEv7TOiMRKH9bn1VXogN3cKpGfPCj6FsFM
	 gde1V6Tl8rHDviFiuW6x4Y1pzbDJJmKKdwD8kRLN+8aYLEJclwthjKaA5jdElwVSJj
	 AMSJOkkeDicrzpb1AuoZaZbaHpam6Dx5/R3TeaH0kFpGv8Ex4H2paStiYNJ11Dj9ev
	 6jdeF/6EPXJj7ANCExZWmarfWYxQRrbnovOn+y2aOeUi2BKNolOt7w9M/vuB6DzvG3
	 rBirip8kX/mkcY/nbgpuT15m742xDGVgOLdCngP4HNE4KfNbJntCeSxbQgkuUEyTHU
	 eZxWQ+Br/031g==
Date: Mon, 28 Dec 2026 18:29:11 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Stefan Popa <stefan.popa@analog.com>
Cc: <dlechner@baylibre.com>, <nuno.sa@analog.com>, <andy@kernel.org>,
 <ciprian.hegbeli@analog.com>, <linux-iio@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] iio: adc: max40080: disable the unused alert sources
Message-ID: <20261228182911.3a654537@jic23-hlaptop>
In-Reply-To: <20261222075159.294244-1-stefan.popa@analog.com>
References: <20261222075159.294244-1-stefan.popa@analog.com>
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

On Tue, 22 Dec 2026 09:51:59 +0200
Stefan Popa <stefan.popa@analog.com> wrote:

> The driver does not use the ALERT_ output, but it leaves the interrupt
> enable register at its power-on value, which enables every alert source.
> According to the datasheet these include the conversion ready flag of
> the single-measurement mode the driver uses, and ALERT_ stays asserted
> until the flag is cleared by a write to the status register, which the
> driver never does.
> 
> This matters in two cases:
> 
> - A chip with ALERT_ asserted acknowledges the SMBus Alert Response
>   Address (0x0c). If another device on the bus has that address,
>   transfers to that device can fail.
> 
> - If ALERT_ is wired to a shared SMBALERT# line or to an interrupt
>   input, the line stays asserted.
> 
> Write 0 to the interrupt enable register at init.
> 
> Fixes: 309bd0104163 ("iio: adc: add MAX40080 current-sense amplifier driver")
> Signed-off-by: Stefan Popa <stefan.popa@analog.com>
There was some fuzz on this, so please check the result.
Applied to the fixes-togreg-for-7.5 branch of iio.git.

Thanks,

Jonathan

> ---
> Changes in v2:
> - Check in probe() that the adapter supports the SMBus byte write used
>   for the interrupt enable register (found by Sashiko, pointed out by
>   Jonathan).
> - Commit message: drop "which also covers resume", the driver has no
>   resume code.
> - Compile tested only since v1.
> 
> Link: https://lore.kernel.org/linux-iio/20261210124656.451705-1-stefan.popa@analog.com/ [v1]
> 
>  drivers/iio/adc/max40080.c | 18 ++++++++++++++++--
>  1 file changed, 16 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iio/adc/max40080.c b/drivers/iio/adc/max40080.c
> index c6946eb6ff5b..e54ef5d95291 100644
> --- a/drivers/iio/adc/max40080.c
> +++ b/drivers/iio/adc/max40080.c
> @@ -41,6 +41,8 @@
>  #define  MAX40080_IV_V_MAG_MSK		GENMASK(27, 16)
>  #define  MAX40080_IV_VALID_MSK		BIT(31)
>  
> +#define MAX40080_REG_INT_EN		0x14
> +
>  /* CFG.mode field values. */
>  #define MAX40080_CFG_MODE_STDBY		0x00
>  #define MAX40080_CFG_MODE_SINGLE	0x02
> @@ -473,6 +475,16 @@ static int max40080_init(struct max40080_state *st)
>  	if (ret)
>  		return ret;
>  
> +	/*
> +	 * The driver does not use the ALERT_ output. Mask every alert source
> +	 * (they are enabled at power-on): a chip with ALERT_ asserted answers
> +	 * the SMBus Alert Response Address (0x0c), which can be another
> +	 * device's address on the same bus.
> +	 */
> +	ret = i2c_smbus_write_byte_data(st->client, MAX40080_REG_INT_EN, 0);
> +	if (ret)
> +		return ret;
> +
>  	/*
>  	 * Use single-measurement mode: the device stays idle and converts once
>  	 * per SMBus Quick Command (see max40080_trigger_measurement()), so each
> @@ -497,11 +509,13 @@ static int max40080_probe(struct i2c_client *client)
>  	/*
>  	 * The device powers up with PEC enabled (CFG POR = 0x0060) and rejects
>  	 * unprotected transactions, so PEC support is mandatory, along with
> -	 * word access, the I2C block read used for the current/voltage pair,
> -	 * and the Quick Command used to trigger a conversion.
> +	 * word access, the byte write used for the interrupt enable register,
> +	 * the I2C block read used for the current/voltage pair, and the Quick
> +	 * Command used to trigger a conversion.
>  	 */
>  	if (!i2c_check_functionality(client->adapter,
>  				     I2C_FUNC_SMBUS_WORD_DATA |
> +				     I2C_FUNC_SMBUS_WRITE_BYTE_DATA |
>  				     I2C_FUNC_SMBUS_I2C_BLOCK |
>  				     I2C_FUNC_SMBUS_QUICK |
>  				     I2C_FUNC_SMBUS_PEC))
> 
> base-commit: 23c47e17ad8c18057f17be2a5beeccde9b5ca112

