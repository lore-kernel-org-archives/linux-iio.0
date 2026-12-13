Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797132495;
	b=xl98ACUGwAZGYjQ66gYk1/+2sD6XB8vmQI1NSBg9D+5ueZU52SmcMxUZycCkXpyYQapo
	 vzRAk3D+ZgHYHBV8I1TtVwoQtvPoBebb1cQz7+Vs8u2YofUWEicPG6pfKoioM7LVcBwcH
	 pduDA+V2kNjyhaCl2BQ2Rm7+2knlBppbf1ldl1e6Iq9VT9HVNICZE6JgnfzwH/Vqx6NOn
	 4ksOWDogerXk07aCvaSR8/DFSDhvODN1HfTagloYlTRlKPbBVwWs+zjNs7HRMzzZ2jbmh
	 0dZL/gm+aqjAX7diEjbYoEuiXXRyl1MjHU7RP2SCbOrpx66EKy55c3qIcv5zfX2tKaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797132495;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FL3s0iYPm6/zzijpYoZJw78pKjj2N3rlqN/re8VraoA=;
	b=YJ8AmSjDugHPZJYr3QBlD8jwAXF2GQKolmFCCVbaf2Hq8vP8XKSLO8jae/ELD91xGLbX
	 izmE1KOkKlcRXHWqXT7BAnd/YArsX7HplvdCL2fHNTywBIld0vGdRnHIhvnQCyN4llGBY
	 xV5XU4gfJHw99PdEHcD43OtweihC9p+5j5Qjk6PypOE99MS7CYsxbXUxrKP7Tm/8AnDUd
	 eG//+lp5F21Brpw++RxovcqCUDCUXRxzBl6fvLy2gNFvJU57um+eEr/zx4EsQHplD2faT
	 OdCvJpTD+05Hyu3GBncVyxkOi7AT4ukTsnv9+pEobMOjlaPsXjBFdVxckS07Ybta/pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="T71wG/dC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3906D606A31D;
	Sun, 13 Dec 2026 03:28:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T71wG/dC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0877A1F01568;
	Sun, 13 Dec 2026 03:28:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797132495;
	bh=FL3s0iYPm6/zzijpYoZJw78pKjj2N3rlqN/re8VraoA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=T71wG/dC6maiTkQRymE8xisx565qLZTspX2M/TJnI7I+dHj4ZeV/yaERIs6moXEI3
	 T3UQCFcbh9kMknNI38hVfSIBCuATI+BEUHj7di93vkYqRArbd5pCnufaQB2AH8pHEi
	 sQDyrqli3cYA5qXfIbvIz7BjStlcztZmxrWtb6IKw0VL76wrqXwQ9v5wK4PEQhnesb
	 Y+vqGjyrJojQ9YK+qgIrBAw5ZgNBhBClJEnfZttTKhdMbQm4P0W27plvF9FmuJ8eDK
	 4KRlp0CDAIKerOyuQ4B/1K0zFIo4yFF9XEIkTGPwkwzJFXxrGWSiF32e6x2R5z5pja
	 RrWMDMI3pOHpg==
Date: Sun, 13 Dec 2026 03:28:09 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Archit Anant <architanant5@gmail.com>
Cc: dlechner@baylibre.com, andy@kernel.org, nuno.sa@analog.com,
 u.kleine-koenig@baylibre.com, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, joshua.crofts1@gmail.com
Subject: Re: [PATCH v7 00/11] iio: adc: ti-ads1015: modernize resource
 management and driver setup.
Message-ID: <20261213032809.074f0880@jic23-hlaptop>
In-Reply-To: <20261211060715.22557-1-architanant5@gmail.com>
References: <20261211060715.22557-1-architanant5@gmail.com>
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

On Fri, 11 Dec 2026 11:37:04 +0530
Archit Anant <architanant5@gmail.com> wrote:

> This series modernizes the ti-ads1015 driver by updating its runtime PM
> handling, error handling, resource management, and register bitfield
> operations.
Some subtle comments from sashiko on this one. Take a look
https://sashiko.dev/#/patchset/20261211060715.22557-1-architanant5%40gmail.com

I'd be tempted to follow it's advice on the runtime PM bit.
> 
> This series builds on top of Stepan Ionichev's devm error path fix [1] and:
> 
> - Replaces SET_RUNTIME_PM_OPS() with DEFINE_RUNTIME_DEV_PM_OPS().
> - Sorts the driver headers alphabetically.
> - Returns -ENODATA when match data is missing.
> - Uses a local device pointer in probe.
> - Converts suitable error paths to dev_err_probe().
> - Drops unnecessary '< 0' error checks for functions returning 0 or an
> error.
> - Converts mutex initialization to devm_mutex_init().
> - Transitions runtime PM setup to devm_pm_runtime_set_active_enabled().
> - Removes the unnecessary ads1015_set_power_state() helper and uses
> runtime PM helpers directly at the call sites.
> - Inlines the redundant ads1015_set_conv_mode() helper.
> - Replaces custom shift macros with FIELD_PREP()/FIELD_GET().
> 
> [1] https://lore.kernel.org/all/20260529183708.17819-1-sozdayvek@gmail.com/
> 
> ---
> 
> Changes in v7:
> - Incorporated review feedback from v6 into the existing patches.
> 
> Changes in v6:
> https://lore.kernel.org/linux-iio/20261109165139.30803-1-architanant5@gmail.com/
> 
> Archit Anant (11):
>   iio: adc: ti-ads1015: use DEFINE_RUNTIME_DEV_PM_OPS()
>   iio: adc: ti-ads1015: Sort headers alphabetically
>   iio: adc: ti-ads1015: use local device pointer in probe
>   iio: adc: ti-ads1015: return -ENODATA when match data is missing
>   iio: adc: ti-ads1015: use dev_err_probe() for error handling
>   iio: adc: ti-ads1015: Remove ads1015_set_power_state()
>   iio: adc: ti-ads1015: drop unneeded < 0 error checks
>   iio: adc: ti-ads1015: use devm_mutex_init()
>   iio: adc: ti-ads1015: use managed runtime PM setup
>   iio: adc: ti-ads1015: inline ads1015_set_conv_mode()
>   iio: adc: ti-ads1015: Replace custom shift macros with FIELD_PREP/GET
> 
>  drivers/iio/adc/ti-ads1015.c | 229 ++++++++++++++++-------------------
>  1 file changed, 107 insertions(+), 122 deletions(-)
> 

