Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080363;
	b=v6la+hB6Dmu/NRMVkXAruydhyWPtfP+92lOoQiuQKKhakL6T9iqIfK6KQTakGNUCpyof
	 2tpE/nElF0UoC1EoITnZlHrHQJ79GFh3dj+ub3YdHS+2B0XbWmp8XFyl+7yFbxhlujaTt
	 x/yJuHt8mJV12WFmTGCBAKeTTgrqr7TwTaxoM9Jhxmlx5kJiwgYVMDNB3SEp0RIVb1h2m
	 C+jhQINH3MrUbqfvStsr9Uu3StOYk6pM1Rt8xcsETnDUWkKHA2SWQHePNoRRRoz7ASZqg
	 fYaIyaJvjJvEkgAr7ByDogCtftWGMn1rXON1j55ups4JKRS+gVV6HV+BbIOBtaBVnjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YWpGUJnSqv1jaz3O6UnYWUoYtnagVVg7Fpj4tVQpy48=;
	b=OlzH8xkpl2WZzIpiU4cEyHH615pMEDaqw84cFIS5AECPGI/JGv99x+DwP7lq3kdzHpzd
	 I5N38MmpPtoXLpWAiuwUwpznNZj7YgyYg5vDME0k8wxmVh1AQjYHCdYdDkvXd0vxBeJ4a
	 SSg9Xk6J4ryPwwSfqsSvzPUdEdHEkqfKYKdqpTrPAIDFvrH/hxTfCtg8Cy+tHTnQGzhru
	 WusjwooNtSPPstxr4aVJAr6HIjhAjUpJOVtRryoGyUOII17c4V7X7bj9OOz8hRZ0iJLag
	 KWIZKnzvoe2YXxDOc4oeUnHuHsWejQwahVzhE1Zzbq61AEREPTyUERNPbmdBkgg7sHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rNTawLsp;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72866606A31A
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 12:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72866606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rNTawLsp
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc36889656so1879585e9.0
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 04:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797080362; x=1797685162; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YWpGUJnSqv1jaz3O6UnYWUoYtnagVVg7Fpj4tVQpy48=;
        b=rNTawLspwh4/QyMLSZR08iuMBD0hC7TYHF6Qdz/t9Va3RyYHqSQyRQVqU/BBkrgbGP
         JWel4GlgibsHlbLLpjTXXid6pSGdb+4A99W2MbVNDBkZA+R7gBr52C5g9D5Bke2LXe6c
         ZByzXcgTmSOGXT+BxGstJuaIbRtkVWdZX/GCKFwuDQ2H8ELbxxK64dW96oou5eQdHC9Y
         4gSlEzZ+H/mQY6GqirsSeYIsoyoLcGMmoCVkitVDfwsyVwt1fjqRzsw9QBu7Yq3oWI2h
         4kysvcVVjHsx/+2U5swaCEEQN8UPybaVWdFCH+o5sHl0zQoxWGIB/TtaVbufVK5Vs1l8
         dkzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797080362; x=1797685162;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YWpGUJnSqv1jaz3O6UnYWUoYtnagVVg7Fpj4tVQpy48=;
        b=bTlIz9HS4ZnWoHVxKyCzCLuXq+H5LhQxJA1zy1P+BJa083wE72aUj0/kx9/WgVkaSz
         UbTqEAnjuI2nOgIakk4wFXs/6Xx/E8MFdXBu/MsGqyMmBq6VMhB80Z/IC/m3nEeCsQUW
         6fCiC1affs/JSnsClLZ2mGX/QWQRnFnXyvi2vWJu5VofOWsMBVfcGqOBodaoV6h3NugK
         SaS9F2WEnOVGfLO26r+juzJxMhth1d3hJZmchKf3cNPnZo9uhaPRIFfROb5ELH1rWb4Z
         GaJtXwUNgRXaqLywUsJ4kWDQQ2bItCFx4aVc+TnCOVQJ9jqD6cSqzjoWQNjOf9UuWjjH
         tvUg==
X-Forwarded-Encrypted: i=1; AL+hErEk67clCXEKMPwMK7qcbkr+se9j3gR1teJzy5Ptc35ToH5XYYLTEMAHb7az0M9iF+WjWxvCIHOxq4Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z/C4TFdsfhrjZZVe5zyTsMHkmP5lCb1IS8UhabuyumrnD0k2O2N
	IT8kKXp7SVte0hq6VSO4EyCxidQFVEFHBhT0vftGWs5H/890R6+/N3gO
