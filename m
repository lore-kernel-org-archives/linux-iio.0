Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740007;
	b=SHdUCJKIk2zDI+HtqR4cv0IyCh7GAWXjr2HfoOG5qEe4i992Hd1zO0po4dg+CtFpafiY
	 gJx9UZp+QPI+3y/VTIwxDTNlIbAsxgTkaSrBVXvV1/K6X7Sdo7cMP/uV46qXqiAwms2I0
	 Qk6Osxi/pgauVNyzGo7jnAK0lNaL3zZcLgI4ao5tP5x6oAgTbL2a2qhOP69LGV2l+mpLr
	 sfiNDdkeBDFAYeQAVRtOCgdZs2u8zWLuZzJ7425hQC1OqVhOQPKoB6vSxs3jYDuNn76N/
	 Ap2e4IlLtIDZNGkohEwLsvcSMm1xGeUbY2FlbPNoMoZAJs1A2Vj4pugbcsKD3KzigGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740007;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=v5QekRjXbbAtV8GEXiLzq3Kn8B2ey/r8vFcz2FZTG1Q=;
	b=tr7d8KUkkWLiStJV+jfxXUhu4buiOUBqN1miBmzlFR6yX9p1btLoxBstlJU0gSyRO8p6
	 F/hR5k2KEdLSPljGqBTGfrcFP6GLVelMIMeP1emlfatLP8A5weEq8ayv+Mv9v+VdjdtKj
	 ZvIcm18kNhWUfUaAgOhzi07deSEeM5dH84cFH/O66GZDEe2SEvhGL+lTgo9opA7nJ4Wne
	 xUWxY8tITAMcpRvHlCez+JTCped8QGWMKnI3Bq33u16n0DWj1TpAt1bqjZzTSMf7wYHMg
	 7ND0B7oK31baNp9Zl89YdW5AP7Nuiq5Q5fQPGMKICOsIOmYyyGpcK29XxbXOKQB7JzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QP1XnQEd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A73F606A31D;
	Tue,  8 Dec 2026 14:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QP1XnQEd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32DEE1F00936;
	Tue,  8 Dec 2026 14:26:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740007;
	bh=v5QekRjXbbAtV8GEXiLzq3Kn8B2ey/r8vFcz2FZTG1Q=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=QP1XnQEd9Ng3yM/2t8Az78jzOt7ryFuDlE84bqoE3CY0o0tE/apxNZ/6JkofLaJdg
	 fU4jTp0h7MDTVhLc3cixX4hiaHP04CxgsA0Bnm5z17WE3moLhqYyO4xQVJkOiRSXyj
	 CBVAnqr3bb/lam/5++e9a6ujHs6gPoj+lhlEj+6gPnCEMxXwsN+aOm/OI8cmOBnu0D
	 F7vR145AlI0Udm9Pk+Cg/WB/HSy1Ax8j/x5mB6sOsT9WJWjPis5QvAjSEiurq4AKZN
	 FfDgelXteVqJHCgQan9EGt6lHkI8wYzEw/XLEJdhVwCNAeKjaRwhQlWCGSu804nPiy
	 b7yJqoxOQzitA==
Message-ID: <4311f58d-9479-490e-a484-defc407995eb@kernel.org>
Date: Tue, 8 Dec 2026 15:26:42 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH] iio: temperature: max30210: include linux/interrupt.h
To: Sasha Levin <sashal@kernel.org>, Jonathan Cameron <jic23@kernel.org>
Cc: John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>,
 Mark Brown <broonie@kernel.org>, linux-iio@vger.kernel.org,
 linux-next@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208141042.2466839-1-sashal@kernel.org>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261208141042.2466839-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 08-Dec-26 15:10, Sasha Levin wrote:
> The driver uses irqreturn_t, synchronize_irq() and
> devm_request_threaded_irq() but does not include <linux/interrupt.h>.
> It gets the header indirectly, through <linux/regulator/consumer.h>,
> <linux/suspend.h> and <linux/swap.h>.
> 
> The pagemap-headers tree in linux-next removes the swap.h include from
> <linux/suspend.h> ("headers: Remove swap.h from suspend.h"). With the
> two trees merged, an x86_64 allmodconfig build fails:
> 
>   drivers/iio/temperature/max30210.c:231:8: error: unknown type name 'irqreturn_t'
>   drivers/iio/temperature/max30210.c:241:24: error: 'IRQ_NONE' undeclared (first use in this function)
>   drivers/iio/temperature/max30210.c:825:23: error: implicit declaration of function 'devm_request_threaded_irq'; did you mean 'devm_request_region'? [-Wimplicit-function-declaration]
> 
> Include <linux/interrupt.h> directly.
> 
> Fixes: 748813403868 ("iio: temperature: add support for Analog Devices MAX30210")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts

