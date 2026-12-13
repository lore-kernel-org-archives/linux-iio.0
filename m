Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204980;
	b=XtXEbCKH/JgAPgHl3RKD4xJUIU0stq4Uwam+hFPsbg5P2bPSv379tft5pTMOkGypieB3
	 l7VT2dOSFjWsExvSd+XR+jZ+3dX2VxMDFIqgfpmfSaRQZmRz8LCCglw7SnUPKZ2NS2JVG
	 Wu26asBUmlWamc8mrOoS5AaX0JjrLF1yGcRrZfknwnXqkDZ0N8fFYNAtkAZc7c9hoZkYd
	 HbpTGeEGnwxom0o71Ry7ZsBr+hrL5jEDSVGSb24yHh30Vcz23RawtPy0iQZ5Utg6Q5URC
	 1CpIN47ErNl8hnMpQKLPbHGxEu3k1lICEsqLlPK0R13L+MgVXrEg3eDj+WRAoF9ZqdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204980;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cxx9aS+221YJUkAXlva5h2sdzZV56LZv8opjY0P4/L0=;
	b=DJT6aAoEctTeaUdeEdrE3T4OgOwDutNLWx4eANZFGjVGAY/ONKic3HbxH8PjFDL8zcqt
	 jnJ8/ihghYMSBKNVlAn+8fOBoWsXHT/EHNH4Zev9e7AHNOqOmwmsS54zvkx87CPC79JLa
	 xd1GED522lRpTPsTKAHUq7xcGNGtDfcvl3Bha12hNy03TRrgC2DHYla7EczvU1GHDdQTD
	 qZG75LCfPnmXY4nZLM5dgLI2zisEdWVolh6hBix27cU2ZJKUWXGOFrl12QleOSghsXQDQ
	 0Sf3R7mX6nKnvUhyr2lfcRrjFzRZF+qLIsceIjETpA5WaGEIrW6H9QMxiN809W8MLGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OeF+9/x6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A514606A31D;
	Sun, 13 Dec 2026 23:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OeF+9/x6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 086B11F00936;
	Sun, 13 Dec 2026 23:36:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797204980;
	bh=cxx9aS+221YJUkAXlva5h2sdzZV56LZv8opjY0P4/L0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=OeF+9/x6ow5l7fiJCkGcVBeSE/Zpbmt9aybFytL+4zIdtGTLniAHLovX0z2yP8fnZ
	 9cV5EAjrWz+FSv97hCbzczORdua36zQaxXigzA6Gr8kTk2sGPDGeSPG/96YsS4Wmlu
	 nfnc6jxDwzUsfTMz63nlmJ54+xsENSgLHIFagT+1HKde7XKXj9khl9SBk0ova7qjPg
	 0s+LeZTI3LuKLW1UXV2REA9IUUcmCRU1wruwu0ORkIwEKNPG/dtt2J0VG+1GB4n974
	 hnwtc3UKiA75BY9NfF9HDrcdDugFCVICFoWQO4oGZjAnBenvtwU36lKLj5PeCU2+E8
	 OuTX3yE+CIECw==
Date: Sun, 13 Dec 2026 23:36:12 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Adil =?UTF-8?B?SMO8c3Jldg==?= Tepe <tadilhusrev@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 phone-devel@vger.kernel.org, Joshua Crofts <crofts@kernel.org>, Krzysztof
 Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v5 0/2] iio: proximity: add Imagis ISG5320A (Samsung
 Galaxy XCover5)
Message-ID: <20261213233612.183712f6@jic23-hlaptop>
In-Reply-To: <20261214-isg5320a-v5-0-de5c0b012d65@gmail.com>
References: <20261214-isg5320a-v5-0-de5c0b012d65@gmail.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Mon, 14 Dec 2026 00:40:49 +0300
Adil H=C3=BCsrev Tepe <tadilhusrev@gmail.com> wrote:

> This series adds an IIO driver and its DT binding for the Imagis
> ISG5320A capacitive SAR/grip proximity sensor (I2C), as fitted on the
> Samsung Galaxy XCover5 (SM-G525F, Exynos850).
>=20
Take a look at what Sashiko has called out.
I haven't looked into any of them, but there is a fair bit there.
If they are wrong, then just reply to the thread to say why:
https://sashiko.dev/#/patchset/20261214-isg5320a-v5-0-de5c0b012d65%40gmail.=
com
