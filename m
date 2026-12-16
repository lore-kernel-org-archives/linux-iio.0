Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439281;
	b=GNoXxleWH706ucTSqFYXeuxqk/Gza2/nczPOSkQ5eDRPyjNtAr0N3RZaePjdQAggqbpT
	 00s1HHbTtkaIcmQu2IoNqc6IX8h9tfo72r0K52+aK/7thIjLplGh81tSikQ4+OXdQHAgQ
	 Sj9kuMKdUR+2WX5RabgnNTeUVFiaBLhGjxfwEsTBRKQ0nnd+2k4hW0JNvZDgrEtAVqXzL
	 nY7O4AE3sPg8uDFMQiNy2+IkpDISGt88hfY/g1UCU53Fk/bSza1+P/KxYg7s99xVtopvt
	 va4zrEzrBFJ8tjsXl2oG2luko4r3J3hd6C1MvwB6Z4F19OWEsYjwjEVlp4O9AH3hqwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439281;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Date:Content-Type:
	 Content-Transfer-Encoding:From:Message-ID:TLS-Required:Subject:To:Cc:
	 In-Reply-To:References;
	bh=UVR97sU0l/GWrQf2+Yguk7KkLwxc4ivI/ZH6nzAvVSE=;
	b=R+tca+/iFG5pCb/fCV/TLaErz+HnqK8IayNPO2N+2kiUQCuEVDtekEZLd6au8GDzyYwd
	 Tl7frStP6DNWqqLnKuHqZyDykOAAzsi0NzKybVkI2v3wTa1hGBbzTzpjRa2L20U9FH584
	 sQjgVktNv6kGJYTask2m9ccC9Eo5Ir+h8/8BYdOzpo5T/6SWCKReatVhDBvWsa1ag9aDo
	 t1MRRlf+LBfwghb+lltk4ExbbuserhLj8Gb9qX1MJnsz8/PPOb3yKpprL3fqFRxCAiEVk
	 N1gLRXg4r2nhrUXewphdhwRlzkAoyh61i72yaqKlpMR35PqzMfOwbDwnrLEQW87cCuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XGjkq8VH;
	arc=none smtp.remote-ip=91.218.175.8
Received: from mta0.migadu.com (out-8.mta0.migadu.com [91.218.175.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9CAB606A31D
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 16:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9CAB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XGjkq8VH
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=UVR97sU0l/GWrQf2+Yguk7KkLwxc4ivI/ZH6nzAvVSE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797439276; v=1; x=1798044076;
 b=XGjkq8VHOW9Coyt86GtclHEkwCdZ3E+goBjumGZAy1RFjiQYOPztcpwgFl0yGCmgz9K6E4Pj
 7HZIDeXkYxS9KqDmMxqapwYZOmENaiguxqkQUVyPrdzmoVIfuo8o+G5JT273/xZNz4sAnBDrYhq
 MJyHHgki3aUO3ApU5sb+D254=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1dfe680d59430030;
	Wed, 16 Dec 2026 16:41:16 +0000
X-Mizu-Trace-ID: 1dfe680d59430030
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
Date: Wed, 16 Dec 2026 16:41:11 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: "Siratul Islam" <siratul.islam@linux.dev>
Message-ID: <99e329561fadcb965fa99b200a592ff54d3ef279@linux.dev>
TLS-Required: No
Subject: Re: [PATCH RFC 1/4] iio: core: add mount matrix helpers
To: "Andy Shevchenko" <andriy.shevchenko@intel.com>
Cc: "Jonathan Cameron" <jic23@kernel.org>, "David Lechner"
 <dlechner@baylibre.com>, "=?utf-8?B?TnVubyBTw6E=?=" <nuno.sa@analog.com>,
 "Andy Shevchenko" <andy@kernel.org>, linux-iio@vger.kernel.org
In-Reply-To: <ayHoe5XV6sFd3xJq@ashevche-desk.local>
References: <20261216-rfc-iio-core-mount-matrix-v1-0-6401b319bd8e@linux.dev>
 <20261216-rfc-iio-core-mount-matrix-v1-1-6401b319bd8e@linux.dev>
 <ayHoe5XV6sFd3xJq@ashevche-desk.local>

December 16, 2026 at 7:25 AM, "Andy Shevchenko" <andriy.shevchenko@intel.=
com> wrote:


>=20
...
>=20
> >=20
>=20> +EXPORT_SYMBOL_GPL(iio_register_mount_matrix_from_fw);
> >=20
>=20Is it namespaced? Perhaps it should, if not.
It's not. The other mount matrix helper functions around it are not names=
paced either.=20
Should=20it(or them) be namespaced?
>=20
>=20--=20
>=20With Best Regards,
> Andy Shevchenko
>

--
Best regards,
Sirat
