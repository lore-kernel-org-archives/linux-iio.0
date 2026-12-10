Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927756;
	b=echSrwQgKxXNoNH44PPIx/wnD7Uz0x1/n/4AuVWjefvTAqmYA7iysUNhRIubCaDxJhgo
	 CYZ2TVUCKvBD1IC40ZXAAmrvZb85yQLcvQ+d1bX0Gvh3O8sBqP619cDn7Faf4hLN9KMPm
	 Z5Jgfp5A4BHCDg5hJtDXBdxo2o2boYEtmgMTOlQz+T9d1Q896576OtBDkj7woew52KC/b
	 TKdCKrCAOS5M5gKizbWgeBj2IxFSnrsd4I2yk2hJLdkrHBM5bbY3LnPhq1ip0of4fIXZP
	 hq/U1zY8k9A38G+e7Uqliq+S/CObNltrGieYLzDtVFhmki3LXbRKzJlxk7sjkxR7pWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927756;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VztV63KHWNqOrZeu786S2TValQG2irY2ERmkhcKXMXo=;
	b=3oocBnGM22nzfQ72hZ6c7moTh7/eTFVGoTeM7+z/kp01XkqMsEMpO8M377TNM3yEcdE1
	 GtFq+0BVMdHq+zmrLXiP/0JBV15QVv9/MuKIN6wSuSg91/y4LuTbhnMAdqh6jHM5sVTbz
	 MJdar+5ClrPeInnavMt4PvrjHj/qmA0UI0aBHEwS79aKXgiA+KeV7DtVz9RCzeJ5SG+u1
	 DZXFfHs8QDH+UuJhDWiBDHxCiYYqITl9LtLoeF8AkqibqaKYCApxZxYuFhPthaxHHk3HH
	 YReaKY8tIb+nYS2ck74R/J7WfmZpNlCbi+6jhiT7tcu9ASk07EWZRXM/REN8X4ZPZWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jenyfho4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D335606A31A;
	Thu, 10 Dec 2026 18:35:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jenyfho4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F192B1F00936;
	Thu, 10 Dec 2026 18:35:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927756;
	bh=VztV63KHWNqOrZeu786S2TValQG2irY2ERmkhcKXMXo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Jenyfho4EOT8i0qSyPeLyhJTVWP39lD52acij6g59xmc6aAqOdHsb07z9lJlEvx2J
	 OoUxFKHOrc4Ne/nOudy6lC33gHO6Agk9wBjqOKNBreaDS/hXS+L+J/9wlm60KwruDx
	 lO33cCrXbybCEEPQbjzPEh7GWeLUu4ezFYRIWFPmQpgl/vkt5kyZtIFNNn0ywwe8Pj
	 GQL+BoH0s27KHRDWXn57qX+YL1CANeFF9J+4QgxQ9wxthyRpd/w5Hsc+SZ/AzK7Za/
	 uq6y/Epy5yzCt0yIskEpebaj7pgw/Wy7maG5+e2CcgKjy3j7GamSADs5yBBeOiqPlB
	 qDG58hGZZQ0ww==
Date: Thu, 10 Dec 2026 18:35:50 +0000
From: Conor Dooley <conor@kernel.org>
To: Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ana-Maria Cusco <ana-maria.cusco@analog.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux@analog.com, devicetree@vger.kernel.org,
	Janani Sunil <jananisunil.dev@gmail.com>
Subject: Re: [PATCH v2 17/18] dt-bindings: iio: adc: ad4170-4: Add AD4171-8,
 AD4190-8 and AD4195-8
Message-ID: <20261210-playlist-skewer-cc13c4c91d42@spud>
References: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
 <20261210-ad419x-release-v2-17-f51041539ebe@analog.com>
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
	protocol="application/pgp-signature"; boundary="QJCsWoMVRqr4YvtH"
Content-Disposition: inline
In-Reply-To: <20261210-ad419x-release-v2-17-f51041539ebe@analog.com>

--QJCsWoMVRqr4YvtH
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 04:52:29PM +0100, Janani Sunil wrote:
> The AD4171-8, AD4190-8, and AD4195-8 double the analog front end of the
> four differential input devices. They have 16 analog input pins, AIN0 to
> AIN15, plus a dedicated AINCOM pin, which CHANNEL_MAPn AINP_N/AINM_N
> decodes as codes 01001 to 01111 and 10000. Those codes are reserved on
> the four input devices, and V_BIAS and CURRENT_SOURCEn I_OUT_PIN follow
> the same pattern.
>=20
> The common diff-channels, single-channel and common-mode-channel
> constraints list the valid inputs of the four differential input
> devices, leaving out AIN9 to AIN15 and AINCOM, and the excitation pin
> constraints likewise leave out AIN9 to AIN15. Relax them to the full mux
> input and I_OUT_PIN ranges and move the four input restrictions into a
> conditional on those compatibles.
>=20
> The AD4190-8 and AD4195-8 share the AD4190-4 feature set, while the
> AD4171-8 keeps that of the AD4170-4: an integrated DAC routed to mux
> input 20, XTAL1 and XTAL2 pins, and four excitation current sources.
>=20
> The AD4195-4 and AD4195-8 use the same programming interface as the
> AD4190-4 and AD4190-8, respectively, and specify guaranteed limits for
> parameters such as integral nonlinearity. Give each AD4195 its AD4190
> counterpart as a fallback. Deprecate the standalone adi,ad4195-4
> compatible while keeping it valid for existing device trees.

Hmm, I don't think that should be done at the same time. This patch
should just add new devices, redoing the compatibles for the existing
device should be a standalone patch.

pw-bot: changes-requested

Thanks,
Conor.

--QJCsWoMVRqr4YvtH
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxrxBgAKCRB4tDGHoIJi
0uEqAQCJTFtB8KCutRaClXaEUNGOlBPcKaUyQzXwYROLVayJVQD/UMcMZVAFwdRP
RlXXbfuSswh1f8d8FT+QlrCqt+kBCQs=
=Rk6h
-----END PGP SIGNATURE-----

--QJCsWoMVRqr4YvtH--
