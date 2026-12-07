Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673285;
	b=DMHToWDMAoZi18kks+eqspdEWkknGhhUPU3gJelxbL2WoXTqPaGaUzugvWb+jV/F1RnJ
	 hzFreCVbDy4j/jrX7ymQohiznqCVHAIiDElHXwaHK/XsJ0+kNJxm3bxiTPZSxCnUVBn1q
	 HIuFBM8xql+DmZ1DP/ysg+1ByG0FvLc/+caTvGoyC0MljNaGSKyUgYdQPPnulhnSPN+ie
	 3sHnJXV72cSZPdqmBHemcaqdDspELbt2LUjj4N+qe0bsKuIVIxdFq+kVGUc4GjelasJHa
	 mcKWhee9v7W967Lu941jmBhjXKwOb4y4nvCKxIezb5UV3hbXjggqYL3r8RJYx0Qqt0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673285;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uf49w+lzk2Af9gnSoNV/exTjzORWu/CJr9tzX0eVikU=;
	b=Rt6pvCc+5g6gUA0TKdpoDK9+27t1NX9ntOUWOtHTeONfbzNtoheOjHqm40BldeAsk8Wc
	 6JdYuhcLDLbkNNQKz/XlXVy5vfV6ux09o0Oh18CRn01/GoaMEFcdbgKo8xeTaTpwZpcxt
	 P80pHj34wbnjNyzBr6V8PBwg+mTo1M4083pYnibvi/0HsuLl3Fg4FlXoYktfATEnKTPfo
	 4Ts1zA8eP5K2AvOODRSr0slmg4J51XrPfFAPsblG/IguLQgqnmhC8lQn7hXM4apS+ggby
	 1woyysXkPhSRLypz0qG9Efi0gq+kKUG2Ap4J5tP3ul3YSTAR4lqIu+ghTWlvkqTw8oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mbe1fO9x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 453AC606A31C;
	Mon,  7 Dec 2026 19:54:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mbe1fO9x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 696571F00936;
	Mon,  7 Dec 2026 19:54:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796673284;
	bh=uf49w+lzk2Af9gnSoNV/exTjzORWu/CJr9tzX0eVikU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Mbe1fO9x+/s4Bdw5HQaigfmqSst8MTN2lQ8fnVprLPW/DxdpAnBi8zohCJOWXhMSZ
	 jRUhGipyMXZuvKjZEFl3N0otWMrdYP81gU6CRbxgtgTN/eX/R8ewU1Wl3BF/ZEE8og
	 jWkQaTymu/n6AEzjhZfiubpH+4o8ZRixe8pw4mgxbtKLsyRJXSfeYsO8dMGD+9pvLV
	 JRDmvlG41+Kb/BWqNYKXZdlzUlJoGfKIybw8VIufdNX+uv4JUarTripiDN/zJUpz9A
	 lo3tN4pvhfBrzm1xWR8UKJ8/JR4E4zZUBRNh8Lj7mT9+xBoj1PX5blIShTs7hqG67K
	 OuWdvtEyTWvxQ==
Date: Mon, 7 Dec 2026 19:54:41 +0000
From: Conor Dooley <conor@kernel.org>
To: mazziesaccount@gmail.com
Cc: sashiko-reviews@lists.linux.dev, devicetree@vger.kernel.org,
	robh@kernel.org, conor+dt@kernel.org,
	Jonathan Cameron <jic23@kernel.org>,
	open list <linux-iio@vger.kernel.org>
Subject: Re: [PATCH v2 2/4] dt-bindings: iio: dac: Add ROHM BD7971x
Message-ID: <20261207-wrath-debtless-83b6ccc7cfdb@spud>
References: <cover.1796635514.git.mazziesaccount@gmail.com>
 <f1269fd5a90b6b826210cf2f05e62cbf3ac44da9.1796635514.git.mazziesaccount@gmail.com>
 <sashiko-outbox-253734@kernel.org>
 <2a4eee6a-7958-41f3-9299-a36074c4048a@linux.dev>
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
	protocol="application/pgp-signature"; boundary="vaOkaKtfD+/Wru72"
Content-Disposition: inline
In-Reply-To: <2a4eee6a-7958-41f3-9299-a36074c4048a@linux.dev>

--vaOkaKtfD+/Wru72
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 12:44:59PM +0200, Matti Vaittinen wrote:
> On 07/12/2026 11:48, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Low] dt-bindings: iio: dac: rohm,bd79703 allows vfs-supply on BD797x0
> >    and BD797x1
> > --
> >=20
> > commit 46a423f07bec1edbb1b22fa33bc3e8483542d330
> > Author: Matti Vaittinen <mazziesaccount@gmail.com>
> >=20
> > dt-bindings: iio: dac: Add ROHM BD7971x
> >=20
> > This commit adds compatibles and documentation for the 10-bit ROHM
> > BD79710, BD79711, BD79712, and BD79713 DACs to the rohm,bd79703
> > Devicetree binding schema, and requires vfs-supply for the BD79712 and
> > BD79713 variants.
> >=20
> > > diff --git a/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.y=
aml b/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
> > > index 1ec44e62f50bf..4a37c7c39789f 100644
> > > --- a/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
> > > +++ b/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
> >=20
> > [ ... ]
> >=20
> > > @@ -57,6 +67,8 @@ if:
> > >           enum:
> > >             - rohm,bd79702
> > >             - rohm,bd79703
> > > +          - rohm,bd79712
> > > +          - rohm,bd79713
> > >   then:
> > >     required:
> > >       - vfs-supply
> >=20
> > [Severity: Low]
> > Should this conditional also have an else branch that disallows
> > vfs-supply?
> >=20
> > Because vfs-supply is declared under top-level properties, dtbs_check
> > still accepts it on rohm,bd79710 and rohm,bd79711 (as well as
> > rohm,bd79700 and rohm,bd79701) even though those variants have no Vfs
> > pin.  Adding an else branch with properties: vfs-supply: false would
> > reject invalid nodes that specify it.
> >=20
>=20
> This comment seems valid to me. It is not directly related to adding the
> support for bd7971x -family of DACs though. The comment is true even with=
out
> this patch.
>=20
> OTOH, the patch 1/4 is already an unrelated [to adding the bd7971x family]
> binding fix, so I will include also this fix if there is a need to respin.
> Else I'll send it as an independent fix.

SGTM

--vaOkaKtfD+/Wru72
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcPAQAKCRB4tDGHoIJi
0qiKAQCw4qU6lwoUZEtPDfTsai0cCNkectL97T8O1V2N+ihCmAEA/zJGLcS7ke1g
9eUIR1YsF0SzNqL0e2Fvv2VFvpQ5wgs=
=1wb5
-----END PGP SIGNATURE-----

--vaOkaKtfD+/Wru72--
