Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454853;
	b=3gzsNpjD/7aJapzDfxQBWQA5BxpjC1hRYpitg+erJ9RAoWkSIC70/DqwefZA93pgMw7x
	 lC78fcxS+qLZ9nSsimqhsfy5r9vISC2FUWzyCuOzvtdVh4fsd0b8+6i8qP3OZCduviGwq
	 A6cIJQcR32MeVHkNXKxJ+sjIa1h8Qm34d8J/vm74p0gwvHZ23cZffWCkcdrB0AxcVU4tD
	 yaHFJV8SulAwHgkdOIt19NpvylECk5WTvDsbpBHwcyOxzSv0HLRXG96pVBxq/C1NWxUos
	 OPhTyaQmw5xJKAtdE+/Q1mJYNFwJicAMmbj3xdYC4YbZOIey8CCpnxqk+HFwfGXAuog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454853;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Date:Content-Type:
	 Content-Transfer-Encoding:From:Message-ID:TLS-Required:Subject:To:Cc:
	 In-Reply-To:References;
	bh=JQy11+Fygj7HiPbTVwJxzjJXtWSiCV6wGNQmRO6fh14=;
	b=WGExeckeRc/hPA1A4A9chPfQnrW1M+nYvyuCIgAp2obXQu9f5ka+2rUOAUOeNcdsGgH4
	 wpzuUrcgvFDLcKSt2eE+dMABFkv2N7Ie78s122a6oTXaRLK5tHsuafy4Z21nFxvZN+LKl
	 4uB81GGAD44/f+R0v+EvHyXFnLHJuB4JIf/KheB2a98KSB63wAsRt8DzchcmbR5elZgHE
	 9oWME1kpzpKma/HYyhIJ+0JS6UJ8bvkZYNLDj86GGsVmxzrt/2xscFBe42LyE5RW1ttAz
	 7AWEXo0OmwXhBA+R7UY9tZvlRzgETCp9N93Rm9I9Fb9892yQZYqsfZGKHaM7SI4dIuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kkGwL098;
	arc=none smtp.remote-ip=95.215.58.84
Received: from mta1.migadu.com (out-84.mta1.migadu.com [95.215.58.84])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE50606A699
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 21:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBE50606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kkGwL098
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0k0X4iyovxD9m3jnhVbPpJ269KxGMt7wFuoIkozsV7o=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797454850; v=1; x=1798059650;
 b=kkGwL098W9KV3tZk7ZLaqhtdt4hZh/sjlVBNTvTIhVOnd+RyE+hpXYTE8nt1vFTbgrwBt28u
 GhYg3l7WvoS9G9gcvgMN1Jp8jtS+mO+eNI3TNJnbc5xCK1HOgX8ev4kCYbZ3wz2sQJd8999WhsQ
 vZ8/ns/dMTG3lLwA7wt25VjE=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1c201b5ac1b777d9;
	Wed, 16 Dec 2026 21:00:40 +0000
X-Mizu-Trace-ID: 1c201b5ac1b777d9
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
Date: Wed, 16 Dec 2026 21:00:40 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: "Siratul Islam" <siratul.islam@linux.dev>
Message-ID: <fcdd97cb346ddea9a6b51652251b9ece8dd2b735@linux.dev>
TLS-Required: No
Subject: Re: [PATCH RFC 1/4] iio: core: add mount matrix helpers
To: "Andy Shevchenko" <andriy.shevchenko@intel.com>
Cc: "Jonathan Cameron" <jic23@kernel.org>, "David Lechner"
 <dlechner@baylibre.com>, "=?utf-8?B?TnVubyBTw6E=?=" <nuno.sa@analog.com>,
 "Andy Shevchenko" <andy@kernel.org>, linux-iio@vger.kernel.org
In-Reply-To: <ayLW0xAOm4nqRHwI@ashevche-desk.local>
References: <20261216-rfc-iio-core-mount-matrix-v1-0-6401b319bd8e@linux.dev>
 <20261216-rfc-iio-core-mount-matrix-v1-1-6401b319bd8e@linux.dev>
 <ayHoe5XV6sFd3xJq@ashevche-desk.local>
 <99e329561fadcb965fa99b200a592ff54d3ef279@linux.dev>
 <ayLW0xAOm4nqRHwI@ashevche-desk.local>

December 17, 2026 at 12:22 AM, "Andy Shevchenko" <andriy.shevchenko@intel=
.com> wrote:


>=20
>=20On Wed, Dec 16, 2026 at 04:41:11PM +0000, Siratul Islam wrote:
>=20
>=20>=20
>=20> December 16, 2026 at 7:25 AM, "Andy Shevchenko" <andriy.shevchenko@=
intel.com> wrote:
> >=20
>=20...
>=20
>=20>=20
>=20> > +EXPORT_SYMBOL_GPL(iio_register_mount_matrix_from_fw);
> >  >=20
>=20>  Is it namespaced? Perhaps it should, if not.
> >  It's not. The other mount matrix helper functions around it are not
> >  namespaced either. Should it(or them) be namespaced?
> >=20
>=20Yes, please. We are slowly moving towards namespaced exports as many =
APIs in
> IIO already follow.
I'm a litte unsure about what namespace to use here. industrialio-backend=
 uses "IIO_BACKEND",
industrialio-gts-helper uses "IIO_GTS_HELPER", similarly "IIO_DMA_BUFFER"=
, "IIO_DMAENGINE_BUFFER"=20
etc=20as their filename suggests. But industrialio-core has no namespace =
export currently so not sure
which one to use. There's a "IIO_DRIVER" export from the industrialio-adc=
 file. But this file sits with
adc drivers. So maybe "EXPORT_SYMBOL_NS_GPL(..., "IIO_MOUNT_MATRIX")"? (O=
ptionally, move all the mount matrix=20
logic=20to a new file industrialio-mount-matrix.c?)
>=20
>=20--=20
>=20With Best Regards,
> Andy Shevchenko
>
