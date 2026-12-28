Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798459704;
	b=VtmCMquwzGPyQrITfw7doszU6cLsalomj2R/6FgleTE9x79/GZ/+/IE9F0jTPhXYvvoB
	 yia1/jYiM9kYpGCEUKHwfoaEJU0t0tXY8rRPCEzitK+E4ght+eTf6gWnBrrSx75qDjfNo
	 Jztuk2sBnw1taXM/H8n8bG7t8tsu/wpjyRQzz8fmkBX8G8TGJLhz+Zl/Ni4w2wcYdGn/J
	 +WHt7JOqSJaHEqn5Wr1AcuoTzE7FYP1DqukHAceDWIAWAKd8oJOhtqNvJBbwg5+6+GyTc
	 u6guw94NOlcFctEZY6fSsB/Qapc2mswXJHcsEfZ0wbfp6PZ37pJx33EKLMppYOqYNKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
	b=a6oehCCZrlfUNkZSuFSDHRPuZQm8M7kSheH3hA9qZpHdOIkrGJuj4JFN0xW1/r3zau9i
	 IuYquOXFSH0lKIdLzHXalwtLzH4fz5+GQ1suD7enjM9egO7oy3e/5+OWGv6ncPkhixKLH
	 +cCo/hQ3rFXEjyXKqqQ1DdCXekk7DcOMTiVPmld9bYg6nl5P/wAEshgV+15BVlEguRCe8
	 dTg9xkGrRcZNm0CDjCtAR1sdBFKXj+pfnTMFeVIazi+rkrnCWToK0lDcFP22N1/aT+wKn
	 qfW/CVyfIl0tW+ULz1neT3IdDbKjKb+p34v1RsSDkfOwQDrfhsTznJIYdsIIuiITLiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLppBd3+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7DF1606A68C
	for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 12:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7DF1606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLppBd3+
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b922b10020so41740297b3.1
        for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 04:08:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798459703; cv=none;
        d=google.com; s=arc-20260327;
        b=cyh5vRogpT3F7nZ/vthniN2Ql6RoXG4T2AncHXKGk+VIpxbzCeOypHGoRrZZ+t0fHT
         AIGpBeBi+bQp0MAWFCxLyr41TKUkcEA9x0+5suvLnxkqQf4QMh7JAbN8mThAnzFS5XhO
         EoZcsgWoeeb5FtUwGzZ6C3buhEc72r5K+bOU/YfHhbPn73xDHKd2V7r06WiQxD1syXXI
         n4XjAT2NypyxXABC1Y2exnlqHR2GJXVjVZra1yn8pNkW1+Jw8saT364a1+rcRQNPfuZ0
         9kX+fidT5ku/UwhPjox/gJ22AU0S3Byjn7243wQWDWEs01+MQgHQImy1TzqPLtQJM0wb
         GDMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        fh=dejlU96xvQ6YpDZWu8Kf5jgruZ1T1FzMsEMA14LZ8Ag=;
        b=RRncgoBYOSPBR7x4YIAKYyYMkigzErAWGkkga+iNo6RJbUOEm2FFKC0eYLz61PXGx1
         8WZFVKOAeKF/T/6c6Sb7ObQvPEJV/aVPXRUSDs8tTY8n7QTSvtUckceBGwqXtDh5hqwA
         hYlfff4yM3Y6D2WICD1EeU2W+2bnEM2x4xEkAKgJj3RhzfSv265N86PBcG8mIm9xDAqJ
         7XC1pyGs25TMY3Sb6g7ZefgM6hjzbCbNWNFOqfIK6U01vF0W6h1WlxpXUeiaLMV3QJti
         rcPQB5VK2Jadq34BgWLVceCCni3s4srMSu7XhUbIKgKm0SzdU9+A2KmsjisKzh2Pejp/
         YVhw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459703; x=1799064503; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        b=RLppBd3++Kk6S/uoWFMNw0WnSWqNVGdebhN12IyTQ2ElSCH12Zom+/DFJ0e7+SVfJb
         ZIZImFVWX3WpXqEEe3YZzark0rZGy+ykrVbsXs9ZQt0fjeP/kQz4SeSvyG9PXl7kxqAT
         agZKtUBfPcn4AeC8gdIff1Vv0ig9R9OmGYQF2wRI7MlLE978uHI+DA+iHLLOhlYTUqh8
         oJtZvipV/Na/lZkGiqiAPQCztbbuBdRJHkrEYLA4WbVD9qkXDvXFUQizOtLSfa/AY31W
         khUzJ29ZQz9Nxrtx+1UcNig07EvG2Ql3KV2qFuXkoKKV8UQX4/Xn17yhqbl/S84C/wfN
         RezA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459703; x=1799064503;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        b=ibOsQN1jF47hgOLpNTmcLovSjLp+i4rfOVACyOGD2P5bgf5qZAHMXRVq/WGcGIL73j
         rMvOqCC50E50omqUG2Dmt3dpXsgTrBVq8Ocl471Z3B0QZjrB/m6pXEv9HKFa7Mz+8kK3
         SNq2fyiOk+Uvc07h3jwJZ4pUhqWJRfrkCSf6jM1sOkhj0fwGJ26NBa3/KjiPhQfOMhPi
         7Q3Smy8StJ7zKci36nuZgrfFjjLgo9uvNfytX+mqaFfccyi7OHvCCp+AA8G43EKq3Qix
         f9ppfj0GNnxx/4TjOvsT1D5fvVqz9lhaRqpZ1tcjXbikvBE7e+NAktEXV/Bkl0N9e/Ly
         x/Mw==
