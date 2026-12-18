Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578292;
	b=JS192d3GqjTxSi4FbawXXV6gpaFrd7LWoKw4dnAbQMScJ9nFwOMBUh4nhg6uLO0kbNqo
	 qMFg7+LeKum0eMVLPWrbi4G8Fg7ohfENWpteQ/g472ja3cV9Lv+INbbAxunkHokIKaG+a
	 dTa/VTYa0lE939BJ8ZPp01oE+cJIYLaXetzIWkoolBi8DkZin5d5HMCFYnToUO4fC4ubX
	 QHHMvMQvXExkS8CnMV8IZZ20Vxtx1LSHOMG85ipeXG8txdK86dpia5QPKGElGx21bo6YX
	 IzxBzfXAy/XGaS7FAERdphNrhIqjER4VyQbpqOA8gXAul+nSMzUQH9LcER7iFftBsdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=+ykbfpjaQUT7Unnc0RrJ3dBKgJQbBpfd/FxzHWZS7/Y=;
	b=Lg7k+aN6GNC9Q8gpXI20Kb4iRNPurNirloRaJjmt3VGgGWYj5TcQ+qKE0opLav4C056k
	 FzO1DBq0gnztIikF8UtACttG8zAQnX0AFnknCzbpHenISwxkvY9HXX3SnJ2ZKHVKXfYai
	 3qhgKUoTChEVKyvB7No/4ybs7mmjgK/cfUKvfCYQgkkgeTtjV8kTPCgpSUAaA1VGP6ST/
	 W030Z45cb8cA9Xzf66ww/u+/exHX3tvTWTt0cg5nm1djArAGNuBw7vVjePZbqfoGZlgvj
	 flbdYR++VGp9PX+gk7Q0K6Hz44Viu3IzbqfspqpS1xXXy+0kMQBM6yihwkTMQP+RccA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pVpn+zxk;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B234A606A32D
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 07:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B234A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pVpn+zxk
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so15768305e9.3
        for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 23:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797578290; x=1798183090; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+ykbfpjaQUT7Unnc0RrJ3dBKgJQbBpfd/FxzHWZS7/Y=;
        b=pVpn+zxkfpM2Xtc1y4DHdXZ1S/vr32Yik553AubcQc9HGWDQ8y4HS934WrazewrJ+e
         Brw1QDXkeapQfCoPOlNvIrYeRWcuPgiUIIfW92QPiaQBP2dhrUnHbuwxGJ9NV90Vjd8j
         4AtLyWTQSTXYAKJoqqJQTZTm2Wga2GOmI08n/XmQURtYXJRpARrf5HiP7m6nJ3A7g9fH
         JC1yxhB835geyR777LL32mj4HMwxWpLyVnHU9xS25oRiMRQAo2SgySUIQn+qrNjlcFLw
         8kK+fc2YH2sdtgsw7MjBMCXZuYXnvuRlmRsplpHLX4shVtzdTu1/L03UkWhsOIE7gadL
         TCOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578290; x=1798183090;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ykbfpjaQUT7Unnc0RrJ3dBKgJQbBpfd/FxzHWZS7/Y=;
        b=BgdjWnHIksbeq56UdjfaU0bDoOSwdIR5KSqtFLBO66voS8HQZ0C6G/TXYRPzlyaoe/
         iNGv9eRqoy6vSmj1KLMi4cuNoPeq3bRLBzQzAigstgGPv63t94D4Ka4pFcldqg2ClEHK
         oMDTTxevsbrURjFnq52BjFOGQ9N0AD4S6JpSCfZdasdRBXKJMAMNb99hPjozwKCcsj9M
         8HHZVesSq1eeylkp5jlw5caveZplgKFrSdfTCficlOh5RV/TGNES5DzC/fRpfPQIepI5
         t5l4e7jNMGml8FiAngYfPIj1ti/uJgLlUH0taGcwix1muo6uTzOh1N81igOUeE5jZ7Gc
         yIIQ==
