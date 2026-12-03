Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288209;
	b=r9XX5DrycNwUo7NCKbVKNYp88H6UcHhcoVRpoUYaaAhkaDtSs9mavlrtHjEyixIe8F+p
	 Yb0wjKoBcsbFL9SoWdkuWie5zZIhKgLd4yABJUfXQWE5YyhgR3tfWyuGIa+zfpzvEognW
	 ab+kTtoRLNI5iIvx3P8TPdhYoEw9LbiEFBnicGzB52jqO2UV+Oqv4Cwn1nGxXuOpm+Z5p
	 wicX5MsgwHbET7LH3ddRK4s/5uAuWfoIe8yORDoeaDNVB/idh7Tjui/oNvjXkTk+ySNRM
	 T0SUfzv9JSCHhPFzY09WAwPSHMEuJhqIG8aKxfh2OHXI6oBu/0bxov9Za/yhIXj8oFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ey/iTMv8pjwqRse6uJn9QAgU12ZwNKjEKZyM2bkIuBs=;
	b=KVkH6gHoLUjTsidTbSYWF9SSJQnso/U7pggmcYGSz+iIq+lfZMe4Bb7ii0F2Sb1I9Uul
	 GYUEp4AfXaGVjAd3VHrJd+km4Itka0eC6vYLw2LXphf1WU47BLz+3YpTEdj/EiJ9Ef9vk
	 YCNnzzFit0oQ3sj0RqxorxT3m4pEMjeBghyuDdR7ZAXjefX8V8QkaD/ndITx9g9tP9JBC
	 jSpppHyUxKQA+fvDep4Q4CgRoZTaoz0GFYISXQaITnK1izQ5ksiDA+Z8IbYvo9Oos7jDJ
	 NKILNPqYBjRXcc6rqqAtc3x6qtdlG4nm6ZyDSRCy2ayePtskE1C/WeTgN/UgLMdKbqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=egEqH26N;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B700606A32C
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 08:56:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B700606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=egEqH26N
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so92214325e9.0
        for <linux-iio@vger.kernel.org>; Thu, 03 Dec 2026 00:56:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796288206; x=1796893006; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ey/iTMv8pjwqRse6uJn9QAgU12ZwNKjEKZyM2bkIuBs=;
        b=egEqH26NSsb2DW/m8H4quhtn3r4/l7l3m1cGyfJ3bCdk1Lq1HSYRm80rPaJkfRwXm9
         VPkDHR0wtM/rfR3BRBu3W48rdgD8vasPkj7KyFvHSACIIjjD7W169QpgBKdtb+quoNLl
         GFVnpJq2mn073utXeYYl8JSef+DroZBBQMEklQRWHIaGkOfObx6qJkHhqYObcajCv5Kk
         pl5xsxq4+eORh6DLOfbUROIJJXPJaF2uDR781ADcHgBAzkCEzEi8fTbRgaNkEND8rvQu
         a71aW+KX/TWI/4dXR167XcZQrYmkrhY07UW6BZGa57ZiIEiHL7qX7XxQxCWuewzFucoM
         wrZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796288206; x=1796893006;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ey/iTMv8pjwqRse6uJn9QAgU12ZwNKjEKZyM2bkIuBs=;
        b=Pe4+tGuDKMHZQg49n25Hf7K5EjB3GZ+JMwxdnExqCpY0VV9q9glry91wYjb0wdbaDT
         4plBUFB+6UK3Z4w1qm18H3tHKEMoAz8h5Jg6F/BIbdjq85W00EtFce8MZXos7G6jxu7i
         BWCOgf0G64C8Xqhhbsb2rKDlgLU+OzY03LxaDwKVXkuOwqJFjZ6g34iMpEs5ncG6gMf7
         qgj7HprYvfMA4whqY5QNeaelnl8wMABfd/RKKuJt9sdyz5l8DmF/YklnJvjSxs65IP8U
         Ad+akbZPmoiVwX7HNoeIBca0qg3ns8oaobsRlqqdfrQlqHJHOrr6hd3lo6dkhGuKZgBp
         JuVQ==
X-Forwarded-Encrypted: i=1; AL+hErE3oQQyBmoEE9oSoFLfTAzrnU3eaW0hzLFlWDfRJkqApzS/zynWHA5PRBoQfwAFHWoMivlry6pT4+E=@vger.kernel.org
X-Gm-Message-State: APuU4Z/kunQA7lLELbBI2kr6ZUJQ+QT5AO1OVu0Jg8wLBfvk2EQpObBy
	rHujc4iIaLBgee3a47OYq16Gb5RcgSgOx+eTwIvZJ4J6GIiIWLDGy5D13EKS2A+G8sQ=
