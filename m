Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798047007;
	b=XSqFEZadZSVBSExG6VsA314/GboeVo/HNdQRCliOB6zD7uw0Sh4TBaqsJaOjufSiNQ5w
	 S4Uksc9ciMD1yQcvur9/wMZGcHghpf6+ClYk2XhSPLXs/yO4upmAJNJHDNCmZd0P3cZlB
	 WHObPh2jxFwB+6u+ga0XbATL+MDXNzHBPy/+ktrIwFSM46wLDK1oN4MdNphaeIllQH/jT
	 D2eA7d1ybMtCKe9sbmvdQcV6pRqkBijx90wc4R6jsuaz51u1xo7VvpNAmnNkijFibe9Lz
	 0Q6+/Ke/40G9BYxSrNpGaTUA0znr5ZTs9p9Hy2BPoOxzueZ4OJyOvyctjHD0313X2/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798047007;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yzXqHO0ckSk5+DYHWJvPccDTHIE60FaEv4rU6Vplq40=;
	b=mZOfECuO9NXFMZ/FQGQBZJOwCLRSTY5ylCfZmOkBg9lHudohPapq0T54Vk/owSPoxHWZ
	 +B/Gm2uVerScvOTulw/3/CkHxbvYXGM9w8up85OH704bH+JaXxJwEVagYpV1Iu5Xo6Xrx
	 cVWvk0i0DzDiMCO7DtCsA3tjfe30A0BQ90dE1K1SyDYv2Mudx5mpH3EPJGEfIIV9X17KO
	 UDgs6ep1FXNrHR7hNveGT+3iod9DIDNxBU1H/VytMC/IF57JmNSpGRw85KAI4mJoDnvVr
	 ePXbnvARLVEKiZV0RS2Ds/F0dVCpfVIDqark86M8ZNPY7Nauu9iYLDES2iwl/s0CBhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FhtFDiW6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C375606A338;
	Wed, 23 Dec 2026 17:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FhtFDiW6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22BCC1F000D9;
	Wed, 23 Dec 2026 17:30:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798047006;
	bh=yzXqHO0ckSk5+DYHWJvPccDTHIE60FaEv4rU6Vplq40=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=FhtFDiW6qC/KRv97sDfGruPlm0mLdEjiQ6Hww0imlA0H4A9mQOtOq7F5ItvtpLE9Y
	 REcVbFZGUYa3C0f40J0bLuyzYA/gRZNsUrPbMnJKLScg3zV153cmafyYtYzxnlgviY
	 ZG2+Nz1l74J/TPMe5nD22gUEpESVtU0wVVHAptcrBuKnTfrjYcxw4HVYtO70PlIfiY
	 Y9V+Gt7T8ak+dz/vvTR1xl0bJKOlnPIKU9EDzEXXSpgRU5ornbhF5iVb8cBj4gDEJn
	 qflzQJI8TUc3yejSETjVRozNtv/oyup4hi1OU1OIrhzaNx+OxYK4yjwe5ejeHvDjgn
	 nSOq7heyW7acA==
Date: Wed, 23 Dec 2026 17:29:56 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jonathan Santos <jonathan.santos@analog.com>
Cc: <linux-iio@vger.kernel.org>, <linux@analog.com>,
 <devicetree@vger.kernel.org>, <marcelo.schmitt@analog.com>,
 <nuno.sa@analog.com>, <Michael.Hennerich@analog.com>,
 <dlechner@baylibre.com>, <andy@kernel.org>, <robh@kernel.org>,
 <krzk+dt@kernel.org>, <conor+dt@kernel.org>
Subject: Re: [PATCH v2 2/3] iio: adc: ad4000: Use HZ_PER_KHZ and HZ_PER_MHZ
 for sample rates
Message-ID: <20261223172956.2760c3b5@jic23-hlaptop>
In-Reply-To: <ebb3b9c9e8e8854fcd356f42e1a5fc0b3900b3ad.1797985718.git.Jonathan.Santos@analog.com>
References: <cover.1797985718.git.Jonathan.Santos@analog.com>
	<ebb3b9c9e8e8854fcd356f42e1a5fc0b3900b3ad.1797985718.git.Jonathan.Santos@analog.com>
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

On Tue, 22 Dec 2026 22:34:03 -0300
Jonathan Santos <jonathan.santos@analog.com> wrote:

> From: Jonathan Santos <Jonathan.Santos@analog.com>
> 
> Generic MEGA and KILO macros are being used to express frequencies
> throughout the driver. Replace them with unit specific HZ_PER_KHZ and
> HZ_PER_MHZ macros from <linux/units.h> to make the intent clearer.
> 
> Both pairs expand to the same values, so there is no functional change.
> 
> Signed-off-by: Jonathan Santos <Jonathan.Santos@analog.com>
> ---
>  drivers/iio/adc/ad4000.c | 62 ++++++++++++++++++++--------------------
>  1 file changed, 31 insertions(+), 31 deletions(-)
> 
> diff --git a/drivers/iio/adc/ad4000.c b/drivers/iio/adc/ad4000.c
> index a33896b2cf97..d9e759d33fbf 100644
> --- a/drivers/iio/adc/ad4000.c
> +++ b/drivers/iio/adc/ad4000.c

>  static const struct ad4000_chip_info ad7983_chip_info = {
> @@ -459,7 +459,7 @@ static const struct ad4000_chip_info ad7983_chip_info = {
>  	.chan_spec = AD4000_PSEUDO_DIFF_CHANNELS('u', 16, 0),
>  	.offload_chan_spec = AD4000_PSEUDO_DIFF_CHANNEL('u', 16, 0, 1),
>  	.time_spec = &ad7983_t_spec,
> -	.max_rate_hz = 1 * MEGA + 333 * KILO + 333,
> +	.max_rate_hz = 1 * HZ_PER_MHZ + 333 * HZ_PER_KHZ + 333,

I clearly missed these when reviewing before, but to me this looks very
odd.  I'm keen on these constants for avoiding counting lots of zeros, but not
so much as a way to express the 1, 333, 333 in the above vs 1333333 which
is same number of digits to count.

Maybe others have a view on this? 

>  };
>  
>  static const struct ad4000_chip_info ad7984_chip_info = {
> @@ -467,7 +467,7 @@ static const struct ad4000_chip_info ad7984_chip_info = {
>  	.chan_spec = AD4000_DIFF_CHANNELS('s', 18, 0),
>  	.offload_chan_spec = AD4000_DIFF_CHANNEL('s', 18, 0, 1),
>  	.time_spec = &ad7983_t_spec,
> -	.max_rate_hz = 1 * MEGA + 333 * KILO + 333,
> +	.max_rate_hz = 1 * HZ_PER_MHZ + 333 * HZ_PER_KHZ + 333,
>  };
