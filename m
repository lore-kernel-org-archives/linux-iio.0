Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870831;
	b=mjlF2MdZos4z8it6lqRRVV51E9xxSWvPChRHe2zfSrSTWC5LzcH8ywV4mBWIMgDltpeL
	 FxdWTGSTzYkV1sLo0vDHSOgl4X46MXIbqlNGyLq1ZxVKIm2AGNA5WkYUmPZfI1HRBCCya
	 P92uVXPFtGKcTnx+6dNMCE1i50/qopOVZxXX/dEulMV83+yBPhWCsNSlDCrNSpaPDUVrr
	 CuqB3lk5Hj7/Tus+ISdKumDyZBJdIOQzzkJw0x9LmD8zVT25G9tLmet1+8C/zvchLfpNh
	 yPAKKkE4eyHgz3d7tIEsT7iPXAYaubuq0/Hkoermb4daY2AaTkwFkCsFUkm53yl/+0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870831;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Bx/fSdegRtCfOU4V+qiUXv4EgOttFfs42b/BvNDl+h0=;
	b=S+U/LE8aN9meDQKexCe5WPJbCzJM3hzTr5qSS1I1GSjuf/48tc0a3ijqwiR3LVI0KsQU
	 CO8IXrf8b/HjZvxq966AELxTRc0kI3ZJ1nK37lnXCzsa+S1lh4/L2W5ctMjRKHreMgx/Q
	 hglLNbI0acO678dj8uwWGRh0EfPxpVsPSIRkk/ZeXl1VhNAC/Aj5Op9o45TQfebfW50RG
	 Or6Y5o2FQuUQQ2JBrbGLOQ96p7iC6i/667bI+p1pUUno2RigdBaXtwfmqXc/vI9sw+e7F
	 vXoczoy7jhcq3c6VjAZ5e5DiBci91dF4fX8q+xm0vMbLBODMLBBX5ONY2Dhweeq4wBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jRxTikDA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88569606A31A
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 02:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jRxTikDA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57CE71F00936;
	Thu, 10 Dec 2026 02:47:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796870831;
	bh=Bx/fSdegRtCfOU4V+qiUXv4EgOttFfs42b/BvNDl+h0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jRxTikDA9g72QnPAynOw7uZm17Gx5fSBLpFWBvCiHwO62fPP+H2LLZ/oBuTDwntgT
	 85mCOjB2Zian+gBYU98DqPAWVy8c3hA1JzdhoI21TOIi17YyNItNn3N9NZU0fSQPpt
	 VV3nUYyswquUmi8PsPgQlDZnehfdotweRFM3RBJVtB+DN25iKM1inQYIFJgu+Yr3mi
	 smeEU1ddpceDaqOMHjEvKfhZHJiH6ugrZnrIOQ/2XMW08eFjBZbNSgGhNHIb2a1+dZ
	 I6QYsL4WL8G9vCToISYXCAMqm4DJLkvZEkCrq76n+ch3hPhTKCSvnzvgpj2KEDBFhh
	 WdzE5ZTajq6Mg==
Date: Thu, 10 Dec 2026 02:47:05 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Adi =?UTF-8?B?S2FkdcWhacSH?= <kadusicadi1@gmail.com>
Cc: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Andy Shevchenko
 <andriy.shevchenko@intel.com>, linux@analog.com, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: adc: ad_sigma_delta: use size_add() in
 ad_sigma_delta_clear_pending_event()
Message-ID: <20261210024705.31eb2680@jic23-hlaptop>
In-Reply-To: <20261210005533.154990-1-kadusicadi1@gmail.com>
References: <20261210005533.154990-1-kadusicadi1@gmail.com>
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

On Thu, 10 Dec 2026 01:55:33 +0100
Adi Kadu=C5=A1i=C4=87 <kadusicadi1@gmail.com> wrote:

> Use size_add() for the kzalloc() size so an overflow saturates to
> SIZE_MAX and the allocation fails instead of being too small.

Add a comment to this to mention that this isn't protecting against
anything real but is more about follow best practice.

data_read_len is at most MAX_UINT / 8 given it is output
of a BITS_TO_BYTES() that takes an unsigned int as input.

>=20
> Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> Link: https://lore.kernel.org/all/avIEiKfQIOkjgaal@ashevche-desk.local/
> Signed-off-by: Adi Kadu=C5=A1i=C4=87 <kadusicadi1@gmail.com>
> ---
>=20
> In https://lore.kernel.org/all/avIEiKfQIOkjgaal@ashevche-desk.local/
> Andy mentioned that it would be a good idea to use something from
> overflow.h to guard the kzalloc memory allocation of data in ad_sigma_del=
ta_clear_pending_event.
>=20
> This patch implements that idea with size_add.
>=20
>  drivers/iio/adc/ad_sigma_delta.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/iio/adc/ad_sigma_delta.c b/drivers/iio/adc/ad_sigma_=
delta.c
> index 8e96e88c9de6..10f7b949f3ec 100644
> --- a/drivers/iio/adc/ad_sigma_delta.c
> +++ b/drivers/iio/adc/ad_sigma_delta.c
> @@ -18,6 +18,7 @@
>  #include <linux/gpio/consumer.h>
>  #include <linux/interrupt.h>
>  #include <linux/module.h>
> +#include <linux/overflow.h>
>  #include <linux/property.h>
>  #include <linux/slab.h>
>  #include <linux/spi/offload/consumer.h>
> @@ -312,7 +313,7 @@ static int ad_sigma_delta_clear_pending_event(struct =
ad_sigma_delta *sigma_delta
>  	 * shorter than the reset procedure.
>  	 */
> =20
> -	u8 *data __free(kfree) =3D kzalloc(data_read_len + 1, GFP_KERNEL);
> +	u8 *data __free(kfree) =3D kzalloc(size_add(data_read_len, 1), GFP_KERN=
EL);
>  	if (!data)
>  		return -ENOMEM;
> =20

