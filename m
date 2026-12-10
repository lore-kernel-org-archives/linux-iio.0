Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796867019;
	b=G7JVFwcFpGcP/9hS8u2sLOolRphyKqciOQFd4/FZCjzL99+4tSGTPY3EoB91wsq3sAbM
	 orZULMAOW9mlzziuHVcM8qMkCEErjdmTusIURNjoODfwqU7AlqUD/cI74Xh+QOVYfYUUp
	 9YAugCmfESjr7MvrDUP8M4tYNm+5P8Lg6i2DsLfWzfg18HvXfzm4kfsmNaXPxN8GpcUs5
	 slSDPMgH6HnBP+NJO+qRlU+y4VLlS47509J9iGaEQt/Nz6cObV+Q7w+Z4UgQj2MqlANH8
	 sv4xJAZPnaSYSVynZq/EVl8BqXlr5dQlR8PNB0aMw4KeJoVpWnayCXt4dG1/FrzCScg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867019;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uyMDyRagAyjMLfui/pVaoh+pE7ItoZyNAObEalvtXas=;
	b=bnuOCD65B8AfeapfLA85ge9WJ/6xTISy+eOigGwQnkFiSWzWzRniIihnkhdHxyJQgrLW
	 0PWVljxMVdnTNNQQhrY/EDlDgmnMISQ3GR/MwCQHpxXkxEuCuwLF79CKngLShZfvKvL9l
	 Ja1nbwAV43tBJVObi9sBL+oAWrrF6kTuqqZYAktl1V9o+Co1hK3AM4Qe6mGgkZTbIEybL
	 CrdhiG3K05HFDvTkf2CmgyPHQGGbn2rsehNOIuz+dKwKAoaBjpGvq9i6prgNVwE9vtNiO
	 tPaGgZoYYcANpfH6XzKw2I/7SWdv3wcjigLPmo2vI2l3IKPQ5s4GRWJMOupFYN1vqrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h5Vq5q25;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A3B7606A31A;
	Thu, 10 Dec 2026 01:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h5Vq5q25
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF4A41F00936;
	Thu, 10 Dec 2026 01:43:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796867018;
	bh=uyMDyRagAyjMLfui/pVaoh+pE7ItoZyNAObEalvtXas=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=h5Vq5q25DmLRuoxmFI5HMt3MeLuVBn9Qg0k1K6e4/TRbEJ+Pb/qcHBs41b+e5NtSf
	 SyqkgPbjWYdWgJ7IwNL25afasdgG/8aKr506Xmd5CMSXCPci25PPUJz7bvywrCV+TQ
	 TUmQ/3YlZ0Zyeb9yYzVL/csKXQU8XBChluSVRwisfrF/7drUEBR/9BdPeq2/4Gaa2t
	 HUuGdxsz6qfnLENX3S+DzFr/P3nUicSUK7J/o8lcUjrqsYVzDB2rDS3x7eL7VcZAKk
	 Bn49+8QZCsETGZ8faaXP6rsyRGReh7L9555qh23Rp1GBM+XgaF9TFdBsk4Ib0gYpo3
	 jA6mKvLixtb/A==
Date: Thu, 10 Dec 2026 01:43:32 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: =?UTF-8?B?S3J5xaF0b2YgxIxlcm7DvQ==?= via B4 Relay
 <devnull+cleverline1mc.gmail.com@kernel.org>
Cc: cleverline1mc@gmail.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>, Sascha Hauer
 <s.hauer@pengutronix.de>, Rob Herring <robh@kernel.org>, Akinobu Mita
 <akinobu.mita@gmail.com>, Wolfram Sang <wsa@kernel.org>, Javier Martinez
 Canillas <javierm@redhat.com>, linux-iio@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v2] iio: adc: mcp3422: Add the compatibles from the
 binding
Message-ID: <20261210014332.39acc31a@jic23-hlaptop>
In-Reply-To: <20261207-mcp3422-compatibles-v2-1-645a65968453@gmail.com>
References: <20261207-mcp3422-compatibles-v2-1-645a65968453@gmail.com>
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

On Mon, 07 Dec 2026 15:16:09 +0100
Kry=C5=A1tof =C4=8Cern=C3=BD via B4 Relay <devnull+cleverline1mc.gmail.com@=
kernel.org> wrote:

