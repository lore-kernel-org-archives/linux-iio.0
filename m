Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929565;
	b=1ZxgfDhJU2Sc4jJAEuc5wwcxckeW/nOFoUrtYOZ+YUd7xfZ84uN19upV16CTcMyaXqrL
	 m/3/QDe9n4vy4qyoDlPMxThWuuGvlMqjzMADo2qEt8JDQ5/nfWfYbJapYVSbew4wvrU/G
	 QFzwLZb09vjLk7kJIVHcUKhVxjEUlJ/Q9h4trATFQR5FZrOiydl7M98VEECL23mDnHEv4
	 6/0dLl7+YRQ7ra1lDIy2Vg1g+IPmB1+gWeAGFNgb/PuHkapOFHSsGlwD00/XZVfytXGxA
	 R5xehAvCNvHOxndQffksYSTCOVYnr+mKGg221XGgDqSn1aroTCjFNn128AhG6w2rpMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929565;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3nEVCzBH+Z8NnCPhfW4GD/68FbNka+TNQ+a3AseYbNU=;
	b=V7Ek68wcH2Eh6kFpFczNHSN7wDmUG3ngiDYSjUduSc8twe6AV48dsB1mOmrdz3dxlRu4
	 HT244MMtnAIHrP+fMWZ07lHz97k4doIgycb6FpkVdfEAHXXdT1jH9obPkHb2C2PLGdHjE
	 2+2EKoJsmI2Vd+yOcITErJ6OLe/1DkJHzmmFbcEfMNpA6V7ZR+AKFP9EPUxch4dhV+Vkn
	 oSHToIbSqLQ8xMJFXKl9FCc4bQ5iNhHQgVS8Hj8BkRocvBLyr+9jW3cRoD9SiG0mUdfvJ
	 mfRyKXK0mdssZKwsKPo1XXMzrLWav3Bx5K9WOvWUJkAPboIOHgMHp5WzyuspZAa+x4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4vm7SQC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62113606A31A
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 08:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4vm7SQC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CEAF1F000D9;
	Tue, 22 Dec 2026 08:52:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797929565;
	bh=3nEVCzBH+Z8NnCPhfW4GD/68FbNka+TNQ+a3AseYbNU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=J4vm7SQCEhPjzarDAbe//nkuFhicSXuL/X4n3ZvX/mIr25SyK7zr/C9knjSAdi5kt
	 h7EtcbpZRqyGUiUbfZ/xGHvF8BdsHv6bvnv5djJAOfKCv9PFFdQuCUmjmgmf62xJ9U
	 QIF9Ho4goc3deObbvhkEFz1RfmZysTh/K+sUyBNvz2ED72Lk0IXmzioHbUVReCGNKX
	 /cqyJzt189SOaHm/e98DCrvpFkq2mV5Q3huzlSrbMZ+PsnCb3+Mi+dSNZGkh+oIN24
	 EcJ31jDetjn+gkTT91s6DA1LrqmvXaHxoeify0Rv5kz0C3+By9ZFpwedwP5yxsVlf0
	 MTWHka79LrICg==
Message-ID: <3bd7d480-f6ca-4025-a5cc-25062bfa8b16@kernel.org>
Date: Tue, 22 Dec 2026 09:52:40 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v7 02/10] iio: trigger: document that
 iio_trigger_unregister() is not NULL-aware
To: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>,
 Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Claudiu Beznea <claudiu.beznea@tuxon.dev>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Maxime Ripard <mripard@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Andy Shevchenko <andriy.shevchenko@intel.com>
References: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
 <20261220-at91-adc-v7-v7-2-9ef936d4e3d9@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261220-at91-adc-v7-v7-2-9ef936d4e3d9@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 20-Dec-26 13:21, Abdelnasser Hussein wrote:
> iio_trigger_unregister() dereferences its argument without a NULL check,
> so it must only be called for a trigger that was successfully registered.
> 
> Document this so that callers do not assume that unregistering an
> unallocated trigger is silently ignored.
> 
> Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
> ---

Makes sense.

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts

