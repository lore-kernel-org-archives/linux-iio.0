Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280408;
	b=rozJEUTfdaFeXnQ2k9luf12lavT/tPVTOXUi+lReggY/jpA/SAJdu2hoYLPCduTyqhzZ
	 Hbqfx2XDLypv0UyOXBSs0P3hDbsDfva1HwDgMIgtx+RQ13P0p9hFU13hSs5WsLONjNoLM
	 /2bWoytVVcIn+5dgfVRh0nhHKG5hDTwvz5+GjqITA4BhTz0WlBDoPlnv51bnnJKKCQ4rn
	 3Mc8GFMDjmDJ98fIswJq+CblIU/bB+8ErB0uMezY9Ra3GDwyck8JOHjPbQKvt1wVBs52C
	 w2pIhAYcWaBg2X7l9FJgUSHGWjC1o4IRsKQVSfkALK8mku3xMbc71XEhuuqEPmadpEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mPayMDIsu3jPdfgZum/G9kuIPA8zs8/40ghdw03SGpc=;
	b=NqFm4DdhzG3Sgm7VOtSLG9lVVbrMTBXsCQ2o3GSGSM8mCnxX4HOoOUE4B5Ehodu1JDwH
	 tQSiQASjFVQ0XqGpazGlvwuo0hBwtA7Qw6p5mhOyJia5nfKpNSOt67c+ggszLn8iA9rTN
	 u1v+mhZyO/mS8LPwrkHO9MuJLUGLAv2GlR5mrRkloNEHTwDQC2oVY/TFsTJFAxcS4dg+W
	 rNG0oSHy+vXtkWpHS3lqtvU0pSafDoiN3g9YVOPuqCDhi26QrU8hXaaoKv+sg46/SvZdI
	 L0Xj8MSdzb96u5XXaYZq4X2iIrvH7l8+El7XESjsCgVO3c2KJxIT+muRaj/CdUkvYXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Jf1if79g;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B33606A32C
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 20:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0B33606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Jf1if79g
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a358881793so12170f8f.0
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 12:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797280406; x=1797885206; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mPayMDIsu3jPdfgZum/G9kuIPA8zs8/40ghdw03SGpc=;
        b=Jf1if79gYhwFK3P0BBubo2pP6Xfych3iF8PW9hq4mRfym1SLeUQQFU83fmBa46GHUZ
         yCNiCfhgldQwJzZ53pJf/Tbo8TxNFITBD/z7uUGFi6rVhF+3FunzlK3OMZsRxDCoM1Yc
         zdipr9JyQvJNXzQ1VTFP8OHbJ6Q0ID6pm3FFZB9Sit3mW88SMaT/8em/IGif3F2axflx
         6hSG24ay946Xf7LVIRIcfyM4y8tJXLo/rwizUqP7wKumQhy7SrpWKsbE3ha8gIrotmDe
         BCIDw0E6oqn1/ud7FlpktDxc1eN9uuR9gUp1+DTk3eG8InKAfQef/QHfUWy5vetgPp6P
         0rIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280406; x=1797885206;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mPayMDIsu3jPdfgZum/G9kuIPA8zs8/40ghdw03SGpc=;
        b=OScnaHhVDRECb6Bx0UUmru70oO9NNCIyJTjNEsCE3LeAv8vBQjpj1OxTxsCethBFzr
         Eg+vhkMA93iTOWek/1dThr3W7aS8Q2WLTIySaejgb/NdUbjcnq1WEPbcFeNv0mp5CoLz
         /YzrIaUshhRClQ2YsglH65BlkXcn6hQmGWYIzSR/BHCpqefUWbRIrmtpech5tcdvcn74
         kgMsPGIx1o0IXLAhlUioFxM0nGbA69OYzzk/t68x83a7/gIxRJZUIA6aJTipdw6ojbgq
         aRpHF86h50Ajwp659ifPkd5zgKy+FP/rov8V9cK3K3g5jIxGoL4t2j4mnqGTnuTh0e0i
         xHqA==
X-Forwarded-Encrypted: i=1; AL+hErHmiC29dwRRudFf4N+8DZUgp1kXrR3HmqUIp2UFl4HpyDC7Lmb7s+y2XCilz4n2Aqe+qwXJBmObTL4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIdk3B3ip2rODaQwVc6ZD/WylBVdh7fia53/pbIHtpQrciv3Q7
	x784q6oeGNTR8RIB+d8n4m666pCHt+QyXc0AL/y3aVVMv3jX8zXuKGG1hN5WkuY73mk=
