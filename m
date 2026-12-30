Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655953;
	b=xGkVvX047/bS5ZqSU6AJE2jSe8lY0yoKuJu/+u5Hj/he5Vpy8ubAPaB/rPGibG868E4U
	 WiQnNL/2WdnaYOLwLqf1hqvOud+PDcEHnDUHtO3zTpQC+HbxCFLu2p/A4qNys/Ry5LzSw
	 4ifQqVDX8LAv1KQXboQWXCApWiCDxDQ1drY6YGblBEaP3cbGU+oGnp4BGZqt5625fa+o5
	 fQ7sKGNB/SiD2w85guPyoRlVNJoAJR6E5dxqN7vJH2xSehSpN4N/fRRwXzti66exKMIwA
	 HaUKQsqgjrVIU/5QmSZhhwKjMursknHAXvdjWyXXIUSf0xUXL+TgQlAVatXhxCy+0qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655953;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9JwNGB+WZlJqYc1Qtra9UZ5RU/CLkQlpA2RVhHvR0PA=;
	b=dZY5TC3la/Y+vd79SPi1qCZgm5v8uTn9gH/p8WwbMMM9M2r0B51XV8DTmStdmdKhC0v4
	 BjuJshCB8YWSSiDs62z8Yw9Z9oK+DSFpVkMEskk0fyisbDZ/GXU15gA4KmQLqdky5RBG1
	 xw2l+E7PBdtJWmuv+isL86iHLt/Hw1oYpTu4rLthRfEKoRFwNGYRO7+hz7MlOvOwjgC3b
	 sPWx4Gpveasaq09pamQYpl/ClMNXviWFBz0VMv9vJ6Q5J9CTWBNtmBYVMzzuteVLsh0ZT
	 o+OXI0QStzXYVyfgiPB+OvzsLLgQaKo6oM8xzZv8HT65tlLfGXKKFWEHKYjS2fbzpoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgn06XDC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 649AC606A31F;
	Wed, 30 Dec 2026 18:39:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgn06XDC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B0BD1F000C2;
	Wed, 30 Dec 2026 18:39:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798655953;
	bh=9JwNGB+WZlJqYc1Qtra9UZ5RU/CLkQlpA2RVhHvR0PA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=hgn06XDCQq3E22/XVIo2S+2dfoM8Oh4bJeUnpNSJbqk/A58cq4uB9Ym01mJUwVK8V
	 mN3ZAqZLIN1kvX52HfESbykEWBN6zIQ2ViMkhYqklrZJ7m7jpDYgBY9P/kJSUccH2H
	 T9S+dWGl6i8FAnlufMUC4XRR8VbZ9HvzXIS+1YF6nvsz50PqteqUJMqhAOIvIiKpJR
	 CEODJdS5ED1CeZ1rnbRzBzJG1mW/cAIGNX71C6oSyYn9NDY7QBTu7nBhZoc70qJ6i0
	 jvFbZEbY+Yfb07biEztqPvw1wapnFEm9eani492iNCxiiEFSFdzlUjlCBcVY2EN2XF
	 WakfhVT1lkyzg==
Date: Wed, 30 Dec 2026 18:39:02 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, linux@analog.com,
 Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner
 <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Subject: Re: [PATCH v3 2/9] iio: adc: ad7793: sort includes alphabetically
Message-ID: <20261230183902.19e703a9@jic23-hlaptop>
In-Reply-To: <ayJ-VbyOREjnuYin@ashevche-desk.local>
References: <20261216-iio-adi-legacy-platdata-v3-0-e1f7fe5e40b4@analog.com>
	<20261216-iio-adi-legacy-platdata-v3-2-e1f7fe5e40b4@analog.com>
	<ayJ-VbyOREjnuYin@ashevche-desk.local>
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

On Wed, 16 Dec 2026 14:04:37 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Wed, Dec 16, 2026 at 11:12:32AM +0000, Nuno S=C3=A1 wrote:
> > Sort each group of includes alphabetically, so that the following
> > changes can add new ones in the right place.
> >=20
> > No functional change. =20
>=20
> There are a couple of nit-picks below, after addressing them
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
>=20
> ...
>=20
> > +#include <linux/iio/adc/ad_sigma_delta.h> =20
>=20
> This is too specific one, it doesn't belong iio group as is.
> So, leave it as is.
>=20
> > +#include <linux/iio/buffer.h>
> >  #include <linux/iio/iio.h>
> >  #include <linux/iio/sysfs.h>
> > -#include <linux/iio/buffer.h>
> >  #include <linux/iio/trigger.h>
> >  #include <linux/iio/trigger_consumer.h>
> >  #include <linux/iio/triggered_buffer.h> =20
>=20
> With the above, add a blank line here...
>=20
> > -#include <linux/iio/adc/ad_sigma_delta.h> =20
>=20
> ...and here.
>=20
> >  #include <linux/platform_data/ad7793.h> =20
>=20

Tweaked and applied.  I'll pick up what I can of this series
now (given question on the dt binding that is a fresh one from
sashiko)

Jonathan
