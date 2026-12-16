Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.234
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437871;
	b=rbwtp78nFY6p7D8MUhUgWT7gm9TE77kCDBEU8dAWXEzwom/3CgAv9jfwxtmtuMdzFU0V
	 dl847H6sB9k4QVUdwGgHCrbeSUzJUYSWyZdaTzBHwQ/1+nI/CVPlVULsnj+VDaJoQs0zf
	 IVc0iLNeSMdf0Sp3n+NIiA+f4jU8jrjb4CjGRW7+zm1BbFkongCOJdoek7pMQw0i5V1wS
	 UxIE+bhx6yPWqiYuE2nKE2bzIwq+k8piK0Q92YaEdwdsP8ezj7PgUsylLu2bAxtg6nVn2
	 h8uJMyAh4YnlsHENWHUxHm5XXQw+M0lVSWcNajAqkibISyURpsyg45uHpq+LWqS3J0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437871;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Date:Content-Type:
	 Content-Transfer-Encoding:From:Message-ID:TLS-Required:Subject:To:Cc:
	 In-Reply-To:References;
	bh=E998i+k/i/NikcLhSW6V0vvJls4sN2JIXSee3X7WSss=;
	b=eHryObUTt3iQo0ENEXjgqL70t3qEGIMmmfpG64wfXvBZfN5MqS4CQtaFt6VTdN5Y+zV+
	 scd+pno1BqmNL3QUUPwRJdDjS0haUuxL64Z10nBJOXEw+yYZfi+IRgsH/494NuowGPg3X
	 QLnVIC6TH1icHcf9K9lP7DfZrxBtbgF7CRE2NzVn1dWRw4QxLvBsq/+ZGdTFbHtDPyXtY
	 2EXYYLTiK8RRLcY3+J41xuTvedkaEin7rAHuqrWh6b7FvUI2qz1z1IxZ3NaUUw/uvoO4M
	 /QvD5rslLQVJXRmBQkoWM5GCCbdcwk48kI0g2P3mfqGEbHhmuGVuBjoCC9g5Voo73cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vlfvkzl6;
	arc=none smtp.remote-ip=95.215.58.234
Received: from mta1.migadu.com (out-234.mta1.migadu.com [95.215.58.234])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD613606A31D
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 16:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD613606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vlfvkzl6
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=VN7SoFRB6s88sTSG2lpLe3c+Zv1emjcKTuw7nzgIZjw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797437868; v=1; x=1798042668;
 b=vlfvkzl6fd5ZWkX06rmAaiYh+n+sMuO5WcY+26AIylDkad97+hQOwghOhhBBCPo/65FQ21Ls
 4FzkAV2jJaAY31/cqXhXrJ1XsDjjzgj2pVFSrzY+gAD5eyVthvclXSN7vbuqT7lKDAMQ1c3BuTQ
 J4YG1TbXrD7wEAzZxXEGIKzs=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e17d5aabce411217;
	Wed, 16 Dec 2026 16:17:48 +0000
X-Mizu-Trace-ID: e17d5aabce411217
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
Date: Wed, 16 Dec 2026 16:17:42 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: "Siratul Islam" <siratul.islam@linux.dev>
Message-ID: <7b83a19a0b5d403c413df47e2f1b2e2398e9650c@linux.dev>
TLS-Required: No
Subject: Re: [PATCH RFC 0/4] iio: add mount matrix helpers to core
To: "He Xin" <hexin@hexin.host>, "Andy Shevchenko"
 <andriy.shevchenko@intel.com>
Cc: "Jonathan Cameron" <jic23@kernel.org>, "David Lechner"
 <dlechner@baylibre.com>, "=?utf-8?B?TnVubyBTw6E=?=" <nuno.sa@analog.com>,
 "Andy Shevchenko" <andy@kernel.org>, linux-iio@vger.kernel.org
In-Reply-To: <921f1dee-0575-431b-abb3-72ba271870c5@hexin.host>
References: <20261216-rfc-iio-core-mount-matrix-v1-0-6401b319bd8e@linux.dev>
 <ayHptuaj_4fey7r-@ashevche-desk.local>
 <921f1dee-0575-431b-abb3-72ba271870c5@hexin.host>

December 16, 2026 at 5:19 PM, "He Xin" <hexin@hexin.host> wrote:


>=20
>=20Hi Andy, Siratul,
>=20
>=20>=20
>=20> Yes, this is almost good. We need to think how to get rid of that
> >  ext_info (or minimise it to some boolean flag) to get better approac=
h.
> >=20
>=20In a separate QEMU prototype I tried a channel flag and had the core
> create just the sysfs attribute. On a synthetic device the name, mode
> and contents of in_accel_mount_matrix were unchanged, but
> iio_read_channel_ext_info(chan, "mount_matrix", buf) returned
> -EINVAL instead of 28 bytes.
We want to move "mount_matrix" out of ext_info so I think this is expecte=
d.
Do we need to preserve this very specific behavior of calling this functi=
on with=20
these=20exact arguments ("mount_matrix")?. iio_read_channel_ext_info
still behaves the same. We are not breaking userspace,=20
as=20far as I can tell (or are we?)
>=20
>=20iio-mux and iio-rescale copy the source channel's ext_info array.
> If we use a flag, could the core populate an ext_info entry at
> registration and preserve the driver's sharing mode? In my prototype,
> keeping IIO_MOUNT_MATRIX() with a common getter preserved both sysfs
> and consumer reads for all four sharing modes.
We can keep some predefined ext_info tables in the core and fill ext_info=
 entry at
registration. But many drivers define iio_chan_spec arrays as const so I'=
m not sure how we can=20
modify=20it inside the core. I'm also not yet sure if the added complexit=
y for this would be worth it.
I'd need some opinion on this. Otherwise the flag approach sound the simp=
lest to me.
Something like

.has_mount_matrix =3D 1, .mount_matrix_shared_by =3D IIO_SHARED_BY_*

>=20
>=20One case for a separate firmware reader [1] is st_lsm6dsx. It reads
> one matrix per chip before registering several IIO devices. Would it
> make sense to factor the lookup out of the registration helper so
> that driver can keep a single firmware read and its shared storage?
Nice find! It depends on how many drivers use this and if it's really wor=
th the additional=20
complexity.=20I'm not sure we really need to cover every possible case.=
=20
We=20are adding helpers to minimize duplications that most drivers end up=
 with.
A few drivers with complex requirements can still use the old way. But I =
think=20
we=20need more opinions on this.
>=20
>=20[1] https://lore.kernel.org/r/axfCttxe1PJyTLWr@ashevche-desk.local/
>=20
>=20Thanks,
> He Xin
>
