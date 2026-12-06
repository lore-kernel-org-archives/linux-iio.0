Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796587298;
	b=pEORaiQsebRZPQ0sa280in/K7fTu4t90TeeaFR1e/s+EKc6ut85f1wX9V/2GKFb1qHeP
	 /8UqGoUjRAPGIynC5bhnCv+NK9Cr0jyFsgN/ouN+YgOgLsdkYm7dkxoECtzpykZl7XR+l
	 8KirkK215FM1xArec3bovfbZtFhIrufFFdEHR8b6+UKReaKkygdgggjvyu9P9hOPguub7
	 TukDUP4M5Pk/sZugcD4YZCFmq7rd8EOLddRaWONrnCKuFYqwvrFnnLf5mXDdYrzlXvFs+
	 I/VcgpwgM/clJq34W8ZcEFOBzS9kFXcX1s7Jg/2DLwwyRYIy4tHELqlPHlrQuz86n8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796587298;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=2BULK2HBnnrudSm4eDezrCzx6Awug8v9RD/okQ+klbg=;
	b=XAhSgfvR8aY6Fz7H2YBnkx/HFsVzxwL8l4+cBrQx303yOzJNfXItjpsRYOpN9TdgY5KL
	 0FE29NZIoHxiy3Ph/yAyGsF194OamMsO9R6+l8sFNnklAfLBX5FpPvYc7nbKRn18x77xX
	 wXRduHu+zscRwYJzyg8q76h77ZKmmsO8/AIKGEbFi1xpCqct3zdlZx+WRYb2C2M6PrEXP
	 hzEC+jYsEBpEZIrpgjZqN5cctn2WQTNXiWV89QZU4UhxlZgJRUELXsjjWqGScuZkfIMH4
	 0Tqfw2ILslfSTv21RpTLhc3fV1Hz191a2GFgrkCva2TI8EVALTVZoUAY+V4nIeg3puw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tt1dadDI;
	arc=none smtp.remote-ip=95.215.58.213
Received: from mta1.migadu.com (out-213.mta1.migadu.com [95.215.58.213])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B49606A31F
	for <linux-iio@vger.kernel.org>; Sun,  6 Dec 2026 20:01:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57B49606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tt1dadDI
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=2BULK2HBnnrudSm4eDezrCzx6Awug8v9RD/okQ+klbg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796587295; v=1; x=1797192095;
 b=tt1dadDI/V1kPSDQ6DO1tdTP6PL7uA1KqZWkBoYw6zl+Hq//uX90a6qvBl08hwuDk1S4FoIH
 VkfEAkFsIkzDI7grLqntSNuJzssc8Y0/Ga3h+rRFwSv3LgIlt8Tzq1VJu0SIAjs8m5xQE2qT/Ay
 /+BkS2I9VShsgdLpNXma2ivk=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 9439516dea8a31dc;
	Sun, 06 Dec 2026 20:01:35 +0000
X-Mizu-Trace-ID: 9439516dea8a31dc
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 2/2] iio: proximity: Add driver for ST STHS34PF80
From: Siratul Islam <siratul.islam@linux.dev>
In-Reply-To: <20261203005055.26666-3-donggeunyoo.kernel@gmail.com>
Date: Mon, 7 Dec 2026 02:01:16 +0600
Cc: Jonathan Cameron <jic23@kernel.org>,
 Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 David Lechner <dlechner@baylibre.com>,
 =?utf-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <3D4803A8-74A3-400C-BD19-5F8EC604CDE8@linux.dev>
References: <20261203005055.26666-1-donggeunyoo.kernel@gmail.com>
 <20261203005055.26666-3-donggeunyoo.kernel@gmail.com>
To: Donggeun Yoo <donggeunyoo.kernel@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 3, 2026, at 6:50=E2=80=AFAM, Donggeun Yoo =
<donggeunyoo.kernel@gmail.com> wrote:
>=20
> Add a driver for the STMicroelectronics STHS34PF80, an infrared sensor
> for presence and motion detection, connected over I2C.
>=20
> Each read triggers a one-shot measurement. The driver exposes the
> ambient temperature and the object temperature. The object temperature
> is not linear in the raw readings. The driver computes it from the raw
> object and ambient readings and the sensitivity stored in the device,
> as described in AN5867, and reports it as a processed value.
>=20
> Presence and motion detection, the interrupt, buffered capture and SPI
> are not supported yet.
>=20
> Datasheet: https://www.st.com/resource/en/datasheet/sths34pf80.pdf
> Assisted-by: LLM
> Signed-off-by: Donggeun Yoo <donggeunyoo.kernel@gmail.com>
> ---
...
> +
> + ret =3D regmap_read(regmap, STHS34PF80_REG_WHO_AM_I, &whoami);
> + if (ret)
> + return dev_err_probe(dev, ret, "Failed to read WHO_AM_I\n");
> +
> + if (whoami !=3D STHS34PF80_WHO_AM_I_VAL)
> + dev_info(dev, "Unknown WHO_AM_I: 0x%02x\n", whoami);
How about say here something more conventional like unknown "device id"=20=

instead of naming the register? Users would have to look into datasheets=20=

to know what's "WHO_AM_I".
This is also, I think, serious enough to at least deserve a "dev_warn" =
instead of "dev_info"
> +
...
> +
> +MODULE_AUTHOR("Donggeun Yoo <donggeunyoo.kernel@gmail.com>");
> +MODULE_DESCRIPTION("STMicroelectronics STHS34PF80 presence and motion =
sensor driver");
> +MODULE_LICENSE("GPL");
> --=20
> 2.53.0
>=20
>=20
Best regards,
Sirat=
