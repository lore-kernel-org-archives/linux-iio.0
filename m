Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929462;
	b=D2SyqQ/F5L7G7jRs97p+ezBEvUZ5yVQr3GTI+1fA+hyhh2yxjCKXAUHEbmcAszRdDtW0
	 kPVsQWX8FPDC4QNSpvgjefhy74f+nPOaKxUOGJ8x6zB69g/Adx0Lx1WydPzuzWGBtZwLj
	 ygad3IH54K6SjUoW6IOu7xkP9lZfvWlyPd0VXoE1x5gOinPHh/b3BZGqgboCTX95Yb5cJ
	 mQCPM6BKQzr1/vo0AbcSfFlxpi07NXb8JeN5qWwZt2rQhleGGg1BWM67R4ejwjW9qYDTL
	 oedlXK9vuo5xSmvIM1bMvsoFbSHgha7hcFE/xQK4bK6s8m/dPGwsBbrQFr8TTojfyLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929462;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=MWD+yyaxWtKB/3HpWwXxkV4dVSSj6y2z1dhJNLrxM28=;
	b=UW7jWsYwA4+IUZBkjmJi5OZ4n9geaEJ42NemRvmOiLpDqB6MBOiYwxS3YmjpVUFPKh1m
	 ILpmbhIz8uCKtGIHgEB9txUCRH+JoBZy9VdE2Rcc58N2Jz0QpSddZUDIWccJ8UFZ6tzwj
	 upWH5G7K1i1wCbW63u3QymSyGo6RGeZ+loaNaLCi0fT0xX9BAkFkjatxbXV2psmb26mxE
	 wtWIIRe4r0kfPMQA5Dmlb3YnbaCYErNdfNJLF0HS7NQbpAMPDLeYIRuUS9A1592hCUd2M
	 LJcDpyVqfY93Bk5g1uEXBDGBoJESENn9GdVSSKaNivorhoG41QM0hqHj3kgObNhqqMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iYtl/0k6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C37606A31A
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 08:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iYtl/0k6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F085F1F000D9;
	Tue, 22 Dec 2026 08:50:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797929462;
	bh=MWD+yyaxWtKB/3HpWwXxkV4dVSSj6y2z1dhJNLrxM28=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=iYtl/0k6FhP47qmQz/X/pvj/J+GByJOQpEEWuOdw3FQlGjSf0DbgF0LVqZ7sDpNs5
	 RQeirRuo/FDqZNesYPDcinlvIzw93RiRorqnyHxO++Zv94Qlw1+egF0OaV+8pVtd/S
	 YrhN/glUvsSsLgdtV0uBlvB7d/YHQ7Agb04dUqzL/cP/JC0PYN5uCFnc0skYouhWkA
	 HEN2hgfMSADs+0WiIOGvEqPj2Yg6QcOClNWi69sN1Y4rlotCMH6KaLwrnNHlZMMHE6
	 Y9EwE1FHdgFviITL3x9B4usn2k5ykxzLy0k/N4RLA5wEubEZ2Moo+uUZY7YOJPhXky
	 W51kRe+CPR82w==
Message-ID: <bfd8df32-3209-4bd0-999f-e9b4fb3a370d@kernel.org>
Date: Tue, 22 Dec 2026 09:50:57 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v7 07/10] iio: adc: at91_adc: use local struct device
 pointer in probe
To: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>,
 Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Claudiu Beznea <claudiu.beznea@tuxon.dev>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Maxime Ripard <mripard@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
 <20261220-at91-adc-v7-v7-7-9ef936d4e3d9@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261220-at91-adc-v7-v7-7-9ef936d4e3d9@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 20-Dec-26 13:21, Abdelnasser Hussein wrote:
> Convert the remaining &pdev->dev and &idev->dev uses in
> at91_adc_probe() to the local dev pointer, and pass sizeof(*st) to
> devm_iio_device_alloc().
> 
> The diagnostics that used &idev->dev now use dev: at this point idev has
> not been registered with iio_device_register() yet, so its &idev->dev is
> not the device that userspace sees, while dev is the parent platform
> device that probe() runs for.  Using dev unifies the device pointer used
> across probe().
> 
> While at it, reshape the devm_request_irq() calls.
> 
> Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
> ---

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts

