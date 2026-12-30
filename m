Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615700;
	b=bAYzYCVlwCLmybIZh83H6aBPq7hQDK/BGGRI9Ys6n/IV5HmYUHTmiybzZlsXUPtN7eBm
	 mJgKjFq4VOotA5rrUmhiBHx4gWd6glpYou+dhygYM0W/69ark70bZuBn7oU6wM+KkOyIO
	 S6iBHbQD9EqGd379aEqhVdieXnFcAcu9obTJMrW4BiT7WvQky4SC3+YqtMSCzk3HZxrsq
	 WXyobAAgE1bHrw+3JPkrTDl+eVcDifZ8ZZvo/kt5xfw2t36oOUEM8x6iJayiMLQNHUuiJ
	 bL8dVk0K9ROUz2S61cOa/FCOuXLJWKwhgq1d9nyQZNpVivs3UD9LocztLtixYwg0DAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615700;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IpVMnsaRCJw7URdjnNl2Uh6V/zVkABZoeeAGL+xI+8g=;
	b=xExT1Z/XHjGBxzlI1IT28Tdg6ZuZ4j1xSSKQTyGEbaFGeM73T1SB3mqTcKcSGCzfUj/S
	 3lOwb21zJIWDWHD2ntfawDp5r6vF6mtDcSoPDiny04EsB6ISO8XujPrQpUEH05LyUDNYk
	 IACBlL3spPmxXQwf9WE17J66bpGp6V3keFv5wLUlqKSiFMWaSNzDnQK+mRv6N4ZGnLdzD
	 hemhdg7Yh2ttYSoO93+2fhn/Kn4L+oWK8FiQV4FcotnILqb5o+ZKfv8UHy6gt/vnnEHjW
	 q2BhZ+T2lz2NpaoT6cv4IQxo0VbuPoSUGjJLlgRiQB4zlrwN/GoLHDX0tMNYCkcYmQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="n6/Ro/fV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F1F8606A31F;
	Wed, 30 Dec 2026 07:28:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6/Ro/fV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5C811F000D9;
	Wed, 30 Dec 2026 07:28:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798615700;
	bh=IpVMnsaRCJw7URdjnNl2Uh6V/zVkABZoeeAGL+xI+8g=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=n6/Ro/fVSAvsUX/gvpPwIUjmA66B6pKypMsWqm35RQqgNITsC1GV1N7fJOUlFLQ3V
	 DcOI0XmUiwX/NxMYkB1OdNVn7PTBglZ8M7XV2nItAWDjai1bxiNVzhINCAYS1Qm/h0
	 YsRtCN9J4VhKQeLD5IJvis+3i+/1L+H+QqjvFDT8Q/o2JcHRrEB7U6jIFlLguTC02+
	 HvuNRzaK8ndrmSQRzkVD+vSQl+6Gu82a+UsNpLNd1qPAQoTMLSFmgVP2ag97NuuF7y
	 d5LEt2CiG2UPUxKOzuIwkN79+Df8z6Q0++gtJDOX7cpKAldJy/seIWfUXcUV41+a7V
	 XLYC9XH+YunaQ==
Message-ID: <107d2e3b-3c94-41a6-9305-3607d7082811@kernel.org>
Date: Wed, 30 Dec 2026 08:28:21 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH] iio: adc: hi8435: propagate SPI read errors before
 decoding values
To: Salah Triki <salah.triki@gmail.com>, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261229232106.42575-1-salah.triki@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261229232106.42575-1-salah.triki@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 30-Dec-26 0:21, Salah Triki wrote:
> Avoid writing uninitialized data into *val when spi_write_then_read() fails
> in hi8435_readw() and hi8435_readl(), and return the error code directly.
> 
> Fixes: 72aa29ce0a59 ("iio: adc: hi8435: Holt HI-8435 threshold detector")
> Signed-off-by: Salah Triki <salah.triki@gmail.com>
> ---

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts

