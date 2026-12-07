Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659799;
	b=eEvMWf8b6zylmgesOw+dRkT/k+A5GwRnHsi+Fx0QNfQVmjG7X2AY/5DnYzKmi28CBDjs
	 9JrElBrEDnVLSCAUkaO65YzonrAKCMJ7XgaMMdlATvZh7FJwjEsqAHWB2VlKVLW+2dLvU
	 yvn0VPJP9r9JuwxveMhPhQTmLNGHH0n4oXgelVQxcIYj83WtvxDDrNAZlO3tjHeBOXgGe
	 5KLr3buncXPO1wpXumB0FMkSP2Bl+VIZ8xY7hRGP3yIfxWYNrhjsb76jY4mzy+sTo3ZfO
	 VJP6pbB2MvHFV4fAjScoCyqwkUXJPW7CWZUlKRRxf2eCPqqt4/eIzzX/2PFrB8BCSuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659799;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QqmmeS/sUHMNycYTrJjTZoUwjHODzK3XQoX+kP9ix9w=;
	b=Reg/OccdTF0LJECzsHjChJY5NKYWebrKX4WJSl/9RZ2usX6/u50YTtsgYmXdUbB9Bfy9
	 B5GyDFhd9IIJFMYTwPxXAkzdIb93fZyxiYqS3fhIEORKJnBx1GFvb2Jf4v3jcQWo9dt0Z
	 d5oPe8YlS6J5HdWcQDpZC2mQAQ9Cdtwk3xvU4MduRCPYg60X6d/mH4CRzZUvv/TUzkN+Q
	 vnT/yYjCx+KykxEL9RlUZuSHyRvjo/HMmmVcsNqedMQwLfVEhl0AQ5XqZxjJETWzSyUm0
	 7ieszsgjm/7VfmJF8HN55WoK95xooNh4sqpAGg5W+HXiL/TKkLjjwJgW560eK0lLbVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHs18Mij;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B957A606A682;
	Mon,  7 Dec 2026 16:09:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHs18Mij
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E10111F00A1A;
	Mon,  7 Dec 2026 16:09:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659799;
	bh=QqmmeS/sUHMNycYTrJjTZoUwjHODzK3XQoX+kP9ix9w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LHs18MijDXfuAqCRmqWfziUPHm3QWAfvx3nmnYcoJPwYom/mp+VgozKqomNBTbhuN
	 I9rHZYuk/HuVAlAK16IG0c56M1UMzzTLTXDyFnVMf1AeO/T69hvTxxbDuWRZppT/x7
	 L6Eser3x6LP5wgcJdT5z036aOhI7yFcPHYYFrJr1qtBZJ5HxM9w7FEWFQ689xb6uEN
	 YYNIHwps0zzlhaFV/poVWl38qMul2UO9W+Ac77M8NIJf0JBUST+FD6zf+5o2YrdW7R
	 u2uPrXfO66Q8AN8VyzpzbybJFzUpi60IJDoI4eMxwA6Y7P/9o7QVCd/0MnU60jEi9+
	 2b1DLWCQzIMgw==
Date: Mon, 7 Dec 2026 17:09:56 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Damon Ding <damon.ding@rock-chips.com>
Cc: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
	William Breathitt Gray <wbg@kernel.org>, Lee Jones <lee@kernel.org>, 
	Amin Gattout <amin.gattout@gmail.com>, Sebastian Reichel <sebastian.reichel@collabora.com>, 
	Michael Riesch <michael.riesch@collabora.com>, Alexey Charkov <alchark@flipper.net>, 
	Detlev Casanova <detlev.casanova@collabora.com>, Shawn Lin <shawn.lin@rock-chips.com>, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>, Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
	linux-rockchip@lists.infradead.org, linux-pwm@vger.kernel.org, linux-iio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH v6 4/5] counter: Add rockchip-pwm-capture driver
Message-ID: <axbZ5LkpUfREBjRu@monoceros>
References: <20261207123026.2491912-1-damon.ding@rock-chips.com>
 <20261207123026.2491912-5-damon.ding@rock-chips.com>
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
	protocol="application/pgp-signature"; boundary="j5wifuzko277it5i"
Content-Disposition: inline
In-Reply-To: <20261207123026.2491912-5-damon.ding@rock-chips.com>


--j5wifuzko277it5i
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v6 4/5] counter: Add rockchip-pwm-capture driver
MIME-Version: 1.0

Hello,

On Mon, Dec 07, 2026 at 08:30:25PM +0800, Damon Ding wrote:
> +#include <linux/clk.h>
> +#include <linux/counter.h>
> +#include <linux/interrupt.h>
> +#include <linux/mfd/rockchip-pwm-v4.h>
> +#include <linux/mod_devicetable.h>
> +#include <linux/of.h>
> +#include <linux/platform_device.h>

<linux/platform_device.h> already provides of_device_id, so
please don't include <linux/mod_devicetable.h>.=20

> +#include <linux/regmap.h>
> [...]
> +
> +static const struct of_device_id rockchip_pwm_capture_of_match[] =3D {
> +	{ .compatible =3D "rockchip,rk3576-pwm-capture" },
> +	{ /* sentinel */ },

Please drop the trailing , after the list terminator

> +};
> +MODULE_DEVICE_TABLE(of, rockchip_pwm_capture_of_match);

--j5wifuzko277it5i
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsW2lEACgkQj4D7WH0S
/k7uZQf/RxMhFrZrC0f8WIcGL26b/BMLethrhW0OzI07l/R/7tfQre+nV8N+y4it
/xMcE5TAdjVDSDamGR94E1TsASPAksl3KmbzRHG8XysWjb6YHdmjPeXnRNnwPaWB
q7xK9wVu/swa4U9SaFAEFgkYXayoHa5IjqiSHf9weYJDm2qlFQq9DN6ANVcFXI3X
/RUwmNTBe0Y8CQtFgfDtCllxE9MLJF/kJUEvDRzXSSdshHJA6jp1C6P0/v+1XDov
UZVsAyPso2t1r/orOANrEUmBPI9wIMDAsf5+3tRrdJdr25rEuuDRiFyaxYiPuUaR
q7i5gBLzbWwrRK4m8JLPzmDiiRvHsQ==
=FRJL
-----END PGP SIGNATURE-----

--j5wifuzko277it5i--
