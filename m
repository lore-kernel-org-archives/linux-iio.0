Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797186371;
	b=a6GfjlvbZw5K0TKWv8RhvWuqordm37bnGpMyLcM+N2SPoC02Ufd4YDHYtSvM8VknQ8jR
	 kVkts9YiR8dFeJCFv5jupJDaeh1hFlhBNuUjiaF+uLq4Dla1+tdTmgU/PNDGgI+hNy85l
	 fq/gle4KTLkDLdwi5/6uerLXtFB4VWDcrwIX7UdbpflKVjlB2CXHt5HxJhpOha2BAvD4N
	 A9Ljfl0o7FK0NVZgkTNER3hMIx+Ru7ymiO1OtEXem3Z+rFtD0zTPo4AzvxfUWe1m8RC/L
	 tKSVZuu7XNNriTMJonWe+S1WnrpFRqj7x0xoaMKGLIEgkwXHw9gjGCSAa2dZbyczVhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797186371;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Sssi8fZvCAstPhev34SQ6oyrBfMP38G8SoHOVwsWC7M=;
	b=2PowwmyhRK80ciVFpGQJRQTl0DnbjyAYXqq1Gu388AnwIRJ5L9p0N95vo9KIyuvlBbNt
	 6FKxn+Y3FjasP4tIsbDBxJgnXT5LgPkVDszS9JMXllVfX+oMfiuVphEXhARUQ6awpAbrp
	 urhDFso+v2+ZcTmYNFeTuyFwruZVUeWvBKICk3M2AmZCwerdqkQEs4twy8H9DMmctAVUB
	 iCmbANym8OAnLKQHY5dTMuUUSlVFUX4lc5wN47LNkz3NoYi2RNsfynioEhmLq7Uo9+wlo
	 vSwxKJY+x12utrDgmujGg1k9GjZgizVpUngm2CFV4TxWARH/iEglYXQTDMrF1En5NIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdTIe+wQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96793606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 18:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdTIe+wQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 756871F00936;
	Sun, 13 Dec 2026 18:26:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797186371;
	bh=Sssi8fZvCAstPhev34SQ6oyrBfMP38G8SoHOVwsWC7M=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=hdTIe+wQjxRYH3uAkBz2bnY4uuu8Cj7rbIPr5e+GNe2UihNMbE0/4xawwc/hUBMy5
	 wh9IuDK5pu72AJd7ea+D7MA0zAtx+imhQ8OQglttsT6BY8XPrp6Pwmh6aEF35wqz89
	 +6z9yat3Cvpeu6ojlJXdbKO8NeWNPPNC807SbCAM2QiBUN6NUEsRisYHohl8oChXrZ
	 n4ACmSEpBSA0azmPC2x2MOR+UjFAsO3m+8TyIBs9Rcjnv4WeqEWh5JzK9WLCMdefP7
	 ndgMjzklncnjEdy0ZmEWWltB/WALXTc0UW2e2r13NtCkx60Jolizg9wYS1J6jBdl1P
	 L0lAv0nKZRfbQ==
Date: Sun, 13 Dec 2026 18:26:06 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Joshua Crofts <crofts@kernel.org>
Cc: Oscar Alejandro =?UTF-8?B?U8OhbmNoZXo=?= Lucero <aleszlucero@gmail.com>,
 David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org
Subject: Re: [PATCH v3 3/6] iio: potentiometer: max5481: Follow IWYU
 principle for header includes
Message-ID: <20261213182606.0bd93dd5@jic23-hlaptop>
In-Reply-To: <34f0b528-d488-4e6b-a962-bdc7aea1888f@kernel.org>
References: <20261210-b4-max5481-cleanups-v1-0-3a00f695be41@gmail.com>
	<20261210-b4-max5481-cleanups-v1-3-3a00f695be41@gmail.com>
	<34f0b528-d488-4e6b-a962-bdc7aea1888f@kernel.org>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Fri, 11 Dec 2026 10:24:25 +0100
Joshua Crofts <crofts@kernel.org> wrote:

> On 10-Dec-26 22:28, Oscar Alejandro S=C3=A1nchez Lucero wrote:
> > Add explicit headers for directly used symbols (ARRAY_SIZE, BIT, device
> > APIs, error codes, device ID tables, and fixed-width integer types) and
> > drop the unused <linux/iio/sysfs.h> include.
> >=20
> > Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.c=
om>
> > ---
> >  drivers/iio/potentiometer/max5481.c | 7 ++++++-
> >  1 file changed, 6 insertions(+), 1 deletion(-)
> >=20
> > diff --git a/drivers/iio/potentiometer/max5481.c b/drivers/iio/potentio=
meter/max5481.c
> > index ad105e1de..aa75b4615 100644
> > --- a/drivers/iio/potentiometer/max5481.c
> > +++ b/drivers/iio/potentiometer/max5481.c
> > @@ -7,14 +7,19 @@
> >   * https://datasheets.maximintegrated.com/en/ds/MAX5481-MAX5484.pdf
> >   */
> > =20
> > +#include <linux/array_size.h>
> > +#include <linux/bits.h>
> >  #include <linux/cleanup.h>
> > +#include <linux/device.h>
This one also generally not the right choice unless you actually
need to get to stuff in struct device.

There are more focused headers for most things. e.g. dev_printk.h
Mind you I'm not immediately spotting a need for it at all.

For these include addition patches it is useful to put a note under
the --- of why each one is included. Saves the reviewer having to
repeat your homework!


> > +#include <linux/err.h>
> > +#include <linux/mod_devicetable.h> =20
>=20
> No, don't include this one. mod_devicetable.h shouldn't be used anymore.
> You can just rely on the respective bus header to pull in the device_id t=
ables.
>=20

