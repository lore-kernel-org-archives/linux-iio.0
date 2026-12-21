Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843105;
	b=V8hdejw6ONrtIsbz2+l13CHXrdHPQpL7jIOJUnCmxJwZVekxuws+yUGd75M7vSzi8ylp
	 2rursG2CqWiOiU2RWVVlKMHCgRa3hik2dc/uhH1QgyLcIkJazfYX3kbXkSZXNwrgWAqSJ
	 JyoyI5SB0jL0u1DXKpAR3OkrxXu0phd3NAydTdDnw6t0yv16tDMXepAojAalowOpXc9Yg
	 HJL18eNg7hkMCdwW1N0vSvI/NqACsl92JTPU+QxO3pRCpLcJCOT9IZkuTXyCJnEe7yJTP
	 M8ukexlyhnkxOg1jH5hVfp+MYdmnQergBXZAPbSQh5MbEObY/S4ORUs4cInIcVkirfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To;
	bh=mKoftxPIzRR9++bULspKONEnrMfOuhRG69wavg4yHr0=;
	b=FB1X0OeH6wfFtZaXTLfmFr63U1cTB7pVE304rWjE6sxHrRkWL34EwZ+k8XICCIO691a/
	 gX4lLfxZi+JhCqtD7KB3iYRh/G3HxTq2jpEH1nh5GEP/7oRYROLTIhS/dp7b1uZPxpepD
	 NqUCU1EpkG5L2wUMpS1WNmAhSlcMDLLABENijersnGguYyKqLxEgWZvnjQaq7X4KKrz8R
	 GUgGToTwFvLIxYPudwPufg5s+jmE2RqzMg/3Oroiug+RktVHu7vWg9tU0u3AlNA/RY/vo
	 BjIjc5lB06ntQC/Jv4+Lrf11YsCeDJmG3SguIFgS4yMxPv1XWyppRcqHbPAc83Eg8wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gRLYi2Eb;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90410606A31A
	for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 08:51:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90410606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gRLYi2Eb
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so458649f8f.1
        for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 00:51:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797843103; x=1798447903; darn=vger.kernel.org;
        h=in-reply-to:references:from:to:cc:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mKoftxPIzRR9++bULspKONEnrMfOuhRG69wavg4yHr0=;
        b=gRLYi2Eb5dTdSbYY44qrjdxEq2gSnx4X4ScDzSgQkyK3LarSDHDoEqABFVdqS9btHW
         lwL4eHoBrkV0w1pmtkSoksEqbyXX0yd3kZU2+SKVA7js4Abb+155Pv7K8znQM8HaDz84
         4jxwI696zcAQZTM19DwYnEwTSPR7mW79gJ1GWI2izmHL4VphWtp9xCrxTBq1nlqht7NZ
         qc6ibCkd+Krh7cXZyq2sLoHBi/5mG+TCuo1yVAPVNm3oYN6JI8AtGfZvjSdWIHyeLwtA
         65S4xwE0OhpGo6XeMAbfcWSw+WN4vHSzW6QRg1w91zkfvxZXV81f9z46aPcKFYeysKr5
         LxbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843103; x=1798447903;
        h=in-reply-to:references:from:to:cc:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mKoftxPIzRR9++bULspKONEnrMfOuhRG69wavg4yHr0=;
        b=HzgQJJoHdgPZY2YptkWrZRo/5MEryP53eMIVJFC57TQ1s8I05+0EZJPwfaDZinp+z3
         I64vX5YC7rnEaCIKhtn+Zz3r1DhAd9pbHLQvEwStq6u379oaKlwzdq1ZbuyYn7YdUxvs
         sYLHy1yeste6WtC8Hwk/3dxVc9LXz4rrPi3JSD0H7s1PXSxEGFdVJRuOnB+U6ZyA+AxP
         94zYE7GIouZt6Bpgr3uN+jtOnGgSuTZYpC5db4PvSvXEsnhtXmRdygWDyGOTgFkbrCUR
         /fKffYoMMjgMtkQzT7j37Tgw2kLD1yZeDjWseXr+NHXD18EDwicLOp1L4XvJivkGoUU/
         jl3w==
