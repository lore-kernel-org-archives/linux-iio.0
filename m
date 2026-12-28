Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798476270;
	b=NFxpca4EoK+FnqLwWntrO486vz+fEfkd4YgcZ7xRnDX1IQelSlJtQNqFMcaNJO2fP5r4
	 I2eOFSBmuIFm2I4whyzlTDzyUHuMA9JZoJdMXjZtEZJYidQEcIyCSACC8wLd+C0KzbhWF
	 jRxokqbGeAdnc60OyjkufpQoDFR+Tyd7Dg+FLuETbj8BQvmz1RnZmgypjhFBsUGC/uLre
	 wbAoyNNW9AzmSMMk80qBDCy0a/GeoR/qv7/vv6Hl0o9l+Ga/9nPS4PCsHoaZ0ydYjfJmQ
	 IER1uR2JeLqZPS/pwgbCYpZpiZT/2GsWhQ16yB3C1tbAfZeV/EPsyqAV2QPH2l+1+GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476270;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UCFLd7i45wq45v8iqFOK2pvB8sPCjjW115ECLLJe6vU=;
	b=wA9N9lm2DxsHyzPyT5CbUOrSr52H2Le6NpN0focGM6ncwLu1U2/eitPqc3ZJBvf9qFuT
	 lW/fl/RaS0DAzbL8ONvwdb6eB0juWoJgiH4elGzyoobGwNIzA3MvDXX5O1DLzNFXu2tZr
	 admud3/dErwpaXcGPGy97SWlQd/j4Pub2PGTeyI2mq7pRBXCillwfXgWqvOO+/lj2iR1g
	 s1qGGX5SKrulH+MMDGFmC45uT+w5a2KoC3t7CV4zfHAeeEPCXTIQiY3OjqbhHMHUN2hbc
	 ZcLI9JXbTjlcl2+qthkGmLv0T9Az3QgdDctZzmkjIA+bCHhDSI0It3vSYS1uu5MdBkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="n4s5E/zY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B3B0606A31F;
	Mon, 28 Dec 2026 16:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4s5E/zY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E12F1F000D9;
	Mon, 28 Dec 2026 16:44:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798476270;
	bh=UCFLd7i45wq45v8iqFOK2pvB8sPCjjW115ECLLJe6vU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=n4s5E/zYGr0SO7THELM03oCB6wAiDAlFYL00DBqLzD8rtwWDT29QV/s3kNB3C4Ng5
	 fWKfkWROj55AS3vI82eZsg1v8xXCYoTPP/MtsUOgdbFSsMug/2DUqjBRq6nP2j9IwR
	 pJxuksjruTaQ5Yk20AEqokBMhrXqFg4mGgoUQ6DFTCPAMj8mEmyMM5M3fZW0mfqA/w
	 +TX8hta5gjR8XGQ1h/E0vdfT8Yn4ow1w7z6ILShMKWjwGZOJs9e9Ac+++ufKourf9/
	 K+96gAbSK7eEq4Gu7MMKom83dcQ+jiRdU8U9oJBmKMYEE02xAgnsXeZNBwRDSFC/ur
	 UJx9AK2GXrIGg==
Date: Mon, 28 Dec 2026 16:44:21 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Ram Jhydell Balala via B4 Relay
 <devnull+rjbalala.thefrontier.gmail.com@kernel.org>
Cc: rjbalala.thefrontier@gmail.com, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux@analog.com,
 linux-iio@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: iio: impedance-analyzer: ad5933: Fix CamelCase
 macro names
Message-ID: <20261228164421.4494e370@jic23-hlaptop>
In-Reply-To: <20261226-iio-ad5933-fix-camelcase-macros-v1-1-2f245a6a02c0@gmail.com>
References: <20261226-iio-ad5933-fix-camelcase-macros-v1-1-2f245a6a02c0@gmail.com>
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

On Sat, 26 Dec 2026 20:18:25 +0800
Ram Jhydell Balala via B4 Relay <devnull+rjbalala.thefrontier.gmail.com@kernel.org> wrote:

> From: Ram Jhydell Balala <rjbalala.thefrontier@gmail.com>
> 
> Rename macro definitions with CamelCase unit suffixes (Hz and mVpp)
> to uppercase to follow the Linux kernel coding style and resolve a
> checkpatch.pl check.
> 
> Signed-off-by: Ram Jhydell Balala <rjbalala.thefrontier@gmail.com>

Check the many many threads on the IIO list for why we intentionally use
units with correct capitalization.

These are not camel case.  MV is a 10^9 * mV




> ---
>  drivers/staging/iio/impedance-analyzer/ad5933.c | 16 ++++++++--------
>  1 file changed, 8 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
> index 51d73c5ab9a1..e3b08046a919 100644
> --- a/drivers/staging/iio/impedance-analyzer/ad5933.c
> +++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
> @@ -45,10 +45,10 @@
>  #define AD5933_CTRL_POWER_DOWN		(0xA << 4)
>  #define AD5933_CTRL_STANDBY		(0xB << 4)
>  
> -#define AD5933_CTRL_RANGE_2000mVpp	(0x0 << 1)
> -#define AD5933_CTRL_RANGE_200mVpp	(0x1 << 1)
> -#define AD5933_CTRL_RANGE_400mVpp	(0x2 << 1)
> -#define AD5933_CTRL_RANGE_1000mVpp	(0x3 << 1)
> +#define AD5933_CTRL_RANGE_2000MVPP	(0x0 << 1)
> +#define AD5933_CTRL_RANGE_200MVPP	(0x1 << 1)
> +#define AD5933_CTRL_RANGE_400MVPP	(0x2 << 1)
> +#define AD5933_CTRL_RANGE_1000MVPP	(0x3 << 1)
>  #define AD5933_CTRL_RANGE(x)		((x) << 1)
>  
>  #define AD5933_CTRL_PGA_GAIN_1		(0x1 << 0)
> @@ -70,8 +70,8 @@
>  #define AD5933_I2C_ADDR_POINTER		0xB0
>  
>  /* Device Specs */
> -#define AD5933_INT_OSC_FREQ_Hz		16776000
> -#define AD5933_MAX_OUTPUT_FREQ_Hz	100000
> +#define AD5933_INT_OSC_FREQ_HZ		16776000
> +#define AD5933_MAX_OUTPUT_FREQ_HZ	100000
>  #define AD5933_MAX_RETRIES		100
>  
>  #define AD5933_OUT_RANGE		1
> @@ -304,7 +304,7 @@ static ssize_t ad5933_store_frequency(struct device *dev,
>  	if (ret)
>  		return ret;
>  
> -	if (val > AD5933_MAX_OUTPUT_FREQ_Hz)
> +	if (val > AD5933_MAX_OUTPUT_FREQ_HZ)
>  		return -EINVAL;
>  
>  	if (!iio_device_claim_direct(indio_dev))
> @@ -693,7 +693,7 @@ static int ad5933_probe(struct i2c_client *client)
>  		st->mclk_hz = ext_clk_hz;
>  		st->ctrl_lb = AD5933_CTRL_EXT_SYSCLK;
>  	} else {
> -		st->mclk_hz = AD5933_INT_OSC_FREQ_Hz;
> +		st->mclk_hz = AD5933_INT_OSC_FREQ_HZ;
>  		st->ctrl_lb = AD5933_CTRL_INT_SYSCLK;
>  	}
>  
> 
> ---
> base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
> change-id: 20261226-iio-ad5933-fix-camelcase-macros-a87e16512be1
> 
> Best regards,

