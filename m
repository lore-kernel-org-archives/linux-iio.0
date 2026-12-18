Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585066;
	b=Z7w+fRTOZlH5A3eRHu35wGinp2TiZLgbX3HtEvCpb5SO0hS4eG29uvZOIU+1kFfXuSmw
	 fp6H9eh2sDh4qMqbvio5uMm2vGy0gdGhwYFSDm3G6Hqrk6lGV/8qxJ63rhjZzOcMsTC6G
	 Pzd0Zj7j+bUdQfBlsZlEn2rbq+7//ExjGDA/G8aK953odUZOmhwEtJ5mif3F5Wfx4N7wv
	 qDQ8nZRNOUcnLH2IO2AThO2g4Oktd4gM02wPUgxXdmdxIFMeTXowNhZYovCVrtBgvY5fr
	 0dsq1Fa2DqNn6EnKqEvGr35T1vZWDr3vtqU3mYx4hJzuvjGwAZqB8N+dNkI/TzLirbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585066;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UogKkx347i+5ZsXiLPFvoxGCoObjT8jCWTEOv05/SHo=;
	b=Al6wSs2Lje4x2LVIlMo8FHWWZ0E0+2iW6NdmDns/QE72mYcdd/jT6btNBDTrX3ByR3SU
	 2hJWSUKrlvOUQDNR7dHGCSENHoOqh1YtUjF5Q6viqivsa/PHIY6n0LKKyYFkZ5jRHyWEk
	 5dvRx/hKexepxQQh9unFyc5f8FQQUWI9UnwHw2/58gnHOxYvmhYqkuLnnmZ2REC/RLN7p
	 3s5KRL0Ie4qvpxACm4N6/GjWCnNnKH8K5IUCxi44zdsqK1/h5+yHaeAvTz12I3rAq+vQR
	 Lnm1/e0hY0jivb/wSCFecOhAFU+Ch1LzBCJqr3SM1SpJAJTs6XNnCEZTaphutPtb5AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TqSOriMU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4053D606A333
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 09:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TqSOriMU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B61F51F000D9;
	Fri, 18 Dec 2026 09:11:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797585066;
	bh=UogKkx347i+5ZsXiLPFvoxGCoObjT8jCWTEOv05/SHo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=TqSOriMUGNc8y4eXfxf7posGY9ZWid5beqmCrCtG45LOv3igmc1sitCKTIZYhh150
	 u5aly9pYSrA4z7SgDw3sJXlaye0c0HjYAJEjzuBmaVLuRenzPXQB+a9kcYeZg35hdT
	 JsVtexTSrgRhYnSuQ38SPnsj19StfGCFZiItJHrzxkNyblvDN7/miMlFEp0VNCnnlb
	 PmhzKuD2Ft43zkEBSxgTKkZQdmHr0RBy5A6nwXKJf34rHcH6kJZUGU7nknP5+csTge
	 2xwdykA5KBOA8I45QB3rXCwE+InAJ8vegPOuClDhzjQ2yIFoUamWXrenZdF402EEXu
	 Yw4QedS4p8TRw==
Message-ID: <b39bdb92-c8c2-4e07-947d-910b7344f283@kernel.org>
Date: Fri, 18 Dec 2026 10:11:02 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH] iio: adc: twl4030-madc: use devm_regulator_get_enable()
To: Paul Louvel <paul.louvel@bootlin.com>, Jonathan Cameron
 <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, Thomas Petazzoni <thomas.petazzoni@bootlin.com>
References: <20261218-iio-twl4030-madc-regulator-v1-1-22315247ece0@bootlin.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261218-iio-twl4030-madc-regulator-v1-1-22315247ece0@bootlin.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 18-Dec-26 10:03, Paul Louvel wrote:
> The 3v1 bias regulator only needs to stay enabled for the device
> lifetime and its handle is not used after probe. Use
> devm_regulator_get_enable() instead of manually getting, enabling and
> disabling the supply in the probe and remove paths.
> 
> Signed-off-by: Paul Louvel <paul.louvel@bootlin.com>
> ---

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts

