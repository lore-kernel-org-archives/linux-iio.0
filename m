Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784778;
	b=W7k9d0kgvnLqlUwEzXBL+CS4LviH4ZPpDCs1PLRkNva0RGoak4zNxWvWZukv8+gY+Uos
	 C90kGdx6zrhjYq15NTQLlndbuweGdPknSeV6UDggZpzG+yjucvobGS+5rqa9lElf5TPqY
	 0k+E/z7UZ6I4wde5zXfwUBnqEZ3fUiSYYF0W/+cd+uY411uCheHLJigiJgFL4LQkBmiRM
	 do9JNQVvO8TmE7rNW6575btlBmqoDB/9UF8qhW81g0978dPQtKiu1DVkvgdBSQ8NdMCt2
	 8bNs+TqEe2gDv72tT9lf/nNmNaCKEnsObPcJ0mMCZ732ExwM6A4bKEV2to0ldzepepw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784778;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=c/+E5lrn17ddOeWwJflRQmlZFnvt12rG9w5ngfYzCWE=;
	b=W4obxxkbH/PmhnIaaZ63VmbcaQ372CbYCIkA2/lf9XG1ocg8WrqOtUoqkHVHiZ0Pp+OA
	 6pzBBUMawLPIFltB2rxGYPi03GNJSGCk9E84239MwnriqCcdU9IYg8+0I6PFOelrO/MRu
	 OCWnk3Cxp8R9Un+dWvj5FYREPG2SZPIaZJeW9TykgxQ9hHiSFNbGhSMlQ9flqYnctryLE
	 3y4g9sWTjB4mKHDmU1wyvtOo3VrYaphM+7iOKcyIEXYhTiPgk0LkGNYqblYeo/EY+7db5
	 yrRGJdpX4W2trV2LSuzh4gbI9o7DfYfD6px0CrxdkbDkGPyNAVUW8SHzivfM95fyN3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F014Qx/n";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49575606A325
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 16:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F014Qx/n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EF421F000D9;
	Sun, 20 Dec 2026 16:39:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797784778;
	bh=c/+E5lrn17ddOeWwJflRQmlZFnvt12rG9w5ngfYzCWE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=F014Qx/n0bcf9sH1pPMfi3hPA6zfYkKvujXjAuhO72jNUAMSB90GKkbFqid2dU0F0
	 +VS7LgYZdal+282tV/YSr86uYMM13pic9aKDjiErnGirBJ1/t5dtYOqhYfGp1Mqk3O
	 Mz0YWf2G9bMkU+I57qSngWnQ2g6j6WTlFsO3LmOEN2UjrleCOhYIwWuz967lcO0Ja6
	 /l5eUm+2Xf9JlJ/3z98Uhl3QK+ewXHF64zcSVN0DvreYSnu6Z3BtU7HrpYyHhX23iq
	 q5POf8kvvDDv2vU5Y8N89d65rDHBfTVo3mHAsrrsPGyDKa9I5RPAE3P6KbrUT/4pb6
	 P0jg4JWG67Ttg==
Date: Sun, 20 Dec 2026 16:39:29 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Joshua Crofts <crofts@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>, Oscar Alejandro
 =?UTF-8?B?U8OhbmNoZXo=?= Lucero <aleszlucero@gmail.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v4 3/6] iio: potentiometer: max5481: Add direct header
 includes
Message-ID: <20261220163929.6e657c6c@jic23-hlaptop>
In-Reply-To: <babe8148-752a-4489-9e94-e2b7d62b3a01@kernel.org>
References: <20261218-b4-max5481-cleanups-v4-0-ec082fa009c0@gmail.com>
	<20261218-b4-max5481-cleanups-v4-3-ec082fa009c0@gmail.com>
	<ayXDqAgMQ6ZkTNr7@ashevche-desk.local>
	<86a374e7-3229-40fd-9bd4-0002e68e5fef@kernel.org>
	<ayZS-gkYOUmDTrdw@ashevche-desk.local>
	<babe8148-752a-4489-9e94-e2b7d62b3a01@kernel.org>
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

On Sat, 19 Dec 2026 10:55:06 +0100
Joshua Crofts <crofts@kernel.org> wrote:

> On 19/12/2026 10:48, Andy Shevchenko wrote:
> > On Sat, Dec 19, 2026 at 09:26:28AM +0100, Joshua Crofts wrote: =20
> >> On 19/12/2026 00:37, Andy Shevchenko wrote: =20
> >> > On Fri, Dec 18, 2026 at 08:57:53AM +0000, Oscar Alejandro S=C3=A1nch=
ez Lucero wrote: =20
> >=20
> > ...
> >  =20
> >> >> +#include <linux/array_size.h>
> >> >> +#include <linux/bits.h>
> >> >>  #include <linux/cleanup.h> =20
> >> >  =20
> >> >> +#include <linux/device-id/of.h>
> >> >> +#include <linux/device-id/spi.h> =20
> >> >=20
> >> > No, these two should come with bus header (spi/spi.h in this case). =
=20
> >> Eh, it's a matter of choice really. Uwe recommends both ways. =20
> >=20
> > Hmm... OK, but then it will be really inconsistent all over the kernel.
> > At least we should agree on what we require in IIO subsystem for all
> > drivers. =20
> For IIO it should be the bus header (at least IMO, I've been digging arou=
nd
> IWYU stuff for some time). Nevertheless I just wanted to say that if some=
one
> wants *true* IWYU then this is acceptable as well.
>=20
For IIO we have been doing the fuzzy IWYU version and generally going with =
Uwe's
earlier (I think) comments on not needing these includes.

Tweaked whilst applying to drop them.


