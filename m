Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362912;
	b=R7Iqr+oRJr8pl4xm+z8HNrssvVpdobuL7VztTA4HVGs4R9hbcfsc+goPFpoEawCCHJrC
	 HLyNI8gRrtqg0sOpIGR7sDn8ird8UnmaZ0VjCsqThDu6h2kn4blbnaATyobVlj/eQpIB1
	 vLf6QpoQR6IX0UgqQLDXC6Oh5DkUj11Z3M51a9bRoUTQDG8IEnKZFBmx0BDgE2SwpCjIj
	 e0fqqKBjnA/56Tos5nvS0uTOSd22h3JmLIiaH1bLTBlBpsuBZ3ZzpSIxZeeukMuxsh5gk
	 e8V6iUBz4i+tAco0H3F9v40kHv3rl75uRW38Lcf85gWVtzZRm3GcicEYfk5AAAD+5iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362912;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=e/QDFpAEBCf7nql+NlGRCKX4uUaRGTmyaWOQcTePBTE=;
	b=RoWHRLiQnL8noJNtvsP4D0lY6TWs0sLxgCHa3VYdq0ZYQqIGJ2Us764w1QcBoagPpSvV
	 K97PgsbtU+uB7mWac08zg8h0Bc7x8g2POugOqOkj39v32tO9/ipOCu+73sluPRsBomQ2D
	 YAuCF10qe002pWV418WtQxuJp8q5258Yo2KQqjAOf5ijqJ66cyANdhE69cgND7L08NBVP
	 wCqDO6QQvIBXq1QThJge5+co1b4buEyhDDBCxxXZVtXzyML1iq1YAv1klcF6Pom+MEvng
	 BxYrly8w1xIhyrP6RpozXCJuiks6fBEIXskXEZNKwGp44RCMChZgAlt/CRdBpcLTZoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a/45ezgd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC9A606A31D;
	Tue, 15 Dec 2026 19:28:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a/45ezgd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB0E91F00936;
	Tue, 15 Dec 2026 19:28:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362911;
	bh=e/QDFpAEBCf7nql+NlGRCKX4uUaRGTmyaWOQcTePBTE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=a/45ezgdO0kGTPBB58I2CAKcjvKLa+d/UxPR8cX2d2OAKtQYtd48mG3q7uFob26/3
	 GPhiZGTSiYj4flibSTfIS+NH4vxXAkkEbS9SqMJ5FRMv/TCEgtzCG4zQxyNqe34vOL
	 WLhfeURu2E+uTNREFcZBn2ez49ZBBbYPDKNETdpkZ+6GvQPic4JyfxAlGyVyFQXYmR
	 AwS4jSAy9Z7uldtfU1AwAVxXYDl3r/JzllZpYuGsyFuZbKwu/8M9Su0nEiB7a2kkZS
	 pXqT+1drQax0adLIlDugpV/m/9nSOysg3tCF2AFUc7pd9g2+jCSqTFp8HfiVLlighm
	 4AIGwBFJHzNwg==
Date: Tue, 15 Dec 2026 19:28:27 +0000
From: Conor Dooley <conor@kernel.org>
To: Gerard Marull-Paretas <gerard@teslabs.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
	andy@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: iio: magnetometer: fsl,mag3110: Add
 mount-matrix
Message-ID: <20261215-stumbling-grip-df2b981efe80@spud>
References: <20261215122948.81882-1-gerard@teslabs.com>
 <20261215122948.81882-2-gerard@teslabs.com>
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
	protocol="application/pgp-signature"; boundary="8T8HhTTO8f2w6U2R"
Content-Disposition: inline
In-Reply-To: <20261215122948.81882-2-gerard@teslabs.com>

--8T8HhTTO8f2w6U2R
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--8T8HhTTO8f2w6U2R
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayGU2wAKCRB4tDGHoIJi
0r0mAP9P331OUT4zd8GA34gbNzTVv6h8eazEnEah4whPIxC3HQD9HldD/MsR3SLS
DYhpkJvcIjF16ZcovZrKOwH8Wdw2kQc=
=Ux54
-----END PGP SIGNATURE-----

--8T8HhTTO8f2w6U2R--
