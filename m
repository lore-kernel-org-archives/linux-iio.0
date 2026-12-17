Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510598;
	b=RVODLty62Q4VLZX/h08nV50IY4ohxTgqmBaPOrSMYZ6trm2kfJUhnGnvELJUVEl8mp0g
	 5fHjzRh1gL1iStP4lgRdDhnIb2IXPJwZ2P/hkAzM9Qi+Dpeh44cfcpSd9JKYm9F4pMVy+
	 Nb/+cdhLt6Sn+FbtACfYD3TwdqgvLsiJLCg7bnnepfo4Ci5EiqyLhXVnptduW7ncSh7Gw
	 My7h/damK9WcX0VYRc+2f7rkipmG8O7zobjVqQx1i+sDrOC/l2aW+A74lucknKO0N7nuX
	 k2W9ZMIP6JWvTSE836+dJT2fR4PkFhVEUROZ9Z81vI8ADt32XXKKoQLvNTFcUzGmRVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510598;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Date:Content-Type:
	 Content-Transfer-Encoding:From:Message-ID:TLS-Required:Subject:To:Cc:
	 In-Reply-To:References;
	bh=pcY0ByqKDhSACDdudiCeFQBB9bQIGaQmqw0UzV1V634=;
	b=5UzyrU8T8KIck2dQsFtw3DUaBrpBpn9cxZwkrOXOgG0CM3+3y+h/dIDvoiut530Qvg4i
	 XG8etpeVQUsBzTCsQT7E9iLb0pKrf4Jr9tMtU0YM0kzt/mLRPF2BRH8rncgh8dpy7gs4F
	 8YIVo6ADLe3V3SN1CgtlHUnfFF3ibRw1WAxTKtED8ZQ0k0rtCe7TsSxKdw97WiZWDKufb
	 /v3V94lFeL65b6kLvCVsu8m+tJ//huKxWuNbMqQoTc36E9MUmDhuAX7zMbbYlj5mNaJEC
	 BLQsYQamPugT/tulzh/cxF7YHIury+IBetQVZGNS9hFr1aXx9JHVFuE85MhcITbKmww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L6K1QYuv;
	arc=none smtp.remote-ip=95.215.58.91
Received: from mta1.migadu.com (out-91.mta1.migadu.com [95.215.58.91])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE37606A332
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 12:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CE37606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L6K1QYuv
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pcY0ByqKDhSACDdudiCeFQBB9bQIGaQmqw0UzV1V634=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797510595; v=1; x=1798115395;
 b=L6K1QYuvBDSzZgTy4vlWRxe+vG6VqFCxJbzLjx7rHVWsf2T0NZJjhodcppqSk93cYJcCrFc+
 1bpWi0iNZF6pC8vtf+N7EwdNNdxLoMFAP5hnwX9iCAHMf/D+Mpctgm4DSkXGceqzT+qFeBROxOW
 96PGzkRa1QLcz+GmuQSivS9I=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4bfa8a5579490f3a;
	Thu, 17 Dec 2026 12:29:55 +0000
X-Mizu-Trace-ID: 4bfa8a5579490f3a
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
Date: Thu, 17 Dec 2026 12:29:51 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: "Siratul Islam" <siratul.islam@linux.dev>
Message-ID: <a346e990da2c322eb58f111636d02882e6ba5c39@linux.dev>
TLS-Required: No
Subject: Re: [PATCH RFC 0/4] iio: add mount matrix helpers to core
To: "He Xin" <hexin@hexin.host>, "Andy Shevchenko"
 <andriy.shevchenko@intel.com>
Cc: "Jonathan Cameron" <jic23@kernel.org>, "David Lechner"
 <dlechner@baylibre.com>, "=?utf-8?B?TnVubyBTw6E=?=" <nuno.sa@analog.com>,
 "Andy Shevchenko" <andy@kernel.org>, linux-iio@vger.kernel.org
In-Reply-To: <53055bc9-03e0-46f1-ade6-f26ab6f98fce@hexin.host>
References: <20261216-rfc-iio-core-mount-matrix-v1-0-6401b319bd8e@linux.dev>
 <ayHptuaj_4fey7r-@ashevche-desk.local>
 <921f1dee-0575-431b-abb3-72ba271870c5@hexin.host>
 <7b83a19a0b5d403c413df47e2f1b2e2398e9650c@linux.dev>
 <53055bc9-03e0-46f1-ade6-f26ab6f98fce@hexin.host>

December 17, 2026 at 9:01 AM, "He Xin" <hexin@hexin.host> wrote:


>=20
...
>=20>=20
>=20> I'm not sure we really need to cover every possible case.
> >=20
>=20Agreed. After your series, kxcjk-1013, mxc4005, bmi323 and st_lsm6dsx
> still try ROTM before the property. A separate reader would let them
> share just the lookup. In particular, st_lsm6dsx could keep reading
> one matrix per chip and sharing it across its IIO devices.
>=20
mxc4005,=20bmi323 allocate 1 iio_dev. So they can just adopt the new help=
er as is.=20
As=20for the split, we can do that but our goal is to remove the driver s=
pecific orientation variable,
and the *_get_mount_matrix functions. The issue is with drivers that allo=
cate multiple indio_devs
instead of exposing types through channels. Even for them the most we can=
 achieve=20
with=20this reader split is avoiding manual ROTM before the property look=
up. We still keep the orientation and the=20
*_get_mount_matrix=20function. So a new API to save 1-2 line only, I'm no=
t sure about that. But we haven't heard from Jonathan yet.
Let's see if he has something to add.
> Thanks,
> He Xin
>

--
Best regards,
Sirat