X-Gm-Gg: AZFdTZfaSqTbsHHn2SOZhW3vefy9yJJ++brI6LLszF34dXwA5kx2E7RVof+rpbIOqBm
	OvLmiugrExDVzZQUukgjKl//BbnkMqsGAMeYVzqK4fxiUUbvepqBwis8C12tSVZZt952evl8/bo
	ZvRYTAXPkqAhIiDIiKyMxmZiXv2A9PUbfAlh6W2Yo0I9+pQxn3wAGXLa6TbuqHK6X5NjNw5mz13
	OyteVxObU1FtRso3yoVhntfNB8PCdt6eBFvvlnPXVrW6jT8sks0uGqE7Akzsh/cNpYOM8qqaGi5
	ueUtvmvWG0PKpEVASd/wk7XOI9Qo4ON3b79Xd3JAx8Xz8kZgNg3QYwsteLom2nMp7r26xRbdiGZ
	a83OXs7YxU5vVhPG0MFGQ2jl1TMIbhbIAJck3UDtnpyzqIQ2ZYEyqC+gLLlYrsipvGLmIbBlDOI
	+/VCBiuJbR+EACq20yrKir4MFkNZNo/pREvPrgKMCwHKw+b4pmQSHgwi7sWRrVG7/u2K5E2IoMb
	QRnOUGCiCXOFwlEz9wC3SS4E8vo5rRPKUbqUKHsmZqMDCbrV07Uh/0zFZji9aGMyHzjapktOmez
	KVDay+iuSIIVOys6SkWzv70SQJrXcfQlekrs8LlB1ceASunxXA1LhLuixrsxxuNnszMqtL2eaPH
	bZaia0/hSXZNRrA==
X-Received: by 2002:a05:600c:6749:b0:4bb:5f95:c014 with SMTP id 5b1f17b1804b1-4bb8880f283mr839601195e9.19.1796288206456;
        Thu, 03 Dec 2026 00:56:46 -0800 (PST)
Received: from localhost (p200300f65f125a0827810b02e4c0a7c9.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:2781:b02:e4c0:a7c9])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbe00792dasm59280595e9.5.2026.12.03.00.56.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:56:45 -0800 (PST)
Date: Thu, 3 Dec 2026 09:56:44 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Akhilesh Patil <akhilesh.patil@linux.dev>
Cc: jic23@kernel.org, andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org, 
	dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org, 
	joshua.crofts1@gmail.com, maxwell@maxwelld.cc, linux-iio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, akhileshpatilvnit@gmail.com, 
	akhilesh@ee.iitb.ac.in
Subject: Re: [PATCH v2 2/2] iio: chemical: acd10: Add driver for ACD10 CO2
 sensor
Message-ID: <axEt2HAgqaBG5SC-@monoceros>
References: <cover.1796211342.git.akhilesh.patil@linux.dev>
 <8aad2c61de154bd9ffc82aa94747da6fa8333687.1796211342.git.akhilesh.patil@linux.dev>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="pvekt5agzvkr43nj"
Content-Disposition: inline
In-Reply-To: <8aad2c61de154bd9ffc82aa94747da6fa8333687.1796211342.git.akhilesh.patil@linux.dev>


--pvekt5agzvkr43nj
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v2 2/2] iio: chemical: acd10: Add driver for ACD10 CO2
 sensor
MIME-Version: 1.0

Hello,

