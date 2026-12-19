Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662408;
	b=cox9M6ps7IgGfbDF1hmsC0XCytuooCxoLOngVvES2e4glcHMbhWF9AOhZJThsF3gKAMk
	 lvBhLO9QbkgfreZ9/eJDr+7FfLulWn2ePiTcwgpLFHriQVZjSFqmtzA9WyOAcegePNB/o
	 zpEAoiTE3plNEZ3z/nwt2yAAgHK0MOvwiDJR6KAEb7BBy6hLFp88uLtOUvZCRd5sANiQC
	 Rg+BIgL9tcFPD7KO9JDQeA/Ft4zDOqNsxrh4srJYotXbNtbqLAdQ66djlMMOyF2i+mM/2
	 SRl52829+QkpxrxWJ0ZYz1+UjWTfkDaYghZG8lpLZRboDhGW3qPQQxQJicPS5Uq4dzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662408;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=hXf3Xq/uLY2zdSa0GUc/Qi3oXItGGte3scKcb96tdNI=;
	b=5l9Fdt+6HnYLm4I1RNCczovm4D+WM7SsWLQlgUU9gcvvowsSzGwIj9qMm7BGp5q/5nKi
	 5hY9nizY99zXsn8uZjByCNRq7mQMK83kuvvvA6Wy+cWAdZkq/F5xobeJV+lnbOETDqwIJ
	 +yXld1an1ouk2dHl5bEHX6cpedZzMqqYybGjFxcZok3/ELVC4cRFagKESHHwrp57rRXOW
	 7FpAEepbSqbuXr3C7DM29yRMAe4Y4bOQHvySXYdokfKmeJ+8A3YdlD2a0ezcUyruFIhqW
	 M043JaqykBG0/ALS/XswWSBjw/LdmiTOh6snhQc57INuyLrVHv1SGt2u72yi2o9cMhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=HMD3RCj0;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=TJfPSDZd;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7FA4606A32D
	for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 06:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7FA4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=HMD3RCj0;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=TJfPSDZd
DKIM-Signature: a=rsa-sha256; b=HMD3RCj0f5nsPXDyqpqq1ruoEE0IIX3uD0lYr5zn5VQiZql8C3Ydij7yT5uaDn2drKsu6bKYSt8Zl/KXKXnbdIry7oknmeRQmMi2XaTOV8Ldoa/e9ie+dRUsg3xQWjXEXq268iHKvIFWv52R8ZhUBX+YSU9gyFggDJ5UKYLQvTB2zfKM7/fT1xWhY4srZprBLFM7+WKppoVHfEwfRUxEIjRahjuVBdoEcOV2Y0jSayahzBIME/lRQobefaDpVo7x4dycxwwjFJnzAo/Ho3wfF2KXe+v4POnUZWEHC2cF4aPn8jmkeHqhv40N74GjPczCvhiIDobR8tT4C42Qqui6pQ==; s=purelymail3; d=jakkapong.dev; v=1; bh=hXf3Xq/uLY2zdSa0GUc/Qi3oXItGGte3scKcb96tdNI=; h=Received:Date:Message-Id:Subject:From:To;
DKIM-Signature: a=rsa-sha256; b=TJfPSDZd/rFIReIsA4DFw5+NNdUcyXBzzBVR7jnMdl3v/k8Wp5QZjD+sWUJCr2r3OEKWApm5T8NF1bKfR/vU2t5HXSpCBJTWvRB4atA/6RS74tH4RfjFMdI16X/cTmrt/s5N53KTkppzPk5B/fnmNw0NGgR25GTeO0nl9Pl/dPydtwcbfb7sxzh6flcDfn4Fjp27jye/zU6pdh2fV9ArIUEnvzlnqMjAnl6NwaaD/3MW8dUDGCd5mRaVfRIQ4B83ut4bu+5K22fU7p1oISZMaI2URGt6stU48l2CsGpc5uPx4WbWv6rQ/ll8wKawAR9PYZb8teNmDkcF+TLtEpV+Og==; s=purelymail3; d=purelymail.com; v=1; bh=hXf3Xq/uLY2zdSa0GUc/Qi3oXItGGte3scKcb96tdNI=; h=Feedback-ID:Received:Date:Message-Id:Subject:From:To;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1939100258;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sat, 19 Dec 2026 06:39:51 +0000 (UTC)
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
Date: Sat, 19 Dec 2026 13:39:45 +0700
Message-Id: <DNOI4RB3O53K.28EI8JAQ96TMM@jakkapong.dev>
Cc: <linux-iio@vger.kernel.org>, <jic23@kernel.org>, <andy@kernel.org>,
 <dlechner@baylibre.com>, <nuno.sa@analog.com>, <robh@kernel.org>,
 <krzk+dt@kernel.org>, <conor+dt@kernel.org>, <devicetree@vger.kernel.org>
Subject: Re: [PATCH v2 1/3] dt-bindings: iio: adc: microchip,mcp3201: add
 MCP3302 and MCP3304
From: "Jakkapong Saksrisuwan" <me@jakkapong.dev>
To: "Krzysztof Kozlowski" <krzk@kernel.org>, "Jakkapong Saksrisuwan"
 <me@jakkapong.dev>
X-Mailer: aerc 0.22.0
References: <20261208040902.66513-1-me@jakkapong.dev>
 <20261208040902.66513-2-me@jakkapong.dev>
 <20261218-massive-inchworm-of-tact-f5dc1b@quoll>
In-Reply-To: <20261218-massive-inchworm-of-tact-f5dc1b@quoll>

On Fri Dec 18, 2026 at 1:58 PM +07, Krzysztof Kozlowski wrote:
> On Tue, Dec 08, 2026 at 11:09:00AM +0700, Jakkapong Saksrisuwan wrote:
>> The MCP3302 and MCP3304 are 13-bit (12 data bits plus sign) differential
>> ADCs with 4 and 8 input channels.
>>=20
>> No fallback fits: the MCP3204 and MCP3208 return unsigned data, and the
>> MCP3301 has a single channel and no command input. An MCP3302 fallback
>> for the MCP3304 would expose only four of its eight channels.
>
> So a subset thus exactly the meaning of fallback compatible, no?

I'm not sure if I'm interpreting this correctly.
Are you suggesting that the driver that expose 4 of 8 is consider
fallback compatible?=20
In the same time not opposing or requesting edits to the patch.

--=20
Best regards,
Jakkapong Saksrisuwan

