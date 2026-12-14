Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217871;
	b=xjWmAXc5R0x8YUlR0w7Vsi/luCbUe7wtZh/VdCxB9xUNihDdtkbmB2TZffkjVMIqwmGE
	 PfWi+LSLMlQOoC1f5L/pXZqqny6X5GKKYIIh4Z4anxUtAiDkPHG+5LH9qPqu4RMkAB3ee
	 e5A43C+jeLKS0M1KkE19wsqKc0Ze/OV+sBGvPl38x91pM7oAIggtUlJXR0MB7RJJxC74q
	 HbjOJ6+IpH+nxHvUuI6m1WaMYrl9yjH3td50c6nFvzD/qiZkOegxlAa0NZy6FjZ7JfW80
	 ZEnCkHalUNi9zF9GfXy7wpmf0/Sc5vIrKC1TLM+oV28RA2Jk4rSM7J3eHKlMSSEZtww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217871;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=19R/SxumIa1OE8uW2pXC5ggg3yjpUjxl73gAh1Pkl60=;
	b=GLYyD+MX7a1Tx+sXrHyPCET0m2zYf50bNBd3rLSjLsF0vT4TsXLw5ZpPO0ganqG42fim
	 HiPPQKZk1nMPVEvywIy8uDL305ua14D8YBphGilgPbQ1fhTRJW0UyYe+3wskInREc8nAF
	 PQFNoB0GA1X5btCPc8rrXx54K8L3+Epf1X58LOozUyJq8+M6g/LMVssYjjrg82i0bAxYf
	 +TryOyWNlsAwK5gC/V2bzV8MUzCc7jYN+CuM+jyibRtu6VqtDfXog4zTs2Rk6r7zdkbAJ
	 1sJQtym6zfdyfHPPRZ1LArH+yMJUQnRpf7oVs3jdGBZaKfBEInlRO+9DM4PD0bOX21g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=byH2dZaL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7432606A31D;
	Mon, 14 Dec 2026 03:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=byH2dZaL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A72A1F00936;
	Mon, 14 Dec 2026 03:11:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797217870;
	bh=19R/SxumIa1OE8uW2pXC5ggg3yjpUjxl73gAh1Pkl60=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=byH2dZaLXmMfwh9U2kQU7Dznwe/O8Bn/3RKcYk/mae43bMdBIcxw8lXRMHBCK0ktB
	 YGaz3gLsdC48zex9r+kSBm/vT1/FxsQ22HzlLvUl1MDXEFMOChkP4/y3SYP6eJw2j1
	 Ljje2g7YtcTl7e9/ZhlPoWxVIkgKonT//gQztFeISbu4kGJSZDoCpezVVh5/IO19Ec
	 VpsRvT0QojRy6WfNZwpfRrl3SrGXIW4Ciba5DAyzLuHPK3Q4B8qdQHmdBbEeW4PiC7
	 8ra7yut/TnKE3IpHOf/5UG/goxbv6MYlUWKFUw8XrMsrzKHrm7HGbXElRov9Vj13e8
	 qzxFbWGBZrriw==
Date: Mon, 14 Dec 2026 03:11:05 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: =?UTF-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Sean Anderson
 <sean.anderson@linux.dev>, linux-iio@vger.kernel.org,
 stable@vger.kernel.org, Siratul Islam <siratul.islam@linux.dev>
Subject: Re: [PATCH v2] iio: inkern: check info in iio_read_channel_label()
Message-ID: <20261214031105.25caf872@jic23-hlaptop>
In-Reply-To: <20261209-iio-inkern-label-v2-1-93d6bb75ca0a@linaro.org>
References: <20261209-iio-inkern-label-v2-1-93d6bb75ca0a@linaro.org>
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

On Wed, 09 Dec 2026 13:31:19 +0000
Andr=C3=A9 Draszik <andre.draszik@linaro.org> wrote:

