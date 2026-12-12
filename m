Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036529;
	b=rIW7IteMr+bDprIOpBUJ2K1NIKza3U6xqkawd3UKPOgFjK+TtWCM08mDLYNrgEM/X+md
	 rpwhol3bhyP49uX73Ges8M1GSfaAst2y7B/qAzL6EkkCqrL6fgJ8mOpGGJYPlenQfUhcl
	 +swap5DJrbURkS55vskWMbBYsdDkqFMcHG+fDCRot7zxC4kypQ4NOeEU33EJDojw1y1U/
	 HppfkuSk+imCt6mHfjNIwnyYtMoUeufkwNuWgRMORz+U1kExUH2ATz33y8cB49p3l6vF0
	 T1D73YV2kEJkl5ppxBr5fAP+aVWn1KMTytqtzD7BzEsAWSLIv2D/W9qa0XmDanWKvsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036529;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MbXX3XoiQuAnqxL6M+QBpDO4zQlRNySF8Utf9huOfuA=;
	b=ADIyLXT2my8mkzjT3+HKJQuf/VlDRSq2dbVnW1bczQ52InxbN4Q/Fyb9VwQvFfdKrSqS
	 /oyBmClyLW1mhw7387Q5Av9XJSNoDgM6SP4/FuNHaoDI/AoC8HWsrJOMW4gywLE/ImHUc
	 TiuC8kkLlBNxduH4LFN+2gZTGZWaLG7lCzTKEoTK7wv2dCUXur0TjoTDpPobpnLYvT189
	 3dVUtVTn0DPx3Cx9q6QQ4mTgooXiTINAIWz7z4KuJN8gE9OPIOYHHqA914gTiO/eE5cIi
	 vqE5l6loibK3ROPtLG3EmrGAP9H7B/DBtfiPqE5eSeSNGqPRjl23Ngzlv1Jx45d744A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWEyup3I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD62B606A31A
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 00:48:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWEyup3I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 809661F00936;
	Sat, 12 Dec 2026 00:48:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797036529;
	bh=MbXX3XoiQuAnqxL6M+QBpDO4zQlRNySF8Utf9huOfuA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=KWEyup3I7so8WTNBVkF6xJ+pMVI1lhkQ+bTGOx8YolWEIL1s7qP2uPXvhCpjW3sFH
	 10qnMOlKCjyyikQ+FBmDLISTfF+cIFKKHynPQf4oi7sX9+aOcCotxXKzHkQfQBq+gB
	 YAxXrTAbPV1UdrJC7Y3oKTILwhG+K6gz7RDffp7xgyrsio0z1leqJoZCf9CWVmQVEe
	 6s/YjemECG4CQuzIgm9WZBhYONmiXOy/TQdbe3o63VhebA5BgBxGoDXKXQWykx1Js2
	 qsIhTGh5MOoXk08OyC7CuRQcl8aLCylu4LNMgw07nrVzN6ANgpr5ngc6pz7pg8gK05
	 tyUIkdPQ7Q8aA==
Date: Sat, 12 Dec 2026 00:48:42 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Cc: maoyixie.tju@gmail.com, David Lechner <dlechner@baylibre.com>,
 linux-iio@vger.kernel.org, Praveen Kakkolangara
 <praveen.kakkolangara@aumovio.com>, Andy Shevchenko <andy@kernel.org>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>
Subject: Re: [PATCH] iio: magnetometer: hmc5843: mask the rate code in
 hmc5843_read_raw()
Message-ID: <20261212004842.14e67ba9@jic23-hlaptop>
In-Reply-To: <20261207-hmc5843-rate-mask-v1-1-2ec8385f3b78@gmail.com>
References: <20261207-hmc5843-rate-mask-v1-1-2ec8385f3b78@gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Mon, 07 Dec 2026 17:26:07 +0800
Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org> wrote:

> From: Maoyi Xie <maoyixie.tju@gmail.com>
> 
> hmc5843_read_raw() indexes regval_to_samp_freq[] with
> HMC5843_CONFIG_REG_A >> HMC5843_RATE_OFFSET. Bits 7:5 of the register
> are not masked off.
> 
> The HMC5883L and HMC5983 datasheets define bits 6:5 as the number of
> averaged samples. Their initialization examples write 0x70, which
> selects 8 averaged samples. On HMC5983 bit 7 enables the temperature
> sensor. The driver does not reset the chip and only updates bits 4:0. If
> any of bits 7:5 is set at probe, every read of
> in_magn_sampling_frequency indexes past the end of the table (7 rows, or
> 8 for HMC5983).
> 
> Apply HMC5843_RATE_MASK as hmc5843_set_samp_freq() does. The variants
> with 7 rows do not use rate code 7, so also check the result against the
> table size and return -ERANGE.
> 
> Fixes: f326a5250611 ("staging:iio:hmc5843: Added regmap support")
> Co-developed-by: Praveen Kakkolangara <praveen.kakkolangara@aumovio.com>
> Signed-off-by: Praveen Kakkolangara <praveen.kakkolangara@aumovio.com>
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
> ---
> Found with a CodeQL-based static analysis tool that we are developing.
> Reproduced in a userspace harness under ASan. Not tested on hardware.
> 
> I used an LLM to help write the harness and this patch.
> ---
>  drivers/iio/magnetometer/hmc5843_core.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/iio/magnetometer/hmc5843_core.c b/drivers/iio/magnetometer/hmc5843_core.c
> index fc16ebd314f7..449f53eeb242 100644
> --- a/drivers/iio/magnetometer/hmc5843_core.c
> +++ b/drivers/iio/magnetometer/hmc5843_core.c
> @@ -384,7 +384,9 @@ static int hmc5843_read_raw(struct iio_dev *indio_dev,
>  		ret = regmap_read(data->regmap, HMC5843_CONFIG_REG_A, &rval);
>  		if (ret < 0)
>  			return ret;
> -		rval >>= HMC5843_RATE_OFFSET;
> +		rval = (rval & HMC5843_RATE_MASK) >> HMC5843_RATE_OFFSET;

Please use FIELD_GET() instead. Include appropriate header if not already there.

Ideally if you have time follow up with a patch that drops all the offsets
in favour or FIELD_GET() / FIELD_PREP() 

This is a very old driver, so could do with some modernization!

> +		if (rval >= data->variant->n_regval_to_samp_freq)
> +			return -ERANGE;
>  		*val = data->variant->regval_to_samp_freq[rval][0];
>  		*val2 = data->variant->regval_to_samp_freq[rval][1];
>  		return IIO_VAL_INT_PLUS_MICRO;
> 
> ---
> base-commit: fba506008a5b548ad2708bc2765a039cb00a47ab
> change-id: 20261207-hmc5843-rate-mask-035e51e7bb88
> 
> Best regards,

