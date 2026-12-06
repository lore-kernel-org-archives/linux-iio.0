Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596499;
	b=yzbSgx/lAozaVHMzXQAUO26+s8DSqxSIhVJZv0nwfCkXYigT7/a1mBDXP1e2dMsjBim9
	 jh5G0KwQqTY8hl8T4h5mXrUS541wPeITqP22a6hra7gPrwfv9y3sNUwPpvMVDqkW1DI51
	 GZnD68M2lJ2OJieWBavlzbpXqoV6RfK2xGGREz/h33iawFWzN32B7Hf/YT/Doy21Bdpkx
	 AjyYmc3+5bwmDgjLchRlVP7j42mzXII4l/B4ctD2UkaizmGRaFwqhzp5ppiKrURfyvfib
	 D+idvTRieHmflsSEk0OGkeuZUWe6l9/v6E03JtYSQVcsr/st9wCayigfHifX62u0d2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596499;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XWKzbWLNZo0EolyYfQ66fhuY5jSKgyl0qpvMM946qDY=;
	b=T4gT3FM9QZbrkLU8q9ovEhDKLNm6X6ODSjKTJIYVuWG7G85uzxKiR147n8vjmY1rfKCy
	 TpM4slvuWhODW1aHhpeqGzEn48G7Ei73LoRNgpLYKKs0r8/vjGgmEzlTBn7eUh3C3Ihui
	 nnPnHlt/3x3jybi7G52bDbS8Vg74n+JC0ad4b66+Agt5YgWoaJ09EZnQTissfXGnnY8Rq
	 z3BU7K86R2NCCFmyP9HPqMRg1r9f8FXwKJ0cyD/DiQvRfR58XXPAJt5SEeI2+gvIsOryf
	 U+BfBhv6F89pq4mD9LypiY8+f0qJY+gtYWfGeeeVjjrSEdB15imIcRmF2HDr8AU24Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P0yO63cn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48AC0606A31F;
	Sun,  6 Dec 2026 22:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P0yO63cn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0A8F1F00A07;
	Sun,  6 Dec 2026 22:34:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796596498;
	bh=XWKzbWLNZo0EolyYfQ66fhuY5jSKgyl0qpvMM946qDY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=P0yO63cn0aHC1TD2vTcGeIkaK6MBv4CIsG8SFTrzmHhr7lPwlGrBuaz1Z5iZ9MOD2
	 ZsHHqzlXPusczqUzcMlCi64+jhVwTvcbAWnMQWqhGScLJShE6Ir5ENZDfywRD8CNUZ
	 KCvQlUIQOt4kie7fIV+jg7/aSKGOpI5tn4HdhIkejyd1+/GxdXCvmHpPqQJCPE9sZZ
	 VtkWHIv2NvbMwRqsgPhz6DwW2Ahe0plfSTklMGuMkrX8oSi0NKvJSQUmvnHTisTYx2
	 MHGeipFG5nXyAEnaPrLTpTkM+ba1tOCX+Z6KRhYZKZvjyz+5XrCxy1EN5cTUJzdZl7
	 W/ZZs9EGnJEDA==
Date: Sun, 6 Dec 2026 22:34:51 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jakkapong Saksrisuwan <me@jakkapong.dev>
Cc: linux-iio@vger.kernel.org, andy@kernel.org, dlechner@baylibre.com,
 nuno.sa@analog.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 2/2] iio: adc: mcp320x: Add support for MCP3302 and
 MCP3304
Message-ID: <20261206223451.6ea4997e@jic23-hlaptop>
In-Reply-To: <20261204110214.40106-2-me@jakkapong.dev>
References: <20261204110214.40106-1-me@jakkapong.dev>
	<20261204110214.40106-2-me@jakkapong.dev>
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

On Fri,  4 Dec 2026 18:02:14 +0700
Jakkapong Saksrisuwan <me@jakkapong.dev> wrote:

> The MCP3302 and MCP3304 are 13-bit output ADCs with pseudo-differential
> inputs. They share the command frame and channel layout of the MCP3204
> and MCP3208. The sign bit is not counted toward resolution, which is
> set to 12.
> 
> Datasheet: https://ww1.microchip.com/downloads/en/DeviceDoc/21697F.pdf
> Signed-off-by: Jakkapong Saksrisuwan <me@jakkapong.dev>
Just one trivial thing inline. I'm not that bothered if you ignore the
suggestion though given the surrounding code.

> @@ -105,8 +110,10 @@ static int mcp320x_channel_to_tx_data(int device_index,
>  	case mcp3202:
>  		return ((start_bit << 4) | (!differential << 3) |
>  							(channel << 2));
> +	case mcp3302:
>  	case mcp3004:
>  	case mcp3204:
> +	case mcp3304:
>  	case mcp3008:
>  	case mcp3208:
>  		return ((start_bit << 6) | (!differential << 5) |
> @@ -160,6 +167,15 @@ static int mcp320x_adc_conversion(struct mcp320x *adc, u8 channel,
>  		*val = sign_extend32((adc->rx_buf[0] & 0x1f) << 8
>  				    | adc->rx_buf[1], 12);
>  		return 0;
> +	case mcp3302:
> +	case mcp3304:
> +		/*
> +		 * rx_buf[0] reads SB, B11, B10, ... , B5
> +		 * rx_buf[1] reads B4, B3, ... , B0, X, X, X
> +		 */
> +		*val = sign_extend32(adc->rx_buf[0] << 5 |
> +				     adc->rx_buf[1] >> 3, 12);

Hmm. I guess this is in keeping with what is here, but

		*val = sign_extend32(get_unaligned_be16(adc->rx_buf) >> 3, 12);

> +		return 0;

