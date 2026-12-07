Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672931;
	b=ZwWwSqBc/boNtkfcYv6DuaoEnFBxbc/rI4lIt04fVAVbdOWhggEXJfYvyX52NmyCb9z9
	 +TiVF5fMY8KEZ69uhrnsIIj3PbtFZn5LuWPGNLWggt9uiqOYZDSfMDEl3QUNKktTnTe22
	 CCkMTaGCy+aPNA8dMq60ztiaymBHMa2X4mJVkpuqRbkBKloYNUpaDslAD8McJXGPeUHFU
	 k7wez64ANR/8kggXS6CFVa9F1K2OJqJQlU4Dc5Vd/UaJ2oOWY42khB78jAQx45YrJ8wof
	 or66VWpXZp/NsmK4dbMFILhvZsrzndM9ULZrL6ZDZ/mb8pfDWecNBM8Ci1sTTv27Eug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672931;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=t9Kd/9LRRYT2CZgQypPlgsJlTB4Nh9EJggCn1UFdbms=;
	b=3I1eP4mb0aB6Hjmms/hmJigOL0/VzwB+nRKWCQzLEfHPprAPIHFSPkNAMeRPDDitKOob
	 sKemmSA8Zn7Tiphtq1tFZUwZPyr6q1PM7FhjyQaso0vuEfFD0N9Z25D4oXZWolREer6iL
	 0D/eIHbeDM6BLSV+MZB2w7nWmsFW5q2r22kqy7y699W0/tZloOynH0l30U+p8mVPVZOTZ
	 Vf4xcmONBGazc17cQYta6ofZRLFDi2c3sDGy6s5/OwXcCIvvRhuPEwPeranQoC1ardZkW
	 RhvPIVuZLzdSlYEQ7ppZqVZ888SvTN5M9+C1egnWYsONe5BC6743n8pzGftgICJQ+DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSnxWVHr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38FA8606A31D;
	Mon,  7 Dec 2026 19:48:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSnxWVHr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84C6C1F00936;
	Mon,  7 Dec 2026 19:48:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672931;
	bh=t9Kd/9LRRYT2CZgQypPlgsJlTB4Nh9EJggCn1UFdbms=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FSnxWVHrAvtmCbGoEC1atyRVmiH74NhFKhPeH8zeY6Xu3JIr/HVJpvoFPylD802+r
	 dlLSskJoCqLbbI0y+qmQw94r+jsHx8hGGzsllMrAs8sUW1e8sPxZLwYfsD/6PpkRI5
	 gAjpk/rBooXqw0XrcwtNmduIt3qZg78lldsOD6dFqA16SpNh8FPJF3U4AsKDIkhqNh
	 RrpsPdpt6cJv2frPi6hklBGZD1LELgSS77Ec44m3ur2/WBTSIluC8a5AB3vg2kp8xJ
	 +gOWlqL1knc2HwKrandk6YipYWiPNwydjkbru36HuKlBdz2sVwe4IC71GcGKvd2Gyh
	 CJ/3y12SdLa0w==
Date: Mon, 7 Dec 2026 19:48:45 +0000
From: Conor Dooley <conor@kernel.org>
To: Matti Vaittinen <mazziesaccount@gmail.com>
Cc: Matti Vaittinen <matti.vaittinen@fi.rohmeurope.com>,
	Matti Vaittinen <matti.vaittinen@linux.dev>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kim Seer Paller <kimseer.paller@analog.com>,
	Ariana Lazar <ariana.lazar@microchip.com>,
	Rodrigo Alencar <rodrigo.alencar@analog.com>,
	Joshua Crofts <joshua.crofts1@gmail.com>,
	Janani Sunil <janani.sunil@analog.com>,
	Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: iio: bd79703: Fix VFS explanation
Message-ID: <20261207-thriving-affront-9f34397ab088@spud>
References: <cover.1796635514.git.mazziesaccount@gmail.com>
 <f78d979cd7ec6df009da2439468003c272d1de6a.1796635514.git.mazziesaccount@gmail.com>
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
	protocol="application/pgp-signature"; boundary="+VdFiEnilvsmaCUe"
Content-Disposition: inline
In-Reply-To: <f78d979cd7ec6df009da2439468003c272d1de6a.1796635514.git.mazziesaccount@gmail.com>

--+VdFiEnilvsmaCUe
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--+VdFiEnilvsmaCUe
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcNnQAKCRB4tDGHoIJi
0ijSAQCqdiqFYygd/kAdJDNlpA7b1l8vi/HiKJ+uZd7suZm/3gEAhazW1XQFw3Ke
ruwHl+FBxBmBi5+K5xHbg8Bqvw7k0g0=
=R0fC
-----END PGP SIGNATURE-----

--+VdFiEnilvsmaCUe--