X-Gm-Message-State: AB4q+uH7yDHw/xfPWIZ5TP1UEUnuNX8SonLduRzfNoZAd8KabI7xIdpb
	de2uuUfMnyPQu5DLA/Mg6dkdQn4rXFa5QTGFqNZ9oxhJLyIfo5wyKFzT
X-Gm-Gg: AZFdTZcJckBtewy0wsBxTFixbOJBj17kU8870iF6HeRo1cn7jM8J/0+bRppiw23oG5D
	UIS4pJ5tLZTms3jSou/M96NoHYeIkCwl4JJxtQ5uTXlna9mGytUIGcNEDfNAWmpcHPG/GxnC+mf
	3hixcXv09IrQ4dsNFl0m6GNNvHosiXr71mgEz8rmSVRJTSMT4cZ12MfJyVB8MZrWl8e2ODipDMg
	Kezc76+25+pJZnOtWIBz5nc3U2FjxtDJ5OQeO2weUD6uGNPZRMtxZl135cegTAITPB1QVSlmSwY
	D9SSEWvwxJR+APm5qt3xOj4S4cp/xgxZaU/nuKeil4/vcCL7AvBktehQq2iNQ5iZEusi0vFDWLF
	5b64uaftS90/2oYPai64Hjc6+siUDMjpVwdaVuGlRTrn4N4O3O5HN6moaHF7sCEKr2xEwwi1XJ3
	5tTNU3hjxMCG0Qn/F8cp+mxkzVgSS0Fes/cLeeqJsTcTeCi/PEbMGEoqLzUYx6BydS6I7TT6Cus
	CK31/4ZCV7VohUsNCRn1jUfQ2rlqvY1uQmkEYVP4TB5BI8K+yJgJjBhMUEiguhyIu/HvEAXJO+B
	1V6QCCB7/Xg75P4nc16A8dhbH2ZDe2EOtWM29O1juprcJP27Fc82gJHm7+mn6Asn3Gnvuhx0/fS
	2fbTRm7v7Z+waeSIWtjYn/8gV3nYO2Pnu1yUEQEC/uJAx8kOOiWpFFmktcm5t9VvgJ0jXJ76Qf4
	ZpjkcSWxg55Jl0gWfthVtBjs/nn2aTuub6toP+OLzbzu0TO37J5loJPY4=
X-Received: by 2002:a05:600c:6748:b0:4bd:8006:aefb with SMTP id 5b1f17b1804b1-4bdb28cb804mr93292975e9.28.1797843102581;
        Mon, 21 Dec 2026 00:51:42 -0800 (PST)
Received: from localhost (85.251.193.142.dyn.user.ono.com. [85.251.193.142])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm162835715e9.2.2026.12.21.00.51.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 00:51:42 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 09:51:40 +0100
Message-Id: <DNQA6UNNAODD.123IFHA99BOD6@gmail.com>
Subject: Re: [PATCH v2] iio: light: veml6030: Mark ALS_INT volatile and
 precious
Cc: <linux-iio@vger.kernel.org>, "David Lechner" <dlechner@baylibre.com>,
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, "Andy Shevchenko"
 <andy@kernel.org>, "Rishi Gupta" <gupt21@gmail.com>
To: "Md. Istiaq" <istiaqmahbub84@gmail.com>, "Javier Carrasco"
 <javier.carrasco.cruz@gmail.com>, "Jonathan Cameron" <jic23@kernel.org>
From: "Javier Carrasco" <javier.carrasco.cruz@gmail.com>
X-Mailer: aerc 0.21.0
References: <20261220111542.13918-1-istiaqmahbub84@gmail.com>
In-Reply-To: <20261220111542.13918-1-istiaqmahbub84@gmail.com>