> When a provider is unbound while a consumer driver such as iio-hwmon
> still holds an iio_channel, a subsequent label read through
> iio_read_channel_label() triggers a NULL pointer dereference:
>=20
>     Unable to handle kernel NULL pointer dereference at virtual address 0=
000000000000030
>     pc : do_iio_read_channel_label+0x18/0x70
>     Call trace:
>      do_iio_read_channel_label
>      iio_read_channel_label
>      iio_hwmon_read_label
>      dev_attr_show
>=20
> iio_device_unregister() sets indio_dev->info to NULL under
> info_exist_lock, but iio_read_channel_label() passes chan->indio_dev
> directly to do_iio_read_channel_label(), which dereferences
> indio_dev->info without checking whether the IIO device is still
> registered.
>=20
> Lock info_exist_lock and return -ENODEV when indio_dev->info is NULL,
> as iio_read_channel_raw() and the other consumer helpers that call
> into the provider's iio_info callbacks do.
>=20
> Fixes: 0214b27fc949 ("iio: Add iio_read_channel_label to inkern API")
> Cc: stable@vger.kernel.org
> Reviewed-by: Siratul Islam <siratul.islam@linux.dev>
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
Applied to the temporary fixes branch  I'm using to queue
stuff up for now.  (strange thing that I tend to end up doing just
before the merge window).

Thanks

Jonathan

> ---
> Reproduced on a Pixel 6 on next-20261208 with iio-hwmon as consumer of
> the Samsung S2MPG10/S2MPG11 power meter driver (not upstream yet). With
> fw_devlink=3Dpermissive there is no device link between iio-hwmon and the
> provider, so iio-hwmon stays bound when the provider is unbound through
> sysfs:
>=20
>   echo s2mpg11-meter > /sys/bus/platform/drivers/s2mpg1x-meter/unbind
>   cat /sys/class/hwmon/hwmon7/power1_label
>=20
> Without this patch, the label read oopses. With it, the read fails with
> -ENODEV, like reads of the value attributes, and sensors shows N/A.
>=20
> The patch applies to v6.18 and v7.0 with fuzz. v6.12 needs a small
> backport, because iio_read_channel_label() has no buffer check there.
> ---
> Changes in v2:
> - Trim the backtrace in the commit message per submitting-patches.rst (An=
dy)
> - Add a blank line after guard(mutex)() in iio_read_channel_label() (Andy)
> - Collect Reviewed-by tag from Siratul Islam
> - Link to v1: https://lore.kernel.org/r/20261209-iio-inkern-label-v1-1-30=
58d0c51728@linaro.org
> ---
>  drivers/iio/inkern.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>=20
> diff --git a/drivers/iio/inkern.c b/drivers/iio/inkern.c
> index 565beff763a8..ed2a7aec483f 100644
> --- a/drivers/iio/inkern.c
> +++ b/drivers/iio/inkern.c
> @@ -1041,11 +1041,18 @@ EXPORT_SYMBOL_NS_GPL(iio_write_channel_ext_info, =
"IIO_CONSUMER");
> =20
>  ssize_t iio_read_channel_label(struct iio_channel *chan, char *buf)
>  {
> +	struct iio_dev_opaque *iio_dev_opaque =3D to_iio_dev_opaque(chan->indio=
_dev);
> +
>  	if (!buf || offset_in_page(buf)) {
>  		pr_err("iio: invalid label read buffer\n");
>  		return -EINVAL;
>  	}
> =20
> +	guard(mutex)(&iio_dev_opaque->info_exist_lock);
> +
> +	if (!chan->indio_dev->info)
> +		return -ENODEV;
> +
>  	return do_iio_read_channel_label(chan->indio_dev, chan->channel, buf);
>  }
>  EXPORT_SYMBOL_NS_GPL(iio_read_channel_label, "IIO_CONSUMER");
>=20
> ---
> base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
> change-id: 20261208-iio-inkern-label-6809922cf3b8
>=20
> Best regards,