X-Forwarded-Encrypted: i=1; AL+hErGpyLSBde+zQH5WL/JBe8fAgPMNb5ovEPT7IcR+nINlnGZ1ZOpPcDJZU2M9YTm8illBf8WLnk5ATT4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrbfYoJ88BIfZt46p1O+0InAtg4TsYjGpRO/ykA59G5V2AlGRl
	KQchmvsAlK1vzvZp4TGAMNnZa/C5CWP6ZwbOkv/9w0NWjMx/LU3v75BsZjtZduf2241udRKz6J3
	zXYAJvbMYbIjDMNJtbYKbelSkRpVXS5Q=
X-Gm-Gg: AZFdTZeB5UPRX5EUqJPJh+ZVFjlHYdeleU/M1SJwsmRQPqbDu3J851P9XbXdduHptHg
	A7t830sENZq744Za/cEX1Jo9Tikx+zb1jC24BbvS96b8Oi5993jwp9p3YAagAOYEI8nXV+5ouuC
	h9iEv2FlEEnQdFVA6d9Vb4zD8YdYcozgRbXAFccHnmJHaq0jjn9TzVu+VjbrLozMXqo9uzY2C9p
	JW5to5CS52e6xEJoKNB6cieRUCDQP3nz4r0bSfQpbSMk7CUB/FvJXwP64fw9XbxWiFHxeRjLZax
	ua7ooyLc63JahRSLlfJxwItB30x961wLVglcot68GtYrlEWLIj7+lzCKEkzMmVDHnOwG7nqyN9v
	MM/H5E97fCpchBNYLpD9T3lXWiE2dUmETK5pRv2OAwzFbyTEh/T7fCcND7qDHUhPhi+7poXcwPg
	x+Ua1ZcJxMupYmw+fZZglTMgasUn9B4GkzulrSPaZKderCINaF7CT12TabnBcGNe5la+ZKl0ItU
	gKjEB/CmDDQcU7OYOS+PuFDFwGyOo/eTgqeIF7nJxn/9TJskpRMZK0JL+DhN3+8RytsjqP6Wjmp
	VwC9+yWVQpg9exR0wTrs5dcHjRPnLe1bsUt9Dno=
X-Received: by 2002:a05:690e:4006:b0:681:f5f5:3ea3 with SMTP id
 956f58d0204a3-6820eb723bbmr6153248d50.37.1798459702649; Mon, 28 Dec 2026
 04:08:22 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-5-b3488aad9392@oss.qualcomm.com> <20261228113320.30109780@jic23-hlaptop>
In-Reply-To: <20261228113320.30109780@jic23-hlaptop>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 14:07:46 +0200
X-Gm-Features: Aa3M54pkHcfDxmNy-8sOirGOKkkxZTpWqf2ldsrdy3S4no96dvfQP_tazPZ7-cg
Message-ID: <CAHp75Vdtm6hwy_DwNoeb0vxKgBEQRX61Ey2N_DTh9qqRsJtLgg@mail.gmail.com>
Subject: Re: [PATCH RFC 05/48] driver core: platform: Add platform_get_match_data()
To: Jonathan Cameron <jic23@kernel.org>
Cc: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>, 
	dmitry.baryshkov@oss.qualcomm.com, Stephen Boyd <sboyd@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
	Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	Konrad Dybcio <konradybcio@kernel.org>, Srinivas Kandagatla <srini@kernel.org>, 
	Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Sebastian Reichel <sre@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Nam Tran <trannamatk@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Jaroslav Kysela <perex@perex.cz>, 
	Takashi Iwai <tiwai@suse.com>, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org, 
	linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 1:33=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:
>
> On Sun, 27 Dec 2026 05:55:09 +0200
> Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@=
kernel.org> wrote:
>
> > From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> >
> > A platform device can be matched either by the firmware node or by the
> > platform device ID table. device_get_match_data() handles only the form=
er
> > case, so the drivers which support both have to look at the ID table en=
try
> > on their own.
> >
> > Add a helper which checks both, similar to i2c_get_match_data() and
> > spi_get_device_match_data().
> >
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> Good.  I've asked a few folk to do this as part of various driver submiss=
ions
> over the years, but it never quite happened and I never got to it myself.
>
> There are some sashiko comments on possible use after free, but I think
> they apply to paths that don't matter for the ways this will typically
> be used.  Maybe it could be hardened though so take a look and
> make your own choice.
>
> For me this is good enough!

The very similar code was already submitted as a part of some other
series (and I believe Jonathan in the Cc list there as well). Since
that one is not an RFC, I believe it has more chances to land first.

--=20
With Best Regards,
Andy Shevchenko
