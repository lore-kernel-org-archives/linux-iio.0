Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733580;
	b=L8VJ//NU6Y7AbWuWwF33vZqMxrPzqsOMrTaOGjxiQxRwchQdjey3VC08WUEwHWl+8QES
	 QMyquZ0hB9MRBuEqJH6FECzeqj0RTtQEbsrqq/Sqnhx5xtf6udw9lzq8KC7J+UjtCjcwY
	 Li52yVHqA/mSpBf7DOz8DQSpdeqNXbH3soB3L0cIAvAC/DzS9szczn42DDoc4ijQzmRE+
	 d5sAS8BnRHheHi2d3AtU/qWBsrGSCuFA1FIT8UC0YJOZqgy8sYP+OVKJmBBIbPEEMO/se
	 v2CfJtfZ1uaI48xKSId9c1ihS2u3LwgPXmZlhNt/d3ycqqTizro4sPko4WzUzCBizig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733580;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1eQczzbZG23g50Y6ap0DhEjnisujmvMrUdCpn9xc5M4=;
	b=fOtG2aAxMw11VVYYYFzef2JPEE9W07dLDKxpfdam64hyMJHlxiByT7xhJPcSoskLPuwS
	 5g2y/Clz2WYF7o9H4nNfeGNBRhbzj3Rr8K4zkkSvxSfS/7RT/ymN+XmrohxAF+lzTvMyS
	 6728AacegCc2g59j3pYE61/qsZ8B/nTLPML0Pb+XVfDsxWtdmaJ10ITW8pJyzgBSeTRRq
	 2iSNLoG3lhrvZDHXfRwIvTF+bwyw87R6+aYOckA7H2dV2dCXwva79+Qqf1DACXjHiIDO3
	 ZP6ejOrwJ46RbSTO0deo47qwzKFoRrp7dzkGULbAj0BCYykUHB8EIT+R1QP0Q07lT1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqvdQzNA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0083606A31F;
	Thu, 31 Dec 2026 16:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqvdQzNA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C72C11F000C4;
	Thu, 31 Dec 2026 16:12:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798733579;
	bh=1eQczzbZG23g50Y6ap0DhEjnisujmvMrUdCpn9xc5M4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=aqvdQzNADXCDDGmL+HlaVIqERCHIkFBSJ5zMDPPR6Zdqteq3TgLtlKC7VFcPotqIk
	 Is+Ldjog4X/0LcxpBVQK0ICx16+HHBIF7fdtKLH2qa+MG3trIkGQ/mEzW9fnzcy54a
	 SU74OnxxYx53ZJU1NgH4gUvslgwvA/fo8H3OPTMcMEHEVAVI5+sFFVU57HMiHmHTLJ
	 F2HJi5MzufRKP86AF70BELCO3ZxabdbyDmZvMCx5GnCahp0Wc/cnLHA6/xUsFgi/Om
	 r5ohRfme+qtvuqYy5Et7z55ggNdbzVMoih6Hc8t0bZ/M8xDrSrgHqCLLX4UPYjA0Yi
	 jPUBG8aRHjZPQ==
Date: Thu, 31 Dec 2026 16:12:54 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Gabriel Rondon <grondon@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Maxwell Doose
 <m32285159@gmail.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] iio: fix runtime PM leak in kxcjk-1013 and bmg160
Message-ID: <20261231161254.397b6a7b@jic23-hlaptop>
In-Reply-To: <20261230092615.60433-1-grondon@gmail.com>
References: <20261230092615.60433-1-grondon@gmail.com>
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

On Wed, 30 Dec 2026 06:26:13 -0300
Gabriel Rondon <grondon@gmail.com> wrote:

> Both drivers lose a runtime PM reference whenever the motion event and the
> any-motion trigger have been enabled at the same time. Jonathan suspected
> this in kmx61 while reviewing a different fix [1]. kmx61 has the same early
> return, but its power state helper also tracks per-sensor state, so I left
> it out of this series.
> 
> I do not have the hardware. This was reproduced with the real drivers in
> QEMU, on top of i2c-stub and a simulated interrupt, reading
> power/runtime_usage. The test kernel was v7.4 with the two drivers from
> mainline, with the new default_trigger assignment replaced by its v7.4
> equivalent.
> 
> Usage count after each step, same for both drivers:
> 
>                                     before          after
>   enable event                      1               1
>   enable buffer (any-motion trig)   3               3
>   disable event                     3               2
>   disable buffer                    1, active       0, suspended
> 
> The other enable/disable orders leak one reference as well, and end at 0
> with the fix.
> 
> [1] https://lore.kernel.org/r/20260512120356.40839-1-m32285159@gmail.com
> 
> Gabriel Rondon (2):
>   iio: accel: kxcjk-1013: fix runtime PM leak when event and trigger
>     overlap
>   iio: gyro: bmg160: fix runtime PM leak when event and trigger overlap
> 
>  drivers/iio/accel/kxcjk-1013.c | 2 ++
>  drivers/iio/gyro/bmg160_core.c | 2 ++
>  2 files changed, 4 insertions(+)
> 

Applied to the fixes-togreg branch of iio.git.
I'll be rebasing that on rc1 sometime next week so if anyone else has
time to look that would be great.

thanks,

Jonathan