X-Gm-Gg: AZFdTZcwP9Nvg0PqXW+Vnj/Ee12UaBnSrkAOQ3dvjjU4+h2fQenPtqoE/MQDUIvk4Vd
	cE5nVOIQ0dOu52aAP/d4mYLDWoRwlT2yDvOB5GYS5MPxKCL41QhpBhzDNjO4RJFdjdMyaCviP3R
	SEBOiFMUA3S4fAx410mTqhsStJvUOLGf7rNzXCBnDET4M1zTFNDUqPnfUnUmwB6Sg4FnDxB69/n
	yyBScJeKl5aLbLNjCo25mznalsebQrjKJ7/z/CtJ/wVB28xUsK9PbejN9vCM4NKnKH4BIADtv/5
	0ue0920nYfLKAd5VmApP+IPa/dHmCGTY2Q1N6Fx4JKPkUI/hkn39Pt+Q680xF3AMT4S9LAJX+so
	LKWZKQjWTNgn4uLTWQT2XwpZwO5g7xk0EgKg2XxzvlIZG82k8jjeUvznKDxqqVaN8o4mXko3o/l
	xZzb1uBsCM8AA0azF+vhdBXMtn5vSbI2A11FciIBpjHoWMDdyxUQgvplXHWzVksHOea3iBbfaTN
	LLg43UlohIi2PM/9TIEdZ1NXaOBRcHtx4/sP4a8V/JGNGUDViBBIZAeyNTRmJtqHXXmlVVyGPvs
	VX5CmGTnZCQHxo4xrTn+gP1bRaLLW5SnHTT9YWuDR2M4A8m1yWwVGql/WajXaQdZvBq6LXVnnOG
	FDFrBzTNstvZlb+IzoqvmHKfiiR39q98VSDk8P3l2/c61yrdMmPTnPZ5VcWM1Tzvo6e/mjjhSwh
	UsNU2JOQ0D/MKjgQ==
X-Received: by 2002:a05:600c:34c9:b0:4bc:2406:bfc3 with SMTP id 5b1f17b1804b1-4bc36876bcamr19250655e9.8.1797080361806;
        Sat, 12 Dec 2026 04:59:21 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b8aa4sm13579611f8f.55.2026.12.12.04.59.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:59:21 -0800 (PST)
Date: Sat, 12 Dec 2026 15:59:17 +0300
From: Dan Carpenter <error27@gmail.com>
To: Ashmit Kumar <work.ashmitkumar@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, linux@analog.com,
	linux-iio@vger.kernel.org, linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] staging: iio: addac: adt7316-spi: Fix DMA-unsafe stack
 buffers in SPI transfers
Message-ID: <ax1FJUgJaZDjTYu7@stanley.mountain>
References: <20261212120144.6836-1-work.ashmitkumar@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212120144.6836-1-work.ashmitkumar@gmail.com>

Let's add Mark to the Cc list.

On Sat, Dec 12, 2026 at 12:01:43PM +0000, Ashmit Kumar wrote:
> In adt7316_spi_multi_read() and adt7316_spi_multi_write(), stack-allocated
> buffers (cmd and buf) are passed directly to spi_write(). Because SPI
> controllers may perform DMA directly on spi_write() buffers, passing stack
> memory is not DMA-safe and can trigger DMA-API warnings or corrupt memory
> when CONFIG_VMAP_STACK is enabled.
> 
> Replace both spi_write() calls with spi_write_then_read(), which uses an
> internal DMA-safe bounce buffer.
> 
> Signed-off-by: Ashmit Kumar <work.ashmitkumar@gmail.com>
> ---

The problem is that spi_write() needs the "buf" argument to DMA-safe
memory.  Claude suggests that "there is already a helper function
spi_write_then_read() which uses a bounce buffers and that the usual
upstream response is to move callers to it rather than add a new one."
There are some examples of people doing this such as commit abf221d2f51b
("gpio: max7301: fix driver for use with CONFIG_VMAP_STACK").  I suspect
that new vibe coded drivers are doing this for sure.

I don't like doing the unnecessary read.  So probably we should add a
bounce buffer version of spi_write() like spi_write_bounce()?

regards,
dan carpenter

>  drivers/staging/iio/addac/adt7316-spi.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/staging/iio/addac/adt7316-spi.c b/drivers/staging/iio/addac/adt7316-spi.c
> index 459dd7416b1d..92836075e2c7 100644
> --- a/drivers/staging/iio/addac/adt7316-spi.c
> +++ b/drivers/staging/iio/addac/adt7316-spi.c
> @@ -34,7 +34,7 @@ static int adt7316_spi_multi_read(void *client, u8 reg, u8 count, u8 *data)
>  	cmd[0] = ADT7316_SPI_CMD_WRITE;
>  	cmd[1] = reg;
>  
> -	ret = spi_write(spi_dev, cmd, 2);
> +	ret = spi_write_then_read(spi_dev, cmd, 2, NULL, 0);
>  	if (ret < 0) {
>  		dev_err(&spi_dev->dev, "SPI fail to select reg\n");
>  		return ret;
> @@ -65,7 +65,7 @@ static int adt7316_spi_multi_write(void *client, u8 reg, u8 count, u8 *data)
>  	for (i = 0; i < count; i++)
>  		buf[i + 2] = data[i];
>  
> -	ret = spi_write(spi_dev, buf, count + 2);
> +	ret = spi_write_then_read(spi_dev, buf, count + 2, NULL, 0);
>  	if (ret < 0) {
>  		dev_err(&spi_dev->dev, "SPI write error\n");
>  		return ret;
> -- 
> 2.43.0
> 
