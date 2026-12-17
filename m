Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507181;
	b=qwCBOFJMknMYhTrqUo+kdcFkpAoIsUbNADUpPLj67NpoYvZpLQuYwwMMDGJbpJpmfb/o
	 wFSkGbOgAUM8HkjHl2d7QcygETx60KyO7/j/8gBfthG610ZrVxGYkKcV+CfJMncAr62N6
	 kDtHEidev8GH3QiY/Y+ZhRLv+xduBuPRVclpytyTFwKu6KMnDPPv4ZyFgKoqkp4IfTKvP
	 KYF460hrkCOsQkvhOp1GABydhExfv2yFkn8aqW0pN2h/KtPN+IeLF41/6/dGAeoiwir/1
	 xwELdH0VFMPzBLhLHLYlNxbPt0CKwMYBq+/35F0HAIkrskh+czryXZaesmDie5aaddw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=dG7P1yyIIF9M3kxE2iIECSVdMCYE/zO49b55W/CR98E=;
	b=Oo9TWl0TFxVktywnzvrJzRquciqheSInFxkxmed5eBYjd1uqxu10w+qW++L3INpEJNHq
	 6Jmyzluay16JZPEcyp3n2XMIZE+fNn0dwUUzLqwB8LSLtWxj53odcHf0XPQ/Z0qyZevoj
	 Y2bJarfS+8iDubs9+ZafoTwhnyf+s6rIUFtehMqXiorqZsXhzqYz1LjNf60DUFuWypsO9
	 ZxRj8fvsVshgjqC/jjH7xxwNw66/938hwqntiOh/jj+j6RMuiGiu4eO6CDqBtRKRUMkrl
	 8aWnbYQV6w1zn8aZNc/jM2LfllRiVhJg2mG8mRA0Q/eMysg+kyk6pdlmdAabfeyvCTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=icB5v81H;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B28606A32C
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 11:33:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85B28606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=icB5v81H
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-491971ac844so489078f8f.2
        for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 03:33:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797507180; x=1798111980; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dG7P1yyIIF9M3kxE2iIECSVdMCYE/zO49b55W/CR98E=;
        b=icB5v81HHDLgXL0X+dbdfoiFk7zafyE54tKlQsL++36UvChZ9w4wNemXX54sFdKV+N
         N5ZJGU6/EDK+T4ep8OF49aILXoqIrMtAKc2ceBE0MOZzrSWm2/R+WZjY+le2yED0E1K9
         LJPLQa880peirHAze/jPOGezyGRrCPaL7XWfTasrIyWxouNsc2QmHhHFiM1IZU5ZDlm8
         1uDr0zqWXFBzpU8m+6w4neUWcuh4Oy7vatDzm3RspFDyhi3YLr7j0LaQ3Y5m3IM0B40U
         s1/D0075PeA6O0zARu1nTY+9X/Wrv/jYIeJH6L1sNp37ENoJSH0DwfD9RkLiHsYa4nwH
         D0Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507180; x=1798111980;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dG7P1yyIIF9M3kxE2iIECSVdMCYE/zO49b55W/CR98E=;
        b=K9G6c7/olP1ctO2orNG5Uin7OZpg9xsi4jmGuFWWFigCqffPqx66SIBmvTQbauKcuQ
         balBjfZ+ljoMbhmimhjYfr6tvOaYhkiPIaCRMksBTki+e6vcDJDl0sOTtxK4Zxx5ew2J
         SPQX5+iu5V+Z5tyjmMfNZWycOUBrQmGPOrF9MgDc6tr9e8mk3aKZpVQLRJwPWi/ow4iC
         8+OF3dNosBgOv6TG6JIS7SfcBMmj6gPZZJoZgajTebFaOfYu6tKs2fqfVkgPpZ3CSepZ
         awqUNzWjMqWs1GlESBcRPnsNnkFgSdUK1jDsnsy3gC3gM5dfg54LWPrAcNo+0R3UkVxQ
         S9PQ==
X-Forwarded-Encrypted: i=1; AL+hErE8tixbpJFH5fZDMiORvSdMtn8U5J1APTPTazyZN2uhokmFn/jdLFo0Hnn9raPdq6jxGuqskDtyeIE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEL7nISmE0oNHW+h8Zjawy3i8a+PhheurIEYaSbSpKwES/2KsQo
	fZk96f8eRv1Yg+O3tsRrbk/ldTqvAM+/u++9a71TWYmalAZ+C3mSLEbyD6lvJhAGkWI=
