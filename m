Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752882;
	b=AYRiUseRESGut/DNtNtfm5SIzIMutBQ+tTTmlmALyeSnQXqkWy/vfceI1gtgk6FzuGSd
	 8WX44PEHzIG8G2HZB9ed70FXvuRcGJYqX/9fY/B0AC3kqVx0xrejYLIwGFo8EF+rzF8Nv
	 wEgMuk/uat/wpjDkLVIcLPC45misqAfUMYlXqNRIWNvWNtcQ/DiCSQ4r6CCPJ8w3r5rvX
	 lEqbn5Aafms8TUtGoGaqnoDHsD/cyD1EqddOpNfbq6ufZQplz2qTQfk6clMFwcQYX7Xiv
	 PdRNkH9EuQp1jLo2xi+AWGvq9wxAcjTjHrMuVrwDnmR+jUaWPcOGhQSZKXUCm3QcMjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752882;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UceEJw+s+I4+LwTx1hDsnMGhPlWXOqeMw51dikBvN/Y=;
	b=vQfuTxZfmb8fbQXB06ljAuwnOryXVG1Sh7ArQ8PQIOvJI/+6+EiT+iQdEJMAALcRtmKr
	 B15V2/W+HiyeEIOaCerLC+QRFR1rFgzfUu24wWqRXVl3e4YC/BDELoml6CmA78zoSbBfr
	 Mbm0p41q9xtm8RWW1QGHLryWp/xnoj6fiuRvGUqqp22zQXfA4DOnJAleJGa5dOlsf6o1E
	 tmdnvc4stZurJF6xGyYUGmQOm5yYJyFfzdnfz6BfOjiqjKpavI/la3gJJ9evMSxyU/fYm
	 j/qGrJ3a9sSJ8Qg7lu2BNchov4FDiyNZ3cW6TlSFfOFbmpHzoHXt0OJppNf17OOZTlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ATvgUyAH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C762606A334
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 18:01:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ATvgUyAH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F021E1F00A14;
	Tue,  8 Dec 2026 18:01:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752882;
	bh=UceEJw+s+I4+LwTx1hDsnMGhPlWXOqeMw51dikBvN/Y=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ATvgUyAHyhdLfpuhwHFAkaWJcTIzmClswatecV9NACn/4o5KqA8BFwHTmomjuUAOl
	 VVvf/8rU1IZ6CwgOusqT31i+cLZab8smidxBX6w5+i5Vr3qGmyiVISUN25ZAJuky75
	 3Vj2E1DPqPXwi/VJ86nfeaSlBiG040VM8qFBhvJMisH2O82Sdenr+oyh71wSP+nqaX
	 oYcgNjpRX1GHAEqCbbqYkDSip+bwryPt6EQ9is3l+SKvqFjbPf9ZOAb6MFOR5oQoCK
	 S+n+5TcZI7iBoxofYN1cTsSiEjA6C1VPv2HsKw2XvHMNxFid7Rq8mMMrhEW9Wst6Ou
	 5yy8Glx5Rq75A==
Date: Tue, 8 Dec 2026 18:01:18 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: He Xin <hexin@hexin.host>, linux-iio@vger.kernel.org, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>
Subject: Re: [PATCH] iio: accel: stk8ba50: support mount matrix
Message-ID: <20261208180118.646d501a@jic23-hlaptop>
In-Reply-To: <axfw8aEkSHGck-cH@ashevche-desk.local>
References: <20261208-stk8ba50-mm-v1-1-ef47302f3c0c@hexin.host>
	<axfCttxe1PJyTLWr@ashevche-desk.local>
	<73A15351245A6DD8+281f9ae5-d2bd-4b64-a237-8f54cdfe4edd@hexin.host>
	<axfw8aEkSHGck-cH@ashevche-desk.local>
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

On Tue, 8 Dec 2026 13:58:41 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Tue, Dec 08, 2026 at 06:22:57PM +0800, He Xin wrote:
> > On Tue, Dec 08, 2026 at 10:41:26AM +0200, Andy Shevchenko wrote: =20
> > > These two paragraphs may go to the comment block after '---' line bel=
ow. =20
> >=20
> > They are in the message because Jonathan asked for a description of why
> > this one is unusual, and that description is only of use if it stays in=
 the
> > log.=C2=A0 =20
>=20
> Right, but the log of the mailing list is kept archived as well.
> Not sure if Jonathan really wanted this to be in the Git history as well.

I would like a brief note. Something more like:

Firmware shipped on the Phytium D3000M tablet describes orientation
in _DSD "mount-matrix" rather than more common approach on ACPI
systems of using the pseudo standard ROTM method, so both are
supported.

>=20
> > I can move the second one below the cut if you and he both prefer
> > that, and if a new version is needed anyway I will fold in the `dev`
> > variable at the same time so that line fits in 80 columns. =20
>=20
Move that other bit below the cut (about other drivers)

Introducing a local dev pointer is fine and can be done in this
patch, but follow up with other uses of that in a separate patch
in the series.

Thanks,

Jonathan

