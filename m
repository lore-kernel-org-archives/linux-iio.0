Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655734;
	b=a/kdHERxB+KTTyM3H64YVb1QSQl/qyffudTgRUMJsm53ArKl8bkDQHJBBfck42NTBLkH
	 hfEGtpO8laDciHguvRvwfvcNPAaiIr9IYR73YnHDsFFX3IBd+pW+cO5aBSo9XPVAhaJUM
	 EL16gKkXrjnFcIz/qY/yFmg3HO2Mu00NsRJ/7e9Glod8mGGOrND381iG/28FUnYS/WtmZ
	 88fB6oZHnov9M5W17gif2iQEEyyhrHPSs1J1+wB/LIQkQ1zR3cs1C/zaDgUekp+rAtMu1
	 Op4RtHmIOCtkkXDFtiHcvp3+cZpg7L6o3Ax4+SGD6FZc7apKLCmFz4fC9GdkyBcOFKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655734;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=Z6V5M0IHr4vUbcNSfQ5asA5+utkwuBV49IZ8qoCeAzM=;
	b=AZ77mmL4C6fQJB0WyOKmjLvK1uwiV05sppcrSHlAPe7mGLfLMtjgn+WN/lSvXrviC+2R
	 jRpWH6L1upcZ5jDoBSaG6MfPtp0KJXfGZdjyw/fAxtdql71C7vVnL3ag5f2GQfU8myaw4
	 AF8iJOwwP1gMaWCtN6qg5wuEP+IfGpk2H94xxSTq6PlmjKRukhsNAoytJFm7H4uTr40nT
	 viBkH+ZmjYexXoVD/F8ao6N4h4MuDbNkDtJgbwM6C6hC238YxFy/u7GdHERCzqMP52LAc
	 8h2rbZNB/tg6muQj48vmbML+bNcuQQoF9e004P8z8bATXy+BLymxL5/GmYjCbk1tcjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RiGZk+Ac;
	arc=none smtp.remote-ip=95.215.58.77
Received: from mta1.migadu.com (out-77.mta1.migadu.com [95.215.58.77])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A302606A6AB
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 15:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A302606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RiGZk+Ac
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xgwTKKiWhsa2Y87Tbce/PDDnIk1FK6WPUnX4mIrqCog=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796655727; v=1; x=1797260527;
 b=RiGZk+AcpM00SKUD/jlyaVlnCChe1sEoJFbrM3uo9dG4Obbp25Ztlznv7rZu7ueTnomDBnjw
 ImJSbVN9lt2t0TwOYZCX299LlHUp5sd1b087igQE4mcHxQJUxuZRmc3VIup3nuN/8/dblvY5PMy
 sVYrE65jKPmY+lAqUBFuXn2w=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 62492d6f976e05f2;
	Mon, 07 Dec 2026 15:02:06 +0000
X-Mizu-Trace-ID: 62492d6f976e05f2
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
Subject: Re: [PATCH v2 1/2] dt-bindings: iio: chemical: Add aosong acd10
From: Siratul Islam <siratul.islam@linux.dev>
In-Reply-To: <45372cd111b6f23539227e6b568fd807a0b7cd91.1796211342.git.akhilesh.patil@linux.dev>
Date: Mon, 7 Dec 2026 21:01:49 +0600
Cc: jic23@kernel.org,
 andy@kernel.org,
 krzk+dt@kernel.org,
 robh@kernel.org,
 dlechner@baylibre.com,
 nuno.sa@analog.com,
 conor+dt@kernel.org,
 joshua.crofts1@gmail.com,
 maxwell@maxwelld.cc,
 u.kleine-koenig@baylibre.com,
 linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 akhileshpatilvnit@gmail.com,
 akhilesh@ee.iitb.ac.in
Content-Transfer-Encoding: quoted-printable
Message-Id: <21A173A6-B3D6-45B2-9210-0ECD8CC8C992@linux.dev>
References: <cover.1796211342.git.akhilesh.patil@linux.dev>
 <45372cd111b6f23539227e6b568fd807a0b7cd91.1796211342.git.akhilesh.patil@linux.dev>
To: Akhilesh Patil <akhilesh.patil@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 2, 2026, at 6:24=E2=80=AFPM, Akhilesh Patil =
<akhilesh.patil@linux.dev> wrote:
>=20
> Add bindings for acd10 CO2 sensor. This sensor has UART serial =
interface
> with 1200 baudrate and can measure CO2 concentrations in the range of =
400
> to 5000 ppm.
>=20
> Signed-off-by: Akhilesh Patil <akhilesh.patil@linux.dev>
> ---
...
> +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/iio/chemical/aosong,acd10.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: aosong acd10 carbon dioxide sensor
> +
> +maintainers:
> +  - Akhilesh Patil <akhilesh.patil@linux.dev>
> +
> +description:
> +  aosong acd10 is NDIR CO2 sensor with measurement range of 400 to =
5000 ppm.
> +  It provides serial interface over UART communication with fixed =
baud rate of 1200.
> +
> +properties:
> +  compatible:
> +    const: aosong,acd10
> +
> +  vcc-supply: true
> +
> +required:
> +  - compatible
Shouldn't vcc-supply be required as well?
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    serial {
> +        co2-sensor {
> +            compatible =3D "aosong,acd10";
Should also specify the supply here in that case.
> +        };
> +    };
> +...
> --=20
> 2.47.3
>=20
Also, the MAINTAINERS entry for this file should be introduced with this =
commit,=20
not the driver commit, as per convention.
>=20
Best regards,
Sirat