X-Gm-Gg: AZFdTZcwg2Fv647D7MSBO4Bsm6KZc2dhwLyS60AB3ZRbpQsTX5Gb1UFZEpOIU4LyaTx
	/48+XW85UT+oTDnzUAjBobayUiNVpOtccG4V6fNfHYQ2Nuc41NAvslepEvV1bkjebOe7jZRuIx7
	qyDR+6UeZBSnEGRVqL+Djzod8G7CvO4FfH27UKvk7OBN6ycDYnipGn2XDgScjIISsz38mwak2Xa
	AvM72QumI3Q0WQPJXINzQEukEJvNdlO+prUhkbZrhEc5tumZLHjT2aEgWw5W6JH49a8ie9/DuEH
	qWD1+RfMYZowWow4rfyuY/CC96rTxj2ueSwaVo9QITvbnSa6uqDL5ZDAy7I9JWc/pPOlZOqz26t
	iNekPlwKFDe/7Gj+FvIiZF7SJDEeF+/CKr1bMkgsJsKVJxrRFsEFjwfQMBpDpuQocb+0R+GgOuB
	NDPNcMNGysNaJMd0VpTBUjRVp/oJzyr3nEnE/UosFS0aVaqjUo3MeQUDeQZJGWA/O928kqyZWIg
	0pQp30DXxGy+lKKB1nrs/l6Va+gXm5iKe58424+58NKPF6xi1LJY0LyiTqbmJO9fTxkorz13VjZ
	x3Y73pCTx/ajuyMjylnCb6mpjWn9V5a65bINEKb+6nwZRV3Zk6rxaas=
X-Received: by 2002:a5d:5d04:0:b0:4ae:c8ff:2302 with SMTP id ffacd0b85a97d-4e4e62ee3d3mr14340965f8f.49.1797280405993;
        Mon, 14 Dec 2026 12:33:25 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e90478808esm235895f8f.45.2026.12.14.12.33.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:33:25 -0800 (PST)
Date: Mon, 14 Dec 2026 21:33:23 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: venkat.yadlapati@yahoo.com
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Chunfeng Yun <chunfeng.yun@mediatek.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Badhri Jagan Sridharan <badhri@google.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org, mfd@lists.linux.dev, 
	linux-iio@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH v2 05/12] mfd: mt6375: Add MediaTek MT6375 SubPMIC
Message-ID: <ayBSESG6r7Yk4n3y@monoceros>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
 <20261213-aries-mt6375-v2-5-622da5156ad6@yahoo.com>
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
	protocol="application/pgp-signature"; boundary="vvgclze7rhwsdya7"
Content-Disposition: inline
In-Reply-To: <20261213-aries-mt6375-v2-5-622da5156ad6@yahoo.com>


--vvgclze7rhwsdya7
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 05/12] mfd: mt6375: Add MediaTek MT6375 SubPMIC
MIME-Version: 1.0

Hello,

On Sun, Dec 13, 2026 at 10:20:56PM +0530, Venkat Yadlapati via B4 Relay wrote:
> +#include <linux/array_size.h>
> +#include <linux/bitfield.h>
> +#include <linux/bits.h>
> +#include <linux/dev_printk.h>
> +#include <linux/device.h>
> +#include <linux/err.h>
> +#include <linux/i2c.h>
> +#include <linux/interrupt.h>
> +#include <linux/mfd/core.h>
> +#include <linux/mod_devicetable.h>

Please don't' include <linux/mod_devicetable.h>. of_device_id is already
defined via <linux/i2c.h> and <linux/mod_devicetable.h> pulls in several
more *_device_id that you don't use and that thus create unneeded build
dependencies.

Same for patch 6 (with <linux/platform_device.h> instead of <linux/i2c.h>).

Best regards
Uwe

--vvgclze7rhwsdya7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsgUpAACgkQj4D7WH0S
/k7/mAf/UmEYa9vNIk8qJ8D7gnmxxO8CA+7bIfXVMtqcbCtwZRp5LFYTRNtv52yr
UL54y7aDeU66D0r1TbHDLNUQiQGIVaNI/njCqH1/zQLAWbwfATFHGZp4khl/773C
Xtd/S0zsiua/EdeqA8b2fb1gxF+kfa3hM3W84l/zFIsbS7p6nG/4nHizZVT92PuP
ZnaJkMxnjaYBZhsgdnKbpeO/2VVa5AVjSHvEZWHsAhntejD8Z5yIgS8e5NnW/7rD
FdYBFpMMFXrIl1igena+/2Fw88dTMVrt1weYsIpAQhw/awpNeFdzYEuiUdZ/Xydh
CBxLI8lOh4bVo7rs13swO6iVZXme/g==
=UJ5+
-----END PGP SIGNATURE-----

--vvgclze7rhwsdya7--