X-Forwarded-Encrypted: i=1; AL+hErE+KpAgwbcF0A9MygrU8qKOyMz5T5odpMFHEz/1E6Mx7NRzquMYm8nh74IM7CUBBWaXLCl11iAvpHY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFB0sC8iwEtU6r03ADm8qfmJQyf1HvOfc9cj6jK4mjQ2XHmfQdi
	DbBJEXn2xCbPwmw49Qpk22+ij2H2Gu7DcAfdZ+f6U1w+kXgAtMnPLNq7yMb6EJCoJEA=
X-Gm-Gg: AZFdTZe/2iL47TFNzKSMhZr+WT24mx4MWyA/Z+dwPdpiKJ6CgaGFIhTCVmm6SJ/jch1
	DoAivJHMaf37doVTr+6lmMPmpGsSv4xS6Iw9tqFXSKhBjoyH1StTydw2dp8rtbKxg/QXJFo3UKy
	kXLIOcO36Kg2LzVW1MviaAwVdj/egmdSnjCbJUSqKJaFPaFvTknucIRPDmkqS30fw7vOs8XJ7kG
	93IbdHRTxRFl6+J1acKyhle+mzz3tPAVAe4fjtV8xzuzcOocXQ40xEkv/nAzaoOGPzS8IMo1l+N
	T2EWKkmo7vRJEC0VyVQ5dUDFJcBm2VAWTTNXWooa+BYAOrp8io3KfRBJF64RryweBObmYvtiKxu
	qjhvFmwONxrQvr6+4oUwLDZcccsrgJVWxJCqOC+k5Hz2RGV6tsqFWjZcJEyDSlDEHfqTze6TGos
	u0QLWxVR5PgLYqEHC0S78w7qPS3oGBnBm5iL73pQNMUoa0as1ZakhpmtJyeeJwz/Y186rwkFUoH
	/XCQiECCvovT78mvbVVYaiYsaE4b7aG+XjSAQEn6mAzC87j3BJf89odi5kFM9jtwHihDxhoznWQ
	vUrxH3DK2z6YfNW2MhHdmPMMCwQzctfs4R3DkmpyL3FGRm3BinVusxOIc0m32DUNczcxRE9brUm
	x
X-Received: by 2002:a05:600d:1c:b0:4bd:7f34:689d with SMTP id 5b1f17b1804b1-4bd9e0c085cmr58858425e9.25.1797578290109;
        Thu, 17 Dec 2026 23:18:10 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283edsm16518380f8f.42.2026.12.17.23.18.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:18:09 -0800 (PST)
Message-ID: <658e25bfa6561bf7c7eac1dcf87faed14da9784b.camel@linaro.org>
Subject: Re: [PATCH 07/11] iio: adc: add Samsung S2MPG10/S2MPG11 power meter
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, David
 Lechner <dlechner@baylibre.com>, Nuno =?ISO-8859-1?Q?S=E1?=
 <nuno.sa@analog.com>, Andy Shevchenko	 <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Peter Griffin	 <peter.griffin@linaro.org>, Tudor
 Ambarus <tudor.ambarus@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Vincent
 Guittot <vincent.guittot@linaro.org>
Date: Fri, 18 Dec 2026 07:18:50 +0000
In-Reply-To: <ayHQrCAtM1DkzFXJ@ashevche-desk.local>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
	 <20261215-s2mpg1x-odpm-v1-7-4e28d6b77caf@linaro.org>
	 <ayHQrCAtM1DkzFXJ@ashevche-desk.local>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Andy,

On Wed, 2026-12-16 at 01:43 +0200, Andy Shevchenko wrote:
> Nice, but please, split this most likely AI generated code to a few phase=
s.
> Start with bare minimum to support one type of the device (I see there ar=
e at
> least two supported) and add feature-by-feature in a form of a patch seri=
es.
>=20
> 1700 lines is hard to review from scratch.
>=20
> Also make a commit message readable, and not a Dostoevsky novel.

I thought it'd be nice to have all the info. Anyway, I think the new versio=
n
is easier to digest.

> While deleting the code for this email to be shorter I briefly looked at =
it and
> it is not so bad, but due to length it's hard to review.

Thank you for having had a brief look nevertheless. Version 2 is adding
this driver more incrementally.

Cheers,
Andre'
