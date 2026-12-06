Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590106;
	b=K0wWLKeVFfOafu4jPYq70bvKnx+cjYsXGaaDEi7FtTVwW7a67z4N5LGLJXF2QJWu+/G7
	 qQFbr91uNo87WWXgUVRx33nSNPTiD0sFzX6FXGVVPMU8MGuXU3k/izko/ctqzx5N7VxmI
	 2swE1uSM/0Wcb0+MPhSLaEYGqI0qU7rqizgHJyDPZzkjW+34pRYBvr+xVgf6dCTxI3uGf
	 knZKMfN+uuad6La35oDbfsaAi5k00n2MtWgRYoXeEDVmmY//J4LHHzypnM/SxgixgeQi6
	 4Xxepf/lL+u+aO69bSNsTGaSAZwxXPehVv45lNYNUzZM3klU3xEq/ky0OLSkbbu2JUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590106;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=JitUCn1vI5LXa9JQl9NPHbJ725Pr7/PQA/kC5Wp7lyA=;
	b=MfHxZDUElEhKa2nGe7RoMUEGoQ5OXOrpeJhlubABrgF6x3dpZBXBtUNdNHp2i5q7T5Q/
	 Yi9g0pmDC+zyD0FFxNJ0TyOdIKACTYkPt0MXs/oAzayrilgVhiEFhuF1UUP79fbRNyPf8
	 eiIpBE5GuQ4AFoQDQh0nxAghQuc42x8RfSsstYeo+NO2sYdKRgfl3fyCHmsAtc/jdZ4WD
	 qoMjX628PsW+YVKH3yHa4qK84MDgqaeldv5ehfAE6bT+vUFdv0Cz8KES8bZ9rWfFayZZm
	 mg0Tds2OC7AiqzI3uwxjJ6UGJ6OlxNCbaaA6dfScV9mdD4/duBJ2Ftbw3brtSIZT78A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="OW3/69io";
	arc=none smtp.remote-ip=95.215.58.170
Received: from mta1.migadu.com (out-170.mta1.migadu.com [95.215.58.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03F34606A31F
	for <linux-iio@vger.kernel.org>; Sun,  6 Dec 2026 20:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03F34606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OW3/69io
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=JitUCn1vI5LXa9JQl9NPHbJ725Pr7/PQA/kC5Wp7lyA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796590097; v=1; x=1797194897;
 b=OW3/69ioer0kl0HMfSAQk126FiLKNEw3ihs1zazKDqrrAvHfr/4VdCoPo/i81b5+fZ2SR0SV
 RnBX1WjurHDU++wrzlujtpSnKaLVbsjTAhofJgZ0rWSMrBJvNLMRbMZQwAy1QNQxquWPP7O+Ae7
 06JXfk+dC6aD1+cMNjFqsiVw=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 5e2e92a5c09ec870;
	Sun, 06 Dec 2026 20:48:17 +0000
X-Mizu-Trace-ID: 5e2e92a5c09ec870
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
Subject: Re: [PATCH] iio: adc: ad7768-1: check the filter index in
 ad7768_get_filter_type_attr()
From: Siratul Islam <siratul.islam@linux.dev>
In-Reply-To: <20261206012842.168165-1-kadusicadi1@gmail.com>
Date: Mon, 7 Dec 2026 02:48:02 +0600
Cc: jic23@kernel.org,
 =?utf-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Michael Hennerich <Michael.Hennerich@analog.com>,
 David Lechner <dlechner@baylibre.com>,
 Andy Shevchenko <andy@kernel.org>,
 linux@analog.com,
 linux-iio@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <708F257B-67C1-48B6-824A-A8F3684D2309@linux.dev>
References: <20261206012842.168165-1-kadusicadi1@gmail.com>
To: =?utf-8?B?QWRpIEthZHXFoWnEhw==?= <kadusicadi1@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 6, 2026, at 7:28=E2=80=AFAM, Adi Kadu=C5=A1i=C4=87 =
<kadusicadi1@gmail.com> wrote:
>=20
> ad7768_get_filter_type_attr() takes the 60 Hz rejection bit and the =
filter
> type bits of the digital filter register together and uses them as an
> index into ad7768_filter_regval_to_type[] without a check. These are =
bits
> 7 to 4, so the index can be 0 to 15, but the table has only 12 =
entries,
> and the values 12 to 15 read past the end of the table. The driver =
itself
> writes only valid values, so this only happens if the chip or the bus
> returns a bad value.
>=20
> Check the index against the size of the table and return -ERANGE.
>=20
> Signed-off-by: Adi Kadu=C5=A1i=C4=87 <kadusicadi1@gmail.com>
> ---
> ...
> {
> struct ad7768_state *st =3D iio_priv(dev);
> int ret;
> - unsigned int mode, mask;
> + unsigned int mode, mask, idx;
Move this line above "int ret;"
>=20
> ret =3D regmap_read(st->regmap, AD7768_REG_DIGITAL_FILTER, &mode);
> if (ret)
> return ret;
>=20
> mask =3D AD7768_DIG_FIL_EN_60HZ_REJ | AD7768_DIG_FIL_FIL_MSK;
> + idx =3D FIELD_GET(mask, mode);
> + if (idx >=3D ARRAY_SIZE(ad7768_filter_regval_to_type))
> + return -ERANGE;
I'm not sure if it's possible to reach this, unless we somehow read some =
garbage.=20
But a check for array out of bounds doesn't hurt.
> +
> /* =46rom the register value, get the corresponding filter type */
> - return ad7768_filter_regval_to_type[FIELD_GET(mask, mode)];
> + return ad7768_filter_regval_to_type[idx];
> }
...
Feel free to add my tag if you send a v2.

Reviewed-by: Siratul Islam <siratul.islam@linux.dev>
>=20