X-Gm-Gg: AZFdTZegZYo/nBT6lKzgOmG57BIdQNP0fQRDMkyvvit+M4KhcxFqaOWxJDmVolpwrNA
	LazNSdnO64BBrUynwG1uWCdwQFo1+pluSavyOKBULE8U/iBJo/4iuJCiOtjug25g/BUYCw39AVD
	eaujSkTOgisBjKdnDeGIpAOlKp3n6NNRZGhV1bFcDZpHB2K1OQQFdW68iuYBprge64uCeAqa8bL
	I6JH0DmAtNnc82TtebTDSa2XIOEMYLdcm4dVXECZdBjiBlk9P21WJSL+XaFDeGyazzaX9Q/YIGC
	Y3iDVjrsa82OdRBQxeJbCHTaAK5eV29p3t8Svxb0BSibYpJBtEMV0lLIyS/WnPEvBezy6GCCkui
	p+E1VMjpeoJvRItWTLDVmzPsr/4BHQ9mcKnTl0MBbK+3ciMmsG7BDwWud0bPo0SpJLRGswnW5Ui
	zvtSv2NpUeqjwdN9fqWLM0GvUI6SBO5obUftzKKdS/KifGHJW94pAACij9sDtZ+Am0OjsuJJKG2
	ar4gxkufmfYcFHoBAQh1vkH84ETP2jNPNe+vZDJqXhvMe1h+E9loBdy52bXTT9VjsY9afZJZMCx
	YAyFyUenfv5Vp6Ym9wlsfOuajzYqF9gcj4vyqwz9BlX/3nJ1dbPBJPPOT9AzUY3WLMckqIiXrHw
	crQ==
X-Received: by 2002:adf:e197:0:b0:4e9:c425:3c9f with SMTP id ffacd0b85a97d-4ec20baf48cmr2722186f8f.57.1797507178866;
        Thu, 17 Dec 2026 03:32:58 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm13389489f8f.4.2026.12.17.03.32.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:32:58 -0800 (PST)
Message-ID: <d977902083e66f2c33960e7ae6f8b7f7767c7992.camel@linaro.org>
Subject: Re: [PATCH 02/11] dt-bindings: iio: adc: add samsung,s2mpg10-meter
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Conor Dooley <conor@kernel.org>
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
Date: Thu, 17 Dec 2026 11:33:37 +0000
In-Reply-To: <20261215-bring-brisket-683fb5f88e6b@spud>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
	 <20261215-s2mpg1x-odpm-v1-2-4e28d6b77caf@linaro.org>
	 <20261215-bring-brisket-683fb5f88e6b@spud>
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

Hi Conor,

Thanks for your review.

On Tue, 2026-12-15 at 19:11 +0000, Conor Dooley wrote:
> On Tue, Dec 15, 2026 at 03:44:12PM +0000, Andr=C3=A9 Draszik wrote:
> > The Samsung S2MPG10 and S2MPG11 PMICs contain a power meter that
> > measures current and power using a multiplexed 12-bit ADC. Its inputs
> > are the outputs of the PMIC's buck converters and LDOs, and three
> > external rails per PMIC, each sensed across a shunt resistor. The power
> > meter also measures the voltage on the VSEN_P pin of each external rail
> > and the battery voltage. Up to eight inputs can be measured at a time.
> >=20
> > Add a binding and specifier header for the power meter covering optiona=
l
> > channel labels, shunt resistors on external sense inputs, and consumer
> > references. All outputs of the PMIC's regulators can be measured
> > without further description. A channel node gives an internal rail a
> > label, or describes an external rail's label and the value of its
> > shunt resistor. Consumers refer to a measurement of an input using two
> > cells.
> >=20
>=20
> Please note in your commit message why a fallback compatible is not
> suitable, or use one.

Done in v2:

    samsung,s2mpg11-meter does not use samsung,s2mpg10-meter as a fallback
    compatible because S2MPG11 has a shifted meter register map (an extra
    control register shifts BUCKEN, MUXSEL and LPF registers, and moves
    LPF_MODE from CTRL4 to CTRL5), a different set of internal regulators
    with different current and power scales, and lacks S2MPG10's DSM offset
    trim registers.

Cheers,
A.

> > diff --git a/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-=
meter.yaml
> > b/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-meter.yaml
> > new file mode 100644
> > index 000000000000..9533915acd57
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-meter.y=
aml
> > [...]
> > +=C2=A0=C2=A0=C2=A0 properties:
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 reg:
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 description: |
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 The regulator m=
eter input (S2MPG10_METER_BUCK* / S2MPG10_METER_LDO*):
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 4 .=
. 13=C2=A0 - buck1m .. buck10m (S2MPG10), buck1s .. buck10s (S2MPG11)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 14 =
.. 16 - buckd, bucka, buckboost (S2MPG11 only)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 17 =
.. 31 - ldo1m .. ldo15m (S2MPG10), ldo1s .. ldo15s (S2MPG11)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 32 =
.. 47 - ldo16m .. ldo31m (S2MPG10 only)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 minimum: 4
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 maximum: 47
>=20
> I think this should be presented in hex, to match the node address.
> Otherwise this is going to be a massive source of confusion I think.

Makes sense. I've changed this as well as the defines to hex for v2

Cheers,
Andre
