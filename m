Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655361;
	b=5I6DVrSTbTIjQ9gbqgx3Jp7YluMlAE853W1SlZgt2BEA1YwVY2g81P71u7TTX2CE+0ZG
	 0P6XxaslJykiEH7EmK8ihmleNciBkNFZS2E8G5P1kRO2ayEnvXOfQUcgsSC4nyIwbdf8e
	 Myi4olCdE11TGu1QxFP0cSCktz6jG6q21CPk6X4PIs0gKr025mOmjsAZkr0+zr3Gc3Uh7
	 P+E9+8uA4IJl5xlFzhzJGQ4SxWrdcK+kmRHUhQ1ZvsyLZHn2KAdtRswmabgYJl2ZSGiGW
	 GOWfTjjctj50z+wOoaz+YtYlfnWZkRaWlG5Aq3TvnEX19gN9cQfQzQhojcitJFHakjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655361;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=idjQ/+P+ouySpsdtYW9dFb0I06bufdmZrUTzI3S8A/M=;
	b=YEthM5BVWSoxr3Fv1U8yL2mjuLKwFQvGjhiuyQNJ5aBzyBFUpLLmvssw0mLg+03QQ1ES
	 sob7WerXPcdkI4iCGrEvPQhMsdCibRcI6blLv1K0XQk/isun+ZNBkNYffEWKf2xL4yEGr
	 98RfGlQ/qmS7Kun1m/EuVl7sg38uAzdejVye/GcIeDGght9LJMrVjLayJDUMlZA2qPq9b
	 JNtWpbcqE4ZgNyPkEb2yIIXB+V2U4cT3jsQS+apGf9ByzNogughr0PFoYZLllTPe6EsYD
	 dJQjuD00bV55er5041Zl3ALgtzApT9xs+gKTYR1G84ZsE/mKAbefdiy3CoXdozy676g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hyx8pX1P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9E16606A31F;
	Wed, 30 Dec 2026 18:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hyx8pX1P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A13A1F000C2;
	Wed, 30 Dec 2026 18:29:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798655361;
	bh=idjQ/+P+ouySpsdtYW9dFb0I06bufdmZrUTzI3S8A/M=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Hyx8pX1PdeT8a8fNbdAJcu2CLX/BP3FdbK6cTv+6KbsmqS3Orh4lTuSt9OcoKtuQj
	 NsbeaQCoHyQZsme51mutnA9G9OnTRPzdUUu7YqubfpP+OP9D8b4lLJNyEBdmZ2Bwhr
	 2rXVYjW1GAejcMy/8BSpNF0/O+pq3wQdP21PjvJXUPUuJq03KDLxrp0Nu12XGM4HSe
	 0lH1wqT3K1lVY+VdldGxMZo+3x5PLyHfsvwqvNTs4KCXHQnxJDwuE3sO+L+nxzL8k8
	 hxBg6WCiOMR/oB02UNNMfPrvbqY6tSfCyLiG79nO7eLiLQBqU3CJ2ASNoN7X+mlHG2
	 TSVo2o6DXDWuQ==
Date: Wed, 30 Dec 2026 18:29:11 +0000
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
Message-ID: <20261230182911.37644a0c@jic23-hlaptop>
In-Reply-To: <20261216120408.7827f12b052ac435@analog.com>
References: <20261216-iio-adi-legacy-platdata-v3-0-e1f7fe5e40b4@analog.com>
	<20261216120408.7827f12b052ac435@analog.com>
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

On Wed, 16 Dec 2026 12:04:08 +0000
Nuno S=C3=A1 <nuno.sa@analog.com> wrote:

> On Wed, 16 Dec 2026 11:12:30 +0000, Nuno S=C3=A1 wrote:
> > The ad7793 driver can still only be configured through platform data,
> > which nothing in tree provides anymore, and it refuses to probe without
> > it. That leaves the driver unusable on any modern system. This series
> > drops the platform data and adds a binding and firmware properties
> > instead.
> >
> > The ad7266, ad7887 and ad7791 patches from previous revisions were
> > already applied, so only the ad7793 ones are left.
> >
> > I want to keep the changes to a minimum and not end up with a big
> > refactor.
> >
> > This series was also prepared with the help of AI tools.
> >
> > Changes in v3:
> > - Drop the ad7887, ad7266 and ad7791 patches (applied).
> > - Collect Reviewed-by tags from Rob and Andy.
> > - Patches 2-3 (new):
> >   - Sort the includes alphabetically and follow IWYU, as requested by
> >     Andy, before the firmware support adds more of them.
> > - Patch 4:
> >   - Return -ENODATA instead of -ENODEV if there's no match data.
> > - Patch 9:
> >   - Check for adi,excitation-current-microamp presence first, so that
> >     errors reading a present property are no longer ignored.
> >   - Split the adi,excitation-pins error handling so that a read error
> >     and a wrong number of entries are reported separately.
> >   - Add a comment explaining why device_property_match_string() can
> >     not be used for adi,excitation-pins.
> >   - Use _mV for the new reference voltage variables.
> >   - Put the ad7793_parse_excitation() prototype on a single line.
> > - Link to v2: https://patch.msgid.link/20261202-iio-adi-legacy-platdata=
-v2-0-0fd64abe73f4@analog.com
> >
> > --- =20
>=20
> Please disregard this! msmtp lost connection and failed to send the
> complete series!
If this happens again, there are easy ways to fix it up.
Just send the remaining patches with git-send-mail with --reply-to
set to the cover letter.  That should end up with the right threading.

If you have to resend for another reason stick RESEND before PATCH in the
titles.  Can use --subject-prefix for that IIRC .

Jonathan

>=20
> - Nuno S=C3=A1
>=20
> > Nuno S=C3=A1 (9):
> >       dt-bindings: iio: adc: add AD7793 and similar ADCs
> >       iio: adc: ad7793: sort includes alphabetically
> >       iio: adc: ad7793: follow IWYU principle for includes
> >       iio: adc: ad7793: use spi_get_device_match_data()
> >       iio: adc: ad7793: enable the AVDD and DVDD supplies
> >       iio: adc: ad7793: move platform data definitions into the driver
> >       iio: adc: ad7793: rename platform data to config
> >       iio: adc: ad7793: drop burnout current support
> >       iio: adc: ad7793: add firmware support
> >
> >  .../devicetree/bindings/iio/adc/adi,ad7793.yaml    | 228 +++++++++++++
> >  MAINTAINERS                                        |   9 +
> >  drivers/iio/adc/ad7793.c                           | 378 +++++++++++++=
++++----
> >  include/linux/platform_data/ad7793.h               | 111 ------
> >  4 files changed, 551 insertions(+), 175 deletions(-)
> > ---
> > base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
> > change-id: 20261111-iio-adi-legacy-platdata-63eaa0e33063
> > --
> >
> > Thanks!
> > - Nuno S=C3=A1 =20
>=20

