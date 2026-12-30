Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656423;
	b=3kBbQm+2+QG2hHckxqDr+EdJXSlJMQ0M4daAsPHjw8e+utb7u7yEVcrLIyCittOQndrm
	 GG6WJo4He6ucn/CeGfIKwk/WgmHTnxL3w60SolFVKl3jQffmsw37YXzhfDGQTlMFGS8kJ
	 8xx0xCyZySBZaHxvQSFfwWVZY7C63l8FboLy91FpQ0S8+XIy0HNZ9NwQ5r2H6OHdRXRqf
	 IqzqaYFWG8sbzyfnou4MupFwCADJUn3MtyzGwX1ZADsHLRHCTDy+ey4vxjYzMHAl60leD
	 U3exj5tVHlXwMJUpxORuHSDcB/Fd+jh826E/wy66qH6r/k1qAs4m7ebLlbP6Ni0gi7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656423;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=P96Ch6Uv25ex4H0rpcSVHGlcPhVQcvcisk9Me6ZFvfM=;
	b=1iR7s3HpiZ0dVKGwZ9v4JhMez0M1A4KkK7IAACK+37Sk86T6adqtJ+9TVD7bDZRlg0bL
	 1B7yQaivRdXVum6+Ho6zq95eLkD+3vC8JgV/k+S8IvC0qZH22KjHw785hCQup+UcLtnq+
	 EYDnqHDu/9HaxUaApr/wcb1XLJGsBS8qoind9iDfraVJA3wMV0fJztzei4P5RI+tzwZnv
	 dB/XwCm+6LjLTPsFfYWUdMfkU1KufFAPNXuJXNKRN0yX3kLNDrrEHjpTUszvBsyH+yuHe
	 Wi40xk4eZlpu0AWlf2vYPwmnnHXrpiGzDPyOtf1IC76mK4Oh+1dMFY1lsHL2AmLpv3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTMfy3A7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D36FB606A31F;
	Wed, 30 Dec 2026 18:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTMfy3A7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9879E1F000DA;
	Wed, 30 Dec 2026 18:46:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656423;
	bh=P96Ch6Uv25ex4H0rpcSVHGlcPhVQcvcisk9Me6ZFvfM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=mTMfy3A7VL0Ay1jM/B7qdv3u5Vt0BgiK8TL1gbWJf7VHf6t4rs+HaTQWBl2QcXmEt
	 bpvFp6Kko9JZpSrSP+/Oowyz/VDZb7ZtUqQViWDgMVPVwx7RQ1rQcsYNuK834Jd02/
	 /RO3SNNslN6nW9dnIdYoKWlHh9ePTYMio+XJMHH47d44calQzfhQuPj0l+42JzTzFQ
	 eJiN7EuIOMR/hWCwe4vidtgczd682tU7D8gcO1szlLHOXEQWVNH9WA9Pwl+aq/IPys
	 lBFJt2vUe9uwoCu8s8gmDMlp6GW5cn/3UtlANH2db/Fr6bxl+Um8l3tdSrg2kAmEIf
	 iultNST8+lUFQ==
Date: Wed, 30 Dec 2026 18:46:53 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux@analog.com, Michael Hennerich
 <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Arnd
 Bergmann <arnd@arndb.de>, Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: Re: [PATCH v3 0/9] iio: adc: ad7793: drop platform data and add
 firmware support
Message-ID: <20261230184653.6a9c825b@jic23-hlaptop>
In-Reply-To: <20261216-iio-adi-legacy-platdata-v3-0-4c998810324f@analog.com>
References: <20261216-iio-adi-legacy-platdata-v3-0-4c998810324f@analog.com>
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

On Wed, 16 Dec 2026 12:01:43 +0000
Nuno S=C3=A1 <nuno.sa@analog.com> wrote:

> The ad7793 driver can still only be configured through platform data,
> which nothing in tree provides anymore, and it refuses to probe without
> it. That leaves the driver unusable on any modern system. This series
> drops the platform data and adds a binding and firmware properties
> instead.
>=20
> The ad7266, ad7887 and ad7791 patches from previous revisions were
> already applied, so only the ad7793 ones are left.
>=20
> I want to keep the changes to a minimum and not end up with a big
> refactor.
>=20
> This series was also prepared with the help of AI tools.
With tweaks applied patches 2-8.

Thanks,

Jonathan

>=20
> Changes in v3:
> - Drop the ad7887, ad7266 and ad7791 patches (applied).
> - Collect Reviewed-by tags from Rob and Andy.
> - Patches 2-3 (new):
>   - Sort the includes alphabetically and follow IWYU, as requested by
>     Andy, before the firmware support adds more of them.
> - Patch 4:
>   - Return -ENODATA instead of -ENODEV if there's no match data.
> - Patch 9:
>   - Check for adi,excitation-current-microamp presence first, so that
>     errors reading a present property are no longer ignored.
>   - Split the adi,excitation-pins error handling so that a read error
>     and a wrong number of entries are reported separately.
>   - Add a comment explaining why device_property_match_string() can
>     not be used for adi,excitation-pins.
>   - Use _mV for the new reference voltage variables.
>   - Put the ad7793_parse_excitation() prototype on a single line.
> - Link to v2: https://patch.msgid.link/20261202-iio-adi-legacy-platdata-v=
2-0-0fd64abe73f4@analog.com
>=20
> ---
> Nuno S=C3=A1 (9):
>       dt-bindings: iio: adc: add AD7793 and similar ADCs
>       iio: adc: ad7793: sort includes alphabetically
>       iio: adc: ad7793: follow IWYU principle for includes
>       iio: adc: ad7793: use spi_get_device_match_data()
>       iio: adc: ad7793: enable the AVDD and DVDD supplies
>       iio: adc: ad7793: move platform data definitions into the driver
>       iio: adc: ad7793: rename platform data to config
>       iio: adc: ad7793: drop burnout current support
>       iio: adc: ad7793: add firmware support
>=20
>  .../devicetree/bindings/iio/adc/adi,ad7793.yaml    | 228 +++++++++++++
>  MAINTAINERS                                        |   9 +
>  drivers/iio/adc/ad7793.c                           | 378 +++++++++++++++=
++----
>  include/linux/platform_data/ad7793.h               | 111 ------
>  4 files changed, 551 insertions(+), 175 deletions(-)
> ---
> base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
> change-id: 20261111-iio-adi-legacy-platdata-63eaa0e33063
> --
>=20
> Thanks!
> - Nuno S=C3=A1
>=20

