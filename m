Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614655;
	b=QiqEKB0dTv+u1XoF+2oCJKY7Fqta0BhlbmKo8ZUiXBhUUeN9IuMfN3SHnQQ5KcV6+Kyq
	 YLbIITy5jBRCrwPhBc362vnXebIsXNA06U7UwleozU24SKz1LLRa2+oSlB2W23Mx8nkCO
	 htg3Tu7NwaEYkEeRNSV0I2OXcixXoY5HQxhPxRL13i2lMrqUBDJC6/QMB0W0QAZesNRz6
	 o1Rmto+03WU6QAlJ9mYkLqcgBt2o9Hp4a8dsm2vkQeu6Ykwkv6HHCFN5CTUfMHVWhtjGa
	 NHA1H+rmbRh5uyhsQX1Phas14P8CK9SxJX8U5xCbzIXtiaN2zDQxWkDsgC6CtULRWAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614655;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Date:Content-Type:
	 Content-Transfer-Encoding:From:Message-ID:TLS-Required:Subject:To:Cc:
	 In-Reply-To:References;
	bh=/1vThSOx4XLVrcC/4wu8y2K0OZKAC5918Fc2SLC/Lf4=;
	b=FSrGLVh09Cz8tyejv2Smw+bscU4yuCiKqdaVT24T4Wth79Zpt6nD1znm3+VUHy7NVcAt
	 FgzV578B+5ra7ihi8hahQLmmmeVbg13CHaXGtVN5wP8HeDOZEgNM4Qt+bdW1FP/J/SB0l
	 0tjYT8Gi/ul+sEIAskhh8hBrZRMFtXLocIVefR6tnxMcLnQZtGKNR9Olz9p27VqgqXwXV
	 5eOqQjEvmuscX6idRpwdUP6EobQlkdXsYKa57PZ4eGXLh9HpI894EVpPVFP4KpS9vDni8
	 RGqIhPuDv8stBBZmehPIzZYa4w6dt25Xbd+qXQVsRSmCmXbrsl2Cf+3T7WzlEQsbRLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cyVYewom;
	arc=none smtp.remote-ip=91.218.175.73
Received: from mta0.migadu.com (out-73.mta0.migadu.com [91.218.175.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A72606A324
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 03:37:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24A72606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cyVYewom
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=jyrOPPFKqgdisOESOzBX5+EAJzh/6abyITbkjzlexOQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796614652; v=1; x=1797219452;
 b=cyVYewom2zT/pVxhyMOHz18403CLvWdTS2H79Xka+w1UkwuEKNBuU04o/IeYiYU/zFHiHdFH
 uBDLMN2SVyp+94yXxfcA7fU6Xqv+bgfT5Dvbtyh/OXe9+bQ2PGNCuYiqeTFY9Hji0b8ZK0n5ekr
 FW0bzH/k8lGmeGXtcp7LnmNE=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9e84dbd0b18d7a20;
	Mon, 07 Dec 2026 03:37:31 +0000
X-Mizu-Trace-ID: 9e84dbd0b18d7a20
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 07 Dec 2026 03:37:31 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: "Siratul Islam" <siratul.islam@linux.dev>
Message-ID: <c47783d1a90f3a762b1a1cdb0b0a5c471096c326@linux.dev>
TLS-Required: No
Subject: Re: [PATCH 2/2] iio: proximity: Add driver for ST STHS34PF80
To: "Jonathan Cameron" <jic23@kernel.org>
Cc: "Donggeun Yoo" <donggeunyoo.kernel@gmail.com>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "David Lechner" <dlechner@baylibre.com>,
 "=?utf-8?B?TnVub1PDoQ==?=" <nuno.sa@analog.com>, "Andy Shevchenko"
 <andy@kernel.org>, linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261206221257.566c5d33@jic23-hlaptop>
References: <20261203005055.26666-1-donggeunyoo.kernel@gmail.com>
 <20261203005055.26666-3-donggeunyoo.kernel@gmail.com>
 <3D4803A8-74A3-400C-BD19-5F8EC604CDE8@linux.dev>
 <20261206221257.566c5d33@jic23-hlaptop>

December 7, 2026 at 4:12 AM, "Jonathan Cameron" <jic23@kernel.org> wrote:


>=20
>=20On Mon, 7 Dec 2026 02:01:16 +0600
> Siratul Islam <siratul.islam@linux.dev> wrote:
>=20
>=20>=20
>=20> On Dec 3, 2026, at 6:50 AM, Donggeun Yoo <donggeunyoo.kernel@gmail.=
com> wrote:
> >=20=20
...
>=20>  Assisted-by: LLM
> >  Signed-off-by: Donggeun Yoo <donggeunyoo.kernel@gmail.com>
> >  ---=20
>=20>  ...
> >  +
> >  + ret =3D regmap_read(regmap, STHS34PF80_REG_WHO_AM_I, &whoami);
> >  + if (ret)
> >  + return dev_err_probe(dev, ret, "Failed to read WHO_AM_I\n");
> >  +
> >  + if (whoami !=3D STHS34PF80_WHO_AM_I_VAL)
> >  + dev_info(dev, "Unknown WHO_AM_I: 0x%02x\n", whoami);=20
>=20>  How about say here something more conventional like unknown "devic=
e id"=20
>=20>  instead of naming the register? Users would have to look into data=
sheets=20
>=20>  to know what's "WHO_AM_I".
> >  This is also, I think, serious enough to at least deserve a "dev_war=
n" instead of "dev_info"#
> >=20
>=20Nope. dev_info() is the most this should print. If we are hitting thi=
s we
> mostly assume that is down to a new part that is fully compatible (up
> to the WHO_AM_I) and hence using a fallback compatible in DT.
>=20
>=20The print is just there in case that isn't the case.
Ah that makes sense. Thanks for pointing it out!
>=20
>=20Thanks,
>=20
>=20Jonathan
>=20
>=20>=20
>=20> +=20
>=20>  ...
> >  +
> >  +MODULE_AUTHOR("Donggeun Yoo <donggeunyoo.kernel@gmail.com>");
> >  +MODULE_DESCRIPTION("STMicroelectronics STHS34PF80 presence and moti=
on sensor driver");
> >  +MODULE_LICENSE("GPL");
> >  --=20
> >  2.53.0
> >=20=20
>=20>=20=20
>=20>  Best regards,
> >  Sirat
> >
>
Best regards,
Sirat
