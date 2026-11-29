Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980121;
	b=KgjZBeiXItrMWKPFV5XEli4EkGyq2s4HrKBU0Qbxt1ypGMO7d/gBwsNujLJ69QVqPMZB
	 sRXe3n7QdQQ4nECGCIZdpEfJshKuXYnUoQdYe0l/Yaid9Ps4/X5iuNzmQ84V2lfxqzX57
	 WHDMZd63iq1EQQXEVPcQR+/ZalMTIR0H1P9YzF6pSfGaGj1qrCbAjmRD84PZBlDpcXp75
	 nGPDv8JbxkzxIN/SnRs4QeA73cSMc5YW3WuhsRYgXQc6sGPiKxes/E970QvZTF950ExU4
	 zkhy/jJIE/Mmc8d7Reuzyb+D+Fy9n2Wg96DpkM6pX1Z19Lawwg0+udLoiDG9/ephZMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980121;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1bqyD+au8yJxMM66vV7PSaiPFo+HlQ6F1yB7XYUuhEU=;
	b=snbvYVQbxVIYqrIWBHrksEx7MHkapkg2/960ST8CIDFKF9PNgCccFYQbnc9pgzd4ZPP+
	 R2RsE10BU7QFk0Yk4L0icCYRU2NDrPbOSMrPyu4nijXFodXb41YpS2BQIBSuVT1CVU72t
	 335X/8MWDJGPpe0G2Q7dSN71cNVr0Dhgpw5OcMsXdlU3R8IlCD95C2zRXYW+Nt1v8Dr56
	 PAbYTQL+Ub5Keaj+9fIG1e+0QUAAzfVuTHAr3d5+Cf8koExAC//wsyEVsUgPIXRyzcvVe
	 6T7f7rHyr9fx2mK9m55mdlXW8+BjtZaQ4D584C77V0h436+ybon2+iq3V1PhR1lTUnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dUInds4X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A042C606A31C;
	Sun, 29 Nov 2026 19:22:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dUInds4X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BC4E1F000C1;
	Sun, 29 Nov 2026 19:21:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795980120;
	bh=1bqyD+au8yJxMM66vV7PSaiPFo+HlQ6F1yB7XYUuhEU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=dUInds4XxL2aizvGci6be5KxZZWtY+xU9TBkcCSMI4LWwYewjEwdsj3+hR2o2Nq1A
	 Y0mRmwmc0Pz66MZo9XTo+Hb4xHcxGWn91UyxOgFA3l6i9VayQRCVOOwuKwjbj7F+2+
	 nLgVMfrKkEL8wb+lS1pv9jrAsIjn4CM+8HEnpmll+IzkdaUR37n3LFNjfuIB8002aO
	 XO+SIQoiL4lnzEjZlogAn4i02shqrqWn7k5DVN2vMjQUjGITQ56cNBAhAxaQtrLOWS
	 Pxqb79W4NwlDfCMKlOFYfymuPeZjRm4mYh4fSKIQ8oir7/+M11U2REMegvqXZTWgDk
	 67AYd0eZDELvg==
Date: Sun, 29 Nov 2026 19:21:50 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Svyatoslav Ryhel <clamor95@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>, Liam Girdwood
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Lee Jones <lee@kernel.org>, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-iio@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH v3 3/4] iio: adc: Add support for MAX8907 ADC cell
Message-ID: <20261129192150.4e64cfee@jic23-hlaptop>
In-Reply-To: <CAPVz0n3VPNaVmvxZCdTA_CO=fb6Kng-=F5dSWTjS=H_-755M5A@mail.gmail.com>
References: <20261123150725.212836-1-clamor95@gmail.com>
	<20261123150725.212836-4-clamor95@gmail.com>
	<awSNc2piI26LgyAU@ashevche-desk.local>
	<CAPVz0n2yBtFh-TJ13cH8WXtiyzR3tOrbhACyq8MThi_6+7DOYg@mail.gmail.com>
	<awSaBqLabqZ68ak9@ashevche-desk.local>
	<CAPVz0n3VPNaVmvxZCdTA_CO=fb6Kng-=F5dSWTjS=H_-755M5A@mail.gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit


> >  
> > > > > +             ret = regmap_bulk_read(*regmap, MAX8907_TO_REG(chan->address), &data, sizeof(data));  
> > > >
> > > > This is a bit too long.  
> > >
> > > 101 char, yeah 1 char too long, though maybe it is not wort resending
> > > for a single char too long?  
> >
> > IIO is tending to follow documentation in majority of the drivers and cases
> > which is 80 limit.
> >  
> 
> So wrap everything 80 chars strictly? Just asking to be sure.

Not strictly.  Where readability is hurt it is fine to go a little past 80.
Where it is hurt a lot up to 100 is fine.