On Sun Dec 20, 2026 at 12:15 PM CET, Md. Istiaq wrote:
> The driver reads VEML6030_REG_ALS_INT during initialization. Since the
> volatile range ends at VEML6030_REG_WH_DATA, regmap caches that first
> read. The interrupt handler then sees the same flags on every interrupt
> and can miss threshold crossings or report stale events.
>
> Extend the volatile range through VEML6030_REG_ALS_INT so the handler
> reads the current flags from the device. Reading this register clears
> the flags, so mark it precious as well to keep a regmap debugfs dump
> from consuming a pending event before the handler runs.
>
> Fixes: 46e288675404 ("iio: light: veml6030: extend regmap to support cach=
ing")
> Cc: stable@vger.kernel.org
> Signed-off-by: Md. Istiaq <istiaqmahbub84@gmail.com>
> ---
> Changes in v2:
> - Also mark ALS_INT precious, as requested by Javier Carrasco.
>   Thanks for confirming that reading the register clears the flags.
> - Tested pending events across a debugfs register dump in QEMU.
>
> v1: https://lore.kernel.org/linux-iio/20261219124125.40401-1-istiaqmahbub=
84@gmail.com/
>
> Built the driver for arm64 with W=3D1 and tested it in QEMU using a mock
> I2C adapter and software-generated interrupts. With clear-on-read
> enabled, a regmap debugfs dump between setting a threshold flag and
> triggering the interrupt consumed the flag in v1. With v2, the dump
> skipped ALS_INT and userspace received the expected rising or falling
> event on both simulated VEML6030 and VEML6035 devices.
>
> No physical hardware was tested.
>
>  drivers/iio/light/veml6030.c | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/iio/light/veml6030.c b/drivers/iio/light/veml6030.c
> index ec9c127e7..87396ad1a 100644
> --- a/drivers/iio/light/veml6030.c
> +++ b/drivers/iio/light/veml6030.c
> @@ -370,7 +370,7 @@ static const struct regmap_access_table veml6030_writ=
able_table =3D {
>  };
>
>  static const struct regmap_range veml6030_volatile_ranges[] =3D {
> -	regmap_reg_range(VEML6030_REG_ALS_DATA, VEML6030_REG_WH_DATA),
> +	regmap_reg_range(VEML6030_REG_ALS_DATA, VEML6030_REG_ALS_INT),
>  };
>
>  static const struct regmap_access_table veml6030_volatile_table =3D {
> @@ -378,6 +378,15 @@ static const struct regmap_access_table veml6030_vol=
atile_table =3D {
>  	.n_yes_ranges =3D ARRAY_SIZE(veml6030_volatile_ranges),
>  };
>
> +static const struct regmap_range veml6030_precious_ranges[] =3D {
> +	regmap_reg_range(VEML6030_REG_ALS_INT, VEML6030_REG_ALS_INT),
> +};
> +
> +static const struct regmap_access_table veml6030_precious_table =3D {
> +	.yes_ranges =3D veml6030_precious_ranges,
> +	.n_yes_ranges =3D ARRAY_SIZE(veml6030_precious_ranges),
> +};
> +
>  static const struct regmap_config veml6030_regmap_config =3D {
>  	.name =3D "veml6030_regmap",
>  	.reg_bits =3D 8,
> @@ -387,6 +396,7 @@ static const struct regmap_config veml6030_regmap_con=
fig =3D {
>  	.rd_table =3D &veml6030_readable_table,
>  	.wr_table =3D &veml6030_writable_table,
>  	.volatile_table =3D &veml6030_volatile_table,
> +	.precious_table =3D &veml6030_precious_table,
>  	.cache_type =3D REGCACHE_RBTREE,
>  };
>
>
> base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023

For me, it's fine as a single patch: the fix is only complete if the
register is volatile and precious.

Reviewed-by: Javier Carrasco <javier.carrasco.cruz@gmail.com>
