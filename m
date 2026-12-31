Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798735707;
	b=i9e7hBha8P9txrBF3GnkHt3Y18yLR7d4WMdo2OFML4Sb8/K4qFTTNZtDvtFJnXxzGHeg
	 R789b/MXujonwMwuA8AI0ZM9uxV0qjvVEhqinmQq/DMBoI50IVm4XBBiqKTW2aJ6GBVWC
	 G7zkhDtvYwR3hklqAK/E8JOJ08Tq3JLs0x74bBgP8XbS4i4L4pc5vvXdkmezzAltnrIvT
	 Hcl/ubUqigEkJVHWvbC0DDKIz/E2ZQTwmVmHSO/YntUoyB8zJOe/mqvA1ciaha2YaNt5g
	 +K7Gmc89fWxadQWAl1yRHJuiH9UDZFlFpocPYzCOn/JopOeSNTOBDs5JhuUvFKUSqCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798735707;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IQLFgTylLkkiZj9gm4i1BKwmrCXPZujpyP0cRw+7XI0=;
	b=DTi3YDKVOJatBb5ypuqrhVqtw0QnNZKxaCb2J53DtmxGeU4AHMbRMQk+UXPYnpLiu9Ua
	 5HBLFdaH1gyj20dN9A2lq5CU8R9Q4YiL4vD56sb28BTcaAFxJWCHVRCnvgHvciVZNe9O4
	 jgP9kOVMPdMWwk4hKdhYqgFXJRoA10prlsWbzHLpwD1OuUFW7j7zfjGR5XFqNcbzPT/EM
	 sdsr2l2E7FnxbgwCP4yscVOAy98ByVW/jMlpEv3gqGO9IJWsvwqjQmYSV4pHa2tCmioVa
	 NKSKqASVipzllX1ojqw8rwOjTnVWzKD2pgTVlVZ1pgP/jRLk14/mDDHRay+0rcNKnfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KbDjVZjB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C14E606A31F;
	Thu, 31 Dec 2026 16:48:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KbDjVZjB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70CBF1F000C4;
	Thu, 31 Dec 2026 16:48:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798735706;
	bh=IQLFgTylLkkiZj9gm4i1BKwmrCXPZujpyP0cRw+7XI0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=KbDjVZjBnDtAQzF2tTVBjoMvjMXlVpnLZJMcgWqmvdYZ7gYRoyknp0ebNKJpqhOSv
	 7vr1Z3mab+BqUO/2Rw5/CL02yrBIf3O/FQT5qkYSaAo6Fj8u/miKBR68eTryVCTRLI
	 00TA1x/TFpOiltZQih4dvkr4Hex4BVa/QfsiqViL1Jl+HlDnShCcQnvxwtlnoxLZGy
	 BLcje0ym44fV8pLB2d5O7AASNDppiI5okgfj70/LSuWn91KfIMb3r+WRwIhxWXZPZ1
	 vzNf8AWJNKWqS1C/eg3rO5GBvKtx4XE6DLEUUlthCUr/mSF9mcLhRgRCni7ZpbHW3r
	 /VcrOfzL9uCZw==
Date: Thu, 31 Dec 2026 16:48:17 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/12] iio: bmi088/bmg160: add trigger support and
 configure interrupt pins
Message-ID: <20261231164817.7afe7617@jic23-hlaptop>
In-Reply-To: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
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

On Wed, 30 Dec 2026 16:23:21 +0800
Jun Yan <jerrysteve1101@gmail.com> wrote:

> This series adds triggered buffer support to the BMI088 accelerometer and
> extends both the BMI088 accelerometer and BMG160 gyroscope drivers to
> support either interrupt pin, configurable active-high/active-low
> polarity, and open-drain output.
> 
> For BMI088, patches 1-2 update the DT binding for edge-triggered
> interrupts and document drive-open-drain.  Patches 3-6 clean up runtime PM
> on probe failure, add data-ready trigger and triggered buffer support, and
> handle INT1/INT2 selection, trigger polarity and open-drain configuration.
> 
> For BMG160, patches 7-9 update the DT binding for falling-edge interrupts,
> interrupt-names and drive-open-drain.  Patches 10-12 factor out trigger
> setup, add INT1/INT2 selection, and parse trigger polarity and open-drain
> configuration.
> 
> The drivers keep the existing behavior when interrupt-names is absent
> (INT1).  Both drivers were compile-tested for arm64 with W=1, the series
> passes checkpatch --strict, and dt_binding_check passes for both bindings.

What about runtime testing?   It's a bit odd to see mention of compile tests
and nothing about how you checked it actually worked.

Thanks,

Jonathan

> 
> Jun Yan (12):
>   dt-bindings: iio: accel: bosch,bmi088: fix interrupt trigger type
>   dt-bindings: iio: accel: bosch,bmi088: document drive-open-drain
>   iio: accel: bmi088: clean up runtime PM on probe failure
>   iio: accel: bmi088: add data-ready trigger support
>   iio: accel: bmi088: support INT1/INT2 interrupt pins
>   iio: accel: bmi088: support interrupt trigger type and open-drain
>   dt-bindings: iio: gyroscope: bosch,bmg160: allow falling-edge
>     interrupts
>   dt-bindings: iio: gyroscope: bosch,bmg160: document interrupt-names
>   dt-bindings: iio: gyroscope: bosch,bmg160: document drive-open-drain
>   iio: gyro: bmg160: move trigger setup into a helper
>   iio: gyro: bmg160: add INT1/INT2 interrupt pin support
>   iio: gyro: bmg160: support interrupt trigger type and open-drain
> 
>  .../bindings/iio/accel/bosch,bmi088.yaml      |  13 +-
>  .../bindings/iio/gyroscope/bosch,bmg160.yaml  |  20 +-
>  drivers/iio/accel/bmi088-accel-core.c         | 267 +++++++++++++++++-
>  drivers/iio/gyro/bmg160_core.c                | 234 +++++++++++----
>  4 files changed, 466 insertions(+), 68 deletions(-)
> 

