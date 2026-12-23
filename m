Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067175;
	b=G4hCbgirKnTcVhkunDntB+mZBiMKVZXYyVSRIyHTOxykE4HZqslDg/rPC1sJAh7Iqfzs
	 XV1QbGFw16XwNWyRviFml49bfehZUf7VuhS1W0/0JVx8m0nxERyBAO9snchnFtKeeiZNi
	 Gm4GmblF+e/oIQ3LYQQZM07OVodnQyZnn5+6t8gyWrScWrIpDQdJm20r5aW8YnH8rbJ1+
	 5fi/gw+0Mp0T/4JZAZSqctzoC9kxN0L2gOhS5WWmpMCwlUj2KQwE3FsvQwMqc5l1eF9uB
	 Y0aaumrYtvmzs4S+Yr7D4hzGpsnR4D7btSerSnAvY3/lOzP+QdOKBq7F8mas2A/yVLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067175;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZlqMoRViAQNQZsj451f0C89VgpvVFuv0kjlz60dbruE=;
	b=ZFDc5PQhKvOs+ETkuFt73Je7d0Ty9ipwAYjSEJM1igR3MS3KtNcZ3y53JXLWEsZKxwpb
	 O6c+l6Dx8AZZfS0UbT3H1DaIV9nsr9JztiYvADylmscQxbAj+UgtpkgqiJa+Mw2wIbHXv
	 /bi9HKO6sLkYJmIkEWMkIiG4xXYBMLgf/mI5Y4ybZdSjkZcXPWGwBfhBiiOVRogC9kO6Z
	 5WhxKC40Np62FpSJmIQUYsE68rNHKCZmcZkqfHOIGIS0N6sjzFJu5+NkNvVLsuZ8fYZGs
	 D6DOtT/AuoOHPs8/CPPMR53N850VxvAKEBqwzEkzhmVB9SfQeLItro6kTKW33SxQToQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFqopzZ8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14EC1606A31A;
	Wed, 23 Dec 2026 23:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFqopzZ8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E681F1F000D9;
	Wed, 23 Dec 2026 23:06:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798067174;
	bh=ZlqMoRViAQNQZsj451f0C89VgpvVFuv0kjlz60dbruE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dFqopzZ8yEfymT/qnRPBiB/M/wqDASHamTrju+DWNVTZ2ROrzBsIaqhr+7HZYfj4b
	 jYHeHD2gbdec581IrQxWlVDj/5gkdL9x5W/eA3XoX7pmA0sVCtHSyW4/K4FIhV8Q8w
	 DPuLWykFHz3PnBigEMAGClTSSdJUlhopDw1MwEe/ffCLyNFPfWtA0iB8ifgH8JJ8hk
	 BoYaKCDwaf31eqFyI66YPDEjkV5nZ4fOlmpNdX2pwOMQ5MA8gU/Ixw3+7NVij8EAiH
	 ziy9KBhiSvISM4p4UasaEmScPiEZjJECjQReTIgFR1RHQh9aDhUQ4mKNRIBVYTW215
	 P/ker7dOdoy5w==
Date: Wed, 23 Dec 2026 23:06:09 +0000
From: Conor Dooley <conor@kernel.org>
To: Marcelo Schmitt <marcelo.schmitt@analog.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, linux@analog.com, jic23@kernel.org,
	Michael.Hennerich@analog.com, nuno.sa@analog.com,
	eblanc@baylibre.com, dlechner@baylibre.com, andy@kernel.org,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	olivier.moysan@foss.st.com, marcelo.schmitt1@gmail.com
Subject: Re: [PATCH v3 4/5] dt-bindings: iio: adc: Add ADA4355
Message-ID: <20261223-majesty-spied-58197e064479@spud>
References: <cover.1797961545.git.marcelo.schmitt@analog.com>
 <9f9cb544d88da4826de9614aeebc2dd3606ba3ed.1797961545.git.marcelo.schmitt@analog.com>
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
	protocol="application/pgp-signature"; boundary="AZQqD6zh2knkfNz4"
Content-Disposition: inline
In-Reply-To: <9f9cb544d88da4826de9614aeebc2dd3606ba3ed.1797961545.git.marcelo.schmitt@analog.com>

--AZQqD6zh2knkfNz4
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--AZQqD6zh2knkfNz4
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayxT4QAKCRB4tDGHoIJi
0vzZAP9mKGcej2dvOTa1Vuj9s+/dUEPYLeCyeojBQf4QkkdDEgD/VL1cAFZ7mP7H
pQjViK+/wjMK9nHlFm464kJva3TsqQQ=
=9+yA
-----END PGP SIGNATURE-----

--AZQqD6zh2knkfNz4--