> From: Kry=C5=A1tof =C4=8Cern=C3=BD <cleverline1mc@gmail.com>
>=20
> The MCP342x binding, first iio/adc/mcp3422.txt and now
> trivial-devices.yaml, documents the compatibles "microchip,mcp3421" to
> "microchip,mcp3428", but the OF match table only has the undocumented
> "mcp3422". A device described as the binding says still binds, because
> the I2C core falls back to the I2C ID table, but its module is not
> loaded automatically: since commit af503716ac14 ("i2c: core: report OF
> style module alias for devices registered via OF"), the uevent of such
> a device carries only the OF modalias, and none of the module aliases
> match it.
>=20
> Add the documented compatibles. Keep "mcp3422" so that device trees
> using it keep loading the module.
>=20
> Tested on a Raspberry Pi 4 B board with an MCP3422 described as
> "microchip,mcp3422". Without this patch (on v6.12), the device's uevent
> carries MODALIAS=3Dof:Nmcp3422T(null)Cmicrochip,mcp3422, modprobe finds no
> module for it and the module is not loaded; loading it by hand probes
> the device. With this patch, the module is loaded at boot and the ADC
> reads.

To much info that isn't particularly useful in a kernel commit log.
Next time move the stuff on testing below the ---=20

This time I tweaked the commit message and applied to the togreg
branch of iio.git.

Thanks,

Jonathan
>=20
> Fixes: af503716ac14 ("i2c: core: report OF style module alias for devices=
 registered via OF")
> Cc: stable@vger.kernel.org
> Acked-by: Javier Martinez Canillas <javierm@redhat.com>
> Signed-off-by: Kry=C5=A1tof =C4=8Cern=C3=BD <cleverline1mc@gmail.com>
> ---
> Thanks for feedback and sorry I forgot to signoff,
> I was testing a new setup.
>=20
> I added Cc: stable because module autoloading for the documented
> compatibles has been broken since v4.17.
> Please drop it if you don't think it qualifies.
>=20
> Regarding the old compatible, I was not sure if it should be kept or
> removed, I kept it to keep compatibility with old dtb, as it can be
> removed easily any time in future.
>=20
> An AI assistant (Claude) helped write the commit message, following the
> commit-message, find-fixes and stable-tag skills from Sasha Levin's
> agents branch (git://git.kernel.org/pub/scm/linux/kernel/git/sashal/linux=
.git
> agents, d8d07dd58c62).
> ---
> Changes in v2:
> - Fixed missing sign off.
> - Link to v1: https://patch.msgid.link/20261202-mcp3422-compatibles-v1-1-=
dd8530aabc27@gmail.com
> ---
>  drivers/iio/adc/mcp3422.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
>=20
> diff --git a/drivers/iio/adc/mcp3422.c b/drivers/iio/adc/mcp3422.c
> index 36ba00edf3017..c24119bb41529 100644
> --- a/drivers/iio/adc/mcp3422.c
> +++ b/drivers/iio/adc/mcp3422.c
> @@ -395,6 +395,14 @@ static const struct i2c_device_id mcp3422_id[] =3D {
>  MODULE_DEVICE_TABLE(i2c, mcp3422_id);
> =20
>  static const struct of_device_id mcp3422_of_match[] =3D {
> +	{ .compatible =3D "microchip,mcp3421" },
> +	{ .compatible =3D "microchip,mcp3422" },
> +	{ .compatible =3D "microchip,mcp3423" },
> +	{ .compatible =3D "microchip,mcp3424" },
> +	{ .compatible =3D "microchip,mcp3425" },
> +	{ .compatible =3D "microchip,mcp3426" },
> +	{ .compatible =3D "microchip,mcp3427" },
> +	{ .compatible =3D "microchip,mcp3428" },
>  	{ .compatible =3D "mcp3422" },
>  	{ }
>  };
>=20
> ---
> base-commit: 3dd8c790a7b7027abdd568e36db5e82ffaea7c77
> change-id: 20261128-mcp3422-compatibles-06044d1b5bac
>=20
> Best regards,
> -- =20
> Kry=C5=A1tof =C4=8Cern=C3=BD <cleverline1mc@gmail.com>
>=20
>=20