On Wed, Dec 02, 2026 at 12:25:22PM +0000, Akhilesh Patil wrote:
> Add driver for Aosong ASAIR ACD10 carbon dioxide sensor.
> Use serdev interface to communicate with sensor over UART.
> Implement read co2, get software revision, get instrument number
> commands.
>=20
> Tested on TI am62x sk board on UART5 with 1200 baud rate.
>=20
> Signed-off-by: Akhilesh Patil <akhilesh.patil@linux.dev>
> ---
>  MAINTAINERS                   |   7 +
>  drivers/iio/chemical/Kconfig  |  10 +
>  drivers/iio/chemical/Makefile |   3 +
>  drivers/iio/chemical/acd10.c  | 389 ++++++++++++++++++++++++++++++++++
>  4 files changed, 409 insertions(+)
>  create mode 100644 drivers/iio/chemical/acd10.c
>=20
> diff --git a/MAINTAINERS b/MAINTAINERS
> index e8f06145fb54..a5d70cd11dda 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -3743,6 +3743,13 @@ S:	Supported
>  W:	http://www.akm.com/
>  F:	drivers/iio/magnetometer/ak8974.c
> =20
> +AOSONG ACD10 CARBON DIOXIDE SENSOR DRIVER
> +M:	Akhilesh Patil <akhilesh.patil@linux.dev>
> +L:	linux-iio@vger.kernel.org
> +S:	Maintained
> +F:	Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
> +F:	drivers/iio/chemical/acd10.c
> +
>  AOSONG AGS02MA TVOC SENSOR DRIVER
>  M:	Anshul Dalal <anshulusr@gmail.com>
>  L:	linux-iio@vger.kernel.org
> diff --git a/drivers/iio/chemical/Kconfig b/drivers/iio/chemical/Kconfig
> index b22afa1f6d59..2bbf49135997 100644
> --- a/drivers/iio/chemical/Kconfig
> +++ b/drivers/iio/chemical/Kconfig
> @@ -5,6 +5,16 @@
> =20
>  menu "Chemical Sensors"
> =20
> +config ACD10
> +	tristate "Aosong ACD10 CO2 gas sensor"
> +	depends on SERIAL_DEV_BUS
> +	help
> +	  Say Y here to build Aosong ASAIR ACD10 CO2 (carbon dioxide)
> +	  sensor driver.
> +
> +	  To compile this ACD10 driver as a loadable kernel module,
> +	  choose M here: the module will be called acd10
> +
>  config AOSONG_AGS02MA
>  	tristate "Aosong AGS02MA TVOC sensor driver"
>  	depends on I2C
> diff --git a/drivers/iio/chemical/Makefile b/drivers/iio/chemical/Makefile
> index 2287a00a6b75..2187f596728c 100644
> --- a/drivers/iio/chemical/Makefile
> +++ b/drivers/iio/chemical/Makefile
> @@ -3,7 +3,10 @@
>  # Makefile for IIO chemical sensors
>  #
> =20
> +CONTEXT_ANALYSIS_acd10.o :=3D y
> +
>  # When adding new entries keep the list in alphabetical order
> +obj-$(CONFIG_ACD10)	+=3D acd10.o
>  obj-$(CONFIG_AOSONG_AGS02MA)	+=3D ags02ma.o
>  obj-$(CONFIG_ATLAS_PH_SENSOR)	+=3D atlas-sensor.o
>  obj-$(CONFIG_ATLAS_EZO_SENSOR)	+=3D atlas-ezo-sensor.o
> diff --git a/drivers/iio/chemical/acd10.c b/drivers/iio/chemical/acd10.c
> new file mode 100644
> index 000000000000..a77dde636ea7
> --- /dev/null
> +++ b/drivers/iio/chemical/acd10.c
> @@ -0,0 +1,389 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * ACD10 CO2 gas sensor driver
> + *
> + * Copyright (c) 2026 Akhilesh Patil <akhilesh.patil@linux.dev>
> + *
> + * Datasheet:
> + * https://www.es.co.th/Schemetic/PDF/ACD10.PDF
> + *
> + * TODO additional features:
> + *	1) single-point calibration feature.
> + *	2) Sensor preheat wait feature.
> + */
> +
> +#include <linux/array_size.h>
> +#include <linux/bits.h>
> +#include <linux/cleanup.h>
> +#include <linux/completion.h>
> +#include <linux/dev_printk.h>
> +#include <linux/errno.h>
> +#include <linux/iio/iio.h>
> +#include <linux/iio/sysfs.h>
> +#include <linux/iio/types.h>
> +#include <linux/jiffies.h>
> +#include <linux/mod_devicetable.h>

In his review of v1
(https://lore.kernel.org/linux-iio/20261122192823.6a3430e6@jic23-hlaptop/)
Jonathan wrote about <linux/mod_devicetable.h>:

	Not needed any more unless something is wrong in the serdev
	header. These are now assumed to always come from the bus header.

With "These" refering to *_device_id=20
I confirm that <linux/serdev.h> indeed provides of_device_id (which is
the only one used in your driver). As I'm working on removing that
header, please drop it.

> +static const struct of_device_id acd10_of_match_table[] =3D {
> +	{ .compatible =3D "aosong,acd10", },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, acd10_of_match_table);

Please also drop the , just before the closing }.

Best regards
Uwe

--pvekt5agzvkr43nj
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsRLskACgkQj4D7WH0S
/k65nAgArgO5JF/L/facEGp2ca3ovI/q2lyzvE5TrcbHH2snWz/wveijmy+sN/oN
0WahR3+Vog1zVESOlkgm8EoqQcPc69exXrQ561V6YwJFo8WJ4moZVSHbyi6fhoS9
oOtRtadMgCUajhaftKwRJsGh4E1xAVNGECP2QBSQRj4A0FijsDFRLHOCKew9fSDe
4CctUiqMoAVhaQLvuSOLNT50n07F2rB5FSP/oqQ5Urtx3do8ok7eVsMjhXhi+xEr
VubcYAyWSpQp9Q/46CaTNEMTyly7E8k5VIjacPz6YguFJrn8j5nkSXL8bqqBZHuO
WeelYCsWVAwdpFpnwSxwDAiioXiFqw==
=a+gZ
-----END PGP SIGNATURE-----

--pvekt5agzvkr43nj--
